"""Exact local tile and full reflected corral construction; no search."""
from pathlib import Path
import runpy

corral = runpy.run_path(str(Path(__file__).with_name("verify-reflected-tiles.py")))["corral"]

def tile(h):
    n = 2*h-1
    m = h//2
    if h == 2:
        return [[3],[1,2]], [1,0,2], [0,1]
    A=[]
    for s in range(h):
        if s==0: path=[h,2*h-2]
        elif s==m: path=[n]
        elif s==m+1: path=[h-2,h-1] if h%2==0 else [h-1,h-2]
        elif s<m:
            a=2*s-1
            path=[2*h-2-a,a]
        else:
            a=2*(h-s)
            path=[a,2*h-2-a]
        A.append(path)
    p=[None]*n
    pi=[]
    for s,path in enumerate(A):
        x=s
        for a in path:
            assert p[x] is None
            p[x]=x+a-h
            x+=a
        pi.append(x-n)
    assert sorted(p)==list(range(n))
    assert sorted(p[x]-x for x in range(n))==list(range(1-h,h))
    assert pi==[h-1 if s==0 else m if s==m else m-1 if s==m+1 else s-1 for s in range(h)]
    return A,p,pi

if __name__=="__main__":
    for h in range(2,301):
        A,p,pi=tile(h)
        if h%2==0:
            corral(h,p)
    print("PASS explicit tiles heights 2..300 and full even optimal corrals")
