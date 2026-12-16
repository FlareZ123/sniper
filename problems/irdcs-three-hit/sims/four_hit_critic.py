#!/usr/bin/env python3
"""Four-hit IRDCS: exact all-n obstruction and strict 4..9 continuum anchor.
Python 3.13, SciPy 1.17.0 (only for finite dual discovery). All accepting
checks are integers/Fraction; a solver status alone never proves exclusion.
Run: python3 four_hit_critic.py
"""
from fractions import Fraction as Q
from collections import defaultdict
from bisect import bisect_left, bisect_right
from math import floor, ceil

M = 120
W = [-983, -485, -223, -187, -271, -393, -562, -743, -973, -1249, -1566, -1926, -2345, -2838, -3336, -3898, -4490, -5115, -5773, -6454, -7148, -7846, -8532, -9211, -9841, -10397, -10912, -11323, -11632, -11842, -11922, -11870, -11653, -11320, -10882, -10150, -9144, -8048, -6785, -5381, -3803, -2094, -248, 1705, 3755, 5873, 8040, 10232, 12413, 14539, 16613, 18589, 20421, 22129, 23668, 24982, 26102, 26986, 27653, 28048, 28172]
F = [9347, 8865, 8282, 7759, 7328, 6943, 6589, 6272, 5979, 5675, 5416, 5196, 5024, 4784, 4673, 4561, 4331, 4158, 4165, 4105, 3687, 2931, 1648, 0, 0, 0, 0, 0]
T = [Q(40,3)] + list(map(Q, range(14,41)))
SUPPORT = [3, 4, 18, 19, 34, 35, 37, 45, 46, 48, 49, 59, 62, 63, 64, 65, 67, 74, 89, 90, 92, 96, 98, 101, 102, 103, 104, 105, 106, 107, 112, 115, 116, 121, 123, 126, 127, 130, 136, 137, 138, 155, 156, 157, 158, 162, 163, 164, 182, 186, 187, 203, 207, 221, 222, 223, 224, 264, 265, 266, 273, 274, 281, 282, 283, 292, 293, 294, 296, 298, 304, 311, 312, 313, 317, 322, 323, 328, 334, 335, 337, 343, 344, 346, 350, 351, 352, 353, 356, 357, 359, 360, 363, 364, 365, 366, 367, 376, 377, 378, 382, 383, 389, 394, 398, 399, 400, 401, 406, 407, 408, 409, 410, 411, 412, 413, 421, 423, 426, 430, 432, 433, 434, 435, 436, 437, 438, 439, 440, 442, 443, 444, 449, 451, 459, 460, 461, 462, 463, 471, 472, 477, 478, 479, 480, 490, 491, 492, 497, 506, 507, 508, 509, 515, 517, 518, 519, 520, 523, 524, 525, 528, 529, 530, 535, 536, 547, 548, 549, 550, 551, 552, 553, 554, 555, 556, 560, 561, 566, 567, 570, 571, 573, 574, 575, 576, 577, 579, 580, 581, 582, 588, 595, 596, 597, 598, 604, 606, 608, 609, 610, 611, 612, 613, 614, 615, 616, 621, 622, 623, 629, 630, 633, 634, 636, 637, 638, 639]
FREE = [(554, 1742368158), (556, 496208816), (560, 2326617541), (561, 1570920898), (577, 1694780563), (579, 517386827), (580, 50266485), (581, 700047388), (582, 172909619), (588, 23465657), (595, 1750765205), (596, 1738227215), (597, 2770802153), (598, 3567499012), (604, 529635034), (606, 932155051), (622, 1699235757), (623, 1837657506), (629, 2326212953), (630, 3296404170), (633, 657622653), (634, 487180349), (636, 587735745), (637, 1024447249), (638, 735279590), (639, 3223102774)]

def pwl(xs, ys, x):
    i = bisect_right(xs,x)-1
    assert 0 <= i < len(xs) and x <= xs[-1]
    if i == len(xs)-1: return Q(ys[i])
    return ys[i] + (ys[i+1]-ys[i])*(x-xs[i])/(xs[i+1]-xs[i])

def wval(x):
    return pwl(range(61), W, min(x,M-x))

def vertices(k):
    lo, hi = Q(M,k+1), Q(M,k-1)
    corners = [(lo,lo),(Q(M,k),0),(Q(M,k),Q(M,k)),(hi,0)]
    lines = [(j,m) for j in range(k) for m in range(M+1)]
    lines += [(-1,0),(k,M)]
    lines = [(j,m) for j,m in lines
             if min(u+j*t for t,u in corners)<=m<=max(u+j*t for t,u in corners)]
    out = set()
    def add(t,u):
        if lo<=t<=hi and 0<=u<=t and u+(k-1)*t<=M<=u+k*t:
            out.add((t,u))
    for t in sorted(set([lo,hi]+list(map(Q,range(ceil(lo),floor(hi)+1))))):
        for j,m in lines: add(t,m-j*t)
    for i,(j,m) in enumerate(lines):
        for l,b in lines[i+1:]:
            if j != l:
                t = Q(m-b,j-l)
                if lo<=t<=hi: add(t,m-j*t)
    return out

def positive_jumps(xs, ys, flat=False):
    slopes = [(b-a)/(v-u) for u,v,a,b in zip(xs,xs[1:],ys,ys[1:])]
    if flat: slopes = [0]+slopes+[0]
    return sum(max(0,b-a) for a,b in zip(slopes,slopes[1:]))

def continuum_dual():
    assert min(F)>=0 and F[-1]==0
    count=0; mx=None
    for k in range(4,9):
        for t,u in vertices(k):
            excess=sum(wval(u+j*t) for j in range(k))-pwl(T,F,t)
            assert excess<=0
            mx=excess if mx is None else max(mx,excess)
            count+=1
    iw=Q(2*sum(W)-W[0]-W[-1],M)
    i_f=sum((b-a)*(f+g)/2 for a,b,f,g in zip(T,T[1:],F,F[1:]))/M
    p=positive_jumps([Q(i,M) for i in range(M+1)],[W[min(i,M-i)] for i in range(M+1)])
    q=positive_jumps([t/M for t in T],F,True)
    assert (count,mx,iw,i_f,p,q)==(6138,Q(-3,2),Q(121063,120),Q(144011,144),693600,309120)
    assert iw-i_f==Q(6323,720)
    assert iw-i_f>Q(F[0]*7,18*450)+Q(p+q,8*450**2)
    print("continuum dual: vertices",count,"gap",iw-i_f,"ratio",float(iw/i_f),"tail n>=450 PASS")

def rows_of(n):
    ds=list(range(max(2,n//9+1),(n+2)//3))
    rows=[]
    for j,d in enumerate(ds):
        for a in range(1,d+1):
            hits=tuple(range(a,n+1,d))
            if 4<=len(hits)<=8: rows.append((j,a,hits))
    return ds,rows

def finite_continuum_gap(n):
    a=sum(wval(Q(M*(2*i-1),2*n)) for i in range(1,n+1))
    b=sum(pwl(T,F,Q(M*d,n)) for d in range(max(2,n//9+1),(n+2)//3))
    return a-b

def discover_weights(n,ds,rows):
    # Floating optimization proposes W only. The caller recomputes F as exact
    # nonnegative row maxima and checks the integer gap for every literal row.
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.optimize import linprog
    nw=(n+1)//2; nf=len(ds)
    I=[]; J=[]; D=[]
    for i,(j,a,hits) in enumerate(rows):
        for x in hits: I.append(i); J.append(min(x-1,n-x)); D.append(1)
        I.append(i); J.append(nw+j); D.append(-1)
    A=coo_matrix((D,(I,J)),shape=(len(rows),nw+nf)).tocsr()
    c=np.zeros(nw+nf)
    for x in range(n): c[min(x,n-1-x)]-=1
    eq=np.r_[np.zeros(nw),np.ones(nf)]
    r=linprog(c,A_ub=A,b_ub=np.zeros(len(rows)),A_eq=eq[None,:],b_eq=[1],
              bounds=[(-1000,1000)]*nw+[(0,1)]*nf,method="highs")
    assert r.success, (n,r.message)
    return [floor(x*10**9) for x in r.x[:nw]]

def verify_weights(n,ds,rows,w):
    assert len(w)==(n+1)//2 and all(type(x) is int for x in w)
    f=[0]*len(ds)
    for j,a,hits in rows:
        f[j]=max(f[j],sum(w[min(i-1,n-i)] for i in hits))
    assert all(v>=0 for v in f)
    assert all(sum(w[min(i-1,n-i)] for i in hits)<=f[j] for j,a,hits in rows)
    return sum(w[min(i,n-1-i)] for i in range(n))-sum(f)

def exhaustive(n,ds,rows):
    # All rows enumerated. Remove precisely shared-point or shared-modulus
    # rows after a choice; branch on every available row through an uncovered
    # point. Capacity pruning only uses an optimistic per-modulus hit bound.
    masks=[sum(1<<(x-1) for x in hits) for _,_,hits in rows]
    byp=[0]*n; byd=[0]*len(ds)
    for i,(j,a,hits) in enumerate(rows):
        b=1<<i
        byd[j]|=b
        for x in hits: byp[x-1]|=b
    incompatible=[]
    for j,a,hits in rows:
        bad=byd[j]
        for x in hits: bad|=byp[x-1]
        incompatible.append(bad)
    nodes=0
    def dfs(uncovered,avail):
        nonlocal nodes
        nodes+=1
        if not uncovered: return True
        if uncovered.bit_count()>sum(min(8,(n+d-1)//d) for d,g in zip(ds,byd) if avail&g):
            return False
        best=None; u=uncovered
        while u:
            b=u&-u; u-=b
            v=avail&byp[b.bit_length()-1]
            if not v: return False
            if best is None or v.bit_count()<best.bit_count():
                best=v
                if best.bit_count()==1: break
        while best:
            b=best&-best; best-=b
            i=b.bit_length()-1
            if dfs(uncovered^masks[i],avail&~incompatible[i]): return True
        return False
    assert not dfs((1<<n)-1,(1<<len(rows))-1), n
    return nodes

def finite_obstruction():
    direct=0; cap=0; dual=0; leaves={}; min_gap=None
    for n in range(1,450):
        if finite_continuum_gap(n)>0:
            direct+=1; continue
        ds,rs=rows_of(n)
        maxima=[0]*len(ds)
        for j,a,hits in rs: maxima[j]=max(maxima[j],len(hits))
        if sum(maxima)<n:
            cap+=1; continue
        if n in (15,16,97,134):
            leaves[n]=exhaustive(n,ds,rs); continue
        w=discover_weights(n,ds,rs)
        gap=verify_weights(n,ds,rs,w)
        assert gap>0,(n,gap)
        min_gap=gap if min_gap is None else min(min_gap,gap)
        dual+=1
    assert (direct,cap,dual,leaves)==(354,1,90,{15:3,16:4,97:3204,134:488381})
    print("finite n=1..449:",direct,"direct,",cap,"capacity,",dual,"integer duals;",
          "min integer gap",min_gap,"DFS nodes",leaves,"PASS")

def clip(p,A,B,C):
    if not p: return []
    out=[]
    for a,b in zip(p,p[1:]+p[:1]):
        fa=A*a[0]+B*a[1]-C; fb=A*b[0]+B*b[1]-C
        if fa<=0: out.append(a)
        if (fa<0<fb) or (fb<0<fa):
            r=fa/(fa-fb)
            out.append((a[0]+r*(b[0]-a[0]),a[1]+r*(b[1]-a[1])))
    return out

def cells():
    ps=[]
    for k in range(4,10):
        for i in range(floor(Q(M,k+1)),ceil(Q(M,k-1))):
            for j in range(i+1):
                p=[(Q(i),Q(j)),(Q(i+1),Q(j)),(Q(i+1),Q(j+1)),(Q(i),Q(j+1))]
                for A,B,C in [(-1,1,0),(k-1,1,M),(-k,-1,-M)]: p=clip(p,A,B,C)
                if len(p)<3: continue
                area=sum(a[0]*b[1]-b[0]*a[1] for a,b in zip(p,p[1:]+p[:1]))/2
                if area>0: ps.append((k,i,j,p))
    return ps

def slice_len(poly,x):
    vals=[]
    for (a,y),(b,z) in zip(poly,poly[1:]+poly[:1]):
        if a==b==x: vals.extend([y,z])
        elif min(a,b)<=x<=max(a,b): vals.append(y+(x-a)*(z-y)/(b-a))
    return max(vals)-min(vals) if vals else Q(0)

def equations(ps):
    xp=[[(u+j*t,t) for t,u in p] for k,i,v,p in ps for j in range(k)]
    xk=sorted({x for p in xp for x,t in p}|{Q(0),Q(M)})
    tk=sorted({t for k,i,j,p in ps for t,u in p})
    xe=sorted([(2*a+b)/3 for a,b in zip(xk,xk[1:])]+[(a+2*b)/3 for a,b in zip(xk,xk[1:])])
    er=[{} for _ in xe]; lr=[{} for _ in range(2*(len(tk)-1))]
    for c,(k,i,j,p) in enumerate(ps):
        if c not in SUPPORT: continue
        for h in range(k):
            poly=[(u+h*t,t) for t,u in p]
            a,b=min(x for x,t in poly),max(x for x,t in poly)
            lo=bisect_right(xe,a); hi=bisect_left(xe,b)
            for ii in range(lo,hi):
                y=slice_len(poly,xe[ii])
                if y: er[ii][c]=er[ii].get(c,Q(0))+y
        a,b=min(t for t,u in p),max(t for t,u in p)
        lo=bisect_left(tk,a); hi=bisect_left(tk,b)
        for ii in range(lo,hi):
            for side in (0,1):
                y=slice_len(p,tk[ii+side])
                if y: lr[2*ii+side][c]=y
    return er,lr,xk,tk

def anchor():
    ps=cells()
    er,lr,xk,tk=equations(ps)
    pivots={}
    for eq in er:
        row=dict(eq); rhs=Q(1)
        while row:
            i=min(row); a=row[i]
            if i not in pivots:
                pivots[i]=({j:v/a for j,v in row.items()},rhs/a)
                break
            p,b=pivots[i]; rhs-=a*b
            for j,v in p.items():
                row[j]=row.get(j,Q(0))-a*v
                if not row[j]: del row[j]
        else:
            assert not rhs
    vals={j:Q(v,10**10) for j,v in FREE}
    assert set(vals)==set(SUPPORT)-pivots.keys()
    for i,(row,rhs) in sorted(pivots.items(),reverse=True):
        vals[i]=rhs-sum(v*vals[j] for j,v in row.items() if j!=i)
    assert set(vals)==set(SUPPORT) and all(v>0 for v in vals.values())
    assert all(sum(v*vals[j] for j,v in row.items())==1 for row in er)
    U=max(sum(v*vals[j] for j,v in row.items()) for row in lr)
    assert (len(ps),len(SUPPORT),len(pivots),len(er))==(640,218,192,982)
    assert U<Q(98508,100000)
    assert U==Q(23087718715727058880929658763136504939019808335585844565096664389347904029,
                23437493587317832684570077715770284468676040645334858590286872080000000000)
    print("strict 4..9 anchor:",len(ps),"cells,",len(vals),"positive;",
          len(er),"point equations,",len(lr),"modulus limits; max",float(U),"PASS")
    print("exact anchor maximum",U)

if __name__=="__main__":
    continuum_dual()
    finite_obstruction()
    anchor()
