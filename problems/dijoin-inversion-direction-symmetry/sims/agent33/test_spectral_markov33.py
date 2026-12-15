"""Literal rank-one Weyr transition and conditional tail comparisons."""
from collections import Counter
from random import Random
from spectral_markov33 import transition3,correction,transfer3
from spectral_weyr33 import transfer2
from spectral_pair33 import correction as old
from test_spectral_rankone33 import make_H,params,swap,matvec

def literal(n,bits):
    H=make_H(n,bits);a,k,x,y=params(H)
    S=sum((-1 if (swap(z,n)&matvec(H,z)).bit_count()%2 else 1) for z in range(1<<(2*n)))
    sigma=S//(1<<n);expected=transition3(n,a,k,x,y,sigma)
    assert expected is not None,(n,a,k,x,y,sigma)
    actual=Counter();E=[z for z in range(1<<(2*n)) if matvec(H,z)==0]
    F=[z for z in range(1<<(2*n)) if matvec(H,z)==z]
    exact=Counter();count=0
    for z in range(1<<(2*n)):
        phi=swap(z,n);H1=tuple(r^(phi if (z>>i)&1 else 0) for i,r in enumerate(H))
        a1,k1,x1,y1=params(H1);actual[a1,k1,x1]+=1
        if any((phi&e).bit_count()%2 for e in E) and any((phi&f).bit_count()%2 for f in F):
            exact[a1,k1,x1]+=1;count+=1
    expected=dict(expected)
    for a1,k1 in {(u,v) for u,v,w in actual} | {(u,v) for u,v,w in expected}:
        for h in range(a1+2):
            l=sum(C for (u,v,w),C in actual.items() if (u,v)==(a1,k1) and w>=h)
            r=sum(C for (u,v,w),C in expected.items() if (u,v)==(a1,k1) and w>=h)
            assert l<=r and (h!=0 or l==r),(n,bits,(a,k,x,y,sigma),a1,k1,h,l,r,actual,expected)
    # Only both-nonzero flags decrease a: the corresponding cap is exact.
    assert {key:C for key,C in expected.items() if key[0]==a-1}==dict(exact)
    return count

def check_laws():
    rng=Random(3301216);forms=updates=exact=0
    for n in range(1,6):
        N=2*n;m=N*(N+1)//2
        sample=range(1<<m) if n<=2 else (rng.getrandbits(m) for _ in range(250 if n==3 else 100))
        for bits in sample:
            exact+=literal(n,bits);forms+=1;updates+=1<<N
    print('Weyr transition checks:',forms,updates,exact,flush=True)

def check_bounds():
    cases=better=0
    for n in range(2,13):
        for a in range(n+1):
            for k in range(min(2,n-a)+1):
                for j in range(1,min(4,n)):
                    for p in (1,2):
                        x=min(a,n-a-k)
                        u=transfer3(n,a,k,j,p,x);v=transfer2(n,a,k,j,p,x)
                        assert 0<=u<=v,(n,a,k,j,p,x,u,v)
                        z=correction(n,a,k,j,p,x);w=old(n,a,k,j,p,x)
                        assert 0<=z<=w
                        cases+=1;better+=z<w
    print('correction comparisons:',cases,better,flush=True)
    for cell in ((25,18,0,4,2),(30,24,0,3,2),(35,28,0,3,2),(45,22,1,3,2,7)):
        w=old(*cell);z=correction(*cell);print(cell,w.bit_length(),z.bit_length(),flush=True)

if __name__=='__main__':check_laws();check_bounds()
