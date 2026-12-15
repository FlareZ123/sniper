#!/usr/bin/env python3
"""Exact diagnostics for A51 fixed-boundary rank-only MAK theorem."""
from argparse import ArgumentParser
from bisect import bisect_left
from itertools import permutations, product


def K(a,b,u,v):
    return int(b<a and v<a)+int(v<u and a<v)


def Q(w):
    return sum(K(w[i],w[i+1],w[j-1],w[j])
               for j in range(2,len(w)) for i in range(j-1))


def M(w):
    return Q(w)+sum(a>b for a,b in zip(w,w[1:]))


def G(s,x,u,v):
    return 0 if x==s else K(s,x,u,v)


def rootQ(w):
    s=w[0]
    result=0
    for j in range(2,len(w)):
        u,v=w[j-1:j+1]
        for i in range(j-1):
            a,b=w[i:i+2]
            c=K(a,b,u,v)+G(s,a,u,v)-G(s,b,u,v)
            assert c>=0
            result+=c
    return result


class Chamber:
    def __init__(self,P,S):
        self.P,self.S=P,S
        self.s,self.t=P[-1],S[0]
        self.markers=sorted(P+S)
        self.B0=M(P+S)-M((self.s,self.t))-self.boundary_desc(self.s,self.t)
        assert self.B0>=0

    def ell(self,y):
        return sum(a<y for a in self.P[:-1])

    def rho(self,y):
        return sum(a<y for a in self.S[1:])

    def B(self,x):
        return (sum(a>b and a>x for a,b in zip(self.P,self.P[1:]))+
                sum(a>b and x<b for a,b in zip(self.S,self.S[1:])))

    def boundary_desc(self,u,y):
        return (self.ell(y)+self.rho(u)) if u>y else 0

    def p(self,u,y):
        return (self.boundary_desc(u,y)+
                int(u>y and u<self.s and y<self.s)+
                2*int(u>y and u>self.s and y>self.s))

    def gap(self,x):
        return bisect_left(self.markers,x)

    def threshold(self,lam):
        if self.s<self.t:
            return 0
        return min([self.ell(self.t)+self.rho(self.s)]+
                   [lam[g]+gleft+self.rho(self.s)
                    for g in range(self.gap(self.t))
                    for gleft in [sum(self.gap(a)<g for a in self.P[:-1])]])

    def e(self,u,y,lam):
        return self.p(u,y)+(0 if y==self.t else lam[self.gap(y)])

    def adjusted(self,u,y,lam,c):
        return self.e(u,y,lam)-c*int(u>=self.s>y)+c*int(u<self.s<=y)

    def check_word(self,v,lam=None):
        z=(self.s,)+v+(self.t,)
        w=self.P+v+self.S
        adj=list(zip(z,z[1:]))
        assert M(w)==M(z)+self.B0+sum(map(self.B,v))+sum(self.boundary_desc(u,y) for u,y in adj),w
        qs=rootQ(z)
        assert Q(z)-qs==sum(u<self.s and y<self.s for u,y in adj)+sum(u>y>self.s for u,y in adj),w
        assert M(z)==qs+sum(x<self.s for x in z)+sum(self.s>u>y for u,y in adj)+2*sum(u>y>self.s for u,y in adj),w
        if lam is None:
            lam=tuple((g+sum(self.P))%3 for g in range(len(self.markers)+1))
        c=self.threshold(lam)
        C=-c
        a0=C-self.B0-int(self.t<self.s)
        F=M(w)+a0+sum(lam[self.gap(x)]-self.B(x)-int(x<self.s) for x in v)
        assert F==qs+C+sum(self.e(u,y,lam) for u,y in adj),w
        adjp=[self.adjusted(u,y,lam,c) for u,y in adj]
        assert min(adjp)>=0 and F==qs+sum(adjp)>=0,w

    def representatives(self):
        # Markers are spaced by 20; representatives lie strictly in each gap.
        return (self.markers[0]-10,)+tuple(x+1 for x in self.markers)

    def graph_min(self,lam):
        # Fixed marker rank-gap graph. Same-gap edges have nonnegative
        # weight, so they cannot lower shortest distances.
        reps=self.representatives()
        vertices=(self.s,)+reps+(self.t,)
        d={self.s:0}
        unseen=set(vertices)
        while unseen:
            u=min(unseen,key=lambda x:d.get(x,float('inf')))
            unseen.remove(u)
            if u==self.t:
                return d[u]
            for y in unseen:
                d[y]=min(d.get(y,float('inf')),d[u]+self.e(u,y,lam))
        raise AssertionError('terminal unreachable')


def test_small(maxn):
    words=splits=0
    for n in range(2,maxn+1):
        for w in permutations(range(n)):
            words+=1
            for r in range(1,n):
                for h in range(1,n-r+1):
                    ch=Chamber(w[:r],w[n-h:])
                    ch.check_word(w[r:n-h])
                    splits+=1
    print('literal words',words,'boundary splits',splits)


def test_chambers(maxm):
    chambers=pumps=graphs=edge_tests=0
    for m in range(2,maxm+1):
        for p in permutations(tuple(20*(x+1) for x in range(m))):
            for r in range(1,m):
                ch=Chamber(p[:r],p[r:]);s,t=ch.s,ch.t
                reps=ch.representatives()
                chambers+=1
                for g,x in enumerate(reps):
                    for k in (1,2,3,7):
                        v=tuple(range(x,x+k));z=(s,)+v+(t,)
                        excess=2*int(s<t<x)+int(t<x<s)
                        assert M(z)-sum(y<s for y in z)==excess,(s,t,v)
                        ch.check_word(v)
                        pumps+=1
                # Exhaust ternary tables for <=4 marks and binary for 5+.
                for lam in product(range(3 if m<=4 else 2),repeat=m+1):
                    c=ch.threshold(lam)
                    assert ch.graph_min(lam)==c,(p,r,lam)
                    assert min([ch.e(s,t,lam)]+[ch.e(s,x,lam)+ch.e(x,t,lam) for x in reps])==c
                    graphs+=1
                    # Check all gap transitions, including both orders within
                    # each gap, and terminal/start cases.
                    middles=reps+tuple(x+1 for x in reps)
                    for u in (s,)+middles:
                        for y in middles+(t,):
                            if u!=y:
                                assert ch.adjusted(u,y,lam,c)>=0,(p,r,lam,u,y)
                                edge_tests+=1
    print('marker chambers',chambers,'pumped words',pumps,'slope tables',graphs,'local reweight checks',edge_tests)


if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--maxn',type=int,default=7);ap.add_argument('--max-markers',type=int,default=5)
    a=ap.parse_args();test_small(a.maxn);test_chambers(a.max_markers)
    print('PASS rank-only MAK decomposition, finite inequalities, and positive reweight')
