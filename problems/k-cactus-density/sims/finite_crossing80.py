#!/usr/bin/env python3
"""Finite certificates for all n: two specified anchors, not global caps."""
from math import comb, factorial


def u_sequence(k, bmax):
    out = [1]
    prev = 0
    for b in range(bmax):
        prev, cur = out[-1], (k+1-b)*out[-1]+b*prev
        out.append(cur)
    return out


def mandatory(h, m, k, uu, fact):
    # Difference of counts of anchored words using all k designated isolates,
    # divided by k!.  Empty words included in both counts.
    d = sum(comb(m-1,b)*(fact[k+1+2*b]//fact[k])*uu[h][k+1+2*b]
            for b in range(m))
    p = 0
    for e in range(2):
        for t in range(2):
            for j in range(m-1):
                f = 2*m-1-e-j
                x = 0
                U = uu[h-t-j]
                for s in range(f+1):
                    g = k+s+e-t
                    if g < 0:
                        continue
                    adj = 2*(k+s)+j+e-t
                    if adj < j:
                        continue
                    x += (comb(f,s)*(fact[k+s]//fact[k])
                          *(fact[adj]//fact[adj-j])*U[g])
                p += (-1)**(e+t+j)*comb(m-2,j)*x
    return p-d


def newton(h,m):
    L = h+2*m-1
    fact = [factorial(i) for i in range(2*(L+2*m)+m+2)]
    uu = [u_sequence(j,L+2*m+2) for j in range(h+1)]
    g = [mandatory(h,m,k,uu,fact) for k in range(L+2)]
    v = g[1:]
    cs = []
    while v:
        cs.append(v[0])
        v = [b-a for a,b in zip(v,v[1:])]
    assert cs[-1] == 0  # one more difference than needed
    return g[0],cs[:-1]


def certified_sign(coeff,g0,z,B=14):
    def p(k):
        if k == 0:
            return g0
        return sum(a*comb(k-1,j) for j,a in enumerate(coeff) if j<k)
    if z <= B:
        f = sum(p(z-b)*(factorial(z)//factorial(b)) for b in range(z+1))
        return (f>0)-(f<0)
    fact = factorial(B)
    head = sum(p(z-b)*(fact//factorial(b)) for b in range(B+1))
    M = max(abs(g0),sum(abs(a)*comb(z-1,j)
                        for j,a in enumerate(coeff) if j<z))
    # Strict exact tail bound after multiplication by B!:
    # |tail| < 2*M/(B+1). Fall back to a longer/exact sum if necessary.
    if abs(head)*(B+1)>2*M:
        return (head>0)-(head<0)
    return certified_sign(coeff,g0,z,min(z,2*B))


def check(h,m):
    L = h+2*m-1
    g0,c = newton(h,m)
    assert g0 < 0
    assert c[-1] > 0
    r = next(i for i,x in enumerate(c) if x>0)
    assert all(x>=0 for x in c[r:]),(h,m,'sign',r)
    z = (2*h-1)*m+(5 if h==2 else 4)-h-2-(2*m-1)
    assert z>=1
    assert certified_sign(c,g0,z-1)==-1,(h,m,'left',z)
    assert certified_sign(c,g0,z)==1,(h,m,'right',z)
    return L-r


if __name__ == '__main__':
    import argparse,time
    ap=argparse.ArgumentParser()
    ap.add_argument('--lo',type=int,default=2)
    ap.add_argument('--hi',type=int,default=40)
    ap.add_argument('--crosscheck',action='store_true')
    args=ap.parse_args()
    assert 2<=args.lo<=args.hi
    if args.crosscheck:
        from pendant_cap46 import pendant_signed,disjoint_count
        for h in range(2,8):
            for m in range(2,h+1):
                g0,c=newton(h,m)
                for z in range(h+2*m+3):
                    f=g0+sum((factorial(z)//factorial(z-k))*
                             sum(a*comb(k-1,j) for j,a in enumerate(c) if j<k)
                             for k in range(1,z+1))
                    A=z+2*m-1
                    assert f==pendant_signed(h,A,m)-disjoint_count(h,A,m)
        print('independent all-length sieve crosscheck h<=7 PASS',flush=True)
    start=time.monotonic()
    count=0
    for h in range(args.lo,args.hi+1):
        r=[check(h,m) for m in range(2,h+1)]
        count+=len(r)
        print(h,len(r),r.count(3),r.count(4),'seconds',round(time.monotonic()-start,1),flush=True)
    print('all-order exact certificates:',count,'PASS')
