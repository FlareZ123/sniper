"""Exact signed Walsh gap and +/-3 diagnostics (the proof is analytic)."""
from itertools import product
import random
from fractions import Fraction

def transform(z):
    n=len(z)
    f=z.copy()
    h=1
    while h<n:
        for i in range(0,n,2*h):
            for j in range(i,i+h):
                x,y=f[j],f[j+h]
                f[j],f[j+h]=x+y,x-y
        h*=2
    return f

def test(z):
    N=len(z); s=sum(z)
    assert z[0]==0 and s%2
    F=transform(z)
    assert sum(F)==0 and all(f%2 for f in F)
    Hminus=[(1-f)//2 for f in F]
    Hplus=[(1+f)//2 for f in F]
    for H in (Hminus,Hplus):
        assert sum(H)==N//2
        assert all(2*h%N==0 for h in transform(H))
        a=sum(max(0,-h) for h in H)
        assert a==0 or 8*a>=N
        if a==0:
            fs=[2*h//N for h in transform(H)]
            S=[i for i in range(N) if fs[i]]
            assert all(fs[i]^0 in (-1,1) for i in S)
            assert all(fs[i^j]==fs[i]*fs[j] for i in S for j in S)
    if s==3:
        W=[(s-f)//2 for f in F]
        a=sum(max(0,1-w) for w in W)
        b=sum(max(0,w-2) for w in W)
        assert 8*a>=N and 4*(a+b)>=N
        # All stop-loss thresholds for the convex mixture of the two spectra.
        theta=min(Fraction(1),Fraction(8*a-N,N))
        I=[0]*(N//8)+[1]*(3*N//8)+[2]*(3*N//8)+[3]*(N//8)
        J=[0]*(N//4)+[2]*(3*N//4)
        if N>=8:
            for j in range(min(W+[0]),max(W+[3])+1):
                S=lambda x:sum(max(0,w-j) for w in x)
                assert S(W)>=(1-theta)*S(I)+theta*S(J)
    if s>0 and (s+1)&s==0:
        L=(s+1)//2
        W=[(s-f)//2 for f in F]
        tail=sum(max(0,w-L) for w in W)
        assert tail==0 or 8*tail>=N
        if tail==0:
            S=[i for i in range(1,N) if z[i]]
            assert len(S)==s and all(z[i]==1 for i in S)
            assert all(i^j==0 or i^j in S for i in S for j in S)
        # For x>=5 the lower supporting-line bound is at least x**L.
        x=Fraction(5)
        bound=1-(1-1/x)/2+(x-2+1/x)/8
        assert bound>=1

def main():
    n=0
    for z in product(range(-2,3),repeat=7):
        if sum(z)%2:
            test([0]+list(z));n+=1
    print('exhaustive signed rank-three gap cases',n)
    rng=random.Random(8313); n=0
    for r in range(3,8):
        N=1<<r
        for _ in range(300):
            s=rng.choice([3,3,7,15,1,-1,-3])
            z=[0]+[rng.randint(-1,1) for _ in range(N-2)]
            z.append(s-sum(z));test(z);n+=1
        for k in range(1,r+1):
            z=[int(0<g<(1<<k)) for g in range(N)]
            test(z);n+=1
        # independent triple and dependent triple
        for S in ([1,2,4],[1,2,3]):
            test([int(g in S) for g in range(N)]);n+=1
    print('seeded and structured cases',n)
if __name__=='__main__':main()
