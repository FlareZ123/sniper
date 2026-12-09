"""Exact replay of global balancing and quadratic Pareto lower bound."""
from functools import lru_cache
from itertools import product
from random import Random
from math import comb

def mul(A,B):
    C=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):C[i+j]+=a*b
    return tuple(C)

@lru_cache(None)
def local(lengths):
    F=[0]*(sum(lengths)-len(lengths)+2)
    for white in product(*(range(l+1) for l in lengths)):
        if sum(w==l for w,l in zip(white,lengths))<=1:F[sum(white)]+=1
    return tuple(F)

def Qfast(lengths):
    A=(1,);B=(0,)
    for l in lengths:
        U=(1,)*l
        AA=mul(A,U);BB=list(mul(B,U));BB.extend([0]*(len(AA)+1-len(BB)))
        for i,a in enumerate(A):BB[i+l]+=a
        A,B=AA,tuple(BB)
    return tuple((A[i] if i<len(A) else 0)+b for i,b in enumerate(B))

@lru_cache(None)
def q(g,e):
    a,b=divmod(e,g);return Qfast((a+1,)*(g-b)+(a+2,)*b)

def comps(n,k):
    if k==1:
        if n>=0:yield (n,)
        return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b

def partitions(n,a=1):
    if n==0:yield ();return
    for k in range(a,n+1):
        for r in partitions(n-k,k):yield (k,)+r

def profile_polys(p,s,balanced=False):
    for G in partitions(p):
        k=len(G)
        if k>s or (k>1 and sum(g>=2 for g in G)<2):continue
        h,r=divmod(s+p-k,p)
        if balanced:
            Eiter=(tuple(g*(h-1)+t for g,t in zip(G,T)) for T in comps(r,k) if all(t<=g for g,t in zip(G,T)))
        else:Eiter=comps(s-k,k)
        for E in Eiter:
            if any(G[i]==G[i+1] and E[i]>E[i+1] for i in range(k-1)):continue
            F=(1,)
            for g,e in zip(G,E):F=mul(F,q(g,e))
            yield F,tuple(zip(G,E))

def maximal(p,s,balanced=False):
    D={}
    for F,P in profile_polys(p,s,balanced):D.setdefault(F,[]).append(P)
    M=[]
    for F in sorted(D,key=sum,reverse=True):
        if not any(all(x>=y for x,y in zip(G,F)) for G,_ in M):M.append((F,D[F]))
    return M

def lower(p,n):
    B=(p+1)//3
    L=B
    for k in range(1,B+1):
        g,t=divmod(p,k);m=k-t
        if t==0:continue
        u=p-(n-k)%p
        z,w=divmod(u,k)
        x0=min(g*m,m*z+min(w,m))
        xmax=min(u,g*m)
        assert xmax>=x0
        L+=xmax-x0
    return L

def Cmin(x,k):
    z,w=divmod(x,k);return k*comb(z,2)+z*w

def exact_transfer_replay():
    rng=Random(261203);N=20000
    for _ in range(N):
        a=[rng.randrange(1,7) for _ in range(rng.randrange(1,5))]
        b=[rng.randrange(1,7) for _ in range(rng.randrange(1,5))]
        a[0]=b[0]+rng.randrange(2,5)
        F=mul(local(tuple(sorted(a))),local(tuple(sorted(b))))
        assert Qfast(tuple(a))==local(tuple(sorted(a))) and Qfast(tuple(b))==local(tuple(sorted(b)))
        a[0]-=1;b[0]+=1
        G=mul(local(tuple(sorted(a))),local(tuple(sorted(b))))
        assert len(F)==len(G) and F!=G and all(x<=y for x,y in zip(F,G))
    print(N,'strict cross-bud transfers')

def frontier_replay():
    count=0
    for p in range(5,151):
        for k in range(2,(p+1)//3+1):
            g,t=divmod(p,k);m=k-t
            if t==0:continue
            for u in range(1,p+1):
                lo=max(0,u-(g+1)*t);hi=min(u,g*m)
                z,w=divmod(u,k);x0=min(g*m,m*z+min(w,m))
                vals=[Cmin(x,m)+Cmin(u-x,t) for x in range(lo,hi+1)]
                best=min(vals)
                assert x0==max(x for x,v in zip(range(lo,hi+1),vals) if v==best)
                assert all(a<b for a,b in zip(vals[x0-lo:],vals[x0-lo+1:]))
                assert hi-x0>=min(m,t,u-m,(g-1)*k+m-u)
                count+=1
    print(count,'exact discrete short-allocation frontier checks')

def coefficient_replay():
    rng=Random(261204)
    for _ in range(3000):
        p=rng.randrange(5,20);k=rng.randrange(1,(p+1)//3+1);g,t=divmod(p,k);m=k-t
        h=rng.randrange(2,5);sizes=[g]*m+[g+1]*t
        short=[rng.randrange(v+1) for v in sizes];F=(1,);unrestricted=(1,);lead=1
        for v,s in zip(sizes,short):
            e=v*h-s;F=mul(F,q(v,e));lead*=v
            for l in [h]*s+[h+1]*(v-s):unrestricted=mul(unrestricted,(1,)*(l+1))
        assert unrestricted[2*h]-F[2*h]==sum(comb(s,2) for s in short)
        G=(1,)
        for v in sizes:G=mul(G,q(v,v*h))
        assert G[-h-1]-F[-h-1]==sum((lead//v)*(v-1)*s for v,s in zip(sizes,short))
    print('3000 exact low/high coefficient identities')

def profile_replay():
    cases=profiles=0
    for p in range(4,11):
        for s in range(1,19):
            M=maximal(p,s);B=maximal(p,s,True)
            assert {F for F,P in M}=={F for F,P in B}
            assert all(max(1+(e+g-1)//g for g,e in P)-min(1+e//g for g,e in P)<=1 for F,L in M for P in L)
            cases+=1;profiles+=sum(1 for _ in profile_polys(p,s))
    print(cases,'exact maximal-profile cells;',profiles,'locally balanced profiles checked')

def short_swap_and_singleton_replay():
    nswap=nmerge=0
    for h in range(1,5):
        for g in range(1,7):
            for k in range(g,8):
                for a in range(g):
                    for b in range(a+1,k+1):
                        A=(h,)*a+(h+1,)*(g-a);B=(h,)*b+(h+1,)*(k-b)
                        F=mul(Qfast(A),Qfast(B))
                        G=mul(Qfast((h,)*(a+1)+(h+1,)*(g-a-1)),Qfast((h,)*(b-1)+(h+1,)*(k-b+1)))
                        assert len(F)==len(G) and all(f<=q for f,q in zip(F,G))
                        assert (F==G)==(g==k and b==a+1)
                        nswap+=1
    rng=Random(261205)
    for _ in range(5000):
        ls=tuple(rng.randrange(1,8) for _ in range(rng.randrange(1,7)))
        l=rng.randrange(1,9);F=mul(Qfast(ls),(1,)*(l+1));G=Qfast(ls+(l+1,))
        assert len(F)==len(G) and F!=G and all(f<=q for f,q in zip(F,G));nmerge+=1
    print(nswap,'short-label swaps;',nmerge,'singleton merge checks')

def exact_small_and_balanced_classes():
    for n in range(5,151):
        M=maximal(4,n-4,True)
        assert len(M)==1 and len(M[0][1])==(2 if n==6 else 1)
    print('146 four-leaf greatest profile checks')
    for n in range(6,101):
        M=maximal(5,n-5,True)
        assert len(M)==(1 if n<=8 else 2+(n%5==0)),(n,M)
    print('95 five-leaf maximal count checks')
    cells=0
    for p in range(5,14):
        B=(p+1)//3
        for n in range(2*p+B,3*p+B):
            M=maximal(p,n-p,True)
            observed=set(F for F,P in M);explicit=set()
            for k in range(1,B+1):
                h,r=divmod(n-k,p);u=p-r;g,t=divmod(p,k);m=k-t
                z,w=divmod(u,k);x0=min(g*m,m*z+min(w,m));xm=min(u,g*m)
                for x in range(x0,xm+1):
                    shorts=[x//m]*(m-x%m)+[x//m+1]*(x%m);sizes=[g]*m
                    if t:
                        y=u-x;shorts+=[y//t]*(t-y%t)+[y//t+1]*(y%t);sizes+=[g+1]*t
                    else:assert x==u
                    F=(1,)
                    for v,s in zip(sizes,shorts):F=mul(F,q(v,v*h-s))
                    assert F in observed,(p,n,k,x)
                    explicit.add(F)
            assert len(explicit)==lower(p,n)
            cells+=1
    print(cells,'cells: all explicit lower-bound polynomials globally maximal')

if __name__=='__main__':
    exact_transfer_replay();coefficient_replay();frontier_replay();profile_replay();short_swap_and_singleton_replay();exact_small_and_balanced_classes()
