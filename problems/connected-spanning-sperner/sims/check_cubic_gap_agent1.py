#!/usr/bin/env python3
"""Exact standard-library checks of two cubic witnesses, sharp gap family and bounded mixed-rank census."""
from fractions import Fraction as F
from math import prod

DIAMOND=[(0,2),(0,3),(1,2),(1,3),(2,3)]
CUBE=[(i,i^(1<<j)) for i in range(8) for j in range(3)
      if i<i^(1<<j) and (i,i^(1<<j))!=(0,1)]

def add(a,b):
    r=[0]*max(len(a),len(b))
    for p in (a,b):
        for i,v in enumerate(p): r[i]+=v
    return r
def scale(a,k):return [k*v for v in a]
def shift(a,k=1):return [0]*k+a
def mul(a,b):
    r=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):r[i+j]+=x*y
    return r
def power(a,k):
    assert k>=0
    r=[1]
    for _ in range(k):r=mul(r,a)
    return r
def polynomial_product(ps):
    r=[1]
    for p in ps:r=mul(r,p)
    return r

def gadget(n,edges,s=0,t=1):
    C=[0]*(len(edges)+1);D=C.copy()
    for mask in range(1<<len(edges)):
        adj=[[] for _ in range(n)]
        for i,(u,v) in enumerate(edges):
            if not(mask>>i&1):adj[u].append(v);adj[v].append(u)
        seen=set();components=[]
        for start in range(n):
            if start in seen:continue
            reached={start};todo=[start]
            while todo:
                for v in adj[todo.pop()]:
                    if v not in reached:reached.add(v);todo.append(v)
            seen |= reached;components.append(reached)
        k=mask.bit_count()
        if len(components)==1:C[k]+=1
        elif len(components)==2 and not any(s in p and t in p for p in components):D[k]+=1
    while C[-1]==0:C.pop()
    while D[-1]==0:D.pop()
    return C,D

def cubic_ranks(C,D,pairs,connector_lengths):
    # Direct polynomial composition, no rational function cancellation.
    def path(l):
        connected=power(C,l-1)
        cut=scale(shift(connected),l)
        if l>=2:cut=add(cut,scale(mul(D,power(C,l-2)),l-1))
        return connected,cut
    paths=[]
    for a,b in pairs:
        ca,da=path(a);cb,db=path(b)
        paths.append((add(add(mul(ca,cb),mul(da,cb)),mul(ca,db)),mul(da,db)))
    connectors=[path(l) for l in connector_lengths]
    pages=polynomial_product([p for p,_ in paths])
    intact=polynomial_product([p for p,_ in connectors])
    A=pages
    for i,(_,cut) in enumerate(paths):
        A=add(A,mul(cut,polynomial_product([p for j,(p,_) in enumerate(paths) if j!=i])))
    A=mul(A,intact);B=[0]
    for i,(_,cut) in enumerate(connectors):
        B=add(B,mul(cut,polynomial_product([p for j,(p,_) in enumerate(connectors) if j!=i])))
    return A,mul(B,pages)

def cubic_check():
    cases=[(4,DIAMOND,4,2,19,18,66899891363840,66780307126272),
           (8,CUBE,3,2,29,28,8481221250609743659008,8473983798237271687168)]
    for n,E,p,q,ra,rb,wantW,wantR in cases:
        C,D=gadget(n,E);m=p+q
        pairs=[(1,2)]*p+[(2,2)]*q
        A,B=cubic_ranks(C,D,pairs,[1]*m)
        f=add(scale(shift(C),2),D)
        O1=add(add(C,shift(C)),f);O2=add(mul(C,C),scale(mul(C,f),2))
        H1=shift(f);H2=mul(f,f)
        base=mul(power(O1,p),power(O2,q))
        A2=add(base,add(scale(mul(H1,mul(power(O1,p-1),power(O2,q))),p),
                        scale(mul(H2,mul(power(O1,p),power(O2,q-1))),q)))
        B2=scale(shift(base),m)
        assert A==A2 and B==B2
        W=A[ra]+B[rb];R=max(add(A,B));V=2*m+n*(p+2*q)
        assert ra>rb and W==wantW and R==wantR and W>R
        assert max(len(A),len(B))-1==V//2+1
        print(f'gadget={n}, C={C}, D={D}, vertices={V}, edges={3*V//2}, mixed_ranks={ra},{rb}')
        print(f'antichain={W}, largest_rank={R}, excess={W-R}')

def ordinary_ranks(s,t,c):
    P=polynomial_product([[1,v] for v in s]);A=P
    for i,ti in enumerate(t):
        A=add(A,scale(shift(polynomial_product([[1,v] for j,v in enumerate(s) if i!=j]),2),ti))
    return A,scale(shift(P),c)

def gap_check():
    for m in (16,32,64,128,256):
        s=[m-2]*(m//4)+[m]*(3*m//4);t=[(v//2)**2 for v in s]
        c=(2*m*m-23*m+32)//8
        assert c>=m and c%2==0
        A,B=ordinary_ranks(s,t,c);P=prod(s);S=sum(F(1,v) for v in s)
        T=sum(F(w,v) for v,w in zip(s,t))
        Z=sum(F(w,v)*(1-S+F(1,v)) for v,w in zip(s,t))
        assert S-1==F(1,2*(m-2)) and Z-1==c*(S-1)>0
        W=A[m+1]+B[m];R=max(add(A,B))
        assert R==A[m]+B[m]==A[m+1]+B[m+1]
        assert W==P*(T+c*S) and W-R==P*c*(S-1)
        assert 4*(m-2)*(W-R)<R
        print(f'm={m}, girth={m-2}, vertices={sum(s)+c-m}, g*excess/rank={float(F((m-2)*(W-R),R)):.10g}')

def census(v,E,limit):
    # All coefficients count deletion subsets of a host with at most 3*limit/2
    # edges. Base 2^(3*limit/2+1) therefore prevents coefficient carries.
    C,D=gadget(v,E);bits=3*limit//2+1;mask=(1<<bits)-1;X=1<<bits
    def pack(a):return sum(x<<(bits*i) for i,x in enumerate(a))
    C,D=pack(C),pack(D)
    maxN=limit//v;CP=[C**i for i in range(maxN+1)]
    path={}
    for l in range(1,maxN+2):
        path[l]=(CP[l-1],l*X*CP[l-1]+((l-1)*D*CP[l-2] if l>=2 else 0))
    pages=[]
    for s in range(3,maxN+4):
        for a in range(1,s//2+1):
            b=s-a
            if b not in path:continue
            ca,da=path[a];cb,db=path[b]
            pages.append((s-2,a,b,ca*cb+ca*db+da*cb,da*db))
    pages.sort()
    def coeffs(x):
        l=[]
        while x:l.append(x&mask);x>>=bits
        return l
    total=0;found=[]
    def visit(m,i,remaining,chosen,base,heavy,N):
        nonlocal total
        if len(chosen)==m:
            for e in range(remaining+1):
                n=2*m+v*(N+e);c=m+e;ca=CP[e]
                cb=c*X*ca+(e*D*CP[e-1] if e else 0)
                A=coeffs((base+heavy)*ca);B=coeffs(base*cb)
                total+=1
                r=max((A[k] if k<len(A) else 0)+(B[k] if k<len(B) else 0)
                      for k in range(max(len(A),len(B))))
                kb=0;best=(0,0,0)
                for ka in range(1,len(A)):
                    if ka-1<len(B) and B[ka-1]>B[kb]:kb=ka-1
                    best=max(best,(A[ka]+B[kb],ka,kb))
                w,ka,kb=best
                if w>r:found.append((n,m,chosen,c,ka,kb,w,r))
            return
        k=m-len(chosen)
        for j in range(i,len(pages)):
            l,a,b,o,h=pages[j]
            if k*l>remaining:break
            visit(m,j,remaining-l,chosen+((a,b),),base*o,heavy*o+base*h,N+l)
    for m in range(2,limit//(v+2)+1):
        visit(m,0,(limit-2*m)//v,(),1,0,0)
    print(f'gadget={v}, limit={limit}, parameters={total}, witnesses={len(found)}, smallest={min(found)}')
    return total,len(found),min(found)[0]

if __name__=='__main__':
    cubic_check();gap_check()
    assert census(4,DIAMOND,70)==(19309,255,44)
    assert census(8,CUBE,90)==(1357,14,66)
    print('PASS exact arithmetic, local connectivity and bounded mixed-rank census')
