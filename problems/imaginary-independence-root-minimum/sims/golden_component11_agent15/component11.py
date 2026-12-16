#!/usr/bin/env python3
"""Necessary orbit-summed model for four-mark distinguished exterior plus singleton.
This module is solver-free. All bounds and rows are integer.
"""
from pathlib import Path
import sys,math,itertools as it,functools
from collections import defaultdict,Counter
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'golden_component10_agent15'))
import component as c
C=c.C

def base(code,sig,lo,hi,strength=1):
    M=c.build(10,4,code,strength,signature=sig)
    obj={i:x[3] for i,x in enumerate(M.names) if x[0]=='X' and x[1]==0 and x[2]==1 and x[3]};M.bound(obj,lo,hi)
    Qhi={i:1 for i,x in enumerate(M.names) if x[0]=='X' and x[1]==0 and x[2]==1 and x[3]>=6}
    Khi={i:1 for i,x in enumerate(M.names) if x[0]=='Y' and x[1]==0 and x[2]==1 and x[3]>=4}
    M.le(c.mul(Qhi,-1),-2 if code!=63 else -1);M.le(c.mul(Khi,-1),-1)
    return M,obj

def maps(d,code):
    E=list(it.combinations(range(d),2));ix={p:i for i,p in enumerate(E)};out=[]
    for p in it.permutations(range(d)):
        k=sum(1<<ix[tuple(sorted((p[a],p[b])))] for i,(a,b) in enumerate(E) if code>>i&1)
        if k==code:out.append(tuple(sum(1<<p[j] for j in range(d) if m>>j&1) for m in range(1<<d)))
    return out

def reduce(M,d,code):
    autos=maps(d,code)
    def rep(key):
        if key[0] in ('X','Y','W','e','U'):slots=(1,)
        elif key[0]=='P':slots=(1,2)
        else:assert key[0] in ('outer','profile');return key
        out=[]
        for p in autos:
            l=list(key)
            for i in slots:l[i]=p[l[i]]
            out.append(tuple(l))
        return min(out)
    C=c.Model();reps=[rep(k) for k in M.names];mult=Counter(reps);U={}
    for r,u in zip(reps,M.U):
        if r in U:assert U[r]==u
        else:U[r]=u
    ids={r:next(iter(C.var(r,u*mult[r]))) for r,u in U.items()}
    m=[mult[r] for r in C.names];remap=[ids[r] for r in reps]
    seen=set()
    for row,b in zip(M.rows,M.bs):
        z=defaultdict(int)
        for i,a in row.items():z[remap[i]]+=a
        z={i:a for i,a in z.items() if a}
        S=math.lcm(*(m[i] for i in z));z={i:a*(S//m[i]) for i,a in z.items()};b*=S
        h=math.gcd(b,*z.values());h=max(h,1);z={i:a//h for i,a in z.items()};b//=h
        key=(tuple(sorted(z.items())),b)
        if key not in seen:seen.add(key);C.le(z,b)
    return C,m

def add_strong(M,code,hi):
    r=10;q=7;d=4;B=1<<d;E=list(it.combinations(range(d),2));cl=[all(not(A>>a&1 and A>>b&1) or code>>i&1 for i,(a,b) in enumerate(E)) for A in range(B)];om=[max(a.bit_count() for a in c.subsets(A) if cl[a]) for A in range(B)]
    X={};Y={};W={};EE={}
    for i,x in enumerate(M.names):
        if x[0]=='X':X[x[1:]]={i:1}
        elif x[0]=='Y':Y[x[1:]]={i:1}
        elif x[0]=='W':W[x[1:]]={i:1}
        elif x[0]=='e':EE[x[1:]]={i:1}
    def tx(A,s,k):return c.sumd(X.get((A,s,j),{}) for j in range(max(0,k),r+1))
    def ty(A,s,k):return c.sumd(Y.get((A,s,j),{}) for j in range(max(0,k),q+1))
    @functools.lru_cache(None)
    def loss(u,v,h,s,k):
        ans=0
        for a in (0,1):
            if a>h or 1-a>u-h or v<=a:continue
            ans=max(ans,sum(C(h-a,m)*C(u-h-(1-a),s-1-m) for m in range(h-a+1) if v-m-a>=k))
        return ans
    # Extra nonmatching missing edge atom law, and sharper threshold loss.
    N={}
    for A in range(B):
        z=om[A];states=[(u,v,p,max(p,u+v-(r-z)),w,EE.get((A,u,v,p),{})) for (a,u,v,p),w in W.items() if a==A]
        N[A]=c.sumd(c.add(c.mul(w,h-p),e) for u,v,p,h,w,e in states)
        for transpose,RR,CC,tt in [(False,q,r,tx),(True,r,q,ty)]:
            for s in range(1,RR-z+1):
                for k in range(1,min(CC-z,r-z-s)+1):
                    low=[]
                    for u,v,p,h,w,e in states:
                        if transpose:u,v=v,u
                        low.append(c.add(c.mul(w,c.matching_T(u,v,h,s,k)),c.mul(e,-loss(u,v,h,s,k))))
                    M.le(c.add(c.sumd(low),tt(A,s,k),-1))
        # Global edge cap: at most floor(hi/k) rows of degree >=k.
        for transpose,RR,CC,tt in [(False,q,r,tx),(True,r,q,ty)]:
            for k in range(1,CC+1):
                h=min(RR,hi//k)
                for s in range(2,RR-z+1):
                    if k>min(CC-z,r-z-s):continue
                    M.le(tt(A,s,k),C(h,s))
                    M.le(c.add(c.mul(tt(A,s,k),s),c.mul(tt(A,s-1,k),max(0,h-s+1)),-1))
    for A in range(B):M.le(c.mul(c.sumd(c.mul(N[D],(-1)**((D^A).bit_count())) for D in range(B) if D&A==A),-1))
    return M

@functools.lru_cache(None)
def profiles(n,cap,lo,hi,minhigh,d):
    out=[]
    def go(a,prev,s):
        if len(a)==n:
            if lo<=s<=hi and sum(x>=d for x in a)>=minhigh:out.append(tuple(a))
            return
        k=n-len(a)-1
        for x in range(min(prev,hi-s),-1,-1):
            if s+x+k*x<lo:break
            go(a+[x],x,s+x)
    go([],cap,0);return out

def add_degree_profiles(M,lo,hi,qhigh=1,khigh=1):
 r=10;q=7;X={};Y={}
 for i,x in enumerate(M.names):
  if x[0]=='X' and x[1]==0:X[x[2:]]={i:1}
  elif x[0]=='Y' and x[1]==0:Y[x[2:]]={i:1}
 def tt(H,s,k,cc):return c.sumd(H.get((s,j),{}) for j in range(max(0,k),cc+1))
 systems=[]
 for side,n,cc,cap,H,high,k0 in [(0,q,r,r-2,X,qhigh,6),(1,r,q,q,Y,khigh,4)]:
  ps=profiles(n,cap,lo,hi,high,k0);print('degree profiles',side,len(ps),flush=True);Z=[M.var(('degree-profile',side,i),1) for i in range(len(ps))];M.eq(c.sumd(Z),1);systems.append((ps,Z))
  for k in range(cc+1):M.eq(c.add(H.get((1,k),{}),c.sumd(c.mul(z,p.count(k)) for z,p in zip(Z,ps)),-1))
  # compute exact subset-sum histograms by dynamic convolution
  Hists=[]
  for p in ps:
   h=[Counter() for _ in range(n+1)];h[0][0]=1
   for a in p:
    for s in range(n,0,-1):
     for m,v in h[s-1].items():h[s][m+a]+=v
   Hists.append(h)
  for s in range(2,n+1):
   for k in range(1,min(cc,r-s)+1):
    upper=c.sumd(c.mul(z,C(sum(a>=k for a in p),s)) for z,p in zip(Z,ps))
    lower=c.sumd(c.mul(z,sum(v for m,v in h[s].items() if m>=k+(s-1)*cc)) for z,h in zip(Z,Hists))
    M.le(c.add(tt(H,s,k,cc),upper,-1));M.le(c.add(lower,tt(H,s,k,cc),-1))
    for h0 in range(s-1,min(n,hi//k)):
     correction=c.sumd(c.mul(z,max(0,sum(a>=k for a in p)-h0)*C(sum(a>=k for a in p),s-1)) for z,p in zip(Z,ps))
     M.le(c.add(c.add(c.mul(tt(H,s,k,cc),s),c.mul(tt(H,s-1,k,cc),-(h0-s+1))),correction,-1))
 # degree profiles have the same total edge count, not just its average.
 (ps,Z),(qs,W)=systems
 for e in range(lo,hi+1):M.eq(c.add(c.sumd(z for z,p in zip(Z,ps) if sum(p)==e),c.sumd(w for w,q in zip(W,qs) if sum(q)==e),-1))
 # Gale-Ryser inequalities from actual sorted degree sequences.
 for k in range(1,11):M.le(c.add(c.sumd(c.mul(w,sum(q[:k])) for w,q in zip(W,qs)),c.sumd(c.mul(z,sum(min(k,a) for a in p)) for z,p in zip(Z,ps)),-1))
 for k in range(1,8):M.le(c.add(c.sumd(c.mul(z,sum(p[:k])) for z,p in zip(Z,ps)),c.sumd(c.mul(w,sum(min(k,a) for a in q)) for w,q in zip(W,qs)),-1))
 return M


def build(code,lo,hi,sig,degree_profiles=False):
    M,_=base(code,sig,lo,hi,1)
    M=add_strong(M,code,hi)
    M,m=reduce(M,4,code)
    if degree_profiles:M=add_degree_profiles(M,lo,hi)
    return M
