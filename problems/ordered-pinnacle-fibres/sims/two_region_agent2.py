#!/usr/bin/env python3
from itertools import product

def codes(L,R,d,B):
    def rec(l,r,t,p):
        if t==0:yield tuple(p+[l]);return
        for i in range(l):yield from rec(l-1,r,t-1,p+[i])
        for i in range(r):yield from rec(l,r-1,t-1,p+[l+B+i])
    yield from rec(L,R,d,[])

def join(L,R,d,B,p,q):
    a=L;out=[]
    for t,(x,y) in enumerate(zip(p[:d],q[:d])):
        z=max(x,y);r=z if z<a or z>=a+B else a+B
        assert 0<=r<L+R-t+B and not a<=r<a+B
        out.append(r);a-=r<a
    return tuple(out+[a])

def obstruction(L,R,B):
    t=B+1
    p=(0,)*t+(L-1,L-t)
    q=(L+B,)+(0,)*(t-1)+(0,L-t)
    u=(L+B,)+(0,)*(t-1)+(L,L-t+1)
    v=(L+B,)*t+(L-1,L-1)
    return p,q,u,v

def valid(L,R,d,B,p):
    a=L
    for t,x in enumerate(p[:d]):
        if not (0<=x<a or a+B<=x<L+R-t+B):return False
        a-=x<a
    return p[-1]==a

def le(p,q):return all(x<=y for x,y in zip(p,q))

def main():
    total=0;obs=0
    for L,R,B,d in product(range(1,5),range(1,5),range(1,5),range(5)):
        if not d<=min(L,R,B+1):continue
        P=list(codes(L,R,d,B));P.sort(key=lambda x:(sum(x),x));idx={p:i for i,p in enumerate(P)}
        U=[sum(1<<j for j,q in enumerate(P) if le(p,q)) for p in P]
        for i,p in enumerate(P):
            for j,q in enumerate(P):
                r=join(L,R,d,B,p,q);assert U[idx[r]]==(U[i]&U[j]);total+=1
    for B in range(1,21):
        for L,R in product(range(B+2,B+5),repeat=2):
            d=B+2;p,q,u,v=obstruction(L,R,B)
            assert all(valid(L,R,d,B,w) for w in (p,q,u,v))
            assert le(p,u) and le(p,v) and le(q,u) and le(q,v)
            lo=tuple(map(max,zip(p,q)));hi=tuple(map(min,zip(u,v)))
            assert lo[:d]==hi[:d] and not valid(L,R,d,B,lo)
            assert all(not valid(L,R,d,B,lo[:d]+(a,)) for a in range(lo[-1],hi[-1]+1))
            obs+=1
    print('PASS two-region joins',total,'nonlattice certificates',obs)
if __name__=='__main__':main()
