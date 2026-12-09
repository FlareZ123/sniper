"""Exact equal-depth weighted-hit construction recurrence."""
from fractions import Fraction as F
from math import prod

def pack(f):
    B=len(f); inf=10*B; D={B:1,inf:0}; H=1
    for t in range(B-1,-1,-1):
        k=f[t]; H*=k; N={inf:0}
        if t:N[t]=H
        for m,v in D.items():
            if m==inf:continue
            j=max(m,B+t+2-m)
            N[m]=v+(k-1)*max(x for q,x in D.items() if q>=j)
        D=N
    return max(D.values())

def leading(f):
    B=len(f); inf=10*B; z=(-999,F(0)); one=(0,F(1))
    def add(a,b):
        return (a[0],a[1]+b[1]) if a[0]==b[0] else max(a,b)
    def mul(a,b):
        if not a[1] or not b[1]:return z
        return (a[0]+b[0],a[1]*b[1])
    D={B:one,inf:z}; H=one
    for t in range(B-1,-1,-1):
        d,c=f[t]; K=(d,F(c)); Km=(d,F(c-1)) if d==0 else K
        H=mul(H,K); N={inf:z}
        if t:N[t]=H
        for m,v in D.items():
            if m==inf:continue
            j=max(m,B+t+2-m)
            N[m]=add(v,mul(Km,max(x for q,x in D.items() if q>=j)))
        D=N
    return H,max(D.values()),D

if __name__=='__main__':
    f=[(1,1),(0,2),(0,2),(0,1),(1,F(4,7)),(0,5),(1,F(20,43)),(1,F(5,2))]
    h,w,D=leading(f)
    assert h==(4,F(4000,301)) and w==(3,F(4000,301))
    assert [D[m] for m in range(1,9)]==[(3,F(x,301)) for x in [4000,3600,4000,4000,4000,3000,3000,1600]]
    print('B=8',h,w,D)
    for b in range(1,8):
        for k in range(1,8):
            for i in range(1,8):
                f=[1+(j+i)%4 for j in range(b)]
                g=[x for c in f for x in (c,1)]+[k]
                assert pack(g)==prod(f)+(k-1)*pack(f),(f,k,g)
    for K in range(1,21):
        a=[3*K,2,2*K,6*K]
        g=[x for c in a for x in (c,1)]+[9*K]
        assert pack(a)==24*K*K
        assert prod(g)==648*K**4
        assert pack(g)==288*K**3-24*K*K
    print('PASS: exact B=8 leading certificate, 343 lift instances, 20 B=9 families')
