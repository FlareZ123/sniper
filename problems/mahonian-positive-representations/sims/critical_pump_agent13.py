#!/usr/bin/env python3
"""Exact literal diagnostics for critical-run pumping (Agent 13).

The Mahonian implication uses the proof in im-results/critical-pump-agent13.md.
The artificial repair seeds below check geometry/algebra, NOT Mahonianity.
"""
from carrier_pole_agent13 import (
    TYPES, LA, RA, templates, packed, word, literal_features, score,
    homogeneous, trace, analysis, swapped,
)
from math import comb
from itertools import product

def ranks(rows):
    v=iter(word(rows))
    return [[next(v) for _ in row] for row in rows]

def evts(rows):
    return sorted((x,i,j) for i,row in enumerate(rows) for j,x in enumerate(row))

def clone(rows,i,n,matchings=None):
    """Expand first, opening, closing blocks; n=0 is deletion."""
    assert 0<i<len(rows)-1 and n>=0
    l=len(rows[i]);assert 4<=l<=6
    m=matchings if matchings is not None else [()]*(l-1)
    assert len(m)==l-1
    out=[[] for _ in range(len(rows)+n-1)]
    E=evts(rows);k=0;jj=0
    while jj<len(E):
        x,r,j=E[jj]
        if r!=i:
            k+=1;out[r+(n-1)*(r>i)].append(k)
        elif j==0:
            for t in reversed(swapped(n,m[0])):
                k+=1;out[i+t].append(k)
        elif j<l-2:
            for t in swapped(n,m[j]):
                k+=1;out[i+t].append(k)
        elif j==l-2:
            assert E[jj+1][1:]==(i,l-1)
            for t in swapped(n,m[-1]):
                k+=1;out[i+t].append(k)
                k+=1;out[i+t].append(k)
            jj+=1
        else:raise AssertionError("last separated from penultimate")
        jj+=1
    assert all(row and row==sorted(row) for row in out)
    assert all(a[-1]>b[0] for a,b in zip(out,out[1:])),(rows,i,n,out)
    return out

def stats(rows,W):
    es,Ws=trace(rows,W)
    assert all(min(S,default=0)>=0 for S in Ws)
    b=score(literal_features(word(rows)),W)
    m=max(es);v=es.count(m)
    return b,sum(es),m,v,b+m-sum(es)

def productive(rows,i,W):
    es,Ws=trace(rows,W)
    E=evts(rows);pos={(r,j):k for k,(_,r,j) in enumerate(E)}
    w=[x for row in rows for x in row];marks=(w[0],w[1],w[-2],w[-1])
    o=tuple(sorted(range(4),key=marks.__getitem__))
    if any(x in marks for x in rows[i]) or not 0<i<len(rows)-1:return False
    l=len(rows[i])
    if not 4<=l<=6:return False
    peak=max(es)
    if es.count(peak)!=1:return False
    h=es.index(peak)
    def in_prefix(k,r):
        x=E[k][0] if k<len(E) else max(w)+1
        g=sum(z<x for z in marks)
        hh=score(homogeneous(o,g),W)-homogeneous(o,g)[0]
        at=[sum(y<x for y in row) for row in rows]
        u=sum(a==0 for a in at)
        a=sum(0<t<len(row) for row,t in zip(rows[:r],at[:r]))
        tag=(o.index(0)<g,o.index(3)<g)
        rtag=lambda y:(y>marks[0],y>marks[3])
        return (len(rows[r])>=4 and 2<=at[r]<=len(rows[r])-2
                and rtag(rows[r][at[r]-1])==tag
                and 0<=hh+u+a<es[k])
    if not all(in_prefix(h,r) for r in (i-1,i,i+1)):return False
    if not all(es[pos[i,j]+1]>es[pos[i,j]] for j in range(1,l-2)):return False
    pp=pos[i,l-2]
    return (pos[i,l-1]==pp+1 and in_prefix(pp,i)
            and not any(rows[i][-2]<z<rows[i][-1] for z in marks))

def check_pump(rows,i,W,full=False):
    assert productive(rows,i,W),(rows,i,W)
    l=len(rows[i]);base=stats(rows,W)
    vals=[stats(clone(rows,i,n),W) for n in range(5)]
    assert vals[1]==base
    assert vals[0][0]==2*vals[1][0]-vals[2][0]+l-2,(rows,i,vals)
    for n in (2,3,4):
        assert vals[n][0]-2*vals[n-1][0]+vals[n-2][0]==l-2
        if n>=3:assert vals[n][1]-2*vals[n-1][1]+vals[n-2][1]==l-2
        assert vals[n][2]==base[2]+n-1 and vals[n][3]==1
        assert vals[n][4]==base[4]+(n-1)*(vals[2][4]-base[4])
    assert vals[0][4]<=2*base[4]-vals[2][4]
    # All cloned rows are pumpable away from the unchanged outer neighbors.
    R=clone(rows,i,4)
    for j in range(i,i+4):assert productive(R,j,W),(rows,i,j)
    if full:
        baseline=stats(R,W)
        for block in range(l-1):
            M=[()]*(l-1);M[block]=(0,2)
            v=stats(clone(rows,i,4,M),W)
            assert v[2:4]==baseline[2:4] and v[4]==baseline[4]+2,(block,v,baseline)
        M=[(0,)]*(l-1)
        v=stats(clone(rows,i,4,M),W)
        assert v[2:4]==baseline[2:4] and v[4]==baseline[4]+l-1
    return vals

def forced_W(cancel_b=False):
    W=[0]*50
    for j,(a,b,y) in enumerate(TYPES):
        W[LA+j]=-int(a>b and a>y)-int(cancel_b and b>y)
    for j,(y,c,d) in enumerate(TYPES):
        W[RA+j]=-int(c>d and d>y)
    return W

def repair_seed(u):
    """One or two actual marker-tag repairs; all loops nonnegative."""
    assert u in (1,2)
    a=1 if u==1 else 40
    b=10;d=60;c=200
    L=[[a,b]] if a<b else [[a],[b]]
    C=[]
    for j in range(5):
        row=[-j-1,20+j]
        if u==2:row.append(45+j)
        row.extend([70+j,100+2*j,101+2*j])
        C.append(row)
    R=[[-100,90,150,c],[d]]
    return ranks(L+C+R),len(L)+2

def main():
    W=forced_W(True);ct=0
    for t in templates():
        rows,_,m=packed(*t,(0,0,0,0))
        rows=ranks(rows)
        good=[i for i in range(1,len(rows)-1) if productive(rows,i,W)]
        assert good,(t,rows)
        check_pump(rows,good[len(good)//2],W)
        ct+=1
    print("PASS exact duplication/deletion polynomials on",ct,"carrier geometries")
    W=[0]*50
    bad,zero,_=analysis(W);assert not bad and len(zero)==1
    t,x=zero[0]
    rows,_,_=packed(*t,(x,)*9);rows=ranks(rows)
    good=[i for i in range(1,len(rows)-1) if productive(rows,i,W)]
    assert len(good)>=5
    ds=[clone(rows,i,2) for i in good]
    assert all(r==ds[0] for r in ds)
    vals=check_pump(rows,good[len(good)//2],W,True)
    assert all(v[-1]==0 for v in vals)
    print("PASS pure MAK critical pumping, identical next terminal from",len(good),"runs")
    for u in (1,2):
        rows,i=repair_seed(u);W=forced_W()
        assert len(rows[i])==4+u
        vals=check_pump(rows,i,W,True)
        print("PASS",u,"tag repairs; illustrative affine defects",[v[-1] for v in vals])
    print("All checks passed; artificial repair seeds are geometry diagnostics only.")

if __name__=="__main__":main()
