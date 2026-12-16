"""Exact binary certificate-family test and ternary example for Agent13."""
import itertools

def rank_quad(rows, vals):
    active=list(range(len(rows))); r=alpha=eps=0
    rows=rows[:]; vals=vals[:]
    while active:
        a=active[-1]
        bs=[b for b in active[:-1] if rows[a]>>b&1]
        if not bs:
            eps|=vals[a]; active.pop(); continue
        b=bs[-1]; active.remove(a); active.remove(b); r+=2
        alpha^=vals[a]&vals[b]
        ca=[(rows[i]>>b&1) for i in active]
        cb=[(rows[i]>>a&1) for i in active]
        for i,x,y in zip(active,ca,cb):
            vals[i]^=(x&vals[a])^(y&vals[b])^(x&y)
        for i,x,y in zip(active,ca,cb):
            for j,z,w in zip(active,ca,cb):
                if (x&w)^(y&z): rows[i]^=1<<j
    return r,eps,alpha

def threshold(rows,mode,b=0):
    n=len(rows); c=max(rows.count(r) for r in rows); c0=max(c,rows.count(0)+1)
    if mode=='S':
        r,e,a=rank_quad(rows,[0]*n)
        return r+2*(c0-1).bit_length(),None
    if mode=='Q':
        r,e,a=rank_quad(rows,[b]*n); cap=c0 if b==0 else c
    else:
        vals=[rows[0]>>i&1 for i in range(1,n)]
        M=[sum(((rows[i]>>j&1)^vals[i-1]^vals[j-1])<<(j-1)
               for j in range(1,n)) for i in range(1,n)]
        r,e,a=rank_quad(M,vals); cap=c
    return r+2*((cap-1).bit_length()+e),None if e else a

levels=[i for i,s in enumerate([1,3,1,3,1,3,1]) for _ in range(s)]
m=len(levels); n=2*m
R=[0]*n
for i in range(m):
    for j in range(m):
        if i==j or levels[i]<levels[j]:
            R[i]|=1<<(m+j); R[m+j]|=1<<i
for co in (False,True):
    A=[((1<<n)-1)^(1<<i)^r if co else r for i,r in enumerate(R)]
    for mode,b in [('S',0),('Q',0),('Q',1),('A',0)]:
        d,t=threshold(A,mode,b)
        for s in (0,1):
            D=d if t is not None and t!=s else d-2
            if D<2: continue
            counts=[0,0]
            for i,j in itertools.combinations(range(n),2):
                k=A[i]>>j&1; B=A[:]; B[i]^=1<<j; B[j]^=1<<i
                dt,tt=threshold(B,mode,b)
                if dt<D or (dt==D and (tt is None or s==tt)): counts[k]+=1
            print(co,mode,b,D,s,counts)
            assert not all(counts)

def rank_mod(A,p):
    A=[row[:] for row in A]; r=0
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]%p),None)
        if k is None: continue
        A[r],A[k]=A[k],A[r]
        u=pow(A[r][j],-1,p); A[r]=[u*x%p for x in A[r]]
        for k in range(r+1,len(A)):
            u=A[k][j]%p; A[k]=[(x-u*y)%p for x,y in zip(A[k],A[r])]
        r+=1
        if r==len(A): break
    return r

B=[[1 if i==j else 2 if levels[i]<levels[j] else 0
    for j in range(m)] for i in range(m)]
assert rank_mod(B,3)==13
for i,j,x in [(4,4,0),(4,0,2)]:
    A=[row[:] for row in B]; A[i][j]=x
    assert rank_mod(A,3)==12
    supports=[tuple(v!=0 for v in row) for row in A]
    cols=[tuple(A[i][j]!=0 for i in range(m)) for j in range(m)]
    assert all(map(any,supports+cols))
    assert len(set(supports))==len(set(cols))==m
print('Ternary witnesses: rank 12, distinct nonzero supports')
