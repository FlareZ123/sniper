"""Exact multi-orbit tests for order-two fillable-shift mass recovery."""
from fractions import Fraction as F
from random import Random
from itertools import product
from mixed_gap_boundary_agent126 import center,mix,dot,chains,prob


def verify(d,a,pairs,rng):
    s=d//2; A=list(range(0,d*a,d)); B=[]; offsets=[]; groups=[]
    for r,R,S in pairs:
        k=len(R); h=[y-x+1 for x,y in zip(R,S)]; start=len(B)
        B.extend(d*x+r for x in R); B.extend(d*y+r+s for y in S)
        offsets.extend(h+[1-x for x in h]); groups.append((start,k,R,S,h))
    Tset={x+y for x in A for y in B}; assert len(Tset)==len(A)*len(B)
    X=[d*u+s for u in range(a-1) if all(0<=u+h<a for h in offsets)]
    Y=[]; TT=F(0); C2=F(0)
    for (r,_,_),(_,k,R,S,h) in zip(pairs,groups):
        z=[2*x-1 for x in h]; C2+=F(k*(k*k-1),3)
        for p,L in enumerate((R,S)):
            E={j for j in range(k-1) if L[j+1]-L[j]==a}
            TT+=sum(F(sum(z[j] for j in c)**2,len(c)) for c in chains(k,E))
            Y.extend(d*(L[j]+t)+r+p*s for j in E for t in range(1,a))
    if not X or not Y:return 0
    assert TT>=2*len(pairs)
    assert all(all(x+b in Tset for b in B) for x in X)
    assert all(all(y+x in Tset for x in A) for y in Y)
    Ms=[center([[int(r+b in {x+v for v in B}) for r in A] for b in B]) for x in X]
    Ns=[center([[int(r+b in {y+v for v in A}) for r in A] for b in B]) for y in Y]
    Fa2=F(a*(a*a-1),12); k=max(len(R) for _,R,S in pairs); n=max(max(A)-min(A),max(B)-min(B))
    assert n>=d*a*(k-1)
    for _ in range(3):
        U=mix(Ms,prob(rng,len(X)));V=mix(Ns,prob(rng,len(Y))); t=F(rng.randrange(1,20),rng.randrange(1,20))
        Z=tuple(tuple(x+t*y for x,y in zip(u,v)) for u,v in zip(U,V)); ZZ=dot(Z,Z)
        assert ZZ>=TT/(4*Fa2) and C2*ZZ>=t*t
        assert (ZZ/t)**2>=F(18,a*(a*a-1)*k*(k*k-1))
        assert (ZZ/t)**2*n**3>192
    return 3


def main():
    rng=Random(12609); cases=mixes=0
    for d,a in product((4,6,8,10),range(2,8)):
        for trial in range(22):
            pairs=[]
            for r in range(rng.randrange(1,d//2+1)):
                k=rng.randrange(1,7); R=[rng.randrange(3)]; S=[R[0]+rng.randrange(-1,2)]
                for j in range(k-1):
                    if trial%3==0:x=y=0
                    elif trial%3==1:x,y=j%2,1-j%2
                    else:x,y=rng.randrange(3),rng.randrange(3)
                    R.append(R[-1]+a+x);S.append(S[-1]+a+y)
                pairs.append((r,R,S))
            v=verify(d,a,pairs,rng);cases+=bool(v);mixes+=v
    print(f'PASS: {cases} finite even-step multi-orbit supports, {mixes} exact residual/strict constant checks')
if __name__=='__main__':main()
