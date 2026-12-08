"""Exact all-positive bouquet theorem: construction and independent checks."""
from itertools import product
from math import gcd
from random import Random


def primitive(p,q):
    return gcd(*(abs(x-y) for x,y in zip(p,q))) == 1


def weight(m):
    return m+(m%2==0)


def good_edge(a,b):
    return a%2!=b%2 or gcd(weight(a),weight(b))==1


def good(m):
    n=len(m)
    return n%2==0 or any(good_edge(m[i],m[(i+1)%n]) for i in range(n))


def independent_cover(m):
    n=len(m)
    if not good(m):
        return None
    if all(k==1 for k in m):
        return set()
    if 1 in m:
        Z=set()
        start=m.index(1)
        run=0
        for j in range(1,n):
            i=(start+j)%n
            if m[i]==1:
                run=0
            else:
                if run%2==0: Z.add(i)
                run+=1
    elif n%2==0:
        Z=set(range(0,n,2))
    else:
        i=next(i for i in range(n) if good_edge(m[i],m[(i+1)%n]))
        Z={(i+1+j)%n for j in range(1,n-1,2)}
    assert Z and all(m[i]>=2 for i in Z)
    assert all(not(i in Z and (i+1)%n in Z) for i in range(n))
    assert all(good_edge(m[i],m[(i+1)%n]) or i in Z or (i+1)%n in Z for i in range(n))
    return Z


def construct(m):
    n=len(m)
    assert n>=3 and all(a>=1 for a in m)
    Z=independent_cover(m)
    if Z is None: return None
    if not Z:
        assert all(k==1 for k in m)
        missing=[i%2 for i in range(n)]
        if n%2: missing[-1]=2
        return [0]*n,[[int(j==c) for j in range(3)] for c in missing]
    # Each nonzero run is colored separately. An odd bouquet forces equal
    # central ports; an even bouquet forces a change. Consecutive even
    # bouquets have distinct missing colors by the distance-two rule.
    edges=[None]*n
    for z in Z:
        i=(z+1)%n
        prev=0
        edges[z]=prev
        while i not in Z:
            if m[i]%2:
                c=prev
            else:
                forbidden={prev}
                if (i-1)%n not in Z and m[i-1]%2==0:
                    forbidden.add(edges[(i-2)%n])
                c=next(j for j in range(3) if j not in forbidden)
            edges[i]=c
            prev=c
            i=(i+1)%n
    assert all(e is not None for e in edges)
    missing=[None]*n
    forbidden=[set() for _ in m]
    target=[None]*n
    for i,k in enumerate(m):
        if i not in Z and k%2==0:
            a,b=edges[i-1],edges[i]
            assert a!=b
            missing[i]=3-a-b
    for i in Z:
        k=m[i]; a,b=edges[i-1],edges[i]
        l,r=(i-1)%n,(i+1)%n
        if k%2==0:
            c=next(j for j in range(3) if j not in {a,b})
            p=[k]*3;p[c]=2
            if m[l]%2: forbidden[l].add(a)
            if m[r]%2: forbidden[r].add(b)
        elif a==b:
            p=[k-1]*3;p[a]=4
        else:
            c=3-a-b
            if m[l]%2==0 and m[r]%2==0:
                mid=next(j for j in range(3) if j not in {missing[l],missing[r]})
                high=next(j for j in (a,b) if j!=mid)
                small=3-mid-high
            elif m[l]%2==0:
                high,mid,small=b,a,c
            elif m[r]%2==0:
                high,mid,small=a,b,c
            else:
                high,mid,small=a,b,c
                forbidden[r].add(a)
            p=[0]*3;p[high]=k+1;p[mid]=k-1;p[small]=2
        target[i]=p
    # Each odd nonzero hub has one forbidden color per non-odd-nonzero
    # neighbor at most. Greedy list coloring on disjoint paths suffices.
    for i in range(n):
        if i in Z or m[i]%2==0: continue
        for j in ((i-1)%n,(i+1)%n):
            if j not in Z and m[j]%2==0:
                forbidden[i].add(missing[j])
    odd={i for i in range(n) if i not in Z and m[i]%2}
    for i in odd:
        if (i-1)%n in odd: continue
        j=i;prev=None
        while j in odd:
            forbid=forbidden[j]|({prev} if prev is not None else set())
            missing[j]=next(c for c in range(3) if c not in forbid)
            prev=missing[j];j=(j+1)%n
    omissions=[]
    for i,k in enumerate(m):
        a,b=edges[i-1],edges[i]
        if i in Z:
            q=[(a==j)+(b==j) for j in range(3)]
            o=[k+q[j]-target[i][j] for j in range(3)]
            assert min(o)>=0 and sum(o)==k
            omissions.append(o)
        else:
            o=missing[i];assert o in range(3)
            omissions.append([k if j==o else 0 for j in range(3)])
    return edges,omissions


def expand(m,edges,omissions,k=3):
    n=len(m)
    es=[(i,(i+1)%n,edges[i]) for i in range(n)]
    nv=n
    for i,o in enumerate(omissions):
        for c,cnt in enumerate(o):
            a,b=[j for j in range(3) if j!=c]
            for _ in range(cnt):
                es += [(i,nv,a),(nv,nv+1,c),(nv+1,i,b)]
                nv+=2
    p=[[0]*k for _ in range(nv)]
    for u,v,c in es:
        p[u][c]+=1; p[v][c]+=1
    assert all(primitive(p[u],p[v]) for u,v,c in es),(m,edges,omissions)
    return len(es)


def options(m,a,b,parity=False):
    out=[]
    for x in range(m+1):
        for y in range(m-x+1):
            o=(x,y,m-x-y)
            p=tuple(m-o[j]+(a==j)+(b==j) for j in range(3))
            ports={j for c,num in enumerate(o) if num for j in range(3) if j!=c}
            if all((any((p[j]-(j!=h))%2 for j in range(3)) if parity else primitive(p,[int(j!=h) for j in range(3)])) for h in ports):
                out.append(p)
    return out


def brute(m,parity=False):
    n=len(m)
    opts=[{(a,b):options(k,a,b,parity) for a,b in product(range(3),repeat=2)} for k in m]
    sep=(lambda p,q:any((x-y)%2 for x,y in zip(p,q))) if parity else primitive
    for e in product(range(3),repeat=n):
        oo=[opts[i][e[i-1],e[i]] for i in range(n)]
        if any(not a for a in oo): continue
        for first in oo[0]:
            ps=[first]
            for a in oo[1:]:
                ps=[q for q in a if any(sep(p,q) for p in ps)]
                if not ps: break
            if any(sep(p,first) for p in ps): return True
    return False


def four(core,types,m):
    n=len(m)
    es=[(u,v,0) for u,v in core]
    assert all(types[u]!=types[v] for u,v in core)
    nv=n
    for i,k in enumerate(m):
        t=types[i]
        assert k>=1 or t==0
        for j in range(k):
            if j==0 and t!=0:
                a,b,c=0,t+1,5-(t+1)
            else:
                a,b,c=0,1,3 if t==1 else 2
            es += [(i,nv,a),(nv,nv+1,c),(nv+1,i,b)]
            nv+=2
    p=[[0]*4 for _ in range(nv)]
    for u,v,c in es:
        p[u][c]+=1;p[v][c]+=1
    assert all(primitive(p[u],p[v]) for u,v,c in es)
    return len(es)


def main():
    counts=[0,0,0,0,0]
    for n,vals in [(3,list(range(1,13))),(4,[1,2,3,4,5]),(5,[1,2,3,4]),(6,[1,2,3])]:
        for m in product(vals,repeat=n):
            expected=good(m)
            assert brute(m)==expected,(m,expected)
            assert brute(m,True),m
            counts[0]+=1
            counts[1]+=not expected
            if expected:
                counts[2]+=expand(m,*construct(m))
    rng=Random(10620261208)
    for _ in range(3500):
        n=rng.randrange(3,40)
        m=[rng.randrange(1,70) for _ in range(n)]
        c=construct(m)
        assert (c is not None)==good(m)
        if c: counts[2]+=expand(m,*c)
        types=[rng.randrange(3) for _ in range(n)]
        core=[(i,j) for i in range(n) for j in range(i+1,n) if types[i]!=types[j] and rng.random()<.25]
        m=[rng.randrange(1 if t else 0,20) for t in types]
        counts[3]+=four(core,types,m)
        counts[4]+=1
    print('PASS exhaustive cases, strict parity gaps, 3-colour edges, 4-colour edges, random cases',*counts)

if __name__=='__main__': main()
