#!/usr/bin/env python3
"""Exact replay of the unweighted (k,2) Gaussian threshold and decomposition."""
from verify_gaussian_top_threshold_agent17 import G, add, sub, mul, shift, ge


def qi(n):
    return (1,)*n if n else (0,)


def div2(p):
    out=[]; prev=0
    for v in p:
        prev=v-prev;out.append(prev)
    assert out.pop()==0
    assert all(v>=0 for v in out)
    return tuple(out) or (0,)


def cmp(a,b,k,ell,N):
    L=mul(mul(G(a,k),G(a,2)),G(N,b-ell))
    R=mul(mul(G(b,k),G(b,2)),G(N,a-ell))
    return L,R,sub(L,R)


def main():
    checks=decomp=odd=0
    for k in range(2,9):
        for a in range(k,k+5):
            for b in range(a+1,a+4):
                for ell in range(a+1):
                    for N in range(b-ell,a+b+k+4):
                        L,R,D=cmp(a,b,k,ell,N)
                        expected=ell>=k+1 and N>=a+b+k+2-2*ell
                        assert ge(L,R)==expected,(a,b,k,ell,N,D)
                        if expected:
                            assert L!=R
                        checks+=1
                        if ell==k+1 and N==a+b-k:
                            x=a-ell;y=b-ell;d=y-x
                            # F = [k-2][d] G(N,k)/(1+q) times G(x+y+2,x+1).
                            if k==2:
                                F=(0,)
                            elif k%2==0:
                                F=mul(mul(div2(qi(k-2)),qi(d)),G(N,k))
                            elif d%2==0:
                                F=mul(mul(qi(k-2),div2(qi(d))),G(N,k))
                            else:
                                F=mul(mul(qi(k-2),qi(d)),div2(G(N,k)))
                                odd+=1
                            F=shift(mul(F,G(x+y+2,x+1)),x+1)
                            S=sub(mul(G(a,k),G(N+1,b-k)),mul(G(b,k),G(N+1,a-k)))
                            assert not any(sub(shift(D,3),add(shift(F,3),S)))
                            decomp+=1
        mul.cache_clear()
    print(f'PASS {checks} exact threshold comparisons; {decomp} boundary decompositions; {odd} odd/odd Gaussian divisions')

if __name__=='__main__':
    main()
