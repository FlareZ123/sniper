#!/usr/bin/env python3
"""Exact certificate for regular odd Reuleaux polygon M+.
Floating solver proposes integer orbit weights only; every claimed bound
is subsequently checked with integer arithmetic. Run without python -O.
"""
import argparse, math, os, pathlib, subprocess, tempfile
from fractions import Fraction as F
T=1<<100; S=1<<54; W=1<<44

def ceil(a,b): return -((-a)//b)
def rat(a,b=1):
    assert b>0
    return (a*T//b,ceil(a*T,b))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[1],-a[0])
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    v=[x*y for x in a for y in b];return (min(v)//T,ceil(max(v),T))
def div_int(a,k):
    assert k>0
    return (a[0]//k,ceil(a[1],k))
def mul_rat(a,num,den=1):
    assert den>0
    v=[x*num for x in a];return (min(v)//den,ceil(max(v),den))
def reciprocal(a):
    assert a[0]>0
    return (T*T//a[1],ceil(T*T,a[0]))
def atan_inv(k):
    out=(0,0)
    for i in range(80): out=add(out,rat((-1)**i,(2*i+1)*k**(2*i+1)))
    assert (161*k**161)>T
    return add(out,(-1,1))
PI=sub(mul_rat(atan_inv(5),16),mul_rat(atan_inv(239),4))
assert 3*T<PI[0]<PI[1]<4*T

def sincos(a):
    # Taylor polynomial through degree 80 (cos) or 81 (sin); for |a|<=4
    # next Taylor remainder <=4^81/81! < 1/T (cos), similarly sine.
    assert -4*T<=a[0]<=a[1]<=4*T
    assert 4**81*T<math.factorial(81) and 4**82*T<math.factorial(82)
    aa=neg(mul(a,a)); ct=rat(1); st=a; co=ct; si=st
    for k in range(1,41):
        ct=div_int(mul(ct,aa),(2*k-1)*(2*k));co=add(co,ct)
        st=div_int(mul(st,aa),(2*k)*(2*k+1));si=add(si,st)
    return add(co,(-1,1)),add(si,(-1,1))
def approx(a):
    q=((a[0]+a[1])*S+T)//(2*T)
    assert (q-1)*T<=a[0]*S and a[1]*S<=(q+1)*T
    assert abs(q)<2*S
    return q

def coordinates(n,N):
    rc=reciprocal(mul_rat(sincos(mul_rat(PI,1,2*n))[0],2))
    z=[]
    for i in range(N//2+1):
        co,si=sincos(mul_rat(PI,2*i-N,2*n*N));z.append((sub(co,rc),si))
    rots=[sincos(mul_rat(PI,2*(j if j<=n//2 else j-n),n)) for j in range(n)]
    reps=[tuple(map(approx,zj)) for zj in z]
    allpts=[]
    for x,y in z:
        row=[]
        for yy in (y,neg(y)):
            for co,si in rots:
                row.append((approx(sub(mul(co,x),mul(si,yy))),approx(add(mul(si,x),mul(co,yy)))))
        allpts.append(row)
    return reps,allpts

CPP=r'''#include <iostream>
#include <vector>
#include <cstdint>
#include <cmath>
#include <string>
#include <algorithm>
#include <cstdlib>
using U=__uint128_t; using I=__int128_t;
struct Pt {int64_t x,y;};
uint64_t root(U q){
    long double v=std::sqrt((long double)q);
    if(!std::isfinite(v)||v<0||v>(1ULL<<60)) std::abort();
    uint64_t k=(uint64_t)v;
    while((U)k*k>q) --k;
    while((U)(k+1)*(k+1)<=q) ++k;
    if((U)k*k>q || (U)(k+1)*(k+1)<=q) std::abort();
    return k;
}
std::string str(U x){if(!x)return "0"; std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
std::string ss(I x){return x<0?"-"+str((U)(-x)):str((U)x);}
int main(){
 int m,rn,g; if(!(std::cin>>m>>rn>>g)||m<2||rn<2||g<6||g>200) return 1;
 std::vector<int64_t>w(m);std::vector<Pt>r(rn),a((size_t)m*g);
 for(int i=0;i<m;i++)std::cin>>w[i];
 for(auto& p:r)std::cin>>p.x>>p.y;
 for(auto& p:a)std::cin>>p.x>>p.y;
 if(!std::cin) return 2;
 std::vector<I>pl(rn),ph(rn);
 #pragma omp parallel for schedule(static)
 for(int i=0;i<rn;i++){
   I l=0,h=0;
   for(int j=0;j<m;j++)if(w[j]){
      I dl=0,dh=0;
      for(int k=0;k<g;k++){
         Pt p=a[(size_t)j*g+k]; I dx=(I)r[i].x-p.x,dy=(I)r[i].y-p.y;
         U q=(U)(dx*dx+dy*dy); uint64_t d=root(q);
         dl+=(d>=3?d-3:0); dh+=d+4;
      }
      if(w[j]>0){l+=(I)w[j]*dl; h+=(I)w[j]*dh;}
      else{l+=(I)w[j]*dh; h+=(I)w[j]*dl;}
   }
   pl[i]=l;ph[i]=h;
 }
 for(int i=0;i<rn;i++)std::cout<<ss(pl[i])<<' '<<ss(ph[i])<<'\n';
}'''

def solve(n,N,first,signed=False):
    os.environ['OPENBLAS_NUM_THREADS']='4';os.environ['OMP_NUM_THREADS']='4'
    import numpy as np
    z=np.exp(1j*np.linspace(-np.pi/(2*n),0,N//2+1))-1/(2*np.cos(np.pi/(2*n))); m=len(z)
    D=np.empty((m,m))
    for a in range(0,m,256):
        zz=z[a:a+256]; d=np.zeros((len(zz),m))
        for j in range(n):
            rot=np.exp(2j*np.pi*j/n)
            d+=np.abs(zz[:,None]-z[None,:]*rot)+np.abs(zz[:,None]-z[None,:].conj()*rot)
        D[a:a+256]=d/(2*n)
    D=(D+D.T)/2
    if signed:
        w=np.linalg.solve(D,np.ones(m));w/=w.sum();q=np.rint(w*W).astype(np.int64);q[0]+=W-q.sum();return [int(x) for x in q]
    for _ in range(100):
        ind=np.r_[0,np.arange(first,m)];p=np.linalg.solve(D[np.ix_(ind,ind)],np.ones(len(ind)));p/=p.sum()
        bad=p<0; w=np.zeros(m);w[ind]=p;U=D@w;I=w@U
        if np.any(bad):
            assert not bad[0] and ind[bad].max()<m-2
            first=max(first+1,int(ind[bad].max()+1));continue
        if U.max()-I>2e-14 and 0<U.argmax()<first:
            first=int(U.argmax());continue
        break
    assert w.min()>=0
    q=np.rint(w*W).astype(np.int64);q[0]+=W-q.sum()
    return [int(x) for x in q]

def certify(n,N,w,refine=1,signed=False):
    assert 3<=n<=99 and n%2==1 and N%2==0 and 2<=N<=65536
    assert len(w)==N//2+1 and sum(w)==W and sum(map(abs,w))<=4*W
    assert signed or min(w)>=0
    assert 1<=refine<=8 and N*refine<=65536
    reps,allpts=coordinates(n,N)
    if refine>1: reps,_=coordinates(n,N*refine)
    with tempfile.TemporaryDirectory() as d:
        src=pathlib.Path(d)/'v.cpp'; exe=pathlib.Path(d)/'v'; inp=pathlib.Path(d)/'input'
        src.write_text(CPP);subprocess.run(['g++','-O3','-fopenmp','-std=c++17',str(src),'-o',str(exe)],check=True)
        with inp.open('w') as f:
            print(len(w),len(reps),2*n,file=f)
            print(*w,file=f)
            for x,y in reps:print(x,y,file=f)
            for row in allpts:
                for x,y in row: print(x,y,file=f)
        with inp.open() as f:
            out=subprocess.check_output([str(exe)],stdin=f,text=True,env={**os.environ,'OMP_NUM_THREADS':'4'})
    pot=[tuple(map(int,l.split())) for l in out.splitlines()]
    assert len(pot)==len(reps) and all(l<=h for l,h in pot)
    den=2*n*W*S
    E_lo=F(sum(wi*(l if wi>=0 else h) for wi,(l,h) in zip(w,pot[::refine])),W*den)
    E_hi=F(sum(wi*(h if wi>=0 else l) for wi,(l,h) in zip(w,pot[::refine])),W*den)
    U_hi=F(max(h for l,h in pot),den)
    # arc step h=pi/(n*N*refine); U'' >= -1/4 -> max U <= sampled max+h²/32.
    # I(mu) <= 2 max U_nu - I(nu) by conditional negative type.
    err=F(PI[1]**2,32*T*T*n*n*N*N*refine*refine)
    # First U<=U_hi+err (diameter 1); then U'' >= -(U_hi+err)/4.
    hi=2*(U_hi+err*min(F(1),U_hi+err))-E_lo
    return E_lo,hi,E_hi,U_hi

def decimal_interval(lo,hi,digits=12):
    base=10**digits; a=(lo.numerator*base)//lo.denominator;b=ceil(hi.numerator*base,hi.denominator)
    return f'{a//base}.{a%base:0{digits}d}',f'{b//base}.{b%base:0{digits}d}'

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('n',type=int);parser.add_argument('N',type=int)
    parser.add_argument('--weights',type=pathlib.Path);parser.add_argument('--first',type=int,default=1)
    parser.add_argument('--write-weights',type=pathlib.Path);parser.add_argument('--refine',type=int,default=1)
    parser.add_argument('--signed',action='store_true')
    parser.add_argument('--expect-lo',type=F);parser.add_argument('--expect-hi',type=F)
    a=parser.parse_args()
    w=list(map(int,a.weights.read_text().split())) if a.weights else solve(a.n,a.N,a.first,a.signed)
    if a.write_weights:a.write_weights.write_text('\n'.join(map(str,w))+'\n')
    lo,hi,ehi,uhi=certify(a.n,a.N,w,a.refine,a.signed)
    if a.expect_lo is not None:assert lo>a.expect_lo,(lo,a.expect_lo)
    if a.expect_hi is not None:assert (ehi if a.signed else hi)<a.expect_hi,(hi,a.expect_hi)
    if a.signed:
        print('signed trial energy interval',*decimal_interval(lo,ehi,15));print('PASS');return
    print('n,N',a.n,a.N,'M+ interval',*decimal_interval(lo,hi,12))
    print('energy interval',*decimal_interval(lo,ehi,15),'upper sampled potential',*decimal_interval(uhi,uhi,15))
    print('width',float(hi-lo)); print('PASS')
if __name__=='__main__': main()
