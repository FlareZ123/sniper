#!/usr/bin/env python3
"""Exact histogram/branch certificates for maximum-clique exchange size 1 or 2."""
import argparse,itertools,math,time,subprocess,importlib.util
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from pathlib import Path
import numpy as np
import sympy as sp
from scipy.spatial import ConvexHull
from scipy.optimize import linprog
from scipy.sparse import csr_matrix,vstack
spec=importlib.util.spec_from_file_location('overlap',Path(__file__).with_name('overlap-exchange-agent20.py'))
overlap=importlib.util.module_from_spec(spec);spec.loader.exec_module(overlap)
LP=overlap.LP
C=math.comb

@lru_cache(None)
def caps(n,r):
    sets={k:sorted(sum(1<<i for i in S) for S in itertools.combinations(range(n),k) if len({i%r for i in S})==k) for k in range(1,r+1)}
    out={}
    for k in range(1,r):
        rank={S:i+1 for i,S in enumerate(sets[k])};w=[0]*(len(rank)+1)
        for T in sets[k+1]:w[rank[T^(T&-T)]]+=1
        out[k]=list(itertools.accumulate(w))
    return out

def upper_hull(points):
    p=[]
    for x,y in points:
        while len(p)>=2:
            a,b=p[-2];c,d=p[-1]
            if (c-a)*(y-d)-(d-b)*(x-c)>=0:p.pop()
            else:break
        p.append((x,y))
    return p

@lru_cache(None)
def hull_rows(pts):
    m=len(pts[0]);p0=pts[0]
    if len(pts)==1:return tuple((tuple((1 if j==i else 0)*s for j in range(m)),s*p0[i]) for i in range(m) for s in (-1,1))
    dif=sp.Matrix([[a-b for a,b in zip(p,p0)] for p in pts[1:]])
    _,axes=dif.rref();axes=list(axes);d=len(axes);rows=set()
    for normal in dif.nullspace():
        L=math.lcm(*(int(x.q) for x in normal));w=tuple(int(x*L) for x in normal)
        b=sum(a*x for a,x in zip(w,p0));rows.add((w,b));rows.add((tuple(-a for a in w),-b))
    arr=np.array([[p[i] for i in axes] for p in pts],dtype=float)
    if d==1:normals=[(1,),(-1,)]
    else:
        try:normals=ConvexHull(arr).equations[:,:-1]
        except Exception:normals=[]
    for n in normals:
        scale=max(map(abs,n));a=[Fraction(float(x/scale)).limit_denominator(10000) for x in n];L=math.lcm(*(x.denominator for x in a));v=[int(x*L) for x in a];g=math.gcd(*v);v=[x//g for x in v];w=[0]*m
        for i,x in zip(axes,v):w[i]=x
        if max(map(abs,w))>10**7:continue
        rows.add((tuple(w),max(sum(a*b for a,b in zip(w,p)) for p in pts)))
    assert all(sum(x*y for x,y in zip(w,p))<=b for w,b in rows for p in pts)
    return tuple(sorted(rows))

@lru_cache(None)
def profiles(exe,d):
    z=defaultdict(set)
    result=subprocess.run([exe,str(d)],check=True,text=True,capture_output=True)
    for line in result.stdout.splitlines():
        t=tuple(map(int,line.split()));assert len(t)==2*d+2;z[t[:d+1]].add(t[d+1:])
    assert len(z)==[1,1,2,4,9,21,54,152][d], (d,len(z))
    return sorted((p,sorted(qs)) for p,qs in z.items())

class Hist(LP):
    def __init__(self,r,k,h,star,param,P,subs):
        self.r=r;self.k=k;self.n=r+k;self.h=h;self.star=star;self.param=param;self.P=P;self.subs=subs
        self.a=a=r-(1 if star else 2);self.d=d=k+1-param if star else k-2
        assert d>=1 and len(P)==d+1
        self.W=param if star else 15;self.cp={W:[] for W in range(self.W+1)}
        if star:
            for W in self.cp:self.cp[W]=[(0,0)]+[(1,0)]*W
        else:
            bc=param
            for X in range(16):
                if any((X>>i&1) and (X>>(2+j)&1) and (bc>>(i*2+j)&1) for i in range(2) for j in range(2)):continue
                for W in range(16):
                    if W&X==X:self.cp[W].append(((X&3).bit_count(),(X>>2).bit_count()))
        self.hk=[]
        for t,u,W in itertools.product(range(d+1),range(a+1),range(self.W+1)):
            if not P[t]:continue
            if not t and (u!=a or W!=self.W):continue
            if t==d and u:continue
            if star and t and t+u+(W>0)>=r:continue
            if not star and any(u+j+l+t>r or (u+j+l+t==r and (j+t>2 or l+t>2)) for j,l in self.cp[W]):continue
            self.hk.append((t,u,W))
        self.N=len(self.hk);self.rows=[];self.b=[];self.names=[];self.cache={}
        self.cs=[]
        for m in range(r+1):
            z={}
            for i,(t,u,W) in enumerate(self.hk):
                x=sum(C(u,m-t-j-l) for j,l in self.cp[W] if 0<=m-t-j-l<=u)
                if x:z[i]=x
            self.cs.append(z)
    def c(self,m):return self.cs[m]
    def match(self,W,V):return W>=V if self.star else W&V==V
    def ht(self,t,u=0,V=0):
        key=(t,u,V)
        if key not in self.cache:self.cache[key]={i:1 for i,(tt,uu,W) in enumerate(self.hk) if t==tt and uu>=u and self.match(W,V)}
        return self.cache[key]
    def build(self):
        a,d,r,h,n=self.a,self.d,self.r,self.h,self.n
        for t in range(d+1):self.eq(self.ht(t),self.P[t],'exact D profile')
        for u,V in itertools.product(range(a+1),range(self.W+1)):
            for t in range(1,d+1):
                x,y=self.ht(t,u,V),self.ht(t-1,u,V)
                self.le(self.add((x,t),(y,-(d-t+1))),0,'shadow')
            for t,cap in caps(d,d).items():
                hu=upper_hull(enumerate(cap));x,y=self.ht(t,u,V),self.ht(t+1,u,V)
                for (p,q),(pp,qq) in zip(hu,hu[1:]):self.le(self.add((y,pp-p),(x,q-qq)),q*(pp-p)-(qq-q)*p,'KK')
        for i,V in itertools.product(range(a+1),range(self.W+1)):
            cap=d-int(i>0);m=min(cap,r-int(self.star)-i-max(j+l for j,l in self.cp[V]))
            if m<1:continue
            pts=tuple(sorted({q[1:m+1] for q in self.subs if q[1]<=cap and not any(q[m+1:])}));assert pts
            P=[]
            for t in range(m+1):
                P.append({z:C(u,i)*(C(W,V) if self.star else 1) for z,(tt,u,W) in enumerate(self.hk) if tt==t and u>=i and self.match(W,V)})
            for w,b0 in hull_rows(pts):self.le(self.add(*[(P[t],w[t-1]) for t in range(1,m+1)],(P[0],-b0)),0,'conditioned local hull')
        self.eq(self.c(1),n,'n');self.le(self.c(2),C(n,2)-(n-1),'connected')
        for j,w in caps(n,r).items():
            hu=upper_hull(enumerate(w));x,y=self.c(j),self.c(j+1)
            for (p,q),(pp,qq) in zip(hu,hu[1:]):self.le(self.add((y,pp-p),(x,q-qq)),q*(pp-p)-(qq-q)*p,'FFK')
        for x in range(n-1):self.le(self.add((self.c(2),4*x+2-n),(self.c(3),-3)),n*x*(x+1)-(n-2),'Goodman')
        for parity in (0,1):self.eq(self.add(*[(self.c(m),(-1)**(m//2)*h**(r//2-m//2)) for m in range(parity,r+1,2)]),0,'root')
        for m in (r-1,) if self.star else (r-1,r):
            j=self.N;self.N+=1;self.eq(self.add((self.c(m),1),({j:1},-h)),0,'divisible top')
        self.le({i:1 for i in range(self.N)},1<<n,'sum cap')
    def forms(self):
        f=[({i:1},2.0 if t==1 else 1.0 if t==2 else .8) for i,(t,u,v) in enumerate(self.hk)]+[({i:1},2.) for i in range(len(self.hk),self.N)]
        for t,u,V in itertools.product(range(1,self.d+1),range(self.a+1),range(self.W+1)):
            x=self.ht(t,u,V)
            if x:f.append((x,2.1 if t==1 else 1.2))
        return f

def matrix(rows,N):
    ind=[];data=[];ptr=[0]
    for row in rows:
        for i,x in row.items():ind.append(i);data.append(x)
        ptr.append(len(ind))
    return csr_matrix((np.array(data,dtype=np.float64),ind,ptr),shape=(len(rows),N))

def branch(p,seconds=300):
    N=p.N;rows=p.rows;bs=p.b;assert rows[-1]=={i:1 for i in range(N)}
    M=matrix(rows,N);b=np.array(bs,dtype=float);zero=np.zeros(N);n=len(rows);st=time.time()
    forms=p.forms();fm=matrix([r for r,w in forms],N);weights=np.array([w for r,w in forms])
    count=0;leaves=0;maxdepth=0;stack=[[]]
    while stack:
        path=stack.pop();count+=1;maxdepth=max(maxdepth,len(path))
        if time.time()-st>seconds:return 'limit',count,leaves,maxdepth,None
        if path:
            ar=[r for r,x in path];ab=[x for r,x in path];A=vstack((M,matrix(ar,N)),format='csr');B=np.concatenate((b,np.array(ab,dtype=float)))
        else:ar=[];ab=[];A=M;B=b
        result=linprog(zero,A_ub=A,b_ub=B,bounds=(0,None),method='highs-ds')
        if result.status not in (0,2):result=linprog(zero,A_ub=A,b_ub=B,bounds=(0,None),method='highs-ipm')
        if result.status!=0:
            for method in ('highs-ds','highs-ipm'):
                dual=linprog(B,A_ub=-A.T,b_ub=zero,A_eq=np.ones((1,len(B))),b_eq=[1],bounds=(0,None),method=method)
                if dual.success and dual.fun < -1e-12:break
            else:return 'no-dual',count,leaves,maxdepth,(path,result.message,dual.message)
            cert=False
            for scale in (10**6,10**9,10**12,10**15,10**18):
                w=[max(0,round(float(x)*scale)) for x in dual.x];col=[0]*N
                for wi,row in zip(w,rows+ar):
                    if wi:
                        for j,v in row.items():col[j]+=wi*v
                deficit=max(0,-min(col));w[n-1]+=deficit
                rhs=sum(wi*x for wi,x in zip(w,bs+ab))
                if rhs<0:
                    assert all(x+deficit>=0 for x in col) and all(x>=0 for x in w)
                    leaves+=1;cert=True;break
            if not cert:return 'uncertified',count,leaves,maxdepth,(path,dual.fun)
        else:
            vals=fm@result.x;dist=np.abs(vals-np.rint(vals));score=dist*weights;score[dist<1e-7]=0
            i=int(np.argmax(score))
            if score[i]==0:
                x=[round(float(t)) for t in result.x]
                valid=all(sum(x[i]*v for i,v in row.items())<=rhs for row,rhs in zip(rows+ar,bs+ab))
                return 'integer-relaxation' if valid else 'numerical',count,leaves,maxdepth,x
            row=forms[i][0];cut=math.floor(vals[i]);stack.append(path+[({i:-x for i,x in row.items()},-cut-1)]);stack.append(path+[(row,cut)])
    assert count==2*leaves-1
    return 'excluded',count,leaves,maxdepth,None

def special149(P,subs,seconds,start=0,end=736):
    # Unique D type: K7 minus two adjacent edges (0-1 and 0-2).
    D=7;N=1<<D;cl=[S for S in range(N) if not ((S&1) and (S&6))]
    assert P==tuple(sum(S.bit_count()==t for S in cl) for t in range(8))==(1,7,19,26,19,7,1,0)
    perms=[]
    for p in itertools.permutations(range(3,7)):
        for q in [(1,2),(2,1)]:
            perm=(0,)+q+p
            perms.append([sum(1<<perm[i] for i in range(D) if M>>i&1) for M in range(N)])
    seen=set();cases=[]
    for X in range(N):
        for Y in range(X,N):
            if (X,Y) in seen:continue
            orb={tuple(sorted((p[X],p[Y]))) for p in perms};seen.update(orb);cases.append((X,Y))
    assert len(seen)==N*(N+1)//2 and len(cases)==736
    assert 0<=start<=end<=736
    nodes=leaves=0
    for idx,(X,Y) in enumerate(cases):
        if not start<=idx<end:continue
        p=Hist(9,8,2,True,2,P,subs);p.build()
        v={S:int(S&X==S)+int(S&Y==S) for S in cl}
        profile={M:tuple(sum(S.bit_count()==t and v[S]==b and S&M==S for S in cl) for t in range(8) for b in range(3)) for M in range(N)}
        full=profile[N-1]
        for t,b in itertools.product(range(8),range(3)):
            p.eq({j:1 for j,(tt,u,w) in enumerate(p.hk) if tt==t and w==b},full[3*t+b],'B decoration exact')
        for i in range(1,9):
            options=set()
            for M in range(N-1):
                if any(S and S&M==S and S.bit_count()+i+(v[S]>0)>=9 for S in cl):continue
                options.add(profile[M])
            options=sorted(options);ids=range(p.N,p.N+len(options));p.N+=len(options)
            p.eq({j:1 for j in ids},C(8,i),'A subset total')
            for t,b in itertools.product(range(8),range(3)):
                left={j:C(u,i) for j,(tt,u,w) in enumerate(p.hk) if tt==t and w==b and u>=i}
                right={j:q[3*t+b] for j,q in zip(ids,options) if q[3*t+b]}
                p.eq(p.add((left,1),(right,-1)),0,'exact colored profile cone')
        p.le({i:1 for i in range(p.N)},1<<17,'sum cap')
        res=branch(p,seconds)
        assert res[0]=='excluded',(idx,res)
        nodes+=res[1];leaves+=res[2]
    print('special149',start,end,'nodes',nodes,'leaves',leaves,flush=True)
    return 'excluded',nodes,leaves,0,None

def main():
    ap=argparse.ArgumentParser();ap.add_argument('r',type=int);ap.add_argument('k',type=int);ap.add_argument('h',type=int);ap.add_argument('mode',choices=('star','pair'));ap.add_argument('param',type=int);ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int,default=1000000);ap.add_argument('--seconds',type=int,default=600);ap.add_argument('--exe',required=True);args=ap.parse_args()
    star=args.mode=='star';d=args.k+1-args.param if star else args.k-2
    st=time.time();count=0;nodes=0;leaves=0;hard=[]
    for idx,(P,subs) in enumerate(profiles(args.exe,d)):
        if not args.start<=idx<args.end:continue
        if (args.r,args.k,args.h,args.mode,args.param,idx)==(9,8,2,'star',2,149):
            res=special149(P,subs,args.seconds)
        else:
            p=Hist(args.r,args.k,args.h,star,args.param,P,subs);p.build();res=branch(p,args.seconds)
        count+=1;nodes+=res[1];leaves+=res[2]
        print(idx,P,res[:4],'secs',round(time.time()-st,2),flush=True)
        if res[0]!='excluded':hard.append(idx);print('detail',res[4],flush=True)
    print('TOTAL',count,nodes,leaves,'hard',hard,'secs',round(time.time()-st,2),flush=True)
    assert not hard
if __name__=='__main__':main()
