#!/usr/bin/env python3
"""Exact high-support row-5 exclusion. Standard library only, no floats."""
from collections import Counter
from itertools import product
from bisect import bisect_left,bisect_right
from math import prod as iprod
M,A=1089,241
BITS=list(product((0,1),repeat=3))

# Core 0->1->2, tied arms at 0,1,2, singleton maximum at 1,
# singleton light at 0 (row 5 of A62's table).
def terms(y,z,bits):
    w=121-y-z
    ls=[[(0,1)] for _ in range(3)]
    def attach(i,ts):
        ls[i]=[(a+b,c*d) for a,c in ls[i] for b,d in ts]
    for i,(ww,t) in enumerate(zip((121,y,z),bits)):
        attach(i,[(0,1),(-A,-1)] if t else [(0,-1),(-M-ww-A,1)])
    for i,ww in [(1,121),(0,w)]:attach(i,[(0,1),(-M-ww,-1)])
    result=Counter()
    for vals in product(*ls):
        ms,cs=zip(*vals);e=sum(ms);c=iprod(cs)
        es=[2*M-1+ms[0],2*M-1+ms[1],-1+ms[2]]
        ds=[es[0],es[0]+es[1],sum(es)]
        assert all(ds)
        for d in ds:
            if d<0:e-=d;c=-c
        result[e,tuple(sorted(map(abs,ds)))]+=c
    return {k:v for k,v in result.items() if v}

def val_unit(ts,N=1089):
    v=min(e for e,ds in ts);q=0;mask=(1<<N)-1
    for (e,ds),c in ts.items():
        if c%2==0 or e-v>=N:continue
        r=1<<(e-v)
        for d in ds:
            while d<N:r=(r^(r<<d))&mask;d*=2
        q^=r
    assert q
    d=(q&-q).bit_length()-1
    return v+d,q>>d,N-d

def fmul(a,b,N):
    p=0;mask=(1<<N)-1;b&=mask
    while b:
        t=b&-b;p^=a<<(t.bit_length()-1);b^=t
    return p&mask

def fdiv(n,d,N):
    mask=(1<<N)-1;n&=mask;d&=mask;assert d&1
    while d!=1:n=fmul(n,d,N);d=fmul(d,d,N)
    return n

def fprod(es,N):
    q=1;mask=(1<<N)-1
    for e in es:q=(q^(q<<e))&mask
    return q

def decode(v,N):
    out=[];mask=(1<<N)-1;v&=mask;assert v&1
    while v!=1:
        d=v^1;e=(d&-d).bit_length()-1;out.append(e)
        while e<N:v=(v^(v<<e))&mask;e*=2
    return out

# Outward-rounded scaled integer real intervals.
P=1<<80;ONE=(P,P);ZERO=(0,0)
def mul(a,b):
    c=[x*y for x in a for y in b];return min(c)//P,-(-max(c)//P)
def div(a,b):
    assert b[0]*b[1]>0
    return min(x*P//y for x in a for y in b),max(-(-x*P//y) for x in a for y in b)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def scale(a,c):return tuple(sorted([x*c for x in a]))
def sub(a,b):return add(a,scale(b,-1))
def absmax(a):return max(abs(a[0]),abs(a[1]))
def up(*a):return -(-iprod(a)//P**(len(a)-1))
lo=P;hi=2*P;target=2*P**M
while hi-lo>1:
    m=(lo+hi)//2
    if m**M<target:lo=m
    else:hi=m
assert lo**M<target<hi**M
R=(lo,hi);pw={0:ONE}
for i in range(1,10001):pw[i]=mul(pw[i-1],R);pw[-i]=div(ONE,pw[i])
inv={i:div(ONE,sub(ONE,pw[i])) for i in range(1,10001)}
def coeff(ts):
    r=ZERO
    for (e,ds),c in ts.items():
        a=pw[e]
        for d in ds:a=mul(a,inv[d])
        r=add(r,scale(a,c))
    return r

def factors(w):
    b=div(sub(pw[M+w+A],ONE),sub(pw[A],ONE))
    rs=[None]+[div(sub(ONE,pw[-s-w]),sub(pw[M-s],ONE)) for s in range(1,A)]
    assert all(0<a<=b<P for a,b in rs[1:])
    assert all(rs[i][1]<rs[i+1][0] for i in range(1,A-1))
    return b,rs
FACT={w:factors(w) for w in range(1,122)}
OTH=[s for s in range(1,A) if s!=121]
X,rx=FACT[121]
for s in range(A-7,A):X=mul(X,rx[s])
TX=X[1];XI=(-TX,TX)
def armval(w,S):
    a,rs=FACT[w]
    for s in S:a=mul(a,rs[s])
    return scale(a,(-1)**len(S))

def count_ranges(w,k):
    # k<=7 exact, k=8 even >=8, k=9 odd >=9. Shifted mass p=L-w.
    a,rs=FACT[w];fixed=mul(a,rs[121]);low=high=fixed
    small=OTH[:k-1];large=OTH[-(k-1):] if k>1 else []
    for s in small:low=mul(low,rs[s])
    for s in large:high=mul(high,rs[s])
    lmin=121+sum(small)+(k-1)*w;lmax=121+sum(large)+(k-1)*w
    if k>=8:
        low=ZERO;K=240 if k==8 else 239
        lmax=121+sum(OTH[-(K-1):])+(K-1)*w
    return scale((low[0],high[1]),(-1)**k),(lmin,lmax)
CR={(w,k):count_ranges(w,k) for w in range(1,120) for k in range(1,10)}

def cases(p,q):
    out=[]
    if max(p[0],q[0])<=min(p[1],q[1],1088):out.append('BC')
    if q[0]<=1089<=q[1] and p[1]>=1090:out.append('BD')
    if p[0]<=1089<=p[1] and q[1]>=1090:out.append('CD')
    return out

def corners(cs,Y,Z):
    lo=None;hi=None
    for a,b in product(Y,Z):
        y=(a,a);z=(b,b)
        n=add(add(cs[0],mul(cs[1],z)),mul(y,add(cs[2],mul(cs[3],z))))
        d=add(add(cs[4],mul(cs[5],z)),mul(y,add(cs[6],mul(cs[7],z))))
        r=up(absmax(d),TX)
        lo=n[0]-r if lo is None else min(lo,n[0]-r)
        hi=n[1]+r if hi is None else max(hi,n[1]+r)
    return lo,hi

def contains0(a):return a[0]<=0<=a[1]

def short_shapes(w,k,cs,side,u,l):
    if side:cs=[cs[i] for i in (0,2,1,3,4,6,5,7)]
    a=list(map(absmax,cs));bo=absmax(CR[u,l][0]);bw=absmax(CR[w,k][0])
    E=up(bo,a[1])+up(bo,a[3],bw)+up(TX,a[4])+up(TX,a[6],bw)+up(TX,bo,a[5])+up(TX,bo,a[7],bw)
    b=scale(cs[2],(-1)**k);c=cs[0]
    if contains0(b):lo,hi=0,bw
    else:lo,hi=div((-E-c[1],E-c[0]),b)
    lo=max(0,lo)
    if hi<lo:return
    a,rs=FACT[w];fixed=mul(a,rs[121]);low=[rs[s][0] for s in OTH];high=[rs[s][1] for s in OTH]
    if k==1:
        if fixed[0]<=hi and fixed[1]>=lo:yield (121,)
    elif k==2:
        l,h=div((lo,hi),fixed)
        for i in range(bisect_left(high,l),bisect_right(low,h)):yield (121,OTH[i])
    else:
        assert k==3
        for i,s in enumerate(OTH):
            l,h=div((lo,hi),mul(fixed,rs[s]))
            for j in range(bisect_left(high,l,i+1),bisect_right(low,h,i+1)):yield (121,s,OTH[j])

def decode_other(y,z,side,S,vs):
    w,u=(y,z) if not side else (z,y);p=sum(s+w for s in S)-w
    assert p<1089
    n=u+A;assert 875+363-y-z-p>=n
    us=[v[1] for v in vs];assert all(v[2]>=n for v in vs)
    ib,ic=(6,5) if not side else (5,6)
    H=1^(1<<A);mask=(1<<n)-1;Pw=fprod([s+w for s in S],n)
    gn=121-y-z+p;gd=1089-p;assert gn>0 and gd>0
    num=fmul(us[ib],Pw,n)^((fmul(us[4],H,n)<<gn)&mask)
    den=fmul(us[ic],H,n)^((fmul(us[7],Pw,n)<<gd)&mask)
    es=decode(fdiv(fmul(H,num,n),den,n),n)
    if any(e<=u or e>u+240 for e in es):return 'low',None
    if u+121 not in es:return 'missing',None
    L=p+u
    if sum(es)>L:return 'overmass',None
    if sum(es)<L:return 'mass',None
    return 'decoded',tuple(e-u for e in es)

def value(vs,y,z,S,T,i,N=848):
    # F_i*H^2, modulo the smallest aligned normalized precision.
    Ly=sum(y+s for s in S);Lz=sum(z+t for t in T);H=1^(1<<A)
    Py=fprod([y+s for s in S],N);Pz=fprod([z+t for t in T],N);arr=[]
    for j,k in product((0,1),repeat=2):
        c=vs[4*i+2*j+k];v=c[0]-j*Ly-k*Lz
        q=fmul(fmul(c[1],Py if j else H,N),Pz if k else H,N)
        arr.append((v,q,c[2]))
    v=min(a[0] for a in arr);n=min([N]+[a[2]+a[0]-v for a in arr]);q=0
    for u,r,m in arr:q^=r<<(u-v)
    q&=(1<<n)-1;assert q
    return v+(q&-q).bit_length()-1

def main():
    ct=Counter();classes=Counter();maxX=-10**9;npairs=0
    for y in range(1,120):
        for z in range(1,121-y):
            ts=[terms(y,z,b) for b in BITS];cs=[coeff(t) for t in ts];vs=[val_unit(t) for t in ts]
            assert [v[0] for v in vs]==[-4111-y-z,-4232-y,-4232-z,-3869,-4111-y-z,-4232+z,-4232+y,-3143+y+z]
            npairs+=1
            for k,l in product(range(1,10),repeat=2):
                yi,p=CR[y,k];zi,q=CR[z,l];vc=cases(p,q)
                if not vc or not contains0(corners(cs,yi,zi)):continue
                classes[k,l]+=1
                assert vc==['BC'] and min(k,l)<=3,(y,z,k,l,vc)
                side=int(k>l);w,u,kk,ll=(y,z,k,l) if not side else (z,y,l,k)
                for S in short_shapes(w,kk,cs,side,u,ll):
                    p=sum(s+w for s in S)-w
                    if not CR[u,ll][1][0]<=p<=CR[u,ll][1][1]:ct['mass_range']+=1;continue
                    a=armval(w,S);b=CR[u,ll][0]
                    if not contains0(corners(cs,a,b) if not side else corners(cs,b,a)):ct['real']+=1;continue
                    ct['decode_total']+=1
                    why,T=decode_other(y,z,side,S,vs)
                    if why!='decoded':ct[why]+=1;continue
                    if len(T)!=ll:ct['count']+=1;continue
                    b=armval(u,T)
                    if not contains0(corners(cs,a,b) if not side else corners(cs,b,a)):ct['decoded_real']+=1;continue
                    if side:S,T=T,S
                    X=value(vs,y,z,S,T,1)-value(vs,y,z,S,T,0)
                    assert X<875,(y,z,S,T,X)
                    maxX=max(maxX,X);ct['Xsmall']+=1
    assert npairs==7140
    assert classes==Counter({(3,2):484,(2,2):326,(2,3):9,(4,2):7,(3,4):1}),classes
    assert ct==Counter({'decode_total':52385,'mass_range':38850,'real':12649,'decoded_real':32923,'mass':8127,'overmass':6590,'count':4336,'missing':361,'Xsmall':48}),ct
    print('PASS:',npairs,'weight pairs; classes',dict(classes),'; filters',dict(ct),'; largest forced X',maxX)
if __name__=='__main__':main()
