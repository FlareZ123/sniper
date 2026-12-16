#!/usr/bin/env python3
"""Exact bounded checks of the polarity subdivision classification.
No external libraries; the unbounded proof is in the companion manuscript.
"""
import itertools as it


def components(A, adj):
    out = []
    while A:
        todo = A & -A
        C = todo
        A ^= todo
        while todo:
            x = todo & -todo
            todo ^= x
            w = adj[x.bit_length()-1] & A
            A ^= w
            C |= w
            todo |= w
        out.append(C)
    return out


def vertices(A):
    while A:
        x = A & -A
        yield x.bit_length()-1
        A ^= x


def graph(n, edges):
    adj = [0]*n
    for u,v in edges:
        adj[u] |= 1<<v
        adj[v] |= 1<<u
    return adj


def fort(A, adj):
    blue = ((1<<len(adj))-1)^A
    return all((adj[b]&C).bit_count()!=1 for C in components(A,adj) for b in vertices(blue))


def rank3(X, lines):
    X = set(X)
    return len(X) if len(X)<3 else (2 if any(X<=L for L in lines) else 3)


def check_binary():
    pts = range(1,8)
    dot = lambda x,y: (x&y).bit_count()%2
    lines = [{x for x in pts if x!=a and not dot(x,a)} for a in pts if dot(a,a)]
    pattern_count = flat_count = subcheck = 0
    for mult in it.product((1,2),repeat=7):
        if any(mult[a-1]==mult[b-1]==2 and dot(a,a)!=dot(b,b) and not dot(a,b) for a,b in it.combinations(pts,2)):
            continue
        P = [p for p in pts for _ in range(mult[p-1])]
        n = len(P)
        E = [(i,j) for i,j in it.combinations(range(n),2) if P[i]==P[j] or dot(P[i],P[j])]
        adj = graph(n,E)
        rank = [rank3((P[i] for i in vertices(A)),lines) for A in range(1<<n)]
        forts = []
        for A in range(1<<n):
            cycle = all(rank[A^(1<<i)]==rank[A] for i in vertices(A))
            assert fort(A,adj)==cycle, (mult,A,'base fort')
            if cycle:
                forts.append((A,len(components(A,adj))))
        flat_count += len(forts)
        pattern_count += 1
        spokes = [(i,j) for i,j in E if P[i] in (1,2,4) and P[j]==7]
        # Every inadmissible support contains one non-spoke or (if center
        # inflated) two spokes; every admissible support is a subset of the
        # full star or a single spoke. Check all minimal negatives and all
        # subsets of each maximal positive, as required by the rank test.
        tests = [(tuple([e]),False) for e in E if e not in spokes]
        if mult[6]==1:
            tests += [(J,True) for s in range(1,len(spokes)+1) for J in it.combinations(spokes,s)]
        else:
            tests += [((e,),True) for e in spokes]
            tests += [(J,False) for J in it.combinations(spokes,2)]
        for J,good in tests:
            # For positive tests, all nonempty subsets occur separately.
            # For negative tests this tests the specific minimal witness.
            V = 0
            cutadj = adj.copy()
            for i,j in J:
                V |= (1<<i)|(1<<j)
                cutadj[i] ^= 1<<j
                cutadj[j] ^= 1<<i
            bad = any(A&V==V and V.bit_count()-rank[A]+rank[A^V]<=len(J)
                      and len(components(A,cutadj))==c for A,c in forts)
            assert bad != good, (mult,J,good)
            subcheck += 1
    print('binary',pattern_count,'inflations',flat_count,'forts',subcheck,'endpoint/deletion tests PASS')


def check_prime(q):
    P = [(1,a,b) for a in range(q) for b in range(q)] + [(0,1,a) for a in range(q)] + [(0,0,1)]
    dot = lambda a,b: sum(x*y for x,y in zip(a,b))%q
    n = len(P)
    E = [(i,j) for i,j in it.combinations(range(n),2) if dot(P[i],P[j])]
    adj = graph(n,E)
    lines = [{j for j in range(n) if i!=j and not dot(P[i],P[j])} for i in range(n)]
    # Geometric collinearity for prime fields; matroid lines are the
    # loop-deleted polar neighborhoods, not necessarily full geometric lines.
    def determinant(i,j,k):
        a,b,c = P[i],P[j],P[k]
        return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%q
    for u,v in E:
        w = next(i for i in range(n) if determinant(u,v,i) and dot(P[u],P[i]) and dot(P[v],P[i]))
        z = next(i for i in range(n) if all(determinant(a,b,i) for a,b in ((u,v),(u,w),(v,w))))
        A = (1<<u)|(1<<v)|(1<<w)|(1<<z)
        assert fort(A,adj)
        assert rank3((u,v,w,z),lines)==3 and all(rank3(T,lines)==3 for T in it.combinations((u,v,w,z),3))
        assert dot(P[u],P[w]) and dot(P[v],P[w])
    # For every class, the internal twin edge is certified by an independent
    # line not containing the point, with a neighbor on that line.
    for p in range(n):
        L = next(L for L in lines if len(L)>=3 and p not in L and any(dot(P[p],P[t]) for t in L))
        # Require the point not in the geometric line's span in N: since L is
        # the full nontrivial matroid flat, p not in L suffices.
        t = next(t for t in L if dot(P[p],P[t]))
        triple = [t]+[x for x in L if x!=t][:2]
        assert rank3(triple,lines)==2 and rank3(triple+[p],lines)==3
        adj2 = graph(n+1,E+[(p,n)]+[(i,n) for i in range(n) if i!=p and dot(P[i],P[p])])
        A = (1<<p)|(1<<n)|sum(1<<x for x in triple)
        assert fort(A,adj2)
        assert adj2[p]&(1<<t) and adj2[n]&(1<<t)
    print('prime',q,len(E),'cross-edge and',n,'internal-edge certificates PASS')


def literal_exchange(adj):
    n = len(adj)
    full = (1<<n)-1
    # Compute literal closures by finding the union of all forts contained
    # in the initial white set. Subset zeta transform over bitwise OR.
    closures = [A if fort(A,adj) else 0 for A in range(1<<n)]
    for i in range(n):
        bit = 1<<i
        for A in range(1<<n):
            if A&bit:
                closures[A] |= closures[A^bit]
    for A in range(1<<n):
        if closures[A]!=A:
            continue
        for x in vertices(A):
            # Remove x from white = add x as seed; exchange requires that
            # every y removed by the closure also removes x in reverse.
            lost = A^closures[A^(1<<x)]
            for y in vertices(lost):
                if closures[A^(1<<y)]&(1<<x):
                    return False
    return True


def literal_binary():
    dot = lambda a,b:(a&b).bit_count()%2
    count=0
    for mult in [(1,)*7,(2,1,1,1,1,1,1),(1,1,2,1,1,1,1),(1,1,1,1,1,1,2),(2,1,1,1,1,1,2)]:
        P = [p for p in range(1,8) for _ in range(mult[p-1])]
        n=len(P)
        E=[(i,j) for i,j in it.combinations(range(n),2) if P[i]==P[j] or dot(P[i],P[j])]
        spokes=[e for e in E if P[e[0]] in (1,2,4) and P[e[1]]==7]
        cases=[((e,),e in spokes) for e in E]
        cases += [(J,mult[6]==1) for J in it.combinations(spokes,2)]
        if mult[6]==1:
            cases += [(tuple(spokes),True)]
        for F,good in cases:
            newE=[e for e in E if e not in F]
            for k,(u,v) in enumerate(F):
                newE += [(u,n+k),(v,n+k)]
            assert literal_exchange(graph(n+len(F),newE))==good, (mult,F,good)
            count+=1
    print('literal',count,'independent exchange checks PASS')

if __name__=='__main__':
    check_binary()
    for q in (3,5,7,11):
        check_prime(q)
    literal_binary()
