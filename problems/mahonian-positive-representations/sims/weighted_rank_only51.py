#!/usr/bin/env python3
"""Exact diagnostics of the weighted two-sided descent / rank-only theorem."""
from argparse import ArgumentParser
from bisect import bisect_left
from itertools import permutations, product
from random import Random


def left(x,u,v,abc):
    if u<v:
        return 0
    a,b,c=abc
    return a if x<v else b if x<u else c


def right(x,u,v,abc):
    return left(-x,-v,-u,abc)


def raw(w,L,R,d):
    n=len(w)
    return (d*sum(u>v for u,v in zip(w,w[1:]))+
            sum(left(w[j],w[i],w[i+1],L)+right(w[i],w[j-1],w[j],R)
                for j in range(2,n) for i in range(j-1)))


def pot(s,u,x,abc):
    a,b,c=abc
    return (b if u<x else min(a,b) if x<u<s else 0) if x<s else 0


def root_left(w,abc):
    s=w[0];total=0
    for j in range(2,len(w)):
        x=w[j]
        for i in range(j-1):
            u,v=w[i:i+2]
            c=left(x,u,v,abc)+pot(s,u,x,abc)-pot(s,v,x,abc)
            assert c>=0
            total+=c
    return total


def root_right(w,abc):
    return root_left(tuple(-x for x in reversed(w)),abc)


class Chamber:
    def __init__(self,P,S,L,R,d):
        self.P,self.S=P,S;self.L,self.R,self.d=L,R,d
        self.s,self.t=P[-1],S[0];self.markers=sorted(P+S)
        self.delta=d-L[1]-R[1]
        assert self.delta>=0
        self.B0=raw(P+S,L,R,d)-raw((self.s,self.t),L,R,d)-self.J(self.s,self.t)
        assert self.B0>=0

    def J(self,u,v):
        return sum(left(x,u,v,self.L) for x in self.S[1:])+sum(right(x,u,v,self.R) for x in self.P[:-1])

    def A(self,x):
        return sum(left(x,u,v,self.L) for u,v in zip(self.P,self.P[1:]))+sum(right(x,u,v,self.R) for u,v in zip(self.S,self.S[1:]))

    def p(self,u,v):
        s,t=self.s,self.t;al,bl,cl=self.L;ar,br,cr=self.R
        return (self.J(u,v)+self.d*int(u>v)
                +(min(al,bl)-bl)*int(s>u>v)-bl*int(u>=s>v)
                +(min(ar,br)-br)*int(u>v>t)-br*int(u>t>=v))

    def D(self,u,v):
        return self.J(u,v)+self.delta*int(u>v)

    def gap(self,x):
        return bisect_left(self.markers,x)

    def reps(self):
        return (self.markers[0]-10,)+tuple(x+1 for x in self.markers)

    def lam(self,x,coeff):
        return 0 if x in (self.s,self.t) else coeff[self.gap(x)]

    def e(self,u,v,coeff):
        return self.p(u,v)+self.lam(v,coeff)

    def gaps_min(self,coeff,reps):
        s,t=self.s,self.t
        if s<t:
            return 0,()
        best=None
        for u in (s,)+tuple(x for x in reps if x>s):
            for v in (t,)+tuple(x for x in reps if x<t):
                C=self.D(u,v)+self.lam(u,coeff)+self.lam(v,coeff)
                z=tuple(x for x in (u,v) if x not in (s,t))
                assert self.p(u,v)==self.D(u,v)
                assert root_left((s,)+z+(t,),self.L)+root_right((s,)+z+(t,),self.R)==0
                if best is None or C<best[0]:
                    best=C,z
        return best

    def graph(self,coeff,reps):
        vs=(self.s,)+tuple(reps)+(self.t,)
        D={self.s:0};unused=set(vs)
        while unused:
            u=min(unused,key=lambda x:D.get(x,float('inf')))
            unused.remove(u)
            if u==self.t:
                continue
            for v in unused:
                D[v]=min(D.get(v,float('inf')),D[u]+self.e(u,v,coeff))
        for u in vs[:-1]:
            for v in vs[1:]:
                if u!=v:
                    assert D[v]<=D[u]+self.e(u,v,coeff)
        return D

    def check_word(self,v,coeff=None):
        s,t=self.s,self.t;bl=self.L[1];br=self.R[1]
        z=(s,)+v+(t,);w=self.P+v+self.S;adj=list(zip(z,z[1:]))
        assert raw(w,self.L,self.R,self.d)==raw(z,self.L,self.R,self.d)+self.B0+sum(self.A(x) for x in v)+sum(self.J(u,y) for u,y in adj),w
        ql=root_left(z,self.L);qr=root_right(z,self.R)
        assert raw(z,self.L,self.R,self.d)==ql+qr+bl*sum(x<s for x in z)+br*sum(x>t for x in z)+sum(self.p(u,y)-self.J(u,y) for u,y in adj),w
        assert all(self.p(u,y)>=self.D(u,y)>=0 for u,y in adj)
        if coeff is None:
            coeff=tuple((g+sum(self.P))%3 for g in range(len(self.markers)+1))
        # Half-integer representative ranks are exact for these integer inputs.
        marks=self.markers
        reps=(marks[0]-0.5,)+tuple(x+0.5 for x in marks)
        md,witness=self.gaps_min(coeff,reps)
        a0=-md-self.B0-bl*int(t<s)-br*int(s>t)
        F=raw(w,self.L,self.R,self.d)+a0+sum(coeff[self.gap(x)]-self.A(x)-bl*int(x<s)-br*int(x>t) for x in v)
        assert F==ql+qr-md+sum(self.e(u,y,coeff) for u,y in adj)
        assert F>=0
        distances=self.graph(coeff,reps)
        assert distances[t]==md
        def state(x):
            return x if x in (s,t) else reps[self.gap(x)]
        adjusted=[self.e(u,y,coeff)+distances[state(u)]-distances[state(y)] for u,y in adj]
        assert min(adjusted)>=0 and F==ql+qr+sum(adjusted)
        return len(witness)


def test_literal(maxn):
    weights=[((1,1,0),(0,0,1),1),
             ((1,2,0),(0,0,0),2),
             ((0,0,0),(1,2,0),2),
             ((3,1,2),(4,2,1),3),
             ((0,2,3),(1,4,0),8),
             ((0,0,0),(0,0,0),0)]
    count=0
    for n in range(2,maxn+1):
        for w in permutations(range(n)):
            for r in range(1,n):
                for h in range(1,n-r+1):
                    for L,R,d in weights:
                        ch=Chamber(w[:r],w[n-h:],L,R,d)
                        ch.check_word(w[r:n-h]);count+=1
    print('weighted literal checks',count)


def test_intervals():
    count=0
    for x,u,v,y,z in product(range(7),repeat=5):
        if u<=v or y<=z or max(v,z)>min(u,y) or x in (u,v,y,z):
            continue
        for abc in ((1,0,0),(0,1,0),(0,0,1)):
            a,b=max(u,y),min(v,z)
            assert left(x,a,b,abc)<=left(x,u,v,abc)+left(x,y,z,abc)
            assert right(x,a,b,abc)<=right(x,u,v,abc)+right(x,y,z,abc)
            count+=2
    print('interval-merging basis checks',count)


def test_chambers(trials):
    rng=Random(5103);pairs=pumps=0;twowitness=0
    for _ in range(trials):
        m=rng.randrange(2,8);r=rng.randrange(1,m)
        p=tuple(rng.sample([20*(i+1) for i in range(m)],m))
        L,R=tuple(rng.randrange(4) for _ in range(3)),tuple(rng.randrange(4) for _ in range(3))
        d=L[1]+R[1]+rng.randrange(4)
        ch=Chamber(p[:r],p[r:],L,R,d);s,t=ch.s,ch.t
        coeff=tuple(rng.randrange(5) for _ in range(m+1));reps=ch.reps()
        md,word=ch.gaps_min(coeff,reps);dist=ch.graph(coeff,reps)
        assert dist[t]==md
        assert root_left((s,)+word+(t,),L)+root_right((s,)+word+(t,),R)==0
        assert sum(ch.e(u,v,coeff) for u,v in zip((s,)+word,word+(t,)))==md
        if len(word)==2:twowitness+=1
        pairs+=1
        for x in reps:
            k1,k2=1,7
            v1=tuple(range(x,x+k1));v2=tuple(range(x,x+k2));g=ch.gap(x)
            F1=raw(ch.P+v1+ch.S,L,R,d);F2=raw(ch.P+v2+ch.S,L,R,d)
            assert F2-F1==(k2-k1)*(ch.A(x)+L[1]*int(x<s)+R[1]*int(x>t))
            ch.check_word(v2,coeff);pumps+=1
        values=tuple(x+i for x in reps for i in range(4))
        v=tuple(rng.sample(values,rng.randrange(min(20,len(values))+1)))
        ch.check_word(v,coeff)
    print('weighted chambers',pairs,'two-interior minimizers',twowitness,'pumped words',pumps)


def test_sharp():
    ch=Chamber((100,),(40,120,80,60,20),(3,1,3),(1,1,3),3)
    co=(0,1,2,2,1,1,0);s,t=ch.s,ch.t;reps=ch.reps()
    mu,w=ch.gaps_min(co,reps)
    assert mu==5 and w==(121,10)
    assert min([ch.e(s,t,co)]+[ch.e(s,x,co)+ch.e(x,t,co) for x in reps])==7
    print('strict two-interior witness',w,mu)


if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--maxn',type=int,default=5);ap.add_argument('--trials',type=int,default=1200)
    a=ap.parse_args();test_intervals();test_literal(a.maxn);test_chambers(a.trials);test_sharp()
    print('PASS weighted rank-only theorem')
