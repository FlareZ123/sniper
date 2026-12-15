#!/usr/bin/env python3
"""Exact sharp q=2,m=5 result. Every checked region is continuous."""
from fractions import Fraction as F
from math import gcd, floor, ceil
from check_next_order96 import clip, sub, min_quad, forward_d


def intervals(K):
    cuts=sorted({F(j,i) for i in range(1,K+1) for j in range(i+1)})
    for i,y in enumerate(cuts):
        yield y,y,y
        if i+1<len(cuts): yield y,cuts[i+1],(y+cuts[i+1])/2


def t_intervals(K,lo,hi):
    cuts=sorted({F(j,i) for i in range(1,K+1) for j in range(ceil(i*lo),floor(i*hi)+1)}|{F(lo),F(hi)})
    for a,b in zip(cuts,cuts[1:]): yield a,b,(a+b)/2


def s_segments(K,y):
    forms={(F(0),F(0)),(F(1),F(0))}
    for i in range(1,K+1): forms.add((F(-floor(i*y)),F(i)))
    order=sorted(forms,key=lambda z:(z[0]+z[1]*y,z[1]))
    ordered=[]
    for v in order:
        if ordered and ordered[-1][0]+ordered[-1][1]*y==v[0]+v[1]*y: continue
        ordered.append(v)
    for a,b in zip(ordered,ordered[1:]):
        s=(a[0]+b[0]+(a[1]+b[1])*y)/2
        yield a,b,[floor(s-i*y) for i in range(K+1)]


def edge_zeros(poly,A,B,C,E):
    """For a nonnegative bilinear margin, find all possible zeros."""
    def g(p): x,y=p; return A+B*x+C*y+E*x*y
    points=set(); segments=set()
    for a,b in zip(poly,poly[1:]+poly[:1]):
        if g(a)==0: points.add(a)
        x,y=a; dx,dy=b[0]-x,b[1]-y
        l=B*dx+C*dy+E*(x*dy+y*dx); k=E*dx*dy
        if k==0 and l==0 and g(a)==0 and a!=b: segments.add(tuple(sorted((a,b))))
        if k>0 and -2*k<l<0:
            r=-l/(2*k); pt=(x+r*dx,y+r*dy)
            if g(pt)==0: points.add(pt)
    return points,segments


def check(K,cheap,target):
    q,m=2,5
    best=None; cells=0; base=F(q-1,2*q); zeros=set(); zero_edges=set()
    for p in range(1,m//2+1):
        if gcd(m,p)>1: continue
        ds=[forward_d(m,p,l) for l in range((K+1)*q)]
        for L in range(m):
            for yl,yh,y0 in intervals(K):
                low=max(F(-1),min(-F(floor(i*y0),i) for i in range(2,K))) if cheap else F(0)
                high=F(0) if cheap else F(m)
                if low>=high: continue
                for tl,th,t0 in t_intervals(K,low,high):
                    poly=list(dict.fromkeys([(tl,yl),(th,yl),(th,yh),(tl,yh)]))
                    poly=clip(poly,(0,1,1)); poly=clip(poly,(m,-1,-1))
                    if not poly: continue
                    A=F(1,2); B=C=base; E=F(0); D=set()
                    for start,end,shifts in s_segments(K,y0):
                        w0,w1=end[0]-start[0],end[1]-start[1]
                        assert w0+w1*y0>0
                        for n in range(q):
                            b=F(n,q)
                            for ell in range(m):
                                opts=[(ds[n+i*q][(ell-i*L+shifts[i])%m]-shifts[i],i) for i in range(K+1)]
                                v,k=min(opts,key=lambda z:z[0]+z[1]*t0)
                                f=F(1,q*m)
                                A+=f*w0*v; B+=f*w0*k; C+=f*w1*v; E+=f*w1*k
                                D.add((v+end[0],k+b,end[1]+b))
                    D=sorted(D); here=None
                    for f in D:
                        reg=poly
                        for g in D:
                            if f!=g: reg=clip(reg,sub(f,g))
                            if not reg: break
                        if not reg: continue
                        cells+=1
                        coeff=(target*f[0]-A,target*f[1]-B,target*f[2]-C,-E)
                        z,pt=min_quad(reg,*coeff)
                        assert z>=0,(p,L,yl,yh,tl,th,z,pt)
                        if z==0:
                            pts,edges=edge_zeros(reg,*coeff)
                            zeros.update((p,L,t,y) for t,y in pts)
                            zero_edges.update((p,L,e) for e in edges)
                        if here is None or z<here[0]: here=z,pt
                    assert here is not None
                    if best is None or here[0]<best[0]: best=here[0],p,L,yl,yh,tl,th,here[1]
    return best,cells,zeros,zero_edges


def witness():
    q,m,p,L,t,y,K=2,5,1,1,F(-1,4),F(3,4),3
    ds=[forward_d(m,p,l) for l in range((K+1)*q)]
    rows=[]; total=0; top=0
    for s,e,sh in s_segments(K,y):
        for n in range(q):
            row=[]
            for ell in range(m):
                z=min(ds[n+i*q][(ell-i*L+sh[i])%m]-sh[i]+i*t for i in range(K+1))
                assert (4*z).denominator==1
                row.append(int(4*z)); top=max(top,4*z+4*(e[0]+e[1]*y)+n)
            total+=sum(row); rows.append(row)
    assert rows==[[0,4,3,3,3],[0,0,3,3,3],[0,4,3,3,3],[0,0,3,3,3],[0,2,2,2,2],[0,0,2,2,2],[0,-1,-1,-1,2],[0,-1,-1,-1,-1]]
    mu=F(5,8)+F(total,160); D=top/4
    assert total==53 and top==6 and mu==F(153,160) and D==F(3,2) and mu/D==F(51,80)
    return mu,D,rows


if __name__=='__main__':
    target=F(51,80)
    for K,cheap,margin,count in [(2,False,F(1311,25600),1227),(6,True,F(0),5212)]:
        best,n,zeros,edges=check(K,cheap,target)
        assert best[0]==margin and n==count
        assert not edges and zeros==({(1,1,F(-1,4),F(3,4))} if cheap else set())
        print(K,cheap,'minimum',best[0],'polygons',n,'zero points',sorted(zeros),'zero edges',sorted(edges))
    print('witness',witness())
    assert 5*(target-F(5,9))+F(3,2)*target-F(5,4)-F(1,18)==F(29,480)
    print('PASS: 6439 exact polygons and explicit sharp witness')
