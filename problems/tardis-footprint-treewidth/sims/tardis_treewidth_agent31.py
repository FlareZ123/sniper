#!/usr/bin/env python3
"""Exact replay of the bounded-vertex-integrity TaRDiS hardness reduction."""
from itertools import product, combinations
from random import Random
from math import comb


def make(sizes, allowed):
    k=len(sizes);nodes=[];edges=[]
    def v(name):
        x=len(nodes);nodes.append(name);return x
    def e(a,b):
        assert a!=b;edges.append((a,b))
    clean=v(('cleanup',));support=v(('support',));e(clean,support)
    plus=[v(('plus',i)) for i in range(k)]
    minus=[v(('minus',i)) for i in range(k)]
    check=[v(('check',i)) for i in range(k)]
    groups=[];choice=[];rp=[];rn=[];cleanup=[*plus,*minus]
    for i,n in enumerate(sizes):
        ch=[v(('choice',i,x)) for x in range(n)]
        p=[v(('relay+',i,x)) for x in range(n)]
        q=[v(('relay-',i,x)) for x in range(n)]
        groups.append([check[i],*ch,*p,*q]);choice.append(ch);rp.append(p);rn.append(q)
        cleanup.extend(ch+p+q)
        for a,b,c in zip(ch,p,q):e(a,b);e(a,c)
    for i,ch in enumerate(choice):
        for a in ch:e(check[i],a)
    # Each nonedge requires a disjunction x_i != a or x_j != b.
    positive={};negative={};clauses=[]
    for i,j in combinations(range(k),2):
        for a,b in product(range(sizes[i]),range(sizes[j])):
            if (i,a,j,b) in allowed:continue
            z=v(('clause',i,a,j,b));ports=[]
            for h,x in ((i,a),(j,b)):
                if x>0:
                    p=v(('port+',i,a,j,b,h));positive.setdefault((h,x-1),[]).append(p);ports.append(p)
                if x+1<sizes[h]:
                    p=v(('port-',i,a,j,b,h));negative.setdefault((h,x+1),[]).append(p);ports.append(p)
            clauses.append((z,ports));cleanup.extend(ports)
    for i,n in enumerate(sizes):
        for x in range(n):
            e(rp[i][x],plus[i])
            for p in positive.get((i,x),[]):e(plus[i],p)
        for x in reversed(range(n)):
            e(rn[i][x],minus[i])
            for p in negative.get((i,x),[]):e(minus[i],p)
    for z,ports in clauses:
        for p in ports:e(p,z)
    for a in cleanup:e(clean,a)
    # Verify simple, single activation, apex deletion to components of size <=5.
    static={frozenset((a,b)) for a,b in edges};assert len(static)==len(edges)
    apex={clean,*plus,*minus,*check};adj=[[] for _ in nodes]
    for a,b in edges:
        if a not in apex and b not in apex:adj[a].append(b);adj[b].append(a)
    left=set(range(len(nodes)))-apex
    while left:
        a=left.pop();seen={a};q=[a]
        for x in q:
            for y in adj[x]:
                if y not in seen:seen.add(y);q.append(y)
        left-=seen
        assert len(seen)<=5
        assert sum(len(adj[x]) for x in seen)==2*(len(seen)-1)
    return nodes,edges,groups,choice,(clean,support),clauses


def literal(n,edges,seeds):
    b=seeds
    for u,v in edges:
        mask=(1<<u)|(1<<v)
        if b&mask:b|=mask
    return b


def reaches(n,edges):
    # Track sets of possible initial sources for each current vertex.
    R=[1<<i for i in range(n)]
    for a,b in edges:R[a]=R[b]=R[a]|R[b]
    out=[0]*n
    for a,s in enumerate(R):
        while s:
            z=s&-s;out[z.bit_length()-1]|=1<<a;s-=z
    return out


def check(sizes,allowed,full=False):
    nodes,edges,groups,choice,base,clauses=make(sizes,allowed);n=len(nodes);k=len(sizes)
    good=lambda x:all((i,x[i],j,x[j]) in allowed for i,j in combinations(range(k),2))
    clique=any(good(x) for x in product(*(range(s) for s in sizes)))
    R=reaches(n,edges);target=(1<<n)-1
    assert R==[literal(n,edges,1<<v) for v in range(n)]
    cnt=0;ok=False
    for selected in product(*choice,base):
        out=0
        for v in selected:out|=R[v]
        x=tuple(choice[i].index(selected[i]) for i in range(k))
        assert (out==target)==good(x)
        cnt+=1
    for selected in product(*groups,base):
        out=0
        for v in selected:out|=R[v]
        if out==target:
            ok=True
            x=tuple(nodes[v][2] if nodes[v][0]!='check' else 0 for v in selected[:-1])
            assert good(x)
        cnt+=1
    assert ok==clique
    if full:
        # Unrestricted exact budget enumeration, independent of compulsory-group lemma.
        anyfull=False
        for S in combinations(range(n),k+1):
            out=0
            for v in S:out|=R[v]
            if out==target:
                anyfull=True
                assert all(len(set(S)&set(g))==1 for g in groups)
                assert len(set(S)&set(base))==1
            cnt+=1
        assert anyfull==clique
    return cnt,n,len(edges)


def main():
    rng=Random(3112026);total=0;cases=0;fullcases=0
    for sizes in product(range(1,4),repeat=2):
        P=[(0,a,1,b) for a,b in product(range(sizes[0]),range(sizes[1]))]
        for mask in range(1<<len(P)):
            A={e for j,e in enumerate(P) if mask>>j&1}
            c,n,m=check(sizes,A,full=True);total+=c;cases+=1;fullcases+=1
    print('Exhaustive two-color graphs:',cases,'seed-set/choice checks:',total,flush=True)
    sizes=(2,2,2);P=[(i,a,j,b) for i,j in combinations(range(3),2) for a,b in product(range(2),repeat=2)]
    for mask in range(1<<len(P)):
        A={e for j,e in enumerate(P) if mask>>j&1};c,n,m=check(sizes,A);total+=c;cases+=1
    print('Including exhaustive three-color binary graphs:',cases,'checks:',total,flush=True)
    for _ in range(200):
        sizes=tuple(rng.randrange(1,5) for i in range(rng.randrange(3,5)))
        A={(i,a,j,b) for i,j in combinations(range(len(sizes)),2) for a,b in product(range(sizes[i]),range(sizes[j])) if rng.random()<.6}
        c,n,m=check(sizes,A);total+=c;cases+=1
    print('TOTAL:',cases,'graphs;',fullcases,'unrestricted budget scans;',total,'checks',flush=True)

if __name__=='__main__':main()
