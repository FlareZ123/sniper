#!/usr/bin/env python3
"""Independent exact Gaussian-rational check of theta-block minor moments.

No numerical roots or external packages. Each edge has second moment one;
means are Gaussian rationals represented by (real,imaginary) Fractions.
Every balanced submatrix of each test graph is checked, so this also covers
any admissibility restriction induced by identifying tail and head labels.
"""
from fractions import Fraction as Q
from itertools import combinations

ONE = (Q(1), Q(0))
ZERO = (Q(0), Q(0))

def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])

def conj(a):
    return (a[0], -a[1])

def neg(a):
    return (-a[0], -a[1])

class Graph:
    def __init__(self):
        self.side = []
        self.mu = {}
    def vertex(self, side):
        self.side.append(side)
        return len(self.side)-1
    def edge(self, u,v, mean=ONE):
        assert self.side[u]!=self.side[v]
        if self.side[u]: u,v=v,u
        assert (u,v) not in self.mu
        assert mean[0]**2+mean[1]**2<=1
        self.mu[u,v]=mean
    def theta(self, lengths, u=None):
        # u may be an articulation vertex in an existing block.
        if u is None: u=self.vertex(0)
        parity=lengths[0]%2
        assert all(m%2==parity and m>=1 for m in lengths)
        assert lengths.count(1)<=1
        v=self.vertex(self.side[u]^parity)
        if parity==0:
            gains=[(Q(1,2),Q(1,2))]*len(lengths)
        elif len(lengths)==2:
            gains=[ONE,(Q(-1,2),Q(0))]
        elif len(lengths)==3 and lengths[0]==1:
            gains=[ONE,(Q(-1,2),Q(1,2)),(Q(-1,2),Q(-1,2))]
        else:
            raise ValueError('not a constructive theta class')
        for m,gain in zip(lengths,gains):
            prev=u
            for j in range(1,m+1):
                nxt=v if j==m else self.vertex(self.side[u]^(j%2))
                mean=ONE
                if j==1:
                    mean=neg(gain) if (m//2)%2 else gain
                    # If u is a right vertex, conjugation reverses all cycle
                    # products; their required real parts are unchanged.
                self.edge(prev,nxt,mean)
                prev=nxt
        return v
    def leaf(self,u):
        v=self.vertex(1-self.side[u]);self.edge(u,v);return v
    def matchings(self, rows, cols):
        # Enumerate actual determinant terms and permutation parity.
        ans=[]
        def visit(i, avail, used, sign):
            if i==len(rows):
                ans.append((frozenset(used),sign));return
            for j,v in enumerate(avail):
                e=(rows[i],v)
                if e in self.mu:
                    visit(i+1,avail[:j]+avail[j+1:],used+[e],sign*(-1 if j%2 else 1))
        visit(0,list(cols),[],1)
        return ans
    def moment(self,terms):
        # Common edges use E |X_e|^2=1, not |E X_e|^2.
        z=Q(len(terms))
        for (a,sa),(b,sb) in combinations(terms,2):
            p=ONE
            for e in a-b:p=mul(p,self.mu[e])
            for e in b-a:p=mul(p,conj(self.mu[e]))
            z+=2*sa*sb*p[0]
        return z
    def check(self):
        l=[i for i,s in enumerate(self.side) if not s]
        r=[i for i,s in enumerate(self.side) if s]
        alln=matched=multiple=0;g=[]
        for k in range(min(len(l),len(r))+1):
            c=0
            for rows in combinations(l,k):
                for cols in combinations(r,k):
                    terms=self.matchings(rows,cols);alln+=1
                    z=self.moment(terms)
                    assert z==bool(terms),(rows,cols,terms,z)
                    c+=bool(terms);multiple+=len(terms)>1
            matched+=c;g.append(c)
        return alln,matched,multiple,g

def main():
    cases=[]
    for lengths in [(2,2,2,2,2),(2,4,6),(4,4,4),(2,2,4,4),
                    (3,3),(3,5),(1,3,3),(1,3,5),(1,5,5)]:
        g=Graph();g.theta(lengths);cases.append((str(lengths),g))
    g=Graph();v=g.theta((2,2,4));w=g.theta((1,3,3),v);g.leaf(w)
    cases.append(('glued theta blocks + bridge',g))
    g=Graph();v=g.theta((1,3,3));w=g.theta((2,2,2),v);g.leaf(w)
    cases.append(('opposite-side articulation',g))
    total=[0,0,0]
    for name,g in cases:
        a,b,c,coeff=g.check()
        print(name, 'vertices',len(g.side),'balanced',a,'matchable',b,'ambiguous',c,'gamma',coeff)
        total=[x+y for x,y in zip(total,[a,b,c])]
    print('TOTAL',total)
if __name__=='__main__':main()
