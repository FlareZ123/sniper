#!/usr/bin/env python3
"""Exact all-order narrow conditional-twin search and profile identity.
Depends only on conditional_twin67.py and Python stdlib.
Usage: node conditional_twin_seeds67.js > /tmp/seed67.txt
       python3 conditional_twin_search67.py /tmp/seed67.txt
"""
from conditional_twin67 import *
from itertools import product
from functools import lru_cache
from collections import defaultdict, Counter
from math import lcm
from pathlib import Path
import sys

def ascs(v):
    m=len(v);a,c=v[0],v[-1];ps=[[0]*5]
    for t in range(m+1):ps.append([x+y for x,y in zip(ps[-1],hrow(m,a,c,t))])
    out=[0]*10
    for u,z in zip(v,v[1:]):
        if u<z:
            for i,x in enumerate(ps[u]):out[i]+=x
            for i,x in enumerate(ps[z]):out[i+5]+=x
    return out

def pair_rank():
    pairs=[('123456','124356'),('123465','124365'),('123546','125346'),('123564','125364'),('124563','125463'),('123645','126345'),('123654','126354'),('124653','126453'),('312456','314256'),('321456','324156')]
    rows=[]
    for u,v in pairs:
        u=tuple(map(int,u));v=tuple(map(int,v))
        assert u[:2]==v[:2] and u[-2:]==v[-2:]
        rows.append([y-x for x,y in zip(ascs(u),ascs(v))])
    assert det(rows)==-384
    print('paired second-moment product matrix determinant -384 PASS')

@lru_cache(None)
def normalizer():
    W=[w for n in (4,5) for w in permutations(range(1,n+1))]
    A=[raw(w) for w in W];idx=[];basis=[];pvs=[]
    for i,f in enumerate(A):
        x=[Fraction(f[j]) for j in PIV]
        for p,r in zip(pvs,basis):
            c=x[p]; x=[u-c*v for u,v in zip(x,r)]
        if any(x):
            p=next(j for j,a in enumerate(x) if a);c=x[p]
            basis.append([u/c for u in x]);pvs.append(p);idx.append(i)
    assert len(idx)==34
    Q=[[Fraction(A[i][j]) for j in PIV]+[Fraction(j==k) for j in range(34)] for k,i in enumerate(idx)]
    for j in range(34):
        i=next(i for i in range(j,34) if Q[i][j]);Q[i],Q[j]=Q[j],Q[i]
        c=Q[j][j];Q[j]=[x/c for x in Q[j]]
        for i in range(34):
            if i==j:continue
            c=Q[i][j];Q[i]=[x-c*y for x,y in zip(Q[i],Q[j])]
    inv=[r[34:] for r in Q];assert all(x.denominator==1 for r in inv for x in r)
    P=[[int(x) for x in r] for r in inv]
    N=[[dot(r,[A[i][j] for i in idx]) for j in range(50)] for r in P]
    assert all([dot([f[j] for j in PIV],[r[k] for r in N]) for k in range(50)]==f for f in A)
    return W,A,idx,P,N

def asraw(x):
    f=[0]*50
    for p,c in zip(PIV,x):f[p]=c
    return tuple(f)

def normalize(f):
    N=normalizer()[-1];return tuple(dot(r,f) for r in N)

@lru_cache(None)
def revmap():
    W,A,idx,P,N=normalizer()
    return tuple(tuple(-dot(r,[raw(W[i][::-1])[p] for i in idx]) for p in PIV) for r in P)

def rev(x):return tuple(dot(r,x) for r in revmap())

def hraw(h):
    r,la,ua,lc,uc=h; f=[0]*50
    for j in range(6):f[18+j]=r if j in (0,2,4) else -r
    f[48]=r;f[49]=-r;f[22]+=la;f[23]-=la;f[18]+=ua;f[19]-=ua
    f[37]+=lc;f[39]-=lc;f[38]+=uc;f[40]-=uc
    return tuple(f)

def defect(f):
    C=list(f[42:48]);C[4]+=1;C[5]+=1
    A=C[3]-C[1];B=C[1]-C[0]
    return (A-(C[4]-C[2]),B-(C[5]-C[4]))

def slopes(f):
    C=list(f[42:48]);C[4]+=1;C[5]+=1;A=C[3]-C[1];B=C[1]-C[0]
    assert defect(f)==(0,0)
    el=f[22]-f[23];eu=f[18]-f[19];cl=f[37]-f[39]+1;cu=f[38]-f[40]
    return (el+cl-A-B,eu+cl-A-B,el+cu-A-B,eu+cu-A-B)

@lru_cache(None)
def fibre_data(m):
    out=[]
    for v in permutations(range(1,m+1)):
        ws=[append(v,t) for t in range(m+1)]
        out.append((v,[raw(w) for w in ws],[mak(w) for w in ws],[hrow(m,v[0],v[-1],t) for t in range(m+1)]))
    return out

def candidates(f):
    if defect(f)!=(0,0):return {(0,)*5}
    s=slopes(f);v=(1,2,3);m=3;a=1;c=3
    scores=[mak(w)+dot(f,raw(w)) for w in [append(v,t) for t in range(m+1)]]
    ds0={z-scores[0] for z in scores};ds3={z-scores[-1] for z in scores};out=set()
    for sp in product(*[sorted({x,-x}) for x in s]):
        if sp[0]+sp[3]!=sp[1]+sp[2]:continue
        dh=[Fraction(x-y,2) for x,y in zip(sp,s)];u=dh[0];p=dh[1]-u;q=dh[2]-u
        base=(u,0,p,0,q);z0=dot(base,hrow(m,a,c,0));z3=dot(base,hrow(m,a,c,m))
        for v0,vm in product(ds0,ds3):
            b0,b3=v0-z0,vm-z3;la=Fraction(3*b0+b3,8);lc=Fraction(-b0-3*b3,8)
            h=(u-la-lc,la,la+p,lc,lc+q)
            assert dot(h,hrow(m,a,c,0))==v0 and dot(h,hrow(m,a,c,m))==vm
            out.add(h)
    assert len(out)<=96
    return out

def profile(f,m,a,b,d,c,t):
    ar,br,dr,cr=[y+(y>t) for y in (a,b,d,c)];x=t+1
    C=list(f[42:48]);C[4]+=1;C[5]+=1;A=C[3]-C[1];B=C[1]-C[0]
    assert defect(f)==(0,0)
    z=(t+1)*(t<c)+A*(m-t-(c>t))+B*(m-t-(a>t))
    z+=sum(f[18+typ(ar,y+(y>t),x)] for y in range(1,m+1) if y!=a)
    z+=sum(f[36+typ(y+(y>t),cr,x)] for y in range(1,m+1) if y!=c)
    z+=f[6+typ(dr,cr,x)]+f[24+typ(ar,br,x)]+f[30+typ(ar,cr,x)]+f[48+(ar>x)]
    return z

def marks(ch,g):
    a=[0]*4;r=0
    for j,k in enumerate(ch):r+=g[j]+1;a[k]=r
    return 4+sum(g),a

def at(f,ch,g,i,u):
    m,a=marks(ch,g);t=(a[ch[i-1]] if i else 0)+u
    assert 0<=u<=g[i]
    return profile(f,m,*a,t)

@lru_cache(None)
def affines(f,ch):
    g0=(0,)*5;gs=[tuple(int(i==j) for i in range(5)) for j in range(5)];out=[]
    for i in range(5):
        A=at(f,ch,g0,i,0);B=tuple(at(f,ch,g,i,0)-A for g in gs);s=at(f,ch,gs[i],i,1)-at(f,ch,gs[i],i,0)
        out.append((A,B,s))
    return tuple(out)

def terms(f,ch,sign,D,out):
    for i,(A,B,s) in enumerate(affines(f,ch)):
        A=int(A*D);B=tuple(int(x*D) for x in B);s=int(s*D)
        if s<0:B=tuple(x+(s if j==i else 0) for j,x in enumerate(B));s=-s
        if not s:
            out[(B,-1)].append((sign,A,0));out[(B,i)].append((sign,A,0))
        else:
            out[(B,-1)].append((sign,A,s))
            E=tuple(x+(s if j==i else 0) for j,x in enumerate(B))
            out[(E,-1)].append((-sign,A+s,s))

def rational_zero(ts):
    ks={s for _,_,s in ts if s};p=Counter()
    for sg,A,s in ts:
        z={A:sg}
        for k in ks-{s}:
            y=Counter(z)
            for i,c in z.items():y[i+k]-=c
            z={i:c for i,c in y.items() if c}
        p.update(z)
    return not any(p.values())

@lru_cache(None)
def exact_identity(f,g):
    D=lcm(*(Fraction(x).denominator for x in f+g));assert defect(f)==defect(g)==(0,0)
    for ch in permutations(range(4)):
        out=defaultdict(list);terms(f,ch,1,D,out);terms(g,ch,-1,D,out)
        if any(not rational_zero(ts) for ts in out.values()):return False
    return True

def search(x):
    f=asraw(x);cs=candidates(f);counts=Counter({'candidates':len(cs)})
    if defect(f)!=(0,0):return {x:(0,)*5},counts
    for m in (3,4,5):
        ds=[([z+dot(f,a) for z,a in zip(M,A)],H) for _,A,M,H in fibre_data(m)]
        todo=set()
        for h in cs:
            D=lcm(*(Fraction(t).denominator for t in h));v=tuple(int(D*t) for t in h)
            for scores,H in ds:
                base=sorted(D*z for z in scores)
                if sorted(D*z+dot(v,a) for z,a in zip(scores,H))!=base:break
            else:todo.add(h)
        cs=todo;counts[f'm{m}']=len(cs)
    result={}
    for h in sorted(cs):
        g=tuple(a+b for a,b in zip(f,hraw(h)))
        if exact_identity(f,g):
            y=normalize(g)
            # If x is integral and its histograms match on S4/S5, y is integral
            # by the unimodular basis. Otherwise retain exact rationals.
            if all(Fraction(t).denominator==1 for t in x):
                assert all(Fraction(t).denominator==1 for t in y);y=tuple(map(int,y))
            result[y]=h
    counts['all_order']=len(result);assert x in result
    return result,counts

def load_packet(path):
    S={}
    for l in Path(path).read_text().splitlines():
        if not l or l.startswith('#'):continue
        a,b=l.split('|');x=tuple(int(t,36)-12 for t in b);assert len(x)==34 and x not in S;S[x]=a
    return S

def encode(x):return ''.join('0123456789abcdefghijklmnopqrstuvwxyz'[t+12] for t in x)

def main(path):
    pair_rank();S=load_packet(path);assert len(S)==186
    assert all(rev(x) in S for x in S), 'seeds are not reversal-complement closed'
    checkcount=0
    for x in S:
        f=asraw(x)
        if defect(f)!=(0,0):continue
        for m in (4,5,6):
            for v,A,M,H in fibre_data(m):
                a,b=v[:2];d,c=v[-2:];vs=[z+dot(f,r) for z,r in zip(M,A)];ps=[profile(f,m,a,b,d,c,t) for t in range(m+1)]
                assert len(set(z-p for z,p in zip(vs,ps)))==1;checkcount+=1
    assert checkcount==40608;print('rank profile offset checks',checkcount,flush=True)
    Q=list(S);P=dict(S);edge={};counts=Counter();classes=Counter();gate=0
    for i,x in enumerate(Q):
        if defect(asraw(x))!=(0,0):continue
        gate+=1;res,cs=search(x);counts.update(cs);classes[len(res)]+=1
        for y,h in res.items():
            if y not in P:
                print('NEW',P[x],tuple(map(str,h)),encode(y),flush=True);P[y]=f'new{len(P)-len(S)}';edge[y]=(x,h);Q.append(y)
            z=rev(y)
            if z not in P:
                print('NEW REV',P[y],encode(z),flush=True);P[z]=f'new{len(P)-len(S)}';edge[z]=(y,None);Q.append(z)
    assert gate==48 and classes=={1:4,2:10,3:6,14:28}
    assert counts=={'candidates':3596,'m3':434,'m4':434,'m5':434,'all_order':434}
    assert len(P)==188 and {encode(x) for x in edge}=={'cdbcddabdac9dddcdccbcdbbbbcdcccdab','dcccccaceac9cdecccdbccbabbccdcccbc'}
    print('gate',gate,'class histogram',sorted(classes.items()),'counts',dict(counts),'family',len(P),flush=True)
    for y,(x,h) in edge.items():print(P[y],P[x],h,encode(y))
    assert all(rev(x) in P for x in P);print('PASS')
    return P,edge
if __name__=='__main__':main(*sys.argv[1:])
