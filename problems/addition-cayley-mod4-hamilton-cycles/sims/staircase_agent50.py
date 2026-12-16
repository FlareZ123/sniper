#!/usr/bin/env python3
"""Independent folded graph / primal check of staircase switch theorem."""
from math import gcd
from random import Random

class DSU:
    def __init__(self,n): self.p=list(range(n)); self.c=n
    def find(self,x):
        while self.p[x]!=x:
            self.p[x]=self.p[self.p[x]]; x=self.p[x]
        return x
    def join(self,x,y):
        x,y=self.find(x),self.find(y)
        if x!=y: self.p[x]=y; self.c-=1

def rows(r,s,h):
    d=s-r
    return [(1,0,(2*h+1)*r+1), (1,d,(2*h-3)*r+1),
            (-r,-r-1,(2*h-1)*r-1),(-r,-3*r-1,(2*h-5)*r-1)]

def macro(r,s,h,T,m):
    D=r+s; X=(m+h*r)%D; q=DSU(D*(h+1))
    for x in range(D): q.join(x,(-x)%D)
    for j in range(1,h+1):
        tj=(T+(j-1)*r)%D
        for x in range(D):
            z=(x-tj)%D
            if z>=r:q.join((j-1)*D+x,j*D+x)
            if z>=D-r:q.join((j-1)*D+x,j*D+(x+2*r)%D)
    for a in (r,s):
        for t in range(a):q.join(h*D+(X-t)%D,h*D+(X-a+1+t)%D)
    return q.c-1

def primal(r,s,h,T,m):
    D=r+s; n=2*m+1
    start=D+(T%D); cuts=[start+j*D for j in range(h)]
    assert cuts[0]>=D and m+1-cuts[-1]>=D
    color=[(i+sum(t<=i for t in cuts))%2 for i in range(m+1)]
    center=s*pow(2,-1,n)%n
    def fold(x):
        x%=n; return min(x,n-x)
    q=DSU(n); degree=[0]*n
    for a in (0,r,D):
        for v in range(n):
            w=(a-v)%n
            if w<=v:continue
            def face(x):
                z=x if a==0 else (-x if a==r else x-r)
                return fold(z-center)
            if color[face(v)]!=color[face(w)]:
                degree[v]+=1;degree[w]+=1;q.join(v,w)
    assert degree==[2]*n,(r,s,h,T,m,degree)
    return q.c

def main():
    rng=Random(5012684); macro_checks=primal_checks=ham=0
    for r in range(1,32,2):
        for s in range(3*r,241,2):
            D=r+s; d=s-r
            for h in range(2,min(D//r-2,12)+1):
                for T,m,a in rows(r,s,h):
                    expected=gcd(d,a)//2
                    assert macro(r,s,h,T,m)==expected,(r,s,h,T,m,a)
                    macro_checks+=1
                    if rng.randrange(20)==0 and gcd(r,s)==1:
                        m%=D
                        need=D+(T%D)+(h-1)*D+D-1
                        m+=max(0,(need-m+D-1)//D)*D
                        assert primal(r,s,h,T,m)==expected,(r,s,h,T,m,a)
                        primal_checks+=1;ham+=expected==1
    print(f'{macro_checks} exact macro identities; {primal_checks} independent primal reconstructions; {ham} Hamilton successes: PASS')
if __name__=='__main__':main()
