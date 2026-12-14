"""Exact F2 diagnostics for bull component theorem (NetworkX only for graph atlas)."""
import networkx as nx

def form(A,q):
    A=A[:]; n=len(A); q=list(q); remain=(1<<n)-1; r=arf=0
    while True:
        x=remain
        while x:
            i=(x&-x).bit_length()-1; x&=x-1
            z=A[i]&remain
            if z: break
        else:
            return r,int(any(q[i] for i in range(n) if remain>>i&1)),arf
        j=(z&-z).bit_length()-1; r+=2; arf^=q[i]&q[j]
        remain &= ~((1<<i)|(1<<j))
        u=A[i]&remain; v=A[j]&remain; x=remain
        while x:
            k=(x&-x).bit_length()-1; x&=x-1
            a=(u>>k)&1; b=(v>>k)&1
            A[k]^=(v if a else 0)^(u if b else 0)
            q[k]^=b*q[i]^a*q[j]^a*b

def thresholds(A):
    n=len(A); c=max(A.count(x) for x in A); c0=max(c,A.count(0)+1)
    r,_,_=form(A,[0]*n)
    q=[(A[0]>>i)&1 for i in range(1,n)]
    B=[(A[i]>>1)^(A[0]>>1)^(((1<<(n-1))-1) if q[i-1] else 0) for i in range(1,n)]
    rA,eA,sA=form(B,q)
    return ((r+2*(c0-1).bit_length(),-1),
            (rA+2*((c-1).bit_length()+eA),-1 if eA else sA))

def fits(t,d,s):
    return d>t[0] or d==t[0] and (t[1]<0 or t[1]==s)

def toggle(A,i,j):
    B=A[:]; B[i]^=1<<j; B[j]^=1<<i; return B

BULL=[14,21,3,1,2]
T=[a^(1<<i) for i,a in enumerate(BULL)]
V=[13,22,31,5,6]
assert all(sum((((a&x).bit_count()&1)<<j) for j,a in enumerate(T))==1<<i for i,x in enumerate(V))
assert V[0]^V[1]^V[2]^V[3]^V[4]==7
ct=[0,0,0]
for F in nx.graph_atlas_g():
    n=len(F)
    if not n:continue
    A=[sum(1<<j for j in F.neighbors(i)) for i in range(n)]
    T=[a^(1<<i) for i,a in enumerate(A)]
    K=[x for x in range(1<<n) if all((x&a).bit_count()%2==0 for a in T)]
    w=next(x for x in range(1<<n) if all((x&a).bit_count()%2 for a in T))
    used=0
    for x in K:used|=x
    elig=w&~used
    twins=len(set(T))<n
    if not (elig or twins):continue
    H=BULL+[a<<5 for a in A]
    H=[a^((1<<len(H))-1)^(1<<i) for i,a in enumerate(H)]
    E=toggle(H,2,3) if twins else toggle(H,0,5+(elig&-elig).bit_length()-1)
    N=toggle(H,0,1)
    f=(w.bit_count()+3)%2
    t=thresholds(H)[f]
    d=t[0]-(2 if t[1]<0 else 0)
    s=0 if t[1]<0 else 1-t[1]
    assert not fits(t,d,s)
    assert fits(thresholds(E)[f],d,s) and fits(thresholds(N)[f],d,s)
    ct[0]+=1;ct[1]+=bool(twins);ct[2]+=bool(elig)
assert ct==[1175,561,1040]
print("PASS",ct)
