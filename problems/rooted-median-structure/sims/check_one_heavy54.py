"""Literal graph diagnostics for the one-heavy-coordinate median-locus theorem.
Enumerate connected majority-closed Boolean families on <=3 coordinates,
then larger nonproduct examples with controlled heavy-class multiplicity.
No reliance on the proposed graph-metric formula in medico recognition.
"""
from collections import deque, Counter
from itertools import combinations_with_replacement, product


def distances(adj):
    n = len(adj)
    D = []
    for s in range(n):
        d = [-1]*n
        d[s] = 0
        q = deque([s])
        while q:
            u = q.popleft()
            for v in adj[u]:
                if d[v] < 0:
                    d[v] = d[u]+1
                    q.append(v)
        assert min(d) >= 0
        D.append(d)
    return D


def valid(S, d):
    if len(S) < 2 or not all(any(x>>i&1 for x in S) and any(not(x>>i&1) for x in S) for i in range(d)):
        return False
    if any((x&y)|(x&z)|(y&z) not in S for x,y,z in combinations_with_replacement(S,3)):
        return False
    V = sorted(S)
    # Connectivity plus exact Hamming isometry; disconnected families excluded.
    for x in V:
        seen={x}; q=[x]
        for u in q:
            for i in range(d):
                v=u^(1<<i)
                if v in S and v not in seen:
                    seen.add(v); q.append(v)
        if seen != S:
            return False
    adj=[[j for j,y in enumerate(V) if (x^y).bit_count()==1] for x in V]
    D=distances(adj)
    assert all(D[i][j]==(x^y).bit_count() for i,x in enumerate(V) for j,y in enumerate(V))
    return True


def block(w, option):
    # Hasse graph of ladder, optionally one or two new diamond middles.
    P=list(product(range(w),range(2)))
    adj={p:set() for p in P}
    for a in P:
        for b in P:
            if sum(abs(i-j) for i,j in zip(a,b))==1:
                adj[a].add(b)
    def add_middle(p,l,u):
        adj[p]={l,u}; adj[l].add(p); adj[u].add(p)
    if option>=1:
        add_middle((-1,-1),(0,0),(1,1))
    if option==2:
        assert w>=3
        add_middle((-2,-2),(w-2,0),(w-1,1))
    C=[[(0,0),(0,1),(1,1)],[(w-2,0),(w-1,0),(w-1,1)]]
    if option==1:
        C=C[1:] if w>=3 else []
    elif option==2:
        C=[]
    return adj,C


def host(M0,M1,w,opt,placement):
    C=M0&M1
    P,chains=block(w,opt)
    b,t=(0,0),(w-1,1)
    H={(b,x,0) for x in M0}|{(t,x,0) for x in M1}|{(p,x,0) for x in C for p in P}
    V=sorted(H|{(p,x,k+1) for k,(ch,x) in enumerate(zip(chains,placement)) for p in ch})
    index={v:i for i,v in enumerate(V)}
    adj=[[] for v in V]
    dim=max(M0|M1).bit_length()
    for i,(p,x,q) in enumerate(V):
        candidates=[(a,x,q) for a in P[p]]+[(p,x^(1<<j),q) for j in range(dim)]
        candidates += ([(p,x,0)] if q else [(p,x,k+1) for k in range(len(chains))])
        adj[i]=[index[v] for v in candidates if v in index]
    D=distances(adj)
    n=len(V)
    roots={index[(b,x,0)] for x in M0}|{index[(t,x,0)] for x in M1}
    found=set()
    # Actual intervals in the literal graph. The medico test is triple
    # interval intersection size exactly one for every pair.
    I=[[sum(1<<k for k in range(n) if D[i][k]+D[k][j]==D[i][j]) for j in range(n)] for i in range(n)]
    for r in range(n):
        if all((I[r][i]&I[r][j]&I[i][j]).bit_count()==1 for i in range(n) for j in range(i+1,n)):
            found.add(r)
    assert found==roots, (M0,M1,w,opt,placement,[V[i] for i in found^roots])
    for i in roots:
        p,x,q=V[i]
        for j in roots:
            a,y,r=V[j]
            assert D[i][j]==(x^y).bit_count()+w*(p!=a)
    base=len(M0)+len(M1)+(2*w-2)*len(C)
    N=base+(min(6,len(C)) if w==2 else min(6,3+len(C),2*len(C)))
    assert n==N
    return n


def run():
    cases=set()
    for d in range(2,4):
        for s in range(1,1<<(1<<d),2):
            S={x for x in range(1<<d) if s>>x&1}
            if not valid(S,d): continue
            for i in range(d):
                def rem(x): return (x&((1<<i)-1))|((x>>(i+1))<<i)
                A={rem(x) for x in S if not(x>>i&1)}
                B={rem(x) for x in S if x>>i&1}
                if A==B or not A&B: continue
                cases.add((tuple(sorted(A)),tuple(sorted(B))))
    # Every c=1..8 occurs in a nonproduct locus: path on c vertices
    # in a cube, plus a bottom-only pendant coordinate at one endpoint.
    # Additional cube cores exercise dense crossing classes.
    for c in range(1,9):
        C={(1<<i)-1 for i in range(c)}
        A=C|{1<<(c-1)}
        cases.add((tuple(sorted(A)),tuple(sorted(C))))
    for d in (2,3):
        C=set(range(1<<d)); A=C|{1<<d}
        cases.add((tuple(sorted(A)),tuple(sorted(C))))
    counts=Counter(); max_n=0
    for a,b in sorted(cases):
        A,B=set(a),set(b); C=sorted(A&B); c=len(C)
        for w in (2,3,4,5):
            costs=[6,c] if w==2 else [6,c+3,2*c]
            for opt,co in enumerate(costs):
                if co!=min(costs): continue
                P,ch=block(w,opt)
                for placement in product(C,repeat=len(ch)):
                    n=host(A,B,w,opt,placement)
                    counts[w,c,opt]+=1; max_n=max(max_n,n)
    print('nonproduct layer pairs:',len(cases))
    print('host tests:',sum(counts.values()),'maximum order:',max_n)
    print('weight, multiplicity, option -> count:',sorted(counts.items()))

if __name__=='__main__': run()
