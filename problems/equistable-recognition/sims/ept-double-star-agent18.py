"""Exact small-instance regression for diameter-three EPT triangle recognition."""
import itertools,random,networkx as nx

def reduced(P,m):
    P=[p for p in P if p]
    K=[sum(1<<j for j,p in enumerate(P) if p>>i&1) for i in range(m)]
    keep=[i for i,k in enumerate(K) if k and not any(k&l==k and (k!=l or i>j) for j,l in enumerate(K) if i!=j)]
    return P,keep

def brute(P):
    n=len(P); D=[sum(1<<j for j,y in enumerate(P) if not x&y) for x in P]
    adj=[sum(1<<j for j,y in enumerate(P) if x&y) for x in P]
    def bk(R,C,X):
        if not (C|X):
            for i in range(n):
                if R>>i&1:continue
                for j in range(i):
                    if R>>j&1 or not P[i]&P[j]:continue
                    if not R&adj[i]&adj[j]:return False
            return True
        u=max((i for i in range(n) if (C|X)>>i&1),key=lambda i:(D[i]&C).bit_count())
        cand=C&~D[u]
        while cand:
            b=cand&-cand;i=b.bit_length()-1
            if not bk(R|b,C&D[i],X&D[i]):return False
            C^=b;X|=b;cand^=b
        return True
    return bk(0,(1<<n)-1,0)

def feasible(internal,required,forbid_vertices=0,forbid_pairs=(),occupied=0):
    if required&forbid_vertices:return False
    req=required&~occupied
    G=nx.Graph(); dummy=-1
    for p in internal:
        if p&(occupied|forbid_vertices) or p in forbid_pairs:continue
        idx=[i for i in range(p.bit_length()) if p>>i&1]
        if len(idx)==1:idx.append(dummy);dummy-=1
        a,b=idx
        G.add_edge(a,b,weight=(a>=0 and bool(req>>a&1))+(b>=0 and bool(req>>b&1)))
    M=nx.max_weight_matching(G)
    got=0
    for a,b in M:
        if a>=0:got|=1<<a
        if b>=0:got|=1<<b
    return got&req==req

def leaf_bad(internal, f, occupied, required, extra_forbid=()):
    if occupied&f or required&f:return False
    neigh=0
    for p in internal:
        if p&f:
            if p==f:return False
            neigh|=p^f
    fb=set(extra_forbid)
    if neigh.bit_count()==2:fb.add(neigh)
    return feasible(internal,required|neigh,f,fb,occupied)

def algorithm(P,L,R):
    m=L+R+1
    P,keep=reduced(P,m)
    mask=sum(1<<i for i in keep);P=list(set(p&mask for p in P));P=[p for p in P if p]
    e=1;left=((1<<(L+1))-2)&mask;right=mask&~(left|e)
    if not mask&e:
        for i in keep:
            if leaf_bad(P,1<<i,0,0):return False
        return True
    I=[p for p in P if not p&e and p&left];J=[p for p in P if not p&e and p&right];C=[p for p in P if p&e]
    A=0;B=0
    for p in C:A|=p&left;B|=p&right
    for p in C:
        for side,intern,ports in [(left,I,A),(right,J,B)]:
            occ=p&side
            for i in keep:
                f=1<<i
                if not f&side or f&occ:continue
                K=[q for q in P if q&f]
                if all(q&p for q in K):continue
                if ports&f:
                    if any(q==f for q in intern):continue
                    neigh=0
                    for q in intern:
                        if q&f:neigh|=q^f
                    if feasible(intern,neigh,f,(),occ):return False
                elif leaf_bad(intern,f,occ,0):return False
    if e in C:return True
    al=[0]+[1<<i for i in keep if A>>i&1];bl=[0]+[1<<i for i in keep if B>>i&1]
    def separated_side(intern,ports,expose):
        if expose and expose in intern:return False
        neigh=0
        for q in intern:
            if q&expose:neigh|=q^expose
        return feasible(intern,(ports^expose)|neigh,expose)
    if any((u or v) and all(p&((A^u)|(B^v)) for p in C) and separated_side(I,A,u) and separated_side(J,B,v) for u in al for v in bl):return False
    forbiddenA={A} if A.bit_count()==2 and all(p&A for p in C) else set()
    forbiddenB={B} if B.bit_count()==2 and all(p&B for p in C) else set()
    if feasible(I,A,forbid_pairs=forbiddenA) and feasible(J,B,forbid_pairs=forbiddenB):return False
    feasI=feasible(I,A);feasJ=feasible(J,B)
    if feasJ and any(leaf_bad(I,1<<i,0,A) for i in keep if (1<<i)&left&~A):return False
    if feasI and any(leaf_bad(J,1<<i,0,B) for i in keep if (1<<i)&right&~B):return False
    return True

def allpaths(L,R):
    l=[1<<i for i in range(1,L+1)];r=[1<<i for i in range(L+1,L+R+1)]
    return l+r+[a|b for a,b in itertools.combinations(l,2)]+[a|b for a,b in itertools.combinations(r,2)]+[1|a|b for a in [0]+l for b in [0]+r]

def test():
    rng=random.Random(18);tested=0
    for L,R in [(1,1),(1,2),(2,2),(2,3),(3,3),(3,4),(4,4),(4,5),(5,5)]:
        P=allpaths(L,R)
        fams=([P[i] for i in range(len(P)) if s>>i&1] for s in range(1<<len(P))) if len(P)<=11 else (rng.sample(P,rng.randrange(len(P)+1)) for _ in range(3000))
        for F in fams:
            b=brute(F);a=algorithm(F,L,R);tested+=1
            assert a==b,(L,R,F,a,b)
        print('pass',L,R,tested,flush=True)
    print('PASS',tested)
if __name__=='__main__':test()
