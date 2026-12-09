"""Exact cone-budget compiler and independent finite diagnostics.
No external graph packages needed. A component is ('clique',j) or
('chain',p,q,digits); p amplifier triangles, q digit triangles, glued at t0.
"""
from math import comb, factorial
from random import Random
from itertools import product

LIMIT=1<<21
CLIQUES=tuple((j,sum(comb(j+1,i)*factorial(i-1)//2 for i in range(3,j+2))) for j in range(2,10))

def paths_from_terminal(q):
    return 4*((1<<q)-1)

def chain_cost(q):
    return 16*((1<<q)-1)-9*q

def digit_cost(q,digits):
    assert len(digits)==q+1
    return (chain_cost(q)
        +sum(x*(4*((1<<i)+(1<<(q-i))-2)+1)+comb(x,2) for i,x in enumerate(digits))
        +sum(digits[i]*digits[j]*(1<<(j-i)) for i in range(q+1) for j in range(i+1,q+1)))

def stage(e):
    assert e>=LIMIT
    p=(e.bit_length()-1)//2
    S=1<<p
    A=paths_from_terminal(p)
    W=chain_cost(p)
    M=13*S
    T=(e-W-M)//A
    assert T>=4
    q=(T//4+1).bit_length()-1
    t=T-paths_from_terminal(q)
    assert 1<=q<=p-2 and 0<=t<4*(1<<q)
    digits=tuple((t>>i)&1 for i in range(q))+(t>>q,)
    assert sum(x*(1<<i) for i,x in enumerate(digits))==t
    WD=digit_cost(q,digits)
    assert WD<50*(1<<q)<M
    w=W+WD+A*T
    r=e-w
    assert 0<=r<17*S and r<e
    order=1+2*(p+q)+sum(digits)
    assert order<=5*p-2
    return ('chain',p,q,digits),w,order

def compile_budget(e):
    assert e>=0
    parts=[]; vertices=0; original=e
    while e>=LIMIT:
        part,w,n=stage(e)
        parts.append(part); vertices+=n; e-=w
    for j,w in reversed(CLIQUES):
        t,e=divmod(e,w)
        parts.extend([('clique',j)]*t); vertices+=t*j
    assert e==0
    if original:
        assert vertices<=8*(original.bit_length())+248
    else: assert vertices==0
    return parts,vertices

def graph_chain(p,q,digits):
    edges=[]; n=1
    for k,ds in ((p,[0]*(p+1)),(q,digits)):
        t=0
        for i in range(k+1):
            for _ in range(ds[i]):
                edges.append((t,n)); n+=1
            if i<k:
                x,y=n,n+1; n+=2
                edges.extend([(t,x),(t,y),(x,y)]); t=y
    return n,edges

def literal(n,edges):
    """Count paths and simple cycles directly by DFS, no formula."""
    adj=[[] for _ in range(n)]
    for i,j in edges: adj[i].append(j); adj[j].append(i)
    paths=cycles=0
    for s in range(n):
        def dfs(u,visited,length):
            nonlocal paths,cycles
            if length and u>s: paths+=1
            for v in adj[u]:
                if v==s and length>=2 and all(x>=s for x in visited): cycles+=1
                elif v not in visited: dfs(v,visited|{v},length+1)
        dfs(s,{s},0)
    assert cycles%2==0
    return paths+cycles//2

def test():
    rng=Random(10)
    cases=0
    for q in range(1,6):
        for bits in product(range(2),repeat=q):
            for top in range(4):
                digits=bits+(top,)
                n,E=graph_chain(0,q,digits)
                assert literal(n,E)==digit_cost(q,digits)
                cases+=1
    for _ in range(100):
        p,q=rng.randint(1,4),rng.randint(1,4)
        d=tuple(rng.randrange(2) for _ in range(q))+(rng.randrange(4),)
        n,E=graph_chain(p,q,d)
        T=paths_from_terminal(q)+sum(x*(1<<i) for i,x in enumerate(d))
        assert literal(n,E)==chain_cost(p)+digit_cost(q,d)+paths_from_terminal(p)*T
        cases+=1
    expected=(1,7,37,197,1172,8018,62814,556014)
    assert tuple(w for _,w in CLIQUES)==expected
    ub=sum(j*((min(nextw,LIMIT)-1)//w) for (j,w),nextw in zip(CLIQUES,expected[1:]+(LIMIT,)))
    assert ub==248
    arithmetic=0
    values=list(range(0,10001))+[LIMIT+i for i in range(-100,101)]
    for k in range(1,513):
        values += [(1<<k)-1,1<<k,(1<<k)+1,rng.getrandbits(k)]
    for e in values:
        parts,n=compile_budget(e)
        reconstructed=0; order=0
        for part in parts:
            if part[0]=='clique':
                j=part[1]; reconstructed+=dict(CLIQUES)[j];order+=j
            else:
                _,p,q,d=part
                T=paths_from_terminal(q)+sum(x*(1<<i) for i,x in enumerate(d))
                reconstructed+=chain_cost(p)+digit_cost(q,d)+paths_from_terminal(p)*T
                order+=1+2*(p+q)+sum(d)
        assert reconstructed==e and order==n
        arithmetic+=1
    print('PASS',cases,'literal path+cycle counts;',arithmetic,'exact budget reconstructions; base vertex cap',ub)

if __name__=='__main__': test()
