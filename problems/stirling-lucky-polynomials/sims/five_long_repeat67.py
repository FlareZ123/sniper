#!/usr/bin/env python3
"""Exact J=5 certificate for at most three distinct marked lengths.

Uses the scalar reserve and numerical-exterior grouping proved in the A67
four-long theorem. All counts are exact; H=1,2 are retained as open residuals.
Usage: python3 five_long_repeat67.py [FiveLongRepeat67.cpp]
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import permutations, product
from math import comb, factorial, prod
from pathlib import Path
import subprocess, sys, tempfile

J=5; LIMIT=945
F=[factorial(i) for i in range(2*LIMIT+12)]
JS={1:(1,1,1,1,1),2:(2,1,1,1),4:(2,2,1),6:(3,1,1),12:(3,2),24:(4,1),120:(5,)}
HS=tuple(JS)
ST=[[0]*26 for _ in range(26)];ST[0][0]=1
for n in range(1,26):
    for k in range(1,n+1):ST[n][k]=k*ST[n-1][k]+ST[n-1][k-1]

def fall(n,k):return F[n]//F[n-k] if n>=k>=0 else 0

@lru_cache(None)
def Qmax(m,r):
    q,s=divmod(m,r);return (q+1)**(r-s)*(q+2)**s

def firstfail(h,m,z,H):
    # Balanced product Q_r increases in r.
    T=H*F[h];A=F[z]*F[m]
    if A*Qmax(m,m)<=T:return m+1
    a,b=1,m
    while a<b:
        c=(a+b)//2
        if A*Qmax(m,c)>T:b=c
        else:a=c+1
    return a

def lastfail(h,m,z,H,r0):
    # Concentrated factorial V_r decreases in r.
    if r0>m:return r0-1
    T=H*F[h];B=F[z]*comb(m+z-J-1,m)
    def bad(r):return B*F[m-r+2]*2**(r-1)>T
    if not bad(r0):return r0-1
    a,b=r0,m
    while a<b:
        c=(a+b+1)//2
        if bad(c):a=c
        else:b=c-1
    return a

def base_cells():
    # d>=3 is paid by (h)_3>=1320>945 for h>=12.
    for d in (1,2):
        for h in range(12,LIMIT):
            if fall(h,d)>=LIMIT:break
            for s in range(2,d+2):
                for m in range(2,h+s-J):
                    z=h+s-m
                    if m>=20 and h>=4*m:continue
                    if m>=3 and h>=16*m:continue
                    if m>=7 and h>=8*m:continue
                    if h>=17*m*m:continue
                    yield h,d,s,m,z

@lru_cache(None)
def rows_t(m,t):
    if t>m:return ()
    n=m-t
    return tuple((fall(R,t),sum(fall(R,j)*ST[n][j]
                 for j in range(max(0,R-t),min(n,R)+1)))
                 for R in range(max(1,t),m+1))

@lru_cache(None)
def rows(m):
    opts=sorted((ab for t in range(min(J,m)+1) for ab in rows_t(m,t)),reverse=True)
    front=[];best=-1
    for a,b in opts:
        if b>best:front.append((a,b));best=b
    return tuple(front)

@lru_cache(None)
def parts(n,lo=2):
    out=[()]
    for k in range(lo,n+1):out.extend((k,)+p for p in parts(n-k,k))
    return tuple(out)

@lru_cache(None)
def W(k,s):
    if s>=k:return Fraction(0)
    q,r=divmod(k-s,s+1);return Fraction(1,F[q]**(s+1-r)*F[q+1]**r)

@lru_cache(None)
def shape_data(ks):
    if not ks:
        p=(Fraction(1),)+(Fraction(0),)*J;return p,p
    p,d=shape_data(ks[:-1]);k=ks[-1];w=[W(k,s) for s in range(J+1)]
    p2=tuple(sum(p[i-s]*w[s]/F[s] for s in range(i+1)) for i in range(J+1))
    d2=tuple(max(d[i-s]*w[s] for s in range(i+1)) for i in range(J+1))
    return p2,d2

@lru_cache(None)
def shape_row(h,d,z,m,Q,deb):
    return Q*max(min(int(a*F[h-d]*deb),b*F[z]) for a,b in rows(m))

@lru_cache(None)
def patterns(m,H):
    js=JS[H];out=set()
    for aa in parts(m,1):
        n=tuple(a+1 for a in aa);B,free=len(n),m-sum(aa)
        for dest in product(range(-2,B),repeat=len(js)):
            if any(x==-1 and j>1 for x,j in zip(dest,js)):continue
            if sum(j for x,j in zip(dest,js) if x==-2)>free:continue
            marks=[sum(j for x,j in zip(dest,js) if x==b) for b in range(B)]
            if any(a>b for a,b in zip(marks,n)):continue
            ordinary=[b-a for a,b in zip(marks,n)]
            elig=[[i for i,x in enumerate(dest) if x==b]+([-1] if ordinary[b] else []) for b in range(B)]
            for choice in product(*elig):
                o=[-1]*len(js);P=1
                for b,i in enumerate(choice):
                    if i<0:P*=ordinary[b]
                    else:o[i]=ordinary[b]
                for i,x in enumerate(dest):
                    if x==-1:o[i]=0
                out.add((P,tuple(sorted(zip(js,o)))))
    return tuple(sorted(out))

@lru_cache(None)
def rowc(h,d,z,m,t,deb,mult):
    if t>m:return 0
    return max(min(int(mult*a*F[h-d]*deb),b*F[z]) for a,b in rows_t(m,t))

@lru_cache(None)
def classcap(h,d,z,m,H,Q,C,deb):
    best=0
    for P,typ in patterns(m,H):
        if P*prod(j+o for j,o in typ if o>=0)>Q:continue
        val=0
        for ss in product(*[(0,1) if o>=0 else (0,) for j,o in typ]):
            t=J-sum(ss)
            if t>m:continue
            M=P;mult=1;D=1
            for (j,o),s in zip(typ,ss):
                if s:mult*=j
                elif o>=0:M*=o
                D*=fall(C-(o>=0),j-s)
            val+=min(int(mult*D*F[h-d]*deb),M*rowc(h,d,z,m,t,deb,mult))
        best=max(best,val)
    return best

def cap_vectors(h,d,z,m,H,Q,ks,deb):
    den=prod(F[k] for k in ks);caps=defaultdict(set)
    for P,typ in patterns(m,H):
        if P*prod(j+o for j,o in typ if o>=0)>Q:continue
        for typ in set(permutations(typ)):
            if tuple(j for j,o in typ)!=JS[H]:continue
            A=0;ssm=[];i=0
            for j,o in typ:
                sm=((1<<j)-1)<<i;ssm.append(sm)
                if o>=0:A|=sm
                i+=j
            vv=[0]*32
            for mask in range(32):
                if mask&~A or any((mask&sm).bit_count()>1 for sm in ssm):continue
                t=J-mask.bit_count();M=P;mult=1
                for (j,o),sm in zip(typ,ssm):
                    if mask&sm:mult*=j
                    elif o>=0:M*=o
                vv[mask]=(M*rowc(h,d,z,m,t,deb,mult)*den+F[h-d]-1)//F[h-d]
            caps[A].add(tuple(vv))
    for A,vs in sorted(caps.items()):
        ret=[]
        for v in sorted(vs,key=sum,reverse=True):
            if not any(all(a<=b for a,b in zip(v,w)) for w in ret):ret.append(v)
        for v in ret:yield A,v

def main():
    cpp=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('FiveLongRepeat67.cpp')
    prior=list(base_cells());assert len(prior)==332726
    data={};dual_counts=[];row_counts=[]
    for H in HS:
        dual=[];out=[]
        # Orbit bound is monotone in H, so only preceding failures can remain.
        for h,d,s,m,z in prior:
            a=firstfail(h,m,z,H);b=lastfail(h,m,z,H,a)
            if a<=b:
                dual.append((h,d,s,m,z));Q=Qmax(m,b)
                assert m<=24
                rc=max(min(x*F[h-d],y*F[z]) for x,y in rows(m))
                if Q*rc>F[h]:out.append((h,d,s,m,z,Q))
        prior=dual;data[H]=out;dual_counts.append(len(dual));row_counts.append(len(out))
        print('H',H,'dual',len(dual),'row',len(out),'hmax',max((x[0] for x in out),default=0),
              'mmax',max((x[3] for x in out),default=0),flush=True)
    assert dual_counts==[381,274,200,173,72,46,17]
    assert row_counts==[195,129,67,46,21,6,0]
    with tempfile.TemporaryDirectory(prefix='five-long67-') as td:
        exe=Path(td)/'checker'
        subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
        for H in (4,6,12,24):
            path=Path(td)/f'caps{H}.txt';shape_cells=0;targets=[];nv=0
            with path.open('w') as f:
                for h,d,s,m,z,Q in data[H]:
                    for ks in parts(h+J-d):
                        p,dd=shape_data(ks);b=F[J]*p[J];deb=dd[J]
                        if b<=fall(h,d) or shape_row(h,d,z,m,Q,deb)<=F[h]:continue
                        shape_cells+=1
                        if classcap(h,d,z,m,H,Q,len(ks),deb)<=F[h]:continue
                        assert H in (4,6)
                        vs=list(cap_vectors(h,d,z,m,H,Q,ks,deb))
                        if not vs:continue
                        targets.append((h,d,s,m,ks))
                        for A,v in vs:print(','.join(map(str,ks)),h,d,s,m,A,*v,file=f);nv+=1
            print('H',H,'shape cells',shape_cells,'joint targets',len(targets),'cap vectors',nv,flush=True)
            assert shape_cells=={4:1738,6:1138,12:484,24:146}[H]
            assert len(targets)=={4:210,6:49,12:0,24:0}[H]
            if targets:subprocess.run([str(exe),str(H),str(path),str(len(targets)),str(nv)],check=True)
    print('PASS: J=5 with at most three distinct marked lengths; H=1,2 remain open')

if __name__=='__main__':main()
