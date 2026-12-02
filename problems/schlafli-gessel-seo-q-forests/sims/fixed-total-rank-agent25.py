#!/usr/bin/env python3
"""Exact diagnostics for the fixed-total-rank folded kernel theorem."""
from itertools import combinations
from math import comb, factorial
import argparse


def gaussians(n, q):
    g = [[1]]
    for i in range(1, n+1):
        g.append([1]+[g[i-1][j-1] + q**j*g[i-1][j]
                       for j in range(1,i)]+[1])
    return g


def det(a):
    a = [list(row) for row in a]
    n = len(a)
    if n == 0: return 1
    sign, prev = 1, 1
    for k in range(n-1):
        if a[k][k] == 0:
            j = next((j for j in range(k+1,n) if a[j][k]), None)
            if j is None: return 0
            a[k], a[j] = a[j], a[k]
            sign = -sign
        p = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                v = p*a[i][j] - a[i][k]*a[k][j]
                a[i][j], rem = divmod(v, prev)
                assert rem == 0
            a[i][k] = 0
        prev = p
    return sign*a[-1][-1]


def nonnegative_digits(x, w):
    if x < 0: return False
    mask = (1<<w)-1
    while x:
        if (x & mask) >= 1<<(w-1): return False
        x >>= w
    return True


def rank_pair(n, u, l, q, g):
    k=n-l
    if not max(l,k) <= u <= n: return 0
    return g[u][l]*g[l][u-k]*q**((u-l)*(u-k))


def test(n):
    m=n//2
    # Every rank-pair entry has l1 norm at most 3^n. This also bounds
    # every E entry (at most 2^n), and all minor l1 norms by Leibniz.
    w = (factorial(m+1)*3**(n*(m+1))).bit_length()+2
    q = 1<<w
    g=gaussians(n,q)
    # Folded left-side coefficients; row t starts with central mass 1.
    c=[1]+[0]*m
    rows={m:c[:]}
    for t in range(m-1,-1,-1):
        a,b=q**t,q**(n-1-t)
        z=a*b
        nxt=[0]*(m+1)
        nxt[0]=(a+b+(q**m if n%2 else 0))*c[0]
        if m: nxt[0]+=(1 if n%2 else 2)*z*c[1]
        for d in range(1,m+1):
            nxt[d]=c[d-1]+(a+b)*c[d]+(z*c[d+1] if d<m else 0)
        c=nxt
        rows[t]=c[:]
    # t decreases, d=m-l increases: same order as u increases, l decreases.
    E=[]; T=[]
    for t in range(m,-1,-1):
        e=[]; rr=[]
        for l in range(m,-1,-1):
            v=0 if l<t else q**(comb(l,2)-comb(t,2))*g[n-2*t][l-t]
            assert rows[t][m-l]==v,(n,t,l)
            e.append(v)
            rr.append(rank_pair(n,n-t,l,q,g))
        E.append(e); T.append(rr)
    count=0
    for sz in range(1,m+2):
        choices=list(combinations(range(m+1),sz))
        for I in choices:
            for J in choices:
                for mat in (E,T):
                    value=det([[mat[i][j] for j in J] for i in I])
                    assert nonnegative_digits(value,w),(n,I,J)
                    count+=1
    return count


def signed_digits(x,w):
    base=1<<w; mask=base-1
    out=[]
    while x:
        d=x & mask
        if d>=base//2: d-=base
        out.append(d); x=(x-d)//base
    return out


def shift_one(p):
    return [sum(c*comb(i,j) for i,c in enumerate(p) if i>=j)
            for j in range(len(p))]


def obstruction(a=10,l=4,d=2):
    w=256; q=1<<w; g=gaussians(a+1,q)
    # Each entry has l1 norm <= 3^(a+1), hence the chosen packing is exact.
    assert 2*3**(2*(a+1)) < (1<<(w-1))
    def ent(u,L,k):
        return rank_pair(L+k,u,L,q,g)
    p=det([[ent(a,1,a),ent(a,l,a-d)],
           [ent(a+1,1,a),ent(a+1,l,a-d)]])
    coeff=signed_digits(p,w)
    shifted=shift_one(coeff)
    assert shifted[0]<0 and shifted[-1]>0
    square=[0]*(2*len(shifted)-1)
    for i,x in enumerate(shifted):
        for j,y in enumerate(shifted): square[i+j]+=x*y
    neg=next(i for i,v in enumerate(square) if v<0)
    return shifted[0],len(shifted)-1,shifted[-1],neg,square[neg]


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--max-n',type=int,default=12)
    args=ap.parse_args(); total=0
    for n in range(args.max_n+1):
        c=test(n); total+=c; print('N',n,'minors',c,flush=True)
    print('PASS',total,'polynomial minor signs; obstruction',obstruction())
