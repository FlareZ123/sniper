#!/usr/bin/env python3
"""Replay parity censuses. Compile parity_scan110.cpp next to this file first."""
import argparse, pathlib, subprocess
P=argparse.ArgumentParser()
P.add_argument("--suite",choices=["9","10","53","all"],default="all")
P.add_argument("--exe",default=str(pathlib.Path(__file__).with_name("parity_scan110")))
a=P.parse_args()
def scan(p,dlo,dhi,q,expected,lead=None):
    cmd=[a.exe,str(p),str(dlo),str(dhi),str(q)]
    if lead is not None: cmd.append(str(lead))
    r=subprocess.run(cmd,check=True,text=True,capture_output=True)
    hits=[l for l in r.stdout.splitlines() if l.startswith("PASS ")]
    assert len(hits)==expected,(cmd,len(hits),expected)
    print(p,dlo,dhi,q,lead,len(hits),min((int(l.split()[4]) for l in hits),default=-1),flush=True)
    return hits
p9=[47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131]
if a.suite in ("9","all"):
    for p in p9: scan(p,1,7,p**3//36,{47:14,53:1}.get(p,0))
if a.suite in ("10","all"):
    for p in p9+[137,139,149,151,157]:
        scan(p,8,8,p**3//40,{47:41,53:18,59:3,61:3}.get(p,0))
if a.suite in ("53","all"):
    for l,num in [(1,97),(2,106)]:
        h=scan(53,8,8,53*80,num,l)
        for row in h:
            r=list(map(int,row.split()[1:]))
            if r[3] < 53*78:
                assert r[4:12]==({1:[1,0,16,0,50,0,38,0],2:[2,0,9,0,40,0,43,0]}[l]),row
print("PASS",a.suite)
