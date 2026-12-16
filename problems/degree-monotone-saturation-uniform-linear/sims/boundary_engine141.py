"""Exact path-forest signature engine with cubic interior vertices."""
from functools import lru_cache
from itertools import product
import cut_signature141 as c

class Engine:
    def __init__(self,m):
        self.M=m
        self.sigs=tuple((s,p) for s in range(1,1<<m) for p in c.matchings([i for i in range(m) if s>>i&1]))
        self.si={p:i for i,p in enumerate(self.sigs)}
        self.through=sum(1<<i for i,(s,p) in enumerate(self.sigs) if s.bit_count()==2*len(p))
        self.compat=[]
        for s,p in self.sigs:
            v=0
            for j,(t,q) in enumerate(self.sigs):
                if s!=t or len(p)+len(q)<s.bit_count()-1:continue
                reach=s&-s
                while True:
                    r=reach
                    for a,b in p+q:
                        e=(1<<a)|(1<<b)
                        if r&e:r|=e
                    if r==reach:break
                    reach=r
                if reach==s:v|=1<<j
            self.compat.append(v)
    @lru_cache(None)
    def cm(self,s):
        out=0
        while s:
            low=s&-s;s-=low;out|=self.compat[low.bit_length()-1]
        return out
    @lru_cache(None)
    def wordsigs(self,w):
        if not w:return ((0,()),)
        ans=set()
        for t in range(1,len(w)+1):
            ends=tuple(sorted(set(x for x in (w[0],w[t-1]) if x<self.M)))
            opts=[(1<<a,()) for a in ends]
            if len(ends)==2:opts.append((sum(1<<a for a in ends),(ends,)))
            for (u,p),(v,q) in product(opts,self.wordsigs(w[t:])):
                assert not u&v;ans.add((u|v,tuple(sorted(p+q))))
        return tuple(ans)
    @lru_cache(None)
    def sig(self,labels,ed):
        # Labels 0..m-1 are unique ports. All other nodes are distinct
        # interior tokens, even though their displayed label is m.
        A=[[] for _ in labels]
        for a,b in ed:A[a].append(b);A[b].append(a)
        if any(len(A[i])>(2 if x<self.M else 3) for i,x in enumerate(labels)):return -1
        for i in range(len(A)):
            if len(A[i])==3:
                out=0
                for k,e in enumerate(ed):
                    if i in e:
                        y=self.sig(labels,ed[:k]+ed[k+1:]);assert y>=0;out|=y
                return out
        seen=set();choices=[]
        for s in range(len(labels)):
            if s in seen:continue
            stack=[s];comp={s}
            while stack:
                x=stack.pop()
                for y in A[x]:
                    if y not in comp:comp.add(y);stack.append(y)
            seen|=comp
            tips=[x for x in comp if len(A[x])<2]
            if tips:
                w=[];x=min(tips);prev=-1
                while True:
                    w.append(labels[x]);nxt=[y for y in A[x] if y!=prev]
                    if not nxt:break
                    assert len(nxt)==1
                    prev,x=x,nxt[0]
                assert len(w)==len(comp)
                choices.append(self.wordsigs(tuple(w)))
            else:
                w=[];x=min(comp);prev=-1;start=x
                while True:
                    w.append(labels[x]);y=next(y for y in A[x] if y!=prev)
                    if y==start:break
                    prev,x=x,y
                assert len(w)==len(comp)
                sig=set()
                for i in range(len(w)):sig.update(self.wordsigs(tuple(w[i:]+w[:i])))
                choices.append(tuple(sig))
        out=0
        for t in product(*choices):
            m=0;q=[]
            for u,p in t:
                assert not m&u;m|=u;q+=p
            if m.bit_count()-2*len(q)>2:continue
            out|=1<<self.si[(m,tuple(sorted(q)))]
        return out
