#!/usr/bin/env python3
"""Exact formal-series replay for one-sided width-three caps (c=1).
No third-party packages. Coefficients and matrix operations use integers.
"""
from math import comb
from functools import lru_cache


def h(b, k):
    return comb(b+k-1, k) if k >= 0 else 0


def zero(d):
    return [[0]*d for _ in range(d)]


def eye(d):
    return [[int(i == j) for j in range(d)] for i in range(d)]


def add(a,b):
    return [[x+y for x,y in zip(r,s)] for r,s in zip(a,b)]


def scale(a,c):
    return [[c*x for x in r] for r in a]


def mul(a,b):
    return [[sum(x*y for x,y in zip(r,c)) for c in zip(*b)] for r in a]


def smul(a,b):
    d,n=len(a[0]),len(a)
    out=[zero(d) for _ in range(n)]
    for i in range(n):
        for j in range(n-i):
            out[i+j]=add(out[i+j],mul(a[i],b[j]))
    return out


def sinv(a):
    d,n=len(a[0]),len(a)
    assert a[0]==eye(d)
    out=[eye(d)]
    for k in range(1,n):
        x=zero(d)
        for i in range(1,k+1):
            x=add(x,mul(a[i],out[k-i]))
        out.append(scale(x,-1))
    return out


def powers(a,n):
    d=len(a[0]); unit=[eye(d)]+[zero(d) for _ in range(n-1)]
    yield unit
    p=unit
    for _ in range(1,n):
        p=smul(p,a)
        yield p


@lru_cache(None)
def weight(b,l,m):
    return h(b,l)*h(b+l,m) if l>=0 and m>=0 else 0


def direct(a,b,L,n,rectangle=False):
    d={(x,0):h(b+1,a+x) for x in range(L+1)}
    out=[]
    for k in range(n):
        out.append(sum(v*h(b+1,1+y) for (x,y),v in d.items() if x==0))
        nd={}
        for (x,y),v in d.items():
            for xx in range(max(0,x-a),L+1):
                for yy in range(min(y+1,L)+1 if rectangle else y+2):
                    nv=v*weight(b,a+xx-x,1+y-yy)
                    nd[xx,yy]=nd.get((xx,yy),0)+nv
        d=nd
    return out


def fuss(p,k):
    return comb(p*k,k)//((p-1)*k+1)


def raney(p,r,k):
    return r*comb(p*k+r,k)//(p*k+r)


def via_matrix(a,b,L,n):
    d=L+1; p=a+b+1
    A=lambda m:[[weight(b,a+j-i,m) for j in range(d)] for i in range(d)]
    a0=A(0); Q=[]; ap=eye(d)
    for k in range(n):
        Q.append(scale(ap,fuss(p,k)))
        ap=mul(ap,a0)
    P=[zero(d) for _ in range(n)]
    unit=[eye(d)]+[zero(d) for _ in range(n-1)]
    qpower=unit
    for j in range(d):
        for k in range(n):
            for i in range(d):
                P[k][i][j]=qpower[k][i][j]
        qpower=smul(qpower,Q)
    Qinv=sinv(Q)
    Z=[add(unit[k],scale(Qinv[k],-1)) for k in range(n)]
    R=smul(smul(sinv(P),Z),P)
    rp=list(powers(R,n))
    Ei=[eye(d)]+[zero(d) for _ in range(n-1)]
    H=[zero(d) for _ in range(n)]
    test=[zero(d) for _ in range(n)]
    for m in range(n):
        Am=A(m)
        for k in range(n):
            H[k]=add(H[k],scale(rp[m][k],h(b+1,m+1)))
            if k+1<n:
                test[k+1]=add(test[k+1],mul(rp[m][k],Am))
                if m>0:
                    Ei[k+1]=add(Ei[k+1],scale(mul(rp[m-1][k],Am),-1))
    assert test==R
    E=sinv(Ei)
    F=smul(E,H)
    v=[h(b+1,a+i) for i in range(d)]
    return [sum(v[i]*M[i][0] for i in range(d)) for M in F]


def bareiss(a):
    a=[row[:] for row in a]; sign=1; prev=1; n=len(a)
    for k in range(n-1):
        if a[k][k]==0:
            r=next((r for r in range(k+1,n) if a[r][k]),None)
            if r is None:return 0
            a[k],a[r]=a[r],a[k];sign=-sign
        x=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=x*a[i][j]-a[i][k]*a[k][j]
                assert num%prev==0
                a[i][j]=num//prev
        for i in range(k+1,n):a[i][k]=0
        prev=x
    return sign*a[-1][-1]


def main():
    cases=0; cap0=0; cap1=0
    for a in range(1,4):
        for b in range(1,5):
            for L in range(5):
                n=9
                seq=direct(a,b,L,n)
                assert seq==via_matrix(a,b,L,n), (a,b,L,seq)
                cases+=1
                if L==0:
                    assert seq==[h(b+1,a)*h(b,a)**k*raney(a+b+1,b+1,k+1) for k in range(n)]
                    cap0+=n
                if L==1 and b==1:
                    g=[fuss(a+2,k+1)*2**(k+1) for k in range(n)]
                    expected=[((2*a+3)*g[k]-(g[k-1] if k else 0))//2-int(k==0) for k in range(n)]
                    assert seq==expected
                    cap1+=n
    r=direct(1,2,1,7,rectangle=True)
    d=direct(1,2,1,7)
    assert bareiss([[r[i+j] for j in range(3)] for i in range(3)])==-57952584
    assert bareiss([[d[i+j] for j in range(4)] for i in range(4)])==-99411030947484
    print(f'{cases} matrix-functional-calculus vs direct path comparisons ({cases*9} coefficients) PASS')
    print(f'{cap0} cap-zero Raney coefficient checks; {cap1} b=1 height-one closed-form checks PASS')
    print('Rectangular H3 = -57952584; one-sided H4 = -99411030947484 PASS')


if __name__=='__main__':main()
