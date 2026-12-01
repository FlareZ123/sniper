from itertools import product, combinations
import random

def states(n, E, lengths, d):
    inc=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E):
        inc[u].append(i); inc[v].append(i)
    opts=[[(0,-1)]+[(r,i) for i in inc[v] for r in range(1,d+1)] for v in range(n)]
    L=2*d+1
    def a(s,i):
        r,j=s; return r if j==i else -r
    return [S for S in product(*opts)
            if all((a(S[u],i)+a(S[v],i)-lengths[i])%L==0
                   for i,(u,v) in enumerate(E))]

def subdiv(n,E,lengths):
    A=[[] for _ in range(n)]; paths=[]
    for (u,v),ell in zip(E,lengths):
        p=[u]+list(range(len(A),len(A)+ell-1))+[v]
        A.extend([] for _ in range(ell-1)); paths.append(p)
        for a,b in zip(p,p[1:]): A[a].append(b); A[b].append(a)
    return A,paths

def balls(A,d):
    out=[]
    for v in range(len(A)):
        seen={v}; frontier={v}
        for _ in range(d):
            frontier={w for u in frontier for w in A[u]}-seen
            seen.update(frontier)
        out.append(sum(1<<w for w in seen))
    return out

def exact(A,d):
    B=balls(A,d); n=len(A); by=[[] for _ in A]
    for v,b in enumerate(B):
        for w in range(n):
            if b>>w&1: by[w].append(v)
    def go(rem, chosen):
        if not rem:
            yield frozenset(chosen); return
        opts=min(([v for v in by[w] if B[v]&rem==B[v]]
                  for w in range(n) if rem>>w&1),key=len)
        for v in opts: yield from go(rem^B[v],chosen+[v])
    return set(go((1<<n)-1, []))

def decode(S,E,paths,d):
    C={v for v,(r,j) in enumerate(S) if not r}; L=2*d+1
    for i,((u,v),p) in enumerate(zip(E,paths)):
        r,j=S[u]; s,k=S[v]; a=r if j==i else -r; b=s if k==i else -s
        if j==i: C.add(p[r])
        if k==i: C.add(p[-1-s])
        left=d+a+1; right=len(p)-2-d-b
        assert (right-left+1)%L==0
        for x in range(left+d,right+1,L): C.add(p[x])
    return frozenset(C)

def run():
    rng=random.Random(2912); checks=0; code_total=0
    graphs=[(n,[e for i,e in enumerate(combinations(range(n),2)) if mask>>i&1])
            for n in range(1,5) for mask in range(1<<(n*(n-1)//2))]
    for n,E in graphs:
        for d in (1,2,3):
            L=2*d+1
            for residues in ([0]*len(E),[1]*len(E),[rng.randrange(L) for _ in E]):
                lengths=[L+r for r in residues]
                A,P=subdiv(n,E,lengths)
                S=states(n,E,lengths,d)
                D={decode(s,E,P,d) for s in S}; C=exact(A,d)
                assert D==C and len(S)==len(C),(n,E,d,residues,len(D),len(C))
                checks+=1;code_total+=len(C)
    print(checks,'exact code-family comparisons;',code_total,'codes')
if __name__=='__main__': run()
