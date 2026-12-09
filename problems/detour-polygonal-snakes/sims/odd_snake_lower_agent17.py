#!/usr/bin/env python3
"""Exact diagnostics of Agent17's eventual odd-snake lower theorem.
Uses local detour distances and cross-block fibres; no external dependencies.
The Snake class implements monotone exact tie closure, shared with the even
exceptional-residue checker. Verify closure of the proposed witness and of
its union with every one missing vertex, which proves maximality per graph.
"""
from snake_exception_agent17 import Snake as Base


class Snake(Base):
    def __init__(self, h, t):
        self.h=h; self.k=2*h+1; self.p=2*h; self.t=t
        p=self.p; self.N=p*t+1; self.full=(1<<self.N)-1
        self.lam=[]; self.rho=[]; self.fib={}
        for x in range(self.N):
            a,j=divmod(x,p)
            if j: ell=p-self.cdist(j,p); r=self.cdist(0,j)
            else: ell=r=0
            L,R=p*a+ell,p*a+r
            self.lam.append(L); self.rho.append(R)
            self.fib[L+R]=self.fib.get(L+R,0)|(1<<x)
        self.local={}
        for i in range(p+1):
            for j in range(i+1,p+1):
                self.local[i,j]=sum(1<<z for z in range(p+1)
                    if self.cdist(i,z)==self.cdist(j,z))


def witness(h,t):
    p=2*h; m=h//2
    assert h>=3 and t>=m+2
    if h%2:
        return [0]+[p*a+2*a for a in range(1,m+1)]
    return [h-1]+[p*a+h-2*a for a in range(1,m)]+[p*m+p-1]


def test(h,t,raw=False):
    s=Snake(h,t); pts=witness(h,t); S=sum(1<<x for x in pts)
    assert len(pts)==h//2+1 and s.closure(S)==S,(h,t,'closed')
    if raw:
        for x in pts:
            for y in range(s.N):
                if x!=y:
                    w=sum(1<<z for z in range(s.N)
                        if s.distance(x,z)==s.distance(y,z))
                    assert w==s.ties(x,y),(h,t,x,y)
    for v in range(s.N):
        if not (S>>v&1):
            assert s.closure(S,v)==s.full,(h,t,v,'extension')
    s.ties.cache_clear()
    return s.N-len(pts)


def main():
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lo',type=int,default=3)
    parser.add_argument('--hi',type=int,default=32)
    args=parser.parse_args()
    count=graphs=0
    for h in range(args.lo,args.hi+1):
        m=h//2
        for t in (m+2,2*m+3):
            count+=test(h,t,raw=h<=5)
            graphs+=1
        print('PASS h=',h,'graphs=',graphs,'closures=',count,flush=True)
    print('TOTAL',graphs,count,flush=True)


if __name__=='__main__':main()
