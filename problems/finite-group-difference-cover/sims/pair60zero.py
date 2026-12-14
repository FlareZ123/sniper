"""Exact zero-off L60 exclusion and absolute-three support obstruction."""
import verify_pair44_141 as v
from defect44_141 import parts,poly_filter,moment_witness,census,T
from itertools import product
import json,sys
v.F=(((19,1,3,2),2,0),)
v.ON=tuple(p[:3] for q in parts(60,(2,6,6)) if poly_filter(p:=q+(0,)*6) and moment_witness(p) is None)
def configs(p,zero,c):
    p=(512-sum(p),*p);k=len(p)-1
    assert sum(i*i*n for i,n in enumerate(p))==82 and c==0
    for x in product(*(range(min(p[i],p[i+1])+1) for i in range(k))):
        adj=(0,*x,0); rem=tuple(p[i]-adj[i]-adj[i+1] for i in range(k+1))
        if any(n<0 or n%2 for n in rem):continue
        y=tuple(n//2 for n in rem);m=sum(x)
        if m>22 or m%2 or m==2:continue
        d=(22-m)//2
        for tail in product(*(range(min(y[i],d)+1) for i in range(1,k+1))):
            z=(d-sum(tail),*tail)
            if not 0<=z[0]<=y[0] or z[k]+x[k-1]==0:continue
            eB=sum((i+1)*n for i,n in enumerate(x))+sum(2*i*n for i,n in enumerate(z))
            for pat in v.ON:
                for a0 in (0,1):
                    if eB==13+2*a0+pat[2]:yield x,y,z,pat,a0
v.configs=configs
if __name__=='__main__':
    assert len(v.ON)==25
    v.verify(json.load(open(sys.argv[1] if len(sys.argv)>1 else 'pair60zero.json')))
    counts,ps,_=census(60)
    assert counts==(112901,953,746,356)
    assert sum(not any(p[3:]) for p in ps)==25
    g3=[p for p in ps if p[5]]
    assert len(g3)==20 and all(sum(n*t[3]**2 for n,t in zip(p,T))<=48 for p in g3)
    print('PASS: 25 zero-off and 20 absolute-three patterns excluded; 311 scalar patterns remain')
