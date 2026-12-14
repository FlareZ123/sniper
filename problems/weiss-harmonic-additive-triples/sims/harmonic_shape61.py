"""Exact core-guided finite prefix obstruction; see accompanying proof."""
import sys,math,time
from collections import defaultdict,Counter

def edges(N):
    spf=list(range(N+1))
    for i in range(2,math.isqrt(N)+1):
        if spf[i]==i:
            for j in range(i*i,N+1,i):
                if spf[j]==j:spf[j]=i
    for c in range(4,N+1):
        v=c;ds=[1]
        while v>1:
            p=spf[v];k=0
            while v%p==0:k+=1;v//=p
            ds=[d*p**i for d in ds for i in range(2*k+1) if d*p**i<c]
        for d in sorted(ds):yield (c,c+d,c+c*c//d)

def shape(e):
    c,a,b=e
    if a==c+1:return None
    g=math.gcd(a,b);return a//g,b//g

def bits(x):
    while x:
        bit=x&-x;yield bit.bit_length()-1;x^=bit

class Solver:
    def __init__(self,N):
        self.N=N;self.E=list(edges(N));self.shapes=[shape(e) for e in self.E]
        self.inc=defaultdict(int);self.sm=defaultdict(int);self.need=[]
        for i,e in enumerate(self.E):
            m=1<<i
            self.sm[self.shapes[i]]|=m
            self.need.append(sum(1<<(v-4) for v in e if v<=N))
            for v in e:self.inc[v]|=m
        self.conf=[self.inc[c]|self.inc[a]|self.inc[b] for c,a,b in self.E]
        self.prefix=(1<<(N-3))-1
    def solve(self,allow,limit=1000000,required=None):
        mask=self.sm[None]
        for s in allow:mask|=self.sm[s]
        if required is None:required=self.prefix
        nodes=0
        def rec(req,avail):
            nonlocal nodes
            nodes+=1
            if nodes>limit:raise RuntimeError('limit')
            forced=[];support=0
            while req:
                best=None
                for v in bits(req):
                    inds=avail&self.inc[v+4];k=inds.bit_count()
                    if k==0:return None,support|(1<<v)
                    if best is None or k<best[0]:
                        best=(k,v,inds)
                        if k==1:break
                k,v,inds=best;support|=1<<v
                if k>1:break
                i=inds.bit_length()-1;forced.append(i);req&=~self.need[i];avail&=~self.conf[i]
            if not req:return forced,0
            for i in bits(inds):
                w,core=rec(req&~self.need[i],avail&~self.conf[i])
                if w is not None:return forced+[i]+w,0
                support|=core
            return None,support
        w,core=rec(required,mask)
        return w,core,nodes
    def options(self,core,allow):
        mask=0
        for v in bits(core):mask|=self.inc[v+4]
        return sorted({self.shapes[i] for i in bits(mask) if self.shapes[i] is not None and self.shapes[i] not in allow})

def prove(N,k,verbose=True):
    if N<4 or k<0:raise ValueError("Require N>=4 and k>=0")
    s=Solver(N);todo=[frozenset()];seen=set();cnt=Counter();start=time.time();totnodes=0
    while todo:
        a=todo.pop()
        if a in seen:continue
        seen.add(a)
        for n in sorted(set([min(N,x) for x in [20,35,50,80,120,180,250,350,500,700,1000,1500,2000,3000,5000,N]])):
            w,core,nodes=s.solve(a,required=(1<<(n-3))-1);totnodes+=nodes
            if w is None:break
        cnt[len(a)]+=1
        if w is not None:
            assert len(set(v for i in w for v in s.E[i]))==3*len(w)
            assert set(range(4,N+1))<={v for i in w for v in s.E[i]}
            print('SAT',N,k,sorted(a),'nodes',nodes,'searched',dict(cnt),'sec',time.time()-start,flush=True)
            return False
        if len(a)==k:continue
        for sh in reversed(s.options(core,a)):todo.append(a|{sh})
        if verbose and len(seen)%10000==0:print('seen',len(seen),'todo',len(todo),'time',time.time()-start,'cnt',dict(cnt),flush=True)
    print('UNSAT',N,k,'counts',dict(cnt),'seen',len(seen),'nodes',totnodes,'seconds',time.time()-start,flush=True)
    return True

if __name__=='__main__':
    prove(int(sys.argv[1]),int(sys.argv[2]))
