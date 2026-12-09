"""Exact finite diagnostics for the analytic rank-minimum theorem (NumPy).
No group-theoretic premise is inferred from this finite test.
"""
import itertools as it
import numpy as np


def vp(x, p):
    assert x > 0
    v = 0
    while x % p == 0:
        x //= p
        v += 1
    return v


def table(elts, mul):
    idx = {x:i for i,x in enumerate(elts)}
    return np.array([[idx[mul(x,y)] for y in elts] for x in elts], dtype=int)


def cyclic(n):
    return table(list(range(n)), lambda x,y:(x+y)%n)


def elementary(p,d):
    es = list(it.product(range(p), repeat=d))
    return table(es, lambda x,y:tuple((a+b)%p for a,b in zip(x,y)))


def order8(quat):
    es = list(it.product(range(2), range(4))) # (j,i), normal form a^i b^j
    return table(es, lambda x,y:((x[0]+y[0])%2,
        (x[1]+(-1)**x[0]*y[1]+2*quat*x[0]*y[0])%4))


def rref(a,p):
    a = np.array(a,dtype=np.int64,copy=True)%p
    rows,cols=a.shape
    piv=[]; r=0
    for j in range(cols):
        if r==rows: break
        z=np.flatnonzero(a[r:,j])
        if len(z)==0: continue
        i=r+int(z[0]); a[[r,i]]=a[[i,r]]
        a[r]=(a[r]*pow(int(a[r,j]),-1,p))%p
        v=a[:,j].copy(); v[r]=0
        a=(a-v[:,None]*a[r,:])%p
        piv.append(j); r+=1
    return a,piv


def rank(a,p): return len(rref(a,p)[1])


def null(a,p):
    rr,piv=rref(a,p); m=a.shape[1]
    free=[j for j in range(m) if j not in piv]
    b=np.zeros((m,len(free)),dtype=np.int64)
    for i,j in enumerate(free):
        b[j,i]=1
        for k,l in enumerate(piv): b[l,i]=(-rr[k,j])%p
    assert not np.any((a@b)%p)
    return b


def span(a,p): return a[:,rref(a,p)[1]]%p


def inv(a,p):
    n=len(a); rr,piv=rref(np.hstack((a,np.eye(n,dtype=int))),p)
    assert piv==list(range(n)); return rr[:,n:]


def restrict(mats,b,p):
    d=b.shape[1]
    if d==0: return np.zeros((len(mats),0,0),dtype=int)
    piv=rref(b.T,p)[1]; solve=inv(b[piv,:],p)
    out=np.array([(solve@(a@b)[piv,:])%p for a in mats])
    assert all(not np.any((a@b-b@c)%p) for a,c in zip(mats,out))
    return out


def closure(t,gs):
    seen={0}; todo=[0]
    for x in todo:
        for g in gs:
            y=int(t[x,g])
            if y not in seen: seen.add(y); todo.append(y)
    return frozenset(seen)


def generators(t):
    gs=[]; s=closure(t,gs)
    while len(s)<len(t):
        gs.append(next(i for i in range(len(t)) if i not in s)); s=closure(t,gs)
    return gs


def wordtree(t,gs):
    todo=[0]; seen={0}; edges=[]
    for x in todo:
        for j,g in enumerate(gs):
            y=int(t[x,g])
            if y not in seen:
                seen.add(y); todo.append(y); edges.append((x,j,y))
    assert len(seen)==len(t)
    return edges


def homs(t,u,gs,edges):
    for ims in it.product(range(len(u)),repeat=len(gs)):
        f=[0]*len(t)
        for x,j,y in edges: f[y]=int(u[f[x],ims[j]])
        if all(f[t[x,g]]==u[f[x],ims[j]] for x in range(len(t)) for j,g in enumerate(gs)):
            yield f


def regular(t):
    n=len(t); a=np.zeros((n,n,n),dtype=int)
    for g in range(n): a[g,t[g],np.arange(n)]=1
    return a


def cocycle_dim(t,ms,gs,edges,p):
    d=ms.shape[1]; a=len(gs)
    if not d: return 0
    b=np.zeros((len(t),d,a*d),dtype=int)
    for x,j,y in edges:
        b[y]=b[x]; b[y,:,j*d:(j+1)*d]+=ms[x]
        b[y]%=p
    rows=[]
    for x in range(len(t)):
        for j,g in enumerate(gs):
            v=b[t[x,g]]-b[x]; v=v.copy(); v[:,j*d:(j+1)*d]-=ms[x]
            rows.append(v)
    return a*d-rank(np.vstack(rows),p)


def fixed_dim(ms,S,p):
    d=ms.shape[1]
    if not d:return 0
    return d-rank(np.vstack([ms[x]-np.eye(d,dtype=int) for x in S]),p)


def element_order(t,x):
    y=x; k=1
    while y: y=t[y,x]; k+=1
    return k


def subgroups(t):
    start=frozenset({0}); todo=[start]; seen={start}
    for S in todo:
        for x in range(len(t)):
            if x not in S:
                U=closure(t,list(S)+[x])
                if U not in seen: seen.add(U); todo.append(U)
    return todo


def elementary_subgroups(t,p):
    return [S for S in subgroups(t) if all(element_order(t,x) in (1,p) for x in S)
            and all(t[x,y]==t[y,x] for x in S for y in S)]


def central_ideal_generators(t,p,q):
    """Explicit recursion along a central C_p, for all dimensions q."""
    n=len(t)
    if q==0: return []
    e0=np.eye(n,dtype=int)[:,0]
    if q==n: return [e0]
    c=next(x for x in range(1,n) if element_order(t,x)==p
           and all(t[x,y]==t[y,x] for y in range(n)))
    C=closure(t,[c]); cosets=[]; lookup={}
    for x in range(n):
        if x not in lookup:
            cosets.append(x)
            for z in C: lookup[int(t[z,x])]=len(cosets)-1
    m=len(cosets); assert m*p==n
    u=np.array([[lookup[int(t[x,y])] for y in cosets] for x in cosets])
    a,b=divmod(q,m); j=p-a; reg=regular(t)
    X=reg[c]-np.eye(n,dtype=int)
    def power(k):
        R=np.eye(n,dtype=int)
        for _ in range(k): R=(X@R)%p
        return R
    out=[]
    if a: out.append(power(j)@e0%p)
    if b:
        lift=power(j-1)[:,cosets]
        out.extend((lift@v)%p for v in central_ideal_generators(u,p,b))
    return out


def residue_kernel(t,p,s):
    n=len(t); reg=regular(t)
    gens=central_ideal_generators(t,p,n-s)
    qg=len(gens)
    A=np.column_stack([r@v%p for v in gens for r in reg])
    assert rank(A,p)==n-s and qg<=vp(n,p)
    Q=span(A,p)
    assert fixed_dim(restrict(reg,Q,p),range(n),p)==1
    M=null(A,p)
    F=np.array([np.kron(np.eye(qg,dtype=int),r) for r in reg])
    assert fixed_dim(restrict(F,M,p),range(n),p)==qg
    return restrict(F,M,p),qg


def frobenius_rank_one(p,m):
    # quotient of (Z/m)^p by the diagonal; normalize last coordinate to zero
    K=list(it.product(range(m),repeat=p-1)); els=list(it.product(range(p),K))
    def act(j,v):
        w=list(v)+( [0] ); w=w[j:]+w[:j]
        return tuple((w[i]-w[-1])%m for i in range(p-1))
    return table(els,lambda x,y:((x[0]+y[0])%p,
        tuple((u+v)%m for u,v in zip(x[1],act(x[0],y[1])))))


def main():
    cases=[(2,cyclic(2)),(3,cyclic(3)),(5,cyclic(5)),(2,cyclic(4)),
           (2,cyclic(8)),(2,elementary(2,2)),(2,elementary(2,3)),
           (3,elementary(3,2)),(2,order8(0)),(2,order8(1))]
    checks=[0,0,0,0]
    for p,t in cases:
        n=len(t); gs=generators(t); edges=wordtree(t,gs)
        fs=list(homs(t,t,gs,edges)); autos=[f for f in fs if len(set(f))==n]
        c=vp(len(autos),p); L=max(c+1,vp(n,p)-1)
        reg=regular(t); ess=elementary_subgroups(t,p)
        regz=[cocycle_dim(t,reg[f],gs,edges,p) for f in fs]
        assert all(z==n-1 if len(set(f))==n else z>=n for f,z in zip(fs,regz))
        for s in range(n):
            if s: M,qg=residue_kernel(t,p,s); l=L+1-qg
            else: M=np.zeros((n,0,0),dtype=int); l=L
            assert l>=0
            r=L*n+s; k=r-r//n
            assert l*n+M.shape[1]==r
            assert max(l*fixed_dim(reg,S,p)+fixed_dim(M,S,p)+vp(len(S),p) for S in ess)==r
            checks[0]+=1
            total=0
            for f,z0 in zip(fs,regz):
                z=l*z0+cocycle_dim(t,M[f],gs,edges,p)
                if len(set(f))==n: assert z==k
                else: assert z>=r
                total+=p**z; checks[1]+=1
            assert vp(total,p)==k+c
            checks[2]+=1
        a=vp(sum(1 for _ in homs(t,cyclic(p),gs,edges)),p)
        if p<=3:
            m=1 if a==1 else p+1
            u=frobenius_rank_one(p,m)
            cnt=sum(1 for _ in homs(t,u,gs,edges))
            assert cnt==1+(p**a-1)*m**(p-1) and vp(cnt,p)==1
            checks[3]+=1
        print(f'p={p}, n={n}, aut={len(autos)}, end={len(fs)}, L={L}: PASS',flush=True)
    print('rank checks, exact endomorphism/cocycle checks, exact valuation checks, rank-one counts:',checks)
    print('PASS')

if __name__=='__main__': main()
