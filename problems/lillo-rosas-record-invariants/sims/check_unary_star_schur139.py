"""Exact unary-star Schur signs. Character/Pieri independent methods."""
from functools import lru_cache
from collections import defaultdict

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0:
        return ((),)
    cap = n if cap is None else min(n, cap)
    return tuple((j,) + p for j in range(cap, 0, -1)
                 for p in partitions(n-j, j))

@lru_cache(None)
def character(shape, cycle):
    if not cycle:
        return int(not shape)
    k = cycle[0]
    beta = [x+len(shape)-1-i for i, x in enumerate(shape)]
    total = 0
    for i, b in enumerate(beta):
        c = b-k
        if c < 0 or c in beta:
            continue
        sign = (-1)**sum(c < a < b for a in beta)
        smaller = sorted(beta[:i]+[c]+beta[i+1:], reverse=True)
        mu = tuple(x for j,a in enumerate(smaller)
                   if (x := a-len(smaller)+1+j) > 0)
        total += sign*character(mu, cycle[1:])
    return total

def add_box(shape):
    for i, k in enumerate(shape):
        if i == 0 or shape[i-1] > k:
            yield shape[:i]+(k+1,)+shape[i+1:]
    yield shape+(1,)

def p1_times(coeffs):
    out = defaultdict(int)
    for p,c in coeffs.items():
        for q in add_box(p):
            out[q] += c
    return out

def hook(n,k):
    return (n-k,)+(1,)*k

def p_cycle(n):
    return {hook(n,k):(-1)**k for k in range(n)}

def W_direct(n):
    return {p:sum((1 if j==1 else n-1 if j==n else 2*j-1)
                  *character(p,(j,)+(1,)*(n-j))
                  for j in range(1,n+1)) for p in partitions(n)}

def W_next(W,n):
    out=p1_times(W)
    for p,c in p1_times(p_cycle(n-1)).items():
        out[p]+=(n-1)*c
    for p,c in p_cycle(n).items():
        out[p]+=(n-1)*c
    return out

def expected_negative(n):
    table={3:{},4:{(2,2):-3},5:{(3,2):-4,hook(5,3):-1},
           6:{(3,3):-4,(2,2,1,1):-2},7:{(4,3):-2,hook(7,5):-2},
           8:{(4,4):-2,(2,2,1,1,1,1):-1}}
    if n<9:
        return table[n]
    return {} if n%2==0 else {hook(n,n-2):-(n-3)//2}

def main():
    W=W_direct(3)
    for n in range(3,27):
        if n>3:
            W=W_next(W,n)
        if n<=16:
            direct=W_direct(n)
            assert all(W.get(p,0)==c for p,c in direct.items()), n
        assert {p:c for p,c in W.items() if c<0}==expected_negative(n), n
        assert W[hook(n,n-1)]==0
        A=n//2+1 if n%2==0 else -(n-3)//2
        B=n//2+1 if n%2==0 else 2*n
        assert W[hook(n,n-2)]==A
        assert W[hook(n,n-3)]==B
        if n>=4:
            m=n//2
            C=(5*m*m+3*m-2)//2 if n%2==0 else (5*m*m+m)//2
            assert W[hook(n,n-4)]==C
            assert min(W[hook(n,k)] for k in range(n-3))>=2*n
        for b in range(n-3):
            a=n-b-2
            if a==2:
                j=b//2; assert W[(a,2)+(1,)*b]==(j-3 if b%2==0 else 4*j+4)
            if a==3:
                j=b//2; assert W[(a,2)+(1,)*b]==(5*j*j+10*j-4 if b%2==0 else 5*j*j+20*j+15)
        if n%2==0:
            v=W
            extra=0 if n>=10 else {4:1,6:3,8:1}[n]
            for k in range(extra):
                assert min(v.values())<0
                v=p1_times(v)
            assert min(v.values())>=0
        print(f'n={n}: {len(partitions(n))} partitions, negative={expected_negative(n)}',flush=True)
    print('PASS: Murnaghan--Nakayama/Pieri agreement, exact exceptional signs, hook and near-hook formulae, singleton stabilization')
if __name__=='__main__':
    main()
