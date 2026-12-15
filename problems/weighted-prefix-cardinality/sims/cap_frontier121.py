"""Exact scalar sharpness witnesses for the arbitrary-rank cap frontier."""
from collections import Counter
from fractions import Fraction as F
from math import comb

P = (1, -1, -2, 2, 1)
Q = (1, -1, -4, 2, 6, 1)
W4 = {1:{1:1},2:{1:1},3:{1:1},6:{1:6,3:1},7:{3:1},8:{4:1}}
W5 = [
    {1:{0:1},4:{2:6,4:1},5:{4:1},6:{5:1}},
    {2:{1:1},3:{1:2},4:{0:1,2:5,4:1},5:{4:1},6:{5:1}},
    {2:{1:1},3:{1:3},4:{1:3,4:1},5:{4:1},6:{5:1}},
]

def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return tuple(c)

def powpoly(a,n):
    c=(F(1),)
    for _ in range(n): c=mul(c,a)
    return c

def transform(poly,a,b):
    n=len(poly)-1; out=[F(0)]*(n+1)
    for j,c in enumerate(poly):
        t=mul(powpoly((F(a),F(b)),j),powpoly((1,1),n-j))
        for i,v in enumerate(t):out[i]+=c*v
    return tuple(out)

def positivity():
    for p in (P,Q):
        for a,b in ((0,F(1,2)),(F(1,2),1)):
            h=transform(p,a,b)
            assert all(c>=0 for c in h), (p,a,b,h)
        t=tuple(sum(F(p[j])*comb(j,i) for j in range(i,len(p))) for i in range(len(p)))
        assert all(c>=0 for c in t),(p,t)

def shift(rows,r):
    out={k:{k-1:1} for k in range(1,r+1)}
    out.update({k+r:{j+r:c for j,c in row.items()} for k,row in rows.items()})
    return out

def replay(rows,d):
    g=Counter({0:1}); h=Counter({0:1}); caps=Counter()
    end=max(rows); failures=[]
    for k in range(1,end+1):
        v=rows.get(k,{})
        for j,c in v.items():
            assert 0<=j<=min(d,k) and 0<=c<=comb(k,j)
            caps[j]=max(caps[j],c)
        h1=Counter()
        for j,c in h.items(): h1[j]+=c;h1[j+1]+=c
        for j,c in v.items():h1[j]-=c
        h=h1
        g1=Counter()
        for j,c in g.items():g1[j]+=c;g1[j+1]+=c
        rem=sum(c*(1<<(d-j)) for j,c in v.items())
        assert rem<=sum(c*(1<<(d-j)) for j,c in g1.items())
        for j in sorted(g1):
            unit=1<<(d-j); t=min(g1[j],rem//unit)
            g1[j]-=t;rem-=t*unit
        g=+g1
        if rem:
            failures.append(k)
            assert k==end
        else:
            assert sum(F(c,2**j) for j,c in h.items())==sum(F(c,2**j) for j,c in g.items())
    assert failures==[end]
    return tuple(h[j] for j in range(d+1)),caps

def main():
    positivity()
    for r in range(129):
        h,c=replay(shift(W4,r),r+4)
        assert h==(0,)*r+P
        assert c[r+1]==6 and all(c[j]<=1 for j in range(r+1))
        for w,cap,poly in zip(W5,((0,6),(2,5),(3,0)),((0,)+P,(0,)+P,Q)):
            h,c=replay(shift(w,r),r+5)
            assert h==(0,)*r+poly
            assert (c[r+1],c[r+2])==cap and all(c[j]<=1 for j in range(r+1))
    print('PASS: exact positivity certificates and 516 shifted sharpness witnesses, maximum rank 133')

if __name__=='__main__':main()
