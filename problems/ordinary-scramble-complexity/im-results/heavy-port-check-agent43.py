"""Exact threshold oracle and regression for heavy-port replacement.
Python 3 standard library; no solver dependencies. All cuts, all (k-1)-sets.
"""
from itertools import combinations
from random import Random
from functools import lru_cache

def threshold(n, edges, k, required=None):
    if k > n:
        return False
    full = (1 << n) - 1
    if required is None:
        required = full
    adj = [0] * n
    for u,v,w in edges:
        assert u != v and w > 0
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    cuts = []
    for s in range(1, full, 2):
        if sum(w for u,v,w in edges if ((s>>u)^(s>>v))&1) < k:
            cuts.append(s)
    @lru_cache(None)
    def requirements(c):
        yes = no = 0
        for i,s in enumerate(cuts):
            if not c & s:
                no |= 1<<i
            elif not c & (full^s):
                yes |= 1<<i
        return yes,no
    clauses = set()
    for H in combinations(range(n), k-1):
        left = full ^ sum(1<<v for v in H)
        options = []
        while left:
            todo = left & -left
            c = 0
            while todo:
                v = todo & -todo
                todo ^= v
                if c & v:
                    continue
                c |= v
                todo |= adj[v.bit_length()-1] & left & ~c
            left ^= c
            if c & required:
                options.append(requirements(c))
        if not options:
            return False
        if (0,0) not in options:
            clauses.add(tuple(sorted(set(options))))
    clauses = sorted(clauses, key=len)
    @lru_cache(None)
    def search(yes,no):
        best = None
        for clause in clauses:
            if any((a&~yes)==0 and (b&~no)==0 for a,b in clause):
                continue
            options = [(a,b) for a,b in clause if not (a&no or b&yes)]
            if not options:
                return False
            if best is None or len(options)<len(best):
                best=options
                if len(best)==1:
                    break
        if best is None:
            return True
        return any(search(yes|a,no|b) for a,b in best)
    return search(0,0)

def instance(rng,p,k,mode):
    a=rng.randint(max(p,k-2),k+1)
    w=2*p-1 if mode=='majority' else p
    ds=[1]*p
    for _ in range(rng.randrange(k-p)):
        ds[rng.randrange(p)]+=1
    b=sum(ds)
    edgesA=[(i,i+1,rng.randint(1,2)) for i in range(a-1)]
    edgesA += [(i,j,rng.randint(1,3)) for i in range(a) for j in range(i+2,a) if rng.random()<0.3]
    L=b-min(ds)
    weight=max(1,(L+w-2)//(w-1)) if mode=='majority' else k
    edgesB=[(a+i,a+j,weight) for i in range(w) for j in range(i+1,w)]
    boundary=[(i,a+i,ds[i]) for i in range(p)]
    original=edgesA+edgesB+boundary
    gadget=edgesA+[(a+i,a+j,k) for i in range(p) for j in range(i+1,p)]+boundary
    return a,w,original,gadget

def path_instance(rng,p,k,mode):
    a,w,G,R=instance(rng,p,k,mode)
    H=[]
    for u,v,d in G:
        if u<a<=v:
            z=a+w+u
            H.extend([(u,z,d),(z,v,d)])
        else:
            H.append((u,v,d))
    return a,w+p,H,R

def main():
    rng=Random(430154)
    for p,k in [(2,3),(2,4),(3,4),(3,5),(4,5),(4,6),(5,6)]:
        for mode in ('majority','edge'):
            yes=no=gain=0
            count=12 if p<=4 else 6
            for _ in range(count):
                a,w,G,R=instance(rng,p,k,mode)
                original=threshold(a+w,G,k,(1<<a)-1)
                new_dir=threshold(a+p,R,k,(1<<a)-1)
                new_all=threshold(a+p,R,k)
                assert original==new_dir==new_all,(p,k,mode,a,G)
                yes+=original
                no+=not original
                gain+=original and not threshold(a,[e for e in G if e[1]<a],k)
            print(p,k,mode,yes,no,gain,flush=True)
    for p,k in [(2,3),(2,4),(3,4)]:
        for mode in ('majority','edge'):
            yes=no=gain=0
            for _ in range(8):
                a,w,G,R=path_instance(rng,p,k,mode)
                original=threshold(a+w,G,k,(1<<a)-1)
                new_dir=threshold(a+p,R,k,(1<<a)-1)
                new_all=threshold(a+p,R,k)
                assert original==new_dir==new_all,(p,k,mode,a,G)
                yes+=original
                no+=not original
                gain+=original and not threshold(a,[e for e in G if e[1]<a],k)
            print('paths',p,k,mode,yes,no,gain,flush=True)

if __name__=='__main__':
    main()
