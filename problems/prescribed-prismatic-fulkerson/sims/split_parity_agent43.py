"""Exact response tests and constructive degree-mismatch certificate.
Run next to module_response_agent43.py (standard library only).
"""
from itertools import product, combinations
from collections import deque
from random import Random
from module_response_agent43 import indices, det, orbit, has, xsum, defect, shortest, prism

V=range(4); N=range(1,4)

def parity(x): return x.bit_count() & 1

def linear(rows,n):
    """Rows contain coefficient bits and RHS in bit n."""
    piv={}; allv=(1<<n)-1
    for a in rows:
        while a&allv:
            h=(a&-a).bit_length()-1
            if h in piv:a^=piv[h]
            else:piv[h]=a;break
        else:
            if a>>n:return None
    z=0
    for h in sorted(piv,reverse=True):
        if (piv[h]>>n)^parity(piv[h]&z):z|=1<<h
    assert all(parity(a&z)==a>>n for a in piv.values())
    return z

def odd(A): return sum(parity(a)<<i for i,a in enumerate(A))

def induced_odd(A,W):return sum(parity(A[i]&W)<<i for i in indices(W))

def even_bipartition(A,C):
    n=len(A)
    rows=[]
    for i in indices(C):
        a=A[i]&C; d=parity(a)
        rows.append(a^(d<<i)^(d<<n))
    z=linear(rows,n)
    assert z is not None and not(z&~C)
    assert induced_odd(A,z)==induced_odd(A,C^z)==0
    return z

def mismatch_witness(A,T,W=None):
    """Sufficient criterion; None only means no tested induced W."""
    full=(1<<len(A))-1; D=odd(A)^T
    if W is None:
        if not D:W=0
        elif D.bit_count()==2:
            p,q=indices(D);path=shortest(A,p,q,full)
            if path is None:return None
            W=sum(1<<i for i in path)
        else:return None
    if induced_odd(A,W)!=D:return None
    C=full^W;Z=even_bipartition(A,C)
    c=[1 if W>>i&1 else 2 if Z>>i&1 else 3 for i in range(len(A))]
    assert defect(A,c)==T
    return c

def boundary_table(A,B,T):
    W={}
    for c in product(N,repeat=len(A)):
        P=xsum(c[i] for i in indices(B))
        for t in V:
            d=sum(det(c[i],xsum(c[j] for j in indices(a))^(t if B>>i&1 else 0))<<i for i,a in enumerate(A))
            if d==T:W[P,t]=c
    m=0
    for p,t in W:m|=1<<orbit(p,t)
    assert all(has(m,p,t)==((p,t) in W) for p,t in product(V,repeat=2))
    return m,W

def split_join(A,B,X,Y):
    """Join sides A,B on the complete bipartite boundary X,Y."""
    k=len(A)
    return [a|((Y<<k) if X>>i&1 else 0) for i,a in enumerate(A)]+[(b<<k)|(X if Y>>j&1 else 0) for j,b in enumerate(B)]

def swap_mask(m):return (m&~6)|((m&2)<<1)|((m&4)>>1)

def aug(A,X):return [a|(((X>>i)&1)<<len(A)) for i,a in enumerate(A)]+[X]

def split_combine(a,b,k):
    W={}
    for x,y,t in product(V,repeat=3):
        if k==0:p=x^y;s=t;u=t
        elif k==1:p=x^y;s=t^y;u=t^x
        else:p=x;s=t^y;u=x
        if has(a,x,s) and has(b,y,u):W[p,t]=(x,s,y,u)
    m=0
    for p,t in W:m|=1<<orbit(p,t)
    assert all(has(m,p,t)==((p,t) in W) for p,t in product(V,repeat=2))
    return m,W

def tree_build(k,L,R):
    A,X=L;B,Y=R;h=len(A)
    return (A+[b<<h for b in B] if k==0 else split_join(A,B,X,Y), X if k==2 else X|(Y<<h))

def tree_table(tree,T):
    if type(tree)==int:
        m=16 if T>>tree&1 else 10
        return m,{(p,t):{tree:p} for p,t in product(V,repeat=2) if has(m,p,t)}
    k,l,r=tree;a,L=tree_table(l,T);b,R=tree_table(r,T);m,W=split_combine(a,b,k)
    return m,{(p,t):L[x,s]|R[y,u] for (p,t),(x,s,y,u) in W.items()}

def random_graph(n,rng):
    A=[0]*n
    for i,j in combinations(range(n),2):
        if rng.randrange(2):A[i]|=1<<j;A[j]|=1<<i
    return A

def all_connected(A):
    if not A:return True
    W=1;old=0
    while old!=W:
        old=W
        for i in indices(W):W|=A[i]
    return W==(1<<len(A))-1

def exact_counts(A,T):
    p,q=indices(T);r=[0,0]
    for c in product(N,repeat=len(A)):
        if defect(A,c)==T:
            assert len(set(c))==3
            r[c[p]!=c[q]]+=1
    assert all(x%6==0 for x in r)
    return tuple(x//6 for x in r)

def cyclic6(blue):
    n=len(blue); full=(1<<n)-1
    def intervals(order):return {sum(1<<order[(i+j)%n] for j in range(k)) for i in range(n) for k in range(2,n)}
    return not any((a^b).bit_count()<=1 and (a&b).bit_count()>=2 and (full&~(a|b)).bit_count()>=2 for a in intervals(list(range(n))) for b in intervals(blue))

def split_prime(A):
    n=len(A); full=(1<<n)-1
    for U in range(1,full,2):
        C=full^U
        if min(U.bit_count(),C.bit_count())<2:continue
        rows={A[i]&C for i in indices(U)}-{0}
        if len(rows)<=1:return False
    return True

def literal_prism_classes(blue,c):
    n=len(blue);single={};D=[]
    for layer,order in enumerate((list(range(n)),blue)):
        q=[layer*n+v for v in order[1:]]
        for i in range(0,n-1,2):single[q[i]]=q[i+1];single[q[i+1]]=q[i]
        D += [(q[i],q[i+1]) for i in range(1,n-2,2)]+[(q[0],q[-1])]
    u=start=min(single);C=[]
    while True:
        C += [u,single[u]];u=(single[u]+n)%(2*n)
        if u==start:break
    assert len(C)==2*(n-1)
    types={v:c[i] for i,pair in enumerate(D) for v in pair};col=0;classes=[[],[],[],[],[0]]
    for i,v in enumerate(C):
        w=C[(i+1)%len(C)];col^=types[v]
        if v//n!=w//n:
            assert v%n==w%n;classes[col].append(v%n)
    assert col==0 and sorted(x for S in classes for x in S)==list(range(n))
    for order in (list(range(n)),blue):
        for S in classes:
            ids=sorted(order.index(x) for x in S);assert ids
            assert all((b-a)%n%2 for a,b in zip(ids,ids[1:])) and (ids[0]+n-ids[-1])%2
    return [sorted(S) for S in classes]

def tests():
    rng=Random(435003)
    checked=0
    for _ in range(1000):
        n=rng.randrange(2,31);A=random_graph(n,rng)
        if not all_connected(A):continue
        assert mismatch_witness(A,odd(A)) is not None
        p,q=rng.sample(range(n),2)
        assert mismatch_witness(A,odd(A)^(1<<p)^(1<<q)) is not None
        checked+=2
    states=[{10},{16},set()]
    while True:
        old=[set(s) for s in states]
        for i,j in product(range(3),repeat=2):
            if i+j>2:continue
            for a,b,k in product(old[i],old[j],range(3)):
                states[i+j].add(split_combine(a,b,k)[0])
        if old==states:break
    assert states==[{7,10,11,13,14,15},{16},{6,7,10,11,12,13,14,15}]
    def grow(l,r):
        if r-l==1:return l,([0],1)
        h=rng.randrange(l+1,r);L,A=grow(l,h);R,B=grow(h,r);k=rng.randrange(3)
        return (k,L,R),tree_build(k,A,B)
    tables=0
    for _ in range(150):
        n=rng.randrange(2,7);tree,(A,B)=grow(0,n)
        for T in (0,*[1<<v for v in range(n)],*[(1<<u)|(1<<v) for u,v in combinations(range(n),2)]):
            m,W=tree_table(tree,T);m0,W0=boundary_table(A,B,T);assert m==m0 and W.keys()==W0.keys()
            for (p,t),c in W.items():
                cc=[c[i] for i in range(n)];assert xsum(cc[i] for i in indices(B))==p
                assert sum(det(cc[i],xsum(cc[j] for j in indices(a))^(t if B>>i&1 else 0))<<i for i,a in enumerate(A))==T
            if T.bit_count()==1:assert m==16
            tables+=1
    splits=0
    for _ in range(350):
        n,k=rng.randrange(1,5),rng.randrange(1,5);A=random_graph(n,rng);B=random_graph(k,rng)
        X=rng.randrange(1,1<<n);Y=rng.randrange(1,1<<k)
        T=rng.randrange(1<<n);U=rng.randrange(1<<k)
        m,_=boundary_table(A,X,T);l,_=boundary_table(B,Y,U)
        H=split_join(A,B,X,Y);target=T|(U<<n)
        answer=any(defect(H,c)==target for c in product(N,repeat=n+k))
        assert answer==bool(m&swap_mask(l));splits+=1
        p,q=rng.randrange(n),rng.randrange(k)
        m,_=boundary_table(A,X,1<<p);l,_=boundary_table(B,Y,1<<q)
        assert bool(m&16)==any(defect(aug(A,X),c)==((1<<p)|(1<<n)) for c in product(N,repeat=n+1))
        assert bool(l&16)==any(defect(aug(B,Y),c)==((1<<q)|(1<<k)) for c in product(N,repeat=k+1))
        assert (bool(m&l&16))==any(defect(H,c)==((1<<p)|(1<<(n+q))) for c in product(N,repeat=n+k));splits+=1
    blue=[0,7,2,5,10,3,8,1,6,9,4];A,T=prism(blue)
    assert A==[748,888,945,963,486,407,795,573,126,207] and T==528
    assert not odd(A) and min(a.bit_count() for a in A)>=4 and split_prime(A) and cyclic6(blue)
    assert not (A[4]&(1<<9))
    assert exact_counts(A,T)==(8,0)
    c=mismatch_witness(A,T);assert c is not None
    classes=literal_prism_classes(blue,c)
    print('literal five spoke classes',classes)
    print('PASS',checked,'mismatch witnesses;',tables,'exact split response tables;',splits,'cut factorizations; strict prism witness',c)

if __name__=='__main__':tests()
