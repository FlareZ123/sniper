#!/usr/bin/env python3
"""Exact replay of A59's ternary-product Bernstein moment lifts.
Requires Python 3 and sympy (integer-domain solve only). No floating arithmetic.
Data: base85(zlib(big-endian uint16 ray count, signed 7-byte rays,
then 30 lists of uint16 length and uint16 ray indices)). The first 20
lists are the lexicographically sorted degree-(3,3,3) control indices
with nondecreasing coordinates on [1/3,1]^3. The last 10 lists are
univariate degree-9 controls on [13/50,291/400].
"""
from fractions import Fraction as F
from itertools import product, permutations
from math import comb, prod, lcm, gcd
import base64,zlib,struct,sys
from pathlib import Path
from sympy import ZZ
from sympy.polys.matrices import DomainMatrix

def comps(n,d):
    if d==1:
        yield (n,);return
    for k in range(n+1):
        for x in comps(n-k,d-1):yield (k,)+x

BAS=[e for e in comps(6,7) if all(x%2==0 for x in e[4:])]
PERMS=list(permutations(range(3)))
def orbit(e):
    return tuple(sorted(set((e[0],)+tuple(e[1+i] for i in p)+tuple(e[4+i] for i in p) for p in PERMS)))
ORB=sorted(set(orbit(e) for e in BAS))
PARS=list(product(range(4),repeat=3))
SORTED=[j for j in PARS if tuple(sorted(j))==j]
NODES=[(1,)+tuple(int(x!=2) for x in v)+tuple(1 if x==0 else -1 if x==1 else 0 for x in v) for v in product(range(3),repeat=3)]

def decode(path):
    raw=zlib.decompress(base64.b85decode(path.read_bytes().strip()));n=struct.unpack_from('>H',raw)[0];off=2
    rays=[]
    for _ in range(n):rays.append(struct.unpack_from('7b',raw,off));off+=7
    supports=[]
    for _ in range(30):
        k=struct.unpack_from('>H',raw,off)[0];off+=2
        ii=struct.unpack_from('>'+str(k)+'H',raw,off);off+=2*k
        assert len(set(ii))==k and all(i<n for i in ii)
        supports.append([rays[i] for i in ii])
    assert off==len(raw) and len(set(rays))==n
    for v in rays:
        assert any(v) and gcd(*v)==1
        assert all(v[1+i]==v[0] or v[1+i]==v[4+i] or v[1+i]==-v[4+i] for i in range(3))
    return rays,supports

def evalmon(v,e):return prod(x**k for x,k in zip(v,e))

def target():
    C={e:[0]*64 for e in BAS};index={k:i for i,k in enumerate(PARS)}
    for e in BAS:
        for j in range(7):
            for k in range(j,7):
                b=[0]*7;b[j]+=1;b[k]+=1
                if any(x<y for x,y in zip(e,b)):continue
                a=tuple(x-y for x,y in zip(e,b));f=prod(comb(x,y) for x,y in zip(e,b))
                U=[evalmon(u,a) for u in NODES];V=[evalmon(v,b) for v in NODES]
                for ui,u in enumerate(NODES):
                    if not U[ui]:continue
                    for vi,v in enumerate(NODES):
                        if not V[vi]:continue
                        p=tuple(2*x+y for x,y in zip(u[1:4],v[1:4]));C[e][index[p]]+=f*U[ui]*V[vi]
    return C

def Bmono(j,k,n,a,b):
    return sum(F(comb(k,h)*comb(j,h),comb(n,h))*a**(k-h)*(b-a)**h for h in range(min(j,k)+1))

def controls(C):
    a,b=F(1,3),F(1);B=[[Bmono(j,k,3,a,b) for k in range(4)] for j in range(4)]
    for js in SORTED:
        f=[prod(B[j][k] for j,k in zip(js,ks)) for ks in PARS]
        yield ''.join(map(str,js)),[(e,) for e in BAS],[sum(x*y for x,y in zip(C[e],f)) for e in BAS]
    a,b=F(13,50),F(291,400)
    for j in range(10):
        f=[Bmono(j,sum(ks),9,a,b) for ks in PARS]
        yield 'diag'+str(j),ORB,[sum(sum(x*y for x,y in zip(C[e],f)) for e in orb) for orb in ORB]

def independent_rows(A,p):
    piv={};rows=[];n=len(A[0])
    for i,rr in enumerate(A):
        r=[x%p for x in rr]
        for j,b in piv.items():
            if r[j]:
                c=r[j];r=[(x-c*y)%p for x,y in zip(r,b)]
        j=next((k for k,x in enumerate(r) if x),None)
        if j is None:continue
        c=pow(r[j],-1,p);r=[x*c%p for x in r];piv[j]=r;rows.append(i)
        if len(rows)==n:return rows
    return None

def certify(orbs,b,rays):
    A=[[sum(evalmon(v,e) for e in orb) for v in rays] for orb in orbs]
    n=len(rays);rows=None
    for p in (1000003,1000033,1000037,1000039):
        rows=independent_rows(A,p)
        if rows is not None:break
    assert rows is not None
    den=lcm(*(x.denominator for x in b));bb=[int(x*den) for x in b]
    M=DomainMatrix.from_list([A[i] for i in rows],ZZ)
    R=DomainMatrix.from_list([[bb[i]] for i in rows],ZZ)
    num,d=M.solve_den(R);nn=[int(x[0]) for x in num.to_list()];d=int(d)
    assert d!=0 and all(x*d>0 for x in nn)
    assert all(sum(x*y for x,y in zip(rr,nn))==v*d for rr,v in zip(A,bb))
    return len(A),n

def main():
    path=Path(__file__).with_name('grid_bernstein_data59.txt')
    rays,supports=decode(path);C=target();assert len(BAS)==259 and len(ORB)==62 and len(SORTED)==20
    totals=[0,0];count=0
    start=int(sys.argv[1]) if len(sys.argv)>1 else 0;stop=int(sys.argv[2]) if len(sys.argv)>2 else 30
    for i,((key,orbs,b),support) in enumerate(zip(controls(C),supports)):
        if not start<=i<stop:continue
        n,m=certify(orbs,b,support);totals[0]+=n;totals[1]+=m;count+=1
        print('PASS',key,n,'identities',m,'positive weights',flush=True)
    print('PASS',count,'controls',*totals,'identities/weights',len(rays),'unique rays',flush=True)
if __name__=='__main__':main()
