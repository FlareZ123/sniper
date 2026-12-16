"""Finite diagnostics for the shared-short scalar transfer theorem.
Enumerates literal root tuples, not just matrices satisfying a proposed normal form.
No dependencies besides Python standard library. The unbounded theorem is analytic.
"""
from itertools import product
from random import Random
from collections import Counter


def rank(rows,p,n=None):
    a=[list(r) for r in rows]
    if n is None:n=len(a[0]) if a else 0
    k=0
    for j in range(n):
        i=next((i for i in range(k,len(a)) if a[i][j]%p),None)
        if i is None:continue
        a[i],a[k]=a[k],a[i]
        v=pow(a[k][j]%p,-1,p)
        a[k]=[(x*v)%p for x in a[k]]
        for i in range(k+1,len(a)):
            if a[i][j]%p:
                v=a[i][j]%p
                a[i]=[(x-v*y)%p for x,y in zip(a[i],a[k])]
        k+=1
        if k==len(a):break
    return k


def polydiff(A,B):
    # B+(X-1)A
    return [b-a+(A[j-1] if j else 0) for j,(a,b) in enumerate(zip(A+[0],B+[0]))]


def coeffs(root,n):
    out=[0]*n
    for _,j in root:out[j]+=1
    return out


def check(p,d,M,c,outputs):
    n=2**d
    roots=[];full=[]
    for a in range(2):
        arr=[];aff=[]
        for t in product(range(p),repeat=d):
            v=tuple((a*c[i]+sum(x*y for x,y in zip(M[i],t)))%p for i in range(d))
            if not any(v):aff.append(t)
            if all(not x or not y for x,y in zip(t,v)):
                j=sum((1<<i) for i,x in enumerate(t) if x)
                arr.append((t,j))
        roots.append(arr);full.append(aff)
    B,A=map(lambda a:coeffs(a,n),roots)
    F=polydiff(A,B)
    K=next(j for j,x in enumerate(F) if x)
    assert 1<=K<=n
    assert all(A[j]==1 and B[j]==int(j==0) for j in range(K))
    m=rank(M,p)
    assert m==d or K<2**(m+1)
    # Check the stronger assertion about every initial principal minor.
    for j in range(K):
        S=[i for i in range(d) if j>>i&1]
        assert rank([[M[i][h] for h in S] for i in S],p)==len(S)
    stats=Counter(blocks=1)
    if all(x==0 for x in F[K+1:]):
        stats['total_monomial']+=1
        assert F[K] in (1,p)
        assert all(B[j]==0 for j in range(1,n) if j!=K)
        assert all(A[j]==0 for j in range(K,n))
        if K<n and F[K]==p and m==d-1 and full[1]:
            # Exact full terminal classification.
            if K==n-1:
                assert d==p
                stats['rank_saving_full_terminal']+=1
    rows=[(c[i],)+tuple(M[i]) for i in range(d)]
    for v in outputs:
        stats['outputs']+=1
        V,U=[coeffs([(t,j) for t,j in rt if (v[0]*a+sum(x*y for x,y in zip(v[1:],t)))%p==0],n) for a,rt in enumerate(roots)]
        G=polydiff(U,V)
        h=next(j for j,x in enumerate(G) if x)
        if h>=K or any(G[h+1:]):continue
        stats['useful_monomial']+=1
        assert G[h]==1
        assert V==[1]+[0]*(n-1)
        assert U==[int(j<h) for j in range(n)]
        assert m>=d-1
        assert h==0 or h&(h-1)==0
        g=K-h
        z=[t for t in full[1] if (v[0]+sum(x*y for x,y in zip(v[1:],t)))%p==0]
        if z:
            assert h and K<2*h and g<2**(d-1)
            stats['paid_half_loss']+=1
        for f in (0,1): # input anchor free/bound in prior row space
            old=[(1,)+(0,)*d] if f else []
            inc=rank(old+rows,p)-f
            sigma=d-inc
            fnew=int(rank(old+rows+[v],p)==rank(old+rows,p))
            assert sigma in (0,1)
            assert g<=2**(d-sigma+f-fnew)
            stats[f'transition_{f}{fnew}_save{sigma}']+=1
    return stats


def main():
    rng=Random(8144273)
    total=Counter()
    for p,d in [(3,1),(3,2),(5,1)]:
        st=Counter()
        for a in product(range(p),repeat=d*d+d):
            M=[a[i*d:(i+1)*d] for i in range(d)]
            c=a[d*d:]
            st+=check(p,d,M,c,product(range(p),repeat=d+1))
        print('exhaustive',p,d,dict(st));total+=st
    # Complete normalized ternary d=3 diagonal/anchor class (all off-diagonals).
    p=3;d=3;st=Counter()
    for a in product(range(p),repeat=d*(d-1)):
        it=iter(a);M=[[1 if i==j else next(it) for j in range(d)] for i in range(d)]
        st+=check(p,d,M,[p-1]*d,product(range(p),repeat=d+1))
    print('normalized exhaustive',p,d,dict(st));total+=st
    for p,d,samples in [(3,3,200),(3,4,150),(5,2,200),(5,3,120),(7,3,60),(5,4,40)]:
        st=Counter()
        for z in range(samples):
            M=[[rng.randrange(p) for j in range(d)] for i in range(d)]
            c=[rng.randrange(p) for i in range(d)]
            if z%3==0: # force many singular charts
                M[-1]=[(M[0][j]+M[-2][j])%p for j in range(d)]
                if z%2==0:c[-1]=(c[0]+c[-2])%p
            out=list(product(range(p),repeat=d+1)) if p**(d+1)<=150 else [tuple(rng.randrange(p) for i in range(d+1)) for _ in range(120)]
            st+=check(p,d,M,c,out)
        print('sampled',p,d,dict(st));total+=st
    # Exact carry examples from the cycle, including rank-defect one full terminal.
    for p in (3,5,7):
        for d in (min(p-1,4),p):
            if p**d>1000000:continue
            M=[[int(i==j)-int((i+1)%d==j) for j in range(d)] for i in range(d)]
            out=[(0,)+tuple(int(i==j) for i in range(d)) for j in range(d)]
            st=check(p,d,M,[-1]*d,out); print('cycle',p,d,dict(st));total+=st
    print('PASS',dict(total))

if __name__=='__main__':main()

# General dependent fresh acting spaces and two-sided gates. These routines
# are called separately below; T embeds the fresh variables w in F_p^d.
def check_general(p,d,T,M,c,N,z,outputs):
    n=2**d;q=len(T[0]);stats=Counter(general_blocks=1)
    roots=[]
    for a in range(2):
        rt=[]
        for w in product(range(p),repeat=q):
            t=[sum(x*y for x,y in zip(row,w))%p for row in T]
            plus=[(c[i]*a+sum(x*y for x,y in zip(M[i],w)))%p for i in range(d)]
            minus=[(z[i]*a+sum(x*y for x,y in zip(N[i],w)))%p for i in range(d)]
            if all(not(plus[i] if t[i] else minus[i]) for i in range(d)):
                rt.append((w,sum((1<<i) for i,x in enumerate(t) if x)))
        roots.append(rt)
    B,A=map(lambda a:coeffs(a,n),roots)
    F=polydiff(A,B);K=next(j for j,x in enumerate(F) if x)
    m=rank(M,p,q)
    assert K<=n and (m==d or K<2**(m+1))
    if K==0:
        stats['general_Kzero']+=1
        return stats
    assert all(A[j]==1 and B[j]==int(j==0) for j in range(K))
    if not any(F[K+1:]):
        stats['general_total_monomial']+=1
        assert F[K] in (1,p)
        assert all(B[j]==0 for j in range(1,n) if j!=K)
        assert all(A[j]==0 for j in range(K,n))
    rows=[(c[i],)+tuple(M[i]) for i in range(d)]
    for v in outputs:
        stats['general_outputs']+=1
        V,U=[coeffs([(w,j) for w,j in rt if (v[0]*a+sum(x*y for x,y in zip(v[1:],w)))%p==0],n) for a,rt in enumerate(roots)]
        G=polydiff(U,V);h=next(j for j,x in enumerate(G) if x)
        if h>=K or any(G[h+1:]):continue
        stats['general_useful_monomial']+=1
        assert G[h]==1 and V==[1]+[0]*(n-1)
        assert U==[int(j<h) for j in range(n)]
        assert h==0 or h&(h-1)==0
        for f in (0,1):
            old=[(1,)+(0,)*q] if f else []
            inc=rank(old+rows,p,q+1)-f
            fnew=int(rank(old+rows+[v],p,q+1)==rank(old+rows,p,q+1))
            assert inc in (m,m+1) and inc<=d
            exponent=inc+f-fnew
            assert exponent>=0 and K-h<=2**exponent,(p,d,T,M,c,N,z,v,K,h,m,inc,f,fnew)
            stats[f'general_transition_{f}{fnew}_inc{inc}']+=1
    return stats


def general_main():
    total=Counter();rng=Random(8144274)
    p=3;d=2;q=1;st=Counter()
    # All one-dimensional subspaces of F_3^2, all active and inactive row pairs.
    for direction in [(1,0),(0,1),(1,1),(1,2)]:
        T=[(x,) for x in direction]
        for a in product(range(p),repeat=2*d):
            M=[(x,) for x in a[:d]];c=a[d:]
            for b in product(range(p),repeat=2*d):
                N=[(x,) for x in b[:d]];z=b[d:]
                st+=check_general(p,d,T,M,c,N,z,product(range(p),repeat=q+1))
    print('general exhaustive dependent',dict(st));total+=st
    for p,d,q,samples in [(3,2,2,500),(3,3,2,500),(3,4,3,300),(5,3,2,400),(5,4,3,150),(7,3,2,200)]:
        st=Counter()
        for j in range(samples):
            while True:
                T=[[rng.randrange(p) for _ in range(q)] for _ in range(d)]
                if rank(T,p,q)==q:break
            M=[[rng.randrange(p) for _ in range(q)] for _ in range(d)]
            c=[rng.randrange(p) for _ in range(d)]
            N=[[rng.randrange(p) for _ in range(q)] for _ in range(d)]
            z=[0]*d if j%4 else [rng.randrange(p) for _ in range(d)]
            if j%3==0: # many compatible inactive filters
                N=[[0]*q for _ in range(d)]
            if j%5==0: # free input may have low-cost active rows
                M=[[0]*q for _ in range(d)]
            out=list(product(range(p),repeat=q+1)) if p**(q+1)<=150 else [tuple(rng.randrange(p) for _ in range(q+1)) for _ in range(100)]
            st+=check_general(p,d,T,M,c,N,z,out)
        print('general sampled',p,d,q,dict(st));total+=st
    print('GENERAL PASS',dict(total))

if __name__=='__main__':general_main()
