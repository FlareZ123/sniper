#!/usr/bin/env python3
"""Finite diagnostics for the bottleneck neutral gadget; not a proof premise."""
from itertools import combinations
from random import Random


def rank(a, p):
    a = [list(row) for row in a]
    if not a:
        return 0
    r = 0
    for j in range(len(a[0])):
        pivot = next((i for i in range(r, len(a)) if a[i][j] % p), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        v = pow(a[r][j] % p, -1, p)
        a[r] = [x * v % p for x in a[r]]
        for i in range(r + 1, len(a)):
            c = a[i][j] % p
            if c:
                a[i] = [(x-c*y) % p for x,y in zip(a[i],a[r])]
        r += 1
        if r == len(a):
            break
    return r


def matmul(a, b, p):
    bt = list(zip(*b))
    return [[sum(x*y for x,y in zip(row,col)) % p for col in bt] for row in a]


def identity(w):
    return [[int(i==j) for j in range(w)] for i in range(w)]


def jacobian_check(w):
    p = 1000000007
    l = w-1
    factors = [identity(w) for _ in range(l)]
    for t,a in enumerate(factors):
        for i in range(w):
            a[(i+1)%w][i] = t+2
        assert rank(a,p)==w
    pre = [identity(w)]
    for a in factors:
        pre.append(matmul(a,pre[-1],p))
    post = [None]*(l+1)
    post[l]=identity(w)
    for t in reversed(range(l)):
        post[t]=matmul(post[t+1],factors[t],p)
    dirs=[]
    for t in range(l):
        for i in range(w):
            for j in (i,(i-1)%w):
                # d(A_l ... A_1) = post[t+1] E_ij pre[t]
                dirs.append([post[t+1][a][i]*pre[t][j][b] % p
                             for a in range(w) for b in range(w)])
    assert rank(dirs,p)==w*w, w


def build(w,q,p,root):
    """Use cyclic zero-transfer strips; these small examples need not be high girth."""
    assert w%3==0 and 1<=q<w
    k=2*w//3
    assert pow(root,w,p)==1 and len({pow(root,t,p) for t in range(w)})==w
    widths=[w]*(w+1)
    while widths[-1]>q:
        widths.append(max(q,(widths[-1]+1)//2))
    comp_end=len(widths)-1
    widths+=widths[w:comp_end][::-1]
    exp_end=len(widths)-1
    widths += [w]*w
    layers=[]
    n=0
    for s in widths:
        layers.append(list(range(n,n+s)))
        n+=s
    m=n
    n+=k
    A=[[0]*n for _ in range(n)]
    for i in range(m): A[i][i]=1
    rowports=[]; colports=[]
    for t in range(len(layers)-1):
        a,b=layers[t:t+2]
        if len(a)==len(b):
            assert len(a)==w
            scalar=pow(root,t if t<w else t-exp_end,p)
            for i,r in enumerate(a):
                A[r][b[i]]=p-1
                A[r][b[(i+1)%w]]=scalar
        elif len(a)>len(b):
            count=2*(len(a)-len(b))
            rowports+=a[:count]
            stubs=[r for i,r in enumerate(a) for _ in range(1 if i<count else 2)]
            assert len(stubs)==2*len(b)
            for i,c in enumerate(b):
                x,y=stubs[i],stubs[i+len(b)]
                # V=1 still has distinct stubs because U=2 and both rows are ports.
                assert x!=y
                A[x][c]=A[y][c]=1
        else:
            count=2*(len(b)-len(a))
            colports+=b[:count]
            stubs=[c for i,c in enumerate(b) for _ in range(1 if i<count else 2)]
            for i,r in enumerate(a):
                x,y=stubs[i],stubs[i+len(a)]
                assert x!=y
                A[r][x]=A[r][y]=1
    # Source and sink incidence: a cubic multigraph is fine for k=2;
    # each edge has two distinct endpoints, and each subdivided column is new.
    edges=[(i,(i+1)%k) for i in range(k)] + [(i,i+k//2) for i in range(k//2)]
    assert len(edges)==w
    for i,(u,v) in enumerate(edges):
        A[m+u][layers[0][i]]=A[m+v][layers[0][i]]=1
        A[layers[-1][i]][m+u]=A[layers[-1][i]][m+v]=1
    assert len(rowports)==len(colports)==2*(w-q)
    assert all(sum(x!=0 for x in A[i])==(2 if i in rowports else 3) for i in range(n))
    assert all(sum(A[i][j]!=0 for i in range(n))==(2 if j in colports else 3) for j in range(n))
    return A,m,k,rowports,colports


def closure(A, seed, disabled=()):
    n=len(A[0]); disabled=set(disabled)
    masks=[sum(1<<j for j,x in enumerate(row) if x) for i,row in enumerate(A) if i not in disabled]
    blue=sum(1<<i for i in seed)
    while True:
        old=blue
        for mask in masks:
            rem=mask & ~blue
            if rem and not rem & (rem-1): blue |= rem
        if blue==old: return blue


def subsets(a):
    return [s for k in range(len(a)+1) for s in combinations(a,k)]


def check(w,q,p,root,all_edits=True):
    A,m,k,R,C=build(w,q,p,root); n=len(A)
    assert rank(A,p)==m
    assert closure(A,range(m,n))==(1<<n)-1
    assert all(closure(A,range(m,n),R)>>j&1 for j in C)
    T=list(zip(*A))
    assert all(closure(T,range(m,n),C)>>i&1 for i in R)
    edits=0
    if all_edits:
        choices=[(X,Y) for X in subsets(C) for Y in subsets(R)]
    else:
        rnd=Random(20261205+q)
        choices=[(tuple(x for x in C if rnd.randrange(2)),tuple(y for y in R if rnd.randrange(2))) for _ in range(50)]
    for X,Y in choices:
        B=[[A[i][j] for j in range(n) if j not in X] for i in range(n) if i not in Y]
        assert rank(B,p)==m-len(X)-len(Y), (w,q,X,Y)
        edits+=1
    # Also directly exhaust all smaller one-shore seed sets after attaching to a cycle.
    # Small width only, expected one-sided optimum k+1.
    extension=0
    if w==3:
        b=len(R); rnd=Random(38+q)
        for _ in range(6):
            N=n+b; B=[row+[0]*b for row in A]+[[0]*N for _ in range(b)]
            for i in range(b): B[n+i][n+i]=B[n+i][n+(i+1)%b]=1
            cc=C[:]; rr=R[:]; rnd.shuffle(cc); rnd.shuffle(rr)
            for i in range(b): B[n+i][cc[i]]=B[rr[i]][n+i]=1
            assert closure(B,list(range(m,n))+[n])==(1<<N)-1
            assert all(closure(B,S)!=(1<<N)-1 for S in combinations(range(N),k))
            extension+=1
    return edits,extension


if __name__=='__main__':
    for w in range(2,13): jacobian_check(w)
    edits=ext=0
    for w,q,p,r,all_edits in [(3,1,7,2,True),(3,2,7,2,True),(6,2,13,4,False),(6,3,13,4,False)]:
        a,b=check(w,q,p,r,all_edits); edits+=a; ext+=b
    print(f'PASS 11 full-rank Jacobians; {edits} exact port-deletion ranks; {ext} literal attached-cycle optima')
