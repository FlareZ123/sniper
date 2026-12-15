from itertools import combinations
from collections import Counter

def path(n,k):
    return [sum(1<<j for j in range(n) if j!=i and abs(i-j)<=k) for i in range(n)]

def deg_graphs(n,k):
    def rec(g,clique):
        i=len(g)
        if i==n:
            yield g,clique
            return
        for Q in combinations(range(i),k):
            h=g.copy()
            h.append(sum(1<<j for j in Q))
            for j in Q:h[j]|=1<<i
            yield from rec(h,clique and all(g[u]>>v&1 for u,v in combinations(Q,2)))
    yield from rec(path(k+1,k),True)

def sat_delete(g,k):
    for v in range(k+1,len(g)):
        H=((1<<v)-1)&~g[v]
        for i in range(v):
            if H>>i&1:
                before=H&((1<<i)-1)
                if (before&g[i]).bit_count()!=min(k,before.bit_count()):
                    return False
    return True

def hist(g):
    h=Counter()
    for S in range(1,1<<len(g)):
        m=0;pat=0;t=0
        for i in range(len(g)):
            if S>>i&1:
                pat|=int(not (g[i]&m))<<t;t+=1;m|=1<<i
        h[t,pat,S.bit_length()]+=1
    return h

def u3(g):
    c=0
    for a,b,v in combinations(range(len(g)),3):
        if g[b]>>a&1 and g[v]&((1<<a)|(1<<b)):c+=1
    return c

def main():
    for k,n in [(1,7),(2,7),(2,8),(3,7),(3,8),(4,8)]:
        p=path(n,k);base=hist(p);u=u3(p);cnt=eq=nc=0
        for g,c in deg_graphs(n,k):
            e=u3(g)==u
            assert e==sat_delete(g,k)
            if e:
                assert hist(g)==base,(k,n,g)
                eq+=1;nc+=not c
            cnt+=1
        print(k,n,cnt,eq,nc,flush=True)
if __name__=='__main__':main()
