"""Sparse-default max-sum elimination for beta-acyclic neighborhood constraints."""
from dataclasses import dataclass
import random
import networkx as nx
from chordal_full_cover_agent16 import masks,brute
from strongly_dually_chordal_agent16 import strongly,nonoverlap

@dataclass
class Constraint:
    scope:int
    default:object # None represents minus infinity
    table:dict
    def value(self,a):return self.table.get(a&self.scope,self.default)

def add(a,b):return None if a is None or b is None else a+b

def total(c,a):
    z=0
    for f in c:z=add(z,f.value(a))
    return z

def best(a,b):
    if a is None:return b
    if b is None:return a
    return max(a,b)

def eliminate(n,C):
    remaining=(1<<n)-1;history=[]
    while remaining:
        for j in range(n):
            x=1<<j
            if not remaining&x:continue
            chain=sorted((f for f in C if f.scope&x),key=lambda f:f.scope.bit_count())
            if all(a.scope&b.scope==a.scope for a,b in zip(chain,chain[1:])):break
        else:raise ValueError('not beta acyclic')
        H=[]
        for i,c in enumerate(chain):
            T={}
            for a in {a&~x for a in c.table}:
                p=best(total(chain[:i],a),total(chain[:i],a|x))
                q=best(total(chain[:i+1],a),total(chain[:i+1],a|x))
                z=None if p is None or q is None else q-p
                if z!=c.default:T[a]=z
            H.append(Constraint(c.scope&~x,c.default,T))
        history.append((x,chain))
        C=[f for f in C if not f.scope&x]+H
        remaining^=x
    value=total(C,0)
    if value is None:return None,None
    a=0
    for x,chain in reversed(history):
        a0=total(chain,a);a1=total(chain,a|x)
        if a0 is None or (a1 is not None and a1>a0):a|=x
    return value,a

def graph_constraints(g,weights,mode):
    C=[]
    for N,w in zip(masks(g),weights):
        singletons={1<<i:w for i in range(len(g)) if N>>i&1}
        if mode=='full':C.append(Constraint(N,0,{0:None,**singletons}))
        elif mode=='free':C.append(Constraint(N,0,singletons))
        elif mode=='pack':C.append(Constraint(N,None,{0:0,**singletons}))
        else:raise ValueError(mode)
    return C

def direct(g,weights,mode):
    C=graph_constraints(g,weights,mode);b=None
    for a in range(1<<len(g)):b=best(b,total(C,a))
    return b

def main():
    rng=random.Random(1616);count=0
    for g in nx.graph_atlas_g():
        if not g or not strongly(g):continue
        n=len(g)
        for w in [[1]*n,[rng.randrange(-5,6) for _ in g],[rng.randrange(1<<90,1<<100) for _ in g]]:
            for mode in ('full','free','pack'):
                C=graph_constraints(g,w,mode);u,a=eliminate(n,C)
                assert total(C,a)==u==direct(g,w,mode),(g,w,mode,u,a)
                if w[0]==1 and all(v==1 for v in w):
                    if mode=='full':assert u==brute(g)
                    if mode=='pack':assert u==nonoverlap(g)
                count+=1
        C=graph_constraints(g,[1]*n,'full')
        for i in rng.sample(list(g),min(2,n)):
            v=1<<i;C.append(Constraint(v,None,{rng.choice([0,v]):0}))
        u,a=eliminate(n,C);b=None
        for j in range(1<<n):b=best(b,total(C,j))
        assert u==b and (u is None or total(C,a)==u)
        count+=1
    print('weighted optimization and pinning certificates:',count,'PASS')
if __name__=='__main__':main()
