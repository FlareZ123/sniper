#!/usr/bin/env python3
"""Exact finite certificate for 2O-pair spatial projections.
Coordinates a_i*(sqrt(2)^flag)/2 in the quaternion basis. No floating point.
"""
from itertools import product, combinations
from collections import deque, Counter


def qmul(a, b):
    f, (x,y,z,w) = a
    g, (r,s,t,u) = b
    c = (x*r-y*s-z*t-w*u, x*s+y*r+z*u-w*t,
         x*t-y*u+z*r+w*s, x*u+y*t-z*s+w*r)
    if f+g == 2:
        return (0,c)
    assert all(v%2 == 0 for v in c)
    return (f+g, tuple(v//2 for v in c))


def table():
    Q = set()
    for i in range(4):
        for s in (-2,2):
            Q.add((0,tuple(s if j==i else 0 for j in range(4))))
    Q.update((0,x) for x in product((-1,1), repeat=4))
    for i,j in combinations(range(4),2):
        for s,t in product((-1,1), repeat=2):
            Q.add((1,tuple(s if k==i else t if k==j else 0 for k in range(4))))
    Q = sorted(Q)
    assert len(Q)==48
    idx = {x:i for i,x in enumerate(Q)}
    mul = [[idx[qmul(a,b)] for b in Q] for a in Q]
    one = idx[(0,(2,0,0,0))]
    minus = idx[(0,(-2,0,0,0))]
    return Q,mul,one,minus


def invs(T,e):
    return [row.index(e) for row in T]


def order(T,e,a):
    b = a
    k = 1
    while b != e:
        b = T[b][a]
        k += 1
    return k


def generated(mul, e, gs):
    """Right-word closure in a finite group."""
    seen={e}; todo=[e]
    for a in todo:
        for g in gs:
            h=mul(a,g)
            if h not in seen:
                seen.add(h); todo.append(h)
    return seen


def quotient(T, e, N):
    """Use canonical left coset reps (N normal)."""
    n=len(T)
    assert generated(lambda a,b:T[a][b],e,N)==N
    assert all(T[T[a][g]][T[a].index(e)] in N for a in range(n) for g in N)
    lab={}; reps=[]
    for a in range(n):
        if a in lab: continue
        j=len(reps); reps.append(a)
        for b in N:
            ab=T[a][b]
            assert ab not in lab
            lab[ab]=j
    U=[[lab[T[a][b]] for b in reps] for a in reps]
    return U,lab[e],lab


def automorphisms(T,e):
    n=len(T)
    gen=next(( [a,b] for a in range(n) for b in range(n)
               if len(generated(lambda x,y:T[x][y],e,[a,b]))==n),None)
    assert gen is not None
    a,b=gen
    os=[order(T,e,g) for g in range(n)]
    for c,d in product(range(n),repeat=2):
        if (os[c],os[d])!=(os[a],os[b]): continue
        phi={e:e}; todo=[e]; good=True
        for x in todo:
            for g,h in ((a,c),(b,d)):
                y=T[x][g]; z=T[phi[x]][h]
                if y in phi:
                    if phi[y]!=z:
                        good=False; break
                else:
                    phi[y]=z;todo.append(y)
            if not good: break
        if good and len(phi)==n and len(set(phi.values()))==n:
            assert all(phi[T[x][y]]==T[phi[x]][phi[y]] for x in range(n) for y in range(n))
            yield phi


def main():
    Q,T,e,z=table(); n=len(T)
    neg=[T[z][a] for a in range(n)]
    reps=[(a,b) for a in range(n) if a<neg[a] for b in range(n)]
    idx={p:i for i,p in enumerate(reps)}
    def canonical(a,b):
        return (a,b) if a<neg[a] else (neg[a],neg[b])
    def get(a,b):
        return idx[canonical(a,b)]
    r=len(reps); assert r==1152
    identity=get(e,e)
    def mul(i,j):
        a,b=reps[i%r]; c,d=reps[j%r]
        if i>=r: c,d=d,c
        k=get(T[a][c],T[b][d])
        return k+r*((i>=r)^(j>=r))
    inv=[]; orders=[]
    for a in range(2*r):
        k=1; b=a; prev=identity
        while b!=identity:
            prev=b;b=mul(b,a);k+=1
            assert k<=48
        inv.append(prev); orders.append(k)
        assert mul(a,prev)==identity and mul(prev,a)==identity
    assert max(o & -o for o in orders)==8
    # Normal subgroup chain: 1, central C2, Q8, 2T, 2O.
    normals=[{e},{e,z},{i for i,(f,x) in enumerate(Q) if f==0 and 2 in map(abs,x)},
             {i for i,(f,x) in enumerate(Q) if f==0},set(range(n))]
    assert [len(N) for N in normals]==[1,2,8,24,48]
    summary=[]
    def cert(P):
        odd=[x for x in P if orders[x]%2==1]
        # Incremental generating set, avoids multiplying by all odd elements.
        gens=[]; O={identity}
        for x in odd:
            if x not in O:
                gens.append(x);O=generated(mul,identity,gens)
        assert O<=P and all(x in O for x in odd)
        # Every class in P/O has a representative of order dividing four.
        low=[x for x in P if orders[x] in (1,2,4)]
        covered={mul(a,b) for a in O for b in low}
        if covered!=P:
            return False,len(O),len(P-covered),Counter(orders[x] for x in P-covered)
        return True,len(O),0,{}
    for N in normals:
        U,ue,lab=quotient(T,e,N)
        autos=list(automorphisms(U,ue))
        extcount=0; failures=[]; proper_failures=[]; sizes=Counter(); extsizes=Counter(); distinct=set()
        for phi in autos:
            K=frozenset(get(a,b) for a in range(n) for b in range(n) if phi[lab[a]]==lab[b])
            assert len(K)==n*len(N)//2 and identity in K
            assert K not in distinct
            distinct.add(K)
            ans=cert(K);sizes[ans[1]]+=1
            if not ans[0]: proper_failures.append((tuple(sorted(phi.items())),ans))
            # Enumerate distinct right cosets K*t in improper half.
            seen=set()
            for t in range(r,2*r):
                if t in seen: continue
                C={mul(k,t) for k in K}; assert len(C)==len(K)
                seen.update(C)
                if mul(t,t) not in K: continue
                if any(mul(mul(t,k),inv[t]) not in K for k in K): continue
                P=K|C
                extcount+=1
                ans=cert(P);extsizes[ans[1]]+=1
                if not ans[0]: failures.append((tuple(sorted(phi.items())),t,ans))
            assert len(seen)==r
        print('N=',len(N),'quotient=',len(U),'autos=',len(autos),'proper odd-core sizes=',dict(sizes),
              'improper extensions=',extcount,'odd-core sizes=',dict(extsizes),
              'proper failures=',len(proper_failures),'improper failures=',len(failures),flush=True)
        if proper_failures: print('proper first failure',proper_failures[0])
        if failures: print('improper first failure',failures[0])
        summary.append((len(N),len(autos),extcount,len(proper_failures),len(failures)))
    print('summary',summary)

if __name__=='__main__': main()
