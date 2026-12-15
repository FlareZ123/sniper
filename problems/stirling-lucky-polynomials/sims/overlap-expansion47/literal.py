#!/usr/bin/env python3
"""Independent physical-gap checks of overlapping windows and atomic primitive mass."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from math import factorial,prod,comb

def step(S,g):
    # One-based high positions. Insert two at gap g, then clear leftmost.
    a=not S or g<S[0]
    T=sorted([p+2*(p>g) for p in S]+[g+1,g+2]);return tuple(T[1:]),int(a)

def paths(n):
    for gs in product(*(range(2*j+1) for j in range(n))):
        S=();ss=[S];a=[]
        for g in gs:S,b=step(S,g);ss.append(S);a.append(b)
        yield gs,ss,a

def interval_coupling(p,q):
    # Uniform source and target integer intervals of cardinalities p,q.
    # Return common-quantile joint mass of (source index,target index).
    for i in range(p):
        for j in range(q):
            v=min(F(i+1,p),F(j+1,q))-max(F(i,p),F(j,q))
            if v>0:yield i,j,v

@lru_cache(None)
def first_window(S):
    m=len(S);Q=2*m+1;h=S[0]
    V={b:step(S,b)[0][0] for b in range(h,Q)}
    W=sum(Q+2-v for v in V.values());Y=h*(Q-F(h-1,2));X=F(h*(h+3),2)
    out=defaultdict(list);inc=defaultdict(F)
    AB=[(a,d) for d in range(2,Q+2) for a in range(min(h,d-1))]
    assert len(AB)==Y
    for b,v in V.items():
        # BB: distribute target AB uniform; use lexicographic second-gap order.
        for i,j,w in interval_coupling(Q+2-v,len(AB)):
            src=(b,v+i);tar=AB[j];w*=Y*F(Q+2-v,W)
            assert tar[0]<b and tar[1]<=src[1]
            out[src].append((tar,w));inc[tar]+=w
        # BA: choose a with weight (a+2)/X, then couple second gap.
        for a in range(h):
            for i,j,w in interval_coupling(v,a+2):
                src=(b,i);tar=(a,j);w*=F(a+2,Q-h)
                assert tar[0]<b and tar[1]<=src[1]
                out[src].append((tar,w));inc[tar]+=w
    assert all(w==1 for w in inc.values())
    assert len(inc)==X+Y
    for src,es in out.items():
        b,c=src;vv=V[b];target=Y/W if c>=vv else X/F((Q-h)*vv)
        assert sum(w for _,w in es)==target
        T,sa=step(S,b);U,sb=step(T,c)
        for tar,w in es:
            T,ta=step(S,tar[0]);Vv,tb=step(T,tar[1]);assert ta+tb==sa+sb+1
            assert all(p<=q for p,q in zip(Vv,U))
    return out

def overlapping(n):
    incoming=defaultdict(F);count=0;edges=0
    for gs,ss,A in paths(n):
        count+=1;out=F(0);C=F(0)
        for i in range(1,n):
            S=ss[i];Q=2*i+1;h=S[0];z=F(h,Q-h)
            if A[i]:C-=(z+z*z)/2;continue
            C+=z+z*z/2
            if i+1==n:es=[((a,),F(1,Q-h)) for a in range(h)]
            else:es=first_window(S)[gs[i:i+2]]
            for t,w in es:
                tar=gs[:i]+t+gs[i+len(t):];incoming[tar]+=w;out+=w;edges+=1
                T=ss[i];luck=sum(A[:i]);
                for g in tar[i:]:T,b=step(T,g);luck+=b
                assert luck<=sum(A)+1
        # stronger rational error bound 6 + H_(n-1), hence >= the analytic result after sharpening harmonic terms.
        assert out>=C-6-sum(F(1,j) for j in range(1,n))
    for gs,ss,A in paths(n):assert incoming[gs]<=sum(A)
    print('overlapping histories',count,'transport edges',edges,'PASS',flush=True)

@lru_cache(None)
def dyck(u):
    ans=[]
    def go(a,b,w):
        if a==b==u:ans.append(w);return
        if a<u:go(a+1,b,w+(1,))
        if b<a and (b+1<a or a==u):go(a,b+1,w+(0,))
    go(0,0,());return ans

def atomic(m,u):
    # Maintain literal physical markers, including recolored pair positions.
    # Each up inserts at a gap outside the interior of all earlier blocks.
    # Down chooses the gap just after the final original zero; all such high-side choices have identical low behavior.
    result=defaultdict(int)
    for word in dyck(u):
        cur={(tuple([0]*m),tuple(range(m+1,2*m+1)),0):1}
        # markers are 0 for each original zero, positive distinct arrival labels for each pair.
        up=0;j=0
        for a in word:
            nxt=defaultdict(int)
            for (marks,S,k),weight in cur.items():
                if a:
                    for g in range(len(marks)):
                        if 0<g<len(marks) and marks[g-1]==marks[g]!=0:continue
                        T,b=step(S,g);new=marks[:g]+(up+1,up+1)+marks[g:]
                        assert sum(p<=len(new) for p in T)==up+1-j
                        nxt[new,T,k+b]+=weight
                else:
                    T,b=step(S,len(marks));assert b==0
                    assert sum(p<=len(marks) for p in T)==up-j-1
                    nxt[marks,T,k]+=weight
            cur=nxt;up+=a;j+=1-a
        for (marks,S,k),weight in cur.items():
            assert S==tuple(range(len(marks)+1,2*len(marks)+1));result[k]+=weight
    p=[0]*(u+1);p[1]=1
    for j in range(1,u):
        for r in range(j+1,0,-1):p[r]=j*p[r]+(2*u-2*j-1)*p[r-1]
    for r in range(1,u+1):assert result[r]==comb(m+u-1,u)*p[r],(m,u,r,result,p)
    assert sum(result.values())==len(dyck(u))*prod(m+i for i in range(u))
    return sum(result.values())

if __name__=='__main__':
    overlapping(5);overlapping(6)
    total=0
    for m in range(1,5):
        for u in range(1,6):total+=atomic(m,u)
    print('atomic primitive indexed low paths',total,'20 configurations PASS')
