"""Exact recursive existence of a TS state with no reachable one-vertex extension."""
from functools import lru_cache
from random import Random
from check_blowup_scc import acyclic,quotient_from_bits
from check_pure_modules import Node

def subsets(m):
    s=m
    while True:
        yield s
        if not s:return
        s=(s-1)&m

def bad_literal(a):
    n=len(a);V={x for x in range(1<<n) if acyclic(a,x)}
    R={x:[] for x in V};reachable=set()
    for x in V:
        if any(not x>>i&1 and x|(1<<i) in V for i in range(n)):reachable.add(x)
        for i in range(n):
            if not x>>i&1:continue
            b=a[i]&~x
            while b:
                c=b&-b;b-=c;y=x^(1<<i)^c
                if y in V:R[y].append(x)
    Q=list(reachable)
    while Q:
        for x in R[Q.pop()]:
            if x not in reachable:reachable.add(x);Q.append(x)
    return frozenset(x.bit_count() for x in V-reachable)

@lru_cache(None)
def bad(t,rev=False):
    if not t.children:return frozenset([1])
    q=len(t.q);A=t.q if not rev else tuple(sum(1<<j for j in range(q) if t.q[j]>>i&1) for i in range(q));P=set(t.sup)
    small=sum(1<<i for i,c in enumerate(t.children) if c.n==1);big=((1<<q)-1)^small
    B=[bad(c,rev) for c in t.children];result=set()
    for H in subsets(big):
        if H not in P:continue
        sums={0}
        for i in range(q):
            if H>>i&1:sums={a+b for a in sums for b in B[i] if b>=2}
        if not sums:continue
        V={L for L in subsets(small) if H|L in P};R={L:[] for L in V};esc=set()
        for L in V:
            S=H|L
            if any(not S>>j&1 and S|(1<<j) in P for j in range(q)):esc.add(L)
            for i in range(q):
                if not L>>i&1:continue
                for j in range(q):
                    if S>>j&1 or not A[i]>>j&1:continue
                    M=L^(1<<i)^(1<<j)
                    if H|M not in P:continue
                    if big>>j&1:esc.add(L)
                    else:R[M].append(L)
        Q=list(esc)
        while Q:
            for L in R[Q.pop()]:
                if L not in esc:esc.add(L);Q.append(L)
        for L in V-esc:result.update(a+L.bit_count() for a in sums)
    return frozenset(result)

def random_tree(n,r):
    if n==1:return Node()
    q=r.randint(2,min(n,5));p=[0]+sorted(r.sample(range(1,n),q-1))+[n]
    return Node([random_tree(b-a,r) for a,b in zip(p,p[1:])],quotient_from_bits(q,r.randrange(1<<(q*(q-1)//2))))

def check(t):
    a=t.a;n=len(a);b=tuple(sum(1<<j for j in range(n) if a[j]>>i&1) for i in range(n))
    assert bad(t)==bad_literal(a),(a,bad(t),bad_literal(a))
    assert bad(t,True)==bad_literal(b),(a,bad(t,True),bad_literal(b))
    return 2*(t.alpha+1)
def main():
    count=instances=0
    for n in range(2,6):
        for x in range(1<<(n*(n-1)//2)):
            t=Node([Node() for _ in range(n)],quotient_from_bits(n,x));count+=check(t);instances+=1
    r=Random(625122026)
    for n in range(2,11):
        for _ in range(60):count+=check(random_tree(n,r));instances+=1
    assert (instances,count)==(1638,17612)
    print('PASS',instances,'instances',count,'direction/size comparisons',flush=True)
if __name__=='__main__':main()
