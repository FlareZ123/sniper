#!/usr/bin/env python3
"""Fixed certificate replay for recursive ADE tail with verified modular costs.
Build: g++ -O3 -shared -fPIC projdist.cpp -o libprojdist.so
Run: python replay_ext.py compact-132-196.json.xz
Only Python integers/Fraction and uint16 modular distances are proof arithmetic.
NumPy is used for integer arrays; C++ update rows are checked before use.
"""
from ade_exact import *
import numpy as np,ctypes,os,tempfile,bisect
from collections import Counter
LA=5624532213300;LD=368609343130828800;M8=874053180;STEP=6;INF=639
P=[('A',539539,1),('A',1018710,1),('A',1000188,1),('A',27027,42),('A',70785,6),('D',262144,1),('D',250047,1),('D',224939,1),('D',1000188,1),('D',172032,1)]
assert LA*18289489%M8==0 and M8==42*20810790
ar=[];dr=[]
for _,f,r,a,d in cols:
    x=a[-1]*LA;y=a[-2]*M8;z=d[-1]*LD;w=d[3]*32
    assert all(t.denominator==1 for t in (x,y,z,w))
    x=int(x)%LA;y=(int(y)-18289489*x)%M8;assert y%20810790==0
    ar.append((x,y//20810790));dr.append((int(z)%LD,int(w)%32))
    if f=='A':assert ar[-1]==(0,0)
    if f=='D' or f=='A' and r in (1,3):assert dr[-1]==(0,0)
lib=ctypes.CDLL(os.path.join(os.path.dirname(os.path.abspath(__file__)),'libprojdist.so'));fn=lib.update;fn.argtypes=[ctypes.c_void_p]+[ctypes.c_int]*6;vf=lib.verify;vf.argtypes=[ctypes.c_void_p,ctypes.c_void_p]+[ctypes.c_int]*5;vf.restype=ctypes.c_int

def tables(kmax):
    out=[];n=(kmax+STEP-1)//STEP+1;updates=0
    for f,M,q in P:
        assert (LA if f=='A' else LD)%M==0 and (42 if f=='A' else 32)%q==0
        res=ar if f=='A' else dr
        data=np.empty((n,M*q),dtype=np.uint16);d=np.full(M*q,INF,dtype=np.uint16);d[0]=0;data[0]=d
        for k in range(1,(n-1)*STEP+1):
            a,b=res[k-1];a%=M;b%=q
            if a or b:
                old=d.copy();fn(d.ctypes.data,M,q,a,b,R[k-1],INF)
                assert vf(d.ctypes.data,old.ctypes.data,M,q,a,b,R[k-1]) and d[0]==0;updates+=1
            if k%STEP==0:data[k//STEP]=d
        out.append((f,M,q,data))
    print('verified projection updates',updates,flush=True)
    return out

def lower(k,H):
    sa=sum(ar[i][0]*v for i,v in H)%LA;ta=sum(ar[i][1]*v for i,v in H)%42;sd=sum(dr[i][0]*v for i,v in H)%LD;td=sum(dr[i][1]*v for i,v in H)%32
    aa=dd=0
    for f,M,q,a in T:
        if f=='A':aa=max(aa,int(a[(k+STEP-1)//STEP,(sa%M)*q+ta%q]))
        else:dd=max(dd,int(a[(k+STEP-1)//STEP,(sd%M)*q+td%q]))
    return aa,dd

def strengthen(k,H,st):
    p,q,dc,ac,h=st;aa,dd=lower(k,H);h=h[:];h[0]=max(h[0],aa);h[1]=max(h[1],dd);R0=p+q
    ac=min(ac,R0-h[0]);dc=min(dc,R0-h[1]);
    if min(ac,dc)<0:return None
    rs=sorted(R[i] for i in range(k) if FAM[i]!='A' and R[i]<=max(p,q) and (FAM[i]!='D' or R[i]<=dc));ds=sorted(R[i] for i in range(k) if FAM[i]=='D' and R[i]<=min(max(p,q),dc));ne=sum(FAM[i]=='E' and R[i]<=max(p,q) for i in range(k));yd=max(h[2]-ne,0)
    if len(rs)<h[2] or len(ds)<yd:return None
    if h[3] and not any(FAM[i]=='A' and 29<=R[i]<=min(ac,max(p,q)) for i in range(k)):return None
    y0=sum(ds[:yd]);x0=29*h[3];h[0]=max(h[0],sum(rs[:h[2]]));ac=min(ac,R0-h[0]);dc=min(dc,R0-h[1])
    if x0>ac or y0>dc or max(h[0]+x0,h[1]+y0,x0+y0)>R0 or (ne==0 and h[0]+h[1]>R0):return None
    return p,q,dc,ac,h

FI=[[i for i,f in enumerate(FAM) if f==fam] for fam in ('A','D','E')];FR=[[R[i] for i in I] for I in FI]
@lru_cache(maxsize=512)
def ex(z):
    v,w=values(z);out=[]
    for I in FI:
        pp=[];qq=[];p=q=None
        for i in I:
            rr=R[i];a=v[i]+w[i];b=-v[i]+w[i]
            if p is None or a*p[1]>p[0]*rr:p=(a,rr)
            if q is None or b*q[1]>q[0]*rr:q=(b,rr)
            pp.append(p);qq.append(q)
        out.append((pp,qq))
    return v,out

def cut(k,H,z,st):
    p,q,dc,ac,h=st;assert min(p,q,dc,ac)>=0;v,ext=ex(z);t=-sum(a*v[i] for i,a in H)+L*dot(z[8:],h);u=b=None
    for I,RR,fc,(pp,qq) in zip(FI,FR,(ac,dc,N),ext):
        n=bisect.bisect_left(I,k);np0=min(n,bisect.bisect_right(RR,min(p,fc)));nq0=min(n,bisect.bisect_right(RR,min(q,fc)))
        if np0:
            a=pp[np0-1]
            if u is None or a[0]*u[1]>u[0]*a[1]:u=a
        if nq0:
            a=qq[nq0-1]
            if b is None or a[0]*b[1]>b[0]*a[1]:b=a
    u=u or (0,1);b=b or (0,1);spread=u[0]*b[1]+b[0]*u[1]
    return t*u[1]*b[1]>p*u[0]*b[1]+q*b[0]*u[1]+max(0,-min(p,q)*spread)

rawcert=open(sys.argv[1],'rb').read();cert=json.loads(lzma.decompress(rawcert));lo,hi=cert['range'];assert lo>=30 and hi<=325
D=cert['dirs'];S=cert['stream'];idx=0;counts=Counter();seen=set();kmax=max(i for i,c in enumerate(cols) if c[0]<=hi);T=tables(kmax)
def visit(k,H):
    global idx
    assert idx<len(S);gap,d=S[idx];idx+=1;assert 0<=gap<=k;l=k-gap
    st=state(H);p,q,dc,ac,h=st
    if d==-1:assert min(dc,ac)<0 and not gap;counts['family']+=1
    elif d==-2:assert l==0 and any(sum(a*cols[i][3][j] for i,a in H)!=0 for j in range(J));counts['nonzero']+=1
    elif d==-3:assert min(p,q)<0 and not gap;counts['budget']+=1
    elif d==-4:assert min(p,q,dc,ac)>=0 and strengthen(l,H,st) is None;counts['projdirect']+=1
    else:
        assert 0<=d//2<len(D);z=tuple(D[d//2]);seen.add(d//2)
        if d%2:
            st=strengthen(l,H,st);assert st is not None;counts['p']+=1
        else:counts['r']+=1
        assert cut(l,H,z,st),(idx,H,l,d)
    if gap:
        counts['split']+=1
        for j in range(l,k):
            for a in range(-(q//R[j]),p//R[j]+1):
                if a:visit(j,H+((j,a),))
for i,c in enumerate(cols):
    if lo<=c[0]<=hi:
        assert c[1] in ('A','D')
        for a in range(1,N//c[2]+1):counts['roots']+=1;visit(i,((i,a),))
assert idx==len(S) and seen==set(range(len(D)))
print('xz sha256',hashlib.sha256(rawcert).hexdigest(),'range',lo,hi,'directions',len(D),'stream',idx,'counts',dict(counts),'PASS')
