"""Compile and replay the exact order-15 separation certificates."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
HERE=Path(__file__).resolve().parent
counts=[115865,241870,134184,75453,69588,103196,123011,125490,128267,128267]
with TemporaryDirectory() as td:
    star=Path(td)/"star";cycle=Path(td)/"cycle"
    for src,exe in [("separation-marked15-agent32.cpp",star),("separation-cycle15-agent32.cpp",cycle)]:
        subprocess.run(["g++","-O3","-std=c++17",str(HERE/src),"-o",str(exe)],check=True)
    for r,want in zip(range(4,14),counts):
        out=subprocess.check_output([str(cycle if r==4 else star),str(r)],text=True)
        rows=[l.split() for l in out.splitlines() if "/360360 witness" in l]
        assert len(rows)==15
        for t,row in enumerate(rows,1):
            assert row==[str(t),f"{735*15+410*t}/360360","witness"]+["0"]*15
        n=sum(int(l.split()[2]) for l in out.splitlines() if " nodes " in l)
        assert n==want,(r,n,want)
        if r==4: assert "anchors 211 316" in out
        print("PASS maximum degree",r,"expanded",n,flush=True)
print("PASS total",sum(counts))
