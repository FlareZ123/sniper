"""Exact polynomial certificate for all genus=m+1 fixed-half semigroups.

The unbounded proof reduces h<=4 to the finite cluster_checks() cases.
The closed formulas are also compared against independent graph enumeration.
"""
from functools import lru_cache
from math import comb
import argparse
A=(1,1)
B=(1,2)

def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def scale(a,c):return tuple(c*v for v in a)
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
    if not a or not b:return ()
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return tuple(c)
def shift(a,k):return (0,)*k+a
@lru_cache(None)
def power(a,k):
    assert k>=0
    if k==0:return (1,)
    return mul(a,power(a,k-1))
@lru_cache(None)
def path(n):
    assert n>=0
    return tuple(comb(n+1-k,k) for k in range((n+1)//2+1))
def prod(*args):
    p=(1,)
    for a in args:p=mul(p,a)
    return p

def formulas(M,r,h,d):
    assert 1<=r and 1<=h and r+h<=M and d<=r
    D=d+h;s=r+h
    if d==0 or D==0:return ((),)*4
    if D<0:p0=power(A,M)
    elif d<0:p0=mul(power(A,M-D),power(B,(D-1)//2))
    else:
        k,R=divmod(d,h)
        if R==0:
            p0=prod(power(A,M-D),path(max(k-2,0)),power(path(2*k+2),(h-1)//2),power(path(k),int(h%2==0)))
        else:
            p0=prod(power(A,M-D),path(2*k+1),power(path(2*k+4),(R-1)//2),power(path(k+1),int(R%2==0)),power(path(2*k+2),(h-R-1)//2),power(path(k),int((h-R)%2==0)))
    if D<=r:p1=power(A,M-r)
    else:
        n=max(0,(D-1)//2-r)
        f=M-r-1-int(D%2==0 and D//2>r)-2*n
        p1=mul(power(A,f),power(B,n))
    p2=power(A,M-s+int(d not in (h,2*h)))
    p3=power(A,M-s+int(h>r))
    return p0,p1,p2,p3

def graph_polys(M,r,h,d):
    """Independent graph construction; no use of residue class formulas."""
    D=d+h;s=r+h
    if d==0 or D==0:return ((),)*4
    out=[]
    for e in range(4):
        forced=set()
        if e&1:forced.update(range(1,r+1))
        if e&2:forced.update(i for i in range(1,s+1) if i!=h)
        ds=[j for j in (d,D) if j>0]
        for j in ds:
            forced.add(j)
            if j%2==0:forced.add(j//2)
        V=set(range(1,M+1))-forced
        adj={v:{j-v for j in ds if j-v in V and j-v!=v} for v in V}
        p=(1,);seen=set()
        for v in V:
            if v in seen:continue
            stack=[v];seen.add(v);count=edges=0
            while stack:
                u=stack.pop();count+=1;edges+=len(adj[u])
                for w in adj[u]:
                    if w not in seen:seen.add(w);stack.append(w)
            assert edges==2*(count-1)
            p=mul(p,path(count))
        out.append(p)
    return tuple(out)

def rank_poly(M,r,h,d,only0=False):
    P=formulas(M,r,h,d)
    out=()
    for e,p in enumerate(P):
        if not only0 or e==0:out=add(out,shift(p,2-e.bit_count()))
    return out

def group(M,r,h,d,L,only0=False):
    p=()
    for i in range(L):
        a=rank_poly(M,r,h,d-2*i,only0)
        b=rank_poly(M,r,h,d-2*i-2,only0)
        p=add(p,shift(sub(b,a),L-1-i))
    return p

def cluster(M,r,h,d,only0=False):
    """Compare all transitions up to first d'<-h, with zero strata included."""
    return group(M,r,h,d,(d+h)//2+1,only0)

def cluster_checks():
    total=0
    for h in range(1,5):
        r0=3*h+2;n=nc=na=0
        for r in range(1,r0+1):
            for d in range(-h,min(r,2*h+2)+1):
                if d==0 or d+h==0:continue
                p=cluster(r+h,r,h,d)
                assert all(c>=0 for c in p),(r,h,d,p)
                n+=1;nc+=len(p)
                if r==r0:
                    p0=cluster(r+h,r,h,d,True)
                    assert all(c>=0 for c in p0),(r,h,d,p0)
                    na+=len(p0)
        print('h',h,'cluster starts',n,'coefficients',nc,'extension coefficients',na,flush=True)
        total+=n
    return total

def broad_checks(Mmax):
    n=nq=0
    for M in range(2,Mmax+1):
        for r in range(1,M):
            for h in range(1,M-r+1):
                start=r-M%2
                for d in range(start,-h-3,-2):
                    assert formulas(M,r,h,d)==graph_polys(M,r,h,d),(M,r,h,d)
                    n+=1
                if start>=-h:
                    p=cluster(M,r,h,start)
                    assert all(c>=0 for c in p),(M,r,h,p)
                    nq+=1
    return n,nq

def grouped_checks(max_param):
    n=0
    for r in range(1,max_param+1):
        for h in range(5,max_param+1):
            M=r+h
            for d in range(-h,r+1):
                if d==0 or d+h==0:continue
                if d in (2*h+2,h+2):L=3
                elif d==h:L=2
                else:
                    L=1
                    while 0 in (d-2*L,d+h-2*L):L+=1
                p=group(M,r,h,d,L)
                assert all(c>=0 for c in p),(M,r,h,d,L,p)
                n+=1
    return n

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-M',type=int,default=25)
    ap.add_argument('--group-max',type=int,default=35)
    a=ap.parse_args()
    n=cluster_checks()
    t,q=broad_checks(a.max_M)
    g=grouped_checks(a.group_max)
    print('PASS finite certificate',n,'starts; independent formula checks',t,
          'whole comparisons',q,'grouped inequalities',g,flush=True)
if __name__=='__main__':main()
