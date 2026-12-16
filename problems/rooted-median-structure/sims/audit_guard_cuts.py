#!/usr/bin/env python3
"""Check every lazy clause is an instance of a proved necessary implication.
This does not trust a SAT model, solver, or discovery order.
See rank-three-d10-agent7.md for the mathematical justification.
"""
import argparse,collections,itertools

def subsets(m):
    a=m
    while True:
        yield a
        if not a:return
        a=(a-1)&m

def signature(xs,d,remove_private=False):
    s=[0]*(1<<len(xs));full=(1<<len(xs))-1
    for b in (1<<i for i in range(d)):
        q=sum(1<<i for i,x in enumerate(xs) if x&b)
        if q and q!=full:s[q]+=1
    if remove_private:
        for i in range(len(xs)):s[1<<i]-=1
    return tuple(s)

class Auditor:
    def __init__(self,d):
        self.d=d;self.n=1<<d;self.D=self.n-1;self.hmax=self.n+d*self.n//2
        self.E={};v=self.hmax
        for a in range(self.n):
            for b in subsets(self.D^a):
                v+=1;self.E[v]=(a,b)
        self.pats={signature(xs,d) for p in [(3,5,10,12),(3,3,12,12),(7,13,6,8),(3,3,28,28),(11,21,6,24),(1,22,26,28),(27,21,6,24)] for xs in itertools.permutations(p)}
    def v(self,x):return x+1
    def vertex(self,v):return 1<=v<=self.n
    def h(self,i,x):return self.n+i*(self.n//2)+((x>>(i+1))<<i)+(x&((1<<i)-1))+1
    def edge(self,v):
        if not self.n<v<=self.hmax:return None
        i,q=divmod(v-self.n-1,self.n//2);b=1<<i
        return i,(q& (b-1))|((q&~(b-1))<<1)
    def priv(self,xs):
        p=[]
        for i,x in enumerate(xs):
            u=0
            for j,y in enumerate(xs):
                if j!=i:u|=y
            p.append(x&~u)
        return p
    def private_face(self,xs,e):
        if e not in self.E:return None
        C=self.D;U=0
        for x in xs:C&=x;U|=x
        a,b=self.E[e];P=b&U
        if a!=C or b!=(self.D^U)|P:return None
        priv=self.priv(xs)
        if any((P&p).bit_count()!=1 for p in priv) or P.bit_count()!=len(xs):return None
        return C,U,P,priv
    def classify(self,c):
        if len(c)<3 or len(set(c))!=len(c) or any(x==0 for x in c):return None
        # First-step clauses for family or an exact lower boundary.
        if c[0]<0 and c[1]<0:
            x,y=-c[0],-c[1]
            if self.vertex(x) and self.vertex(y) and x!=y:
                x-=1;y-=1;need={self.v(x^(1<<i)) for i in range(self.d) if (x^y)&(1<<i)}
                if set(c[2:])==need:return 'vertex-firststep'
                # relative meet, optionally with one extra outside bit
                m=x&y
                if len(c)==4 and c[2]==self.v(m) and c[3] in self.E:
                    a,b=self.E[c[3]]
                    if (a,b)==(0,self.D^m) or a.bit_count()==1 and not a&(x|y) and b==self.D^(m|a):return 'relative-meet'
            hx,hy=self.edge(-c[0]),self.edge(-c[1])
            if hx is not None and hy is not None and hx[0]==hy[0]:
                i,x=hx;_,y=hy;b=1<<i
                if x!=y and set(c[2:])=={self.h(i,x^(1<<j)) for j in range(self.d) if (x^y)&(1<<j)}:return 'boundary-firststep'
                if len(c)==4 and c[2]<0 and self.vertex(-c[2]) and self.edge(c[3]) is not None:
                    k,z=self.edge(c[3])
                    if k==i and x!=z!=y and (x&z)==x and (z&y)==z and -c[2]==self.v(z|b):return 'boundary-convex'
        if len(c)>=4 and all(t<0 and self.vertex(-t) for t in c[:3]):
            xs=[-t-1 for t in c[:3]];priv=self.priv(xs)
            if not all(priv):return None
            U=xs[0]|xs[1]|xs[2]
            if set(c[3:])=={self.v(t) for t in subsets(U) if all(t&x!=x for x in xs)}:return 'clean-private-triple'
            if len(c)==4 and c[3]<0:
                p=self.private_face(xs,-c[3])
                if p is not None:
                    C,U,P,priv=p;x,y,z=xs
                    m=(U^C).bit_count()-3;dbl=(((x&y)|(x&z)|(y&z))^C).bit_count()
                    bad=any((x^C).bit_count()==1 for x in xs) or m<=6 and dbl<2
                    cs=[x^(P&q) for x,q in zip(xs,priv)]
                    rep=any(cs[i]==cs[j] and ((cs[i]&~cs[k]).bit_count()<2 or (cs[k]&~cs[i]).bit_count()<1) for i,j,k in [(0,1,2),(0,2,1),(1,2,0)])
                    if bad or rep:return 'private-triple-pattern'
        if len(c)==5 and all(t<0 and self.vertex(-t) for t in c[:4]) and c[4]<0:
            xs=[-t-1 for t in c[:4]]
            if self.private_face(xs,-c[4]) is not None and signature(xs,self.d,True) in self.pats:return 'private-four-pattern'
        return None

def main():
    p=argparse.ArgumentParser();p.add_argument('d',type=int);p.add_argument('cuts',nargs='+');a=p.parse_args();aud=Auditor(a.d)
    for path in a.cuts:
        counts=collections.Counter()
        with open(path) as f:
            for line,s in enumerate(f,1):
                z=list(map(int,s.split()))
                if not z or z[-1]!=0 or 0 in z[:-1]:raise ValueError((path,line,'DIMACS'))
                kind=aud.classify(z[:-1])
                if kind is None:raise ValueError((path,line,z))
                counts[kind]+=1
        print(path,sum(counts.values()),dict(sorted(counts.items())),flush=True)
if __name__=='__main__':main()
