"""Independent exact component-state recursion for Delta(complement) <= 2.
No external packages; does not use isolation formulas to calculate ranks.
P_m=(0,m), C_m=(1,m), P_0 omitted.
"""
from functools import lru_cache

P=lambda m:(0,m)
C=lambda m:(1,m)
B={(P(2),),(P(3),),(C(3),),(C(4),)}
GOOD={P(2),P(3),P(6),C(3),C(5),C(6),C(9)}

def canon(parts):
    return tuple(sorted((t,m) for t,m in parts if m>0))

@lru_cache(None)
def moves(comp):
    t,m=comp
    edges={(j,j+1) for j in range(m-1)}
    if t: edges.add((0,m-1))
    adj=[set() for _ in range(m)]
    for i,j in edges:
        adj[i].add(j);adj[j].add(i)
    results=set()
    for v in range(m):
        for rem in ({v},{v}|adj[v]):
            left=set(range(m))-rem
            parts=[]
            while left:
                frontier={left.pop()};count=0
                while frontier:
                    w=frontier.pop();count+=1
                    more=adj[w]&left;left-=more;frontier|=more
                parts.append(P(count))
            results.add(canon(parts))
    return tuple(results)

@lru_cache(None)
def F(parts):
    if all(c==P(1) for c in parts) or parts in B:return 0
    return 1+min(F(canon(parts[:j]+parts[j+1:]+new))
                 for j,c in enumerate(parts) for new in moves(c))

def formula(parts):
    mu=sum((m+3)//4 if t else (m+2)//4 for t,m in parts)
    save=bool(parts) and all(c in GOOD or c==C(4) for c in parts) and parts.count(C(4))<=1
    return mu-int(save)

def partitions(n,options,j=0):
    if n==0:
        yield ();return
    for k in range(j,len(options)):
        t,m=options[k]
        if m<=n:
            for tail in partitions(n-m,options,k):yield ((t,m),)+tail

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 18
    opts=[P(m) for m in range(1,lim+1)]+[C(m) for m in range(3,lim+1)]
    count=0
    for n in range(lim+1):
        a=0
        for q in partitions(n,opts):
            x,y=F(q),formula(q)
            assert x==y,(q,x,y)
            a+=1
        count+=a
        print(n,a,flush=True)
    print('PASS',count,'component multisets',F.cache_info())
