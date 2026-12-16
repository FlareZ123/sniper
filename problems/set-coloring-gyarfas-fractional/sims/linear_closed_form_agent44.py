"""Exact diagnostics for the closed fixed-deficiency formula. Stdlib only."""
from itertools import combinations, combinations_with_replacement
from math import ceil

def params(t,k):
    u=t-k
    b,r=divmod(t-1,u)
    return u,b,r

def saving(n,t,k):
    if k<=0: return t-1
    u,b,r=params(t,k)
    return max(t-1,(b*n+r)//(3*b+1))

def redundancy_bound(m,t,k):
    u,b,r=params(t,k)
    return m-(m-r+b-1)//b

def construction(n,t,k):
    m=saving(n,t,k)
    if m<t: return None
    u,b,r=params(t,k)
    c=(m-r+b-1)//b
    sizes=[b+int(i<r) for i in range(c)]
    drop=sum(sizes)-m
    for i in range(c):
        x=min(drop,sizes[i]-1)
        sizes[i]-=x;drop-=x
    assert drop==0 and sum(sizes)==m
    assert sum(sorted(sizes,reverse=True)[:u])<=t-1
    assert 3*m+c<=n
    return sizes

def test_multigraph(m):
    edges=list(combinations(range(m),2))
    total=0
    for R in range(m+1):
        for E in combinations_with_replacement(edges,R):
            supports=[sum(1<<i for i in e) for e in E]
            for t in range(2,m+1):
                local=max(sum(x & mask == x for x in supports) for mask in
                          (sum(1<<i for i in T) for T in combinations(range(m),t)))
                for k in range(1,t):
                    if local<k:
                        assert R<=redundancy_bound(m,t,k),(m,t,k,E)
                        total+=1
    return total

def main():
    total=0
    for m in range(2,7):
        c=test_multigraph(m);total+=c;print('m',m,'admissible multigraph/parameter pairs',c,flush=True)
    count=0
    for t in range(2,61):
        for k in range(1,t):
            p=4*t-k
            for n in range(p,p+51):
                construction(n,t,k);count+=1
    print('PASS',total,'multigraph pairs and',count,'explicit constructions')

if __name__=='__main__': main()
