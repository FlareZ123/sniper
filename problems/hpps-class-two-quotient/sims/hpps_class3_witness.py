#!/usr/bin/env python3
"""Exact enumeration for HPPS Question 3.8, p=2, r=2, ell=2.
The symbolic proof is independent of this diagnostic. No external dependencies.
"""
from itertools import product

# Element (a,b,c,t), a,t mod 4, b,c mod 2.
G = list(product(range(4), range(2), range(2), range(4)))
index = {x:i for i,x in enumerate(G)}
N = len(G)
e = index[(0,0,0,0)]

def mul(x,y):
    a,b,c,t=x
    A,B,C,T=y
    return ((a+A)%4,(b+B+t*A)%2,(c+C+t*B+(t*(t-1)//2)*A)%2,(t+T)%4)

M = [[index[mul(x,y)] for y in G] for x in G]
assert all(M[e][i]==i==M[i][e] for i in range(N))
assert all(M[M[i][j]][k]==M[i][M[j][k]] for i in range(N) for j in range(N) for k in range(N))
inv = [next(j for j in range(N) if M[i][j]==e) for i in range(N)]
assert all(M[inv[i]][i]==e for i in range(N))

def comm(i,j):
    return M[M[M[i][j]][inv[i]]][inv[j]]

def power(i,k):
    z=e
    for _ in range(k): z=M[z][i]
    return z

def gen(gs):
    gs=tuple(set(gs))
    seen={e}; todo=[e]
    for i in todo:
        for g in gs:
            j=M[i][g]
            if j not in seen:
                seen.add(j);todo.append(j)
    return frozenset(seen)

whole=frozenset(range(N))
D=gen(comm(i,j) for i in whole for j in whole)
C3=gen(comm(i,j) for i in D for j in whole)
C4=gen(comm(i,j) for i in C3 for j in whole)
assert [len(D),len(C3),len(C4)]==[4,2,1]
# Directly check abelianization is C4^2 via the projection onto (a,t).
assert all((G[M[i][j]][0],G[M[i][j]][3])==((G[i][0]+G[j][0])%4,(G[i][3]+G[j][3])%4) for i in whole for j in whole)
assert len({(a,t) for a,b,c,t in G})==16
assert {i for i,(a,b,c,t) in enumerate(G) if a==t==0}==D
Phi=gen(list(D)+[power(i,2) for i in whole])
assert Phi==frozenset(i for i,(a,b,c,t) in enumerate(G) if a%2==t%2==0)
assert len(Phi)==16 and all(power(i,2)==e for i in Phi)
# Enumerate all subgroups by adjoining a single element to every discovered subgroup.
subs={frozenset({e})}; queue=list(subs)
for H in queue:
    for i in whole-H:
        K=gen(tuple(H)+(i,))
        if K not in subs:
            subs.add(K);queue.append(K)
assert whole in subs
class2=0; admit=[]; hist={}
for H in subs:
    hist[len(H)]=hist.get(len(H),0)+1
    Hd=gen(comm(i,j) for i in H for j in H)
    is_class2=all(comm(i,j)==e for i in Hd for j in H)
    class2+=is_class2
    # H/H' has >=2 cyclic factors of order >=4 iff |2(H/H'):4(H/H')|>=4.
    two=gen(list(Hd)+[power(i,2) for i in H])
    four=gen(list(Hd)+[power(i,4) for i in H])
    assert four<=two and len(two)%len(four)==0
    if len(two)//len(four)>=4:
        admit.append(H)
        assert not is_class2
assert admit==[whole]
# Pairwise certificate used in the formalization: independent mod-2 images
# force at least one nonzero triple commutator.
checked=0
for i in whole:
    for j in whole:
        ri=(G[i][0]%2,G[i][3]%2)
        rj=(G[j][0]%2,G[j][3]%2)
        if ri!=(0,0) and rj!=(0,0) and ri!=rj:
            checked+=1
            assert comm(comm(i,j),i)!=e or comm(comm(i,j),j)!=e
print('group order',N,'lower central orders',N,len(D),len(C3),len(C4),'Frattini order',len(Phi),'exponent 2')
print('all subgroups',len(subs),'by order',sorted(hist.items()),'class <=2',class2)
print('subgroups admitting C4^2 quotient',len(admit),'(whole group only)')
print('independent pairs checked',checked,'PASS')
