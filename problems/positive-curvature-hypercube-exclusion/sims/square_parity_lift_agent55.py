#!/usr/bin/env python3
"""Exact diagnostics for projective lifting and odd square parity."""
from itertools import combinations,product
from math import isqrt
from random import Random
def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def div(a,b,p): return a*pow(b%p,-1,p)%p
def dot(v,w,p): return sum(x*y for x,y in zip(v,w))%p
def orbit(v,p):
    v=tuple(x%p for x in v); assert v!=(0,0)
    return min(v,tuple(-x%p for x in v))
def lift(ms,ys,edges,t,beta,p):
    n=len(ms); s=[(m+beta)%p for m in ms]; assert all(s) and len(set(s))==n
    r=[(1+t*x)%p for x in s]
    if not all(r): return False
    points={'a':(1,0)}; blocks={}; inc=[]
    for i in range(n):
        points[i]=(-1-ys[i]*s[i]*r[i],ys[i]*r[i]**2)
        blocks[('a',i)]=(1,div(s[i],r[i],p)); inc.extend([('a',('a',i)),(i,('a',i))])
    for i,j in edges:
        d=(s[j]-s[i])%p; C=div(d*ys[i],2,p)
        assert (d*d*ys[i]*ys[j]+4)%p==0
        den=(C*r[i]-r[j])%p
        if not den: return False
        points[(i,j)]=(div(s[i]*r[j]+s[j]*r[i],d,p),div(-2*r[i]*r[j],d,p))
        blocks[(i,j)]=(div(C*r[i]+r[j],den,p),div(C*s[i]+s[j],den,p))
        inc.extend([(i,(i,j)),(j,(i,j)),((i,j),(i,j)),((i,j),('a',i)),((i,j),('a',j))])
    assert all(dot(points[a],blocks[b],p) in (1,p-1) for a,b in inc)
    return len({orbit(v,p) for v in points.values()})==len(points) and len({orbit(v,p) for v in blocks.values()})==len(blocks)
def prism_radial(k):
    return [set(range(k)),set(range(k,2*k))]+[{i,(i+1)%k,k+i,k+(i+1)%k} for i in range(k)],2*k
def square_masks(blocks,n):
    edges=[(i,j) for j,B in enumerate(blocks) for i in sorted(B)]; idx={e:t for t,e in enumerate(edges)}; squares=[]
    for j,k in combinations(range(len(blocks)),2):
        common=blocks[j]&blocks[k]; assert len(common)<=2
        if len(common)==2:
            i,h=sorted(common)
            squares.append(sum(1<<idx[e] for e in ((i,j),(h,j),(i,k),(h,k))))
    assert all(sum(i in B and h in B for B in blocks)<=2 for i,h in combinations(range(n),2))
    return edges,squares
def rank_gf2(rows):
    basis={}
    for v in rows:
        while v:
            b=v.bit_length()-1
            if b in basis: v^=basis[b]
            else: basis[b]=v;break
    return len(basis)
def crown_count(blocks,n):
    hits=0
    for A in combinations(range(n),4):
        A=set(A); lists=[[j for j,B in enumerate(blocks) if A-{i}<=B] for i in A]
        if all(lists): hits+=any(len(set(x))==4 for x in product(*lists))
    return hits
def main():
    rng=Random(5504); configurations=parameters=successes=triangle_instances=triangle_lifts=0
    for p in (p for p in range(5,200,2) if prime(p)):
        cases=[]; n=min(p-1,8); ms=list(range(n)); ys=[1]+[div(-4,i*i,p) for i in range(1,n)]
        cases.append((ms,ys,[(0,i) for i in range(1,n)],False))
        for _ in range(20):
            n=min(p-1,8); ms=rng.sample(range(p),n); ys=[rng.randrange(1,p) for _ in range(n)]
            es=[(i,j) for i,j in combinations(range(n),2) if ((ms[i]-ms[j])**2*ys[i]*ys[j]+4)%p==0]
            cases.append((ms,ys,es,False))
        for h in range(1,p):
            if (h*h+1)%p==0: cases.append(([0,1,2],[h,div(-4,h,p),h],[(0,1),(0,2),(1,2)],True))
        for ms,ys,es,tri in cases:
            beta=next(b for b in range(p) if all((m+b)%p for m in ms))
            configurations+=1; triangle_instances+=tri
            for t in range(p):
                ok=lift(ms,ys,es,t,beta,p); parameters+=1; successes+=ok
                if tri: triangle_lifts+=ok
    for k in range(3,24,2):
        blocks,n=prism_radial(k); edges,squares=square_masks(blocks,n)
        assert len(edges)==6*k and len(squares)==3*k
        assert all(sum((s>>e)&1 for s in squares)==2 for e in range(len(edges)))
        assert rank_gf2(squares)==len(squares)-1
        assert rank_gf2([s|(1<<len(edges)) for s in squares])==len(squares)
        assert crown_count(blocks,n)==0
    print(f'PASS: {configurations} link-equation configurations, {parameters} shear parameters, {successes} injective lifts; {triangle_instances} triangle configurations, {triangle_lifts} triangle lifts.')
    print('PASS: 11 odd prism radial graphs (k=3..23), exact codegree, square rank, augmented inconsistency, and crown exclusion.')
if __name__=='__main__':main()
