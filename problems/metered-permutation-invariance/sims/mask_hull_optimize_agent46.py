#!/usr/bin/env python3
"""Independent exact mask-hull certificate evaluator and bounded optimization."""
from fractions import Fraction as F
import sys
def load_hull(path):
    with open(path) as f:
        hdr=f.readline().split()
        assert hdr[0]=='mask-hull-v1'
        n,t,L,K,O,sgn,seed,D=map(int,hdr[1:])
        assert n>t and sgn in (-1,1) and D>0
        H={}
        for line in f:
            a=line.split()
            assert a[0]=='m' and len(a)>=4 and len(a)%2==0
            m=int(a[1]);q=list(map(int,a[2:]))
            assert m not in H and min(q)>=0
            H[m]=list(zip(q[::2],q[1::2]))
        assert set(H)=={m for m in range(1<<t) if m.bit_count()<=L and t-m.bit_count()<=n-L}
        for m,ps in H.items():
            for a,b in ps:
                assert a==0 or (m>>1|1<<(t-1)) in H
                assert b==0 or m>>1 in H
        return n,t,L,K,O,sgn,seed,D,H
def optimize(t,sgn,D,H):
    # All candidate rates are evaluated using integer inequalities, not floating eigenvalues.
    op=min if sgn>0 else max
    masks=list(H)
    neighbors=[(m,m>>1|1<<(t-1),m>>1,H[m]) for m in masks]
    def vals(u):
        return {m:op(a*u.get(j,0)+b*u.get(k,0) for a,b in ps) for m,j,k,ps in neighbors}
    def rate(u,v=None):
        if v is None:v=vals(u)
        return op(F(v[m],D*u[m]) for m in masks)
    W=10**8
    u={m:W for m in masks};base=rate(u);out=[(base,F(1),dict(u))]
    # Damped nonlinear power iteration, plus a bounded weight range.
    for cap in (101,105,110,125,150,200,400):
        u={m:W for m in masks};best=base
        lo=W*100//cap
        for _ in range(160):
            v=vals(u);norm=max(v.values())
            assert norm>0
            u={m:max(lo,min(W,(W*v[m]+norm*u[m])//(2*norm))) for m in masks}
            r=rate(u)
            if (r>best if sgn>0 else r<best):
                best=r
                out.append((r,F(min(u.values()),max(u.values())),dict(u)))
        # Retain exact Pareto choices in (rate, anchor factor).
    out.sort(key=lambda z:(z[0] if sgn>0 else -z[0],z[1]),reverse=True)
    front=[];factor=F(0)
    for r,f,u in out:
        if f<=factor:continue
        assert r==rate(u)
        front.append((r,f,u));factor=f
    return base,front
if __name__=='__main__':
    n,t,L,K,O,sgn,seed,D,H=load_hull(sys.argv[1])
    base,front=optimize(t,sgn,D,H)
    print("MASK HULL",n,t,L,K,O,sgn,seed,"masks",len(H),"hull points",sum(map(len,H.values())),"base",base)
    for r,f,u in front:print("rate",r,"factor",f)
    if len(sys.argv)>2:
        with open(sys.argv[2],'w') as f:
            for r,fac,u in front:
                f.write(f"{r} {fac} "+','.join(f"{m}:{w}" for m,w in sorted(u.items()))+"\n")
