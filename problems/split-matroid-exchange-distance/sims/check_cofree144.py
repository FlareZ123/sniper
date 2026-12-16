#!/usr/bin/env python3
"""Independent set replay of A144 cofree-arc/triangle positive proof trees.
The constructor is not imported. Every consistent first-failure branch must occur.
Usage: python3 check_cofree144.py pair|cycle [certificate directory].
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
    def __init__(self, mode, s=None, t=None):
        self.mode = mode
        self.s = s
        self.t = t
        if mode == 'cycle':
            self.X = [F(range(3*r, 3*r+3)) for r in range(7)]
            self.A = list(map(F, ((0,1),(3,4),(6,7))))
            self.D = list(map(F, ((6,9),(0,12),(3,15))))
            self.Y = [d | {18+i} for i,d in enumerate(self.D)]
            self.good = [(self.X[6]-{18+i}, 1+3*i) for i in range(3)]
            self.clean = [(self.X[6]-{18+i}, self.A[i]) for i in range(3)]
            self.H = list(map(F, ((0,1,7,8,10,11),(1,2,3,4,13,14),(4,5,6,7,16,17))))
        else:
            self.X = [F(range(3*r, 3*r+3)) for r in range(5)]
            self.A = list(map(F, ((0,1),(3,4))))
            self.D = list(map(F, ((6,9),(0,12))))
            self.Y = [self.D[0] | {s}, self.D[1] | {t}]
            self.good = [] if s//3 == 0 else [(self.X[s//3]-{s}, 1)]
            self.clean = [] if t//3 == 1 else [(self.X[t//3]-{t}, self.A[1])]
            self.H = list(map(F, ((0,1,7,8,10,11),(1,2,3,4,13,14))))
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
        if any(d <= paired or (a <= p and d&p) for a,d in zip(self.A,self.D)):
            return None
        if any(pair <= p and b in p for pair,b in self.good):
            return None
        if any(pair <= p and a <= p for pair,a in self.clean):
            return None
        return tuple(rest+[(p,f)])
    def options(self, lines, bases, i):
        if i == len(self.Y): # shared free owner in cycle
            for q in pairs(self.X[6]):
                p = F().union(*(y-q for y in self.Y if y&q))
                if self.force(lines,bases,p,q) is not None:
                    yield p,q
            return
        hit = any(self.A[i] <= p and self.Y[i]&p for p,_ in lines)
        for p in pairs(self.Y[i]):
            for q in pairs(self.X[i]):
                if q & self.Y[i]: continue
                if any(len(q&y)==2 for j,y in enumerate(self.Y) if i!=j): continue
                matching = p == self.D[i] and q == self.A[i]
                if hit and not matching: continue
                forbidden = q | self.A[i]
                if not matching or self.X[i]&self.Y[i]:
                    forbidden |= self.X[i]
                pts = p | F().union(*(y-q for j,y in enumerate(self.Y) if i!=j and y&q))
                if self.force(lines,bases,pts,forbidden) is not None:
                    yield pts,forbidden
    def reverse_possible(self, lines, bases):
        n = len(self.Y) + (self.mode == 'cycle')
        # For pair mode match the constructor's relaxation: enumerate both
        # option lists in the original world, not a stronger adaptive test.
        if self.mode == 'pair':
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
    def init(self):
        need(len(set().union(*self.X))==3*len(self.X), 'source partition')
        need(all(len(y)==3 for y in self.Y), 'target triples')
        need(len(set().union(*self.Y))==3*len(self.Y), 'disjoint targets')
        lines=(); bases=F(self.X+self.Y)
        for h in self.H:
            lines=self.force(lines,bases,h)
            need(lines is not None,'root inconsistent')
        need(self.reverse_possible(lines,bases),'root reverse impossible')
        return lines,bases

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
        if self.r.mode=='pair':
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
        if self.r.mode=='pair':
            need(self.take()==['R',str(root_index),str(self.r.s),str(self.r.t)],'root index')
        self.node(*self.r.init())
        need(self.take()==['Z','1'],'incomplete certificate')
        need(next(self.records,None) is None,'extra certificate records')
        need(self.stats['nodes']-self.stats['branches']==1,'tree identity')
        return self.stats,self.depth

def main():
    mode=sys.argv[1];directory=Path(sys.argv[2] if len(sys.argv)>2 else '.')
    if mode=='pair':
        total=Counter();depth=0
        for ix,s,t in [(0,3,5),(1,4,5),(6,13,14),(7,14,13)]:
            stats,d=Replay(Root('pair',s,t),directory/f'cofree-{s}-{t}-0.cert').run(ix)
            total.update(stats);depth=max(depth,d)
            print('PAIR',s,t,dict(stats),'depth',d)
        need(total['nodes']==79 and total['branches']==75,'observed pair tree counts')
        print('PASS pair',dict(total),'max depth',depth)
    elif mode=='cycle':
        stats,depth=Replay(Root('cycle'),directory/'cycle144.cert').run()
        need(stats['nodes']==849 and stats['branches']==848,'observed cycle tree counts')
        print('PASS cycle',dict(stats),'max depth',depth)
    else: raise ValueError('mode must be pair or cycle')

if __name__=='__main__': main()
