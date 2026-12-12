"""Constructive Hall two-hole algorithm and degree-transfer certificate."""
from collections import Counter, defaultdict
import random

def hall_permutation(diffs):
    n=len(diffs); assert n>0 and sum(diffs)%n==0
    perm=list(range(n)); residual=0
    for a0 in diffs[:-1]:
        a0%=n
        x=next(i for i in range(n) if (perm[i]-i)%n==residual)
        y=next(i for i in range(n) if i!=x and (perm[i]-i)%n==0)
        p,q=perm[x],perm[y];perm[x]=perm[y]=None
        a=a0; b=(residual-a)%n; visited=set()
        while True:
            assert (x+y+a+b-p-q)%n==0
            if (x+a)%n in (p,q):
                perm[x]=(x+a)%n;perm[y]=q if perm[x]==p else p;break
            if (y+a)%n in (p,q):
                perm[y]=(y+a)%n;perm[x]=q if perm[y]==p else p;break
            r=(p-a)%n
            assert r not in (x,y) and r not in visited
            visited.add(r);t=perm[r];old=(t-r)%n;perm[r]=p
            p,q=q,t;a=old
        residual=b
    assert sorted(perm)==list(range(n))
    assert Counter((j-i)%n for i,j in enumerate(perm))==Counter(x%n for x in diffs)
    return perm

def construct(D,d):
    n=len(D);L=n-d
    assert d>=1 and L>=1 and min(D)>=d and sum(D)==2*d*n-d*(d+1)
    lifetime=[z-d for z in D[d:]]
    lifetime[0]+=d+sum(z-d for z in D[:d])
    assert sum(lifetime)==d*L
    perm=hall_permutation(lifetime)
    buckets=defaultdict(list)
    for i,z in enumerate(lifetime):buckets[z%L].append(i)
    ids=[buckets[(j-i)%L].pop() for i,j in enumerate(perm)]
    shift=(ids.index(0)+1)%L
    ids=ids[shift:]+ids[:shift]
    assert ids[-1]==0
    ell=[lifetime[i] for i in ids]
    assert len({(i+z)%L for i,z in enumerate(ell)})==L
    active={i for i in range(-max(ell),0) if i+ell[i%L]>=0}
    assert len(active)==d
    initial=sorted(active);adj={i:set() for i in initial}
    for i in initial:adj[i]=set(initial)-{i}
    for t in range(L):
        assert len(active)==d
        assert all(active-{i}<=adj[i] for i in active)
        adj[t]=set(active)
        for i in active:adj[i].add(t)
        active={i for i in active|{t} if i+ell[i%L]>t}
    assert len(active)==d and L-1 in active
    target={i:D[j] for j,i in enumerate(initial)}
    target.update({i:D[d+j] for i,j in enumerate(ids)})
    assert sorted(target.values())==sorted(D)
    changed={i for i in adj if len(adj[i])!=target[i]}
    assert changed<=set(initial)|active and len(changed)<=2*d
    assert len(adj)==n and sum(map(len,adj.values()))==sum(D)
    return adj,target,changed

def random_maximal_deg(n,d,rng):
    D=[d]*(d+1)+[0]*(n-d-1)
    for i in range(d+1,n):
        D[i]=d
        for j in rng.sample(range(i),d):D[j]+=1
    rng.shuffle(D);return D

def test():
    rng=random.Random(471952);cases=0;worst=0
    for d in range(1,13):
        for n in range(d+1,91):
            for _ in range(4):
                D=random_maximal_deg(n,d,rng)
                G,T,changed=construct(D,d);cases+=1;worst=max(worst,len(changed))
                for k in (0,1,2,d,2*d):
                    def spread(v):return max(sum(a<=z<=a+k for z in v) for a in v)
                    assert abs(spread([len(a) for a in G.values()])-spread(D))<=2*d
    print('PASS',cases,'maximal-degenerate sequences; maximum actual changed',worst)
    for d in range(1,14):
        for n in range(d+1,70):
            D=[d]*n;D[-1]+=d*(n-d-1)
            construct(D,d);cases+=1
    print('PASS',cases,'total cases including numerical non-graphical stress tests')
if __name__=='__main__':test()
