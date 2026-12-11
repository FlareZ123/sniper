"""Exact diagnostics for the weighted-apex cancellation theorem; stdlib only."""
from collections import Counter, deque
from math import prod


def theta_coeff(lengths):
    return prod(lengths) - prod(x - 1 for x in lengths)


def core(blocks):
    # All blocks share only the edge 0--1; 0 is the apex.
    edges = {(0, 1)}
    n = 2
    for lengths in blocks:
        assert len(lengths) >= 2 and len({l % 2 for l in lengths}) == 1
        assert lengths.count(1) <= 1
        if lengths[0] == 1:
            end = 1
        else:
            end = n
            n += 1
        for i, l in enumerate(lengths):
            prev = 0
            for k in range(1, l):
                if i == 0 and k == 1:
                    v = 1
                else:
                    v = n
                    n += 1
                edges.add(tuple(sorted((prev, v))))
                prev = v
            edges.add(tuple(sorted((prev, end))))
    assert n == 2 + sum(sum(l-1 for l in b) for b in blocks)
    return n, sorted(edges)


def graph_info(n, E):
    A = [[] for _ in range(n)]
    for u, v in E:
        assert u != v
        A[u].append(v); A[v].append(u)
    assert all(len(set(a)) == len(a) for a in A)
    col = [-1]*n; col[0] = 0; todo = [0]
    for u in todo:
        for v in A[u]:
            if col[v] < 0: col[v] = 1-col[u]; todo.append(v)
            assert col[v] != col[u]
    assert len(todo) == n
    return A, col


def poly(n, E, W, j, root=None):
    # Literal signed spanning-subset enumeration; root component optional.
    out = Counter()
    for mask in range(1 << len(E)):
        par = list(range(n))
        def find(v):
            while par[v] != v:
                par[v] = par[par[v]]; v = par[v]
            return v
        for i, (u,v) in enumerate(E):
            if mask >> i & 1: par[find(u)] = find(v)
        sums = Counter()
        for v, w in enumerate(W): sums[find(v)] += w
        if root is not None: sums[find(root)] = 0
        if all(w % j == 0 for w in sums.values()):
            out[len(sums)-1] += (-1)**mask.bit_count()
    return [out[i] for i in range(max(out, default=0)+1)]


def multiply(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for k,y in enumerate(b): c[i+k] += x*y
    while len(c)>1 and c[-1]==0: c.pop()
    return c


def weights(n,E,j,mode):
    W = [1]*n
    if mode == 0:
        W[0]=0; W[1]=j-(n-2)
        assert W[1]>=1
    else:
        A,_=graph_info(n,E)
        v=next(v for v in A[0] if v!=1 and len(A[v])==2)
        W=[2]*n; W[0]=-1; W[1]=1; W[v]=1
        u=next(u for u in range(2,n) if u!=v)
        W[u]+=j-sum(W)
        assert W[u]>=2
    assert sum(W)==j
    return W


def check_core(blocks,j,mode):
    n,E=core(blocks); A,col=graph_info(n,E)
    assert min(map(len,A))>=2
    assert len([e for e in E if 0 not in e]) == n-2
    W=weights(n,E,j,mode)
    C=prod(theta_coeff(b) for b in blocks)
    if len(E)<=18:
        actual=poly(n,E,W,j)
        sign=(-1)**(n-1)
        expect=[sign*C,-sign]
        while len(actual)>1 and not actual[-1]: actual.pop()
        assert actual==expect,(blocks,j,mode,actual,expect)
    return C


def attach_k(n,E,root,a,b,col):
    # Identified rooted K_(a,b), with its own local edge list.
    L=list(range(n,n+a)); R=list(range(n+a,n+a+b))
    if col==0: L[0]=root
    else: R[0]=root
    unused=next(i for i in range(n,n+a+b) if i not in L+R)
    verts=sorted(set(L+R)-{root}); ren={v:n+i for i,v in enumerate(verts)};ren[root]=root
    edges=[tuple(sorted((ren[u],ren[v]))) for u in L for v in R]
    order=L+R; local=[(order.index(u),order.index(v)) for u in L for v in R]
    return n+a+b-1,E+edges,local,[-1]*a+[1]*b,order.index(root)


def attachment_test():
    n,E=core([[1,3]]); _,col=graph_info(n,E)
    W=[0 if i==0 else 1 for i in range(n)]
    R=poly(n,E,W,3)
    for v in range(n):
        if W[v]==(-1 if col[v]==0 else 1):continue
        n,E,local,sig,r=attach_k(n,E,v,2,2+W[v],col[v])
        R=multiply(R,poly(len(sig),local,sig,3,r))
    A,C=graph_info(n,E); sig=[2*c-1 for c in C]
    assert min(map(len,A))>=2 and sum(sig)==3
    direct=poly(n,E,sig,3)
    while len(direct)>1 and direct[-1]==0:direct.pop()
    assert direct==R


TABLE={13:(2,1),29:(3,1),37:(0,3),53:(15,1),59:(8,5),61:(4,1),67:(8,2),83:(10,6)}

def prime(p): return p>=2 and all(p%d for d in range(2,int(p**0.5)+1))
def small_block(p):
    m=next(m for m in range(1,p) if pow(2,m,p)==1)
    if m<p-1: return [2]*m
    if p==19:return [2,2,6]
    if p in TABLE:a,b=TABLE[p]
    else:
        g=next(g for g in range(p-1) if pow(2,g,p)*3%p==4%p)
        b=(p-1)//g;a=(p-1)-g*b
    assert 2*(a+3*b)<=p-1
    return [2]*a+[4]*b


def main():
    literal=0; arith=0
    for p in range(7,3000,2):
        if not prime(p) or p==11:continue
        b=small_block(p);A=theta_coeff(b)
        assert A%p==0 and 2*sum(l-1 for l in b)<=p-1
        arith+=1
        if sum(b)*2-1<=18:
            assert check_core([b,b],p,0)==A*A;literal+=1
    for p in (3,5,7,11,13,19,29,101):
        for k in range(2,10):
            j=p**k
            if k==2: exps=[1]*4
            else:
                q,r=divmod(2*k,3);exps=[q]*(3-r)+[q+1]*r
            t=sum(p**a-1 for a in exps)
            assert sum(exps)==2*k and t<=j-1
            arith+=1
            if t<15:
                assert check_core([[1,p**a] for a in exps],j,0)==j*j;literal+=1
            if k>=6:assert 2*t-1<=j
    # Independent literal tests of both weight rules and the rooted product.
    for bs,j,mode in [([[1,3],[1,3]],5,0),([[1,3],[1,3]],9,1),
                      ([[1,3]]*3,13,1),([[2,2,4]]*2,21,1)]:
        check_core(bs,j,mode);literal+=1
    attachment_test()
    print('PASS',arith,'prime/exponent arithmetic cases,',literal,'literal core polynomials, rooted attachment product')
if __name__=='__main__':main()
