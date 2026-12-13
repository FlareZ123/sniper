#!/usr/bin/env python3
"""Independent set-based verifier of the cap-six all-hard two-row repair.
The roots are derived from the two line-witness incidences and free-label
bijection in the manuscript. This checker does not run the path search.
"""
from itertools import combinations
from pathlib import Path
import hashlib,sys,gzip

def require(c,m):
    if not c:raise ValueError(m)

def close(t,lines,bases,X,Y):
    # First-failure rank-two closure; existing lines intersect in at most one.
    a=set(t);remaining=list(lines)
    while True:
        hit=[l for l in remaining if len(l&a)>=2]
        if not hit:break
        for l in hit:
            a.update(l);remaining.remove(l)
    a=frozenset(a)
    if len(a)>6 or any(b<=a for b in bases):return None
    ls=tuple(remaining)+(a,)
    def member(l,R):return any(len(l&r)>=2 for r in R)
    # Every line through an original endpoint pair is saturated in that
    # endpoint. The two saturated-line families are disjoint.
    xf=tuple(l for l in ls if member(l,X));yf=tuple(l for l in ls if member(l,Y))
    if set(xf)&set(yf):return None
    for l in xf:
        hit=[r for r in X if l&r]
        if len(hit)>3:return None
        if len(l)==6 and len(hit)!=3:return None
    for l in yf:
        if len(l)==6 and any(len(l&r)==1 for r in Y):return None
    # Partial forced subsets need not be distinct actual lines. Count a
    # clique only when every pair is provably distinct by cap or basis.
    def distinct(a,b):
        u=a|b
        return len(u)>6 or any(q<=u for q in bases)
    def clique(F,k):
        return any(all(distinct(a,b) for a,b in combinations(group,2)) for group in combinations(F,k))
    for family,R in ((xf,X),(yf,Y)):
        for p in set().union(*X):
            if clique([l for l in family if p in l],3):return None
        for r in R:
            if clique([l for l in family if l&r],4):return None
        for r,s in combinations(R,2):
            if clique([l for l in family if l&r and l&s],2):return None
    # Every assigned line misses the whole opposite row, so at least one
    # pair of each chosen row has no known line touching the opposite row.
    for i in range(2):
        for r,s in ((X[i],Y[i]),(Y[i],X[i])):
            if all(any(set(p)<=l and l&s for l in ls) for p in combinations(r,2)):return None
    return ls

def roots():
    # Five mandatory rows: 0=i,1=j,2,3 the other two witnesses of L_i,
    # 4 the other donor on L_j. Free label of row r is 3r+2.
    # f_s for row 0 cannot come from donors 2,3, f_t for row 1 cannot
    # come from 0,4 (demand duplication) or 2,3 (pair on L_i with label0).
    # Their source rows are distinct; external donor rows are normalized
    # in order of first appearance, with no gaps.
    out=set()
    for s in (0,1,4,5,6):
        for t in (1,5,6):
            if s==t:continue
            q=[s,t];external=[]
            for i,v in enumerate(q):
                if v>=5:
                    if v not in external:external.append(v)
                    q[i]=5+external.index(v)
            out.add(tuple(q))
    return sorted(out)

class Checker:
    def __init__(self,data):self.data=data;self.pos=0;self.nodes=0;self.branches=0;self.leaves=0;self.depth=0;self.maxpath=0;self.goals={1:0,2:0,3:0}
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
        require(not any(b<=l for b in (*X,*Y) for l in L),'invalid root basis')
        self.node(X,Y,L,frozenset((*X,*Y)))

if __name__=='__main__':
    p=Path(sys.argv[1]);raw=p.read_bytes()
    if p.suffix=='.hex':data=bytes.fromhex(raw.decode('ascii'))
    elif raw[:2]==bytes((31,139)):data=gzip.decompress(raw)
    else:data=raw
    c=Checker(data);R=roots();print('derived roots',R)
    for s,t in R:
        old=c.nodes;pos=c.pos;c.root(s,t);print('PASS',s,t,'nodes',c.nodes-old,'bytes',c.pos-pos)
    require(c.pos==len(data),'trailing certificate bytes');require(c.nodes==len(R)+c.branches,'tree accounting')
    require(c.goals=={1:0,2:0,3:c.nodes},'not all paths correct both rows')
    print('PASS roots',len(R),'nodes',c.nodes,'branches',c.branches,'leaves',c.leaves,'goals',c.goals,'maxdepth',c.depth,'maxpath',c.maxpath,'bytes',len(data),'SHA256',hashlib.sha256(data).hexdigest())
