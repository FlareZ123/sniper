#!/usr/bin/env python3
"""Independent set-based verifier of the cap-seven all-hard two-row repair.
The roots are derived from the two line-witness incidences and free-label
bijection in the manuscript. This checker does not run the path search.
"""
from itertools import combinations
from pathlib import Path
import hashlib,sys,gzip

def require(c,m):
    if not c:raise ValueError(m)

def source_pair(l,X):return any(len(l&r)>=2 for r in X)
def free(X):return frozenset(max(r) for r in X)
def assigned(l,X):
    found=[i for i,r in enumerate(X) if r-{max(r)}<=l]
    return found[0] if found else None

def local_bad(l,bases,X,Y):
    if len(l)>7 or any(b<=l for b in bases):return True
    pairs=[r for r in X if len(l&r)==2]
    if not pairs:return False
    f=free(X);paired=frozenset().union(*(r&l for r in pairs))
    na=sum(not (r&l&f) for r in pairs)
    if sum(bool(r&l) for r in X)>4 or na>1 or (len(pairs)==3 and na!=1):return True
    if len(l)==7 and len(pairs)!=3:return True
    if any(y-f<=paired for y in Y):return True
    s=next(i for i,r in enumerate(X) if max(r) in Y[0])
    a=assigned(l,X);shared=any(len(y&l)>=2 for y in Y)
    if s!=0 and a==s and 1 in l:return True
    if a in (0,1):
        if l&(Y[a]-f) or (shared and l&Y[a]):return True
        if any(r!=X[a] and not r-l<=Y[a] for r in pairs):return True
    if shared and len(l)==7:
        for y in Y:
            q=l&y
            if len(q)==1 and (q&f or not q&paired):return True
    return False

def reverse_bad(lines,X,Y):
    f=free(X)
    for i,(x,y) in enumerate(zip(X,Y)):
        req=y-f
        hit=any(assigned(l,X)==i and l&y for l in lines)
        bad=[]
        for p in combinations(y,2):
            P=frozenset(p)
            # Different pairs of a basis span genuinely distinct lines.
            # No assertion that arbitrary partial line sets are distinct.
            flag=any(P<=l and (bool(l&(x-f)) or bool(x&y and l&x) or bool(source_pair(l,X) and l&x) or bool(l&x and not req<=l)) for l in lines)
            if flag:
                if hit and P==req:return True
                bad.append(P)
        if len(bad)==3:return True
    return False

def close(t,lines,bases,X,Y):
    a=set(t);remaining=list(lines)
    while True:
        hit=[l for l in remaining if len(l&a)>=2]
        if not hit:break
        for l in hit:a.update(l);remaining.remove(l)
    a=frozenset(a)
    if local_bad(a,bases,X,Y):return None
    ls=tuple(remaining)+(a,)
    return None if reverse_bad(ls,X,Y) else ls

def roots():
    # The five mandatory source rows have indices 0..4; at most two
    # further donors are needed. Normalize external indices by first use.
    out=set()
    for s in range(7):
        for t in range(7):
            if s==t:continue
            q=[s,t];external=[]
            for i,v in enumerate(q):
                if v>=5:
                    if v not in external:external.append(v)
                    q[i]=5+external.index(v)
            out.add(tuple(q))
    return sorted(out)

class Checker:
    def __init__(self,data):self.data=data;self.pos=0;self.nodes=0;self.branches=0;self.leaves=0;self.depth=0;self.maxpath=0;self.goals={1:0,2:0,3:0};self.empty=0
    def get(self):require(self.pos<len(self.data),'truncated certificate');v=self.data[self.pos];self.pos+=1;return v
    def node(self,X,Y,lines,bases,depth=0):
        self.nodes+=1;self.depth=max(depth,self.depth);h=self.get();goal,n=h>>4,h&15
        require(goal in (1,2,3) and n<=3*goal.bit_count(),'bad repair goal or budget');self.goals[goal]+=1;self.maxpath=max(self.maxpath,n)
        rows=list(X);tested=[]
        for _ in range(n):
            ij,a,b=self.get(),self.get(),self.get();i,j=ij>>4,ij&15
            require(0<=i<j<len(X) and a in rows[i] and b in rows[j],'illegal literal swap')
            rows[i]=frozenset(rows[i]-{a}|{b});rows[j]=frozenset(rows[j]-{b}|{a})
            for t in (rows[i],rows[j]):
                require(len(t)==3 and not any(t<=l for l in lines),'dependent or invalid path triple')
                if t not in tested:tested.append(t)
        require(all(not goal>>i&1 or rows[i]==Y[i] for i in range(2)),'goal not achieved')
        kids=0;bs=set(bases)
        for t in tested:
            if t in bs:continue
            child=close(t,lines,bs,X,Y)
            if child is not None:
                self.branches+=1;kids+=1;self.node(X,Y,child,frozenset(bs),depth+1)
            bs.add(t)
        if not kids:self.leaves+=1
    def root(self,s,t):
        k=max(5,s+1,t+1)
        X=tuple(frozenset(range(3*r,3*r+3)) for r in range(k));Y=(frozenset((6,9,3*s+2)),frozenset((0,12,3*t+2)))
        L=(frozenset((0,1,7,8,10,11)),frozenset((1,2,3,4,13,14)))
        require(len(Y[0])==len(Y[1])==3 and not Y[0]&Y[1],'invalid root targets')
        bases=frozenset((*X,*Y))
        if any(local_bad(l,bases,X,Y) for l in L):
            require(self.get()==254,'impossible root marker expected');self.empty+=1;return
        self.node(X,Y,L,bases)

if __name__=='__main__':
    p=Path(sys.argv[1]);raw=p.read_bytes();data=gzip.decompress(raw) if raw[:2]==b'\x1f\x8b' else raw;c=Checker(data);R=roots();print('derived roots',R)
    for s,t in R:
        old=c.nodes;pos=c.pos;c.root(s,t);print('PASS',s,t,'nodes',c.nodes-old,'bytes',c.pos-pos)
    require(c.pos==len(data),'trailing certificate bytes');require(c.nodes==len(R)-c.empty+c.branches,'tree accounting')
    print('PASS roots',len(R),'impossible',c.empty,'nodes',c.nodes,'branches',c.branches,'leaves',c.leaves,'goals',c.goals,'maxdepth',c.depth,'maxpath',c.maxpath,'bytes',len(data),'SHA256',hashlib.sha256(data).hexdigest())
