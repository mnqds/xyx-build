# -*- coding: utf-8 -*-
"""从原包 IPA 里提取资源到 打包工程/Resources（用于不想上传 108MB 资源的场景）"""
import os, sys, zipfile, shutil
sys.stdout.reconfigure(encoding="utf-8", errors="replace")

IPA = sys.argv[1] if len(sys.argv) > 1 else r"C:\Users\Administrator\Downloads\咻一秀-1.3.6-破解VIP(1).ipa"
DEST = os.path.join(os.path.dirname(os.path.abspath(__file__)), "Resources")
SKIP = {"simulater", "Info.plist", "PkgInfo", "embedded.mobileprovision", "_CodeSignature"}
os.makedirs(DEST, exist_ok=True)

with zipfile.ZipFile(IPA) as z:
    names = [n for n in z.namelist() if n.startswith("Payload/")]
    app = names[0].split("/")[1]
    prefix = "Payload/%s/" % app
    n = 0
    for name in names:
        if not name.startswith(prefix) or name.endswith("/"):
            continue
        rel = name[len(prefix):]
        if rel.split("/")[0] in SKIP or rel.startswith("SC_Info/"):
            continue
        out = os.path.join(DEST, rel)
        os.makedirs(os.path.dirname(out), exist_ok=True)
        with z.open(name) as src, open(out, "wb") as dst:
            shutil.copyfileobj(src, dst)
        n += 1
print("资源已提取: %d 个文件 -> %s" % (n, DEST))
