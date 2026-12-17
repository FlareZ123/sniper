"""All-prime necessary count-grid replay for zero singleton + 5-fiber triple repeat.

Uses the inherited pair-pool and arbitrary-Q count-grid lemmas (A44/A149).
The retained common pair stock is at least (3,1) or (1,3), and the
exceptional values are (0; a,a,a,b,c), c=-3*a-b.  We branch over exact
rational affine spaces and replay every detected exceptional prime.
No mathematical conclusion is asserted unless all branches close.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import product, combinations, permutations
from math import comb, gcd, lcm, prod
import argparse, json, time
import numpy as np
ES=((4,5,6,8),(4,5,8,10),(4,5,8,12),(4,5,8,14))
T=tuple(range(4,16))
def dot(w,g): return (w&g).bit_count()%2
@lru_cache(None)
def K(n,a,b):return sum((-1)**h*comb(b,h)*comb(n-b,a-h) for h in range(max(0,a+b-n),min(a,b)+1))
@lru_cache(None)
def allprofiles(E):
    U=tuple(t for t in T if t not in E)
    return tuple((Q,5-len(Q),tuple(sum(dot(w,t)*(1-2*(t in Q))for t in U)for w in range(16)))for r in range(len(U)+1)for Q in combinations(U,r))
@lru_cache(maxsize=24)
def grid(E,ns,ts):
    allx=list(product(*(range(n+1)for n in ns)))
    X=tuple(x for x in allx if x<=tuple(n-v for n,v in zip(ns,x)))
    assert X[0]==(0,)*len(ns) and any(n%2 for n in ns) and len(X)*2==prod(n+1 for n in ns)
    dis=np.array([[sum((n-b if dot(w,t) else b)for n,t,b in zip(ns,ts,j))for w in range(16)]for j in allx])
    wt=np.array([sum(j)%2 for j in allx]);mats=[];seen=set()
    aps=sorted(allprofiles(E),key=lambda q:(len(q[0])!=2,min(q[2])<0,abs(len(q[0])-2),q[0]))
    for Q,d,G in aps:
        mask=tuple(np.flatnonzero((wt==(1+len(Q))%2)&(np.min(dis+np.array(G),axis=1)>d)))
        if not mask or mask in seen:continue
        seen.add(mask);js=[allx[i]for i in mask]
        A=np.ones((len(js),len(X)),dtype=np.int64)
        for h,n in enumerate(ns):A*=np.array([[K(n,x[h],j[h])for x in X]for j in js],dtype=np.int64)
        assert np.all(A[:,0]==1)
        A=A[np.argsort(np.count_nonzero(A,axis=1),kind='stable')]
        mats.append((Q,A))
    return np.array(X,dtype=np.int64),tuple(mats)

def prime_factors(n):
    n=abs(int(n));out=set();d=2
    while n>1 and d*d<=n:
        if n%d==0:
            if d>=11:out.add(d)
            while n%d==0:n//=d
        d+=1 if d==2 else 2
    if n>=11:out.add(n)
    return out

def modbad(A,p=65537):
    assert p<2**31
    M=np.column_stack((A,np.ones(len(A),dtype=np.int64)))%p
    r=0
    for c in range(A.shape[1]):
        ids=np.flatnonzero(M[r:,c])
        if not len(ids):continue
        k=r+ids[0];M[[r,k]]=M[[k,r]]
        M[r]=M[r]*pow(int(M[r,c]),-1,p)%p
        M[r+1:]=(M[r+1:]-M[r+1:,c,None]*M[r])%p
        r+=1
        if r==len(M):return False
    return bool(np.any(M[r:,-1]))

def dual(A,p):
    """Return exact row coefficients for annihilator with nonzero row sum."""
    rows=A.tolist();d=A.shape[1];piv={}
    for i,row in enumerate(rows):
        v=[Fraction(x) for x in row]+[Fraction(1)] if not p else [x%p for x in row]+[1]
        cert={i:Fraction(1) if not p else 1}
        for j in range(d):
            a=v[j]
            if not a:continue
            if j not in piv:
                inv=1/a if not p else pow(a,-1,p)
                if not p:piv[j]=([x*inv for x in v],{k:x*inv for k,x in cert.items()})
                else:piv[j]=([x*inv%p for x in v],{k:x*inv%p for k,x in cert.items()})
                break
            w,c=piv[j]
            if not p:
                v=[x-a*y for x,y in zip(v,w)]
                for k,b in c.items():cert[k]=cert.get(k,0)-a*b
            else:
                v=[(x-a*y)%p for x,y in zip(v,w)]
                for k,b in c.items():cert[k]=(cert.get(k,0)-a*b)%p
        else:
            if not v[-1]:continue
            if not p:
                D=lcm(*(x.denominator for x in cert.values()));c={k:int(x*D) for k,x in cert.items() if x}
                G=gcd(*c.values());c={k:x//G for k,x in c.items()}
                assert all(sum(x*rows[k][j] for k,x in c.items())==0 for j in range(d))
                rhs=sum(c.values());assert rhs
            else:
                c={k:x for k,x in cert.items() if x};rhs=sum(c.values())%p
                assert rhs and all(sum(x*rows[k][j] for k,x in c.items())%p==0 for j in range(d))
            return rhs,c
    return None

def specs(E,z,h,big,cmax):
    small=next(g for g in E if g not in (z,h,big))
    for C in range(1,cmax+1):
        for s in range(C):
            t=C-1-s
            if s<=3 and t<=1:
                ns=(2*s+1,2*t+1,1,3,1,1)
                ts=(big,small,z,h,h,h)
                yield ns,ts,tuple(range(2,2*C,2))

def primitive(v):
    v=tuple(map(int,v));g=gcd(*v)
    if not g:return v
    return tuple((1 if next(x for x in v if x)>0 else -1)*x//g for x in v)

def normalize(v,p):
    v=tuple(map(int,v))
    if p:
        v=tuple(x%p for x in v);a=next((x for x in v if x),0)
        return tuple(x*pow(a,-1,p)%p for x in v) if a else v
    return primitive(v)

def child(V,D,h,p,ex):
    k=max(i for i,x in enumerate(h[:-1]) if x)
    a=int(h[k]);keep=[i for i in range(len(h)) if i!=k]
    h=np.array(h,dtype=np.int64)
    assert 2*max(abs(int(x)) for x in V.flat)*max(abs(int(x)) for x in h)<2**62
    W=V[:,keep]*a-V[:,k,None]*h[keep]
    if p:
        W%=p;inv=pow(a,-1,p)
        assert max(abs(int(x)) for x in W.flat)*inv<2**62
        return W*inv%p,1
    ex.update(prime_factors(a));DD=D*a
    if DD<0:W=-W;DD=-DD
    z=gcd(DD,*W.ravel().tolist())
    return W//z,DD//z

def forbidden(V,D,p):
    one=np.zeros(V.shape[1],dtype=np.int64);one[-1]=D
    a,b,c=V
    forms=[a,*[v-one for v in V],a+b,a+c,b+c]
    if p:forms=[f%p for f in forms]
    return any(not np.any(f) for f in forms)

def solve(E,z,h,big,p=0,cmax=3):
    ex=set();stats=Counter();bad=[];cache=set()
    # all count-grid rows, with their original missing-value forms.
    data=[]
    for ns,ts,targets in specs(E,z,h,big,cmax):
        X,As=grid(E,ns,ts)
        data.append((X,As,targets,ns))
    def visit(V,D):
        key=(D,tuple(V.ravel().tolist()))
        if key in cache:return
        cache.add(key);stats['nodes']+=1
        if not p:ex.update(prime_factors(D))
        if forbidden(V,D,p):stats['forbidden']+=1;return
        best=None
        for X,As,targets,ns in data:
            assert 32*(max(abs(int(x))for x in V.flat)+D)<2**62
            L=X[:,3:]@V
            L[:,-1]+=(X[:,0]+X[:,1])*D
            eqs=np.repeat(L[:,None,:],len(targets),axis=1)
            eqs[:,:,-1]-=np.array(targets,dtype=np.int64)*D
            if p:eqs%=p
            ids=np.flatnonzero(np.all(eqs==0,axis=2).any(axis=1))
            assert 0 not in ids
            # List affine zero hyperplanes for each column.  Zero forms are
            # handled by ids; constant nonzero forms yield no rational child.
            hypers=[]
            for rs in eqs:
                hs=set()
                for v in rs:
                    if np.any(v[:-1]):hs.add(normalize(v,p))
                hypers.append(hs)
            wt=np.array([len(hs)for hs in hypers],dtype=np.int64)
            for Q,A in As:
                M=A[:,ids]
                if p:M=M%p
                dr=np.flatnonzero(np.all(M==0,axis=1));candidates=[]
                if len(dr):
                    S=A[dr]
                    if p:S=S%p
                    rank=(S!=0)@wt
                    # Inspect a few best rows; the score is a cheap upper bound.
                    candidates=[(S[j],1)for j in np.argsort(rank,kind='stable')[:5]]
                elif len(ids)<100 and modbad(M,p or 65537):
                    ans=dual(M,p)
                    if ans:
                        rhs,c=ans
                        row=sum((int(v)*A[j].astype(object)for j,v in c.items()),np.zeros(A.shape[1],dtype=object))
                        if p:row=row%p
                        assert row[0]==rhs and all(row[i]==0 for i in ids)
                        candidates=[(row,rhs)]
                for row,rhs in candidates:
                    assert row[0]==rhs and rhs and all(row[i]==0 for i in ids)
                    ix=np.flatnonzero(row);hs=set().union(*(hypers[i]for i in ix if i))
                    if best is None or len(hs)<len(best[0]):best=(hs,eqs,ix,rhs,ns,Q)
                if best is not None and not best[0]:break
            if best is not None and not best[0]:break
        if best is None:
            bad.append((V.tolist(),D));stats['residual']+=1;return
        hs,eqs,ix,rhs,ns,Q=best
        stats['certificates']+=1
        if not hs:stats['terminal']+=1
        if not p:
            ex.update(prime_factors(rhs))
            # Every supported equation must survive exact normalization or
            # nonzero-constant rejection away from the listed primes.
            for i in ix:
                if i:
                    for v in eqs[i]:
                        assert np.any(v)  # dual annihilated all identically zero columns
                        ex.update(prime_factors(gcd(*v.tolist())))
        for h1 in sorted(hs):
            W,DD=child(V,D,h1,p,ex);visit(W,DD)
    V=np.array([[1,0,0],[0,1,0],[-3,-1,0]],dtype=np.int64)
    if p:V%=p
    visit(V,1)
    return dict(bad=bad,stats=dict(stats),exceptional=sorted(ex))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--shape',type=int);ap.add_argument('--case',type=int);ap.add_argument('--cmax',type=int,default=3);ap.add_argument('--require-closed',action='store_true');args=ap.parse_args()
    total=closed=0
    for i,E in enumerate(ES):
        if args.shape is not None and i!=args.shape:continue
        for j,(z,h,big) in enumerate(permutations(E,3)):
            if args.case is not None and j!=args.case:continue
            st=time.monotonic();r=solve(E,z,h,big,cmax=args.cmax);fs={}
            if not r['bad']:
                for p in r['exceptional']:fs[p]=solve(E,z,h,big,p=p,cmax=args.cmax)
            ok=not r['bad'] and all(not x['bad']for x in fs.values())
            total+=1;closed+=int(ok)
            print(json.dumps(dict(shape=i,case=j,E=E,z=z,h=h,big=big,closed=ok,rational=r,fields=fs,seconds=round(time.monotonic()-st,2))),flush=True)
    print('TOTAL',total,'CLOSED',closed,flush=True)
    if args.require_closed:assert total==closed
if __name__=='__main__':main()
