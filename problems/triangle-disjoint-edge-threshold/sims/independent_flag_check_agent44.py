#!/usr/bin/env python3
"""Independent six-vertex checks: unlabelled host coverage, support, and exact
one-/two-root Gram matrices and disjoint moment identities. No imports from
Agent22's certificate. Python standard library only, assertions enabled.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb


def edges(n):
    return list(combinations(range(n), 2))


def get_edge(mask, n, i, j):
    if i == j:
        return 0
    if i > j:
        i, j = j, i
    return (mask >> (i * (2*n-i-1)//2+j-i-1)) & 1


def relabel(mask, n, p):
    return sum(get_edge(mask, n, p[i], p[j]) << k
               for k, (i,j) in enumerate(edges(n)))


def orbit_table(n):
    # Generate every image of each newly encountered labelled mask.
    # No reliance on a graph atlas or the author's orbit generator.
    table = {}
    for mask in range(1 << comb(n,2)):
        if mask in table:
            continue
        orbit = {relabel(mask,n,p) for p in permutations(range(n))}
        assert min(orbit) == mask and not orbit.intersection(table)
        table.update((v,mask) for v in orbit)
    assert len(table) == 1 << comb(n,2)
    return table


def support(mask):
    # A nonempty isolated clique must be a complete connected component.
    # The remainder must have independence number at most two.
    def no_independent_triple(vertices):
        return all(any(get_edge(mask,6,i,j) for i,j in combinations(t,2))
                   for t in combinations(vertices,3))
    remaining = set(range(6)); components = []
    while remaining:
        stack = [remaining.pop()]; component = set(stack)
        while stack:
            v = stack.pop()
            neighbors = {u for u in remaining if get_edge(mask,6,u,v)}
            remaining -= neighbors; component |= neighbors; stack.extend(neighbors)
        components.append(component)
    return no_independent_triple(range(6)) or any(
        all(get_edge(mask,6,i,j) for i,j in combinations(C,2)) and
        no_independent_triple(set(range(6))-C) for C in components)


def bernoulli_masks(probabilities):
    terms = [(0,F(1))]
    for k,p in enumerate(probabilities):
        new = []
        for mask,weight in terms:
            if p < 1:
                new.append((mask,weight*(1-p)))
            if p > 0:
                new.append((mask | (1 << k),weight*p))
        terms = new
    return terms


def mul(values):
    p=F(1)
    for x in values: p*=x
    return p


def induced_distribution(weights, matrix, n, table):
    out = defaultdict(F)
    for labs in product(range(len(weights)),repeat=n):
        mass=mul(weights[i] for i in labs)
        for m,p in bernoulli_masks([matrix[labs[i]][labs[j]] for i,j in edges(n)]):
            out[table[m]]+=mass*p
    assert sum(out.values())==1
    return out


def induced_mask(mask,n,vertices):
    return sum(get_edge(mask,n,vertices[i],vertices[j])<<k
               for k,(i,j) in enumerate(edges(len(vertices))))


def flag_one(mask,root,pair):
    i,j=pair
    return 2*(get_edge(mask,6,root,i)+get_edge(mask,6,root,j))+get_edge(mask,6,i,j)


def host_gram_one(mask):
    out=Counter()
    for root in range(6):
        others=set(range(6))-{root}
        for pair in combinations(others,2):
            for pair2 in combinations(others-set(pair),2):
                out[flag_one(mask,root,pair),flag_one(mask,root,pair2)]+=1
    assert sum(out.values())==180
    return out


def host_gram_two(mask):
    out=Counter()
    for x,y in permutations(range(6),2):
        if not get_edge(mask,6,x,y): continue
        for i,j in permutations(set(range(6))-{x,y},2):
            u=2*get_edge(mask,6,x,i)+get_edge(mask,6,y,i)
            v=2*get_edge(mask,6,x,j)+get_edge(mask,6,y,j)
            out[u,v]+=1
    return out


def conditional_one(weights,matrix,root):
    out=[F(0)]*6
    for i,j in product(range(len(weights)),repeat=2):
        for mask,p in bernoulli_masks([matrix[root][i],matrix[root][j],matrix[i][j]]):
            k=(mask&1)+((mask>>1)&1); e=(mask>>2)&1
            out[2*k+e]+=weights[i]*weights[j]*p
    assert sum(out)==1
    return out


def conditional_two(weights,matrix,x,y):
    out=[F(0)]*4
    for i,w in enumerate(weights):
        for bits,p in bernoulli_masks([matrix[y][i],matrix[x][i]]):
            out[bits]+=w*p
    assert sum(out)==1
    return out


def moments(mask,tables):
    q=F(mask.bit_count(),15)
    d=F(sum(comb(sum(get_edge(mask,6,i,j) for j in range(6)),2) for i in range(6)),60)
    A=F(sum(not any(get_edge(mask,6,i,j) for i,j in combinations(t,2))
            for t in combinations(range(6),3)),20)
    B=F(sum(all(get_edge(mask,6,i,j) for i,j in combinations(t,2))
            for t in combinations(range(6),3)),20)
    assert A+B==1-3*q+3*d
    rows={}
    for j in (0,2,3,4):
        P,E=Counter(),Counter()
        for S in combinations(range(6),j):
            t=tables[j][induced_mask(mask,6,S)]
            for x,y in combinations(set(range(6))-set(S),2):
                P[t]+=1; E[t]+=get_edge(mask,6,x,y)
        den=comb(6,j)*comb(6-j,2)
        assert sum(P.values())==den
        for t in set(tables[j].values()):rows[j,t]=F(P[t],den),F(E[t],den)
    assert len(rows)==18
    return (q,d,A,B),rows


def run_case(name,weights,matrix,tables,hostdata,require_support=False):
    dist=induced_distribution(weights,matrix,6,tables[6])
    q=sum(weights[i]*weights[j]*matrix[i][j] for i,j in product(range(len(weights)),repeat=2))
    degrees=[sum(w*e for w,e in zip(weights,row)) for row in matrix]
    D=sum(w*d*d for w,d in zip(weights,degrees))
    blue=sum(weights[i]*weights[j]*weights[k]*matrix[i][j]*matrix[j][k]*matrix[k][i]
             for i,j,k in product(range(len(weights)),repeat=3))
    red=sum(weights[i]*weights[j]*weights[k]*(1-matrix[i][j])*(1-matrix[j][k])*(1-matrix[k][i])
             for i,j,k in product(range(len(weights)),repeat=3))
    assert tuple(sum(p*hostdata[m][0][i] for m,p in dist.items()) for i in range(4))==(q,D,red,blue)
    for row in hostdata[next(iter(dist))][1]:
        p=sum(mass*hostdata[m][1][row][0] for m,mass in dist.items())
        e=sum(mass*hostdata[m][1][row][1] for m,mass in dist.items())
        assert e==q*p
    fs=[conditional_one(weights,matrix,x) for x in range(len(weights))]
    gs={(x,y):conditional_two(weights,matrix,x,y) for x,y in product(range(len(weights)),repeat=2)}
    for i,j in product(range(6),repeat=2):
        empirical=sum(p*F(hostdata[m][2][i,j],180) for m,p in dist.items())
        expected=sum(w*f[i]*f[j] for w,f in zip(weights,fs))
        assert empirical==expected
    for i,j in product(range(4),repeat=2):
        empirical=sum(p*F(hostdata[m][3][i,j],360) for m,p in dist.items())
        expected=sum(weights[x]*weights[y]*matrix[x][y]*g[i]*g[j] for (x,y),g in gs.items())
        assert empirical==expected
    if require_support:
        a=weights[0]; beta=degrees[1]; b=1-a
        assert all(support(m) for m in dist)
        assert degrees==[a,beta,beta] and a>beta and q==a*a+b*beta
        for f in fs:
            assert sum(f[2*k+e]*(int(k==2)-(a+beta)*F(k,2)+a*beta) for k in range(3) for e in range(2))==0
        for (x,y),g in gs.items():
            if matrix[x][y]>0:
                assert g[2]-g[1]==0
        assert red==3*a*(1-q-2*a*b)
        assert D-q*q==a*(a-q)**2/b
    print(name, 'PASS', len(dist), 'positive host orbits; 18 disjoint identities; 36+16 Gram entries')


def main():
    tables={n:orbit_table(n) for n in (0,2,3,4,6)}
    reps=sorted(set(tables[6].values())); assert len(reps)==156
    assert sum(support(m) for m in reps)==57
    print('Independent exhaustive coverage: 32768 labelled masks, 156 orbits, 57 support / 99 off-support')
    data={m:(*moments(m,tables),host_gram_one(m),host_gram_two(m)) for m in reps}
    a=F('0.433767'); w=F('0.234483'); b=1-a
    run_case('central cut', [a,b/2,b/2], [[F(1),F(0),F(0)],[F(0),F(1),1-2*w],[F(0),1-2*w,F(1)]],tables,data,True)
    run_case('non-cut two blocks', [F(2,5),F(3,5)], [[F(0),F(2,3)],[F(2,3),F(1)]],tables,data)
    print('INDEPENDENT FLAG FAMILY CHECK PASS')

if __name__=='__main__':main()
