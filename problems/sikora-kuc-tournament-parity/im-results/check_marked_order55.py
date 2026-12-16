#!/usr/bin/env python3
"""Finite diagnostics for the marked-local-order four-extension proof.

Uses only Python stdlib. Exhaustive switch-constant and fair parity cores,
random literal order and extension identities, constructed large-cell witnesses.
The all-order counting and Poisson comparison are proved in the manuscript.
"""
from itertools import combinations, permutations, product, combinations_with_replacement
from math import comb, factorial
from random import Random
from fractions import Fraction


def matrix(n, mask):
    a = [[0]*n for _ in range(n)]
    for k,(i,j) in enumerate(combinations(range(n),2)):
        a[i][j] = a[j][i] = (mask >> k) & 1
    return a


def triangle(a, x, y, z):
    return a[x][y]^a[x][z]^a[y][z]


def switch_constant(a, cell):
    cell=list(cell)
    if len(cell)<3:
        return None
    c=triangle(a,*cell[:3])
    if any(triangle(a,*t)!=c for t in combinations(cell,3)):
        return None
    v=cell[0]
    u={x:(0 if x==v else a[v][x]^c) for x in cell}
    assert all(a[x][y]==u[x]^u[y]^c for x,y in combinations(cell,2))
    return c,u


def odd_count(a, X):
    return sum(sum(a[x][y] for y in X if y!=x)%2 for x in X)


def exhaustive_cells():
    total=constant=0
    for n in (4,5,6):
        quads=list(combinations(range(n),4))
        for mask in range(1<<comb(n,2)):
            a=matrix(n,mask)
            no2=all(odd_count(a,Y)!=2 for Y in quads)
            sc=switch_constant(a,range(n))
            assert no2==(sc is not None)
            total+=1
            constant+=no2
    return total,constant


def monochromatic22(a, A, B):
    seen={}
    A=list(A);B=list(B)
    for y in B:
        v=tuple(a[x][y] for x in A[:3])
        if v in seen:
            x,z=next((x,z) for x,z in combinations(A[:3],2) if a[x][y]==a[z][y])
            y2=seen[v]
            assert len({a[w][t] for w in (x,z) for t in (y,y2)})==1
            return (x,z,y,y2)
        seen[v]=y
    raise AssertionError('missing monochromatic K2,2')


def exhaustive_bipartite():
    count=0
    for seq in combinations_with_replacement(range(8),9):
        a=[[0]*12 for _ in range(12)]
        for j,c in enumerate(seq,3):
            for i in range(3):
                a[i][j]=a[j][i]=(c>>i)&1
        monochromatic22(a,range(3),range(3,12))
        count+=1
    return count


def random_host(rng,n,Q,B):
    g=[rng.randrange(Q) for _ in range(n)]
    m=[rng.randrange(B) for _ in range(n)]
    t=[rng.randrange(2) for _ in range(n)]
    a=[[0]*n for _ in range(n)]
    for x,y in combinations(range(n),2):
        a[x][y]=rng.randrange(2)
        a[y][x]=a[x][y]^(g[x]!=g[y])
    return g,m,t,a


def bits(host,X):
    g,m,t,a=host
    return {x:t[x]^(sum(a[x][y] for y in X if y!=x)%2) for x in X}


def balanced(host,X):
    g,m,t,a=host
    b=bits(host,X)
    return all(sum(b[x] for x in X if g[x]==q)==sum(g[x]==q for x in X)//2 for q in set(g))


def markpi(host,X):
    z=0
    for x in X:z^=1<<host[1][x]
    return z


def extension(host,X,Y):
    g,m,t,a=host
    if len(Y)!=4 or set(X)&set(Y) or len({g[y] for y in Y})!=1:return False
    if sum(g[x]==g[Y[0]] for x in X)<2 or markpi(host,Y)!=0:return False
    b=bits(host,X);c=bits(host,X+list(Y))
    return all(b[x]==c[x] for x in X) and sum(c[y] for y in Y)==2


def group_cells(host,X,q):
    g,m,t,a=host;cells={}
    for y in range(len(g)):
        if y in X or g[y]!=q:continue
        key=(m[y],t[y],tuple(a[y][x] for x in X))
        cells.setdefault(key,[]).append(y)
    return cells


def check_constructed_large(rng):
    # Four old balanced vertices, two large cells with opposite beta+c.
    n=40;X=list(range(4));A=list(range(4,22));B=list(range(22,40))
    host=random_host(rng,n,1,2);g,m,t,a=host
    for j in X:t[j]=(j%2)^(sum(a[j][x] for x in X if x!=j)%2)
    assert balanced(host,X)
    info=[]
    for i,C in enumerate((A,B)):
        mark=rng.randrange(2);c=rng.randrange(2)
        prof=[rng.randrange(2) for _ in X]; tau=i^c^(sum(prof)%2)
        u={y:rng.randrange(2) for y in C}
        for y in C:
            m[y]=mark;t[y]=tau
            for x,v in zip(X,prof):a[y][x]=a[x][y]=v
        for y,z in combinations(C,2):a[y][z]=a[z][y]=u[y]^u[z]^c
        A0=[y for y in C if u[y]==0];A1=[y for y in C if u[y]==1]
        info.append(max((A0,A1),key=len))
        assert len(info[-1])>=9
    Y=monochromatic22(a,*info)
    assert extension(host,X,Y)
    assert balanced(host,X+list(Y)) and markpi(host,X)==markpi(host,X+list(Y))


def check_nonextendible_cell(rng):
    # All outside vertices in one switching-constant cell, so no extension.
    n=24;X=list(range(4));C=list(range(4,n));host=random_host(rng,n,1,1);g,m,t,a=host
    for j in X:t[j]=(j%2)^(sum(a[j][x] for x in X if x!=j)%2)
    c=rng.randrange(2);tau=rng.randrange(2);prof=[rng.randrange(2) for _ in X]
    u={y:rng.randrange(2) for y in C}
    for y in C:
        t[y]=tau
        for x,v in zip(X,prof):a[y][x]=a[x][y]=v
    for y,z in combinations(C,2):a[y][z]=a[z][y]=u[y]^u[z]^c
    assert balanced(host,X)
    assert all(not extension(host,X,Y) for Y in combinations(C,4))
    sc=switch_constant(a,C);assert sc and sc[0]==c
    Cg=tau^(sum(prof)%2)^c
    assert any(v!=Cg for v in bits(host,X).values())


def random_extensions(rng):
    total=found=0
    for _ in range(2500):
        n=rng.randrange(8,19);r=rng.randrange(2,min(9,n-4)+1)
        host=random_host(rng,n,rng.randrange(1,4),rng.randrange(1,4));g,m,t,a=host
        X=list(range(r))
        if rng.randrange(2):
            for q in set(g):
                Z=[x for x in X if g[x]==q]
                for j,x in enumerate(Z):t[x]=(j%2)^(sum(a[x][y] for y in X if y!=x)%2)
        b0=balanced(host,X)
        for Y in combinations(range(r,n),4):
            total+=1
            if extension(host,X,Y):
                found+=1
                assert markpi(host,X)==markpi(host,X+list(Y))
                assert balanced(host,X+list(Y))==b0
        # All pair-of-cells and within-cell constructive extensions are literal.
        for q in set(g):
            if sum(g[x]==q for x in X)<2:continue
            for key,C in group_cells(host,X,q).items():
                for Y in combinations(C,4):
                    assert extension(host,X,Y)==(odd_count(a,Y)==2)
    return total,found


def check_order_formula(rng):
    count=0
    for _ in range(450):
        r=rng.randrange(0,9);host=random_host(rng,r,rng.randrange(1,4),rng.randrange(1,4));g,m,t,a=host
        X=list(range(r));b=bits(host,X)
        den=1;num=1
        for q in set(g):
            G=[x for x in X if g[x]==q]
            den*=factorial(len(G))
            num*=sum(all(b[x]==j%2 for j,x in enumerate(order)) for order in permutations(G))
        p=Fraction(num,den)
        expected=Fraction(1,1)
        if not balanced(host,X):expected=Fraction(0,1)
        else:
            for q in set(g):
                nq=g.count(q);expected/=comb(nq,nq//2)
        assert p==expected
        count+=1
    return count


def fair_tournament_atoms():
    count=0
    for n in (4,5):
        freq={}
        for mask in range(1<<comb(n,2)):
            a=[0]*n
            for k,(i,j) in enumerate(combinations(range(n),2)):
                b=(mask>>k)&1
                a[i]^=b;a[j]^=1^b
            v=tuple(a);freq[v]=freq.get(v,0)+1
            count+=1
        assert len(freq)==2**(n-1)
        assert all(sum(v)%2==comb(n,2)%2 for v in freq)
        assert set(freq.values())=={2**(comb(n,2)-(n-1))}
    return count


def main():
    rng=Random(550491504)
    n,c=exhaustive_cells(); print('switch-constant graphs:',n,'accepted',c)
    print('3x9 bipartite column multisets:',exhaustive_bipartite())
    for _ in range(1000):check_constructed_large(rng)
    for _ in range(40):check_nonextendible_cell(rng)
    print('constructed large-cell extensions: 1000; nonextendible switching cells: 40')
    n,c=random_extensions(rng);print('literal candidate four-sets:',n,'extensions',c)
    print('independent order word checks:',check_order_formula(rng))
    print('fair parity orientations:',fair_tournament_atoms())
    print('PASS seed=550491504')

if __name__=='__main__': main()
