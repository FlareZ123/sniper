#!/usr/bin/env python3
"""Exact coefficient census of generic mixed (>=3,2) marked contacts."""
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
    quads=[[v,u,1] for v,u in product(range(q),repeat=2)
           if all(F.eval([v,u,1],x) for x in range(q))]
    assert len(quads)==q*(q-1)//2
    squares={mul[x][x] for x in range(1,q)}
    ls=[1] if F.p==2 else [1,next(x for x in range(1,q) if x not in squares)]
    cfg=[]
    for l in ls:
        j=neg[inv[l]]
        for p0,p1 in [(1,t) for t in range(q)]+[(0,1)]:
            pn=sub(mul[p0][p0],mul[j][mul[p1][p1]])
            if pn:
                cfg.append((l,j,p0,p1,F.trim([p0,p1]),inv[pn]))
    nf=mixed=four=both=0
    for coeff in product(range(q),repeat=5):
        if not coeff[0]:continue
        f=list(coeff)+[1]
        if any(F.eval(f,x)==0 for x in range(1,q)):continue
        if any(not F.rem(f,d) for d in quads):continue
        nf+=1
        E,D,C,B,A=coeff
        for l,j,p0,p1,P,ipn in cfg:
            d=[1,0,l]
            jj=mul[j][j]
            f0=add[add[mul[A][jj]][mul[C][j]]][E]
            f1=add[add[jj][mul[B][j]]][D]
            n=sub(mul[f0][f0],mul[j][mul[f1][f1]])
            assert n
            v0=mul[add[mul[p0][p1]][mul[p0][p1]]][j]
            v1=add[mul[p0][p0]][mul[mul[p1][p1]][j]]
            q0=mul[inv[n]][sub(mul[v0][f0],mul[j][mul[v1][f1]])]
            q1=mul[inv[n]][sub(mul[v1][f0],mul[v0][f1])]
            Q=F.trim([q0,q1])
            T=div_exact(F,F.sub(F.polymul(Q,f),F.polymul([0,1],F.polymul(P,P))),d)
            tm=F.rem(T,d)+[0,0]
            r0=mul[ipn][sub(mul[p0][tm[0]],mul[j][mul[p1][tm[1]]])]
            r1=mul[ipn][sub(mul[p0][tm[1]],mul[p1][tm[0]])]
            if r0:continue
            if not add[p0][r1]:both+=1;continue
            mixed+=1
            R=F.trim([r0,r1])
            S=div_exact(F,F.sub(T,F.polymul(P,R)),d)+[0,0,0]
            if add[S[0]][mul[S[2]][inv[l]]]==0:
                assert S[2]
                four+=1
    assert nf==(q**5-q)//5
    typ=len(ls)
    assert all(5*n%typ==0 for n in (mixed,four,both))
    mixed,four,both=(5*n//typ for n in (mixed,four,both))
    if F.p==2:
        eps=(-1)**F.n
        expected=q**5-q**4-q**2-q+1+eps
        assert mixed==expected,(mixed,expected)
        expected_four=q**4-q**3+eps*(q**2+q)-2
        assert four==expected_four,(four,expected_four)
    else:
        delta=1 if F.p==3 else (0 if F.p==5 else 2*int((5%F.p) in squares))
        expected=q**5-q**4-q**2+q**2*int(F.p==3)-q+delta
        assert mixed==expected,(mixed,expected)
    print(q,'quintics',nf,'mixed, 4+2, 3+2+1, 3+3:',mixed,four,mixed-four,both,flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:]):count(q)
