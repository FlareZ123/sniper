#!/usr/bin/env python3
"""Check the new single-exception endpoint-owner code and scalar residual."""
from itertools import product
from math import factorial as f
from random import Random
import argparse
from unit_witness112 import carries, moves, histories


def endpoints(c):
    out={};stack=[]
    for i,x in enumerate(list(c)+[0]*len(c)):
        if x==2:stack.append(i)
        elif x==0 and stack:out[stack.pop()]=i
    assert not stack
    return out

def nonleaf(beta,i):
    return any(i<j<beta[i] for j in beta)

def check(entry,history):
    c=list(entry);S=sorted((j for j,x in enumerate(c) if x==1),reverse=True)
    stage=0;event=None;B=0;M=sum(nonleaf(endpoints(c),i) for i in endpoints(c))
    for time,(j,b) in enumerate(history):
        q=carries(c)
        if c[j]==2 and j and q[j-1]>0:
            B+=1
            if B>1:return 0
            # stage forest: virtually remove only the preceding inherited singletons
            virtual=list(entry)
            for i in S[:stage]:virtual[i]=0
            beta=endpoints(virtual)
            actual=endpoints(c)
            assert all(beta[i]==b0 for i,b0 in actual.items())
            root=max((i for i in range(j) if q[i]==0),default=-1)+1
            assert root in actual
            assert sum(nonleaf(beta,i) for i in beta)<=M
            event=(j,b,root,beta)
        elif event and c[j]==1 and j==event[0]:
            j0,b0,root,beta=event
            if (b0-j)%2==0:
                owner=next(i for i,bi in beta.items() if bi==b0)
                assert owner==root and nonleaf(beta,owner)
            else:
                owner=next(i for i,bi in beta.items() if bi==b)
                parent=max(i for i,bi in beta.items() if i<owner<bi)
                assert parent==root and nonleaf(beta,owner)
        if j in S:
            assert j==S[stage];stage+=1
        c[j]-=1
    return int(B==1)


def random_one_exception(c,rng):
    hist=[];B=0
    while any(c):
        q=carries(c)
        valid=[(j,b) for j,b in moves(c,q) if B==0 or c[j]==1 or j==0 or q[j-1]==0]
        if not valid:return None
        j,b=rng.choice(valid)
        B+=int(c[j]==2 and j>0 and q[j-1]>0)
        hist.append((j,b));c[j]-=1
    return hist


def scalar(t,m,v):
    K=m+v;o=t-m;M=min(t-1,m+3);C=6*(3-v)*M
    q=min(t//2+1+v,o+1+v)
    lay=(10 if m==2 else min(f(m+3)//6,2*m*(f(m+2)//6)))*f(o)
    cat=C*f(o)*f(q)**(K//q)*f(K%q)
    if (t,m,v)==(13,8,2):
        # If any group has size 8, all three special odds occur there,
        # so the inherited singleton order divides its factorial by 2.
        cat=C*f(5)*max(f(7)*f(3),f(8)*f(2)//2)
    return min(lay,cat)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--n',type=int,default=6);ap.add_argument('--random',type=int,default=2000)
    args=ap.parse_args();N=hits=0
    for n in range(1,args.n+1):
        for c in product(range(3),repeat=n):
            for h in histories(list(c)):
                N+=1;hits+=check(c,h)
    rng=Random(112416802);rnd=0
    for _ in range(args.random):
        c=tuple(rng.randrange(3) for _ in range(rng.randrange(1,101)))
        h=random_one_exception(list(c),rng)
        if h:rnd+=check(c,h)
    sc=0
    for t in range(13,24):
        for m in range(2,t+1):
            for v in range(3):
                assert scalar(t,m,v)<=f(t-1),(t,m,v)
                sc+=1
    for t in (24,25):
        Q=t//2+3
        assert 18*(t-1)*f(Q)*f(t+2-Q)<=f(t-1)
    for m in range(3,7):
        assert f(23)//(f(m-1)*f(24-m))>=m*(m+1)*(m+2)*(m+3)//6
    print('PASS histories',N,'one_exception',hits,'random_one_exception',rnd,'seed',112416802,'scalar_cases',sc)

if __name__=='__main__':main()
