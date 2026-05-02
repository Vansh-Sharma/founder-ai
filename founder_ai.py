import os, sys
try:
    import torch
    from transformers import AutoModelForCausalLM, AutoTokenizer, BitsAndBytesConfig
    from peft import PeftModel
except ImportError:
    os.system(f"{sys.executable} -m pip install -q transformers peft accelerate bitsandbytes torch")
    import torch
    from transformers import AutoModelForCausalLM, AutoTokenizer, BitsAndBytesConfig
    from peft import PeftModel

home = os.path.expanduser("~")
adapter = os.path.join(home, ".founder-ai", "adapter")

print("\n  Loading Founder AI... (~2 min)\n")

if not torch.cuda.is_available():
    print("  ERROR: No NVIDIA GPU found. Need 8GB+ VRAM.")
    sys.exit(1)

tok = AutoTokenizer.from_pretrained(adapter)
bnb = BitsAndBytesConfig(load_in_4bit=True, bnb_4bit_quant_type="nf4", bnb_4bit_compute_dtype=torch.float16, bnb_4bit_use_double_quant=True)
base = AutoModelForCausalLM.from_pretrained("mistralai/Mistral-7B-v0.1", quantization_config=bnb, device_map="auto")
model = PeftModel.from_pretrained(base, adapter)
model.eval()

print("  Founder AI ready! Type 'quit' to stop.\n")

while True:
    try:
        q = input("\033[92mYou: \033[0m").strip()
    except:
        break
    if not q: continue
    if q.lower() in ("quit","exit"): break
    inp = tok(f"<s>[INST] {q} [/INST]", return_tensors="pt").to(model.device)
    with torch.no_grad():
        out = model.generate(**inp, max_new_tokens=500, temperature=0.7, do_sample=True)
    print(f"\n\033[94mFounder AI:\033[0m {tok.decode(out[0], skip_special_tokens=True).split('[/INST]')[-1].strip()}\n")