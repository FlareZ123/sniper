#!/usr/bin/env python3
"""Replay the subcubic component certificates. Requires Python 3, networkx, g++."""
from pathlib import Path
import subprocess as sp
import tempfile
import sys
import hashlib
from subcubic_core_agent55 import instances,encode

base=Path(__file__).resolve().parent
def run(exe,rows):
    data="".join(" ".join(map(str,row))+"\n" for row in rows)
    out=sp.run([str(exe)],input=data,text=True,stdout=sp.PIPE,check=True)
    parsed=[line.split() for line in out.stdout.splitlines()]
    assert len(parsed)==len(rows)
    assert all(tuple(x[:6])==tuple(map(str,y)) for x,y in zip(parsed,rows))
    return parsed
def main():
    rows=[(typ,h,k,t,*encode(G)) for typ,h,k,t,G in instances()]
    assert len(rows)==432
    assert sum(r[0]=="H" for r in rows)==52
    good=[(typ,h,k,5*h//3,n,bits) for typ,h,k,t,n,bits in rows if typ=="H" and h in (9,11,13)]
    assert len(good)==3
    with tempfile.TemporaryDirectory() as td:
        fix=Path(td)/"fix"
        game=Path(td)/"game"
        for src,exe in [("subcubic_fix_agent55.cpp",fix),("subcubic_game_agent55.cpp",game)]:
            sp.run(["g++","-std=c++17","-O3",str(base/src),"-o",str(exe)],check=True)
        # K3,3 base bound used by fixed-set checker.
        assert run(game,[("K",6,0,12,6,4060)])[0][6]=="1"
        a=run(fix,rows)
        bad=[r for r,o in zip(rows,a) if o[7]!="1"]
        assert len(bad)==5 and all(r[0]=="J" and r[4]<=8 for r in bad)
        assert all(o[6]=="1" for o in run(game,bad))
        assert all(o[7]=="1" for o in run(fix,good))
        print("PASS 52 theta components, 380 extensions, 5 exact fallbacks, 3 stronger pure cores, K3,3")
if __name__=="__main__":main()
