"""Literal GF(32) projective witnesses, plus all small scalar cases.
The 36-point KM arc is De Boeck--Van de Voorde Theorem 4.4 with
alpha=(1,2,4), in GF(2)[X]/(X^5+X^2+1).  No search completeness claim
is based on these witnesses; the upper-end exclusion is analytic.
"""
from collections import Counter
from itertools import combinations, product

Q = 32
MOD = 37

def mul(x,y):
    z=0
    while y:
        if y&1: z ^= x
        y >>= 1
        x <<= 1
        if x&Q: x ^= MOD
    return z

def tr(x):
    a=x; z=x
    for _ in range(4):
        a=mul(a,a); z ^= a
    assert z in (0,1)
    return z

points = [(1,y,z) for y in range(Q) for z in range(Q)] + [(0,1,z) for z in range(Q)] + [(0,0,1)]
lines = points

def inc(p,l):
    return mul(p[0],l[0]) ^ mul(p[1],l[1]) ^ mul(p[2],l[2]) == 0

def occ(S):
    return [sum(inc(p,l) for p in S) for l in lines]

def cost(n):
    return max(0,n-1)*max(0,n-2)//2

def deficit(S):
    a=occ(S)
    assert len(S)==Q+1
    assert Q*(Q-1)//2-a.count(0)==sum(map(cost,a))
    return sum(map(cost,a))

def km():
    al=(1,2,4)
    be=tuple(next(x for x in range(Q) if tuple(tr(mul(a,x)) for a in al)==tuple(int(i==j) for i in range(3))) for j in range(3))
    S=[s for s in range(Q) if not any(tr(mul(a,s)) for a in al)]
    E=[(0,1,s) for s in range(Q) if not any(tr(mul(mul(a,a),s)) for a in al)]
    for x,y,z in product(range(2),repeat=3):
        f=(x^y^z^(y&z),y^z^(x&z),z^(x&y))
        b=(x*al[0])^(y*al[1])^(z*al[2]); c=(f[0]*be[0])^(f[1]*be[1])^(f[2]*be[2])
        E.extend((1,b,c^s) for s in S)
    assert len(set(E))==Q+4
    assert set(occ(E))=={0,2,4}
    return E

def hyperoval():
    H=[(1,x,mul(x,x)) for x in range(Q)]+[(0,1,0),(0,0,1)]
    assert len(set(H))==Q+2 and set(occ(H))=={0,2}
    return H

def make_witnesses():
    H=hyperoval(); E=km()
    oh=occ(H); oe=occ(E)
    blocks=[[p for p in E if inc(p,l)] for l,t in zip(lines,oe) if t==4]
    assert len(blocks)==9 and len(set(sum(blocks,[])))==36
    W={0:H[1:]}
    def build(base,R,A): return [x for x in base if x not in R]+list(A)
    for rs in ([blocks[0][0],blocks[1][0],blocks[2][0]],blocks[0][:2]+blocks[1][:1],blocks[0][:3]):
        S=build(E,rs,[]); W[deficit(S)]=S
    l=next(l for l,t in zip(lines,oh) if t==0)
    P,Qp=[p for p in points if inc(p,l)][:2]
    def match(P):
        return {frozenset(p for p in H if inc(p,l)) for l,t in zip(lines,oh) if t==2 and inc(P,l)}
    MP,MQ=match(P),match(Qp)
    assert len(MP)==len(MQ)==17 and not MP&MQ
    for R in combinations(H,2):
        R=frozenset(R); d=Q//2 if R in MP else Q//2-1
        if d not in W: W[d]=build(H,R,[P])
        if Q//2 in W and Q//2-1 in W: break
    for R in combinations(H,3):
        R=frozenset(R); d=Q-4+int(any(e<=R for e in MP))+int(any(e<=R for e in MQ))
        if d not in W: W[d]=build(H,R,[P,Qp])
        if all(d in W for d in range(Q-4,Q-1)): break
    l=next(l for l,t in zip(lines,oh) if t==2)
    P,Qp=[p for p in points if inc(p,l) and p not in H][:2]
    MP,MQ=match(P),match(Qp)
    common=next(iter(MP&MQ)); U=[p for p in H if p not in common]
    R=next(R for R in combinations(U,3) if any(e<=frozenset(R) for e in MP) and any(e<=frozenset(R) for e in MQ))
    W[Q-1]=build(H,R,[P,Qp])
    P=next(p for p in points if p not in E and not any(t==4 and inc(p,l) for l,t in zip(lines,oe)))
    R=[]
    for _ in range(4):
        r=next(r for r in E if r not in R and not any(r in B and any(x in B for x in R) for B in blocks) and not any(inc(r,l) and any(inc(x,l) for x in R) and inc(P,l) for l,t in zip(lines,oe) if t==2))
        R.append(r)
    W[5*Q//4-7]=build(E,R,[P])
    for d,S in sorted(W.items()): assert deficit(S)==d
    return H,E,W

def scalar_checks():
    for m in range(8,100):
        q=4*m
        assert 6*q-27 < 6*(q-4)
        assert 6*m-11 > 5*m-7
        assert 5*m-7 > 4*m-1
        assert 3*m < 4*m-4
        cs=[]
        for a in range(6):
            for r in range(6):
                if r+a<=5 and r-a>=1 and (r-a)%2:
                    cs.append((r-a,r,a))
        assert set(cs)=={(1,1,0),(1,2,1),(1,3,2),(3,3,0),(3,4,1),(5,5,0)}
    for t in range(1000):
        assert t*max(0,t-2)+(int(t%2==1) if t>=3 else 0)<=4*cost(t)
        if t%2==0:
            assert 8*cost(t)>=3*t*max(0,t-2)
            for r in range(t+1):
                assert max(0,t-r-1)+r>=t//2

if __name__=='__main__':
    H,E,W=make_witnesses()
    scalar_checks()
    print('H occupancy',Counter(occ(H)))
    print('E occupancy',Counter(occ(E)))
    print('witness deficits',sorted(W))
    print('PASS')
    import json
    print(json.dumps({'hyperoval':H,'km':E,'witnesses':W},separators=(',',':')))
