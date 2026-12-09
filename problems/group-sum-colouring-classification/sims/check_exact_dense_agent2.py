#!/usr/bin/env python3
"""Certify exact dense detection up to a specified group order (default 128).
Python standard library plus a C++17 compiler. All tests use exact integers.
The companion proof supplies the analytic bounds beyond the tested ranges.
"""
from dataclasses import dataclass
from math import gcd, isqrt
from itertools import product, combinations
from collections import Counter
from pathlib import Path
import argparse, subprocess, tempfile

HERE=Path(__file__).resolve().parent
EXE=None
S=10**160

@dataclass(frozen=True)
class I:
    lo:int
    hi:int
    def __post_init__(self):assert self.lo<=self.hi
    @staticmethod
    def rat(a,b=1):
        assert b>0
        return I(a*S//b,-((-a*S)//b))
    def __add__(a,b):
        if isinstance(b,int):b=I.rat(b)
        return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if isinstance(b,int):b=I.rat(b)
        t=[x*y for x in (a.lo,a.hi) for y in (b.lo,b.hi)]
        return I(min(t)//S,-((-max(t))//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if isinstance(b,int):b=I.rat(b)
        assert b.lo>0
        lo=min(x*S//y for x in (a.lo,a.hi) for y in (b.lo,b.hi))
        hi=max(-((-x*S)//y) for x in (a.lo,a.hi) for y in (b.lo,b.hi))
        return I(lo,hi)
    def sqrt(a):
        assert a.lo>=0
        return I(isqrt(a.lo*S),isqrt(a.hi*S)+1)
    def nearest(self):
        a=(self.lo+S//2)//S;b=(self.hi+S//2)//S
        return a if a==b else None
    def abs_upper(self):return max(abs(self.lo),abs(self.hi))


def series(x,kind,n=400):
    assert 0<=x.lo<=x.hi<S
    xx=x*x
    term=x if kind!='cos' else I.rat(1)
    total=I.rat(0)
    for k in range(n):
        total=total+term if k%2==0 else total-term
        if kind=='atan':term=term*xx*(2*k+1)/(2*k+3)
        elif kind=='sin':term=term*xx/((2*k+2)*(2*k+3))
        else:term=term*xx/((2*k+1)*(2*k+2))
    assert term.lo>=0
    return I(total.lo, total.hi+term.hi) if n%2==0 else I(total.lo-term.hi,total.hi)

pi=16*series(I.rat(1,5),'atan')-4*series(I.rat(1,239),'atan')
assert 3*S<pi.lo<pi.hi<22*S//7

def phases(h,d):
    q=h//d;assert q>=3
    a=pi/(2*d)
    theta=I.rat(1,2)+series((series(a,'sin')/series(a,'cos'))*I.rat(q-2,q),'atan')/pi
    if q==3:beta=I.rat(0)
    else:
        t=I.rat(2)/I.rat((q-1)**2-4).sqrt()
        beta=I.rat(1,4)-series(t,'atan')/(2*pi)
    return theta,beta


def convergents(num,den):
    a,b,c,d=0,1,1,0
    while den:
        k,num,den=num//den,den,num%den
        a,b=b,k*b+a;c,d=d,k*d+c
        yield b,d


def cert(h,d,M0):
    theta,beta=phases(h,d);q=h//d
    # Candidate generation is not trusted; exact interval tests certify it.
    for a,b in convergents((theta.lo+theta.hi)//2,S):
        if b<=M0 or gcd(a,b)!=1:continue
        diff=b*theta-a
        if diff.abs_upper()*8*M0>=S:continue
        if q==3:return a,b,0
        bb=b*beta;n=bb.nearest()
        if n is None:continue
        z=bb-n
        if z.lo>=S//4 or z.hi<=-S//4:return a,b,n
    raise ValueError(('no cert',h,d,M0))


def upper_cutoff(h):
    # Use the within-order gap >=1/10 (q=1) and >=1/2 (q>=3), and
    # cross-order gap >=1/25 for the six small orders.
    M0=10**21*h**4*(1+(h-1).bit_length())**4
    Q=1;rows=[]
    for d in range(3,h+1,2):
        if h%d or h//d<3:continue
        # When h=p^2 in our small list, this oscillatory order is never dominant.
        if h in (9,25,49):continue
        a,b,n=cert(h,d,M0);Q=max(Q,b);rows.append((h,d,a,b,n))
    # r<=h^2/9, gap >=1/25. Leading coefficient >=1/(4hQ^2).
    # log(8 h^2 Q^2 3^h) < bit_length(8 h^2 Q^2)+2h.
    K=(8*h*h*Q*Q).bit_length()+2*h+1
    M1=(25*h*h*K+8)//9
    assert M1<=M0
    return M1,rows

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def partitions(n,cap=None):
    if n==0:yield ()
    else:
        for k in range(min(n,n if cap is None else cap),0,-1):
            for tail in partitions(n-k,k):yield (k,)+tail

def intersect(classes,zeros,lo,hi):
    out=set()
    for r,L in classes:
        for z,n in zeros:
            g=gcd(L,n)
            if (z-r)%g:continue
            v=n//g
            k=((z-r)//g*pow(L//g,-1,v))%v if v>1 else 0
            T=L*v;s=(r+L*k)%T
            if s+((lo-s+T-1)//T)*T<=hi:out.add((s,T))
    return sorted(out)

def zero_classes3(p,spec,delta):
    pp=p*p;ppp=pp*p;out=[]
    for r in range(1,p):
        F=sum(c*spec[d][r-1][0] for d,c in delta.items())%ppp
        B=sum(c*spec[d][r-1][1] for d,c in delta.items())%pp
        C=sum(c*spec[d][r-1][2] for d,c in delta.items())%p
        if F%p:continue
        A=F//p
        if B%p:
            t=(-A*pow(B,-1,p))%p
            e=(A+B*t+p*C*(t*(t-1)//2))%pp
            assert e%p==0
            t+=p*((-(e//p)*pow(B,-1,p))%p)
            assert (F+t*p*B+t*(t-1)//2*pp*C)%ppp==0
            mod=pp*(p-1);out.append(((r+t*(p-1))%mod,mod))
        elif A%p:continue
        elif (A//p,B//p,C)==(0,0,0):out.append((r%(p-1),p-1))
        else:
            for t in range(p):
                if (A//p+(B//p)*t+C*(t*(t-1)//2))%p==0:
                    mod=p*(p-1);out.append(((r+t*(p-1))%mod,mod))
    return out



def data3(h,p):
    assert prime(p) and (p-1)%h==0 and EXE is not None
    vals=iter(map(int,subprocess.check_output([str(EXE),str(h),str(p)]).split()))
    assert (next(vals),next(vals))==(h,p)
    out={}
    for d in range(2,h+1):
        if h%d:continue
        assert next(vals)==d
        out[d]=[(next(vals),next(vals),next(vals)) for _ in range(p-1)]
    assert next(vals,None) is None
    return out

def test(h,p):
    mod=p**3;spec=data3(h,p);count=0
    for d,rows in spec.items():
        root=next(z for z in range(2,mod) if pow(z,d,mod)==1 and all(pow(z,e,p)!=1 for e in range(1,d)))
        vals=[pow(root,i,mod) for i in range(d) for _ in range(h//d)];invs=[pow(x,-1,mod) for x in vals]
        bases=Counter()
        for state in product(range(3),repeat=h):
            u=sum(x for x,s in zip(vals,state) if s==0)%mod;v=sum(x for x,s in zip(invs,state) if s==1)%mod
            bases[(u*v)%mod]+=(-1)**state.count(2)
        for m in list(range(3,2*p+5))+[p*(p-1)+1,p*(p-1)+2,2*p*(p-1)+3,1234567]:
            r=(m-1)%(p-1)+1;t=(m-r)//(p-1);F,B,C=rows[r-1]
            expect=sum(c*pow(k,m,mod) for k,c in bases.items())%mod
            assert (F+t*p*B+t*(t-1)//2*p*p*C)%mod==expect,(h,p,d,m,F,B,C,expect)
            count+=1
    return count

def factor(n):
    out=[];p=2
    while p*p<=n:
        if n%p==0:
            a=0
            while n%p==0:n//=p;a+=1
            out.append((p,a))
        p+=1
    if n>1:out.append((n,1))
    return out

def types(h):
    fa=factor(h);ds=[d for d in range(2,h+1) if h%d==0];rows=[]
    for lam in product(*(list(partitions(a)) for p,a in fa)):
        cnt=[]
        for (p,a),v in zip(fa,lam):
            t=[p**sum(min(i,k) for k in v) for i in range(a+1)]
            cnt.append({1:1,**{p**i:t[i]-t[i-1] for i in range(1,a+1)}})
        n={}
        for d in ds:
            x=d;v=1
            for (p,a),c in zip(fa,cnt):
                k=1
                while x%p==0:x//=p;k*=p
                v*=c[k]
            assert x==1;n[d]=v
        assert sum(n.values())==h-1
        rows.append((lam,n))
    return rows

def cutoff(h):
    if h%2==0:return h**3,[]
    if h in (9,25,27,49,81,121):return upper_cutoff(h)
    fa=factor(h)
    js=[p**k for p,a in fa for k in range(1,a//2+1)]
    assert js and min(h//j for j in js)>=13
    M0=10**21*h**4*(1+(h-1).bit_length())**4
    Q=1;rows=[]
    for d in js:
        a,b,n=cert(h,d,M0);Q=max(Q,b);rows.append((h,d,a,b,n))
    K=(8*h*h*Q*Q).bit_length()+2*h+1
    M1=(2*h*h*K+8)//9
    assert M1<=M0
    return M1,rows

def run(h,verbose=False,limit=5000):
    ty=types(h)
    if len(ty)<2:return True,0,[]
    M,rows=cutoff(h);tasks=[]
    for (a,A),(b,B) in combinations(ty,2):
        delta={d:A[d]-B[d] for d in A if A[d]!=B[d]};j=min(delta)
        tasks.append([a,b,delta,j+2,[(0,1)]])
    print('ORDER',h,'cutoff',M,'pairs',len(tasks),flush=True)
    ps=[p for p in range(h+1,limit,h) if prime(p)]
    used=[]
    for p in ps:
        if not any(t[-1] for t in tasks):break
        spec=data3(h,p);used.append(p)
        nz=0
        for t in tasks:
            a,b,delta,lo,classes=t
            if not classes:continue
            z=zero_classes3(p,spec,delta);t[-1]=intersect(classes,z,lo,M-1);nz+=len(t[-1])
            if verbose:print(' ',p,a,b,'remaining',len(t[-1]),flush=True)
        print(' PRIME',p,'remaining classes',nz,flush=True)
        if nz and all(L>M for t in tasks for r,L in t[-1]):
            # Residual isolated integers can be tested by subsequent primes.
            print(' ISOLATED',[(r+((t[3]-r+L-1)//L)*L) for t in tasks for r,L in t[-1]][:30],flush=True)
    ok=all(not t[-1] for t in tasks)
    for a,b,delta,lo,classes in tasks:
        if classes:print('UNCERTIFIED',h,a,b,classes[:20],flush=True)
    print('CERTIFIED' if ok else 'INCOMPLETE',h,'cutoff',M,'pairs',len(tasks),'primes',used,flush=True)
    return ok,len(tasks),used


def verify_small_gaps():
    comparisons=0
    for h in (9,25,27,49,81,121):
        ds=[d for d in range(3,h+1,2) if h%d==0]
        rad={}
        for d in ds:
            q=h//d
            u=I.rat(q)/(2*series(pi/(2*d),'sin'))
            v=u*u
            rad[d]=(v,v-(1 if q==1 else q-1))
        for d,e in combinations(ds,2):
            for a in rad[d]:
                for b in rad[e]:
                    assert max(a.lo-b.hi,b.lo-a.hi)*25>S
                    comparisons+=1
        if h in (9,25,49):
            assert rad[h][1].lo>rad[isqrt(h)][1].hi
    assert comparisons==52
    print('SMALL CROSS GAPS PASS',comparisons,'and three exceptional dominance signs')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--min-order',type=int,default=4)
    parser.add_argument('--max-order',type=int,default=128)
    parser.add_argument('--skip-literal',action='store_true')
    args=parser.parse_args()
    assert 4<=args.min_order<=args.max_order<4999
    verify_small_gaps()
    with tempfile.TemporaryDirectory() as tmp:
        EXE=Path(tmp)/'dense_modular'
        subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra',str(HERE/'dense_modular_agent2.cpp'),'-o',str(EXE)],check=True)
        if not args.skip_literal:
            n=sum(test(h,p) for h,p in [(3,7),(5,11),(7,29),(9,19),(9,37),(9,73)])
            assert n==664
            print('LITERAL3 PASS',n)
        orders=pairs=primes=0
        for h in range(args.min_order,args.max_order+1):
            if len(types(h))>1:
                ok,n,ps=run(h)
                assert ok,('incomplete sieve',h)
                orders+=1;pairs+=n;primes+=len(ps)
        print('ALL PASS',args.min_order,args.max_order,'orders',orders,'pairs',pairs,'order/prime instances',primes)
