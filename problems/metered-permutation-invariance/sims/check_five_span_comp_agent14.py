"""Exact diagnostics of span-preserving compensation for all five-label sparse negatives."""
from itertools import product, permutations, combinations_with_replacement
from functools import lru_cache

C1=(1,1,1,1,2); C2=(1,1,1,2,2)
@lru_cache(None)
def perms(c):return sorted(set(permutations(c)))
def starts(g,t):
    p=[0]
    for x in g:p.append(p[-1]+x)
    j=0; L=[]
    for i,x in enumerate(p):
        while p[j]<x-t:j+=1
        L.append(j)
    return tuple(L)
@lru_cache(None)
def count(L,c,n):
    k=0
    for w in perms(c):
        a=[]
        for i,v in enumerate(w):
            while v in a[L[i]:]:v+=1
            if v>n:break
            a.append(v)
        else:k+=1
    return k

def diff(g,t,s,c,n):return count(starts(g,t),c,n)-count(starts(g,s),c,n)

def map1(g,t):
    a,b,c,d=g; H=b+c+d; x=t-b-c; y=t-c-d
    return (H,x+1,y+1,a-x-y-2)
def map2(g,t):
    a,b,c,d=g; H=b+c+d; x=t-b
    return (x+1,d,a-x-d-1,H)
def inverse1(G,t):
    H,u,v,w=G; a=u+v+w; x=u-1; y=v-1; c=2*t-H-x-y
    return (a,t-c-x,c,t-c-y)
def inverse2(G,t):
    u,v,w,H=G; a=u+v+w; x=u-1; b=t-x; d=v; c=H-b-d
    return (a,b,c,d)

def audit(t,s,g,c):
    a,b,cc,d=g
    L=starts(g,t); M=starts(g,s)
    assert diff(g,t,s,c,3)==-1
    assert t<a<=s
    if L==(0,1,1,1,2) and M==(0,0,1,1,2):
        assert b+cc<=t and cc+d<=t and b+cc+d>s
        G=map1(g,t); assert inverse1(G,t)==g
        assert G[0]>s and t<sum(G[1:])<=s
    else:
        assert c==C2 and L==(0,1,1,2,2) and M==(0,0,1,2,2)
        assert b<=t and b+cc>s and cc+d<=t
        G=map2(g,t);assert inverse2(G,t)==g
        assert G[-1]>s and t<sum(G[:3])<=s
    assert min(G)>0 and sum(G)==sum(g)
    assert diff(G,t,s,c,3)>=1
    return G

def main():
    # Full bounded negative table, reproducing A15 with exact recursion.
    checks=0; neg=[]
    for q in range(1,6):
        ls=[()]; cs=[()]
        for i in range(q):
            ls=[v+(j,) for v in ls for j in range(v[-1] if v else 0,i+1)]
            cs=[v+(j,) for v in cs for j in range(v[-1] if v else 1,i+2)]
        for A in ls:
            for B in ls:
                if A==B or not all(a>=b for a,b in zip(A,B)):continue
                for c in cs:
                    for n in range(1,q):
                        x=count(A,c,n);y=count(B,c,n); checks+=1
                        if x<y:neg.append((A,B,c,n,x,y))
    expected=[((0,1,1,1,2),(0,0,1,1,2),C1,3,4,5),
              ((0,1,1,1,2),(0,0,1,1,2),C2,3,7,8),
              ((0,1,1,2,2),(0,0,1,2,2),C2,3,9,10)]
    assert sorted(neg)==sorted(expected),(neg,expected)
    # Enumerate exactly all timing patterns that can be negative,
    # not every ambient four-gap vector. Check injection and compensation.
    cases=0
    for t in range(3,19):
        for s in range(t+1,2*t-1):
            used={C1:set(),C2:set()}
            for a in range(t+1,s+1):
                for b in range(1,t+1):
                    for c in range(1,t+1):
                        for d in range(1,t-c+1):
                            g=(a,b,c,d)
                            if a+b<=s:continue
                            if b+c<=t and b+c+d>s:
                                targets=(C1,C2)
                            elif b+c>s:
                                targets=(C2,)
                            else:continue
                            for content in targets:
                                G=audit(t,s,g,content)
                                assert G not in used[content]
                                used[content].add(G);cases+=1
    print('FIFO comparisons',checks,'negative rows',len(neg),'timing compensation cases',cases)

if __name__=='__main__':main()
