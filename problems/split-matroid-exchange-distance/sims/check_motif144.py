#!/usr/bin/env python3
"""Independent set replay of A144 cofree two-edge motifs, self-free owner and dirty-head theorems.
The constructor is not imported. Every consistent first-failure branch must occur.
Usage: python3 check_motif144.py motif|dirty|selfowner [certificate directory].
"""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys
F = frozenset

def need(ok, msg):
    if not ok:
        raise ValueError(msg)

def pairs(row):
    return map(F, combinations(sorted(row), 2))

def mask(row):
    return sum(1 << x for x in row)

class Root:
    def __init__(self, mode, typ):
        self.mode = mode
        self.typ = typ
        if mode == 'selfowner':
            d,e=typ;self.d=d;self.e=e;self.owner=2
            self.X=[F(range(3*r,3*r+3)) for r in range(max(6,d//3+1,e//3+1))]
            self.A=list(map(F,((0,1),(3,4),(6,7))))
            self.D=list(map(F,((9,12),(0,15),(d,e))))
            self.Y=[x|{6+i} for i,x in enumerate(self.D)]
            self.good=[(F((7,8)),1)]
            self.clean=[(F((7,8)),self.A[0]),(F((6,8)),self.A[1])]
            self.H=list(map(F,((0,1,10,11,13,14),(1,2,3,4,16,17))))
            self.H.append(self.A[2]|(self.X[d//3]-{d})|(self.X[e//3]-{e}))
        elif mode == 'dirty':
            # s=2 (self-free tail), 3 or 4 (tail free owner=head).
            self.s=typ; self.t=15
            self.X=[F(range(3*r,3*r+3)) for r in range(6)]
            self.A=list(map(F,((0,1),(3,4))))
            self.D=list(map(F,((6,9),(0,12))))
            self.Y=[self.D[0]|{self.s},self.D[1]|{15}]
            self.good=[] if self.s//3==0 else [(self.X[self.s//3]-{self.s},1)]
            self.clean=[]
            self.H=list(map(F,((0,1,7,8,10,11),(1,2,3,4,13,14,16,17))))
        else:
            self.A=list(map(F,((0,1),(3,4),(6,7))))
            if typ==0:
                self.owner=7; d=((9,12),(0,15),(1,18)); b=((0,1),(),())
                h=((0,1,10,11,13,14),(1,2,3,4,16,17),(0,2,6,7,19,20))
            elif typ==1:
                self.owner=7; d=((3,6),(9,12),(15,18)); b=((),(4,),(7,))
                h=((0,1,4,5,7,8),(3,4,10,11,13,14),(6,7,16,17,19,20))
            elif typ==2:
                self.owner=6; d=((3,6),(9,12),(10,15)); b=((),(4,),(7,))
                h=((0,1,4,5,7,8),(3,4,10,11,13,14),(6,7,9,11,16,17))
            elif typ==3:
                self.owner=7; d=((9,12),(0,15),(3,18)); b=((1,),(4,),())
                h=((0,1,10,11,13,14),(1,2,3,4,16,17),(4,5,6,7,19,20))
            elif typ==4:
                self.owner=6; d=((9,12),(0,15),(3,10)); b=((1,),(4,),())
                h=((0,1,10,11,13,14),(1,2,3,4,16,17),(4,5,6,7,9,11))
            elif typ==5:
                self.owner=6; d=((6,9),(0,12),(3,15)); b=((1,),(4,),())
                h=((0,1,7,8,10,11),(1,2,3,4,13,14),(4,5,6,7,16,17))
            else: raise ValueError('unknown motif')
            self.X=[F(range(3*r,3*r+3)) for r in range(self.owner+1)]
            self.D=list(map(F,d)); self.H=list(map(F,h))
            self.Y=[x|{3*self.owner+i} for i,x in enumerate(self.D)]
            self.good=[(self.X[self.owner]-{3*self.owner+i},z) for i in range(3) for z in b[i]]
            self.clean=[(self.X[self.owner]-{3*self.owner+i},self.A[i]) for i in range(3)]
    def force(self, lines, bases, points, forbidden=F()):
        p,f = F(points),F(forbidden)
        rest = list(lines)
        while True:
            hit = next((i for i,(l,_) in enumerate(rest) if len(l&p) >= 2), None)
            if hit is None:
                break
            l,g = rest.pop(hit)
            p |= l; f |= g
        if p&f or any(b <= p for b in bases):
            return None
        paired = F().union(*(row&p for row in self.X if len(row&p) == 2))
        eligible = [self.D[0],self.Y[1]] if self.mode=="dirty" else self.D
        if any(len(d&paired)>=2 or (a <= p and d&p) for a,d in zip(self.A,eligible)):
            return None
        if any(pair <= p and b in p for pair,b in self.good):
            return None
        if any(pair <= p and a <= p for pair,a in self.clean):
            return None
        return tuple(rest+[(p,f)])
    def options(self, lines, bases, i):
        if i == len(self.Y): # shared free owner in motif
            for q in pairs(self.X[self.owner]):
                p = F().union(*(y-q for y in self.Y if y&q))
                if self.force(lines,bases,p,q) is not None:
                    yield p,q
            return
        hit = any(self.A[i] <= p and self.Y[i]&p for p,_ in lines)
        for p in pairs(self.Y[i]):
            for q in pairs(self.X[i]):
                if q & self.Y[i]: continue
                if any(len(q&y)==2 for j,y in enumerate(self.Y) if i!=j): continue
                matching = (p == self.D[i] or (self.mode=="dirty" and i==1)) and q == self.A[i]
                if hit and not matching: continue
                forbidden = q | self.A[i]
                if not matching or self.X[i]&self.Y[i]:
                    forbidden |= self.X[i]
                pts = p | F().union(*(y-q for j,y in enumerate(self.Y) if i!=j and y&q))
                if self.force(lines,bases,pts,forbidden) is not None:
                    yield pts,forbidden
    def reverse_possible(self, lines, bases):
        n = len(self.Y) + (self.mode == 'motif')
        # For pair mode match the constructor's relaxation: enumerate both
        # option lists in the original world, not a stronger adaptive test.
        if self.mode == 'dirty':
            a = tuple(self.options(lines,bases,0))
            b = tuple(self.options(lines,bases,1))
            for p,f in a:
                after = self.force(lines,bases,p,f)
                for q,g in b:
                    if self.force(after,bases,q,g) is not None:
                        return True
            return False
        def visit(w,i):
            if i==n: return True
            return any(visit(self.force(w,bases,p,f),i+1)
                       for p,f in self.options(w,bases,i))
        return visit(lines,0)
    def build(self):
        need(len(set().union(*self.X))==3*len(self.X), 'source partition')
        need(all(len(y)==3 for y in self.Y), 'target triples')
        need(len(set().union(*self.Y))==3*len(self.Y), 'disjoint targets')
        lines=(); bases=F(self.X+self.Y)
        for h in self.H:
            lines=self.force(lines,bases,h)
            if lines is None:return None
        if self.mode=='selfowner':
            lines=self.force(lines,bases,F().union(*self.D),self.X[2])
            if lines is None:return None
        if not self.reverse_possible(lines,bases):return None
        return lines,bases
    def init(self):
        w=self.build();need(w is not None,'root inconsistent');return w

class Replay:
    def __init__(self, root, filename):
        self.r=root
        self.records=iter(Path(filename).read_text().splitlines())
        self.stats=Counter();self.depth=0
    def take(self):
        rec=next(self.records).split()
        need(bool(rec),'empty record')
        return rec
    def node(self,lines,bases,depth=0):
        self.stats['nodes']+=1;self.depth=max(depth,self.depth)
        rec=self.take();need(rec[0]=='P','path record')
        goal,n=map(int,rec[1:3]);moves=list(map(int,rec[3:]))
        if self.r.mode=='dirty':
            need(goal in (0,1,2),'pair goal');goal=1<<goal if goal<2 else 3
        else: need(1<=goal<=7,'cycle goal')
        targets=[i for i in range(len(self.r.Y)) if goal>>i&1]
        need(1<=n<=3*len(targets) and len(moves)==4*n,'length bound')
        self.stats['fixed'+str(len(targets))]+=1
        self.stats['moves'+str(n)]+=1
        state=list(self.r.X);tested=[]
        for i,j,a,b in zip(*(iter(moves),)*4):
            need(0<=i<j<len(state) and a in state[i] and b in state[j],'literal swap')
            state[i]=(state[i]-{a})|{b};state[j]=(state[j]-{b})|{a}
            for row in (state[i],state[j]):
                need(len(row)==3 and not any(row<=l for l,_ in lines),'path violates forced line')
                tested.append(row)
        need(all(state[i]==self.r.Y[i] for i in targets),'goal not attained')
        prefix=set(bases);children=0
        for row in tested:
            if row in prefix:continue
            child=self.r.force(lines,prefix,row)
            if child is not None and self.r.reverse_possible(child,prefix):
                need(self.take()==['B',str(mask(row))],'missing first-failure branch')
                self.stats['branches']+=1;children+=1
                self.node(child,F(prefix),depth+1)
            prefix.add(row)
        need(self.take()==['E'],'node end')
        if not children:self.stats['leaves']+=1
    def run(self,root_index=None):
        if self.r.mode=='dirty':
            need(self.take()==['R',str(root_index),str(self.r.s),str(self.r.t)],'root index')
        elif self.r.mode=='selfowner':
            need(self.take()==['R',str(root_index),str(self.r.d),str(self.r.e)],'selfowner root')
        self.node(*self.r.init())
        need(self.take()==['Z','1'],'incomplete certificate')
        need(next(self.records,None) is None,'extra certificate records')
        need(self.stats['nodes']-self.stats['branches']==1,'tree identity')
        return self.stats,self.depth

def main():
    mode=sys.argv[1]; directory=Path(sys.argv[2] if len(sys.argv)>2 else '.')
    total=Counter();depth=0
    if mode=='dirty':
        for ix,s in enumerate((2,3,4)):
            stats,d=Replay(Root('dirty',s),directory/f'dirtyhead-{s}-15-0.cert').run(ix)
            total.update(stats);depth=max(depth,d);print('DIRTY',s,dict(stats),'depth',d)
        need(total['nodes']==407 and total['branches']==404,'observed dirty tree counts')
    elif mode=='motif':
        for typ in range(6):
            stats,d=Replay(Root('motif',typ),directory/f'motif144-{typ}.cert').run()
            total.update(stats);depth=max(depth,d);print('MOTIF',typ,dict(stats),'depth',d)
        need(total['nodes']==18047 and total['branches']==18041,'motif node counts')
    elif mode=='selfowner':
        excluded=0;ix=0;unavailable={0,6,7,8,9,12,15}
        # Unused known labels; one or two new donor rows with canonical
        # designated outsiders 18 and 21. Demand pair unordered.
        for d,e in combinations([x for x in range(1,19) if x not in unavailable]+[21],2):
            if d//3==e//3 or (e==21 and d!=18):continue
            root=Root('selfowner',(d,e))
            if root.build() is None:excluded+=1;continue
            stats,dep=Replay(root,directory/f'selfowner144-{d}-{e}.cert').run(ix)
            total.update(stats);depth=max(depth,dep);ix+=1
            print('SELFOWNER',d,e,dict(stats),'depth',dep)
        need(ix==6 and excluded==54,'selfowner root coverage')
        need(total['nodes']==868 and total['branches']==862,'selfowner node counts')
        print('roots',ix,'excluded',excluded)
    else: raise ValueError('mode must be motif, dirty or selfowner')
    print('PASS',mode,dict(total),'max depth',depth)

if __name__=='__main__': main()
