#!/usr/bin/env python3
"""Exact residue-frontier and rectangle-formula checks; seed 39.
Mathematical proof is in the two A39 manuscripts, not a random cutoff.
"""
from collections import Counter
from heapq import heappop, heappush
from math import gcd,lcm
from random import Random

def frontier(G):
    m=min(G); W=[None]*m; W[0]=0; heap=[(0,0)]
    while heap:
        v,r=heappop(heap)
        if W[r]!=v: continue
        for g in G:
            t=(r+g)%m; z=v+g
            if W[t] is None or z<W[t]:
                W[t]=z; heappush(heap,(z,t))
    assert all(w is not None for w in W)
    rows=[W]; H=[]
    while True:
        V=[min(g+W[(r-g)%m] for g in G) for r in range(m)]
        assert all(v>=w and (v-w)%m==0 for v,w in zip(V,W))
        H.append(sum((v-w)//m for v,w in zip(V,W)))
        rows.append(V)
        if all(v==w+m for v,w in zip(V,W)): return H,rows
        W=V

def cm_data(G):
    H,W=frontier(G);m=min(G);ap=W[0]
    h=[max(j for j,row in enumerate(W) if row[r]==w) for r,w in enumerate(ap)]
    cm=all(row[r]==w+m*max(0,j-h[r]) for j,row in enumerate(W) for r,w in enumerate(ap))
    return cm,ap,h

def rectangles(A,B,p,q):
    a,b=min(A),min(B);ca,wa,ha=cm_data(A);cb,wb,hb=cm_data(B)
    assert ca and cb and gcd(p,q)==1 and q*a!=p*b
    assert p>=wa[p%a] and q>=wb[q%b]
    assert p not in A and q not in B and p>0 and q>0
    if q*a>p*b:A,B,p,q=B,A,q,p;a,b=b,a;wa,wb=wb,wa;ha,hb=hb,ha
    L=lcm(a//gcd(a,p),b//gcd(b,q))
    rem={(j,l) for j in range(a) for l in range(b)}
    D=Counter(); orbits=0; finite=0; matched=0
    while rem:
        j,l=min(rem)
        def state(t):
            r=(j+t*p)%a;s=(l-t*q)%b
            x=(wa[j]+t*p-wa[r])//a
            y=(wb[s]-wb[l]+t*q)//b
            h=ha[r]+hb[s]
            return x,y,h,x-y+h
        C=Counter();left=True;right=True
        for t in range(L):
            rem.remove(((j+t*p)%a,(l-t*q)%b))
            x,y,h,s=state(t);X,Y,H,_=state(t+1)
            left &= X-x+H>=h;right &= Y-y+h>=H
            u=next(u for u in range(t+1,t+L+1) if state(u)[3]>=s)
            K=state(u)[1]-y
            v=next((v for v in range(t-1,t-L-1,-1) if state(v)[3]>s),None)
            I=None if v is None else x-state(v)[0]
            assert K>=0 and (I is None or I>=0)
            if I is not None and I>0 and K>0:finite+=1
            for k in range(K):
                C[h+k]+=1
                if I is not None:C[h+I+k]-=1
        if left or right:
            assert all(c>=0 for c in C.values())
            matched+=1
        D.update(C);orbits+=1
    H,_=frontier(sorted([q*g for g in A]+[p*g for g in B]))
    v=0
    for n in range(max(max(D),len(H)-1)+1):
        v+=D[n]
        assert v==H[min(n,len(H)-1)],(A,B,p,q,n)
    return orbits,finite,matched,H

def main():
    R=Random(39); N=0; O=0; F=0
    for _ in range(5000):
        a=R.randint(2,20);b=R.randint(a+1,2*a+10)
        c=R.randint(2,20);d=R.randint(c+1,2*c+10)
        if gcd(a,b)!=1 or gcd(c,d)!=1:continue
        p=R.randint(0,6)*a+R.randint(0,5)*b
        q=R.randint(0,6)*c+R.randint(0,5)*d
        if p in (0,a,b) or q in (0,c,d) or gcd(p,q)!=1:continue
        o,f,m,H=rectangles([a,b],[c,d],p,q)
        assert o==m and all(x<=y for x,y in zip(H,H[1:]))
        N+=1;O+=o;F+=(f>0)
    print("2+2:",N,"gluings,",O,"matched orbits,",F,"with a nonempty finite rectangle")
    assert cm_data([4,6,9])[0] and not cm_data([12,13,18,27])[0]
    print("non-CM extension:",rectangles([4,6,9],[1],13,3)[3])

if __name__=="__main__":main()
