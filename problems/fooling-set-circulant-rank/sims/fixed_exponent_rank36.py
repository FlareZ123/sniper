#!/usr/bin/env python3
"""Universal rank certificates for (1,3,2) and (1,3,3).
Compile antichain36.cpp with a C++17 compiler; pass its executable path.
Only exact integers are used. Polynomial helpers are shared with square_square36.
"""
from itertools import product,combinations_with_replacement
from subprocess import run
from square_square36 import con,var,add,sub,mul
import sys

def minimal(xs):
    out=[]
    for s in sorted(set(xs),key=lambda x:(x.bit_count(),x)):
        if not any(t&s==t for t in out):out.append(s)
    return sorted(out)

def requirements(EX):
    B=list(product(*(range(a+1) for a in EX)));N=len(B);idx={v:i for i,v in enumerate(B)}
    req=[[] for _ in B]
    for i,j in combinations_with_replacement(range(N),2):
        x,y=B[i],B[j]
        for z in product(*(range(a+1) if a==b else [max(a,b)] for a,b in zip(x,y))):
            req[idx[z]].append((1<<i)|(1<<j))
    req += [[1<<i for i,x in enumerate(B) if x[k]==EX[k] and sum(a>0 for a in x)>=2] for k in range(3)]
    # Additive restriction: if no crossing block survives the split, each
    # projected pure block, including the zero mode, must occur in the image.
    for shift in product(*(range(a+1) for a in EX)):
        rem=tuple(a-b for a,b in zip(EX,shift))
        if sum(a>0 for a in rem)<2:continue
        im=[tuple(max(a-b,0) for a,b in zip(x,shift)) for x in B]
        for k in range(3):
            if rem[k]==0:continue
            mixed=sum(1<<i for i,x in enumerate(im) if x[k]>0 and sum(a>0 for a in x)>=2)
            for z in product(*(range(a+1) for a in rem)):
                if z[k]>0 and sum(a>0 for a in z)>=2:continue
                req.append([1<<i for i in range(N) if mixed>>i&1 or im[i]==z])
    # A support contained in an opposite-coset architecture is impossible.
    for J,K in product(range(1,EX[1]),range(1,EX[2])):
        row=[]
        for i,(y,j,k) in enumerate(B):
            allowed=(y==0 and not ((j>J and 0<k<=K) or (k>K and 0<j<=J))) or (y>0 and ((0<j<=J and k==0) or (j==0 and 0<k<=K)))
            if not allowed:row.append(1<<i)
        req.append(row)
    return B,sorted(set(tuple(minimal(row)) for row in req),key=lambda r:(len(r),r))

def antichain(EX,exe):
    B,R=requirements(EX)
    data=f'{len(B)} {len(R)}\n'+''.join(f'{len(r)} '+ ' '.join(map(str,r))+'\n' for r in R)
    p=run([exe],input=data,text=True,capture_output=True,check=True)
    M=list(map(int,p.stdout.split()))
    assert len(set(M))==len(M)
    assert (len(R),len(M))=={(1,3,2):(188,2320),(1,3,3):(311,22816)}[EX]
    print(EX,len(R),'requirements;',len(M),'minimal masks',flush=True)
    return B,M

def power(p,n):return mul(*([p]*n))
def phi(p,a):return con(1) if a==0 else mul(power(p,a-1),sub(p,con(1)))
def weights(B,ps):return [mul(*(phi(v,a) for v,a in zip(ps,b))) for b in B]
def rank(s,ws):return add(*(w for i,w in enumerate(ws) if s>>i&1))
def target(ps,EX,j):
    sz=[power(p,a) for p,a in zip(ps,EX)]
    return add(sz[j],mul(*(sz[i] for i in range(3) if i!=j)),con(-1))
def positive(P):return all(c>=0 for c in P.values())
def subst(P,vs):return add(*(mul(con(c),*(power(v,a) for v,a in zip(vs,e))) for e,c in P.items()))
def reduce_power(P,i,k,replacement):
    # Valid under variable_i**k=replacement, by Euclidean division of exponents.
    out=[]
    for e,c in P.items():
        e=list(e);b,e[i]=divmod(e[i],k);out.append(mul({tuple(e):c},power(replacement,b)))
    return add(*out)

def cube_square(B,M):
    EX=(1,3,2);x,y,z=map(var,range(3));vals=[add(x,con(3)),add(x,y,con(5)),add(x,y,z,con(7))]
    # r smallest is covered by the established smallest-simple-prime theorem.
    for order in [(1,0,2),(2,0,1)]:
        ps=[None]*3
        for i,j in enumerate(order):ps[j]=vals[i]
        ws=weights(B,ps);T=[target(ps,EX,j) for j in range(3)]
        for s in M:
            W=rank(s,ws)
            assert any(positive(sub(W,t)) for t in T),(order,s)
    p,q,d=map(var,range(3));powers=[power(p,3),power(q,2)];failures=[]
    # q<p implies q^2<p^3, so smallprime=1,largepower=1 is impossible.
    for sp,lp in [(0,0),(0,1),(1,0)]:
        values=[None,None,d];values[sp]=add(x,con(3));values[1-sp]=add(x,y,con(5))
        W=powers[lp];V=powers[1-lp]
        rlo=add([p,q][1-sp],con(2));rmi=add(W,con(-2));rhi=add(W,con(2))
        def Tsmall(r):return add(mul(r,V),W,con(-1))
        def Tlarge(r):return add(mul(V,W),r,con(-1))
        tests=[(weights(B,[rlo,p,q]),Tsmall(rlo)),(weights(B,[rmi,p,q]),Tsmall(rmi)),(weights(B,[rhi,p,q]),Tlarge(rhi)),([sub(a,b) for a,b in zip(weights(B,[con(2),p,q]),weights(B,[con(1),p,q]))],con(1))]
        for k,(w,t) in enumerate(tests):
            def tr(P,i):
                if i==1:P=reduce_power(P,lp,EX[lp+1],add(V,d))
                if i==2:P=reduce_power(P,1-lp,EX[2-lp],sub(W,d))
                return subst(P,values)
            ws=[[tr(v,i) for v in w] for i in range(3)];ts=[tr(t,i) for i in range(3)]
            for s in M:
                if not any(positive(sub(rank(s,w0),t0)) for w0,t0 in zip(ws,ts)):failures.append((sp,lp,s,k))
    bad=[2103443,2103450,2103506,2103954,2132113,2132120,2132176,2132624,2136195,2136202,2136258,2136706]
    assert set(failures)=={(0,0,s,i) for s in bad for i in (1,2)}
    forced=(1<<B.index((0,3,2)))|(1<<B.index((1,3,0)))
    assert all(s&forced==forced for s in bad)
    print('cube-square: two middle orders, 27840 endpoint tests; 12 exceptional masks all contain the forced two-block pair',flush=True)

def cube_cube(B,M):
    # WLOG p<q; r smallest uses the existing theorem.
    x,y,z=map(var,range(3));p=add(x,con(3));q=add(p,y,con(2));r=add(p,y,con(2));qm=add(r,z,con(2));F=power(q,3)
    def small(r,p,q):return add(mul(r,power(p,3)),power(q,3),con(-1))
    def large(r,p,q):return add(mul(power(p,3),power(q,3)),r,con(-1))
    tests=[(weights(B,[r,p,qm]),small(r,p,qm))]
    for rr,t in [(add(q,con(2)),small),(add(F,con(-2)),small),(add(F,con(2)),large)]:tests.append((weights(B,[rr,p,q]),t(rr,p,q)))
    tests.append(([sub(a,b) for a,b in zip(weights(B,[con(2),p,q]),weights(B,[con(1),p,q]))],con(1)))
    for w,t in tests:
        for s in M:assert positive(sub(rank(s,w),t)),s
    print('cube-cube: 114080 universal coefficient tests; no exceptions',flush=True)

if __name__=='__main__':
    exe=sys.argv[1]
    for ex,check in [((1,3,2),cube_square),((1,3,3),cube_cube)]:check(*antichain(ex,exe))
