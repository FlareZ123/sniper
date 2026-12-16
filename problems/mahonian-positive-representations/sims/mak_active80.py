#!/usr/bin/env python3
"""Exact rank-sweep transfer for the full narrow MAK class (A80).

State (prefix, tuple of active runs) stores only length category, immediate
successor type and the last-rank/successor-minimum comparison bit. No actual
run identifiers, ended run lengths, or old numeric ranks are stored.
"""
from collections import defaultdict, Counter
from itertools import permutations
from functools import lru_cache
import random, argparse

TRIPLES = list(permutations(range(1,4)))
TYPE = {p:i for i,p in enumerate(TRIPLES)}
N, A, S, L = range(4) # absent, active-direct, ended singleton, ended long
OPEN, SINGLE, APPEND, CLOSE = range(4)

def typ(a,b,c):
    assert len({a,b,c})==3
    return TYPE[(1+(b<a)+(c<a),1+(a<b)+(c<b),1+(a<c)+(b<c))]

@lru_cache(None)
def features(w):
    n=len(w); a,b=w[:2]; c,d=w[-2:]; f=[0]*50
    f[typ(*w[:3])]+=1; f[6+typ(*w[-3:])]+=1
    for i in range(1,n-3): f[12+typ(*w[i:i+3])]+=1
    for x in w[1:-1]: f[18+typ(a,x,d)]+=1
    for x in w[2:]: f[24+typ(a,b,x)]+=1
    for u,v in zip(w[1:],w[2:]): f[30+typ(a,u,v)]+=1
    for x in w[:-2]: f[36+typ(x,c,d)]+=1
    for u,v in zip(w[:-2],w[1:-1]): f[42+typ(u,v,d)]+=1
    f[48+(a>d)]+=1
    return tuple(f)

def literal(w,W):
    m=sum(v+sum(v<x<u for x in w[i+2:]) for i,(u,v) in enumerate(zip(w,w[1:])) if u>v)
    return m+sum(a*b for a,b in zip(features(w),W))

def runs(w):
    r=[]
    for x in w:
        if not r or x<r[-1][-1]: r.append([])
        r[-1].append(x)
    return r

def history(w):
    """Independent full-run history reconstruction."""
    r=runs(w); rank_to_run={x:i for i,R in enumerate(r) for x in R}
    active=[]; started=[]; ans=[]
    for x in range(1,len(w)+1):
        i=rank_to_run[x]; R=r[i]
        if x==R[0]:
            prev=[j for j in started if j<i]
            if prev:
                assert prev[-1] in active
                k=active.index(prev[-1])+1
            else: k=0
            event=SINGLE if len(R)==1 else OPEN
            if event==OPEN: active.insert(k,i)
            started.append(i);started.sort()
        else:
            k=active.index(i);event=CLOSE if x==R[-1] else APPEND
            if event==CLOSE: active.pop(k)
        ans.append((event,k))
    assert not active
    return ans

def pair_data(W,t,a,d,incident_asc,right):
    def val(u,v):return W[typ(u,v,t) if right else typ(t,u,v)]
    # use t=3 only for category representative comparisons
    def v(u,v):return W[typ(u,v,3) if right else typ(3,u,v)]
    ab,aa,ac=v(1,2),v(4,5),v(1,4)
    db,da,dc=v(2,1),v(5,4),v(4,1)
    const=-ac*incident_asc-dc*(2-incident_asc)-(db-dc)*(d<t)-(da-dc)*(a>t)
    return (t,ab,aa,ac,db,da,dc),const

def pair_increment(data,x,event):
    t,ab,aa,ac,db,da,dc=data
    start=event in (OPEN,SINGLE); close=event in (SINGLE,CLOSE)
    return ((dc if start else ac)+(ab-ac)*(not start and x<t)+(aa-ac)*(not close and x>t)
            +(db-dc)*(close and x<t)+(da-dc)*(start and x>t))

class Transfer:
    def __init__(self,n,marks,W):
        self.n=n;self.marks=marks;self.W=W;self.a,self.b,self.c,self.d=a,b,c,d=marks
        self.P,self.S,self.T=W[:6],W[6:12],W[12:18]
        self.const=W[48+(a>d)]-self.T[5]*((a>b)+(c>d))
        for x in range(1,n+1):
            if x not in (a,d):self.const+=W[18+typ(a,x,d)]
            if x not in (a,b):self.const+=W[24+typ(a,b,x)]
            if x not in (c,d):self.const+=W[36+typ(x,c,d)]
        p,z=pair_data(W[30:36],a,a,d,a<b,False);self.const+=z
        q,z=pair_data(W[42:48],d,a,d,c<d,True);self.const+=z
        self.inc=[[pair_increment(p,x,e)+pair_increment(q,x,e)+(x-1)*(e in (OPEN,SINGLE))
                   for e in range(4)] for x in range(n+1)]

    def allowed(self,x,e,h,k):
        a,b,c,d=self.marks;start=e in (OPEN,SINGLE);close=e in (SINGLE,CLOSE)
        top=h if start else h-1
        if not 0<=k<=top:return False
        if x==a and not(start and k==0 and e==(OPEN if a<b else SINGLE)):return False
        if x>a and start and k==0:return False
        if a<b:
            if x==b and not(not start and k==0):return False
            if a<x<b and not start and k==0:return False
        else:
            if x==b and not(start and k==0):return False
            if b<x<a and start and k==0:return False
        if x<d and close and k==top:return False
        if x==d and not(e==(CLOSE if c<d else SINGLE) and k==top):return False
        if c<d:
            if x==c and not(e in (OPEN,APPEND) and k==top):return False
            if c<x<d and k==top:return False
        else:
            if x==c and not(close and k==top):return False
            if d<x<c and close and k==top:return False
        return True

    @staticmethod
    def successor_type(R,i,s):
        # returns 0 none, 1 singleton, 2 non-singleton second not yet seen,
        # 3 non-singleton second already seen.
        if s==N:return 0
        if s==S:return 1
        if s==L:return 3
        assert s==A and i<len(R)
        return 2 if R[i][0]==1 else 3

    def step(self,x,state,e,k):
        return self.advance(x,x,state,e,k,self.inc[x][e])

    def advance(self,x,v,state,e,k,increment):
        prefix,R=state;h=len(R);a,b,c,d=self.marks
        if not self.allowed(v,e,h,k):return None
        if e==OPEN and h+1>self.n-x:return None
        if e==APPEND and h>self.n-x:return None
        if e==SINGLE and h>self.n-x:return None
        if e==CLOSE and h-1>self.n-x:return None
        # All local contributions, including replacements, in one step.
        weight=increment+k
        pre=None;suf=None
        r=list(R)
        if e in (OPEN,SINGLE):
            if k==0:
                succ=prefix if prefix else (A if h else N)
            else:succ=R[k-1][1]
            st=self.successor_type(R,k,succ)
            right=2 if st==2 else (4 if st==3 else None) # 213 or 312
            if e==OPEN:
                if k==0:prefix=N
                else:r[k-1]=(r[k-1][0],A,0)
                r.insert(k,(1,succ,int(succ!=N)))
            else:
                weight+=self.T[5]
                if right is not None:weight+=self.T[right]
                if k==0:prefix=S
                else:r[k-1]=(r[k-1][0],S,0)
                if v==a:
                    if st==0:return None # impossible final n>=4
                    pre=right if right is not None else 5
                if c>d and v==c:
                    assert st==1, (x,state,e,k,self.marks)
                    suf=5
        else:
            length,succ,flag=R[k]; st=self.successor_type(R,k+1,succ)
            if length==2:weight+=self.T[0]
            if e==APPEND:r[k]=(2,succ,int(succ!=N))
            else:
                left=(3 if flag else 1) if st else None # 231 or 132
                right=2 if st==2 else (4 if st==3 else None)
                if left is not None:weight+=self.T[left]
                if right is not None:weight+=self.T[right]
                if v>a and k==0 and prefix==N:
                    if length==1 and left is None:return None
                    pre=0 if length==2 else left
                if c<d and v==d:
                    pred_ended=(prefix!=N if k==0 else R[k-1][1]!=A)
                    suf=0 if length==2 else (2 if pred_ended else 4)
                if c>d and v==c:
                    assert st==1 and left is not None,(x,state,e,k,self.marks)
                    suf=left
                if k>0 and R[k-1][1]==A:r[k-1]=(R[k-1][0],L,R[k-1][2])
                if k==0 and prefix==N:prefix=L
                r.pop(k)
        if pre is not None:weight+=self.P[pre]-self.T[pre]
        if suf is not None:weight+=self.S[suf]-self.T[suf]
        return (prefix,tuple(r)),weight

    def score_history(self,hist):
        s=(N,()); total=self.const
        for x,(e,k) in enumerate(hist,1):
            z=self.step(x,s,e,k)
            assert z is not None,(x,s,e,k,self.marks)
            s,v=z;total+=v
        assert s[0]!=N and not s[1]
        return total

    def polynomial(self,mod=None,q=None):
        """q=None: exact histogram; otherwise evaluate at nonzero q modulo mod."""
        n=self.n; init=(N,());peak=1; visited=0
        if q is None:
            dp={init:Counter({self.const:1})}
        else:
            assert mod is not None and q%mod!=0
            dp={init:pow(q,self.const,mod)}
        for x in range(1,n+1):
            nxt={}
            for s,p in dp.items():
                h=len(s[1]);visited+=1
                for e in range(4):
                    for k in range(h+1 if e in (OPEN,SINGLE) else h):
                        z=self.step(x,s,e,k)
                        if z is None:continue
                        t,v=z
                        if q is None:
                            c=nxt.setdefault(t,Counter())
                            for j,num in p.items():c[j+v]+=num
                        else:nxt[t]=(nxt.get(t,0)+p*pow(q,v,mod))%mod
            dp=nxt;peak=max(peak,len(dp))
        if q is None:
            out=Counter()
            for (p,r),c in dp.items():
                assert not r and p!=N
                out.update(c)
        else:out=sum(dp.values())%mod
        return out,peak,visited


class ChamberTransfer(Transfer):
    """Use relative marker order, not actual boundary ranks: just 24 chambers.

    At rank x choose either an unmarked rank in the current chamber gap or
    the next of the four distinguished boundary roles. The marker-progress
    counter is part of the transfer state. This enumerates all rank tuples
    in the chamber simultaneously.
    """
    def __init__(self,n,order,W):
        self.n=n;self.order=order;self.W=W
        self.marks=marks=tuple(2*(order.index(i)+1) for i in range(4))
        self.a,self.b,self.c,self.d=a,b,c,d=marks
        self.P,self.S,self.T=W[:6],W[6:12],W[12:18]
        self.const=W[48+(a>d)]-self.T[5]*((a>b)+(c>d))
        p,z=pair_data(W[30:36],a,a,d,a<b,False);self.const+=z
        q,z=pair_data(W[42:48],d,a,d,c<d,True);self.const+=z
        self.local={}
        for v in range(1,10):
            unary=0
            if v not in (a,d):unary+=W[18+typ(a,v,d)]
            if v not in (a,b):unary+=W[24+typ(a,b,v)]
            if v not in (c,d):unary+=W[36+typ(v,c,d)]
            self.local[v]=tuple(unary+pair_increment(p,v,e)+pair_increment(q,v,e) for e in range(4))

    def chamber_polynomials(self,mod=None,q=None, all_orders=False):
        Nmax=self.n;init=(0,N,());peak=1;visited=0
        if q is None:dp={init:Counter({self.const:1})}
        else:
            assert mod is not None and q%mod!=0
            dp={init:pow(q,self.const,mod)}
        out={}
        for x in range(1,Nmax+1):
            nxt={}
            for (j,prefix,R),p in dp.items():
                h=len(R);visited+=1
                for marker in (0,1):
                    J=j+marker
                    if J>4 or 4-J>Nmax-x:continue
                    v=2*j+1+marker
                    for e in range(4):
                        inc=self.local[v][e]+(x-1)*(e in (OPEN,SINGLE))
                        for k in range(h+1 if e in (OPEN,SINGLE) else h):
                            z=self.advance(x,v,(prefix,R),e,k,inc)
                            if z is None:continue
                            (P,R2),w=z;t=(J,P,R2)
                            if q is None:
                                C=nxt.setdefault(t,Counter())
                                for score,num in p.items():C[score+w]+=num
                            else:nxt[t]=(nxt.get(t,0)+p*pow(q,w,mod))%mod
            dp=nxt;peak=max(peak,len(dp))
            if x>=4 and (all_orders or x==Nmax):
                if q is None:
                    hist=Counter()
                    for P in (S,L):hist.update(dp.get((4,P,()),{}))
                else:hist=sum(dp.get((4,P,()),0) for P in (S,L))%mod
                out[x]=hist
        return out,peak,visited

def all_chambers(n,W,mod=None,q=None,all_orders=False):
    result=defaultdict(Counter) if q is None else defaultdict(int)
    peak=0;states=0
    for order in permutations(range(4)):
        pol,p,s=ChamberTransfer(n,order,W).chamber_polynomials(mod,q,all_orders)
        peak=max(peak,p);states+=s
        for k,v in pol.items():
            if q is None:result[k].update(v)
            else:result[k]=(result[k]+v)%mod
    return dict(result),peak,states


def selftest(maxn=8,dpmax=6):
    rng=random.Random(80124169);W=[rng.randrange(-5,6) for i in range(50)]
    nwords=0; dpwords=0; peak=0;states=0
    for n in range(4,maxn+1):
        g=defaultdict(Counter)
        for w in permutations(range(1,n+1)):
            marks=w[:2]+w[-2:]; F=literal(w,W);h=history(w)
            x=Transfer(n,marks,W).score_history(h)
            assert F==x,(w,F,x,h)
            nwords+=1
            if n<=dpmax:g[marks][F]+=1
        for marks,hist in g.items():
            z,p,s=Transfer(n,marks,W).polynomial();assert z==hist,(n,marks,z,hist)
            z2,p2,s2=Transfer(n,marks,W).polynomial(1000000007,17)
            assert z2==sum(v*pow(17,j,1000000007) for j,v in hist.items())%1000000007
            dpwords+=sum(z.values());peak=max(p,peak);states+=s
        if n<=dpmax:
            z,p,s=all_chambers(n,W);want=Counter()
            for hist in g.values():want.update(hist)
            assert z[n]==want,(n,z,want)
            z2,p2,s2=all_chambers(n,W,1000000007,17)
            assert z2[n]==sum(v*pow(17,j,1000000007) for j,v in want.items())%1000000007
        print('PASS n',n,'path',nwords,'DP',dpwords,'fixed peak',peak,'fixed states',states,flush=True)
    return nwords,dpwords

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--maxn',type=int,default=8);ap.add_argument('--dpmax',type=int,default=6);args=ap.parse_args()
    selftest(args.maxn,args.dpmax)
