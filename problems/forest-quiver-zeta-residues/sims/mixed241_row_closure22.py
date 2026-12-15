#!/usr/bin/env python3
"""Exact high-support mixed-241 transfer and light-arm decoder. No floats."""
from collections import Counter
from itertools import product
from bisect import bisect_left,bisect_right
from math import prod as iprod
M,A=1089,241
BITS=list(product((0,1),repeat=3))

# (edges, zero-light attachment, untied-light attachment), x=0,y=1,z=2
ROWS=[(((0,1),(0,2)),1,2),(((0,1),(0,2)),2,1),(((1,0),(0,2)),0,2),(((1,0),(0,2)),2,0),(((0,1),(1,2)),0,2),(((0,1),(1,2)),2,0),(((0,2),(1,2)),0,2),(((0,2),(1,2)),2,0)]
def terms(row,y,z,bits):
    edges,a,b=ROWS[row];w=121-y-z
    ls=[[(0,1)] for _ in range(3)]
    def attach(i,ts):
        ls[i]=[(a+b,c*d) for a,c in ls[i] for b,d in ts]
    for i,ww,t in zip((0,1,a),(121,y,z),bits):
        attach(i,[(0,1),(-A,-1)] if t else [(0,-1),(-M-ww-A,1)])
    for i,ww in [(1,121),(b,w)]:attach(i,[(0,1),(-M-ww,-1)])
    out=[sum(i==u for u,v in edges)+sum(i==j for j in (0,1,a,1,b)) for i in range(3)]
    assert out==[3,3,1],(row,out)
    result=Counter()
    for vals in product(*ls):
        ms,cs=zip(*vals);e=sum(ms);c=iprod(cs)
        es=[M*(d-1)-1+m for d,m in zip(out,ms)]
        x,y1,z1=es; total=sum(es)
        if row in (0,1):
            kernels=[(0,(x,x+y1,total)),(x+z1,(x,x+z1,total))]
        elif row in (2,3):kernels=[(0,(y1,y1+x,total))]
        elif row in (4,5):kernels=[(0,(x,x+y1,total))]
        else:kernels=[(0,(x,y1,total))]
        for extra,ds in kernels:
            assert all(ds),(row,y,z,bits,es,ds)
            ee=e+extra;cc=c
            for d in ds:
                if d<0:ee-=d;cc=-cc
            result[ee,tuple(sorted(map(abs,ds)))]+=cc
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

def cases(row,y,p,q):
    h=363+y if row in (2,3,6) else 0
    a,b=p;c,d=q
    out=[]
    if max(a,c-h)<=min(b,d-h,1088-h):out.append('BC')
    if c<=1089<=d and b>1089-h:out.append('BD')
    if a<=1089-h<=b and d>1089:out.append('CD')
    return out

def expected(row,y,z):
    common=[-4111-y-z,-4232-y,-4232-z,-3868,-4111-y-z,-4232+z,-4232+y,-3143+y+z]
    if row==0:return common
    if row in (1,4):return [-3991-y,-4232-y,-4112+y+z,-4353+y+z,*common[4:]]
    if row in (2,3):return [-4111-y-z,-4232+z,-4232-z,-4353+y+z,-4111,-3869+y+z,-4232+y,-3143+y+z]
    if row==6:return [-3991+z,-4232+z,-4112+y+z,-4353+y+z,-4111,-3869+y+z,-4232+y,-3143+y+z]
    assert False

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

def value(vs,y,z,S,T,i,N=848):
    # F_i*H^2, modulo the smallest aligned normalized precision.
    Ly=sum(y+s for s in S);Lz=sum(z+t for t in T);H=1^(1<<A)
    Py=fprod([y+s for s in S],N);Pz=fprod([z+t for t in T],N);arr=[]
    for j,k in product((0,1),repeat=2):
        c=vs[4*i+2*j+k];v=c[0]-j*Ly-k*Lz
        q=fmul(fmul(c[1],Py if j else H,N),Pz if k else H,N)
        arr.append((v,q,c[2]))
    v=min(a[0] for a in arr);n=min([N]+[a[2]+a[0]-v for a in arr]);q=0
    for u,r,m in arr:
        if u-v<n:q^=r<<(u-v)
    q&=(1<<n)-1
    if not q:return None,v+n
    return v+(q&-q).bit_length()-1,None

import json,sys,time
XMIN=1301

def align(arr,N):
    v=min(a[0] for a in arr);n=min([N]+[a[2]+a[0]-v for a in arr]);q=0
    for u,r,m in arr:
        if u-v<n:q^=r<<(u-v)
    q&=(1<<n)-1
    assert q,arr
    d=(q&-q).bit_length()-1
    return v+d,q>>d,n-d

def get_terms(vs,Ly,Lz):
    return [v[0]-j*Ly-k*Lz for i,j,k in BITS for v in [vs[4*i+2*j+k]]]

def decode_other(row,y,z,side,S,p,q,vs):
    w,u=(y,z) if not side else (z,y)
    Ly,Lz=p+y,q+z
    known,unknown=(Ly,Lz) if not side else (Lz,Ly)
    vv=get_terms(vs,Ly,Lz)
    m=min(vv[4:]);gap=min(vv[:4])+XMIN-m
    n=min(u+A,gap)
    if n<=0:return 'gap',None
    H=1^(1<<A);Pshort=fprod([w+s for s in S],848)
    ib,ic=(6,5) if not side else (5,6)
    v0,u0,n0=align([(vs[4][0],fmul(vs[4][1],H,848),vs[4][2]),(vs[ib][0]-known,fmul(vs[ib][1],Pshort,848),vs[ib][2])],848)
    v1,u1,n1=align([(vs[ic][0],fmul(vs[ic][1],H,848),vs[ic][2]),(vs[7][0]-known,fmul(vs[7][1],Pshort,848),vs[7][2])],848)
    assert v0==v1-unknown==m,(row,y,z,side,p,q,v0,v1,unknown,m)
    n=min(n,n0,n1)
    es=decode(fdiv(fmul(H,u0,n),u1,n),n)
    if any(e<=u or e>=u+A for e in es):return 'low',None
    if sum(es)>unknown:return 'overmass',None
    if u+121<n and u+121 not in es:return 'missing',None
    if n<u+A:return 'partial',(n,es,unknown)
    if sum(es)!=unknown:return 'mass',None
    assert u+121 in es
    return 'decoded',tuple(e-u for e in es)

def case_options(row,y,z,k,l,side,S):
    w,u=(y,z) if not side else (z,y);kk,ll=(k,l) if not side else (l,k)
    s=sum(w+v for v in S)-w
    a,b=CR[u,ll][1];h=363+y if row in (2,3,6) else 0
    if not side:
        if s+h<1089 and a<=s+h<=b:yield s,s+h
        if s+h>1089 and a<=1089<=b:yield s,1089
        if s+h==1089 and b>1089:yield s,None
    else:
        if s<1089 and a<=s-h<=b:yield s-h,s
        if s>1089 and a<=1089-h<=b:yield 1089-h,s
        if s==1089 and b>1089-h:yield None,s

def check_pair(row,y,z,side,S,T,vs,cs):
    if side:S,T=T,S
    if not contains0(corners(cs,armval(y,S),armval(z,T))):return 'decoded_real',None
    f0,b0=value(vs,y,z,S,T,0);f1,b1=value(vs,y,z,S,T,1)
    if f1 is not None:
        if f0 is not None and f1-f0<XMIN:return 'Xsmall',f1-f0
        if f0 is None and f1-b0<XMIN:return 'Xsmall_bound',f1-b0
    return 'pair',(f0,b0,f1,b1,tuple(S),tuple(T))

def solve(row,lo,hi):
    stat=Counter();unresolved=[];start=time.time();classes=Counter();maxX=-10**9
    for y in range(lo,hi+1):
        for z in range(1,121-y):
            ts=[terms(row,y,z,b) for b in BITS];cs=[coeff(t) for t in ts];vs=[val_unit(t) for t in ts]
            assert all(v is not None for v in vs),(row,y,z)
            assert [v[0] for v in vs]==expected(row,y,z),(row,y,z,[v[0] for v in vs])
            stat['pairs']+=1
            for k,l in product(range(1,10),repeat=2):
                yi,pr=CR[y,k];zi,qr=CR[z,l];vc=cases(row,y,pr,qr)
                if not vc or not contains0(corners(cs,yi,zi)):continue
                classes[k,l,','.join(vc)]+=1
                side=int(k>l);w,u,kk,ll=(y,z,k,l) if not side else (z,y,l,k)
                if kk>3:
                    stat['long_class']+=1;unresolved.append(('long',y,z,k,l,vc));continue
                for S in short_shapes(w,kk,cs,side,u,ll):
                    stat['short_candidate']+=1
                    opts=list(case_options(row,y,z,k,l,side,S))
                    if not opts:stat['mass_range']+=1;continue
                    av,bv=armval(w,S),CR[u,ll][0]
                    if not contains0(corners(cs,av,bv) if not side else corners(cs,bv,av)):stat['real']+=1;continue
                    for p,q in opts:
                        if p is None or q is None:
                            stat['unknown_mass']+=1;unresolved.append(('mass',y,z,k,l,side,S,p,q));continue
                        stat['decode_total']+=1
                        why,T=decode_other(row,y,z,side,S,p,q,vs)
                        if why!='decoded':
                            stat[why]+=1
                            if why in ('gap','partial'):unresolved.append((why,y,z,k,l,side,S,p,q,T))
                            continue
                        if len(T)!=ll and (ll<8 or len(T)<ll or len(T)%2!=ll%2):stat['count']+=1;continue
                        why,data=check_pair(row,y,z,side,S,T,vs,cs);stat[why]+=1
                        if why=='pair':unresolved.append((why,y,z,k,l,side,data))
                        elif why.startswith('Xsmall'):maxX=max(maxX,data)
        if y%20==0:print('progress',row,y,'unresolved',len(unresolved),'elapsed',round(time.time()-start,1),flush=True)
    print('ROW',row,lo,hi,'stats',dict(stat),'classes',len(classes),'maxX',maxX,'unresolved',len(unresolved),Counter(x[0] for x in unresolved),'elapsed',round(time.time()-start,1),flush=True)
    assert stat['pairs']==sum(120-y for y in range(lo,hi+1))
    return unresolved,stat,classes

if __name__=='__main__':
    row=int(sys.argv[1]);lo=int(sys.argv[2]) if len(sys.argv)>2 else 1;hi=int(sys.argv[3]) if len(sys.argv)>3 else 119
    out,stat,classes=solve(row,lo,hi)
    if row in (1,3,6):
        assert not out,out[:3]
    else:
        print(json.dumps(out))
