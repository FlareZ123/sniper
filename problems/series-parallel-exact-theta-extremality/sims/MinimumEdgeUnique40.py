#!/usr/bin/env python3
"""Exact edge/order minimality and uniqueness of the subcubic SP witness.
Uses the earlier transfer census in the same directory; no third-party deps.
"""
from pathlib import Path
import importlib.util
import sys

spec = importlib.util.spec_from_file_location('minring', Path(__file__).with_name('minimum-ring-agent40.py'))
m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
H = (0,1,-7,19,-27,27,-26,23,-17,10,-4,1) # ring's P(w+1)/(w+1)


def comps(s,k):
    if k==0:
        if s==0: yield ()
        return
    for a in range(1,s-k+2):
        for b in comps(s-a,k-1): yield (a,)+b


def path(l):
    u,v=3**l,(-1)**l
    assert (u+3*v)%4==0 and (u-v)%4==0
    return (u+3*v)//4,(u-v)//4


def ser(x,y):
    a,b=x;c,d=y
    return a*c+3*b*d,a*d+b*c+2*b*d


def par(x,y): return x[0]*y[0],x[1]*y[1]

def evaluate(x): return x[0]+3*x[1]


def ring(l):
    a,b,c,d,e,f,g,h,i=l
    if (a==b==1) or (d==e==1) or (g==h==1): return None
    x,y,z=par(path(a),path(b)),par(path(d),path(e)),par(path(g),path(h))
    return evaluate(par(ser(ser(ser(ser(x,path(c)),y),path(f)),z),path(i)))


def nested(l):
    a,b,c,d,e,f,g,h,i=l
    if (c==d==1) or (g==h==1): return None
    x=ser(ser(path(b),par(path(c),path(d))),path(e))
    y=ser(ser(path(f),par(path(g),path(h))),path(i))
    return evaluate(par(par(path(a),x),y))


def main():
    levels=m.census(13)
    expected=[(1,1,1),(2,2,1),(8,4,2),(21,7,3),(51,12,6),(117,21,10),
              (269,38,19),(578,66,32),(1248,117,57),(2610,205,98),
              (5451,364,175),(11234,645,71),(23074,1153,12),(47021,2063,1)]
    residuals=set();old=set()
    for i,lev in enumerate(levels):
        n=i+2
        ps={m.add(a,m.shift(b)) for _,_,_,a,b in lev}
        # H=P/q has degree n-1, and its next coefficient is n-1-e.
        ps_eligible={p for p in ps if n<=12 or n-1-p[-2]<=14}
        if n==12:
            assert H in ps_eligible and n-1-H[-2]==15
            ps_eligible.remove(H)
        res={m.strip(p) for p in ps_eligible}
        assert (len(lev),len(ps),len(res))==expected[i]
        residuals.update(res)
        if n<=11:old.update(res)
        print(n,len(lev),len(ps),len(res))
    assert len(old)==98 and len(residuals)==191
    assert all(m.schur(p) for p in residuals)
    print('PASS 191 residuals at 38/25, of which 93 are new')
    h=sum(c*3**i for i,c in enumerate(H));assert h==62418
    cs=list(comps(15,9));assert len(cs)==3003
    rr=[(l,ring(l)) for l in cs];nn=[(l,nested(l)) for l in cs]
    assert sum(v is not None for l,v in rr)==833
    assert sum(v is not None for l,v in nn)==1365
    assert [l for l,v in rr if v==h]==[(2,2,1,2,2,1,2,2,1)]
    assert [l for l,v in nn if v==h]==[]
    print('PASS unique core subdivision at 4 colors, 2198 simple assignments')
    if '--lean-list' in sys.argv:
        print('[\n  '+',\n  '.join(str(list(p)) for p in sorted(residuals-old,key=lambda p:(len(p),p)))+'\n]')

if __name__=='__main__': main()
