"""Deterministic tests of path/row-support PSD shields and the topological core cap.
Uses Python standard library and the earlier closure checker only.
"""
from itertools import combinations
from random import Random
from psd_rooted_sectors_agent50 import closure, add_edge, bitset


def plant(rng):
    p, q = rng.randint(1,5), rng.randint(2,5)
    groups = [[i] for i in range(p+q)]
    n = p+q
    E = []
    # Each selected root has two internally disjoint paths to distinct retained roots.
    for i in range(p):
        for target in rng.sample(range(p,p+q),2):
            v = i
            for _ in range(rng.randint(1,3)):
                groups[i].append(n)
                E.append((v,n))
                v = n
                n += 1
            E.append((v,target))
    for i in range(p+1,p+q):
        E.append((i,rng.randrange(p,i)))
    for i in range(p+q):
        for _ in range(rng.randrange(3)):
            E.append((rng.choice(groups[i]),n))
            groups[i].append(n)
            n += 1
    for u,v in combinations(range(n),2):
        if rng.random()<0.08:E.append((u,v))
    U = [v for i in range(p) for v in groups[i]]
    R = [v for i in range(p,p+q) for v in groups[i]]
    nr = p-1+rng.randint(1,4)
    D = list(range(n,n+nr))
    extra = [n+nr,n+nr+1]
    large = 0
    for i in range(1,p):
        j = rng.randrange(i)
        X = rng.sample(groups[i],rng.randint(1,min(3,len(groups[i]))))
        Y = rng.sample(groups[j],rng.randint(1,min(3,len(groups[j]))))
        large += len(X)+len(Y)>2
        for v in X+Y:E.append((D[i-1],v))
    for b in D[p-1:]:
        for v in rng.sample(R,rng.randint(2,min(len(R),5))):E.append((b,v))
        for v in rng.sample(U,rng.randrange(min(4,len(U))+1)):E.append((b,v))
    E.append(tuple(extra))
    for b in D:
        if rng.random()<0.5:
            for v in extra:E.append((b,v))
    for b,c in combinations(D,2):
        if rng.random()<0.25:E.append((b,c))
    adj = [0]*(n+nr+2)
    for u,v in E:add_edge(adj,u,v)
    return adj,D,p,bitset(U),large


def check_shield(rng,trials):
    tested = large = 0
    for _ in range(trials):
        a,D,p,U,L = plant(rng)
        large += L
        assert closure(a,bitset(D))==bitset(D)
        for mask in range(1<<len(D)):
            T = bitset(D[i] for i in range(len(D)) if mask>>i&1)
            A = closure(a,T)
            for x in range(p):
                assert closure(a,T|(1<<x))&~U==A
                tested += 1
    return tested,large


def reachable(a,start,allowed):
    seen=todo=start
    while todo:
        v=todo&-todo;todo^=v
        x=a[v.bit_length()-1]&allowed&~seen
        seen|=x;todo|=x
    return seen


def check_counting(rng,trials):
    tested=loops=0
    for _ in range(trials):
        m,r=rng.randint(3,10),rng.randint(1,7)
        V=(1<<m)-1
        a=[0]*m
        p=rng.uniform(.25,.95)
        for i,j in combinations(range(m),2):
            if rng.random()<p:add_edge(a,i,j)
        jg=a[:]
        for i,j in combinations(range(m),2):
            if rng.random()<.20:add_edge(jg,i,j)
        if reachable(jg,1,V)!=V:continue
        rows=[]
        for _ in range(r):
            if rng.random()<.65:
                size=rng.randint(1,2)
            else:size=rng.randint(3,m)
            rows.append(bitset(rng.sample(range(m),size)))
        if any(a[v].bit_count()+sum(s>>v&1 for s in rows)<r+2 for v in range(m)):continue
        tested+=1;loops+=any(s.bit_count()==1 for s in rows)
        # Exhaustively find a rooted tree packet. This tests the counting conclusion,
        # using stronger support-outside >=2 (which suffices for actual row sizes).
        low=[s for s in rows if s.bit_count()<=2]
        high=[s for s in rows if s.bit_count()>=3]
        l=[0]*m
        for s in low:
            if s.bit_count()==2:
                i=(s&-s).bit_length()-1;j=(s^(s&-s)).bit_length()-1
                add_edge(l,i,j)
        found=False;todo=V
        while todo:
            P=reachable(l,todo&-todo,todo);todo^=P
            R=V^P
            if sum(bool(s&P) for s in low)!=P.bit_count()-1:continue
            if not R or reachable(jg,R&-R,R)!=R:continue
            if any((a[v]&R).bit_count()<2 for v in range(m) if P>>v&1):continue
            if any((s&R).bit_count()<2 for s in high):continue
            found=True;break
        assert found,(a,jg,rows)
    return tested,loops


def check_cap(rng,trials):
    checks=sat=ext=0
    for _ in range(trials):
        # Random multipartite base, independently subdivide its edges, then add ambient edges.
        parts=[rng.randint(1,2) for _ in range(rng.randint(3,5))]
        h=sum(parts);c=h-max(parts)
        colors=[i for i,p in enumerate(parts) for _ in range(p)]
        E=[];n=h
        for u,v in combinations(range(h),2):
            if colors[u]==colors[v]:continue
            if rng.random()<.5:E.extend([(u,n),(n,v)]);n+=1
            else:E.append((u,v))
        n+=rng.randrange(4)
        a=[0]*n
        for u,v in E:add_edge(a,u,v)
        for u,v in combinations(range(n),2):
            if rng.random()<.13:add_edge(a,u,v)
        k=rng.randrange(c)
        S=bitset(rng.sample(range(n),k));B=closure(a,S)
        core=(1<<h)-1
        assert (B&core).bit_count()<=k
        W=core&~B
        assert W and (reachable(a,W&-W,((1<<n)-1)^B)&W)==W
        checks+=1
        seeds=[v for v in range(n) if S>>v&1]
        if any(closure(a,S^(1<<s))>>s&1 for s in seeds):continue
        if (B&core).bit_count()==k:
            sat+=1
            assert all(all(not (closure(a,(S^(1<<s))|(1<<x))>>s&1) for s in seeds) for x in range(h) if W>>x&1)
        if c>=k+2:
            ext+=1
            assert any(all(not (closure(a,(S^(1<<s))|(1<<x))>>s&1) for s in seeds) for x in range(h) if W>>x&1)
    return checks,sat,ext


if __name__=='__main__':
    rng=Random(50168920261203)
    print('shield checks, larger tree rows:',check_shield(rng,150))
    print('counting instances, with loops:',check_counting(rng,30000))
    print('cap checks, saturated extension, degree-gap extensions:',check_cap(rng,2000))
    print('PASS')
