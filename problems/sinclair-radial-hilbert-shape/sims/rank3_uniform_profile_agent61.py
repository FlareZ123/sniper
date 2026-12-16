#!/usr/bin/env python3
"""Exact rank-three core + uniform block formula and independent full-profile check."""
from rank3_pendant_profile_agent61 import *
from saturation_check_agent61 import dual_table,compressed_profiles
from itertools import product

def dims_uniform(n,lines,p,b):
    a=[n-l.bit_count() for l in lines]
    U=[[int(not (l>>e)&1) for l in lines] for e in range(n)]
    A=Basis();B=Basis()
    for u in U:A.add(u);B.add(u)
    assert len(A)==n
    A.add([1]*len(a));B.add([1]*len(a));out=[(len(A),len(B))]
    for t in range(1,min(p,len(set(a)))+1):
        v=[Q(1,x+b+t) for x in a];A.add(v);B.add(v)
        for u in U:B.add([x*y for x,y in zip(u,v)])
        out.append((len(A),len(B)))
    return out

def profile_uniform(n,lines,p,b,ab=None):
    m=p+b
    W=[min(C(m,j),C(m,p-j)) for j in range(p+1)]
    if ab is None:ab=dims_uniform(n,lines,p,b)
    def w(j):return W[j] if 0<=j<=p else 0
    h0=[w(k)+n*w(k-1)+n*w(k-2)+w(k-3) for k in range(p+4)];hb=h0[:]
    for j in range(p+1):
        a,bb=ab[min(j,len(ab)-1)];c=W[j];i=min(C(m,j-1),C(m,p-j));hb[j+1]+=(a-n)*c+(bb-a)*i
    return h0,hb

def uniform_profiles(rank,p,b):
    n=len(rank).bit_length()-1;m=p+b;s=(1,)*n+((m,) if m else ());tab=dual_table(rank)
    table={a:tab[sum(1<<i for i in range(n) if a[i])]+(min(b,a[-1]) if m else 0)
           for a in product(*(range(v+1) for v in s))}
    return compressed_profiles(s,table)

if __name__=='__main__':
    import sys
    rng=random.Random(610);tm=time.time();count=0
    if len(sys.argv)>1 and sys.argv[1]=='exact':
        cases=[from_rank(graph_rank(4,list(combinations(range(4),2)))),from_rank(rank_binary(list(range(1,8)))),from_rank([min(3,i.bit_count()) for i in range(32)])]
        for n in range(5,9):
            for k in range(2):cases.append((n,random_lines(n,rng)))
        for ix,(n,lines) in enumerate(cases):
            r=rank3(n,lines)
            for p in (2,3,4,5,8,12):
                for b in (1,3,7):
                    ex=profile_uniform(n,lines,p,b);ac=uniform_profiles(r,p,b)
                    assert ex==ac,(n,lines,p,b,ex,ac);count+=1
            print('PASS',ix,count,'sec',time.time()-tm,flush=True)
    else:
        for tr in range(100):
            n=rng.randrange(5,26);lines=random_lines(n,rng)
            for b in (1,2,5,10,20,50,100):
                ab=dims_uniform(n,lines,n,b)
                for p in (2,3,4,5,6,7,8,9,10,15,20,25,40,65,100,200):
                    a,c=profile_uniform(n,lines,p,b,ab);d=[y-x for x,y in zip(a,c)]
                    if not lc(c) or not uni(d):raise AssertionError((n,lines,p,b,ab,a,c,d))
                    count+=1
            if tr%5==0:print('ok',tr,count,'sec',time.time()-tm,flush=True)
    print('PASS',count,'sec',time.time()-tm,flush=True)
