#!/usr/bin/env python3
"""Exact replay of scalar, graph moment, switching and order identities."""
from fractions import Fraction as F
from itertools import combinations, permutations, product
from random import Random

def check_constants():
    eta=F(1,256);eps=eta**4/11;delta=3*eps/8
    c=F(1,32)+25*eta/2
    beta=(F(3,4)+3*c/2+2*eta**2)/(1-eta)-F(1,8)
    assert (eps,delta,c,beta)==(F(1,47244640256),F(3,377957122048),F(41,512),F(24433,32640))
    assert 0<delta and beta<F(3,4)-delta and F(183,83)<F(9,4)-delta
    assert F(3,4)-delta+F(7,8)+3<5 and 2*F(7,8)+3<5
    print('rational constants:',delta,beta)

def check_graphs():
    count=0
    for n in range(2,7):
        E=list(combinations(range(n),2))
        for bits in range(1<<len(E)):
            A=[[0]*n for _ in range(n)]
            for i,(a,b) in enumerate(E):A[a][b]=A[b][a]=(bits>>i)&1
            d=[sum(row) for row in A]
            if max(d)>(n-1)//2:continue
            S=[[1-2*a for a in row] for row in A];U=[sum(row) for row in S]
            C=[[sum(x*y for x,y in zip(S[a],S[b])) for b in range(n)] for a in range(n)]
            Z=sum((1-A[a][b])*(U[a]-C[a][b])**2+A[a][b]*(C[a][b]**2+U[b]**2) for a in range(n) for b in range(n))
            M=sum(d)//2;Znorm=F(Z,n**4);q=F(2*M,n*n)
            mu=F(sum(U),n*n);mu2=F(sum(u*u for u in U),n**3);c2=F(sum(x*x for row in C for x in row),n**4)
            assert mu2-mu**2<=2*Znorm
            assert q*mu**2<=4*Znorm
            assert c2<=2*Znorm+2*mu2
            b=sum((A[x][y]+A[x][z]+A[y][z])%2 for x,y,z in combinations(range(n),3))
            assert n**3-12*b==sum(S[a][b]*C[a][b] for a in range(n) for b in range(n))
            count+=1
    print('degree-bounded signed-Gram graphs:',count)

def split_labels(order,L):
    out={x:[] for x in order};blocks=[list(order)]
    for _ in range(L):
        nb=[]
        for B in blocks:
            m=(len(B)+1)//2
            for bit,b in enumerate((B[:m],B[m:])):
                for x in b:out[x].append(bit)
                nb.append(b)
        blocks=nb
    return {x:tuple(p) for x,p in out.items()}

def check_rectangles():
    count=0
    for n in range(1,8):
        for order in permutations(range(n)):
            rank={v:i for i,v in enumerate(order)}
            inv={(a,b) for a,b in combinations(range(n),2) if rank[a]>rank[b]}
            for L in range(1,6):
                r=split_labels(range(n),L);s=split_labels(order,L);found=set()
                for i,j in product(range(L),repeat=2):
                    cells={}
                    for v in range(n):cells.setdefault((r[v][:i],s[v][:j]),[[],[]])
                    for v in range(n):
                        k=(r[v][:i],s[v][:j]);a,b=r[v][i],s[v][j]
                        if (a,b)==(0,1):cells[k][0].append(v)
                        if (a,b)==(1,0):cells[k][1].append(v)
                    for X,Y in cells.values():
                        for a,b in product(X,Y):
                            assert (a,b) in inv and (a,b) not in found
                            found.add((a,b))
                assert found=={(a,b) for a,b in inv if r[a]!=r[b] and s[a]!=s[b]}
                assert len(inv-found)*2**L<=n*n
                count+=1
    print('dyadic inversion partitions:',count)

def cyclic_sign(row,tri):
    p=[tri.index(v) for v in row if v in tri]
    return (-1)**sum(a>b for i,a in enumerate(p) for b in p[i+1:])

def check_rotations():
    rng=Random(43);count=0
    for n in range(4,10):
        for _ in range(50):
            rows=[rng.sample([x for x in range(n) if x!=v],n-1) for v in range(n)]
            for v in range(n):
                W=rows[v];rank={x:i for i,x in enumerate(W)}
                actual={x:rows[x][rows[x].index(v)+1:]+rows[x][:rows[x].index(v)] for x in W}
                reference={x:W[:rank[x]][::-1]+W[rank[x]+1:][::-1] for x in W}
                for xyz in combinations(W,3):
                    q=(v,)+xyz;A=[(-1)**i*cyclic_sign(rows[x],tuple(y for y in q if y!=x)) for i,x in enumerate(q)]
                    assert A[0]==1
                    inv=[]
                    for x in xyz:
                        y,z=[w for w in xyz if w!=x]
                        inv.append(int((actual[x].index(y)<actual[x].index(z))!=(reference[x].index(y)<reference[x].index(z))))
                    assert A[1:]==[(-1)**i for i in inv]
                    count+=1
    print('rooted quartet inversion identities:',count)

if __name__=='__main__':
    check_constants();check_graphs();check_rectangles();check_rotations()
