"""Exact base-chain and arbitrary cyclic two-terminal gap certificates.
Run: python gap_profiles_agent17.py 25 26 27
      python gap_profiles_agent17.py --test
No external packages; all searches and comparisons use integers.
"""
from functools import lru_cache
from itertools import combinations
import random,sys
INF=10**6

def chain_cost(weights,j):
    L=len(weights)
    if j==L: return 0
    if j==0: return sum(weights)+L
    return min(weights[j-1],weights[j]+min(weights[:j-1],default=INF),sum(weights[j:])+L-j)

def exact_rows(g):
    m=len(g)
    for i,a in enumerate(g):
        weights=[g[(i+k)%m] for k in range(1,m)]
        C=[chain_cost(weights,j) for j in range(m)]
        D=[chain_cost(weights[::-1],m-1-j) for j in range(m)]
        for r in range(a):
            q=a-1-r
            yield [min(r+C[j],q+D[j]) for j in range(m)]

def admissible(rows):
    return all(all(x>=j for j,x in enumerate(sorted(row))) for row in rows)

def ok(g): return admissible(exact_rows(g))

def costs(g,i):
    m=len(g);w=[g[(i+j)%m] for j in range(1,m)];L=m-1
    # Target order B,...,A. Types: exit B, exit A, A then B, B then A.
    return [[chain_cost(w,j) for j in range(m)],
            [chain_cost(w[::-1],L-j) for j in range(m)],
            [w[-1]+chain_cost(w[:-1],j) if j<L else INF for j in range(m)],
            [w[0]+chain_cost(w[1:][::-1],L-j) if j>0 else INF for j in range(m)]]

def local_rows(g,i,extra):
    a=g[i];k=a+2;A=0;B=k-1;adj=[0]*k
    for u,v in [(j,j+1) for j in range(k-1)]+[(A,B)]+list(extra):
        adj[u]|=1<<v;adj[v]|=1<<u
    C=costs(g,i);m=len(g)
    for s in range(1,k-1):
        p=[INF]*4
        @lru_cache(None)
        def dfs(mask,v):
            d=a-(mask&~((1<<A)|(1<<B))).bit_count()
            if v==A:
                t=3 if mask>>B&1 else 1
                p[t]=min(p[t],d)
            if v==B:
                t=2 if mask>>A&1 else 0
                p[t]=min(p[t],d)
            nb=adj[v]&~mask
            while nb:
                bit=nb&-nb;nb-=bit;dfs(mask|bit,bit.bit_length()-1)
        dfs(1<<s,s)
        yield [min(p[t]+C[t][j] for t in range(4)) for j in range(m)]

def find(g,i):
    a=g[i]
    extra=[(u,v) for u,v in combinations(range(a+2),2)
           if v-u>1 and (u,v)!=(0,a+1)]
    def valid(E):
        rr=list(local_rows(g,i,E))
        return admissible(rr),all(len(set(row))==len(g) for row in rr)
    allowed=[e for e in extra if valid([e])[0]]
    def go(E,rem):
        good,done=valid(E)
        if not good:return None
        if done:return E
        for j,e in enumerate(rem):
            z=go(E+[e],rem[j+1:])
            if z is not None:return z
        return None
    return go([],allowed)

def canon(g):
    return min(tuple(g[k:]+g[:k]) for g in (g,g[::-1]) for k in range(len(g)))

def patterns(n,m=5):
    def gen(G,l):
        if l==1:
            if G>=2:yield [G]
            return
        for a in range(2,G-2*(l-1)+1):
            for w in gen(G-a,l-1):yield [a]+w
    return sorted({canon(g) for g in gen(n-m,m) if n-m>=m*(m-1)//2+max(g)+1})

def graph(g,extras):
    m=len(g);n=sum(g)+m;s=[];p=0;A=[0]*n
    for a in g:s.append(p);p+=a+1
    def add(u,v):A[u]|=1<<v;A[v]|=1<<u
    for u in range(n):add(u,(u+1)%n)
    for u,v in combinations(s,2):add(u,v)
    for i,E in enumerate(extras):
        for u,v in E:add((s[i]+u)%n,(s[i]+v)%n)
    return A,s

def raw(A,w,targets):
    n=len(A);F=[n]*len(targets);ts={v:i for i,v in enumerate(targets)}
    @lru_cache(None)
    def dfs(mask,v):
        if v in ts:F[ts[v]]=min(F[ts[v]],n-mask.bit_count())
        nb=A[v]&~mask
        while nb:
            b=nb&-nb;nb-=b;dfs(mask|b,b.bit_length()-1)
    dfs(1<<w,w);return F

def test():
    rng=random.Random(1717);tested=base=0
    for k in range(60):
        m=rng.choice([3,4,5]);g=tuple(rng.randint(2,3) for _ in range(m));extras=[]
        for a in g:
            extras.append([e for e in combinations(range(a+2),2)
                           if e[1]-e[0]>1 and e!=(0,a+1) and rng.random()<.30])
        for ext in ([[] for _ in g],extras):
            A,s=graph(g,ext);B=iter(exact_rows(g))
            for i,a in enumerate(g):
                t=s[i+1:]+s[:i+1]
                for j,row in enumerate(local_rows(g,i,ext[i]),1):
                    z=raw(A,s[i]+j,t);assert row==z,(g,ext,i,j,row,z)
                    tested+=1
                    if not any(ext):
                        assert next(B)==row
                        base+=1
    print('PASS',tested,'rows including',base,'base rows')

if __name__=='__main__':
    if sys.argv[1:]==['--test']:
        test();sys.exit()
    for n in map(int,sys.argv[1:]):
        good=0;hist={};admiss=0;P=patterns(n)
        for idx,g in enumerate(P,1):
            if not ok(g):continue
            admiss+=1;E=[]
            for i in sorted(range(len(g)),key=lambda i:g[i]):
                z=find(g,i)
                if z is None:hist[g[i]]=hist.get(g[i],0)+1;break
                E.append((i,z))
            else:
                good+=1;print('FOUND',n,idx,g,E,flush=True)
        print('DONE',n,'patterns',len(P),'admissible',admiss,'witnesses',good,
              'failhist',hist,flush=True)
