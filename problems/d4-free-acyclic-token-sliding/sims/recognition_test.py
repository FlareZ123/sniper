import random
from itertools import combinations
from region_algorithm import recognize, d4_strong, brute_strong

def check(n,edge,k):
    states=[A for A in combinations(range(n),k) if not any(
        edge(u,v) and edge(v,w) and edge(w,u) or
        edge(v,u) and edge(u,w) and edge(w,v) for u,v,w in combinations(A,3))]
    g={A:set() for A in states}
    for A in states:
        for u in A:
            for v in range(n):
                if v not in A and edge(u,v):
                    B=tuple(sorted(set(A)-{u}|{v}))
                    if B in g:g[A].add(B)
    assert d4_strong(n,edge,k)==brute_strong(g),(n,k)

def run():
    rng=random.Random(107);cnt=0
    for n in range(1,8):
        for k in range(n+1):
            check(n,lambda u,v:u<v,k);cnt+=1
        for q in range(3,n+1,2):
            for cuts in combinations(range(1,n),q-1):
                c=tuple(b-a for a,b in zip((0,*cuts),(*cuts,n)))
                if c!=min(c[i:]+c[:i] for i in range(q)):continue
                for sink in range(3):
                    bs=[i for i,a in enumerate(c) for _ in range(a)]
                    def e(u,v):
                        if u>=n or v>=n:return u<v
                        return (bs[u]==bs[v] and u<v) or 0<(bs[v]-bs[u])%q<=q//2
                    perm=list(range(n+sink));rng.shuffle(perm)
                    def edge(u,v):return e(perm[u],perm[v])
                    dat=recognize(n+sink,edge)
                    assert dat[1]==sink and dat[0] in tuple(c[i:]+c[:i] for i in range(q)),(c,sink,dat)
                    for k in range(n+sink+1):
                        check(n+sink,edge,k);cnt+=1
    print('recognition + sink exact PASS',cnt)

if __name__=='__main__':run()
