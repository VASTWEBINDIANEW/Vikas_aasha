import os
import re

root = r"D:\Vikas_aasha_web_clone_new\Vastwebmulti"
csproj = os.path.join(root, "AashaDigitalIndia24Testing.csproj")
with open(csproj, encoding="utf-8", errors="ignore") as f:
    xml = f.read()
included = set(
    m.replace("/", "\\") for m in re.findall(r'Include="([^"]+\.(?:cshtml|css))"', xml, re.I)
)
missing = []
for dirpath, _, files in os.walk(root):
    if any(x in dirpath for x in ["\\bin\\", "\\obj\\", "\\packages\\"]):
        continue
    for fn in files:
        if fn.endswith((".cshtml", ".css")):
            rel = os.path.relpath(os.path.join(dirpath, fn), root)
            if rel not in included:
                missing.append(rel)

admin = sorted(m for m in missing if m.startswith("Areas\\ADMIN\\Views\\"))
passcode = sorted(m for m in missing if "passcode" in m.lower())
print("ADMIN views missing:", len(admin))
for m in admin[:80]:
    print(m)
print("--- passcode related missing ---")
for m in passcode:
    print(m)
print("total missing", len(missing))