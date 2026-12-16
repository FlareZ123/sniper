#!/usr/bin/env python3
"""All-prime gcd-degree bound, reusing A15's exact determinant reconstruction.
Run from sims directory; C++17 required, no nonstandard Python packages.
"""
from pathlib import Path
from math import gcd, isqrt
from subprocess import check_output, DEVNULL, run
from tempfile import TemporaryDirectory
from importlib.util import spec_from_file_location, module_from_spec

src=Path(__file__).resolve().parent
spec=spec_from_file_location('pair15',src/'pair-certificate15.py')
a15=module_from_spec(spec);spec.loader.exec_module(a15)
C,D,B=a15.C,a15.D,a15.B
p0=4646118447151

def reconstruct():
    with TemporaryDirectory() as tmp:
        exe=Path(tmp)/'elim'
        run(['g++','-O3','-std=c++17',str(src/'pair-elim15.cpp'),'-o',str(exe)],check=True)
        mod=1;p=1000000;polys=[[0]*(D+1) for _ in range(2)];count=0
        while mod<=2*B:
            p=a15.nextprime(p);z=pow(mod,-1,p)
            lines=check_output([str(exe),str(p)],stderr=DEVNULL,text=True).splitlines()
            assert len(lines)==4
            for a,l,label in zip(polys,(lines[1],lines[3]),('R','S1')):
                k,n,*b=l.split();b=list(map(int,b));assert k==label and len(b)==int(n)+1
                b += [0]*(D+1-len(b))
                for i in range(D+1):a[i]+=mod*((b[i]-a[i])*z%p)
            mod*=p;count+=1
        assert count==17 and mod>2*B
        for a in polys:
            for i,v in enumerate(a):
                if v>mod//2:a[i]-=mod
                assert abs(a[i])<=B
            a15.trim(a)
        assert [len(a)-1 for a in polys]==[1178,1143]
        factor=[1]
        for _ in range(6):factor=a15.mul(factor,[1]*8)
        R,S1=[a15.divmonic(a,factor) for a in polys]
        assert S1[:2]==[0,0]
        P=a15.reciprocal(R);U=a15.reciprocal(a15.divmonic(S1[2:],[1,1]))
        assert [len(P)-1,len(U)-1]==[568,549] and (P[-1],U[-1])==(1,-3)
        return P,U

# Every divisor's leading coefficient is proved invertible.
def unit_gcd(a,b,M):
    a=a15.trim([x%M for x in a]);b=a15.trim([x%M for x in b]);n=0
    while b:
        assert gcd(b[-1],M)==1,(len(b)-1,M)
        a,b=b,a15.rem(a,b,M);n+=1
    assert a and gcd(a[-1],M)==1
    return [x*pow(a[-1],-1,M)%M for x in a],n

def main():
    P,U=reconstruct()
    G,n=unit_gcd(P,U,C)
    assert len(G)==7 and n==541
    for p in (41,41113):
        assert len(unit_gcd(P,U,p)[0])==7
    assert all(p0%d for d in range(2,isqrt(p0)+1))
    assert C%p0==0 and C%(p0*p0)!=0
    p=p0
    assert [x%p for x in G]==[786826563506,3715341693286,346674065235,
                                 1909179810652,2455848913238,1275717212144,1]
    r=926362797916
    A=lambda n:sum(pow(r,i,p) for i in range(n))%p
    inv=pow(A(40),-1,p);x=-A(39)*inv%p
    u=pow(x,6,p)*pow(r,7,p)*A(32)*inv%p
    v=-pow(x,7,p)*pow(r,7,p)*A(33)*inv%p
    W=pow(x,39,p)*pow(r,39,p)*inv%p
    assert (u,v,W)==(1228721390749,456857860889,4530657699943)
    T=[v,u]+[0]*5+[1,1];H=[-W]+[0]*38+[1,1]
    assert a15.pgcd(T,H,p)==[2561901508895,1436963088091,3235941113020,655548111284,1]
    assert u and W and (v-u)%p
    print('PASS: unit Euclidean gcd over C has degree 6 in 541 steps;')
    print('every genuine degree-40 field branch has at most four common roots.')
    print('New prime',p0,'has multiplicity one and an exact degree-36 field branch.')
    print('Remaining unfactored cofactor:',C//p0)

if __name__=='__main__':main()
