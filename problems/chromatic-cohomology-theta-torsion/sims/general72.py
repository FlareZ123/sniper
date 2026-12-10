"""Independent exact all-depth odd-budget closure using the A30 base
normal forms and two-terminal path splitting. Reuses exact DVR primitives
from cactus72_path.py, not A19's state list or elimination code.
"""
from cactus72_path import *
from itertools import product

def X(a):
    ax=[(i,0) for i in range(a)]+[(i+1,0) for i in range(a)]
    return make(ax,[[{i+1:1} if i<a-1 else {2*a-1:2} for i in range(a)]+[{a+i+1:1} if i<a-1 else {} for i in range(a)]])
def Y():return make([(0,0),(1,0),(2,2)],[[{1:1},{2:1},{}]])
def L():return make([(0,0),(1,0),(1,2),(2,2),(3,2)],[[{1:1},{3:-1},{3:1},{4:1},{}]])

class BudgetDP:
    def __init__(self):self.st=defaultdict(set);self.cost={};self.count=Counter()
    def put(self,M,b,edge_closure=True):
        if high(M):raise AssertionError(('inflation',b,M))
        if pure(M):return
        for N in split(M):
            if high(N):raise AssertionError(('inflation',b,N))
            if N==A or pure(N) or N in self.cost:continue
            self.st[b].add(N);self.cost[N]=b
            if edge_closure:
                self.count[b,'unary']+=1
                self.put(bridge(N),b,False)
    def tuples(self,k,b):
        if k==0:
            if b==0:yield ()
            return
        for i in range(1,b-k+2):
            for M in sorted(self.st[i],key=repr):
                for ts in self.tuples(k-1,b-i):yield (M,)+ts
    def run(self,B):
        # Base representatives are inserted in nondecreasing assigned cost.
        for b,mods in [(1,[interval(1),interval(3)]),(2,[interval(2)]),(3,[X(1),X(3)]),(4,[Y(),L()])]:
            for M in mods:self.put(M,b)
            print('base',b,'new',len(self.st[b]),'unary',self.count[b,'unary'],flush=True)
        K={interval(i) for i in range(1,5)}
        for b in range(5,B+1):
            for i in range(1,b//2+1):
                for M in sorted(self.st[i],key=repr):
                    for N in sorted(self.st[b-i],key=repr):
                        if i==b-i and repr(M)>repr(N):continue
                        self.count[b,'fuse']+=1;self.put(fuse(M,N),b)
            for k in range(2,b+1):
                q=b-int(k%2==0)
                if q<k:continue
                for ts in self.tuples(k,q):
                    if repr(ts)>repr(ts[::-1]) or all(M in K for M in ts):continue
                    self.count[b,'cycle']+=1
                    for M in raw_cycle(ts):self.put(M,b)
            print('budget',b,'new',len(self.st[b]),'total',len(self.cost),'tests',{k:self.count[b,k] for k in ('fuse','cycle','unary')},flush=True)
        print('ALL-DEPTH NO INFLATION',B,flush=True)
if __name__=='__main__':BudgetDP().run(7)
