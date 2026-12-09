"""Independent exact affine lower-table checker (A2). Standard library only.

Run: python cactus_closure_agent2.py
Discovery is untrusted; verify() checks all eight closure conditions.
The optional --pickle writes a local certificate for subsequent experiments;
never load an untrusted pickle.
"""
from dataclasses import dataclass
from functools import lru_cache
from collections import defaultdict, deque
from itertools import product
from math import gcd

@dataclass(frozen=True)
class Target:
    marker: int  # -1 is exact
    a: int
    z: int
    b: int
    @property
    def rep(self):
        if self.marker == -1: return (self.a,self.z,self.b)
        q=[0,0,0]; j,k=others(self.marker)
        q[self.marker]=self.a; q[j]=self.b; q[k]=self.b-self.z
        return tuple(q)
    @property
    def q(self): return (self.a,self.z,self.b)
    @property
    def degree(self): return sum(self.rep) if self.marker==-1 else 4+sum(self.rep)%4

def others(i): return tuple(j for j in range(3) if j!=i)
def plus(a,b): return tuple(x+y for x,y in zip(a,b))
def minus(a,b): return tuple(x-y for x,y in zip(a,b))
def hplus(h,d): return h+d if h+d<4 else 4+(h+d)%4
def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x-=y

def unit(i): return tuple(int(k==i) for k in range(3))
U=[unit(i) for i in range(3)]

def target_space(a_max=2,z_max=4):
    E=[(a,b,c) for a,b,c in product(range(4),repeat=3) if a+b+c<=3]
    E.sort(key=lambda t:(sum(t),*t))
    H=list(product(range(a_max+1),range(-z_max,z_max+1),range(2)))
    return [Target(-1,*v) for v in E]+[Target(i,*v) for i in range(3) for v in H],E,H

def compatible(p,q):
    d=minus(p.rep,q.rep)
    if p.marker==q.marker==-1:return gcd(*d)==1
    i=p.marker if p.marker!=-1 else q.marker
    j=q.marker if q.marker!=-1 else p.marker
    if i==j:
        b,c=others(i);v=gcd(d[i],d[b]-d[c])
    else:
        k=3-i-j;v=abs(d[i]+d[j]-d[k])
    return v==1 or (v in (2,4,8) and any(t%2 for t in d))

class Model:
    def __init__(self,a=2,z=4):
        self.targets,E,H=target_space(a,z);self.N=len(self.targets)
        self.ps={i:E if i==-1 else H for i in range(-1,3)}
        self.idx={i:{x:k for k,x in enumerate(v)} for i,v in self.ps.items()}
        self.full=(1<<self.N)-1
        self.adj=tuple(sum(1<<j for j,q in enumerate(self.targets) if compatible(p,q)) for p in self.targets)
        self.mask=tuple(sum(1<<j for j,x in enumerate(self.ps[p.marker]) if (all(i<=k for i,k in zip(x,p.q)) if p.marker==-1 else x[0]<=p.a)) for p in self.targets)
        self.r0=tuple(1<<self.idx[p.marker][(0,0,0)] for p in self.targets)
        self.compCache={}
        self.port={};self.need={}
        for n in range(3):
            for w in product(range(3),repeat=n):
                v=tuple(w.count(i) for i in range(3))
                self.port[w]=tuple(self.bit(p.marker,self.proj(p.marker,v)) for p in self.targets)
                for h in range(8):
                    self.need[h,w]=tuple(self.bit(p.marker,self.pminus(p.marker,p.q,self.proj(p.marker,v))) if p.degree==hplus(h,n) else 0 for p in self.targets)
    @staticmethod
    def proj(i,p):
        if i==-1:return p
        j,k=others(i);return p[i],p[j]-p[k],p[j]%2
    @staticmethod
    def padd(i,p,q):
        x=plus(p,q);return x if i==-1 else (x[0],x[1],x[2]%2)
    @staticmethod
    def pminus(i,p,q):
        x=minus(p,q);return x if i==-1 else (x[0],x[1],x[2]%2)
    def bit(self,i,v):
        k=self.idx[i].get(v);return 0 if k is None else 1<<k
    @lru_cache(None)
    def sumrow(self,i,a,b):
        out=0
        for x in bits(a):
            for y in bits(b):out|=self.bit(i,self.padd(i,self.ps[i][x],self.ps[i][y]))
        return out
    @lru_cache(None)
    def combine(self,F,G):return tuple(self.sumrow(p.marker,f,g)&m for p,f,g,m in zip(self.targets,F,G,self.mask))
    @lru_cache(None)
    def feasible(self,h,F,ports):return sum(1<<k for k,(a,b) in enumerate(zip(F,self.need[h,ports])) if a&b)
    @lru_cache(None)
    def bridge(self,h,F):
        v=[self.feasible(h,F,(c,)) for c in range(3)]
        return tuple((self.port[(0,)][i] if a&v[0] else 0)|(self.port[(1,)][i] if a&v[1] else 0)|(self.port[(2,)][i] if a&v[2] else 0) for i,a in enumerate(self.adj))
    @lru_cache(None)
    def trans(self,h,F):
        return tuple(sum((a&self.feasible(h,F,(x,y)))<<(y*self.N) for y in range(3)) for x in range(3) for a in self.adj)
    def mul(self,A,B):
        cache=self.compCache.setdefault(B,{0:0});res=[]
        for row in A:
            if row not in cache:
                val=0
                for i in bits(row):val|=B[i]
                cache[row]=val
            res.append(cache[row])
        return tuple(res)
    @lru_cache(None)
    def close(self,A):
        res=[]
        for p,a in enumerate(self.adj):
            r=0
            for x,y in product(range(3),repeat=2):
                if A[x*self.N+p]&(a<<(y*self.N)):r|=self.port[x,y][p]
            res.append(r&self.mask[p])
        return tuple(res)
    @staticmethod
    def sub(a,b):return all(x&y==x for x,y in zip(a,b))
    def minadd(self,L,x):
        if any(self.sub(y,x) for y in L):return False
        L[:]=[y for y in L if not self.sub(x,y)]+[x];return True
    def roots(self,B):
        R=defaultdict(list,{(0,0):[self.r0]});q=deque([(0,0,self.r0)])
        while q:
            h,s,F=q.popleft()
            if F not in R[h,s]:continue
            for (e,t),Ls in B.items():
                hp,sp=hplus(h,e),min(2,s+t)
                for G in Ls:
                    H=self.combine(F,G)
                    if sp==2 and not self.feasible(hp,H,()):return None,(hp,sp)
                    if self.minadd(R[hp,sp],H):q.append((hp,sp,H))
        return R,None
    def walkclass(self,A):
        for a in A:
            if a:return self.targets[((a&-a).bit_length()-1)%self.N].degree
        return -1
    def walks(self,T,W):
        L=defaultdict(list);queue=deque()
        for A in W:
            self.minadd(L[self.walkclass(A)],A)
        for A,B in product(T,repeat=2):
            C=self.mul(A,B);self.minadd(L[self.walkclass(C)],C)
        queue.extend((k,A) for k,ls in L.items() for A in ls)
        visited=set()
        while queue:
            k,A=queue.popleft()
            if A in visited or A not in L[k]:continue
            visited.add(A)
            for B in T:
                C=self.mul(A,B);j=self.walkclass(C)
                if self.minadd(L[j],C):queue.append((j,C))
        return [A for ls in L.values() for A in ls]
    def discover(self):
        B={(1,1):[tuple(a&m for a,m in zip(self.bridge(0,self.r0),self.mask))]};W=[]
        for rnd in range(30):
            R,bad=self.roots(B)
            if bad is not None:return None,('root',rnd,bad)
            T=[];BB=defaultdict(list)
            for (h,s),Ls in R.items():
                for F in Ls:
                    self.minadd(BB[1,min(2,s+1)],tuple(a&m for a,m in zip(self.bridge(h,F),self.mask)))
                    self.minadd(T,self.trans(h,F))
            W=self.walks(T,W)
            for A in W:self.minadd(BB[2,2],self.close(A))
            for k,ls in B.items():
                for F in ls:self.minadd(BB[k],F)
            print('round',rnd,'N',self.N,'R',sum(map(len,R.values())),'B',sum(map(len,BB.values())),'T',len(T),'W',len(W),flush=True)
            if all(set(B.get(k,[]))==set(BB.get(k,[])) for k in B.keys()|BB.keys()):return (R,BB,T,W),None
            B=BB
        return None,('not closed',)
    def verify(self,R,B,T,W):
        # Construct explicit witness index for each universal closure obligation.
        roots=[(h,s,F) for (h,s),ls in R.items() for F in ls]
        blocks=[(h,s,F) for (h,s),ls in B.items() for F in ls]
        def rootpick(h,s,F):return next(i for i,(j,t,G) in enumerate(roots) if (h,s)==(j,t) and self.sub(G,F))
        def blockpick(h,s,F):return next(i for i,(j,t,G) in enumerate(blocks) if (h,s)==(j,t) and self.sub(G,F))
        def pick(L,F):return next(i for i,G in enumerate(L) if self.sub(G,F))
        cert={}
        cert['leaf']=rootpick(0,0,self.r0)
        cert['accept']=[next(bits(self.feasible(h,F,()))) if s==2 else -1 for h,s,F in roots]
        cert['bridge']=[blockpick(1,min(2,s+1),tuple(a&m for a,m in zip(self.bridge(h,F),self.mask))) for h,s,F in roots]
        cert['trans']=[pick(T,self.trans(h,F)) for h,s,F in roots]
        cert['sum']=[[rootpick(hplus(h,e),min(2,s+t),self.combine(F,G)) for e,t,G in blocks] for h,s,F in roots]
        cert['pair']=[[pick(W,self.mul(A,B)) for B in T] for A in T]
        cert['close']=[blockpick(2,2,self.close(A)) for A in W]
        cert['extend']=[[pick(W,self.mul(A,B)) for B in T] for A in W]
        assert all(len(F)==self.N and all(0<=a<1<<len(self.ps[p.marker]) for p,a in zip(self.targets,F)) for _,_,F in roots+blocks)
        assert all(len(A)==3*self.N and all(0<=a<1<<(3*self.N) for a in A) for A in T+W)
        counts = dict(leaf=1,accept=sum(s==2 for h,s,F in roots),bridge=len(roots),transition=len(roots),sum=len(roots)*len(blocks),pair=len(T)**2,close=len(W),extend=len(W)*len(T))
        print('VERIFIED',len(roots),len(blocks),len(T),len(W),counts,'total',sum(counts.values()),flush=True)
        return roots,blocks,cert

if __name__=='__main__':
    import argparse,pickle
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('a',type=int,nargs='?',default=2)
    parser.add_argument('z',type=int,nargs='?',default=4)
    parser.add_argument('--pickle',help='optional local output path')
    args=parser.parse_args()
    m=Model(args.a,args.z);res,bad=m.discover();print('result',bad,flush=True)
    if res is None:
        raise SystemExit('No closure certificate (not a graph counterexample)')
    R,B,T,W=res;roots,blocks,cert=m.verify(R,B,T,W)
    if (args.a,args.z)==(2,4):
        assert (len(roots),len(blocks),len(T),len(W))==(31,4,17,221)
    if args.pickle:
        with open(args.pickle,'wb') as f:pickle.dump((roots,blocks,T,W,cert),f)
