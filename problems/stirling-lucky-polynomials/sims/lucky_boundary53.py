"""Exact diagnostics for the three-token neutral move and mountain bound."""
from fractions import Fraction
from math import comb, prod
from itertools import combinations

def step(h, g):
    z = sorted([x + 2*(x > g) for x in h] + [g+1, g+2])
    return tuple(z[1:]), int(not h or g < h[0])

def base(h, v):
    j = len(h)+1
    s = j-v
    low = [i for i in range(1,2*j-1) if i not in h]
    return step(h, 0 if s==0 else low[s-1])

def high(h, i):
    return step(h,h[i])

def check_triples(max_m=8):
    D={()}; total=0
    for m in range(max_m+1):
        E=set()
        for h in D:
            j=m+1
            M=max((j-(p-i-1) for i,p in enumerate(h)),default=0)
            for x,y in combinations(range(M+1,j+1),2):
                u,l1=base(h,x); u,l2=base(u,y)
                v,k1=base(h,y); v,k2=base(v,x)
                for i in range(m):
                    U,l3=high(u,i+2); V,k3=high(v,i+2)
                    assert U==V and l1+l2+l3==2 and k1+k2+k3==1
                    total+=1
            if m<max_m:
                for g in range(2*m+1):E.add(step(h,g)[0])
        D=E
    return total

def dyck(r):
    def go(a,b,w):
        if a==b==r:yield w;return
        if a<r:yield from go(a+1,b,w+'A')
        if b<a:yield from go(a,b+1,w+'B')
    return go(0,0,'')

def hook(w):
    stack=[]; sizes=[]
    for t,c in enumerate(w):
        if c=='A':stack.append(t)
        else:sizes.append((t-stack.pop()+1)//2)
    return prod(sizes)

def check_forests(R=9):
    total=0
    for r in range(R+1):
        ws=list(dyck(r));total+=len(ws)
        S=sum((Fraction(1,hook(w)) for w in ws),Fraction(0))
        assert S==Fraction(comb(2*r,r),2**r)
    return total

def literal_mountain_count(m,r):
    start=tuple([(0,-i) for i in range(1,m+1)]+[(1,i) for i in range(1,m+1)])
    def rec(S,w,used):
        if not w:
            assert all(not x[0] for x in S[:len(S)//2]) and all(x[0] for x in S[len(S)//2:])
            return 1
        h=next(i for i,x in enumerate(S) if x[0])
        c=w[0]; total=0
        if c=='A':
            for a in range(m):
                if a in used:continue
                g=S.index((0,-(a+1)))
                if g>h:continue
                T=S[:g]+((0,0),(1,0))+S[g:]
                total+=rec(T,w[1:],used|{a})
        else:
            for b in range(1,m+1):
                g=S.index((1,b))+1
                assert h<g and S[h][1]==0
                T=S[:h]+((0,0),)+S[h+1:g]+((1,0),(1,0))+S[g:]
                total+=rec(T,w[1:],used)
        return total
    return sum(rec(start,w,set()) for w in dyck(r))

if __name__=='__main__':
    print('neutral indexed triples',check_triples())
    print('plane forest hook rows',check_forests())
    for m in range(1,5):
        for r in range(1,min(3,m)+1):
            v=literal_mountain_count(m,r)
            expect=Fraction(m**r*prod(range(m-r+1,m+1))*comb(2*r,r),2**r)
            assert v==expect,(m,r,v,expect)
    print('literal tracked mountain returns PASS')
