# Exact support-conditioned two-link obstruction, Agent 105, 2026-12-10.
# Run with Python 3 and a C++17 compiler; uses the preceding support-shadow replay.
from runpy import run_path
from pathlib import Path
from itertools import product
from math import comb
from functools import lru_cache
from collections import defaultdict
from fractions import Fraction
HERE=Path(__file__).resolve().parent
p=HERE/'golden_alpha6_support_shadow_agent105.py';q=run_path(str(p));L,C,EXT,P,M,T,EC=(q[k]for k in ('L','C','EXT','P','M','T','EC'));lower,mincost,lower_hull=(q[k]for k in ('lower','mincost','lower_hull'));MAX=969
@lru_cache(None)
def caps(mask):
    out=[0]*7;out[0]=1
    for a,b in product(range(8),repeat=2):
        e=sum(1 for i in range(3)for j in range(3)if a>>i&1 and b>>j&1 and (i==0 or j==0 or not(mask>>(2*(i-1)+j-1)&1)))
        size=a.bit_count()+b.bit_count();w=2 if e else int(size>0)
        for c in product(range(4),repeat=4):
            v=w+sum(x>0 for x in c);z=[1,size,e,0,0,0,0]
            for x in c:
                for j in range(6,0,-1):z[j]+=x*z[j-1]
            for r in range(v,7):out[r]=max(out[r],z[r])
    return out
@lru_cache(None)
def defects(mask):
    aa=[sum(mask>>(2*i+j)&1 for j in range(2))for i in range(2)];bb=[sum(mask>>(2*i+j)&1 for i in range(2))for j in range(2)];edges=sum(aa[i]>0 and bb[j]>0 and not(mask>>(2*i+j)&1)for i in range(2)for j in range(2));return aa+bb,edges
from tempfile import TemporaryDirectory
from subprocess import check_call, check_output
with TemporaryDirectory() as tmp:
    exe=Path(tmp)/'pair-exact'
    check_call(['g++','-O3','-std=c++17',str(HERE/'golden_alpha6_two_link_exact_agent105.cpp'),'-o',str(exe)])
    raw=check_output([str(exe)],text=True)
EXACT={int(l.split()[0]):list(map(int,l.split()[1:])) for l in raw.splitlines()}
assert set(EXACT)==set(range(730,970)) and all(len(row)==292 for row in EXACT.values())
@lru_cache(None)
def pair_impossible(b,n,m,dmin):
    k=m-18
    if k<1:return False
    if k==2:return EXACT[b][min(dmin,291)]>n
    for mask in range(16):
        h=mask.bit_count();t=b-729+81*h;qq=n-1458+108*h
        if t<dmin or qq<0 or k*dmin>6*t:continue
        ca=caps(mask)
        impossible=False
        for s in range(1,min(k,7)+1):
            upper=sum(comb(k-s,j)*ca[6-s-j]for j in range(min(k-s,6-s)+1)) if s<=6 else 0
            if s*dmin-(s-1)*t>upper:impossible=True;break
        if impossible:continue
        miss,edges=defects(mask)
        req=sum(max(0,dmin-81*(3-hh))for hh in miss if hh)
        double=edges*sum(comb(k,j)*3**(4-j)for j in range(1,min(k,4)+1))
        if req>t+double:continue
        # old Q18 extension table remains available in the no-defect case.
        if h==0 and k<=3 and EXT[k,t]>qq:continue
        return False
    return True
print('pair profile caps ready',flush=True)

# Conditional deletion/link tables reconstructed from the certified E arrays.
U={};D={}
for (r,b),e in EC.items():
    U[r,b]=[min(e[:i+1])for i in range(43)]
    D[r,b]=[min(e[j]+(i-j+r-2)//(r-1)for j in range(i+1))for i in range(43)]

def turan(r,m):
    q,s=divmod(m,r);return q**(r-s)*(q+1)**s

def cond_allowed(b,n,m):
    out={};den=turan(5,m-2)
    for d in range(max(1,b-turan(6,m-1)),b+1):
        rem=b-d;miss=(rem+den-1)//den
        if m-1-miss<0:continue
        lo=max(L[5][d],U[5,d][m-1-miss]);hi=n-max(L[6][rem],d,D[6,rem][m-1])
        if lo>hi:continue
        cutF=n-T[6][rem]if rem>=729 else n+1;cutR=T[5][d]if 243<=d<=269 else -1
        for forced in (False,True):
            f0,f1=(max(lo,cutF),min(hi,n-1458-(d-q['products'][d])))if forced else (lo,min(hi,cutF-1))
            if f0>f1:continue
            for regular in (False,True):
                p0,p1=(f0,min(f1,cutR))if regular else (max(f0,cutR+1),f1)
                if p0<=p1:out[d,regular,forced]=p0
    return out

def exclude(b,n):
    a=q['allowed'](b,n)
    if not a:return 'no local'
    mmin=M[6][b];dmin=min(d for d,r,f in a)
    mmax=6*b//dmin
    if mmax<mmin:return 'support'
    if mmax>42:return None
    for m in range(mmin,mmax+1):
        if EC[6,b][m]>n:continue
        a=cond_allowed(b,n,m)
        if not a:continue
        dmin=min(d for d,r,f in a)
        if m*dmin>6*b:continue
        no_core=q['core_impossible'](b,n,m,dmin)
        if no_core:
            a={k:p for k,p in a.items()if not k[2]}
            if not a:continue
        aa={}
        for (d,r,f),p in a.items():aa[d,r]=min(p,aa.get((d,r),10**9))
        a=aa;dmin=min(d for d,r in a)
        if m*dmin>6*b:continue
        h0=lower({d:p for (d,r),p in a.items()if not r});h1=lower({d:p for (d,r),p in a.items()if r})
        pair_no=pair_impossible(b,n,m,dmin)
        for k in range(m+1):
            R=m-k
            if R and not h1:continue
            if k and not h0:continue
            low=max(R*h1[0][0]if R else 0,6*b-k*h0[-1][0]if k else 6*b)
            high=min(R*h1[-1][0]if R else 0,6*b-k*h0[0][0]if k else 6*b)
            if low>high:continue
            probes={low,high}|{R*x for x,y in h1 if low<=R*x<=high}|{6*b-k*x for x,y in h0 if low<=6*b-k*x<=high}
            best=min(mincost(h1,R,s)+mincost(h0,k,6*b-s)for s in probes)
            if best>5*n:continue
            if (k<=14 or 243*R>b) and pair_no:continue
            if k>=12:return None
            if not no_core and (m>21 or EXT[m-18,b-729]<=n-1458):return None
    return 'two-link'
old=L[6][:];stats=defaultdict(int)
for b in range(730,970):
    n=L[6][b]
    while n<=1862 and n<=old[b]+100:
        why=exclude(b,n)
        if why is None:break
        stats[why]+=1;n+=1
    L[6][b]=n
print('pair stats',dict(stats),flush=True)
assert q['report']()==(1755,[891],942)
a=q['allowed'](891,1755)
assert 6*891//min(d for d,r,f in a)<=42
assert [m for m in range(19,43) if EC[6,891][m]<=1755]==[19]
print('At order 1755: c6=891, exactly 19 high-support vertices.')
