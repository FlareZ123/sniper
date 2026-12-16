#!/usr/bin/env python3
"""Exact rational certificate for a dimension-nine sextic obstruction.

No numerical libraries. P >= 20 (z^2+p2)^3 by a three-value reduction
(proved in accompanying note) and exact Bernstein subdivision. The strict
quartic separator and its two correcting coefficients are computed exactly.
"""
from fractions import Fraction as F
from itertools import product
from math import comb, lcm

C = (196192, -1350458, 1751613, 2072032, 2696453, -6515526, -5573536, 91315, -857125, 8241432, 1970274)
N = 9
D = N - 1
DEG = 6
MULTIPLICITIES = tuple((k,l,N-k-l) for k in range(1,N-1) for l in range(k,N-k) if N-k-l>=l)
LOWER = 20

# Integer sparse polynomials in three variables.
def add(*ps):
    out = {}
    for p in ps:
        for k,v in p.items():
            out[k] = out.get(k,0) + v
    return {k:v for k,v in out.items() if v}

def scale(p,c):
    return {k:c*v for k,v in p.items() if c*v}

def mul(p,q):
    out = {}
    for k,v in p.items():
        for j,w in q.items():
            r = tuple(a+b for a,b in zip(k,j))
            out[r] = out.get(r,0) + v*w
    return {k:v for k,v in out.items() if v}

def power(p,n):
    out = {(0,0,0):1}
    for _ in range(n): out = mul(out,p)
    return out

def profile(k,l,h):
    a,b,z = ({(1,0,0):1},{(0,1,0):1},{(0,0,1):1})
    y1,y2,y3 = scale(a,h),scale(b,h),add(scale(a,-k),scale(b,-l))
    p = {j:add(scale(power(y1,j),k),scale(power(y2,j),l),
               scale(power(y3,j),h)) for j in range(2,7)}
    t=p[2]
    fs = [power(z,6),mul(power(z,4),t),mul(power(z,3),p[3]),
          mul(power(z,2),power(t,2)),mul(power(z,2),p[4]),
          mul(z,mul(t,p[3])),mul(z,p[5]),power(t,3),mul(t,p[4]),
          power(p[3],2),p[6]]
    return add(*(scale(f,c) for f,c in zip(fs,C)),
               scale(power(add(power(z,2),t),3),-LOWER))

def chart(p,axis):
    out={}
    for k,v in p.items():
        i,j=(k[h] for h in range(3) if h!=axis)
        out[i,j]=out.get((i,j),0)+v
    return out

def bernstein(p,box):
    # Affine substitution x=l+(r-l)u, y=s+(t-s)v, then tensor
    # power-to-Bernstein transform on [0,1]^2, all at degree six.
    (l,r),(s,t)=box
    q=[[F(0) for _ in range(DEG+1)] for _ in range(DEG+1)]
    for (i,j),c in p.items():
        for a,b in product(range(i+1),range(j+1)):
            q[a][b]+=c*comb(i,a)*comb(j,b)*l**(i-a)*(r-l)**a*s**(j-b)*(t-s)**b
    bs=[[sum(q[a][b]*F(comb(i,a),comb(DEG,a))*F(comb(j,b),comb(DEG,b))
             for a,b in product(range(i+1),range(j+1)))
         for j in range(DEG+1)] for i in range(DEG+1)]
    den=lcm(*(x.denominator for row in bs for x in row))
    return [[int(den*x) for x in row] for row in bs]

def split_line(v):
    levels=[list(v)]
    for _ in range(DEG):
        last=levels[-1]; levels.append([a+b for a,b in zip(last,last[1:])])
    left=[levels[k][0]*2**(DEG-k) for k in range(DEG+1)]
    right=[levels[DEG-k][k]*2**k for k in range(DEG+1)]
    return left,right

def transpose(a): return [list(row) for row in zip(*a)]

def split(a,axis):
    if axis==0: a=transpose(a)
    pairs=[split_line(row) for row in a]
    left=[p[0] for p in pairs]; right=[p[1] for p in pairs]
    if axis==0: return transpose(left),transpose(right)
    return left,right

def verify_chart(p):
    box=((F(-1),F(1)),(F(-1),F(1)))
    stack=[(bernstein(p,box),box,0)]
    leaves=nodes=maxdepth=0
    while stack:
        a,box,depth=stack.pop(); nodes+=1; maxdepth=max(maxdepth,depth)
        if min(x for row in a for x in row)>0:
            # Independently recompute from the original polynomial on this box.
            assert min(x for row in bernstein(p,box) for x in row)>0
            leaves+=1
            continue
        assert depth<32, (box,depth,min(x for row in a for x in row))
        axis=depth%2; lo,hi=box[axis]; mid=(lo+hi)/2
        for m,(u,v) in zip(split(a,axis),((lo,mid),(mid,hi))):
            child=list(box); child[axis]=(u,v)
            stack.append((m,tuple(child),depth+1))
    assert nodes==2*leaves-1
    return nodes,leaves,maxdepth

def separator():
    z=12; y=(7,7,-2,-2,-2,-2,-2,-2,-2)
    assert sum(y)==0
    p={j:sum(v**j for v in y) for j in range(2,5)}
    t=p[2]; norm=z*z+t
    e=F(1,10**6)
    # Q = orbit evaluation at unit vector + e times sphere average.
    A=F(z**4,norm**2)+e*F(3,N*(N+2))
    B=F(z*z*t,norm**2)+e*F(D,N*(N+2))
    G=F(z*p[3],norm**2)
    T=F(t*t,norm**2)+e*F(D*(D+2),N*(N+2))
    U=F(p[4],norm**2)+e*F(3*D*D,N*N*(N+2))
    lz=(30*A,12*B,6*G,2*T,2*U,0,0,0,0,0,0)
    lh=(0,2*D*A,0,4*(D+2)*B,F(12*D,N)*B,
        (2*D+12)*G,F(20*D,N)*G,6*(D+4)*T,
        (2*D+16)*U+F(12*D,N)*T,18*(U-T/N),F(30*D,N)*U)
    qz=sum(c*v for c,v in zip(C,lz)); qh=sum(c*v for c,v in zip(C,lh))
    assert qz<0 and qh<0, (qz,qh)
    a=-qz/(30*A); b=-qh/(6*(D+4)*T)
    assert a>0 and b>0
    corrected=list(map(F,C)); corrected[0]+=a; corrected[7]+=b
    assert sum(c*v for c,v in zip(corrected,lz))==0
    assert sum(c*v for c,v in zip(corrected,lh))==0
    print('Q(L_z P)=',qz,'Q(L_H P)=',qh)
    print('correction a=',a,'b=',b)
    print('corrected coefficients:',tuple(str(c) for c in corrected))
    return a,b

def main():
    nodes=leaves=maxdepth=0
    for mult in MULTIPLICITIES:
        p=profile(*mult)
        for axis in range(3):
            n,l,d=verify_chart(chart(p,axis))
            print('chart',mult,axis,'nodes',n,'leaves',l,'depth',d,flush=True)
            nodes+=n;leaves+=l;maxdepth=max(maxdepth,d)
    print('PASS: positivity',nodes,'nodes',leaves,'leaves, max depth',maxdepth)
    separator()
    print('PASS: exact strict separator and corrections')

if __name__=='__main__':main()
