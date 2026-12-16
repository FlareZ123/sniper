#!/usr/bin/env python3
"""Positive bounded-fan-in circuit for the constant-weight slice odometer.
No external dependencies. Run with Python 3; optional --large counts larger DAGs.
The implementation uses a Batcher network (not the asymptotic AKS network).
"""
from itertools import combinations
from math import comb
import argparse

class DAG:
    def __init__(self, m):
        self.m = m
        self.gates = [('in', i, i) for i in range(m)]
        self.zero, self.one = len(self.gates), len(self.gates)+1
        self.gates.extend([('const',0,0), ('const',1,1)])
    def gate(self, op, a, b):
        assert 0 <= a < len(self.gates) and 0 <= b < len(self.gates)
        idx = len(self.gates)
        self.gates.append((op,a,b))
        return idx
    def A(self,a,b): return self.gate('and',a,b)
    def O(self,a,b): return self.gate('or',a,b)
    def const(self,v): return (self.one,self.zero) if v else (self.zero,self.one)
    def AND(self,a,b): return self.A(a[0],b[0]),self.O(a[1],b[1])
    def OR(self,a,b): return self.O(a[0],b[0]),self.A(a[1],b[1])
    def NOT(self,a): return a[1],a[0]
    def XOR(self,a,b): return self.OR(self.AND(a,self.NOT(b)),self.AND(self.NOT(a),b))
    def mux(self,c,a,b): return self.OR(self.AND(c,a),self.AND(self.NOT(c),b))
    def eval(self, inp, out):
        assert len(inp)==self.m
        v=list(inp)
        for op,a,b in self.gates[self.m:]:
            v.append(a if op=='const' else (v[a]&v[b] if op=='and' else v[a]|v[b]))
        return tuple(v[i] for i in out)
    def game_size(self,out): return len(self.gates)+len(out)

def comparators(n):
    """Bitonic sorting network; n a power of two; final ascending."""
    assert n > 0 and n & (n-1)==0
    k=2
    while k<=n:
        j=k//2
        while j:
            for i in range(n):
                h=i^j
                if h>i: yield i,h,(i&k)==0
            j//=2
        k*=2

def slice_rails(g,x,k):
    b=len(x); n=1 << (b-1).bit_length()
    w=list(x)+[g.zero]*(n-b)
    steps=[]
    for i,j,asc in comparators(n):
        a,c=w[i],w[j]; lo,hi=g.A(a,c),g.O(a,c)
        w[i],w[j]=(lo,hi) if asc else (hi,lo)
        steps.append((a,c,lo,hi))
    neg={w[i]:g.one if i<n-k else g.zero for i in range(n)}
    # Distinct output wire IDs except n=1; comparator nodes never dedup.
    for a,c,lo,hi in reversed(steps):
        # For constant padded input multiple assignments give the same value
        # on the legal slice; nonconstant wire IDs are used only once per layer.
        na=g.O(neg[hi],g.A(c,neg[lo])); nc=g.O(neg[hi],g.A(a,neg[lo]))
        neg[a]=na; neg[c]=nc
    return [(v,neg[v]) for v in x]

def lex_successor(g,x,k):
    """Cyclic lexicographic successor, using ordinary logic in dual rails."""
    b=len(x); x=slice_rails(g,x,k)
    # Rightmost adjacent 01. Rightward flags determine the unique pivot.
    seen=g.const(False); pivot=[None]*b; after=[None]*b
    pivot[-1]=g.const(False)
    for i in range(b-2,-1,-1):
        candidate=g.AND(g.NOT(x[i]),x[i+1])
        pivot[i]=g.AND(candidate,g.NOT(seen)); seen=g.OR(seen,candidate)
    maxword=g.NOT(seen)
    pref=g.const(False)
    for i in range(b):
        after[i]=pref
        pref=g.OR(pref,pivot[i])
    # Count ones strictly to the right of pivot. Binary counter, O(b log b).
    q=b.bit_length(); count=[g.const(False)]*q
    for a,z in zip(after,x):
        c=g.AND(a,z)
        nxt=[]
        for d in count:
            nxt.append(g.XOR(d,c)); c=g.AND(d,c)
        count=nxt
    def ge(n):
        # Threshold of binary encoded count. Equality or greater,
        # scanning least to most significant bits.
        v=g.const(True)
        for i,d in enumerate(count):
            v=g.AND(d,v) if (n>>i)&1 else g.OR(d,v)
        return v
    out=[]
    for j in range(b):
        unchanged=g.AND(g.NOT(g.OR(after[j],pivot[j])),x[j])
        newtail=g.AND(after[j],ge(b-j+1)) if b-j+1 < (1<<q) else g.const(False)
        y=g.OR(pivot[j],g.OR(unchanged,newtail))
        out.append(g.mux(maxword,g.const(j>=b-k),y))
    return out,maxword

def build(b,t,k=None,pad=0):
    assert b>=2 and t>=1
    if k is None: k=b//2
    assert 0<k<b
    q=(t-1).bit_length(); m=b*t+2*q+2+pad; g=DAG(m)
    phase=[(b*t+2*i,b*t+2*i+1) for i in range(q)]
    c=(b*t+2*q,b*t+2*q+1)
    iszero=g.const(True); islast=g.const(True)
    for i,d in enumerate(phase):
        iszero=g.AND(iszero,g.NOT(d)); islast=g.AND(islast,d if ((t-1)>>i)&1 else g.NOT(d))
    e=g.OR(c,iszero)
    succ,mx=lex_successor(g,list(range(b)),k)
    head=[g.O(g.A(e[0],s[0]),g.A(e[1],i)) for i,s in enumerate(succ)]
    carry=g.AND(e,mx)
    inc=g.const(True); phout=[]
    for d in phase:
        bit=g.XOR(d,inc); inc=g.AND(d,inc)
        phout.extend(g.AND(g.NOT(islast),bit))
    out=list(range(b,b*t))+head+phout+list(carry)+[g.zero]*pad
    assert len(out)==m
    return g,out

def wordlist(b,k):
    out=[]
    for ones in combinations(range(b),k):
        w=[0]*b
        for i in ones:w[i]=1
        out.append(tuple(w))
    return sorted(out)

def rails(n,q):
    return tuple(v for i in range(q) for v in ((n>>i)&1,1-((n>>i)&1)))

def check_successor(b,k):
    g=DAG(b); y,mx=lex_successor(g,list(range(b)),k)
    out=[v for p in y for v in p]+list(mx)
    words=wordlist(b,k)
    for i,w in enumerate(words):
        nxt=words[(i+1)%len(words)]
        expected=tuple(v for x in nxt for v in (x,1-x))+(int(i+1==len(words)),int(i+1!=len(words)))
        assert g.eval(w,out)==expected,(b,k,w,g.eval(w,out),expected)
    return len(words)

def check_period(b,t,k=None):
    if k is None:k=b//2
    w=wordlist(b,k); Q=len(w); q=(t-1).bit_length()
    g,out=build(b,t,k,pad=1); start=w[0]*t+rails(0,q)+(1,0,0); x=start
    seen=set(); P=t*Q**t
    for step in range(P):
        assert x not in seen; seen.add(x)
        p=step%t
        assert x[b*t:b*t+2*q]==rails(p,q)
        if p==0:
            value=sum(w.index(x[j*b:(j+1)*b])*Q**j for j in range(t))
            assert value==step//t
        x=g.eval(x,out)
    assert x==start
    return P,g.game_size(out)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--large',action='store_true'); a=ap.parse_args()
    n=sum(check_successor(b,k) for b in range(2,11) for k in range(1,b))
    print('all fixed-weight inputs checked:',n)
    for b,t in [(2,1),(2,2),(2,3),(2,4),(3,3),(4,2),(4,3),(5,2),(6,2)]:
        print('b,t,period,vertices:',b,t,*check_period(b,t))
    if a.large:
        for b,t in [(32,25),(128,64),(512,100)]:
            g,out=build(b,t);print('size example: m,K,b,t',g.m,g.game_size(out),b,t)
