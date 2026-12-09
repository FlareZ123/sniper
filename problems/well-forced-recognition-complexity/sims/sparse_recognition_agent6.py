from itertools import combinations, product
from functools import reduce

def close(rows, n, seed, omit=None):
    z=seed
    while True:
        q=z
        for i,row in enumerate(rows):
            if i==omit: continue
            w=row & ~z
            if w and not w&(w-1): z|=w
        if z==q: return z==(1<<n)-1

def spectrum(rows,n,omit=None):
    return {s.bit_count() for s in range(1<<n) if close(rows,n,s,omit) and all(not close(rows,n,s^(1<<i),omit) for i in range(n) if s>>i&1)}

def transpose(rows,n):
    return [sum(1<<j for j,r in enumerate(rows) if r>>i&1) for i in range(n)]

def subdiv(rows,n,L=1):
    new=[0]*len(rows); N=n
    for i,r in enumerate(rows):
        for c in range(n):
            if not r>>c&1: continue
            p=c
            for _ in range(L):
                new.append((1<<p)|(1<<N)); p=N; N+=1
            new[i]|=1<<p
    return new,N

def split_columns(rows,n):
    out=[0]*len(rows); N=0; blocks=[]
    for c in range(n):
        block=[]
        for i,r in enumerate(rows):
            if r>>c&1:
                out[i]|=1<<N
                if block: out.append((1<<block[-1])|(1<<N))
                block.append(N); N+=1
        blocks.append(block)
    return out,N,blocks

def star(rows,n,x=0,t=2):
    logical=list(rows)*t+[1<<x]
    return [r|(1<<(n+i)) for i,r in enumerate(logical)]+[((1<<len(logical))-1)<<n],n+len(logical),len(logical)

def adjacency(rows,n,center):
    groups=[]; adj=[0]*n
    for i,r in enumerate(rows):
        group=[]
        for _ in range(1 if i==center else 2):
            z=len(adj); group.append(z); adj.append(r)
            for c in range(n):
                if r>>c&1: adj[c]|=1<<z
        groups.append(group)
    o=groups[center][0]
    leaves=[len(adj),len(adj)+1]
    adj.extend([1<<o,1<<o]); adj[o]|=sum(1<<z for z in leaves)
    return adj,groups,leaves

def ordinary(adj,s):
    allv=(1<<len(adj))-1
    while True:
        b=s
        for i,a in enumerate(adj):
            if not s>>i&1: continue
            w=a&~s
            if w and not w&(w-1): s|=w
        if s==b: return s==allv

def pendant_test(rows,n,center):
    adj,groups,leaves=adjacency(rows,n,center)
    twins=[g for i,g in enumerate(groups) if i!=center]
    base=sum(1<<g[0] for g in twins)
    # Twin and leaf swaps preserve the predicate: one representative per orbit.
    checked=0; sizes=set()
    for s in range(1<<n):
        for full in range(1<<len(twins)):
            a=base|s|sum(1<<g[1] for j,g in enumerate(twins) if full>>j&1)
            for center_blue in (0,1):
                for leaf_count in (1,2):
                    b=a|((1<<groups[center][0]) if center_blue else 0)|sum(1<<z for z in leaves[:leaf_count])
                    pred=close(rows,n,s,center if leaf_count==1 else None)
                    assert ordinary(adj,b)==pred
                    if pred and all(not ordinary(adj,b^(1<<i)) for i in range(len(adj)) if b>>i&1): sizes.add(b.bit_count())
                    checked+=1
    expected=set()
    for s in range(1<<n):
        if close(rows,n,s,center) and all(not close(rows,n,s^(1<<i),center) for i in range(n) if s>>i&1):
            expected.add(len(twins)+1+s.bit_count())
        if close(rows,n,s) and not close(rows,n,s,center) and all(not close(rows,n,s^(1<<i)) for i in range(n) if s>>i&1):
            expected.add(len(twins)+2+s.bit_count())
    assert sizes==expected,(sizes,expected)
    return checked

def rails(v,clauses):
    rows=[]
    for i in range(v):
        a=1+4*i
        rows += [3<<a,3<<(a+2),1|(1<<a)|(1<<(a+2))]
    for clause in clauses:
        r=1
        for i,b in clause:r|=3<<(1+4*i+2*b)
        rows.append(r)
    return rows,1+4*v

def main():
    cases=[]
    for n in range(1,4):
        for m in (1,2):
            for rows in combinations(range(1,1<<n),m):
                if (1<<n)-1 != reduce(int.__or__,rows): continue
                cases.append((list(rows),n))
    comparisons=0
    for rows,n in cases:
        q,N=subdiv(rows,n)
        assert spectrum(rows,n)==spectrum(q,N)
        assert spectrum(transpose(rows,n),len(rows))==spectrum(transpose(q,N),len(q))
        comparisons+=2
        for i in range(len(rows)):
            assert spectrum(rows,n,i)==spectrum(q,N,i)
            comparisons+=1
    checks=0; graphs=0
    for rows,n in cases:
        if n>2:continue
        q,N,o=star(rows,n)
        checks+=pendant_test(q,N,o); graphs+=1
    marked=0
    for v in (2,3):
        lits=list(product(range(v),(0,1)))
        clauses=list(combinations(lits,3))
        for clause in clauses:
            r,n=rails(v,[clause]); rr,N,blocks=split_columns(r,n)
            for assignment in product((0,1),repeat=v):
                if not any(assignment[i]==b for i,b in clause):continue
                y=1|sum(3<<(1+4*i+2*b) for i,b in enumerate(assignment))
                yy=sum(1<<j for i,bl in enumerate(blocks) if y>>i&1 for j in bl)
                touch=sum(bool(row&yy) for row in rr)
                assert all((row&yy).bit_count()!=1 for row in rr)
                assert 2*touch>N
                marked+=1
    print('PASS:',len(cases),'incidence systems;',comparisons,'exact spectrum comparisons;',graphs,'pendant-center graphs,',checks,'ordinary seed orbits;',marked,'marked SAT assignments')

if __name__=='__main__':main()
