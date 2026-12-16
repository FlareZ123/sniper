"""Exact bivariate three-level count/length cone certificate (m=3,4)."""
from fractions import Fraction as F
from itertools import product,combinations,combinations_with_replacement
from math import gcd,lcm
from collections import defaultdict
import sys,time
n=3
Z=(0,)*n
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def primitive(v):
    g=gcd(*v);return tuple(x//g for x in v) if g else v
def ray(v):
    d=lcm(*(x.denominator for x in v));return primitive(tuple(int(x*d) for x in v))
def canonical(h):
    h=ray(tuple(F(x) for x in h));return h if next((x for x in h if x),0)>=0 else mul(-1,h)
def planes(ts):
    return sorted({canonical(sub(x,y)) for x,y in combinations(ts,2) if min(sub(x,y))<0<max(sub(x,y))})
# Convex polygon clipping in slice sum x=1; represent vertices by primitive integer rays.
def clip(P,h,sign):
    out=[]
    for a,b in zip(P,P[1:]+P[:1]):
        u=sign*dot(a,h);v=sign*dot(b,h)
        if u>=0:out.append(a)
        if u*v<0:out.append(primitive(add(mul(abs(v),a),mul(abs(u),b))))
    return out

def cones(H):
    P=[[tuple(int(i==j) for i in range(n)) for j in range(n)]]
    for h in H:
        Q=[]
        for p in P:
            vals=[dot(h,v) for v in p]
            if min(vals)<0<max(vals):
                Q.extend([clip(p,h,1),clip(p,h,-1)])
            else:Q.append(p)
        P=Q
    tri=[]
    for p in P:
        for j in range(1,len(p)-1):
            v=(p[0],p[j],p[j+1])
            # skip collinear triangles; boundary covered by neighboring full-dimensional ones
            if dot(v[0],(v[1][1]*v[2][2]-v[1][2]*v[2][1],v[1][2]*v[2][0]-v[1][0]*v[2][2],v[1][0]*v[2][1]-v[1][1]*v[2][0])):tri.append(v)
    print('planes',len(H),'polygons',len(P),'cones',len(tri),flush=True)
    return tri
# length gap x, a_i=sum x_i..x_n
A=[tuple(int(j>=i) for j in range(n)) for i in range(n)]
# counts cumulative
N=[Z]+[tuple(int(j<i) for j in range(n)) for i in range(1,n+1)]
triples=list(combinations_with_replacement(range(n),3))
# symmetric polar coefficients: six permutations (with multiplicity), scaled by 6
from itertools import permutations
PERM=list(permutations(range(3)))
def sym3(a,b,c,idx):return sum(a[idx[i]]*b[idx[j]]*c[idx[k]] for i,j,k in PERM)

def get_count(m):
    ts=set(N+[mul(m,x) for x in N]);cs=cones(planes(ts));out=[]
    for C in cs:
        mid=tuple(map(sum,zip(*C)))
        # M[i,j] overlap of parent rank interval mN_i and child interval N_j
        M={}
        for i,j in product(range(n),repeat=2):
            lo=max(mul(m,N[i]),N[j],key=lambda x:dot(x,mid));hi=min(mul(m,N[i+1]),N[j+1],key=lambda x:dot(x,mid))
            D=sub(hi,lo)
            if dot(D,mid)>0:M[i,j]=tuple(dot(D,v) for v in C)
        counts=[tuple(v[i] for v in C) for i in range(n)]
        co=[]
        for idx in triples:
            # coefficients for each length kernel K_{p,i,q,j}; multiplied by 6.
            W=[(p,i,q,j,sym3(counts[p],counts[q],val,idx)) for (i,j),val in M.items() for p,q in product(range(n),repeat=2)]
            W=[(p,i,q,j,w) for p,i,q,j,w in W if w]
            s=[sum(v) for v in C]
            # coefficient of S^3 depends length rays too, not just counts.
            # retain count vectors for contraction with actual lengths
            co.append((idx,W,counts))
        out+=co
    print('count triples',len(out),flush=True)
    return out

def length_cones(m):
    # Use t scaled by 2m. Then both h(mt),h(t) at all breakpoints have integer or /2m coefficients.
    ts={Z}
    for a,b in product(A,repeat=2):
        for scale in [1,m]:
            ts.update(mul(scale,x) for x in [mul(2,a),mul(2,b),add(a,b),sub(a,b)] if min(x)>=0)
    return cones(planes(ts)),ts

def length_kernel(m,C,ts):
    mid=tuple(map(sum,zip(*C)))
    # breakpoints sorted by fixed order within cone, t' =2m*t
    times=sorted(ts,key=lambda t:dot(t,mid))
    # for each ordered pair p,i compute 2m*h(a_p,a_i;mt) and 2m*h(a_p,a_i;t) values on length rays at each t'
    def h(Ap,Bp,s):
        # s is 2m times physical offset; Ap,Bp already scaled 2m
        P=min(sub(Ap,s),add(s,Bp),key=lambda x:dot(x,mid))
        Q=max(Z,sub(s,Bp),key=lambda x:dot(x,mid));R=sub(P,Q)
        return R if dot(R,mid)>0 else Z
    av=[mul(2*m,a) for a in A]
    f={};g={}
    for i,j in product(range(n),repeat=2):
        f[i,j]=[tuple(dot(h(av[i],av[j],mul(m,t)),v) for v in C) for t in times]
        g[i,j]=[tuple(dot(h(av[i],av[j],t),v) for v in C) for t in times]
    # Integral K=2 int h(mt)h(t) dt; scaled by 3*(2m)^3. For each segment K numerator d*(2f0g0+f0g1+f1g0+2f1g1).
    # trilinear polar numerator scaled by another factor 6.
    ds=[tuple(dot(sub(b,a),v) for v in C) for a,b in zip(times,times[1:])]
    out=[]
    for idx in triples:
        W={}
        for p,i,q,j in product(range(n),repeat=4):
            Fv=f[p,i];Gv=g[q,j];u=0
            for k,d in enumerate(ds):
                u+=2*sym3(d,Fv[k],Gv[k],idx)+sym3(d,Fv[k],Gv[k+1],idx)+sym3(d,Fv[k+1],Gv[k],idx)+2*sym3(d,Fv[k+1],Gv[k+1],idx)
            W[p,i,q,j]=u
        out.append((idx,W))
    return out

def run(m):
    count=get_count(m);LC,ts=length_cones(m);print('breakpoints',len(ts),flush=True)
    minval=None;neg=0;t=time.time();total=0
    for k,C in enumerate(LC):
        av=[tuple(dot(a,v) for v in C) for a in A]
        for lidx,W in length_kernel(m,C,ts):
            for cidx,V,counts in count:
                # compute bi-polar S^3, where S=sum_i n_i*a_i. Sum over both permutations of triple.
                S=[[sum(counts[p][i]*av[p][j] for p in range(n)) for j in range(n)] for i in range(n)]
                s3=sum(S[cidx[i]][lidx[u]]*S[cidx[j]][lidx[v]]*S[cidx[h]][lidx[w]] for i,j,h in PERM for u,v,w in PERM)
                K=sum(w*W[p,i,q,j] for p,i,q,j,w in V)
                # c_m=(3m-1)/(3m^2); K numerator scale 3*(2m)^3; both bi-polar x36
                v=(3*m-1)*8*m*s3-K
                total+=1
                if minval is None or v<minval:minval=v
                if v<0:
                    print('NEG',m,k,C,lidx,cidx,v,counts,flush=True);return False
        if k%10==0:print('at',k,'/',len(LC),'min',minval,'time',time.time()-t,flush=True)
    assert (len(LC),len(count),total,minval)==({3:(334,60,200400,0),4:(580,60,348000,0)}[m])
    print('PASS',m,len(LC),len(count),total,minval,flush=True);return True
if __name__=='__main__':raise SystemExit(0 if run(int(sys.argv[1])) else 1)
