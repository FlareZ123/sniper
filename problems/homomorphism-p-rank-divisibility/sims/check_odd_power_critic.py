"""Finite diagnostics for the decorated alternating-support hom transform.
No external dependencies. Tests only small cases, not the general theorem.
"""
from itertools import product, combinations
from random import Random
from math import gcd


def zero(n): return (0,)*n

def add(a,b,p): return tuple((x+y)%p for x,y in zip(a,b))

def mul(c,a,p): return tuple(c*x%p for x in a)

def lin(v, cols, p, n):
    return tuple(sum(c*w[i] for c,w in zip(v,cols))%p for i in range(n))

def std(n): return [tuple(int(i==j) for i in range(n)) for j in range(n)]

def span(B,p,n): return {lin(v,B,p,n) for v in product(range(p),repeat=len(B))}

def basis(vs,p,n):
    B=[]; L={zero(n)}
    for v in vs:
        if v not in L:
            B.append(v); L={add(w,mul(c,v,p),p) for w in L for c in range(p)}
    return B

def wedge(v,w,p): return tuple((v[i]*w[j]-v[j]*w[i])%p for i,j in combinations(range(len(v)),2))

def wedgecols(cols,p): return [wedge(v,w,p) for v,w in combinations(cols,2)]

def support(ws,a,p):
    vs=[]
    for w in ws:
        rows=[[0]*a for _ in range(a)]
        for (i,j),c in zip(combinations(range(a),2),w): rows[i][j]=c;rows[j][i]=-c%p
        vs.extend(tuple(row) for row in rows)
    return basis(vs,p,a)

def subspaces(p,n):
    # Breadth-first enumeration by adjoining a vector; every subspace once.
    todo=[frozenset([zero(n)])]; seen=set(todo)
    for L in todo:
        B=basis(sorted(L),p,n)
        yield B
        if len(B)==n: continue
        for v in product(range(p),repeat=n):
            if v in L: continue
            K=frozenset(add(w,mul(c,v,p),p) for w in L for c in range(p))
            if K not in seen:seen.add(K);todo.append(K)


def target(p,d,K):
    """From actual relation subspace K <= U + wedge^2 U, recover q,L,F."""
    m=d*(d-1)//2; Kset=span(K,p,d+m)
    P=basis([v[:d] for v in Kset if v[d:]==zero(m)],p,d)
    full=basis(P+std(d),p,d); r=len(P); h=d-r
    coords={lin(c,full,p,d):c[r:] for c in product(range(p),repeat=d)}
    F={}
    for rel in Kset:
        v,w=rel[:d],rel[d:]; y=coords[v]
        if w in F:assert F[w]==y
        F[w]=y
    return coords,F,r,Kset


def independent_tuples(p,d,k):
    vectors=list(product(range(p),repeat=d))
    def go(B,L):
        if len(B)==k:yield B;return
        for v in vectors:
            if v not in L:
                yield from go(B+[v],{add(w,mul(c,v,p),p) for w in L for c in range(p)})
    return go([],{zero(d)})


def direct_inj(p,a,d,K,Kset):
    m=d*(d-1)//2; count=0
    for cols in independent_tuples(p,d,a):
        W=wedgecols(cols,p)
        if all(lin(rel[:a],cols,p,d)+lin(rel[a:],W,p,m) in Kset for rel in K):count+=1
    return count


def factor_inj(p,a,d,K,q,F,k):
    """Alternating-core transform, using literal core embeddings (no orbit quotient)."""
    m=d*(d-1)//2; x=p**d; z=p**k
    S=support([r[a:] for r in K],a,p); b=len(S)
    D=basis(S+[r[:a] for r in K],p,a); r=len(D)
    full=basis(D+std(a),p,a)
    co={lin(c,full,p,a):c for c in product(range(p),repeat=a)}
    total=0
    for g in independent_tuples(p,d,b):
        # Every alternating relation is supported on S. Extend g by zero outside S.
        cols=[lin(co[v][:b],g,p,d) for v in std(a)]
        W=wedgecols(cols,p)
        prescribed=[(S[i],q[g[i]]) for i in range(b)]
        for rel in K:
            w=lin(rel[a:],W,p,m)
            if w not in F:break
            prescribed.append((rel[:a],F[w]))
        else:
            # Check consistency by literal span of pairs (v,qv), and extract lambda.
            hh=len(next(iter(q.values())))
            pairs=basis([v+y for v,y in prescribed],p,a+hh)
            if len(pairs)!=r:continue
            lam={t[:a]:t[a:] for t in span(pairs,p,a+hh)}
            assert all(v in lam for v in D)
            cnt=1
            for j in range(b,r):
                values=span(basis([lam[v] for v in D[:j]],p,hh),p,hh)
                cnt*=z-(p**j//len(values) if lam[D[j]] in values else 0)
            for j in range(r,a):cnt*=x-p**j
            total+=cnt
    return total


def plane_types(p,d,K):
    q,F,k,Kset=target(p,d,K); x=p**d; z=p**k
    A=[0]*3;B=[0]*3;T=[0]*3
    for S in subspaces(p,d):
        if len(S)!=2:continue
        qi={q[v] for v in span(S,p,d)}
        r=2-(len(qi)>1)-(len(qi)>p)
        T[r]+=1
        w=wedge(*S,p)
        if w in F:
            y=F[w]
            if not any(y):A[r]+=1
            elif y in qi:B[r]+=1
    a0=p*(p-1)**2*(p+1); a1=p*(p-1)**2
    assert [a0*T[0],a1*T[1],a0*T[2]]==[(x-z)*(x-p*z),(z-1)*(x-z),(z-1)*(z-p)]
    assert B[2]==0
    return tuple(A+B[:2]),k


def block(p,d1,K1,d2,K2):
    d=d1+d2; v1=std(d)[:d1];v2=std(d)[d1:];m=d*(d-1)//2
    def emb(K,vs,dim):
        W=wedgecols(vs,p)
        return [lin(r[:dim],vs,p,d)+lin(r[dim:],W,p,m) for r in K]
    return emb(K1,v1,d1)+emb(K2,v2,d2)


def main():
    rng=Random(673119); n=0
    p=3
    Ks=list(subspaces(p,3))
    for K in Ks:
        for J in Ks:
            q,F,k,Jset=target(p,2,J)
            assert factor_inj(p,2,2,K,q,F,k)==direct_inj(p,2,2,K,Jset)
            n+=1
    print('all rank-two F3 pairs:',n)
    # Mixed power direction outside alternating support: relation e3 + e1^e2.
    J=[(0,0,1,1,0,0)]
    for K in [J,[(0,0,0,1,0,0)],[(1,0,0,0,0,0)],[(0,0,1,1,0,0),(0,0,0,0,1,0)]]:
        q,F,k,Jset=target(p,3,J)
        assert factor_inj(p,3,3,K,q,F,k)==direct_inj(p,3,3,K,Jset);n+=1
    # Random exact rank <=3 checks, including rank loss and dependent prescriptions.
    for _ in range(14):
        a=rng.choice([2,3]);d=3
        K=basis([tuple(rng.randrange(p) for _ in range(a*(a+1)//2)) for _ in range(rng.randrange(4))],p,a*(a+1)//2)
        J=basis([tuple(rng.randrange(p) for _ in range(d*(d+1)//2)) for _ in range(rng.randrange(5))],p,d*(d+1)//2)
        q,F,k,Jset=target(p,d,J)
        assert factor_inj(p,a,d,K,q,F,k)==direct_inj(p,a,d,K,Jset);n+=1
    p=5;Ks5=list(subspaces(p,3))
    for _ in range(48):
        K,J=rng.choice(Ks5),rng.choice(Ks5);q,F,k,Jset=target(p,2,J)
        assert factor_inj(p,2,2,K,q,F,k)==direct_inj(p,2,2,K,Jset);n+=1
    print('total direct-vs-core injection checks:',n)
    p=3; count=0
    # Exact five mixed block coordinates and no spurious diagonal-plane counts.
    reps=[]
    for K in Ks:
        v,k=plane_types(p,2,K)
        if sum(v)==1 and v not in [w for w,_ in reps]:reps.append((v,K))
    assert len(reps)==5
    for v,K in reps:
        for w,J in reps:
            T=block(p,2,K,2,J)
            out,k=plane_types(p,4,T)
            assert out==tuple(x+y for x,y in zip(v,w))
            count+=1
    print('mixed coordinate block additivity and exact plane totals:',count)
    # Each mixed orbit weight: number of GL2 maps preserving the literal relation space.
    weights={}
    for K in Ks:
        v,_=plane_types(p,2,K)
        if sum(v)!=1:continue
        q,F,k,Jset=target(p,2,K)
        stab=direct_inj(p,2,2,K,Jset)
        weights.setdefault(v,set()).add(stab)
    assert all(len(s)==1 for s in weights.values())
    assert sorted(next(iter(s)) for s in weights.values())==sorted([p*(p-1)**2*(p+1)]*2+[p*(p-1)**2]+[p*(p-1)]*2)
    print('five rank-two stabilizer weights:',sorted(next(iter(s)) for s in weights.values()))
    print('PASS; finite diagnostics only')

if __name__=='__main__':main()
