"""Eight-label classification and exact carry closures, no degree cutoff."""
from collections import deque
from functools import lru_cache
from math import comb
from pathlib import Path
import subprocess,sys
# Import the adjoining exact arithmetic implementation.
import importlib.util
spec=importlib.util.spec_from_file_location("digits",Path(__file__).with_name("golden-facet-digits-agent62.py"))
digits=importlib.util.module_from_spec(spec);spec.loader.exec_module(digits)
Z=digits.ZERO
def chi(f):
    return sum((-1)**i*x for i,x in enumerate(f))
def profile_lines(out):
    return {tuple(map(int,l.split()[1:])) for l in out.splitlines() if l.startswith("P ")}
def classify(seven,eight):
    out=subprocess.check_output([seven,"--profiles"],text=True)
    F7=profile_lines(out);assert len(F7)==781
    F={(f[0]+1,*f[1:],0) for f in F7}
    counts={(2,2):479327,(3,2):3026778,(3,3):6398561,(4,2):23657050,
            (4,3):27865274,(4,4):33259735,(5,2):7181618,(5,3):8519401,(6,2):96483}
    assert set(counts)=={(a,b) for a in range(2,7) for b in range(2,a+1) if a+b<=8}
    for (a,b),c in counts.items():
        out=subprocess.check_output([eight,str(a),str(b)],text=True)
        head=out.splitlines()[0].split()
        assert head[0]=="COUNT" and int(head[1])==c
        ff=profile_lines(out);assert len(ff)==int(head[2])
        F|=ff
        print("PASS anchors",a,b,c,flush=True)
    special={f for f in F if chi(f)!=1 and (chi(f)-1)%5==0}
    expected={(6,0,0),(7,1,0),(7,11,0),(8,2,0),(8,3,1),(8,12,0),
              (8,13,1),(8,14,2),(8,15,3),(8,16,4)}
    assert special=={(*f,0,0,0,0,0) for f in expected}
    survivors=[]
    for f in sorted(special):
        c=1-chi(f);p=sum(f[::2])+max(c,0);n=sum(f[1::2])+max(-c,0)
        if p>=15 and n>=14:
            assert c==5
            survivors.append(f[:3])
    return survivors
@lru_cache(None)
def children(f):
    v,e,t=f
    return tuple((a,b,c) for a in range(v+1) for b in range(min(e,comb(a,2))+1)
                 for c in range(min(t,comb(a,3))+1))
def closure(start):
    initial=(start,digits.divide(Z,5))
    todo=deque([initial]);seen={initial}
    while todo:
        f,s=todo.popleft()
        assert not (s==Z and chi(f)==0)
        for h in children(f):
            t=digits.divide(s,chi(f)-chi(h))
            if t is not None and (h,t) not in seen:
                seen.add((h,t));todo.append((h,t))
    return len(seen)
if __name__=="__main__":
    if len(sys.argv)!=3:raise SystemExit("usage: script helly7-executable helly8-executable")
    survivors=classify(*sys.argv[1:])
    assert survivors==[(8,14,2),(8,15,3),(8,16,4)]
    for f,n in zip(survivors,[2897,6034,11059]):
        got=closure(f);assert got==n
        print("PASS",f,got,"reachable states, no terminal")
