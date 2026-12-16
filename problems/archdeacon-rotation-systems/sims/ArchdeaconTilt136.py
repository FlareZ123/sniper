#!/usr/bin/env python3
"""Replay the exact F_m=4c-(m-4)p chain. Pass the compiled C++ engine path."""
import math, pathlib, re, subprocess, sys, tempfile
from fractions import Fraction
from math import comb

def next_value(m, cap):
    g=math.gcd(4,m-4)
    return (cap//g+1)*g

def parse(text,m):
    classes={}; profiles=set(); score=None
    for line in text.splitlines():
        if line.startswith("slack "): # historical label; actually F_m
            score=int(line.split()[1])
            for p,c in re.findall(r"\((\d+),(\d+)\)",line):
                p,c=int(p),int(c)
                assert score==4*c-(m-4)*p
                profiles.add((p,c,score))
        elif line.startswith("class "):
            assert score is not None
            s=line[6:]
            assert len(s)==m*(m-1)
            assert s not in classes or classes[s]==score
            classes[s]=score
    return classes,profiles

def main():
    exe=str(pathlib.Path(sys.argv[1]).resolve())
    # m, exhaustive cut, class count, exact minimum, chosen next parent cut
    steps=[
      (5,-1,2,-4,-1),(6,-6,7,-24,-14),(7,-31,17,-70,-31),
      (8,-96,147,-180,-124),(9,-286,165,-378,-308),
      (10,-614,175,-720,-614),(11,-1141,277,-1300,-1141),
      (12,-1980,226,-2144,-1980),(13,-3233,142,-3400,-3233),
      (14,-5048,41,-5220,-5048),(15,-7587,3,-7700,-7587),
      (16,-11048,0,None,-11048)]
    with tempfile.TemporaryDirectory() as td:
        prev=None; l=h=None
        for m,cap,count,minimum,parent_cut in steps:
            if m==5: cmd=[exe,"seed","4","1",str(cap)]
            else:
                assert (m-5)*cap<l+(m-1)*h, (m,l,h,cap)
                cmd=[exe,"stage","4","1",str(m),str(prev),str(cap)]
            out=subprocess.check_output(cmd,text=True)
            classes,profiles=parse(out,m)
            assert len(classes)==count,(m,len(classes),count)
            assert min(classes.values(),default=None)==minimum
            assert all(v<=cap for v in classes.values())
            l=minimum
            h=min([v for v in classes.values() if v>parent_cut]+[next_value(m,cap)])
            print(m,cap,count,l,"next omitted",h,flush=True)
            prev=pathlib.Path(td)/f"parents{m}.txt"
            # Load only retained parent classes; no dependence on enumeration order.
            prev.write_text(f"N={m}\n"+"".join("class "+s+"\n" for s,v in sorted(classes.items()) if v<=parent_cut))
        assert h==-11044
    assert (25-Fraction(11044,comb(16,5)))/65==Fraction(24539,70980)
    assert Fraction(8,3)*Fraction(24539,70980)==Fraction(49078,53235)
    print("PASS exact 16-system floor and coefficient")

if __name__=="__main__":main()
