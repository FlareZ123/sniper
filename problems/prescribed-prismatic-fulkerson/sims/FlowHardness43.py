"""Linear-size reduction from 3SAT to induced odd-set attainability on connected circle graphs."""
from collections import defaultdict,deque
from itertools import product
from random import Random

def value(lit,bits):return bool(bits[abs(lit)-1])==(lit>0)
def sat3(F,bits):return all(any(value(x,bits) for x in c) for c in F)
def exact(F,bits):return all(sum(value(x,bits) for x in c)==2 for c in F)

def convert(F,n):
    g=n+1;k=g;E=[]
    for a,b,c in F:
        k+=1;z=k
        for C in [(a,b,z),(-z,c,g)]:
            k+=1;E.append((*C,k))
    return E,k

def build(F,n):
    # Four copies of each clause and its complement: each sign occurs k=0 mod 4 times.
    clauses=[tuple(s*x for x in C) for C in F for s in (1,-1) for _ in range(4)]
    occ=defaultdict(list)
    for i,C in enumerate(clauses):
        for j,x in enumerate(C):occ[x].append((i,j))
    edges=[];port={};pure=[];N=len(clauses)
    for x in range(1,n+1):
        k=len(occ[x]);assert k==len(occ[-x])
        if not k:continue
        assert k>=4 and k%4==0
        off=N;N+=2*k
        for l in (0,1):
            for i in range(k):
                v=off+l*k+i;pure.append((v,x,(l+i)%2==0));edges.append((v,off+l*k+(i+1)%k))
                if l==0:edges.append((v,v+k))
        for sign in (1,-1):
            vs=[v for v,y,pos in pure if y==x and pos==(sign==1)]
            assert len(vs)==k
            for v,(i,j) in zip(vs,occ[sign*x]):edges.append((v,i));port[i,j]=v
    deg=[0]*N
    for a,b in edges:assert a!=b;deg[a]+=1;deg[b]+=1
    assert all(d==4 for d in deg) and len({tuple(sorted(e)) for e in edges})==len(edges)
    return clauses,edges,pure,N

def euler(edges,N):
    adj=[[] for _ in range(N)]
    for i,(a,b) in enumerate(edges):adj[a].append((b,i));adj[b].append((a,i))
    seen=set();stack=[(0,None)];out=[]
    while stack:
        a,pre=stack[-1]
        while adj[a] and adj[a][-1][1] in seen:adj[a].pop()
        if adj[a]:
            b,i=adj[a].pop();seen.add(i);stack.append((b,i))
        else:out.append(stack.pop())
    assert len(seen)==len(edges)
    out.reverse();w=[v for v,i in out[:-1]];ids=[i for v,i in out[1:]]
    assert all(w.count(i)==2 for i in range(N))
    return w,ids

def odd(w,W):
    pos=defaultdict(list)
    for i,v in enumerate(w):pos[v].append(i)
    O=set()
    for v in W:
        a,b=pos[v];degree=sum((a<x<b)!=(a<y<b) for u,(x,y) in pos.items() if u in W and u!=v)
        if degree%2:O.add(v)
    return O

def witness(edges,pure,N,bits):
    U={v for v,x,pos in pure};source={v for v,x,pos in pure if bool(bits[x-1])==pos};orient=[]
    for a,b in edges:
        assert (a in U) or (b in U)
        if a in U and b in U:assert (a in source)!=(b in source)
        orient.append((a,b) if a in source or b in U-source else (b,a))
    indeg=[0]*N
    for a,b in orient:indeg[b]+=1
    assert all(indeg[v] in ((0,4) if v in U else (2,)) for v in range(N))
    w,ids=euler(edges,N);z=[orient[e]!=(w[i],w[(i+1)%len(w)]) for i,e in enumerate(ids)]
    W={v for i,v in enumerate(w) if z[i]!=z[i-1]}
    assert odd(w,W)==U
    return len(w),len(U),len(W)

if __name__=='__main__':
    # Local reductions: exact2 extension iff NAE3, and NAE4 iff two NAE3s.
    for a,b,c in product((0,1),repeat=3):assert (0<a+b+c<3)==any(a+b+c+x==2 for x in (0,1))
    for a,b,c,g in product((0,1),repeat=4):assert (0<a+b+c+g<4)==any(0<a+b+z<3 and 0+(1-z)+c+g>0 and (1-z)+c+g<3 for z in (0,1))
    rng=Random(43);count=0
    for _ in range(40):
        n=3;F=[tuple(s*x for s,x in zip([rng.choice((-1,1)) for _ in range(3)],rng.sample(range(1,n+1),3))) for _ in range(rng.randrange(1,4))]
        E,k=convert(F,n);want=any(sat3(F,b) for b in product((0,1),repeat=n))
        got=None
        for b in product((0,1),repeat=k):
            if exact(E,b):got=b;break
        assert want==(got is not None)
        clauses,edges,pure,N=build(E,k)
        w,ids=euler(edges,N)
        if got is not None:assert exact(clauses,got);witness(edges,pure,N,got);count+=1
    # All eight possible clauses over the three variables give an UNSAT 3CNF.
    F=[tuple(s*x for s,x in zip(signs,(1,2,3))) for signs in product((-1,1),repeat=3)]
    assert not any(sat3(F,b) for b in product((0,1),repeat=3))
    for bits in product((0,1),repeat=3):
        for g in (0,1):
            assert not all(any(0<sum((value(a,bits),value(b,bits),z))<3 and 0<sum((1-z,value(c,bits),g))<3 for z in (0,1)) for a,b,c in F)
    E,k=convert(F,3);clauses,edges,pure,N=build(E,k);w,ids=euler(edges,N)
    print('40 SAT reductions,',count,'explicit Euler-word induced odd-set witnesses; UNSAT conversion and graph construction PASS')
