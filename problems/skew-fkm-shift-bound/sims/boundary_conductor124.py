#!/usr/bin/env python3
from collections import deque
from itertools import combinations_with_replacement
from math import isqrt, prod
BOUNDS=[4,9,12,13,18,25,28,33,37,49,54,57,64,69,74,79,96,121,128,135,120,149,156,163,170,177,184,187,198,205,212,239,247,255,263,271,279,321,330,337,348,357,366,375,384]
def gens(A,D,B):
    for w in combinations_with_replacement(range(1,A),D):
        u,v=prod(w),prod(A-a for a in w)
        if max(u,v)<=B and u%A: yield u,v,u%A
def pareto(A,D,B):
    g=[[] for _ in range(A)]
    for u,v,r in gens(A,D,B):
        if any(x<=u and y<=v for x,y in g[r]): continue
        g[r]=[(x,y) for x,y in g[r] if x>u or y>v];g[r].append((u,v))
    gg=[(u,v,r) for r,row in enumerate(g) for u,v in row]
    labs=[[] for _ in range(A)];labs[0]=[(0,0)];todo=deque([(0,0,0)])
    while todo:
        u,v,r=todo.popleft()
        if (u,v) not in labs[r]:continue
        for x,y,s in gg:
            p,q,t=u+x,v+y,(r+s)%A
            if max(p,q)>B or any(a<=p and b<=q for a,b in labs[t]):continue
            labs[t]=[(a,b) for a,b in labs[t] if a>p or b>q];labs[t].append((p,q));todo.append((p,q,t))
    assert all(labs),(A,D,B)
    return [min(max(u,v) for u,v in row) for row in labs]
def check_small_odd():
    cores=rows=0
    for A in range(3,13):
        L=A-1
        if A>3:assert 2*(A-2)>L and (2*(A-2))**5>=L**6
        for k in range(5):
            for w in combinations_with_replacement(range(2,A-1),k):
                p,q=prod(w),prod(A-a for a in w);cores+=1
                for e in range(1,k+1):
                    f=k+1-e
                    if p<L**e and q<L**f:
                        rows+=1;assert p%A != (-1)**(e-1)%A,(A,w,e)
    return cores,rows
def check_small_even():
    cores=rows=0
    for A,B in enumerate(BOUNDS,3):
        L,H=A-1,A//2;assert B<=L*L
        g=list(gens(A,2,B));residues={0}|{r for _,_,r in g}
        residues.update((u+x)%A for u,v,_ in g for x,y,_ in g if u+x<=B and v+y<=B)
        assert len(residues)==A,(A,B)
        if B<H*(A-H):continue
        if A>3:assert 2*(A-2)>L and (2*(A-2))**8*L*L>B*B*L**8
        def visit(start,k,P,Q):
            nonlocal cores,rows
            assert k<=7;cores+=1
            for z in range(k+3):
                x,y=P*L**z,Q*L*L;dx,dy=L**k,L**z;r=P*(-1)**(z+k)%A
                if x>B*dx or y>B*dy or not r:continue
                rows+=1;assert any(s==r and u*dx<=x and v*dy<=y for u,v,s in g),(A,k,P,Q,z)
            for a in range(start,A-1):
                p,q=P*a,Q*(A-a)
                if p*q*L*L<=B*B*L**(k+1):visit(a,k+1,p,q)
        visit(2,0,1,1)
    return cores,rows
def three_products(t):
    if not t:return []
    q=isqrt(t);p,r=divmod(t,q);out=[(p,q)]
    if r:
        q=isqrt(r);p,r=divmod(r,q);out.append((p,q))
        if r:out.append((r,1))
    return out
def odd_witness(A,n,U,V):
    L=A-1;t=U*(-1)**n%A
    u,v=(t*L**n,(A-t)*L**n) if t else (0,0)
    assert u<=U and v<=V and (U-u)%A==0 and (V-v)%A==0
    return u,v
def direct_tests():
    odd=even=literal_holes=0
    for A in range(3,257):
        L=A-1
        for t in range(A):
            ps=three_products(t)
            assert len(ps)<=3 and sum(p*q for p,q in ps)==t
            assert all(1<=p<=L and 1<=q<=L for p,q in ps)
            u=sum(p*(A-q) for p,q in ps);v=sum(q*(A-p) for p,q in ps)
            assert u%A==v%A==(-t)%A
            assert max(u,v)<=A*(isqrt(L)+2*isqrt(isqrt(L))+4)
            even+=1
        for n in range(1,7):
            B=L**(n+1);C=B-A+1
            for rho in range(A):
                U=C+(rho-C)%A;V=C+(-rho-C)%A
                odd_witness(A,n,U,V);odd+=1
            rho=(-1)**n%A;V=B-A;U=V+(2*rho)%A
            assert min(U,V)==C-1 and max(U,V)<B and U%A==rho and V%A==(-rho)%A
            if A<=12 and n<=3:
                for w in combinations_with_replacement(range(1,A),2*n+1):
                    u,v=prod(w),prod(A-a for a in w)
                    assert u+v>=A*L**n
                    if max(u,v)<B:assert u%A not in (1,A-1)
                literal_holes+=1
    return odd,even,literal_holes
def independent_even():
    cases=0
    for A in range(3,13):
        B=BOUNDS[A-3];L=A-1;m=pareto(A,2,B);assert max(m)<=B
        for D in (4,6):
            n=D//2;vals=pareto(A,D,L**(n-1)*B)
            assert vals==[L**(n-1)*m[(r*(-1)**(n-1))%A] for r in range(A)]
            cases+=1
    return cases
if __name__=="__main__":
    print("small odd core/eligible rows:",check_small_odd())
    print("small even core/eligible rows:",check_small_even())
    print("odd witnesses / even three-product witnesses / literal odd holes:",direct_tests())
    print("independent literal even degree comparisons:",independent_even())
    print("PASS exact boundary conductor certificates")
