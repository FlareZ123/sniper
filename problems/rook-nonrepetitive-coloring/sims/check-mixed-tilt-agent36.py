"""Exact rational certificate for the heterogeneous two-tilt marker bound.
Python standard library only. Run with assertions enabled.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product

ORDER=[(9,1),(8,1),(9,2),(8,2),(9,3),(8,3),(9,4),(9,5),(8,4),(8,5),(9,6)]
ROOTS=[17149,16026,16001,13582,11661,10604,9746,9462,8402,7165,5105]
a=[F(x,10000) for x in ROOTS]
assert all(a[i]>a[i+1]>0 for i in range(len(a)-1))
q=[[x**power for x in a] for power in (3,5)]
f=[[1+1/x for x in Q] for Q in q]
v=[[1+x for x in Q] for Q in q]
alpha=F(2467,5000);delta=F(937,2000)
pi={8:F(7,10),9:F(3,10)}
m={8:5,9:6}
P={b:F(1,2**b) for b in m}
U={b:F(1,2**m[b])-m[b]*P[b] for b in m}
A={b:1-(1-F(1,2**m[b]))/2 for b in m}
I={b:1+m[b]*P[b] for b in m}
for b in m:
    marks={2**b-2**(b-m[b])+j-1:j for j in range(1,m[b]+1)}
    wm={j:w for w,j in marks.items()}
    counts=[0]*(m[b]+1);exceptions=[];neutral=0
    for z in range(2**b):
        if z in marks:continue
        j=next((j for j in range(1,m[b]+1) if not z&(1<<(b-j))),None)
        if j is None:neutral+=1;continue
        counts[j]+=1;g=z^wm[j]
        assert g.bit_length()==b-j+1 and not z&(1<<(b-j))
        if g in marks:assert j==1;exceptions.append(z)
    assert counts[1:]==[2**(b-j) for j in range(1,m[b]+1)]
    assert neutral==2**b*U[b]
    assert len(exceptions)==m[b] and set(exceptions)=={wm[1]^w for w in marks}

Q=10**14;N=18
def down(x):return F(x.numerator*Q//x.denominator,Q)
def up(x):return -down(-x)

def log_unit(x):
    assert 1<=x<=2
    y=(x-1)/(x+1);y2=y*y;t=y;s=F(0)
    for i in range(N):
        s+=2*t/(2*i+1);t*=y2
    return s,s+2*t/((2*N+1)*(1-y2))

l2lo,l2hi=log_unit(F(2))
l2lo=down(l2lo);l2hi=up(l2hi)

@lru_cache(None)
def logb(x):
    x=F(x);assert x>0;k=0
    while x>=2:x/=2;k+=1
    while x<1:x*=2;k-=1
    lo,hi=log_unit(x)
    if k>=0:lo+=k*l2lo;hi+=k*l2hi
    else:lo+=k*l2hi;hi+=k*l2lo
    return down(lo),up(hi)

def loghi(x):return logb(F(x))[1]

def exp_positive(x):
    assert x>=0;k=0
    while x>F(1,2):x/=2;k+=1
    s=t=F(1)
    for i in range(1,N+1):t=t*x/i;s+=t
    nxt=t*x/(N+1)
    lo=down(s);hi=up(s+nxt/(1-x/(N+2)))
    for _ in range(k):lo=down(lo*lo);hi=up(hi*hi)
    return lo,hi

@lru_cache(None)
def exp_upper(x):
    if x>=0:return exp_positive(x)[1]
    return up(1/exp_positive(-x)[0])

assert (alpha+delta)*l2hi+sum(pi[b]*loghi(A[b]) for b in m)<0
assert -(alpha-delta)*l2lo+sum(pi[b]*loghi(I[b]) for b in m)<0

# Exponents are divided by 100000.
s0=[214228,209168,209081,198518]
s1=[91258,82425,56799,37672,20410]
joint=[
[(137517,31731),(136110,30520),(136067,30520),(129310,31060),(108690,42427),(57683,73769)],
[(108546,49118),(106636,48327),(106581,48336),(97592,50423),(74218,63279),(32754,88587)],
[(89289,59939),(87329,59152),(87273,59160),(78334,60935),(57632,71120),(28276,87217)],
[(83639,63054),(81699,62243),(81645,62249),(72883,63812),(53228,73013),(26962,86667)],
[(65326,73076),(63554,72122),(63505,72123),(55732,72741),(39870,78522),(22005,85368)],
[(48722,81593),(47245,80353),(47204,80346),(40923,79473),(29247,81099),(18234,81409)],
[(29586,91021),(28589,89331),(28561,89311),(24469,86273),(17649,82689),(12557,76112)],
]

@lru_cache(None)
def check(j,k,snum,tnum):
    ss=[F(snum,100000),F(tnum,100000)];jj=[j,k]
    assert all(s>=0 for s in ss)
    assert sum(ss[h]*loghi(f[h][jj[h]]) for h in range(2))<l2lo
    B={}
    for b in m:
        B[b]=U[b]
        for i,(bb,pivot) in enumerate(ORDER):
            if bb!=b:continue
            ell=sum(ss[h]*loghi(v[h][i]) for h in range(2))
            B[b]+=P[b]*exp_upper(ell)
            ell=sum(ss[h]*loghi(min(F(1),f[h][i]/f[h][jj[h]])) for h in range(2))
            B[b]+=F(1,2**pivot)*exp_upper(ell)
    margin=alpha*sum(ss[h]*loghi(f[h][jj[h]]/2) for h in range(2))+sum(pi[b]*loghi(B[b]) for b in m)+delta*l2hi
    assert margin<0,(j,k,snum,tnum,margin)
    return margin

margins=[]
for j,k in product(range(11),repeat=2):
    s,t=(s0[j],0) if j<4 else (0,s1[k-6]) if k>=6 else joint[j-4][k]
    margins.append(check(j,k,s,t))
print('PASS: all 121 two-tilt cutoff pairs, both block dictionaries, all-retain and injectivity moments')
print('largest certified log margin:',max(margins),'(~',float(max(margins)),')')
print('saving',10*delta/83,'common exponent',2-10*delta/83)

# Independent reconstruction of the Director's single-tilt certificate.
qs=[F(5),F(7,2),F(4,3),F(43,40),F(21,20)]
fs=[1+1/q for q in qs];vs=[1+q for q in qs]
al=F(21,40);de=F(3,7);ss=[F(9,5),F(7,4),F(6,5),F(21,20),F(103,100)]
p=F(1,256);u=F(3,256);ees=[F(1,2**j) for j in range(1,6)]
C=u+sum(ees)+p*sum(v*v for v in vs)
assert C==F(4625317,3686400)
assert (al+de)*l2hi+loghi(F(33,64))<0
assert -(al-de)*l2lo+loghi(1+5*p)<0
assert -(2*al-de)*l2lo+loghi(C)<0
for j,s in enumerate(ss):
    assert s*loghi(fs[j])<l2lo
    B=u+p*sum(exp_upper(s*loghi(v)) for v in vs)+sum(e*exp_upper(s*loghi(min(F(1),f/fs[j]))) for e,f in zip(ees,fs))
    assert al*s*loghi(fs[j]/2)+loghi(B)+de*l2hi<0
print('PASS: independent Director 109/56 certificate')
