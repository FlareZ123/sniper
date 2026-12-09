"""Exact all-length minimizer finite certificates, Agent2. Standard library only."""
from itertools import permutations
from collections import defaultdict
from functools import lru_cache
from math import factorial, comb
from fractions import Fraction as F

def std(a):
    s={v:i for i,v in enumerate(sorted(a))}
    return tuple(s[x] for x in a)
def rot(a):return a[-1:]+a[:-1]
def reps(k):
    for a in permutations(range(k)):
        if a<tuple(k-1-x for x in a):yield a
def mono(k):return tuple(range(1,k))+(0,)
def alt(k):
    h=(k-1)//2
    return tuple(x for j in range(h) for x in (j,h+1+j))+(h,)
def overlap(a,b,d):
    k=len(a)
    if std(a[d:])!=std(b[:-d]):return 0
    ga=[sum(v<x for v in a[d:]) for x in a[:d]]
    gb=[sum(v<x for v in b[:-d]) for x in b[-d:]]
    p=1
    for i in range(k-d+1):
        m,n=ga.count(i),gb.count(i);p*=comb(m+n,m)
    return p
def first(a,b):return overlap(a,a,1)+overlap(b,a,1)-overlap(a,b,1)-overlap(b,b,1)
def extend(pred,start,pat):
    k=len(pat);n=start+k
    pr=list(pred)+[0]*(n-len(pred));q=0
    for j in sorted(range(k),key=pat.__getitem__):
        pr[start+j]|=q;q|=1<<(start+j)
    for i in range(n):
        bit=1<<i
        for j in range(n):
            if pr[j]&bit:pr[j]|=pr[i]
    if any(pr[i]&(1<<i) for i in range(n)):return None
    return tuple(pr)
def le(pr):
    n=len(pr);full=(1<<n)-1
    @lru_cache(None)
    def count(s):
        if s==full:return 1
        z=full^s;tot=0
        while z:
            bit=z&-z;z^=bit;i=bit.bit_length()-1
            if pr[i]&s==pr[i]:tot+=count(s|bit)
        return tot
    return count(0)
def compat(pats):
    k=len(pats[0])
    return [[(l,g) for l in range(2) for g in range(1,k)
             if std(pats[f][g:])==std(pats[l][:-g])] for f in range(2)]
def cluster_dc(a,maxd):
    k=len(a);pats=(a,rot(a));cp=compat(pats)
    states=[defaultdict(int) for _ in range(maxd+1)]
    for f,pat in enumerate(pats):states[0][(extend((),0,pat),f)]=-1
    result=[]
    for d in range(maxd+1):
        c=t=cnt=0
        for (pr,f),wgt in states[d].items():
            if not wgt:continue
            cnt+=1;weight=le(pr)*wgt
            c+=weight*(1 if f==0 else -1);t+=weight
            for l,g in cp[f]:
                if d+g>maxd:continue
                q=extend(pr,d+g,pats[l])
                if q is not None:states[d+g][(q,l)]-=wgt
        result.append((c,t,cnt))
    return result
def reach_upper(a,h):
    k=len(a);pats=(a,rot(a));cp=compat(pats)
    states=[set() for _ in range(h+k-1)]
    for f,pat in enumerate(pats):states[0].add((extend((),0,pat),f))
    for d in range(h):
        for pr,f in states[d]:
            for l,g in cp[f]:
                q=extend(pr,d+g,pats[l])
                if q is not None:states[d+g].add((q,l))
    return sum(F(le(pr),factorial(k+d)) for d in range(h,h+k-1) for pr,l in states[d])
def geom_tail(k,J):
    L=2*k-2;p=F(2,factorial(k));q=(k-1)*p;b,r=divmod(J-k,L)
    assert b>=0
    return factorial(k)*p*p*q**b*(L-r+L*q/(1-q))
def tail_reach(a,J,h):
    k=len(a);L=2*k-2;p=F(2,factorial(k));q=(k-1)*p
    b,r=divmod(J-h-L,L);assert b>=0
    return factorial(k)*reach_upper(a,h)*p*q**b*(L-r+L*q/(1-q))
def ratio_cert(a,maxd,hs=()):
    k=len(a);cs=cluster_dc(a,maxd)
    D=sum(F(c*factorial(k),factorial(k+d)) for d,(c,t,n) in enumerate(cs))
    C=sum(F(t*factorial(k),factorial(k+d)) for d,(c,t,n) in enumerate(cs))
    R=min([geom_tail(k,maxd+1)]+[tail_reach(a,maxd+1,h) for h in hs])
    assert -C-R>0 and D-R>0
    return (D-R)/(-C+R),(D+R)/(-C-R),R,max(x[2] for x in cs)
def overlap_lower(a):
    k=len(a);b=rot(a);H=F(8*(k-1),factorial(k)-2*(k-1))
    return (F(first(a,b),k+1)-sum(F((overlap(a,b,d)+overlap(b,b,d))*factorial(k),factorial(k+d)) for d in range(2,k))-H)/(2+H)
def transfer3(a,N):
    b=rot(a);pats=[[(2,3,1),(1,3,2),(1,2,3)],[(3,2,1),(3,1,2),(2,1,3)]]
    e=[(1,0,0),(0,1,0),(0,0,1)]
    f=[{idx:int(p==b)-int(p==a) for idx,p in zip(e,row) if p in (a,b)} for row in pats]
    def step(f):
        out=[defaultdict(int),defaultdict(int)]
        for o in range(2):
            for interval in range(3):
                if pats[o][interval] in (a,b):continue
                src=[(1,1,0),(1,0,0)][o][interval]
                for (i,j,l),v in f[src].items():
                    if v==0:continue
                    if o==0 and interval==0:inds=((i+x+1,j-x,l) for x in range(j+1))
                    elif o==0 and interval==1:inds=((i-x,x+j+1,l) for x in range(i+1))
                    elif o==0 and interval==2:inds=((x,i-x,j+l+1) for x in range(i+1))
                    elif o==1 and interval==0:inds=((i+j+1,x,l-x) for x in range(l+1))
                    elif o==1 and interval==1:inds=((i,j+x+1,l-x) for x in range(l+1))
                    else:inds=((i,j-x,x+l+1) for x in range(j+1))
                    for idx in inds:out[o][idx]+=v
        return out
    diff=F(0)
    for d in range(1,N-1):
        diff+=F(sum(sum(x.values()) for x in f),factorial(d+2))
        if d<N-2:f=step(f)
    tail=F(2,3)**(N//3)
    return diff-tail,diff+tail

if __name__=='__main__':
    lo,hi=transfer3((1,3,2),48);assert F(75,1000)<lo<hi<F(79,1000)
    lo,hi=transfer3((2,1,3),48);assert F(99,1000)<lo<hi<F(103,1000)
    lo,hi=transfer3((1,2,3),48);assert F(314,1000)<lo<hi<F(318,1000)
    print('k=3 alternating unique up to complement')
    for k,m,hs,u,l in [(4,12,[4,5,6,7],F(129,1000),F(138,1000)),
                        (6,10,[1],F(1,10),F(141,1000))]:
        vals=[(a,ratio_cert(a,m,hs)) for a in reps(k)]
        assert len(vals)==factorial(k)//2
        upper=next(z[1] for a,z in vals if a==mono(k));lower=min(z[0] for a,z in vals if a!=mono(k))
        assert upper<u<l<lower
        print(k,upper,lower)
    for k,m,hs,u,l in [(5,20,[8],F(1052,10000),F(1059,10000)),
                        (7,18,[],F(7675,100000),F(7765,100000))]:
        upper=ratio_cert(mono(k),m,hs)[1];lower=ratio_cert(alt(k),m,hs)[0]
        assert upper<u<l<lower
        rest=[a for a in reps(k) if first(a,rot(a))>=2]
        assert len(rest)==factorial(k)//2-2
        lower2=min(ratio_cert(a,12,[3,4,5])[0] if k==5 else overlap_lower(a) for a in rest)
        assert lower2>(F(169,1000) if k==5 else F(1026,10000))>upper
        print(k,upper,lower,lower2)
    for k in range(3,10):
        c,t,n=cluster_dc(mono(k),k-1)[-1];M=comb(2*k-3,k-2);assert (c,t)==(-M,3*M)
    print('All k=3..7 exact separating certificates PASS; last short profile checked k=3..9.')
