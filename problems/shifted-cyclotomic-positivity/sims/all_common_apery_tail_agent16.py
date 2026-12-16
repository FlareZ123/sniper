from math import gcd,lcm,isqrt
from random import Random

def divs(n):
    ds=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0: ds.update((i,n//i))
    return sorted(ds)

def rep(n,u,v):
    return next(((n-j*v)//u,j) for j in range(min(n//v,u//gcd(u,v)-1)+1) if (n-j*v)%u==0) if n>=0 and any((n-j*v)%u==0 for j in range(min(n//v,u//gcd(u,v)-1)+1)) else None

def coefficients(weights,numerators,K):
    f=[1]+[0]*K
    for w in weights:
        for i in range(w,K+1): f[i]+=f[i-w]
    for w in numerators:
        for i in range(K,w-1,-1): f[i]-=f[i-w]
    return f

def test(C,T,b,c,d,h):
    L,N,U,Z=C-c,C-h,C-b,C-d
    assert L%b==T%c==T%d==T%h==0
    assert 2*max(b,c,d,h)<C
    assert rep(U,d,h) is not None and rep(Z,c,h) is not None
    K=(3*C)//2-b-c-d
    if lcm(d,h)==T:
        assert gcd(gcd(c,d),h)==1 and N%gcd(c,d)==0
        assert (Z-h)%c==0
        shift=Z; cutoff=U; w=c; x,y=d,h; alpha,beta=(Z-h)//c,1
        typ='full-dh'
    else:
        shift=U; cutoff=Z; w=d; x,y=c,h; alpha,beta=rep(U,d,h)
        typ='proper-dh'
    assert alpha>=0 and beta>=0 and alpha*w+beta*h==shift
    J=lcm(x,y)
    S=[rep(n,x,y) is not None for n in range(K+1)]
    A=[i for i in range(K+1) if S[i] and (i<cutoff or not S[i-cutoff])]
    Aset=set(A)
    f=[0]*(K+1)
    labels=set()
    for i in range(L//b):
      for j in range(T//J):
       for s in A:
        base=i*b+j*J+s
        for k in range(max(0,(K-base)//w+1)):
          n=base+k*w
          assert 0<=n<=K
          f[n]+=1
          if n+shift<=K:
            t=(i,j,s+beta*h,k+alpha)
            assert s+beta*h<cutoff and s+beta*h in Aset and t not in labels
            assert i*b+j*J+t[2]+t[3]*w==n+shift
            labels.add(t)
    q=[f[n]-(f[n-shift] if n>=shift else 0) for n in range(K+1)]
    assert min(q)>=0 and q==coefficients((b,c,d,h),(L,T,U,Z),K)
    return typ,len(labels),K+1

rng=Random(20261204); stats={}; examples={}; attempts=0
while sum(v[0] for v in stats.values())<40 and attempts<200000:
    attempts+=1
    T=rng.randint(12,100); ds=divs(T)
    if len(ds)<5: continue
    c,d,h=rng.choices(ds[1:-1],k=3)
    C=rng.randint(max(T+1,2*max(c,d,h)+1),2*T)
    L,N,U,Z=C-c,C-h,0,C-d
    bs=[w for w in divs(L) if 2*w<C]
    if not bs: continue
    b=rng.choice(bs); U=C-b
    if rep(U,d,h) is None or rep(Z,c,h) is None: continue
    if lcm(d,h)==T and (gcd(gcd(c,d),h)>1 or N%gcd(c,d)): continue
    typ,labels,degrees=test(C,T,b,c,d,h)
    if typ not in stats: stats[typ]=[0,0,0]
    stats[typ][0]+=1;stats[typ][1]+=labels;stats[typ][2]+=degrees
    if labels and typ not in examples: examples[typ]=(C,T,b,c,d,h)
print('attempts',attempts,'cases, translations, coefficients',stats,'examples',examples)
assert len(stats)==2 and all(v[1] for v in stats.values())
