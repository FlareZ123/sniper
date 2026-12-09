#!/usr/bin/env python3
"""Replay all-order K4-free exterior exclusion for k=8 and h>=3."""
from pathlib import Path
import tempfile,subprocess,re
P=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as td:
    p=Path(td)
    for src,exe in [("cover-census-incremental-agent3.cpp","census"),("eight-cover-triangle-automaton-agent3.cpp","auto"),("eight-cover-triangle-match-agent3.cpp","match")]:
        subprocess.run(["g++","-O3","-std=c++17",str(P/src),"-o",str(p/exe)],check=True)
    for k in range(2,9):
        with (p/f"mask{k}").open("w") as f:subprocess.run([str(p/"census"),str(k)],stdout=f,check=True)
    out=subprocess.check_output([str(p/"auto"),str(p/"mask"),"0"],text=True)
    starts=[tuple(map(int,m)) for m in re.findall(r"^STARTS 8 (\d+) (\d+) MINMAX (\d+) STATES (\d+)$",out,re.M)]
    assert [a[0] for a in starts]==list(range(3,49))
    assert starts[:2]==[(3,1,14,440577),(4,2,16,158416)]
    assert all(a[1]==a[2]==0 for a in starts[2:])
    assert "TOTAL 11 GAPS 0 PASSED 0 MAXR 15" in out
    assert "TOTAL 239 GAPS 0 PASSED 187 MAXR 19" in out
    (p/"profiles").write_text(out)
    m=subprocess.run([str(p/"match"),str(p/"mask8"),str(p/"profiles")],capture_output=True,text=True,check=True)
    assert m.stderr.strip()=="TOTAL 187 decorated 20448 survive 0" and not m.stdout.strip()
    print("PASS: h=3..48, all 250 compressed paths, 20448 decorations, zero realizations")
