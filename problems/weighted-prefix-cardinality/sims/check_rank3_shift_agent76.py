#!/usr/bin/env python3
"""Exact finite certificate for rank3 singleton-a first-deficit-one shift."""
import math
import subprocess
import tempfile
from pathlib import Path
from fractions import Fraction

ROOT = Path(__file__).resolve().parent
def g(r, k):
    if k < 0:
        return 0
    if r == 0:
        return 3**k
    return sum(math.comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))
def cost(i, j, k):
    if i < j:
        return g(j-i,k)
    return 2**(i-j)*g(0,k-i+j)
def main():
    profiles={}
    expected={0:352,2:57,3:219}
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/"census"
        subprocess.run(["g++","-O3","-std=c++17",str(ROOT/"rank3_shift_profiles_agent76.cpp"),"-o",str(exe)],check=True)
        for marker in (0,2,3):
            run=subprocess.run([str(exe),str(marker)],check=True,text=True,capture_output=True)
            print(run.stderr.strip())
            profiles[marker]=[tuple(map(int,l.split())) for l in run.stdout.splitlines()]
            assert len(profiles[marker])==expected[marker]
            assert all(len(p)==6 and min(p)>=0 for p in profiles[marker])
    tally={Fraction(7,20):0,Fraction(2,5):0}
    for S in range(1,7):
        for m in range(1,S+2):
            key=m+1 if m<=min(S,2) else 0
            profs=set(p[:3*min(S,2)] for p in profiles[key])
            for j in (2,3):
                B0=g(j,S)-g(j,S-m)
                coords=[(t,i) for t in range(1,S+1) for i in range(1,4)]
                cs=[cost(i,j,S-t) for t,i in coords]
                for prof in sorted(profs):
                    us=[prof[(t-1)*3+i-1] if t<=2 else math.comb(t+i,i) for t,i in coords]
                    success=False
                    for p in tally:
                        a,b=p.numerator,p.denominator
                        D=b**(S+3)
                        ws=[a**t*(b-a)**i*b**(S+3-t-i) for t,i in coords]
                        K=D-(a**m*b**(S+3-m) if m<=S else 0)
                        for l,d in [(0,1)]+[(c,w) for c,w in zip(cs,ws) if c]:
                            if l*K+sum(u*max(0,d*c-l*w) for u,c,w in zip(us,cs,ws))<d*(B0+1):
                                success=True
                                tally[p]+=1
                                break
                        if success:
                            break
                    assert success,(S,m,j,prof)
    assert tally=={Fraction(7,20):13306,Fraction(2,5):98},tally
    print("PASS",sum(tally.values()),"exact integer dual certificates",tally)
if __name__=="__main__":
    main()
