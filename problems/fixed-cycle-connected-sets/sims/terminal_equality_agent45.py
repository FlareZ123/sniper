#!/usr/bin/env python3
"""Independent finite diagnostic for the all-maximizer terminal-core bound.
Enumerates ALL labelled simple admissible networks with terminals 0,1, n<=6.
No external libraries. The analytic theorem does not depend on this census.
"""
from itertools import combinations
from collections import defaultdict


def flood(adj, mask):
    seen = 0
    todo = mask & -mask
    while todo:
        v = todo & -todo
        todo ^= v
        if not (seen & v):
            seen |= v
            todo |= adj[v.bit_length()-1] & mask & ~seen
    return seen


def components(adj, mask):
    while mask:
        q = flood(adj, mask)
        yield q
        mask ^= q


def is_admissible(adj):
    n=len(adj); full=(1<<n)-1
    if flood(adj,full)!=full: return False
    a=list(adj); a[0]|=2; a[1]|=1
    return all(flood(a,full^(1<<i))==full^(1<<i) for i in range(n))


def path_cycles(adj):
    n=len(adj)
    def paths(v,seen):
        if v==1: return 1
        return sum(paths(w,seen|(1<<w)) for w in range(n)
                   if adj[v]>>w&1 and not seen>>w&1)
    p=paths(0,1)
    d=0
    for s in range(n):
        def cyc(v,seen):
            z=int(seen.bit_count()>=3 and bool(adj[v]>>s&1))
            return z+sum(cyc(w,seen|(1<<w)) for w in range(s+1,n)
                         if adj[v]>>w&1 and not seen>>w&1)
        d+=cyc(s,1<<s)
    assert d%2==0
    return p,d//2


def states(adj):
    n=len(adj); U=V=Z=F=J=0
    for m in range(0,1<<n,4):
        U+=flood(adj,m|1)==m|1
        V+=flood(adj,m|2)==m|2
        Z+=all(q&3 for q in components(adj,m|3))
        F+=flood(adj,m|3)==m|3
        J+=bool(m) and flood(adj,m)==m
    return U,V,Z,F,1,J


# Parse the graph directly. A component of the interior has no terminal edge;
# singleton branches are ordinary twins. All other branches are atoms or tails.
# Node record: (direct flag, twin count, atom interior sizes, tail children).
def parse(adj,u,v,I):
    direct=bool(adj[u]>>v&1)
    twins=0; atoms=[]; children=[]
    for C in components(adj,I):
        du=(adj[u]&C).bit_count(); dv=(adj[v]&C).bit_count()
        assert du and dv
        if C.bit_count()==1:
            twins+=1
        elif du==1:
            c=(adj[u]&C).bit_length()-1
            children.append(parse(adj,c,v,C^(1<<c)))
        elif dv==1:
            c=(adj[v]&C).bit_length()-1
            children.append(parse(adj,u,c,C^(1<<c)))
        else:
            atoms.append(C.bit_count())
    return direct,twins,tuple(atoms),tuple(children)


def marks(node):
    direct,t,atoms,ch=node
    q=int(not direct); k=len(atoms); R=sum(atoms)
    for x in ch:
        q1,k1,R1=marks(x); q+=q1;k+=k1;R+=R1
    return q,k,R


def structure(node):
    """Return active nodes H, neutral unary exceptions, sterile exceptions,
    and exact twin-group count for the asserted maximizing structure."""
    direct,t,atoms,ch=node
    active=[x for x in ch if sum(marks(x))]
    sterile=[x for x in ch if not sum(marks(x))]
    # The only nontrivial sterile branch allowed in an optimum is a star:
    # its child is a direct edge plus at least one trivial twin.
    for x in sterile:
        assert x[0] and x[1]>=1 and not x[2] and not x[3], ('sterile form',node)
    if sterile:
        assert len(sterile)==1 and t==0 and not atoms and not active, ('sterile siblings',node)
    neutral=int(direct and not atoms and len(active)==1 and active[0][0])
    if neutral: assert t==0, ('neutral siblings',node)
    H=1; u=neutral; z=len(sterile); groups=int(t>0)+z
    for x in active:
        H1,u1,z1,g1=structure(x);H+=H1;u+=u1;z+=z1;groups+=g1
    return H,u,z,groups


def main():
    weights=[(1,1,0,1,0,1),(2,1,0,2,0,1),(4,1,0,4,0,1),
             (16,1,0,16,0,1),(2,3,1,2,0,1),(1,1,1,0,0,1)]
    total=0; optimum_records=0; exceptional=[0,0]; exact_zero=0
    for n in range(2,7):
        edges=list(combinations(range(n),2)); best={}; winners=defaultdict(list)
        count=0
        for m in range(1<<len(edges)):
            a=[0]*n
            for i,(u,v) in enumerate(edges):
                if m>>i&1: a[u]|=1<<v;a[v]|=1<<u
            if not is_admissible(a): continue
            count+=1
            p,d=path_cycles(a); D=p*(p-1)//2-d; delta=n-2-p
            assert D>=0
            B=delta+1+4*(D//3)
            root=parse(a,0,1,((1<<n)-1)^3)
            q,k,R=marks(root)
            assert 0<=q+R<=B
            z=states(a)
            for i,w in enumerate(weights):
                val=sum(x*y for x,y in zip(w,z)); key=(p,d,i)
                if key not in best or val>best[key]:
                    best[key]=val;winners[key]=[(root,B,q,k,R)]
                elif val==best[key]: winners[key].append((root,B,q,k,R))
        local=0
        for (p,d,i),ww in winners.items():
            strict=weights[i][0]>weights[i][5] and weights[i][1]>weights[i][5]
            for root,B,q,k,R in ww:
                H,u,z,groups=structure(root)
                assert u+z<=1 and (not strict or u+z==0)
                core=H+1+R+z
                assert core<=max(2,3*B)+1
                assert groups<=max(1,3*B-1)+1
                if strict: assert core<=max(2,3*B)
                exceptional[0]+=u;exceptional[1]+=z
                exact_zero+=B==0 and core==3
                local+=1
        total+=count;optimum_records+=local
        print(f'n={n}: admissible={count}, weighted optimum records={local}')
    print(f'PASS networks={total}, weighted optimum records={optimum_records}, neutral exceptions={exceptional[0]}, sterile exceptions={exceptional[1]}, B=0 core-three records={exact_zero}')

if __name__=='__main__': main()
