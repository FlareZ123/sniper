#!/usr/bin/env python3
"""Exact restricted 4-rainbow total domination bounds, standard library only.

Generate valid CNF clauses forbidding the existence of a dominating set of
size at most m (6 pairs), then exhaustively solve each CNF. A countermodel
is a finite family of signed 4-clauses. The selected endpoint set S must hit
every clause type; the selected leaf types cover both ends of omitted pairs.
The algorithm terminates on UNSAT or an explicit counterexample, not on a
numerical tolerance. Repeated leaf types do not change the sufficient tests.
"""
from functools import lru_cache
from itertools import product
import time

def instances(sizes):
    groups=[]; p=0
    for n in sizes:
        groups.append(tuple(range(2*p,2*(p+n)))); p+=n
    return p, groups, tuple(sum(1<<l for l in ls) for ls in product(*groups))

def bits(mask):
    while mask:
        b=mask&-mask; yield b.bit_length()-1; mask-=b

def solve_cnf(clauses,n):
    """Exhaustive DPLL, assumes x0=True by clause-label symmetry of target."""
    clauses=tuple(sorted(set(clauses))); allc=(1<<n)-1; nodes=0
    @lru_cache(maxsize=200000)
    def dfs(yes,no):
        nonlocal nodes
        nodes+=1
        while True:
            newy=newn=0; small=None; size=n+1; un=allc&~(yes|no)
            for p,q in clauses:
                if p&yes or q&no: continue
                p&=un; q&=un; k=(p|q).bit_count()
                if not k: return None
                if k==1: newy|=p; newn|=q
                if k<size: small=(p,q); size=k
            if newy&newn: return None
            if not (newy|newn): break
            yes|=newy; no|=newn
        if small is None: return yes
        p,q=small
        # All satisfying extensions satisfy at least one of these literals.
        for i in bits(p):
            b=1<<i; result=dfs(yes|b,no)
            if result is not None: return result
            no|=b
        for i in bits(q):
            b=1<<i; result=dfs(yes,no|b)
            if result is not None: return result
            yes|=b
        return None
    model=dfs(1,0)
    if model is not None:
        assert model&1 and all(p&model or q&~model for p,q in clauses)
    return model,nodes

def small_pairs(sizes):
    m,groups,C=instances(sizes); N=len(C); ss=[]
    gmask=[sum(1<<l for l in g) for g in groups]
    for S in range(1<<(2*m)):
        w=S.bit_count()
        if w>m: continue
        need=sum(3<<(2*j) for j in range(m) if not S&(3<<(2*j)))
        k=m-w
        if any((need&gm).bit_count()>k for gm in gmask): continue
        if need.bit_count()>3*k: continue  # selected clause must hit S
        U=sum(1<<i for i,l in enumerate(C) if not S&l)
        ss.append((S,need,k,U))
    ss.sort(key=lambda t:(t[2],t[3].bit_count(),t[0]))
    clauses={(U,0) for S,need,k,U in ss if not need}
    def witness(H):
        for S,need,k,U in ss:
            if H&U: continue
            if not need: return S,(),U
            opts=[[] for _ in range(2*m)]
            for i in bits(H):
                mask=C[i]&need
                for j in bits(mask): opts[j].append((mask,i))
            if any(not opts[j] for j in bits(need)): continue
            @lru_cache(None)
            def cover(mask,k):
                if not mask: return ()
                if not k or mask.bit_count()>3*k: return None
                j=min(bits(mask),key=lambda j:len(opts[j]))
                for v,i in opts[j]:
                    T=cover(mask&~v,k-1)
                    if T is not None: return (i,)+T
                return None
            T=cover(need,k)
            if T is not None: return S,T,U
        return None
    steps=total=0; start=time.monotonic()
    while True:
        H,nodes=solve_cnf(clauses,N); total+=nodes
        if H is None: break
        W=witness(H)
        if W is None: raise AssertionError(('COUNTEREXAMPLE candidate',sizes,tuple(bits(H))))
        S,T,U=W
        # Check each new constraint by the literal graph domination witness.
        assert len(set(T))==len(T) and S.bit_count()+len(T)<=m
        assert all(H>>i&1 and S&C[i] for i in T)
        assert U==sum(1<<i for i,c in enumerate(C) if not S&c)
        assert H&U==0
        covered=S
        for j in range(m):
            if S&(3<<(2*j)): covered|=3<<(2*j)
        for i in T: covered|=C[i]
        assert covered==(1<<(2*m))-1
        neg=sum(1<<i for i in T)
        assert (U,neg) not in clauses
        clauses.add((U,neg)); steps+=1
        if steps%100==0: print('progress',sizes,steps,round(time.monotonic()-start,2),flush=True)
    print('UNSAT',sizes,'endpoint choices',len(ss),'blockers',steps,'CNF',len(clauses),'DPLL nodes',total,'seconds',round(time.monotonic()-start,3),flush=True)

def balanced_eight():
    m,groups,C=instances((2,2,2,2)); N=len(C)
    even=sum(1<<(2*j) for j in range(m)); odd=even<<1
    conf=[]
    for c in C:
        flip=((c&even)<<1)|((c&odd)>>1)
        conf.append(sum(1<<i for i,d in enumerate(C) if (flip&d).bit_count()>=3))
    positive=set()
    for v in range(m):
        for b in range(1<<(m-1)):
            s=(b&((1<<v)-1))|((b>>v)<<(v+1))
            S=sum(1<<(2*j+((s>>j)&1)) for j in range(m))|3<<(2*v)
            positive.add(sum(1<<i for i,c in enumerate(C) if not S&c))
    P=tuple(sorted(positive)); M=len(P)
    hit=[sum(1<<j for j,p in enumerate(P) if p>>i&1) for i in range(N)]
    nodes=0; start=time.monotonic()
    @lru_cache(maxsize=200000)
    def dfs(allowed,unhit):
        nonlocal nodes
        nodes+=1
        if not unhit: return True
        best=None; minlen=N
        for j in bits(unhit):
            p=P[j]&allowed; sz=p.bit_count()
            if not sz: return False
            if sz<minlen:
                best=p; minlen=sz
                if sz==1: break
        for i in bits(best):
            b=1<<i
            if dfs(allowed&~conf[i]&~b,unhit&~hit[i]): return True
            allowed&=~b
        return False
    assert not dfs(((1<<N)-1)&~conf[0]&~1,((1<<M)-1)&~hit[0])
    print('UNSAT (2,2,2,2)','variables',N,'positive',M,'conflicts',sum(c.bit_count() for c in conf)//2,'nodes',nodes,'seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':
    import sys
    choices={'1122':(1,1,2,2),'1113':(1,1,1,3)}
    for key in sys.argv[1:] or ['1113','1122','2222']:
        if key=='2222': balanced_eight()
        else: small_pairs(choices[key])
