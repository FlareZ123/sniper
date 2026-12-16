#!/usr/bin/env python3
"""Independent exact reconstruction of frozen Critic four-hit certificate.
Run in sims with Python 3 and SciPy (only proposes finite integer weights).
The accepting computations use Fraction and integer arithmetic.
"""
from fractions import Fraction as F
from four_hit_anchor70 import clip,segments,eliminate
from four_hit_dual70 import verify,interpW,interpF
from collections import defaultdict
from itertools import pairwise
from bisect import bisect_left,bisect_right
from math import ceil
W = [-983,-485,-223,-187,-271,-393,-562,-743,-973,-1249,-1566,-1926,-2345,-2838,-3336,-3898,-4490,-5115,-5773,-6454,-7148,-7846,-8532,-9211,-9841,-10397,-10912,-11323,-11632,-11842,-11922,-11870,-11653,-11320,-10882,-10150,-9144,-8048,-6785,-5381,-3803,-2094,-248,1705,3755,5873,8040,10232,12413,14539,16613,18589,20421,22129,23668,24982,26102,26986,27653,28048,28172]
Q = [9347,8865,8282,7759,7328,6943,6589,6272,5979,5675,5416,5196,5024,4784,4673,4561,4331,4158,4165,4105,3687,2931,1648,0,0,0,0,0]
T = [F(40,3)] + list(map(F,range(14,41)))
SUPPORT = [3,4,18,19,34,35,37,45,46,48,49,59,62,63,64,65,67,74,89,90,92,96,98,101,102,103,104,105,106,107,112,115,116,121,123,126,127,130,136,137,138,155,156,157,158,162,163,164,182,186,187,203,207,221,222,223,224,264,265,266,273,274,281,282,283,292,293,294,296,298,304,311,312,313,317,322,323,328,334,335,337,343,344,346,350,351,352,353,356,357,359,360,363,364,365,366,367,376,377,378,382,383,389,394,398,399,400,401,406,407,408,409,410,411,412,413,421,423,426,430,432,433,434,435,436,437,438,439,440,442,443,444,449,451,459,460,461,462,463,471,472,477,478,479,480,490,491,492,497,506,507,508,509,515,517,518,519,520,523,524,525,528,529,530,535,536,547,548,549,550,551,552,553,554,555,556,560,561,566,567,570,571,573,574,575,576,577,579,580,581,582,588,595,596,597,598,604,606,608,609,610,611,612,613,614,615,616,621,622,623,629,630,633,634,636,637,638,639]
FREE = [(554,1742368158),(556,496208816),(560,2326617541),(561,1570920898),(577,1694780563),(579,517386827),(580,50266485),(581,700047388),(582,172909619),(588,23465657),(595,1750765205),(596,1738227215),(597,2770802153),(598,3567499012),(604,529635034),(606,932155051),(622,1699235757),(623,1837657506),(629,2326212953),(630,3296404170),(633,657622653),(634,487180349),(636,587735745),(637,1024447249),(638,735279590),(639,3223102774)]
M=120

def cells():
    for k in range(4,10):
        for a in range(M//(k+1),ceil(F(M,k-1))):
            for b in range(0,min(a+1,M-(k-1)*a)):
                p=[(F(a),F(b)),(F(a+1),F(b)),(F(a+1),F(b+1)),(F(a),F(b+1))]
                for A,B,C in [(-1,1,0),(k-1,1,M),(-k,-1,-M)]:
                    p=clip(p,A,B,C)
                    if len(p)<3:break
                if len(p)>=3 and sum(x*y2-y*x2 for (x,y),(x2,y2) in zip(p,p[1:]+p[:1]))>0:
                    yield (k,a,b),p

def anchor():
    allcells=list(cells());assert len(allcells)==640
    ss=[allcells[i] for i in SUPPORT];n=len(ss);ix={i:j for j,i in enumerate(SUPPORT)}
    xp=sorted({u+j*t for (k,a,b),p in allcells for t,u in p for j in range(k)}|{F(0),F(M)})
    tp=sorted({t for _,p in allcells for t,u in p})
    points=sorted([(a+2*b)/3 for a,b in pairwise(xp)]+[(2*a+b)/3 for a,b in pairwise(xp)])
    P=[defaultdict(F) for x in points];L=[defaultdict(F) for j in range(2*(len(tp)-1))]
    for i,((k,a,b),p) in enumerate(ss):
        for j in range(k):
            for l,r,s,v in segments(p,j):
                for h in range(bisect_right(points,l),bisect_left(points,r)):
                    P[h][i]+=s*points[h]+v
        for l,r,s,v in segments(p):
            for h in range(bisect_left(tp,l),bisect_left(tp,r)):
                for side in (0,1):L[2*h+side][i]+=s*tp[h+side]+v
    eqs=[{**r,n:F(1)} for r in P]+[{ix[i]:F(1),n:F(v,10**10)} for i,v in FREE]
    z=eliminate(eqs,n)
    assert all(v>0 for v in z.values())
    assert all(sum(z[j]*v for j,v in r.items())==1 for r in P)
    U=max(sum(z[j]*v for j,v in r.items()) for r in L)
    assert U==F(23087718715727058880929658763136504939019808335585844565096664389347904029,23437493587317832684570077715770284468676040645334858590286872080000000000)
    assert U<F(98508,100000)
    assert (n,len(P),len(L))==(218,982,266)
    print('independent original primal PASS',n,len(P),len(L),float(U),flush=True)

def valueW(x):return sum(W[i]*v for i,v in interpW(M,x))
def valueF(t):return sum(Q[i]*v for i,v in interpF(T,t))
def fixed_dual():
    ratio=verify({'M':M,'K':4,'H':8,'T':[str(t) for t in T],'W':W,'F':Q})
    assert ratio==F(726378,720055)
    def jumps(xs,vs,flat):
        sl=[(b-a)/(v-u) for u,v,a,b in zip(xs,xs[1:],vs,vs[1:])]
        if flat:sl=[0]+sl+[0]
        return sum(max(0,b-a) for a,b in pairwise(sl))
    p=jumps([F(i,M) for i in range(M+1)],[W[min(i,M-i)] for i in range(M+1)],False)
    q=jumps([t/M for t in T],Q,True)
    assert (p,q)==(693600,309120)
    gap=F(6323,720)-F(Q[0]*7,18*450)-F(p+q,8*450**2)
    assert gap==F(13823,162000)>0
    print('independent tail PASS',p,q,gap,flush=True)

def literal(n,K=4,H=8):
    rows=[]
    for d in range(2,n+1):
        for a in range(1,d+1):
            k=(n-a)//d+1
            if K<=k<=H:rows.append((d,tuple(a+j*d for j in range(k))))
    return rows

def integer_dual(n,rows):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    ds=sorted({d for d,_ in rows});di={d:j for j,d in enumerate(ds)};p=(n+1)//2;m=len(ds)
    a=[];b=[];c=[]
    for j,(d,rs) in enumerate(rows):
        for x in rs:a.append(j);b.append(min(x-1,n-x));c.append(1)
        a.append(j);b.append(p+di[d]);c.append(-1)
    mat=coo_matrix((c,(a,b)),shape=(len(rows),p+m)).tocsr()
    obj=-np.r_[np.bincount([min(x,n-1-x) for x in range(n)],minlength=p),np.zeros(m)]
    r=linprog(obj,A_ub=mat,b_ub=np.zeros(len(rows)),A_eq=np.r_[np.zeros(p),np.ones(m)][None,:],b_eq=[1],bounds=[(None,None)]*p+[(0,None)]*m,method='highs')
    assert r.success,(n,r.message)
    w=[round(x*10**10) for x in r.x[:p]]
    f={d:0 for d in ds}
    for d,rs in rows:f[d]=max(f[d],sum(w[min(x-1,n-x)] for x in rs))
    assert all(sum(w[min(x-1,n-x)] for x in rs)<=f[d] for d,rs in rows)
    gap=sum(w[min(x,n-1-x)] for x in range(n))-sum(f.values())
    return gap

def dfs(n,rows):
    byp=[0]*n;byd={};masks=[];lengths={}
    for i,(d,rs) in enumerate(rows):
        bit=1<<i;byd[d]=byd.get(d,0)|bit
        lengths[d,len(rs)]=lengths.get((d,len(rs)),0)|bit
        mask=0
        for x in rs:byp[x-1]|=bit;mask|=1<<(x-1)
        masks.append(mask)
    bans=[]
    for d,rs in rows:
        bad=byd[d]
        for x in rs:bad|=byp[x-1]
        bans.append(bad)
    groups=[[(k,lengths[d,k]) for k in range(8,3,-1) if (d,k) in lengths] for d in byd]
    nodes=0
    def visit(uncovered,avail):
        nonlocal nodes
        nodes+=1
        if not uncovered:return True
        cap=0
        for group in groups:
            for k,mask in group:
                if mask&avail:cap+=k;break
        if cap<uncovered.bit_count():return False
        z=uncovered;opts=None
        while z:
            bit=z&-z;z^=bit;ss=avail&byp[bit.bit_length()-1]
            if not ss:return False
            if opts is None or ss.bit_count()<opts.bit_count():opts=ss
        while opts:
            bit=opts&-opts;opts^=bit;i=bit.bit_length()-1
            if visit(uncovered&~masks[i],avail&~bans[i]):return True
        return False
    assert not visit((1<<n)-1,(1<<len(rows))-1),n
    return nodes

def finite():
    fixed=0;cap=0;ds={};certs=0;mn=None
    for n in range(1,450):
        iw=sum(valueW(F(M*(2*i-1),2*n)) for i in range(1,n+1))
        iff=sum(valueF(F(M*d,n)) for d in range(2,n+1) if n<9*d and 3*d<n)
        if iw>iff:fixed+=1;continue
        rows=literal(n);maxes=defaultdict(int)
        for d,rs in rows:maxes[d]=max(maxes[d],len(rs))
        if sum(maxes.values())<n:cap+=1;continue
        if n in [15,16,97,134]:
            ds[n]=dfs(n,rows);print('DFS',n,ds[n],flush=True);continue
        gap=integer_dual(n,rows);assert gap>0,(n,gap)
        certs+=1;mn=gap if mn is None else min(mn,gap)
    assert (fixed,cap,certs,set(ds))==(354,1,90,{15,16,97,134})
    print('finite PASS',fixed,cap,certs,mn,ds,flush=True)

if __name__=='__main__':
    fixed_dual();anchor();finite()
