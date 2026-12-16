# Formula-level regression. Run from this directory.
from runpy import run_path
from pathlib import Path
from math import isqrt
_ns = run_path(str(Path(__file__).with_name('half-order-check-agent20.py')))
parts, transpose, can, formula = (_ns[k] for k in ('parts','transpose','can','formula'))

def restricted(L, j):
    M = transpose(L)
    if L[0] < len(L):
        L, M = M, L
    a, b = L[0], len(L)
    if b == 1:
        return 1 if a > 1 else 0
    I = max([0] + [r+c for i,r in enumerate(L) for t,c in enumerate(M)
                   if t>=r and i>=c and min(r,c)<=j])
    x = [c-1 for c in M]
    R = (0 if L[1] == a else min(
        sum(max(0,a-s-t) for t in x[:s])+sum(x[s:])
        for s in range(1,a) if min(s,a-s)<=j))
    return max(b,I,a-R)

def exceptional(D,j):
    k=j+1
    if D<2*k:
        return set()
    v=D-k
    return {can((k+1,)*v+(k,)), can((D,)+(k,)*v), can((D,)+(v,)*k)}

if __name__ == '__main__':
    boards=tests=boundary=0
    for N in range(2,31):
        for L in parts(N):
            if L!=can(L): continue
            boards+=1
            g,_=formula(L)
            D=N-g
            M=transpose(L)
            K1=max(min(L[0],len(L)), min(L[0], (L[1] if len(L)>1 else 0)+1),min(len(L),(M[1] if len(M)>1 else 0)+1))
            assert restricted(L,1)==K1,(L,restricted(L,1),K1)
            assert restricted(L,isqrt(N))==D
            for j in range(1,isqrt(N)+1):
                k=j+1
                K=restricted(L,j)
                assert K<=D
                if D>K:
                    assert N>=(j+2)*D-k*k,(L,j,N,D,K)
                    if N==(j+2)*D-k*k:
                        boundary+=1
                        assert L in exceptional(D,j),(L,D,j)
                        assert K==D-j,(L,D,j,K)
                if N==(j+2)*D-k*k and L in exceptional(D,j):
                    assert D>K and K==D-j,(L,D,j,K)
                tests+=1
    for j in range(1,9):
        for D in range(2*(j+1),2*(j+1)+9):
            for L in exceptional(D,j):
                assert sum(L)==(j+2)*D-(j+1)**2
                g,_=formula(L)
                assert sum(L)-g==D and restricted(L,j)==D-j,(L,D,j)
    print('PASS',boards,'boards;',tests,'hierarchy comparisons;',boundary,'boundary cases; explicit exception families j=1..8')
