"""Finite diagnostics for prime-preserving quadratic witness compression.
Run: python check_quadratic_local.py [max_n=4]
The proof is not based on this finite census.
"""
from functools import lru_cache
from itertools import combinations
import sys

def compositions(d,n):
    if n==1:
        yield (d,); return
    for a in range(d+1):
        for b in compositions(d-a,n-1): yield (a,)+b

def make_solver(n,edges):
    E=set(edges)
    adj=tuple(tuple(j for j in range(n) if (min(i,j),max(i,j)) in E) for i in range(n))
    @lru_cache(None)
    def nu(a):
        i=next((i for i,x in enumerate(a) if x),None)
        if i is None:return 0
        b=list(a);b[i]-=1
        z=nu(tuple(b))
        for j in adj[i]:
            if b[j]:
                b[j]-=1; z=max(z,1+nu(tuple(b))); b[j]+=1
        return z
    def prime(a):
        t=nu(a)
        P=set()
        for i in range(n):
            b=list(a);b[i]+=1
            if nu(tuple(b))>t:P.add(i)
        if not P or any(i not in P and j not in P for i,j in E):return None
        # All edges meeting an outside variable can be packed by saturating
        # copies of its P-neighbors, because outside counts are unbounded.
        B={i for i in P if any(j not in P for j in adj[i])}
        r=tuple(a[i] if i in P-B else 0 for i in range(n))
        if sum(a[i] for i in B)+nu(r)!=t:return None
        return tuple(sorted(P))
    return nu,prime

def components(vertices,E):
    left=set(vertices); out=[]
    while left:
        C={min(left)}
        while True:
            nxt=C | {j for i,j in E if i in C and j in left} | {i for i,j in E if j in C and i in left}
            if nxt==C:break
            C=nxt
        out.append(C);left-=C
    return out

def templates(n,E,nu):
    E=set(E)
    adj=[{j for j in range(n) if (min(i,j),max(i,j)) in E} for i in range(n)]
    @lru_cache(None)
    def beta(C):
        # A nonempty support has a factor-critical blowup iff there is one
        # of odd order at most 2|C|-1.  Test every positive multiplicity.
        for b in range(len(C)):
            if 2*b+1<len(C):continue
            for u in compositions(2*b+1-len(C),len(C)):
                a=[0]*n
                for i,x in zip(C,u):a[i]=x+1
                ok=True
                for i in C:
                    a[i]-=1
                    if nu(tuple(a))!=b:ok=False
                    a[i]+=1
                    if not ok:break
                if ok:return b
        return None
    for mask in range(1,1<<n):
        S={i for i in range(n) if mask>>i&1}
        P=set().union(*(adj[i] for i in S))
        if not P or any(i not in P and j not in P for i,j in E):continue
        Cs=components(S,E);q=len(Cs)
        bs=[beta(tuple(sorted(C))) for C in Cs]
        if any(b is None for b in bs):continue
        F=[]
        for i,j in combinations(range(q),2):
            if any(adj[w]&Cs[i] and adj[w]&Cs[j] for w in set(range(n))-S):F.append((i,j))
        c=len(components(range(q),F))
        unbounded=any(len(C)==1 and (next(iter(C)),next(iter(C))) not in E for C in Cs)
        yield tuple(sorted(P)),sum(bs),q,c,unbounded

def check(n):
    edges=list(combinations(range(n),2))+[(i,i) for i in range(n)]
    count=0; cases=0; K=n+1; D=n+1; N=max(1,n-1)
    vectors=[a for deg in range(1,2*(K-1)+D+1) for a in compositions(deg,n)]
    for mask in range(1,1<<len(edges)):
        E=[e for i,e in enumerate(edges) if mask>>i&1]
        nu,p=make_solver(n,E)
        attained={}
        for a in vectors:
            t=nu(a); d=sum(a)-2*t; k=t+1
            if not (1<=d<=D and k<=K):continue
            P=p(a)
            if P is not None:
                attained.setdefault((P,d),set()).add(k)
        predicted={}
        for P,b,q,c,unbounded in templates(n,E,nu):
            for d in range(c,D+1):
                if d>q and not unbounded:continue
                start=1+b+max(q-d,0)
                if start<=K:predicted.setdefault((P,d),set()).update(range(start,K+1))
        assert attained==predicted,(n,E,attained,predicted)
        for Pd,ks in attained.items():
            assert min(ks)<=N, (n,E,Pd,ks)
            assert ks==set(range(min(ks),K+1)), (n,E,Pd,ks)
        # Every prime that appears has a minimum defect no greater than n.
        for P in {x[0] for x in attained}:
            assert min(d for PP,d in attained if PP==P)<=n
        count+=1;cases+=len(attained)
    print(f'n={n}: {count} ideals, {cases} (prime, defect) pairs, powers 1..{K}, defects 1..{D}, PASS',flush=True)

def sharp_paths():
    for n in range(2,7):
        E=[(i,i+1) for i in range(n-1)]+[(0,0)]
        nu,p=make_solver(n,E);P=tuple(range(n))
        for k in range(1,n):
            hit=any(nu(a)==k-1 and p(a)==P for a in compositions(2*k-1,n))
            assert hit==(k==n-1),(n,k,hit)
    print('one-loop path, maximal prime, defect-one onset n-1 for n=2..6: PASS',flush=True)

if __name__=='__main__':
    for n in range(1,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 5):check(n)
    sharp_paths()
