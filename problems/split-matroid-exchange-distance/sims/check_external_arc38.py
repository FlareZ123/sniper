#!/usr/bin/env python3
"""Independent set replay for the unrestricted external good-clean arc theorem.
Reads the constructor's text certificate; no path search or constructor import.
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys
F=frozenset

def require(c,msg):
    if not c:raise ValueError(msg)

def pairs(r):return map(F,combinations(sorted(r),2))
def mask(r):return sum(1<<p for p in r)

class Root:
    def __init__(self,s,t):
        self.s,self.t=s,t
        self.X=[F(range(3*r,3*r+3)) for r in range(max(5,s//3+1,t//3+1))]
        self.A=[F((0,1)),F((3,4))]
        self.D=[F((6,9)),F((0,12))]
        self.Y=[self.D[0]|{s},self.D[1]|{t}]
        self.ps=self.X[s//3]-{s};self.pt=self.X[t//3]-{t}
    def force(self,lines,bases,points,forbidden=F()):
        """Merge only subsets sharing two points; return None on a necessary contradiction."""
        l,f=F(points),F(forbidden);other=list(lines)
        while True:
            for i,(p,q) in enumerate(other):
                if len(l&p)>=2:
                    l=l|p;f=f|q;other.pop(i);break
            else:break
        if l&f or any(b<=l for b in bases):return None
        paired=F().union(*(r&l for r in self.X if len(r&l)==2))
        for a,d in zip(self.A,self.D):
            if d<=paired or (a<=l and d&l):return None
        if self.s//3!=0 and self.ps<=l and 1 in l:return None
        if self.t//3!=1 and self.pt<=l and self.A[1]<=l:return None
        return tuple(other+[(l,f)])
    def options(self,lines,bases,i):
        j=1-i
        hit=any(self.A[i]<=l and self.Y[i]&l for l,_ in lines)
        for p in pairs(self.Y[i]):
            for q in pairs(self.X[i]):
                if q&self.Y[i] or len(q&self.Y[j])==2:continue
                matching=p==self.D[i] and q==self.A[i]
                if hit and not matching:continue
                forbid=q|self.A[i]
                if not matching or self.X[i]&self.Y[i]:forbid|=self.X[i]
                pts=p
                if q&self.Y[j]:pts|=self.Y[j]-q
                if self.force(lines,bases,pts,forbid) is not None:yield pts,forbid
    def reverse_possible(self,lines,bases):
        # Allow every choice not ruled out by the known donor rows. Unknown
        # reverse donors impose no additional conditions in this relaxation.
        for p,f in self.options(lines,bases,0):
            after=self.force(lines,bases,p,f)
            for q,g in self.options(lines,bases,1):
                if self.force(after,bases,q,g) is not None:return True
        return False
    def init(self):
        if any(len(r)!=3 for r in self.Y) or self.Y[0]&self.Y[1]:return None
        if any(x&y&a for x,y,a in zip(self.X,self.Y,self.A)):return None
        if self.s//3!=0 and 1 in self.ps:return None
        bases=F(self.X+self.Y);lines=()
        for p in ((0,1,7,8,10,11),(1,2,3,4,13,14)):
            lines=self.force(lines,bases,p)
            if lines is None:return None
        return (lines,bases) if self.reverse_possible(lines,bases) else None

class Replay:
    def __init__(self,records):
        self.records=iter(records);self.stats=Counter();self.depth=0
    def take(self):
        s=next(self.records).split();require(bool(s),'empty record');return s
    def node(self,root,lines,bases,depth=0):
        self.stats['nodes']+=1;self.depth=max(self.depth,depth)
        rec=self.take();require(rec[0]=='P','expected path')
        goal,n=map(int,rec[1:3]);moves=list(map(int,rec[3:]))
        require(goal in (0,1,2) and 1<=n<=(3 if goal<2 else 6) and len(moves)==4*n,'bad path length')
        self.stats['goal'+str(goal)]+=1;self.stats['length'+str(n)]+=1
        state=list(root.X);tested=[]
        for i,j,a,b in zip(*(iter(moves),)*4):
            require(0<=i<j<len(state) and a in state[i] and b in state[j],'bad swap')
            state[i]=(state[i]-{a})|{b};state[j]=(state[j]-{b})|{a}
            for r in (state[i],state[j]):
                require(len(r)==3 and not any(r<=l for l,_ in lines),'path violates forced line')
                tested.append(r)
        for i in ((goal,) if goal<2 else (0,1)):
            require(state[i]==root.Y[i],'goal not attained')
        prefix=set(bases);children=0
        for t in tested:
            if t in prefix:continue
            child=root.force(lines,prefix,t)
            if child is not None and root.reverse_possible(child,prefix):
                require(self.take()==['B',str(mask(t))],'missing/mismatched first-failure branch')
                self.stats['branches']+=1;children+=1
                self.node(root,child,F(prefix),depth+1)
            prefix.add(t)
        require(self.take()==['E'],'expected end node')
        if not children:self.stats['leaves']+=1
    def run(self):
        ix=0;excluded=0
        # Canonicalize only the names of the two possible extra rows. All
        # admissible free labels in the five mandatory rows are retained.
        for s in range(16):
            for t in range(19):
                if t>15 and (s!=15 or t not in (16,18)):continue
                if s==t or {s,t}&{0,6,9,12} or s//3==t//3:continue
                root=Root(s,t);world=root.init()
                if world is None:excluded+=1;continue
                require(self.take()==['R',str(ix),str(s),str(t)],'root mismatch')
                self.node(root,*world)
                require(self.take()==['Z','1'],'root not certified');ix+=1
        require(next(self.records,None) is None,'extra certificate records')
        require(ix==73 and excluded==46,'root count mismatch')
        require(self.stats['nodes']==13344 and self.stats['branches']==13271,'tree count mismatch')
        require(self.stats['nodes']-self.stats['branches']==ix,'forest identity')
        print('PASS roots',ix,'excluded',excluded,'stats',dict(self.stats),'max depth',self.depth)

if __name__=='__main__':
    Replay(Path(sys.argv[1]).read_text().splitlines()).run()
