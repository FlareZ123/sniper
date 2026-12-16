#!/usr/bin/env python3
"""Exact rank-order run automaton for the full narrow MAK correction class.

Weights are 50 integers, P,S,T,E,LA,LB,RA,RB (six lexicographic
order types each), then EP(<,>). No external dependencies.

Every path is a permutation of length >=4. Shape 4 means >=4, with
four mandatory marks (first,second,penultimate,last) and optional
bulk events between the second and penultimate. For shape <=3 all
letters are marked. The state has no absolute rank or length.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations, product
from math import comb, isqrt
import argparse, random

TYPES = tuple(permutations((1,2,3)))
TYPE = {p:i for i,p in enumerate(TYPES)}
P,S,T,E,LA,LB,RA,RB = range(0,48,6)
ORDERS = tuple(permutations(range(4)))

def typ(a,b,c):
    assert len({a,b,c})==3
    return TYPE[(1+(b<a)+(c<a),1+(a<b)+(c<b),1+(a<c)+(b<c))]

def literal(w, weights):
    n=len(w); a,b,c,d=w[0],w[1],w[-2],w[-1]
    m=sum(1+sum(y<x for y in w[i+2:])+sum(y<z for y in w[:i])
          for i,(x,z) in enumerate(zip(w,w[1:])) if x>z)
    W=weights
    h=W[P+typ(*w[:3])]+W[S+typ(*w[-3:])]+W[48+(a>d)]
    h+=sum(W[T+typ(*w[i:i+3])] for i in range(1,n-3))
    h+=sum(W[E+typ(a,y,d)] for y in w[1:-1])
    h+=sum(W[LA+typ(a,b,y)] for y in w[2:])
    h+=sum(W[RA+typ(y,c,d)] for y in w[:-2])
    h+=sum(W[LB+typ(a,w[i],w[i+1])] for i in range(1,n-1))
    h+=sum(W[RB+typ(w[i],w[i+1],d)] for i in range(n-2))
    return m+h

def shapes(r, n=None):
    for sh in product((1,2,3,4),repeat=r):
        if sum(sh)<4: continue
        if n is not None and (sum(sh)>n or (4 not in sh and sum(sh)!=n)): continue
        yield sh

def anchor_events(sh):
    r=len(sh)
    vals=((0,1),(0,2) if sh[0]>=2 else (1,1),
          (r-1,sh[-1]-1) if sh[-1]>=2 else (r-2,sh[-2]),
          (r-1,sh[-1]))
    assert len(set(vals))==4
    return {v:i for i,v in enumerate(vals)}

def pair_weight(W,old,new,asc):
    # Tags are 3*comparison_to_a+comparison_to_d, each comparison
    # 0=less, 1=equal, 2=greater. The mutual order is known.
    a0,d0=divmod(old,3); a1,d1=divmod(new,3)
    def ptype(x,y,anchor_first):
        assert x!=1 and y!=1
        # Put the anchor at value 2. Choose two other distinct ranks
        # on the indicated sides; orientation determines their order.
        if x==y:
            lo,hi=(0,1) if x==0 else (3,4)
            u,v=(lo,hi) if asc else (hi,lo)
        else:
            u,v=(0 if x==0 else 4),(0 if y==0 else 4)
            assert (u<v)==asc
        return typ(2,u,v) if anchor_first else typ(u,v,2)
    h=0
    if a0!=1 and a1!=1: h+=W[LB+ptype(a0,a1,True)]
    if d0!=1 and d1!=1: h+=W[RB+ptype(d0,d1,False)]
    return h

class Automaton:
    def __init__(self,sh,order,weights):
        self.sh=tuple(sh); self.r=len(sh); self.order=tuple(order); self.W=tuple(weights)
        self.roles=anchor_events(sh)
        self.positions={a:i for i,a in enumerate(order)}
        self.av=tuple(2*self.positions[a]+1 for a in range(4))
        self.start=tuple((0,9,9,2) for _ in sh)
        # T is first counted on all triples, then P/S replace its endpoint terms.
        self.const=weights[48+(self.positions[0]>self.positions[3])]
        self.const+=sum(weights[T+TYPE[(3,2,1)]] for i in range(1,self.r-1) if sh[i]==1)
        self.cross_prefix=None; self.cross_suffix=None
        if sh[0]>=3:
            self.const+=weights[P]-weights[T]
        elif sh[0]==2:
            self.cross_prefix=(0,2)
        elif sh[1]>=2:
            self.cross_prefix=(0,1)
        else:
            self.const+=weights[P+5]-weights[T+5]
        if sh[-1]>=3:
            self.const+=weights[S]-weights[T]
        elif sh[-1]==2:
            self.cross_suffix=(self.r-2,1)
        elif sh[-2]>=2:
            self.cross_suffix=(self.r-2,2)
        else:
            self.const+=weights[S+5]-weights[T+5]
        # Precompute unary increments indexed by the surrogate value of x.
        self.tags=[]; self.unary=[]
        a,b,c,d=self.av
        for x in range(9):
            tag=3*((x>a)-(x<a)+1)+((x>d)-(x<d)+1)
            self.tags.append(tag)
            val=0
            if x not in (a,d): val+=weights[E+typ(a,x,d)]
            if x not in (a,b): val+=weights[LA+typ(a,b,x)]
            if x not in (c,d): val+=weights[RA+typ(x,c,d)]
            self.unary.append(val)
        # Valid pair weight lookups on admissible tags. Other tags aren't used.
        self.pair={}
        allowed=set(self.tags)
        for u,v,asc in product(allowed,allowed,(False,True)):
            try: self.pair[u,v,asc]=pair_weight(weights,u,v,asc)
            except AssertionError: pass
    def terminal(self,state):
        return all(s[0]==l for s,l in zip(state,self.sh))
    def measure(self,state):
        # Bulk transitions preserve stages, but increase at least one comparison
        # tag if they aren't loops. Mandatory transitions increase stage sum.
        return (sum(s[0] for s in state),sum(s[2] if s[2]!=9 else -1 for s in state))
    def successors(self,state):
        stages=tuple(s[0] for s in state); sh=self.sh; W=self.W; r=self.r
        seen=sum(stages[i]>=j for i,j in self.roles)
        U=stages.count(0); earlier_active=0
        for i,(phase,first,prev,penbit) in enumerate(state):
            if phase==sh[i]: continue
            for bulk in ((False,True) if sh[i]==4 and phase==2 else (False,)):
                newphase=phase+int(not bulk)
                marker=self.roles.get((i,newphase)) if not bulk else None
                if marker is not None:
                    if seen>=4 or self.order[seen]!=marker: continue
                    x=2*seen+1
                else: x=2*seen
                last=(newphase==sh[i]); first_event=(phase==0)
                if last and i+1<r and stages[i+1]==0: continue
                tag=self.tags[x]
                delta=U-int(first_event)+earlier_active+self.unary[x]
                if phase>=1: delta+=self.pair[prev,tag,True]
                if phase>=2: delta+=W[T] # all-in-run increasing triple
                if not bulk and sh[i]>=2 and newphase==sh[i]-1:
                    penbit_new=int(i+1<r and stages[i+1]>0)
                else: penbit_new=penbit
                if last and i+1<r:
                    delta+=self.pair[tag,state[i+1][1],False]
                    def cross(which,t):
                        v=W[T+t]
                        if self.cross_prefix==(i,which): v+=W[P+t]-W[T+t]
                        if self.cross_suffix==(i,which): v+=W[S+t]-W[T+t]
                        return v
                    if sh[i]>=2:
                        assert penbit_new in (0,1)
                        # last two in run i, first in run i+1
                        delta+=cross(2,TYPE[(2,3,1)] if penbit_new else TYPE[(1,3,2)])
                    if sh[i+1]>=2:
                        # last in run i, first two in run i+1
                        delta+=cross(1,TYPE[(3,1,2)] if stages[i+1]>=2 else TYPE[(2,1,3)])
                ns=state[:i]+((newphase,tag if first_event else first,tag,penbit_new),)+state[i+1:]
                assert ns==state or self.measure(ns)>self.measure(state)
                yield ns,delta,i,bulk
            earlier_active+=int(0<phase<sh[i])
    def trace(self,w):
        # Follow the unique increasing-rank run word for this permutation.
        runs=[[]]
        for x in w:
            if runs[-1] and x<runs[-1][-1]: runs.append([])
            runs[-1].append(x)
        assert tuple(min(4,len(run)) for run in runs)==self.sh
        labels={x:(i,j) for i,run in enumerate(runs) for j,x in enumerate(run)}
        s=self.start; cost=self.const; nonloops=0; basecost=self.const; baselen=0
        for x in sorted(w):
            i,j=labels[x]; bulk=len(runs[i])>=4 and 2<=j<len(runs[i])-2
            candidates=[(v,e) for v,e,ri,bb in self.successors(s) if (ri,bb)==(i,bulk)]
            assert len(candidates)==1,(w,x,i,bulk,candidates)
            v,e=candidates[0]
            cost+=e
            if v!=s: nonloops+=1; basecost+=e; baselen+=1
            s=v
        assert self.terminal(s)
        assert nonloops<=6*self.r
        return cost,basecost,baselen
    def histogram(self,n):
        # Exact fixed-n DP. Absolute length is used only to truncate the series.
        dp={self.start:Counter({self.const:1})}
        for j in range(n):
            nxt={}
            for s,poly in dp.items():
                for v,e,_,_ in self.successors(s):
                    if sum(l-a[0] for l,a in zip(self.sh,v))>n-j-1: continue
                    if v not in nxt:nxt[v]=Counter()
                    out=nxt[v]
                    for d,c in poly.items():out[d+e]+=c
            dp=nxt
        out=Counter()
        for s,poly in dp.items():
            if self.terminal(s):out.update(poly)
        return out
    def minimum_baseline(self):
        """Minimum over nonloop paths, and an attaining run word (or None)."""
        @lru_cache(None)
        def dist(state):
            if self.terminal(state):return (0,())
            best=None
            for v,e,i,_ in self.successors(state):
                if v==state:continue
                tail=dist(v)
                if tail is None:continue
                candidate=(e+tail[0],(i,)+tail[1])
                if best is None or candidate<best:best=candidate
            return best
        ans=dist(self.start)
        if ans is None:return None
        value,word=ans
        runs=[[] for _ in self.sh]
        for rank,i in enumerate(word,1):runs[i].append(rank)
        w=tuple(x for run in runs for x in run)
        assert literal(w,self.W)==self.const+value
        return self.const+value,w

    def low_series(self,k):
        """Return Counter[(score,z_shift,pole_exponent)] -> multiplicity.

        Represents the exact coefficients q^0..q^k of the length-score
        series of this shape and anchor order. Assumes every viable loop
        has nonnegative cost and every completed permutation has F>=0;
        raises ValueError upon detecting a violation. Uses reduced costs
        to avoid incorrect truncation of negative partial scores.
        """
        @lru_cache(None)
        def succ(s): return tuple(self.successors(s))
        @lru_cache(None)
        def dist(s):
            if self.terminal(s):return 0
            vals=[]
            for v,e,_,_ in succ(s):
                if v==s:continue
                d=dist(v)
                if d is not None:vals.append(e+d)
            if not vals:return None
            if any(v==s and e<0 for v,e,_,_ in succ(s)):
                raise ValueError('negative viable loop')
            return min(vals)
        d0=dist(self.start)
        if d0 is None:return Counter(),dist.cache_info().currsize
        initial=self.const+d0
        if initial<0:raise ValueError(('negative baseline',initial))
        if initial>k:return Counter(),dist.cache_info().currsize
        @lru_cache(None)
        def recur(s,budget):
            if self.terminal(s):return Counter({(0,0,0):1})
            d=dist(s)
            base=Counter(); loops=[]
            for v,e,_,_ in succ(s):
                if v==s:loops.append(e);continue
                dv=dist(v)
                if dv is None:continue
                red=e+dv-d;assert red>=0
                if red>budget:continue
                for (a,b,c),cnt in recur(v,budget-red).items():
                    base[a+red,b+1,c]+=cnt
            if not loops:return base
            assert min(loops)>=0 and len(set(loops))==len(loops)
            zero=int(0 in loops); pos=tuple(e for e in loops if e>0)
            # Loop-only factor. j positive letters can be interleaved with
            # any number of zero letters, giving pole exponent j+1 if zero.
            loop=Counter({(0,0,zero):1}); power=Counter({0:1}); j=0
            while pos and power:
                j+=1;nxt=Counter()
                for a,cnt in power.items():
                    for e in pos:
                        if a+e<=budget:nxt[a+e]+=cnt
                power=nxt
                for a,cnt in power.items():loop[a,j,zero*(j+1)]+=cnt
            out=Counter()
            for (a,b,c),cnt in base.items():
                for (aa,bb,cc),ccnt in loop.items():
                    if a+aa<=budget:out[a+aa,b+bb,c+cc]+=cnt*ccnt
            return out
        out=Counter({(a+initial,b,c):cnt for (a,b,c),cnt in recur(self.start,k-initial).items()})
        return out,dist.cache_info().currsize

def shape_order(w):
    runs=[1]
    for a,b in zip(w,w[1:]):
        if a<b:runs[-1]+=1
        else:runs.append(1)
    anchors=(w[0],w[1],w[-2],w[-1])
    return tuple(min(4,l) for l in runs),tuple(sorted(range(4),key=anchors.__getitem__))

def full_hist(n,W):
    out=Counter()
    for r in range(1,n+1):
        for sh in shapes(r,n):
            for o in ORDERS:out.update(Automaton(sh,o,W).histogram(n))
    return out

def series_fixed_runs(r,k,W):
    out=Counter(); states=0
    for sh in shapes(r):
        for o in ORDERS:
            sub,num=Automaton(sh,o,W).low_series(k)
            out.update(sub);states+=num
    return out,states

def length_coefficient(series,n,k):
    total=0
    for (a,b,c),cnt in series.items():
        if a!=k or n<b:continue
        if c==0:total+=cnt*(n==b)
        else:total+=cnt*comb(n-b+c-1,c-1)
    return total

def homogeneous_slopes(W):
    # 120 ordered four-marker chamber/gap slopes, for insertion of
    # a long increasing block between the first two and last two letters.
    out=[]
    for order in ORDERS:
        a,b,c,d=tuple(2*order.index(i)+1 for i in range(4))
        for gap in range(5):
            y=2*gap
            # Adjacent bulk letters all in the same gap. Use fractions
            # via doubling the anchors and choosing y,y+1.
            aa,bb,cc,dd=2*a,2*b,2*c,2*d; u,v=2*y,2*y+1
            h=(W[T]+W[E+typ(a,y,d)]+W[LA+typ(a,b,y)]+W[RA+typ(y,c,d)]
                +W[LB+typ(aa,u,v)]+W[RB+typ(u,v,dd)])
            m=int(a>b and a>y)+int(c>d and d>y)+int(b>y)
            out.append((order,gap,h+m))
    return out

def chamber_bounds(W):
    """F(base) >= choose(r,2) - (6r-4)*B + C for each marker order."""
    bounds=[]
    for o in ORDERS:
        A=Automaton((4,),o,W)
        a,b,c,d=A.av
        U=min(A.unary[x] for x in range(0,9,2))
        marked=sum(A.unary[x] for x in (a,b,c,d))
        ordinary=set(A.tags[x] for x in range(0,9,2))
        v=min(A.pair[x,y,asc] for x,y,asc in product(ordinary,ordinary,(False,True))
              if (x,y,asc) in A.pair)
        boundary=A.pair[A.tags[a],A.tags[b],a<b]+A.pair[A.tags[c],A.tags[d],c<d]
        t=min(W[T:T+6]); B=max(0,-(t+U+v))
        C=(marked+boundary+W[48+(a>d)]+min(W[P:P+6])+min(W[S:S+6])+v)
        bounds.append((o,B,C))
    return bounds

def run_bound(W,k):
    """Largest possible run count for F<=k, assuming homogeneous slopes >=0."""
    rmax=0
    for _,B,C in chamber_bounds(W):
        # r^2-(12B+1)r+8B+2C-2k <=0.
        t=12*B+1; disc=t*t-4*(8*B+2*C-2*k)
        if disc<0:continue
        r=(t+isqrt(disc))//2
        if r>=1 and comb(r,2)-(6*r-4)*B+C<=k:rmax=max(rmax,r)
    return rmax

def negative_witness(W):
    """Exact all-length lower-range decision. None iff F>=0 for n>=4.

    This is exponential in the finite run bound; no practical polynomial
    claim in coefficient bit size. The returned word is directly checkable.
    """
    for order,gap,slope in homogeneous_slopes(W):
        if slope>=0:continue
        a,b,c,d=tuple(2*order.index(i)+1 for i in range(4))
        def word(m):
            # Insert m distinct increasing values in the chosen open gap.
            vals=(a*(m+1),b*(m+1),c*(m+1),d*(m+1))
            raw=vals[:2]+tuple(2*gap*(m+1)+i for i in range(m))+vals[2:]
            rank={v:i for i,v in enumerate(sorted(raw),1)}
            return tuple(rank[v] for v in raw)
        w=word(3); m=3+max(0,literal(w,W)//(-slope)+1)
        w=word(m);assert literal(w,W)<0
        return w
    for r in range(1,run_bound(W,-1)+1):
        for sh in shapes(r):
            for o in ORDERS:
                x=Automaton(sh,o,W).minimum_baseline()
                if x is not None and x[0]<0:return x[1]
    return None

def reversed_negative(W):
    """Correction of N-F(reverse(w)) = M(w)-H(reverse(w))."""
    out=[0]*50
    for i,j in ((P,S),(S,P),(T,T),(E,E),(LA,RA),(RA,LA),(LB,RB),(RB,LB)):
        for k,p in enumerate(TYPES):out[i+k]=-W[j+TYPE[p[::-1]]]
    out[48],out[49]=-W[49],-W[48]
    return tuple(out)

def target_series(k):
    """Exact coefficient q^k in sum_{n>=4} [n]! z^n, Newton expansion."""
    n0=max(4,k); h=[1]; vals={}
    for n in range(1,n0+k+1):
        h=[sum(h[j-i] for i in range(min(n,j+1)) if j-i<len(h))
           for j in range(min(k+1,len(h)+n-1))]
        vals[n]=h[k] if k<len(h) else 0
    out=Counter({(k,n,0):vals[n] for n in range(4,n0) if vals[n]})
    row=[vals[n] for n in range(n0,n0+k+1)]
    for j in range(k+1):
        if row[0]:out[k,n0+j,j+1]+=row[0]
        row=[b-a for a,b in zip(row,row[1:])]
    return out

def common_numerator(series,k,D):
    out=Counter()
    for (a,b,c),cnt in series.items():
        if a!=k:continue
        assert c<=D
        for i in range(D-c+1):out[b+i]+=cnt*(-1)**i*comb(D-c,i)
    return {i:c for i,c in out.items() if c}

def equal_score_series(series,k):
    target=target_series(k)
    D=max([k+1]+[c for a,b,c in series if a==k])
    return common_numerator(series,k,D)==common_numerator(target,k,D)

def all_low_series(W,k):
    """All-length exact low series, assuming F>=0 and integer coefficients."""
    out=Counter();states=0
    for r in range(1,run_bound(W,k)+1):
        sub,num=series_fixed_runs(r,k,W);out.update(sub);states+=num
    return out,states


def selftest(maxn=7):
    rng=random.Random(1244169); cache={}; count=0
    W=tuple(rng.randrange(-3,4) for _ in range(50))
    boundmap={o:(B,C) for o,B,C in chamber_bounds(W)}
    for n in range(4,maxn+1):
        for w in permutations(range(1,n+1)):
            sh,o=shape_order(w)
            if (sh,o) not in cache:cache[sh,o]=Automaton(sh,o,W)
            got,basecost,baselen=cache[sh,o].trace(w)
            want=literal(w,W)
            B,C=boundmap[o]
            assert basecost>=comb(len(sh),2)-(6*len(sh)-4)*B+C
            assert baselen<=6*len(sh)
            assert literal(w,reversed_negative(W))==comb(n,2)-literal(w[::-1],W)
            assert got==want,(w,got,want)
            count+=1
    print('pointwise arbitrary-table rank transfer PASS',count, 'automata',len(cache),flush=True)
    for n in range(4,min(maxn,6)+1):
        for W0 in (tuple([0]*50),W):
            want=Counter(literal(w,W0) for w in permutations(range(1,n+1)))
            got=full_hist(n,W0)
            assert got==want,(n,got-want,want-got)
        print('exact full histogram PASS n=',n,flush=True)
    # M has nonnegative cost and run bound from choose(r,2).
    W0=tuple([0]*50); k=3; out=Counter(); states=0
    for r in range(1,4):
        s,ss=series_fixed_runs(r,k,W0);out.update(s);states+=ss
        print('fixed run series r=',r,'states=',ss,'terms=',len(s),flush=True)
    for n in range(4,17):
        hist=[1]
        for i in range(1,n+1):hist=[sum(hist[j-d] for d in range(min(i,j+1)) if j-d<len(hist)) for j in range(min(k+1,len(hist)+i-1))]
        for j in range(k+1):assert length_coefficient(out,n,j)==hist[j],(n,j,length_coefficient(out,n,j),hist[j])
    for j in range(k+1):assert equal_score_series(out,j)
    assert run_bound(W0,k)==3 and negative_witness(W0) is None
    print('all low coefficients MAK n>=4 k<=3 exact rational identity PASS; states=',states,flush=True)
    # Verify the 120 homogeneous slope formulas independently by literal words.
    for o,gap,slope in homogeneous_slopes(W):
        av=tuple(2*o.index(i)+1 for i in range(4))
        def hom(m):
            a,b,c,d=(x*(m+1) for x in av)
            return (a,b)+tuple(2*gap*(m+1)+i for i in range(m))+(c,d)
        assert literal(hom(5),W)-literal(hom(4),W)==slope
    print('120 homogeneous slopes and all reversal/base-bound checks PASS',flush=True)
    return out

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--selftest',action='store_true');parser.add_argument('--maxn',type=int,default=7)
    args=parser.parse_args()
    if args.selftest:selftest(args.maxn)
