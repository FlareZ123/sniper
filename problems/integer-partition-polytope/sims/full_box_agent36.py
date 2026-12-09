from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import prod
from random import Random

def collision_free(w,m):
    seen={0}
    for a,b in zip(w,m):
        nxt={x+j*a for x in seen for j in range(b+1)}
        if len(nxt)!=len(seen)*(b+1): return False
        seen=nxt
    return True

def fiber(w,m):
    N=sum(a*b for a,b in zip(w,m)); d=len(w)
    def walk(i,left,p):
        if i==d-1:
            if left%w[i]==0: yield p+(left//w[i],)
            return
        for a in range(left//w[i]+1): yield from walk(i+1,left-a*w[i],p+(a,))
    return {tuple(a-b for a,b in zip(y,m)) for y in walk(0,N,()) if y!=tuple(m)}

def check(w,m,C=None):
    assert collision_free(w,m)
    d=len(w); P=prod(x+1 for x in m); N=sum(x*y for x,y in zip(w,m)); A=[Q(x,x+1) for x in m]
    seen=set(); S=Q(0); Sw=Q(0); E=0; maxbucket=0
    for i,wi in enumerate(w):
        ids=[j for j in range(d) if i!=j]; M=P//(m[i]+1)
        buckets=defaultdict(list)
        for p in product(*(range(m[j]+1) for j in ids)):
            a=sum(w[j]*t for j,t in zip(ids,p)); buckets[a%wi].append(a)
        pairs=sum(len(v)*(len(v)-1)//2 for v in buckets.values()); maxbucket=max(maxbucket,max(map(len,buckets.values())))
        # Independently enumerate all possible external differences, not bucket pairs.
        mass=Q(0)
        for u in product(*(range(-m[j],m[j]+1) for j in ids)):
            q,r=divmod(-sum(w[j]*t for j,t in zip(ids,u)),wi)
            if r or q<=0: continue
            assert q>m[i]
            z=list(u);z.insert(i,q);z=tuple(z)
            assert z not in seen;seen.add(z)
            mu=Q(prod(m[j]+1-abs(t) for j,t in zip(ids,u)),M)
            mass+=mu; S+=mu;Sw+=A[i]*mu
            if C is not None and z not in C:E+=1
        assert mass*M==pairs
        assert wi>=M-pairs
        assert 2*wi*pairs>=M*(M-wi)
    assert N>=P*(sum(A)-Sw)
    assert 2*N*(d+2*S)>=P*d*d
    if C is not None:
        k=len(C);D=fiber(w,m);assert D==set(C)
        assert maxbucket<=2 and not E and N>=P*sum(A)/2
        assert all(sum(z[j] for z in C)==0 for j in range(d))
        assert all(sum(t<0 for t in z)>=2 for z in C)
        a=sorted(A,reverse=True); T2=a[0]*a[1];T3=T2*a[2]
        assert S<=k*T2 and Sw<=k*T3
        assert N>=P*(sum(A)-k*T3)
        assert 2*N*(d+2*k*T2)>=P*d*d
        return N,len(D),len(seen),maxbucket
    return len(seen),maxbucket

def family(k,double):
    r=k-1
    if double:
        a=3*2**(r-1)-1;b=2**r-1
        w=[a]+[a-2**(r-1-i) for i in range(1,r)]+[b]
        m=[1]*r+[2]
    else:
        j=r-1;a=5*2**(r-2)-1;b=2**r-1
        w=[a]+[a+(b-a+(b*2**(j-1) if i>=j else 0))//2**i for i in range(1,r)]+[b]
        m=[1]*k
    D=[[0]*k for _ in range(k)]
    for i in range(1,k):D[0][i]=-1
    D[0][0]=r
    for i in range(1,k):
        D[i][0]=-2 if double and i==r else -1
        D[i][1+i%r]=-1
        if not double and i==r:D[i][r-1]=-1
        D[i][i]=-sum(D[i])
    C=list(zip(*D))
    assert len(set(w))==k and all(sum(a*b for a,b in zip(w,z))==0 for z in C)
    assert all(all(a+b>=0 for a,b in zip(m,z)) for z in C)
    return check(w,m,C)

if __name__=='__main__':
    for k in range(3,9):
        print('one-double',k,family(k,True))
        if k>=4:print('squarefree',k,family(k,False))
    rng=Random(36);cases=mixed=0;maxbucket=0
    for _ in range(15000):
        d=rng.randrange(3,7);w=sorted(rng.sample(range(3,121),d));m=[rng.randrange(1,4) for _ in w]
        if not collision_free(w,m):continue
        _,b=check(w,m);cases+=1;mixed+=max(m)>1;maxbucket=max(maxbucket,b)
        if cases==1000:break
    assert cases==1000
    print('PASS random',cases,'mixed',mixed,'maximum bucket',maxbucket)
    # All multiplicity profiles with P/2^k<5/2 and d>=k>=4.
    for k in range(4,40):
        for r,extras in [(0,()),(0,(2,)),(0,(3,)),(0,(2,2)),(1,())]:
            d=k+r;m=list(extras)+[1]*(d-len(extras));P=prod(x+1 for x in m);A=sorted([Q(x,x+1) for x in m],reverse=True)
            assert Q(P,2**k)<Q(5,2)
            if r or extras in [(3,),(2,2)]:assert P*(sum(A)-k*prod(A[:3]))>=k*(5*2**(k-3)-1)
    print('PASS profile inequalities')
