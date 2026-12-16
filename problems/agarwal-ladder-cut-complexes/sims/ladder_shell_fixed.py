"""Finite certificates for fixed-k all-order ladder shelling (A132).
Proof of stabilization and block criterion in companion manuscript.
"""
from itertools import combinations
from collections import Counter, defaultdict
from math import comb
from ladder_q92_check import graph
import time,sys

def pop(x):
    while x:
        p=x&-x;yield p;x-=p

def conn(A,mask):
    if not mask:return False
    reached=todo=mask&-mask
    while todo:
        b=todo&-todo;todo-=b
        v=b.bit_length()-1
        new=A[v]&mask&~reached
        reached|=new;todo|=new
    return reached==mask

def layers(A,root,W,k):
    """All connected k-sets in W containing root, by connected growth."""
    layer={root}
    for _ in range(k-1):
        new=set()
        for S in layer:
            neigh=0
            for b in pop(S):neigh|=A[b.bit_length()-1]
            for b in pop(neigh&W&~S):new.add(S|b)
        layer=new
        if not layer:break
    return layer

def exceptions(A,k):
    N=len(A);n=N//2;full=(1<<N)-1
    if k<n:
        if k%2:return ()
        out=[]
        for sign in (-1,1):
            rect=sum(1<<(2*((sign*i)%n)+r) for i in range(k//2) for r in (0,1))
            outside=A[0]&~rect
            assert outside.bit_count()==1
            out.append((rect^1)|outside)
        return tuple(sorted(out))
    out=set()
    for T in layers(A,1,full,k):
        s=A[0]&~T
        if s.bit_count()!=1:continue
        C=T^1
        if A[s.bit_length()-1]&C:continue
        if all(conn(A,T^v) for v in pop(T)):out.add(C|s)
    return tuple(sorted(out))

def cross(A,k,E,order):
    """Verify all exceptional exchanges; nonexceptional ones follow root lemma."""
    N=len(A);full=(1<<N)-1;idx={w:i for i,w in enumerate(order)};Eset=set(E)
    for C in E:
        w=min((x.bit_length()-1 for x in pop(C)),key=idx.get);a=1<<w
        for x in pop(full^C):
            B=(C^a)|x
            if min(idx[b.bit_length()-1] for b in pop(B))<=idx[w] or B in Eset or conn(A,B):continue
            if not any((Z:=(B^b)|a) not in Eset and not conn(A,Z) for b in pop(B)):
                return False,('cross',w,C,B,E)
    for i,B in enumerate(E):
        blocked=set(E[i:]);bad=0
        def earlier(S):return S not in blocked and not conn(A,S)
        for x in pop(full^B):
            if not any(earlier((B^b)|x) for b in pop(B)):bad|=x
        for Z in combinations(tuple(pop(B|bad)),k):
            if earlier(sum(Z)):return False,('exception',B,bad,sum(Z),E)
    return True,None

def normalize(W,d,P):
    """Remove vertices in no forbidden set (uniform remote-vertex blocks)."""
    U=0
    for B in P:U|=B
    # Keep the forbidden support only. If d>size, there is no core family.
    vert=tuple(pop(U));enc={x:1<<i for i,x in enumerate(vert)}
    return (len(vert),d,tuple(sorted(sum(enc[x] for x in pop(B)) for B in P)))

class Split:
    """Construct recursive shelling certificate by checked two-way splits."""
    def __init__(self,maxcalls=200000):self.memo={};self.calls=0;self.maxcalls=maxcalls
    def solve(self,W,d,P):
        m=W.bit_count()
        if d<0 or d>m or d<=1 or not P or len(P)==comb(m,d):return True
        union=0
        for B in P:union|=B
        if union!=W:return self.solve(union,d,P) # uniform outside blocks first
        state=(W,d,P)
        if state in self.memo:return self.memo[state]
        self.calls+=1
        if self.calls>self.maxcalls:raise RuntimeError('split budget')
        occ=Counter(x for B in P for x in pop(B))
        for x in sorted(pop(W),key=lambda x:(occ[x],x)):
            V=W^x;P1=tuple(B^x for B in P if B&x);P0=tuple(B for B in P if not B&x)
            if len(P1)==comb(m-1,d-1):
                if self.solve(V,d,P0):self.memo[state]=True;return True
                continue
            if len(P0)==comb(m-1,d):
                if self.solve(V,d-1,P1):self.memo[state]=True;return True
                continue
            # Containing-x block first iff each allowed B omitting x has an allowed x-exchange.
            counts=Counter();set0=set(P0);bad=False
            for B in P1:
                for y in pop(V&~B):
                    T=B|y;counts[T]+=1
                    if counts[T]==d and T not in set0:bad=True;break
                if bad:break
            if bad:
                # Try absent-x first. For each allowed B+x, bad exchanges y are those with B+y forbidden.
                bady=defaultdict(int);set1=set(P1)
                for T in P0:
                    for y in pop(T):bady[T^y]|=y
                bad=False
                for B,Y in bady.items():
                    if B in set1:continue
                    U=B|Y
                    # Every d-subset of U must be forbidden (otherwise an earlier A lacks an exchange).
                    total=comb(U.bit_count(),d)
                    if total>len(P0) or sum(T&~U==0 for T in P0)!=total:
                        bad=True;break
                if bad:continue
            if self.solve(V,d-1,P1) and self.solve(V,d,P0):self.memo[state]=True;return True
        self.memo[state]=False;return False

def greedy(m,d,P,seed=0):
    """Exact greedy construction if recursive split fails, never assumes success."""
    from random import Random
    forb=set(P);F=sorted(sum(B) for B in combinations([1<<i for i in range(m)],d) if sum(B) not in forb)
    if len(F)<2:return True
    if seed:Random(seed).shuffle(F)
    n=len(F);index={B:i for i,B in enumerate(F)};contains=[0]*m
    for i,B in enumerate(F):
        for b in pop(B):contains[b.bit_length()-1]|=1<<i
    good=[0]*n;covered=[0]*n;full=(1<<m)-1
    S=0;rest=(1<<n)-1
    while rest:
        if S==0:j=0
        else:
            j=next((x.bit_length()-1 for x in pop(rest) if S&~covered[x.bit_length()-1]==0),None)
            if j is None:return False
        B=F[j];bit=1<<j;S|=bit;rest^=bit
        for x in pop(B):
            bx=x.bit_length()-1;part=B^x
            for y in pop(full^B):
                i=index.get(part|y)
                if i is not None and (rest>>i)&1 and not (good[i]&x):
                    good[i]|=x;covered[i]|=contains[bx]
    return True

def certify(k):
    n0=2*k+2;profiles=set();splits=greeds=0;bad=[];maxcalls=0
    start=time.time()
    for n in range(max(5,(k+6)//2),n0+1):
        for t in (0,1):
            A=[sum(1<<j for j in g) for g in graph(n,t)];N=2*n;full=(1<<N)-1
            order=[0,2,1,3]+list(range(4,N));E=exceptions(A,k)
            ok,why=cross(A,k,E,order)
            if not ok:
                print('cross failure',k,n,t,why,flush=True);bad.append((n,t,'cross'));continue
            later=full
            for w in order:
                x=1<<w;later^=x
                if later.bit_count()<k-1:break
                P={B^x for B in layers(A,x,later|x,k)}|{B^x for B in E if B&x and B&~(later|x)==0}
                p=normalize(later,k-1,P)
                if p in profiles:continue
                m,d,F=p;solver=Split()
                try:ok=solver.solve((1<<m)-1,d,F)
                except RuntimeError:ok=False
                maxcalls=max(maxcalls,solver.calls)
                if ok:splits+=1
                else:
                    print('split failure; trying greedy',k,n,t,w,m,len(F),flush=True)
                    if comb(m,d)>200000:bad.append((n,t,w,'too big'));continue
                    for seed in range(10):
                        if greedy(m,d,F,seed):ok=True;greeds+=1;break
                if not ok:
                    print('FAIL',k,n,t,w,m,len(F),flush=True);bad.append((n,t,w));continue
                profiles.add(p)
        print('k',k,'through n',n,'profiles',len(profiles),'greeds',greeds,'failures',len(bad),'elapsed',round(time.time()-start,2),flush=True)
    print('FINAL',k,'profiles',len(profiles),'splits',splits,'greeds',greeds,'maxcalls',maxcalls,'failures',bad,flush=True)
    return not bad
if __name__=='__main__':
    for k in range(int(sys.argv[1]),int(sys.argv[2])+1):
        assert certify(k)
