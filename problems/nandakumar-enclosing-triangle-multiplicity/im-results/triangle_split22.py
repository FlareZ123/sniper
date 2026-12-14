#!/usr/bin/env python3
"""Exact rational certificates for the two-edge / one-triangle splitting lemma.
All geometric checks use Fraction; the all-order proof is in the manuscript.
"""
from fractions import Fraction as Q
from itertools import product, count
import argparse


def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(a,s): return tuple(x*s for x in a)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def det(a,b): return a[0]*b[1]-a[1]*b[0]
def perp(a): return (-a[1],a[0])
def mid(a,b): return mul(add(a,b),Q(1,2))
def solve(a,b,c,d):
    z=det(a,b)
    if z==0: raise ValueError('parallel consecutive lines')
    return ((c*b[1]-a[1]*d)/z,(a[0]*d-c*b[0])/z)
def line(a,b):
    d=sub(b,a); n=(d[1],-d[0]); return n,dot(n,a)
def meet(L,M): return solve(L[0],M[0],L[1],M[1])
def slack(L,p): return L[1]-dot(L[0],p)
def normal(L,w):
    h=slack(L,w)
    if h<=0: raise ValueError('third midpoint must be strictly inside both flush lines')
    return mul(L[0],1/h)
def denormal(n,w): return n,1+dot(n,w)
def polygon(order,L):
    return [meet(L[order[i-1]],L[k]) for i,k in enumerate(order)]
def tri(L,t):
    i,j,w=t; a,b=normal(L[i],w),normal(L[j],w)
    v=add(w,solve(a,b,Q(1),Q(1)))
    d=solve(a,b,Q(1),Q(-1)); u,z=add(w,d),sub(w,d)
    return v,u,z
def area(T): return abs(det(sub(T[1],T[0]),sub(T[2],T[0])))/2
def signature(T): return tuple(sorted(dot(sub(T[i],T[i-1]),sub(T[i],T[i-1])) for i in range(3)))
def inrel(p,a,b): return det(sub(p,a),sub(b,a))==0 and dot(sub(p,a),sub(p,b))<0

def certify(order,L,ts,shapes=True):
    """Strict certificate, not numerical optimization: each edge belongs to one pair."""
    try:
        N=len(order); P=polygon(order,L); W={t[2] for t in ts}
        assert len(set(order))==N and set(order)==set(L)
        assert len(set(P))==N and N==2*len(ts)
        assert W<=set(P)
        assert all(not(P[i] in W and P[(i+1)%N] in W) for i in range(N))
        for i,k in enumerate(order):
            assert all(slack(L[k],p)>0 for j,p in enumerate(P) if j not in (i,(i+1)%N))
            assert slack(L[k],P[i])==slack(L[k],P[(i+1)%N])==0
            assert det(sub(P[(i+1)%N],P[i]),sub(P[(i+2)%N],P[(i+1)%N]))>0
        assert sorted(k for i,j,w in ts for k in (i,j))==sorted(order)
        A=[]; S=[]
        for i,j,w in ts:
            T=tri(L,(i,j,w)); v,u,z=T
            a,b=order.index(i),order.index(j)
            assert inrel(mid(v,u),P[a],P[(a+1)%N])
            assert inrel(mid(v,z),P[b],P[(b+1)%N])
            # Third line through w, strict support except for w itself.
            assert mid(u,z)==w
            h=line(u,z)
            if slack(h,v)<0: h=(mul(h[0],-1),-h[1])
            assert slack(h,v)>0
            assert all(slack(h,p)>0 for p in P if p!=w)
            assert slack(h,w)==0
            assert all(slack(L[i],p)>=0 and slack(L[j],p)>=0 for p in P)
            A.append(area(T)); S.append(signature(T))
        assert len(set(A))==1 and A[0]>0
        if shapes: assert len(set(S))==len(ts)
        return True
    except (AssertionError,ValueError,ZeroDivisionError):
        return False

def pivot(order,P,W,k):
    i=order.index(k); a,b=P[i],P[(i+1)%len(P)]
    if a in W: return a
    if b in W: return b
    return a

def seed():
    P=[(Q(1),Q(0)),(Q(7,10),Q(7,10)),(Q(0),Q(1)),(Q(-7,10),Q(7,10)),
       (Q(-1),Q(0)),(Q(-7,10),Q(-7,10)),(Q(0),Q(-1)),(Q(7,10),Q(-7,10))]
    order=list(range(8)); L={i:line(P[i],P[(i+1)%8]) for i in order}
    ts=[(2*k,(2*k+3)%8,P[(2*k+6)%8]) for k in range(4)]
    assert certify(order,L,ts,shapes=False)
    W={t[2] for t in ts}
    # Each edge pair is independent. Choose one rational parameter per pair;
    # the other follows by solving a linear determinant equation.
    for K in range(5,200):
        C=L.copy(); used=set(); ok=True
        for k,t in enumerate(ts):
            i,j,w=t; a,b=normal(L[i],w),normal(L[j],w)
            p=perp(sub(pivot(order,P,W,i),w)); q=perp(sub(pivot(order,P,W,j),w))
            for h in range(16):
                x=Q(h,2**K); aa=add(a,mul(p,x)); den=det(aa,q)
                if den==0: continue
                bb=add(b,mul(q,(det(a,b)-det(aa,b))/den))
                C[i]=denormal(aa,w); C[j]=denormal(bb,w)
                sig=signature(tri(C,t))
                if sig not in used: used.add(sig); break
            else: ok=False; break
        if ok and certify(order,C,ts):
            return order,C,ts,K
    raise RuntimeError('seed tuning failed')

# Matrix helpers: tuple of rows; row-vector multiplication.
def rowmul(a,M): return tuple(a[0]*M[0][j]+a[1]*M[1][j] for j in range(2))
def matmul(A,B): return tuple(rowmul(a,B) for a in A)
def inv(M):
    d=det(*M)
    if d==0: raise ValueError('singular matrix')
    return ((M[1][1]/d,-M[0][1]/d),(-M[1][0]/d,M[0][0]/d))
N0=((Q(1),Q(-1)),(Q(-1),Q(-1)))

def split(order,L,ts,target=0):
    """Try exact rational half-angle parameters and four selections of old lines."""
    P=polygon(order,L); W={t[2] for t in ts}; A0=area(tri(L,ts[0]))
    i,j,w=ts[target]; H=(normal(L[i],w),normal(L[j],w))
    ids=(max(order)+1,max(order)+2)
    for K in count(5):
        h=Q(1,2**K); c=(1-h*h)/(1+h*h); s=2*h/(1+h*h)
        Rinv=((c,s),(-s,c)); Nr=matmul(N0,Rinv)
        for d in product((0,1),repeat=2):
            Hsel=tuple((N0 if e==0 else Nr)[k] for k,e in enumerate(d))
            G=matmul(inv(Hsel),H)
            rows=(matmul(N0,G),matmul(Nr,G))
            C=L.copy(); O=order.copy(); pair=[[],[]]; ok=True
            for k,old in enumerate((i,j)):
                fresh=ids[k]; nn=rows[1-d[k]][k]; C[fresh]=denormal(nn,w)
                # old line stays exactly (up to positive normalization).
                assert rows[d[k]][k]==H[k]
                a=O.index(old); turn=det(L[old][0],nn)
                if turn==0:ok=False;break
                O.insert(a+(turn>0),fresh)
                pair[d[k]].append(old); pair[1-d[k]].append(fresh)
                for x in W:
                    if slack(L[old],x)==0 and slack(C[fresh],x)<=0:ok=False
            if not ok:continue
            newt=[(p[0],p[1],w) for p in pair]
            A=area(tri(C,newt[0])); assert A==area(tri(C,newt[1]))
            assert A==A0*(1 if d[0]==d[1] else c)
            # Retune all surviving triangles by changing only one flush line.
            rest=[t for k,t in enumerate(ts) if k!=target]
            for t in rest:
                a,b,z=t; na,nb=normal(L[a],z),normal(L[b],z)
                p=perp(sub(pivot(order,P,W,a),z)); den=det(p,nb)
                assert den!=0
                x=det(na,nb)*(A0/A-1)/den
                C[a]=denormal(add(na,mul(p,x)),z)
            out=rest+newt
            if not certify(O,C,out,shapes=False):continue
            if certify(O,C,out):return O,C,out,K,d
            # Generic rational linear perturbation; exact geometry is affine invariant.
            # ||M_e v||^2 is a polynomial distinguishing any u != +/-v.
            for l in range(5, 6+24*len(out)*(len(out)-1)//2):
                e=Q(1,2**l); M=((1+e,e*e),(Q(0),Q(1))); Mi=inv(M)
                CC={k:(rowmul(n,Mi),b) for k,(n,b) in C.items()}
                def mv(x):return tuple(dot(row,x) for row in M)
                tt=[(a,b,mv(z)) for a,b,z in out]
                if certify(O,CC,tt):return O,CC,tt,K,d
    raise RuntimeError('split search failed')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-m',type=int,default=10);a=ap.parse_args()
    O,L,T,K=seed();print('m=4: 8 edges; 4 strict equal-area distinct certificates; seed exponent',K,flush=True)
    for m in range(5,a.max_m+1):
        # Prefer splitting the most recently created triangle to keep the arithmetic compact.
        O,L,T,K,d=split(O,L,T,len(T)-1)
        bits=max(max(abs(z.numerator).bit_length(),z.denominator.bit_length()) for n,b in L.values() for z in (*n,b))
        print(f'm={m}: {len(O)} edges; {len(T)} strict equal-area distinct certificates; angle exponent={K}, selection={d}, max_bits={bits}',flush=True)
