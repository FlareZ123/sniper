"""Opposite-parity coarse-anchor injection and determinized descriptor grammar.
Agent 92, issue #4168. Analytic theorem; this is a literal diagnostic and
polynomial relaxed upper-bound calculator. Stdlib only.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import comb, factorial
from random import Random
import argparse
from mask_bound92 import carries, histories, moves, initial, blocks, grammar
from h_alignment92 import falling, binom, orientation_tail


def descriptor(c,h,anchor):
    n=len(c);times=defaultdict(list)
    for i,(j,d,b) in enumerate(h):times[j].append(i)
    X={j for j,I in times.items() if c[j]==2 and all(h[i][2]>=n for i in I)}
    M={j for j,I in times.items() if c[j]==2 and h[I[0]][2]>=n and h[I[1]][2]<n}
    S={j for j,I in times.items() if c[j]==1 and h[I[0]][2]>=n}
    T=sorted(j for j,I in times.items() if c[j]==2 and all(h[i][2]<n for i in I))
    A=tuple(sorted(times[j][0] for j in M));U=tuple(sorted(times[j][0] for j in S))
    E=tuple(i for i,(j,d,b) in enumerate(h) if j in X and d%2==anchor)
    I=tuple(i for i,(j,d,b) in enumerate(h) if j not in X)
    R={j:k for k,j in enumerate(T)}
    # The unrecorded internal-only event has the anchor parity; no orientation bits.
    sig=tuple((k,R[h[i][0]]) for k,i in enumerate(I) if h[i][0] in R and h[i][1]%2!=anchor)
    return (A,U,E),sig


class DescriptorGrammar:
    """Count DISTINCT coarse descriptors in the relaxed primitive tiling grammar.

    All entry counts must be 0/2. Same necessary local label/cap tests as
    mask_bound92.grammar; cross-block label distinctness still relaxed.
    A segment between retained anchor-parity events or protected mixed opens
    has ALL anchor-parity events exterior. Its starting exterior rank and
    each prefix anchor count fix the rank for every candidate whole block.
    Boolean reachability determinizes the possible tilings of a segment.
    """
    def __init__(self,c,w):
        self.c=c;self.w=w;self.n=len(c);self.N=len(w);self.t=c.count(2)
        assert all(x in (0,2) for x in c)
        self.e,O,D,caps=initial(c);self.p=2*self.t-self.e
        N=self.N;n=self.n;e=self.e;w=self.w
        H=[d+i for i,d in enumerate(w)];B=blocks(w)
        self.internal=[any(j+d<n and j+d in O and d<=caps[d%2][j] for j in D) for d in w]
        minlater=[[None,None] for _ in range(N+1)]
        for i in range(N-1,-1,-1):
            minlater[i]=minlater[i+1].copy();pi=w[i]%2;v=minlater[i][pi]
            if v is None or w[i]<v:minlater[i][pi]=w[i]
        self.extblock={};self.mixed=set()
        for i in range(N):
            if w[i]<=0:continue
            for r in range(e):
                j=n+e-1-r-w[i]
                if j in D:
                    pi=1-w[i]%2;d=minlater[i+1][pi]
                    if d is not None and d<=caps[pi][j]:self.mixed.add((i,r))
                if i in B:
                    end,hs=B[i];ell=end-i+1
                    if r+ell<=e and all(n+e-1-r+i-v in D for v in hs):
                        self.extblock[i,r]=end+1
        self.valid=(N==2*self.t and sum(d%2 for d in w)==self.t and min(w,default=0)>=0)

    def count(self,anchor):
        if not self.valid:return {}
        N=self.N;e=self.e;p=self.p;w=self.w
        pref=[0]
        for d in w:pref.append(pref[-1]+(d%2==anchor))
        @lru_cache(maxsize=None)
        def segment(lo,r0):
            """All reachable boundary indices, each counted once, with
            the anchor parity entirely consumed by exterior-only pairs."""
            reach=[False]*(N+1);reach[lo]=True;out=[]
            for i in range(lo,N+1):
                if not reach[i]:continue
                r=r0+2*(pref[i]-pref[lo])
                if r>e or i-r>p:continue
                out.append((i,r))
                if i==N:continue
                if w[i]%2!=anchor and self.internal[i] and i-r<p:reach[i+1]=True
                j=self.extblock.get((i,r))
                if j is not None:reach[j]=True
            return tuple(out)
        layers=[defaultdict(int) for _ in range(N+1)]
        layers[0][(0,0,0)]=1;result=defaultdict(int)
        # lo is immediately after the previous barrier. The next barrier
        # or the terminal boundary specifies one unique descriptor segment.
        for lo in range(N+1):
            for (r0,a,b),f in layers[lo].items():
                x=a+b
                for i,r in segment(lo,r0):
                    if i==N:
                        if r==e and x<=min(p,e) and (p-x)%2==0:result[a,b]+=f
                        continue
                    if w[i]%2==anchor and self.internal[i] and i-r<p:
                        layers[i+1][r,a,b]+=f
                    if x<min(p,e) and (i,r) in self.mixed:
                        aa=a+(w[i]%2==0);bb=b+(w[i]%2==1)
                        layers[i+1][r+1,aa,bb]+=f
            layers[lo].clear()
        return dict(result)

    def brute(self,anchor):
        """Independent exponential tiling enumeration; deduplicate descriptors.
        For diagnostic only, never used by the polynomial bound."""
        N=self.N;e=self.e;p=self.p;w=self.w;out=defaultdict(set)
        def visit(i,r,A,E):
            if i==N:
                x=len(A)
                if r==e and x<=min(p,e) and (p-x)%2==0:
                    a=sum(w[j]%2==0 for j in A);out[a,x-a].add((A,E))
                return
            if self.internal[i] and i-r<p:visit(i+1,r,A,E)
            if len(A)<min(p,e) and (i,r) in self.mixed:visit(i+1,r+1,A+(i,),E)
            j=self.extblock.get((i,r))
            if j is not None:visit(j,r+j-i,A,E+tuple(k for k in range(i,j) if w[k]%2==anchor))
        if self.valid:visit(0,0,(),())
        return {k:len(v) for k,v in out.items()}


def descriptor_capacity(c,w,include_mask=True):
    """Bound by the smaller of the two opposite-parity descriptor counts,
    optionally intersected with the punctured full-mask bound, classwise.
    """
    G=DescriptorGrammar(c,w);d0=G.count(0);d1=G.count(1)
    M=grammar(c,w) if include_mask else {}
    out=0;byclass={}
    for a,b in d0.keys()&d1.keys():
        T=(G.p-a-b)//2
        v=min(d0[a,b]*falling(T+a,T),d1[a,b]*falling(T+b,T))
        if include_mask:v=min(v,M.get((a,b),0)*falling(T+min(a,b),T))
        out+=v;byclass[a,b]=v
    return out,byclass


def full_scalar(n,k,x):
    """Integer class bound, min of anchor parity choices and oriented even
    code for an even-anchor descriptor (from the previous checkpoint)."""
    if not 0<=x<=n or (n-x)%2:return 0
    T=(n-x)//2;z=n-k;ans=0
    for a in range(x+1):
        b=x-a;P=k-a-T
        if P<0 or a>k or b>n:continue
        base=binom(k,a)*binom(n,b)
        ev_oriented=factorial(T)*sum(binom(z,T-j)*binom(P,j)*2**j for j in range(min(T,P)+1))
        ev_anchor=binom(k-a,T)*min(falling(T+a,T),ev_oriented)
        od_anchor=binom(n-b,T)*falling(T+b,T)
        ans+=base*min(ev_anchor,od_anchor)
    return ans


def central_integer(n,k,x=None):
    """Sharper central exponent before taking an analytic asymptotic.
    Uses the orientation-free odd code with even exterior anchors.
    """
    m=n//2;eps=n%2;delta=k-m
    if not 0<=delta<=n-m:raise ValueError("requires m <= k <= n")
    B=orientation_tail(m,delta)
    def term(s):
        # The second term is absent if a>s is impossible (delta=0).
        fac=3**s*binom(delta+s,s)+(2**(delta+s)*B if delta>0 else 0)
        return factorial(m)//factorial(s)*binom(k,delta+s)*binom(n,s+eps)*fac
    if x is None:return sum(term(s) for s in range(m+1))
    if not 0<=x<=n or (x-eps)%2:return 0
    return term((x-eps)//2)


def audit(N,wide,grammar_n):
    C=Counter();examples=[]
    for n in range(1,N+1):
        for c in product(range(3),repeat=n):
            if not any(c) or c[0]==0 or c[-1]==0:continue
            q=carries(c)
            if any(x==0 and (i==0 or q[i-1]==0) for i,x in enumerate(c)):continue
            sigtab=[{},{}];pure=all(k!=1 for k in c);actual=defaultdict(Counter);desc=defaultdict(lambda:[defaultdict(set),defaultdict(set)])
            for h in histories(c):
                w=tuple(d for j,d,b in h)
                for pi in range(2):
                    G,sig=descriptor(c,h,pi);K=(w,G,sig)
                    assert K not in sigtab[pi],(c,w,pi,G,sig,sigtab[pi].get(K),h)
                    sigtab[pi][K]=h
                    if pure and n<=grammar_n:
                        a=sum(w[j]%2==0 for j in G[0]);b=len(G[0])-a
                        desc[w][pi][a,b].add(G)
                C['histories']+=1
                if pure and n<=grammar_n:actual[w][a,b]+=1
            C['states']+=1
            if pure and n<=grammar_n:
                p=sum(c)-q[n-1];target=factorial((p+1)//2)
                for w,D in actual.items():
                    G=DescriptorGrammar(c,w);U=grammar(c,w);M=0
                    for pi in range(2):
                        v=G.count(pi);ref=G.brute(pi)
                        assert v==ref,(c,w,pi,v,ref)
                        assert all(len(s)<=v.get(k,0) for k,s in desc[w][pi].items()),(c,w,pi,v,desc[w][pi])
                        assert all(v.get(k,0)<=u for k,u in U.items()),(c,w,pi,v,U)
                        C['descriptor checks']+=1
                    ub,bd=descriptor_capacity(c,w)
                    assert all(v<=bd.get(k,0) for k,v in D.items()),(c,w,D,bd)
                    M=sum(v*falling((p-a-b)//2+min(a,b),(p-a-b)//2) for (a,b),v in U.items())
                    assert sum(D.values())<=ub<=M
                    C['words']+=1
                    if ub<M:C['strict improvements']+=1
                    if ub<=target<M:
                        C['additional factorial certs']+=1
                        if len(examples)<5:examples.append((c,w,sum(D.values()),M,ub,target))
                    if all(j==2 for j in c):
                        k=n-w.count(0);byx=Counter()
                        for (a,b),v in D.items():byx[a+b]+=v
                        for x,v in byx.items():assert v<=full_scalar(n,k,x),(c,w,x,v,full_scalar(n,k,x))
        print('n',n,dict(C),flush=True)
    rng=Random(9204170)
    for _ in range(wide):
        n=rng.randrange(2,61);c=tuple(rng.randrange(3) for _ in range(n));nc=c;h=[]
        while any(nc):
            j,d,b,nc=rng.choice(moves(nc));h.append((j,d,b))
        for pi in range(2):descriptor(c,h,pi)
        C['wide']+=1
    for n in range(1,41):
        for k in range(n//2,n+1):
            for x in range(n%2,n+1,2):assert full_scalar(n,k,x)<=central_integer(n,k,x),(n,k,x)
    print('PASS',dict(C),'examples',examples,flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=6);p.add_argument('--wide',type=int,default=1000);p.add_argument('--grammar-n',type=int,default=6)
    a=p.parse_args();audit(a.n,a.wide,a.grammar_n)
