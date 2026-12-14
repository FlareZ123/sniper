from itertools import combinations
from functools import lru_cache

B = [(0,1),(2,3),(3,4),(5,6),(6,7),(7,8),(8,5),(0,9),(1,9),(3,9),(2,10),(5,10),(7,10),(4,11),(6,11),(8,11)]
E = set(tuple(sorted((u+o,v+o))) for o in (0,12) for u,v in B)|{(0,12),(1,13)}
S = frozenset([9,10,11,21,22,23])

def graph(V,E):
    V=sorted(V); index={v:i for i,v in enumerate(V)}; A=[0]*len(V)
    for u,v in E:
        i,j=index[u],index[v]
        if i==j:return None
        A[i]|=1<<j; A[j]|=1<<i
    return V,A

def good(V,E,S):
    if len(S)!=6 or not S<=V:return False
    G=graph(V,E)
    if G is None:return False
    vs,A=G
    if max(map(int.bit_count,A))>3:return False
    if any(u in S and v in S for u,v in E):return False
    if any(v not in S and not any((min(v,w),max(v,w)) in E for w in S) for v in V):return False
    seen=1
    while True:
        old=seen
        for i,a in enumerate(A):
            if seen>>i&1:seen|=a
        if old==seen:break
    return seen==(1<<len(V))-1

def find_small(V,E,k=9):
    vs,A=graph(V,E)
    @lru_cache(None)
    def f(U,F,k):
        if not U:return True
        if k<0 or F.bit_count()>2*k:return False
        z=F or U; b=z&-z; v=b.bit_length()-1; R=U^b
        if not(F&b) and f(R,(F|A[v])&R,k):return True
        W=A[v]&R
        while k and W:
            w=W&-W; W^=w; r=R^w
            if f(r,F&r,k-1):return True
        return False
    return f((1<<len(V))-1,0,k)

def candidates(V,E,S):
    for v in sorted(V-S):
        es={e for e in E if v not in e}; yield ('delete',v),V-{v},es,S
    for u,v in combinations(sorted(V-S),2):
        es=set()
        for a,b in E:
            a=u if a==v else a;b=u if b==v else b
            if a!=b:es.add(tuple(sorted((a,b))))
        yield ('merge',u,v),V-{v},es,S

def add_edges(V,E,S):
    # only add between leaves to preserve efficient dominating witness
    deg={v:sum(v in e for e in E) for v in V}; free=[v for v in V-S if deg[v]<3]
    opts=[(u,v) for u,v in combinations(sorted(free),2) if (u,v) not in E]
    def rec(i,es):
        if i==len(opts):
            yield es;return
        u,v=opts[i]
        yield from rec(i+1,es)
        if deg[u]<3 and deg[v]<3:
            deg[u]+=1;deg[v]+=1
            yield from rec(i+1,es|{(u,v)})
            deg[u]-=1;deg[v]-=1
    yield from rec(0,E)

if __name__=='__main__':
    V=frozenset(range(24))
    count=0; seen=set(); failures=[]
    for desc,W,F,T in candidates(V,E,S):
        if not good(W,F,T):continue
        for H in add_edges(W,F,T):
            key=(W,frozenset(H));
            if key in seen:continue
            seen.add(key);count+=1
            if not find_small(W,H):
                failures.append((desc,W,H,T)); print('COUNTEREXAMPLE',desc,len(W),len(H),'added',sorted(H-F),'edges',sorted(H),flush=True)
                break
    print('tested',count,'failures',len(failures),flush=True)
