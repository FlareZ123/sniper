#!/usr/bin/env python3
"""Exact coefficient diagnostic for the regular generic two-tangency chart."""
from itertools import product
import sys
from generic_triple_count_agent33 import Field


def div_exact(F, f, d):
    f=f[:]; out=[0]*max(0,(len(f)-len(d)+1))
    for i in range(len(out)-1,-1,-1):
        c=out[i]=F.mul[f[i+len(d)-1]][F.inv[d[-1]]]
        for j,v in enumerate(d):
            f[i+j]=F.add[f[i+j]][F.neg[F.mul[c][v]]]
    assert not any(f)
    return F.trim(out)


def count(q):
    F=Field(q); add,mul,neg,inv=F.add,F.mul,F.neg,F.inv
    sub=lambda a,b:add[a][neg[b]]
    two=add[1][1]
    quads=[[v,u,1] for v,u in product(range(q),repeat=2)
           if all(F.eval([v,u,1],x) for x in range(q))]
    assert len(quads)==q*(q-1)//2
    # Precompute nonzero divisors D and invertible P=1+tX.
    configs=[]
    for l in range(1,q):
        j=neg[inv[l]]
        for t in range(q):
            pn=sub(1,mul[j][mul[t][t]])
            if pn:
                configs.append((l,j,t,[1,t] if t else [1],inv[pn]))
    assert len(configs)==(q-1)**2
    nf=0; split=irr=other=0
    for coeff in product(range(q),repeat=5):
        if not coeff[0]:continue
        f=list(coeff)+[1]
        if any(F.eval(f,x)==0 for x in range(1,q)):continue
        if any(not F.rem(f,d) for d in quads):continue
        nf+=1
        E,D,C,B,A=coeff
        for l,j,t,P,ipn in configs:
            d=[1,0,l]
            # Q = X P^2 / f modulo D, where X^2=j.
            jj=mul[j][j]
            f0=add[add[mul[A][jj]][mul[C][j]]][E]
            f1=add[add[jj][mul[B][j]]][D]
            n=sub(mul[f0][f0],mul[j][mul[f1][f1]])
            assert n
            v0=mul[mul[t][two]][j]
            v1=add[1][mul[mul[t][t]][j]]
            q0=mul[inv[n]][sub(mul[v0][f0],mul[j][mul[v1][f1]])]
            q1=mul[inv[n]][sub(mul[v1][f0],mul[v0][f1])]
            Q=F.trim([q0,q1])
            T=div_exact(F,F.sub(F.polymul(Q,f),F.polymul([0,1],F.polymul(P,P))),d)
            tm=F.rem(T,d)+[0,0]
            r0=mul[ipn][sub(tm[0],mul[j][mul[t][tm[1]]])]
            r1=mul[ipn][sub(tm[1],mul[t][tm[0]])]
            R=F.trim([r0,r1])
            S=div_exact(F,F.sub(T,F.polymul(P,R)),d)+[0,0,0]
            assert S[2]==mul[q1][mul[inv[l]][inv[l]]]
            if not r0 or not add[1][r1]:other+=1;continue
            v=mul[S[2]][inv[l]]
            g=[neg[mul[r0][v]],sub(sub(mul[r0][r1],S[0]),v),add[1][r1]]
            roots=[h for h in range(q) if F.eval(g,h)==0]
            # Cross-check every rational root against the original bilinear equations.
            for h in roots:
                ell=mul[inv[r0]][sub(add[S[0]][v],mul[add[1][r1]][h])]
                assert add[mul[ell][add[r0][h]]][h]==S[0]
                assert mul[mul[h][l]][sub(r1,ell)]==S[2]
            if len(roots)==2:split+=1
            elif not roots:irr+=1
            else:other+=1
    assert nf==(q**5-q)//5
    assert split+irr+other==nf*(q-1)**2
    assert all(5*n%(q-1)==0 for n in (split,irr,other))
    print(q,'quintics',nf,'regular split, irreducible, other (normalized)',
          *(5*n//(q-1) for n in (split,irr,other)),'PASS',flush=True)


if __name__=='__main__':
    for q in map(int,sys.argv[1:]):count(q)
