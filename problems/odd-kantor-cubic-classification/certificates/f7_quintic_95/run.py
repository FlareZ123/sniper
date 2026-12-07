"""Run exact F7 quintic certificate. Requires Python 3, NumPy, g++ (C++17)."""
from pathlib import Path
import shutil, subprocess, sys, tempfile

src=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory(prefix="f7-quintic-") as temp:
 root=Path(temp)
 for p in src.iterdir():
  if p.suffix in (".py",".cpp") and p.name!="run.py":shutil.copy2(p,root/p.name)
 def run(*cmd):subprocess.run(cmd,cwd=root,check=True)
 run("g++","-O3","-std=c++17","binary_top.cpp","-o","binary_top")
 run(str(root/"binary_top"),"binary_top7.txt")
 run("g++","-O3","-std=c++17","fan_top.cpp","-o","fan_top")
 run(str(root/"fan_top"),"binary_top7.txt","fan_top7.txt")
 for name in ("ternary_top.py","lower.py","rank_one.py","exceptional.py"):
  run(sys.executable,name)
print("PASS: all ternary degree-five leading orbits excluded over F7")
