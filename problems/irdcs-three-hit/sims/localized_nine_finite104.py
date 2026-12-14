#!/usr/bin/env python3
"""Exact localized-A phase arrangement and finite quadrature replay (stdlib only).
Adapted by Agent104 from Agent82 direct_nine_finite82.py. No optimizer required.
"""
from fractions import Fraction as F
import json, argparse
from pathlib import Path
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('certificate', nargs='?', default=str(Path(__file__).with_name('localized_nine_dual720104.json')))
args=parser.parse_args()
D=json.loads(Path(args.certificate).read_text())
assert D.get('objective')=='localized-nine-A'
assert type(D['N']) is int and D['N']>0 and D['N']%90==0
assert type(D['scale']) is int and D['scale']>0
assert len(D['W'])==D['N']//2+1
assert len(D['F'])==D['N']//3-D['N']//10+2
assert all(type(x) is int for x in D['W']+D['F']) and min(D['F'])>=0
N=D['N'];S=D['scale'];w=D['W'];fp=D['F'];w=w+w[-2::-1]
A=fp[:N//9-N//10+1];B=fp[len(A):]
def num_value(vals,j0,a,q):
    j,r=divmod(a,q); z=j-j0
    assert 0<=z<len(vals) and (r==0 or z+1<len(vals)), (j0,a,q)
    return (q-r)*vals[z]+(r*vals[z+1] if r else 0)
def phase(k,a,b,q):
    return 0<=b<=a and b+k*a>=N*q and b+(k-1)*a<=N*q
def excess(k,a,b,q,side):
    num=sum(num_value(w,0,b+j*a,q) for j in range(k))
    p=num_value(A,N//10,a,q) if side=='A' else num_value(B,N//9,a,q)
    return num-p-(S*q if k==9 and side=='A' else 0)
def interval(j,m,k):
    lo=F(N,k+1);hi=F(N,k-1)
    for c,d in [(j,m),(-j-1,-m),(-(k-j),m-N),(k-1-j,N-m)]:
        if c>0:hi=min(hi,F(d,c))
        elif c<0:lo=max(lo,F(d,c))
        elif d<0:return None
    return (lo,hi) if lo<=hi else None
receipts=[]
for k in range(4,10):
    ls=[]
    for j in range(k):
        for m in range(N+1):
            it=interval(j,m,k)
            if it is not None:ls.append((j,m,*it))
    for j,m in [(-1,0),(k,N)]:
        it=interval(j,m,k)
        if it:ls.append((j,m,*it))
    checked=set()
    for i,(j,m,lo,hi) in enumerate(ls):
        for h,z,lo2,hi2 in ls[i+1:]:
            if j==h:continue
            t=F(z-m,h-j)
            if max(lo,lo2)<=t<=min(hi,hi2):
                checked.add((t.numerator,(m*t.denominator-j*t.numerator),t.denominator))
        for t in range((lo.numerator+lo.denominator-1)//lo.denominator,hi.numerator//hi.denominator+1):
            checked.add((t,m-j*t,1))
    worst=-10**20
    for a,b,q in checked:
        assert phase(k,a,b,q)
        if a*9<N*q: sides=['A']
        elif a*9>N*q:sides=['B']
        else:sides=['A','B'] if k==9 else ['B']
        for side in sides:
            assert k==9 or side=='B'
            e=excess(k,a,b,q,side)
            assert e<=0,(k,a,b,q,side,e)
            worst=max(worst,F(e,q))
    receipts.append((k,len(ls),len(checked),str(worst)))
def finite(n):
    wm=sum(num_value(w,0,N*(2*i-1),2*n) for i in range(1,n+1))
    fm=0
    for d in range(n//10+1,(n+2)//3):
        if 3*d>=n:continue
        if 9*d<=n:fm+=num_value(A,N//10,N*d,n)
        else:fm+=num_value(B,N//9,N*d,n)
    return F(wm-2*fm,2*n*S)

def integral(v):
    return F(2*sum(v)-v[0]-v[-1],2*N*S)
gap=integral(w)-integral(A)-integral(B)
def ph(x):return x*(1-x)
def price_coeff(v,j0,r):
    a=F((r*j0)%N,N);b=F((r*(j0+len(v)-1))%N,N)
    u=1-a;z=b if b else F(1)
    beta=F(v[0],S)*(F(1,2)-u)+F(v[-1],S)*(F(1,2)-z)
    gamma=F(N,2*S)*((v[1]-v[0])*ph(a)-(v[-1]-v[-2])*ph(b)+sum((v[j+1]-2*v[j]+v[j-1])*ph(F((r*(j0+j))%N,N)) for j in range(1,len(v)-1)))
    return beta,gamma
def coefficients(r):
    gw=-sum((w[j+1]-2*w[j]+w[j-1])*(N*((2*r*j+N)//(2*N))-r*j)**2 for j in range(1,N))/(F(2*N*S))
    ba,ca=price_coeff(A,N//10,r);bb,cb=price_coeff(B,N//9,r)
    join=F(A[-1],S) if r%9==0 else F(0)
    return -(ba+bb+join),gw-ca-cb
params=[coefficients(r) for r in range(N)]
def closed(n):
    b,c=params[n%N];return gap*n+b+c/n

samples=list(range(20,1000))+[1440,1600,1800,2000,3000,10000,100001]
for n in samples:assert closed(n)==finite(n),(n,closed(n),finite(n))
cmax=max(abs(c) for b,c in params)
monotoneN=1
while gap*monotoneN**2<=cmax:monotoneN+=1
thresholds=[]
for j in range(10):
    last=max([n for n in range(1,monotoneN) if closed(n)<=j],default=0)
    for r in range(N):
        lo=max(0,(monotoneN-r+N-1)//N)
        if closed(r+N*lo)>j:continue
        hi=max(lo+1,100)
        while closed(r+N*hi)<=j:hi*=2
        while lo+1<hi:
            m=(lo+hi)//2
            if closed(r+N*m)<=j:lo=m
            else:hi=m
        last=max(last,r+N*lo)
    assert all(closed(n)>j for n in range(last+1,last+N+1))
    assert last>0 and closed(last)<=j
    thresholds.append([j+1,last+1,str(closed(last))])

# The constant A-price floor can be transferred into the charged A-cost.
lam=F(min(A),S)
assert A==[23882]+[3]*8 and N==720 and S==1000000
def normalized(n):
    available=n//9-n//10
    return (closed(n)+lam*available)/(1+lam)
gap_normalized=(gap+lam*F(1,90))/(1+lam)
# A-only weighted cost gives the minimum-modulus tail consequence.
gap_without_A_price=integral(w)-integral(B)
min_modulus_limit=F(1,9)-gap_without_A_price/(1+lam)
assert gap==F(148837,96000000)
assert gap_normalized==F(248067,160000480)
assert min_modulus_limit==F(78871999,720002160)
assert closed(2000)==F(84260793,25000000)
assert closed(10000)==F(248088503,15625000)
assert normalized(2000)==F(84262443,25000075)
assert normalized(10000)==F(1984749649,125000375)
assert [x[1] for x in thresholds]==[225,873,1530,2169,2808,3456,4095,4743,5400,6039]
assert monotoneN==65
assert min(b for b,c in params)==-F(33431407,90000000)
assert min(c for b,c in params)==-F(2355561667,360000000)
assert max(c for b,c in params)==F(53164337,10000000)
print(json.dumps({'objective':'localized-nine-A',
                  'phase_arrangement_replay':receipts,'period':N,'gap':str(gap),
                  'normalized_gap':str(gap_normalized),
                  'beta_min':str(min(b for b,c in params)),
                  'gamma_min':str(min(c for b,c in params)),
                  'gamma_max':str(max(c for b,c in params)),
                  'finite':[(n,str(closed(n)),str(normalized(n))) for n in [1440,1800,1917,2000,3000,10000]],
                  'thresholds':thresholds,'direct_quadrature_checks':len(samples),
                  'monotone_from':monotoneN,
                  'min_modulus_limit':str(min_modulus_limit),
                  'denominators':sorted({x.denominator for bc in params for x in bc})}))
