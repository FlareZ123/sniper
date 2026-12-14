#!/usr/bin/env python3
"""Exact rank-three projective weight extrema over F3 and F4.
Run: python3 projective_rank3_83.py ./projective_mod4_83
The companion C++ executable emits the complete mod-four residue histograms.
No floating point or symbolic library is used in the certificates.
"""
from itertools import product
from collections import Counter
from math import comb
import subprocess, sys

# (least exponent, consecutive coefficients), omitting zero character.
P3=[(0,(13,)),(0,(4,9)),(0,(1,6,6)),(1,(3,6,4)),(2,(6,4,3)),
    (2,(1,7,3,2)),(3,(2,9,0,2)),(4,(5,6,1,1)),(5,(8,4,0,1)),
    (6,(12,0,0,1)),(6,(3,9,0,1)),(7,(6,6,1)),(8,(9,4))]
ALT3={5:(3,(11,0,0,2))}
P4=[(0,(21,)),(0,(5,16)),(0,(1,8,12)),(1,(3,9,9)),(2,(6,8,7)),
    (3,(10,5,6)),(4,(15,0,6)),(4,(3,12,2,4)),(5,(6,10,2,3)),
    (6,(9,9,0,3)),(6,(1,11,6,1,2)),(7,(2,13,4,0,2)),
    (8,(3,16,0,0,2)),(9,(7,12,0,1,1)),(10,(11,8,1,0,1)),
    (11,(15,5,0,0,1)),(12,(20,0,0,0,1)),(12,(4,16,0,0,1)),
    (13,(8,12,0,1)),(14,(12,8,1)),(15,(16,5))]
ALT4={7:(4,(2,16,0,0,3)),10:(7,(14,5,0,0,2)),11:(8,(19,0,0,0,2))}


def patterns3():
    pts=[g for g in product(range(3),repeat=3) if next((a for a in g if a),0)==1]
    A=[[int(sum(a*b for a,b in zip(t,g))%3!=0) for g in pts] for t in pts]
    # The columns generate every quadratic form: diagonal squares and
    # (t_i+t_j)^2 span the six monomials over F3.
    mons=[tuple(g[i]*g[j]%3 for i in range(3) for j in range(i,3)) for g in pts]
    hist=Counter()
    for cs in product(range(3),repeat=6):
        W=tuple(sum(a*b for a,b in zip(cs,m))%3 for m in mons)
        hist[tuple(W.count(j) for j in range(3))]+=1
        assert all(sum(a*b for a,b in zip(row,W))%3==0 for row in A)
    assert dict(hist)=={(1,6,6):78,(4,0,9):13,(4,3,6):234,(4,6,3):234,
                        (4,9,0):13,(7,3,3):156,(13,0,0):1}
    return hist


def canon(w):
    a=min(w); c=Counter(w); return a,tuple(c[k] for k in range(a,max(w)+1))


def balance(cnt,S):
    L=len(cnt); M=sum(cnt); a=S//M-L+1
    B=sum(c*(a+(i-a)%L) for i,c in enumerate(cnt))
    while B+L*cnt[a%L]<S:
        B+=L*cnt[a%L]; a+=1
    assert (S-B)%L==0 and 0<=(S-B)//L<=cnt[a%L]
    w=[a+(i-a)%L for i,c in enumerate(cnt) for _ in range(c)]
    for j in [j for j,k in enumerate(w) if k==a][:(S-B)//L]:w[j]+=L
    assert len(w)==M and sum(w)==S and max(w)-min(w)<=L
    return canon(w)


def capbalance(cnt,S,lo,hi):
    L=len(cnt);w=[lo+(i-lo)%L for i,c in enumerate(cnt) for _ in range(c)]
    if max(w)>hi or sum(w)>S or sum(a+L*((hi-a)//L) for a in w)<S:return None
    assert (S-sum(w))%L==0
    while sum(w)<S:
        a=min(a for a in w if a+L<=hi);w[w.index(a)]+=L
    assert sum(w)==S and min(w)>=lo and max(w)<=hi
    return canon(w)


def dom(w,v):
    a=min(w[0],v[0]); d=max(w[0]+len(w[1]),v[0]+len(v[1]))-a-1
    c=[0]*(d+1)
    for (b,z),sgn in [(w,1),(v,-1)]:
        for i,k in enumerate(z):c[b+i-a]+=sgn*k
    t=[sum(c[j]*comb(d-j,k-j) for j in range(k+1)) for k in range(d+1)]
    if min(t)<0:return False
    assert (not any(t))==(w==v)
    return True


def var(w,s,Q):
    a,c=w; k=sum((a+i)**2*v for i,v in enumerate(c))
    assert k%Q==0
    return k//Q-(Q-1)*s*s


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):out[i+j]+=c*d
    return tuple(out)


def factor(a,b,shift,scalar,fs):
    a=(0,)*a[0]+a[1];b=(0,)*b[0]+b[1]
    diff=tuple((a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
    out=(0,)*shift+(scalar,)
    for f in fs:out=mul(out,f)
    assert diff==out


def check(Q,pats,base,alts):
    M=Q*Q+Q+1;assert len(pats)=={3:7,4:60}[Q]
    assert sum(pats.values())=={3:729,4:1048576}[Q]
    checks=capped=0
    for s,main in enumerate(base):
        wins=[main]+([alts[s]] if s in alts else [])
        cand={balance(cnt,Q*Q*s) for cnt in pats}
        assert all(w in cand for w in wins)
        assert var(main,s,Q)==s and (s<3 or main[0]>0)
        if s in alts:
            alt=alts[s];assert var(alt,s,Q)==s+2 and alt[0]+len(alt[1])-1>s
        for w in cand:
            assert any(dom(w,v) for v in wins),(Q,s,w)
            checks+=1
        if s in alts:
            for cnt in pats:
                w=capbalance(cnt,Q*Q*s,1,s)
                if w is not None:
                    assert dom(w,main),(Q,s,w)
                    capped+=1
    print('Q',Q,'patterns',len(pats),'exact balanced comparisons',checks,'capped comparisons',capped,'PASS')


if __name__=='__main__':
    check(3,patterns3(),P3,ALT3)
    data=[list(map(int,l.split())) for l in subprocess.check_output([sys.argv[1]],text=True).splitlines()]
    pats={tuple(a[:4]):a[4] for a in data}
    check(4,pats,P4,ALT4)
    sq=(1,-2,1)
    factor(ALT3[5],P3[5],2,1,[sq,(-1,2,2)])
    factor(ALT4[7],P4[7],4,1,[sq,(1,1),(-1,3)])
    factor(ALT4[10],P4[10],6,1,[sq,(-1,1,2,2)])
    factor(ALT4[11],P4[11],7,2,[sq,(-1,1,1,1)])
    print('four scale-transition polynomial identities PASS')
