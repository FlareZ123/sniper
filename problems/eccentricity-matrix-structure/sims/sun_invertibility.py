"""Exact binary-sun invertibility/inertia criteria, Agent 8.
No dependencies; Python 3.10+. Run this file for regression tests.
"""
from itertools import product
from fractions import Fraction

def direct(h):
    g=len(h); vs=[(i,0) for i in range(g)]+[(i,1) for i in range(g) if h[i]]
    D=[[0 if i==j and a==b else 1 if i==j else a+b+min((i-j)%g,(j-i)%g)
        for j,b in vs] for i,a in vs]
    e=[max(row) for row in D]
    return [[v if v==e[i] or v==e[j] else 0 for j,v in enumerate(row)] for i,row in enumerate(D)]

def det(A):
    a=[list(row) for row in A]; n=len(a); last=1; sgn=1
    if not n: return 1
    for k in range(n-1):
        if a[k][k]==0:
            r=next((r for r in range(k+1,n) if a[r][k]),None)
            if r is None: return 0
            a[k],a[r]=a[r],a[k]; sgn=-sgn
        p=a[k][k]
        for i in range(k+1,n):
            q=a[i][k]
            for j in range(k+1,n):
                z=p*a[i][j]-q*a[k][j]; assert z%last==0
                a[i][j]=z//last
            a[i][k]=0
        last=p
    return sgn*a[-1][-1]

def inertia(A):
    A=[[Fraction(x) for x in row] for row in A]; p=m=z=0
    while A:
        n=len(A); i=next((i for i in range(n) if A[i][i]),None)
        if i is not None:
            d=A[i][i]; p+=d>0; m+=d<0
            ids=[j for j in range(n) if j!=i]
            A=[[A[j][k]-A[j][i]*A[i][k]/d for k in ids] for j in ids]
        else:
            e=next(((i,j) for i in range(n) for j in range(i+1,n) if A[i][j]),None)
            if e is None: z+=n; break
            i,j=e; d=A[i][j]; p+=1; m+=1
            ids=[k for k in range(n) if k not in e]
            A=[[A[x][y]-(A[x][i]*A[j][y]+A[x][j]*A[i][y])/d for y in ids] for x in ids]
    return p,m,z

def components(adj):
    seen=set()
    for v in adj:
        if v in seen: continue
        C={v}; stack=[v]; seen.add(v)
        while stack:
            x=stack.pop()
            for y in adj[x]:
                if y not in seen: seen.add(y); C.add(y); stack.append(y)
        yield C

def even_inertia(h):
    g=len(h); assert g>=4 and g%2==0; k=g//2
    if k==2: return [(2,2,0),(2,3,0),(3,3,0),(3,3,1),(4,4,0)][sum(h)]
    mixed=[i for i in range(k) if h[i]!=h[i+k]]
    root={i:i if h[i] else i+k for i in mixed}
    n11=sum(h[i] and h[i+k] for i in range(k))
    p=m=k+n11; z=0
    adj={i:set() for i in mixed}
    if len(mixed)>1:
        for i,j in zip(mixed,mixed[1:]+mixed[:1]):
            s=(j-i)%k
            if s==2:
                c=(i+1)%k
                if h[c] or h[c+k]: continue
            elif s!=1: continue
            if (root[j]-root[i]-s+k)%g==0:
                assert j not in adj[i]
                adj[i].add(j); adj[j].add(i)
    for C in components(adj):
        s=len(C)//2; p+=s; m+=s
        if all(len(adj[v])==2 for v in C):
            assert len(C)%2==1
            if s%2: p+=1
            else: m+=1
        elif len(C)%2: z+=1
    return p,m,z

def odd_rows(h):
    g=len(h); assert g>=5 and g%2==1; k=g//2
    h=[h[(k*t)%g] for t in range(g)]
    q=[int(not(h[(t-1)%g] or h[(t+1)%g])) for t in range(g)]
    vs=[(t,a) for t in range(g) for a in range(h[t]+1)]
    ix={v:i for i,v in enumerate(vs)}; rows=[]
    for t,a in vs:
        z={}
        for off,delta in ((1,k),(-1,k),(3,k-1),(-3,k-1)):
            s=(t+off)%g
            for b in range(h[s]+1):
                if b+delta==k+1-q[t] or a+delta==k+1-q[s]:
                    z[ix[s,b]]=a+b+delta
        rows.append(z)
    return rows

def transfer_det(rows):
    n=len(rows); last=[-1]*n
    for r,row in enumerate(rows):
        for j in row: last[j]=r
    if min(last)<0: return 0,0
    exp=[0]*n
    for j,r in enumerate(last): exp[r]|=1<<j
    D={0:1}; mx=1
    for r,row in enumerate(rows):
        N={}
        for S,x in D.items():
            for j,v in row.items():
                bit=1<<j
                if S&bit: continue
                T=S|bit
                if exp[r]&~T: continue
                z=-x*v if (S>>(j+1)).bit_count()%2 else x*v
                N[T]=N.get(T,0)+z
        D={S:x for S,x in N.items() if x}; mx=max(mx,len(D))
        if not D: return 0,mx
    return D.get((1<<n)-1,0),mx

def odd_reduced(h):
    """Return scaled restriction matrix, or None for rank-deficient high rows."""
    g=len(h); k=g//2; h=[h[(k*t)%g] for t in range(g)]
    q=[int(not(h[(i-1)%g] or h[(i+1)%g])) for i in range(g)]
    U={i for i in range(g) if not(h[i] or q[i])}
    if not any(q): return [] if not U else None
    adj={i:set() for i in range(g)}
    for i in range(g):
        if not q[i]:
            a,b=(i-1)%g,(i+1)%g; adj[a].add(b); adj[b].add(a)
    cs=list(components(adj))
    if any(len(C&U)>1 for C in cs): return None
    free=[C for C in cs if not C&U]; isolated=[i for i in range(g) if h[i] and q[i]]
    m=len(free)+len(isolated); Z=[[0]*m for _ in range(g)]
    for j,C in enumerate(free):
        i=min(C); Z[i][j]=1; seen={i}; stack=[i]
        while stack:
            i=stack.pop()
            for v in adj[i]:
                if v not in seen: Z[v][j]=-Z[i][j]; seen.add(v); stack.append(v)
    A=[[0]*m for _ in range(g)]; B=[[0]*m for _ in range(g)]
    for i in range(g):
        if q[i] and h[i]:
            B[i][len(free)+isolated.index(i)]=1; A[i]=[x-y for x,y in zip(Z[i],B[i])]
        elif q[i]: A[i]=Z[i][:]
        elif h[i]: B[i]=Z[i][:]
    R=[[0]*m for _ in range(m)]
    def add(x,y,w):
        for i,a in enumerate(x):
            if a:
                for j,b in enumerate(y):
                    if b: R[i][j]+=w*a*b; R[j][i]+=w*a*b
    for t in range(g):
        s=(t+1)%g
        add(A[t],A[s],(k+1)**2); add(B[t],B[s],k*(k+2))
        s=(t+3)%g
        add(A[t],B[s],k*(k+1)); add(A[s],B[t],k*(k+1))
        add(B[t],B[s],k*(k+1)*(q[t]+q[s]-q[t]*q[s]))
    return R

def sun_invertible(h):
    g=len(h); assert g>=3
    if g==3: return sum(h) in (0,3)
    if g%2==0: return even_inertia(h)[2]==0
    return transfer_det(odd_rows(h))[0]!=0

if __name__=='__main__':
    expect={3:2,4:12,5:7,6:28,7:2,8:80,9:29,10:224,11:112,12:636}
    for g in range(3,13):
        ns=mx=0
        for h in product(range(2),repeat=g):
            E=direct(h); d=det(E)
            assert bool(d)==sun_invertible(h)
            ns+=bool(d)
            if g%2==0 and g<=10: assert inertia(E)==even_inertia(h)
            if g%2 and g>=5:
                d1,m=transfer_det(odd_rows(h)); assert d1==d; mx=max(mx,m)
                R=odd_reduced(h); assert bool(d)==(R is not None and bool(det(R)))
        assert ns==expect[g]
        print(g,ns,2**g-ns,mx)
