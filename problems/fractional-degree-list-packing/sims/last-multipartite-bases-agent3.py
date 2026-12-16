"""Finite exact certificates for K_{3,1^4} and K_{2,2,1^2}."""
from itertools import product, permutations, combinations
from fractions import Fraction as F
from random import Random
from math import lcm
from functools import lru_cache
from collections import Counter
from time import time
import sys
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix

def profiles(ds, syms):
    n=len(ds); M=1<<n
    maps=[[sum((1<<p[i]) for i in range(n) if (m>>i)&1)-1 for m in range(1,M)] for p in syms]
    def rec(m,rem,counts):
        if m==M:
            if not any(rem) and all(counts<=tuple(counts[i] for i in mp) for mp in maps):yield counts
            return
        kmax=min(rem[i] for i in range(n) if (m>>i)&1)
        for k in range(kmax+1):
            yield from rec(m+1,tuple(rem[i]-k*((m>>i)&1) for i in range(n)),counts+(k,))
    yield from rec(1,tuple(ds),())

def lists_from_profile(counts,n=4):
    L=[[] for _ in range(n)];j=0
    for m,c in enumerate(counts,1):
        for _ in range(c):
            for i in range(n):
                if (m>>i)&1:L[i].append(j)
            j+=1
    return L

class Test:
    def __init__(self,L,kind,seed):
        self.L=L;self.kind=kind;self.rng=Random(seed);self.a=3 if kind=='split' else 2
        self.U=sorted(set(sum(L,[])));self.leaves=[sum(1<<j for j in c) for c in combinations(self.U,4)]
        self.leaf_index={m:i for i,m in enumerate(self.leaves)}
        self.submasks={};self.supers={}
        self.families=[];self.nlp=0;self.nrandom=0
        self.adj=[(i,j) for i in range(4) for j in range(i) if kind=='split' or (i,j)!=(1,0)]
        self.states=None
    def subs(self,m):
        if m not in self.submasks:
            t=m;ss=[]
            while t:ss.append(t);t=(t-1)&m
            self.submasks[m]=tuple(ss)
        return self.submasks[m]
    def supermask(self,m):
        if m not in self.supers:
            n=m.bit_count();out=0
            for c in combinations([j for j in self.U if not (m>>j)&1],4-n):
                w=m|sum(1<<j for j in c);out|=1<<self.leaf_index[w]
            self.supers[m]=out
        return self.supers[m]
    def badmask(self,dist,N):
        cnt=Counter()
        for cols,p in dist:
            m=sum(1<<c for c in set(cols))
            for s in self.subs(m):cnt[s]+=p
        M=0
        for s,p in cnt.items():
            if 4*p>N*(4-s.bit_count()):M|=self.supermask(s)
        return M
    def valid(self,dist,N,hit=()):
        assert all(isinstance(p,int) and p>0 for _,p in dist)
        assert sum(p for _,p in dist)==N
        cnt=Counter()
        for t,p in dist:
            assert all(t[i] in self.L[i] for i in range(4))
            assert all(t[i]!=t[j] for i,j in self.adj)
            for i,c in enumerate(t):cnt[i,c]+=p
        assert all(cnt[i,c]*len(L)==N for i,L in enumerate(self.L) for c in L)
        for W in hit:
            sub=self.subs(W);b=Counter()
            for t,p in dist:
                m=sum(1<<c for c in set(t))&W
                for s in self.subs(m):b[s]+=p
            if any(4*b[s]>N*(4-s.bit_count()) for s in sub):return False
        return True
    def matching(self,prev,L,rep):
        rng=self.rng;N=len(prev);slots=L*rep;rng.shuffle(slots);order=list(range(N));rng.shuffle(order)
        allow=[[j for j,x in enumerate(slots) if not (prev[i]>>x)&1] for i in range(N)]
        owner=[-1]*N
        def aug(i,seen):
            for j in allow[i]:
                if owner[j]<0:
                    owner[j]=i;return True
            for j in allow[i]:
                if j not in seen:
                    seen.add(j)
                    if aug(owner[j],seen):owner[j]=i;return True
            return False
        for i in order:
            if not aug(i,set()):return None
        row=[-1]*N
        for j,i in enumerate(owner):row[i]=slots[j]
        return row
    def randomlaw(self):
        rng=self.rng;L=self.L
        if self.kind=='split':
            N=12 if rng.random()<.8 else 24
            rows=[L[0]*(N//6)]
        else:
            N=20
            X,Y=set(L[0]),set(L[1]);C=sorted(X&Y);A=sorted(X-Y);B=sorted(Y-X);rng.shuffle(B)
            rows=[(C+A)*5,(C+B)*5]
        prev=[sum(1<<c for c in set(t)) for t in zip(*rows)]
        for i in range(len(rows),4):
            R=self.matching(prev,L[i],N//len(L[i]))
            if R is None:return None
            rows.append(R);prev=[p|(1<<c) for p,c in zip(prev,R)]
        dist=list(Counter(zip(*rows)).items())
        return dist,N
    def lplaw(self,hit):
        self.nlp+=1
        if self.states is None:
            self.states=[(t,sum(1<<c for c in set(t))) for t in product(*self.L) if all(t[i]!=t[j] for i,j in self.adj)]
        states=[(t,m) for t,m in self.states if all(m&W!=W for W in hit)]
        if not states:return None
        eq=[];rhs=[];ineq=[];upper=[]
        for i,L in enumerate(self.L):
            for c in L:
                eq.append([int(t[i]==c) for t,m in states]);rhs.append(F(1,len(L)))
        subsets=sorted(set(s for W in hit for s in self.subs(W) if s!=W))
        for s in subsets:
            row=[int(s&m==s) for t,m in states]
            if any(row):ineq.append(row);upper.append(F(4-s.bit_count(),4))
        sol=linprog(np.zeros(len(states)),A_eq=csr_matrix(eq),b_eq=list(map(float,rhs)),A_ub=csr_matrix(ineq) if ineq else None,b_ub=list(map(float,upper)) if ineq else None,bounds=(0,None),method='highs')
        if not sol.success:return None
        ps=[F(float(v)).limit_denominator(10000000) for v in sol.x]
        assert all(p>=0 for p in ps)
        assert all(sum(a*p for a,p in zip(row,ps))==b for row,b in zip(eq,rhs)),(self.L,hit,ps)
        assert all(sum(a*p for a,p in zip(row,ps))<=b for row,b in zip(ineq,upper)),(self.L,hit,ps)
        N=lcm(*(p.denominator for p in ps));dist=[(t,int(p*N)) for (t,m),p in zip(states,ps) if p]
        return dist,N
    def hitting(self):
        F=tuple(sorted(set(self.families),key=lambda x:(x.bit_count(),x)))
        @lru_cache(None)
        def rec(F,k):
            if not F:return ()
            if k<=0 or not F[0]:return None
            if k==1:
                m=F[0]
                for x in F[1:]:m&=x
                if not m:return None
                return ((m&-m).bit_length()-1,)
            U=0;n=0
            for x in F:
                if not x&U:
                    U|=x;n+=1
                    if n>k:return None
            S=F[0]
            while S:
                b=S&-S;S-=b
                ret=rec(tuple(x for x in F if not x&b),k-1)
                if ret is not None:return (b.bit_length()-1,)+ret
            return None
        return rec(F,self.a)
    def run(self):
        hit=();Nmax=0
        for _ in range(500):
            W=tuple(self.leaves[i] for i in hit)
            dist=None
            for tries in range(25):
                pair=self.randomlaw();self.nrandom+=1
                if pair is not None and self.valid(*pair,hit=W):dist,N=pair;break
            if dist is None:
                pair=self.lplaw(W)
                if pair is None:raise AssertionError(('no exact witness',self.L,W))
                dist,N=pair
            assert self.valid(dist,N,hit=W)
            M=self.badmask(dist,N)
            assert all(not (M>>i)&1 for i in hit)
            self.families.append(M);Nmax=max(Nmax,N)
            hit=self.hitting()
            if hit is None:return len(self.families),self.nlp,Nmax
        raise RuntimeError(('certificate search exceeded budget',self.L,hit))

if __name__=='__main__':
    kind=sys.argv[1];assert kind in ('split','pair')
    start=time();maxf=0;maxN=0;total_lp=0;total_rand=0;n=0
    if kind=='split':ds=[6]*4;syms=list(permutations(range(4)));expected=3117
    else:ds=[4,4,5,5];syms=[(a,b,c,d) for a,b in [(0,1),(1,0)] for c,d in [(2,3),(3,2)]];expected=2304
    for co in profiles(ds,syms):
        n+=1;L=lists_from_profile(co);assert list(map(len,L))==ds
        t=Test(L,kind,12345+n);nf,nlp,Nmax=t.run()
        maxf=max(maxf,nf);maxN=max(maxN,Nmax);total_lp+=nlp;total_rand+=t.nrandom
        if n%100==0:print('at',n,'maxF',maxf,'LP',total_lp,'rand',total_rand,'maxN',maxN,'sec',round(time()-start,1),flush=True)
    assert n==expected
    print(kind,n,'profiles','fails',0,'maxF',maxf,'LP',total_lp,'random',total_rand,'maxN',maxN,'seconds',time()-start,flush=True)
