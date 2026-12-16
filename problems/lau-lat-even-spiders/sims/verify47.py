# Literal checks of the explicit affine formulas (not the general proof).
from math import comb

def affine(a,k):
    if a==4:
        s=[1,-2,1,1,1,1,-2,-1]; c=[0,3,3,4,7,5,3,7];t=[0,1,0,0,1,1,2,2];gap=5
    elif a==6:
        s=[1,-2,1,-2,1,-2,1,1,1,1,1,2];c=[0,10,4,12,5,10,7,6,1,3,2,10];t=[0,2,0,3,0,3,1,1,0,0,0,0];gap=6
    else: raise ValueError(a)
    rows=[[cj*k+sj*i+tj for i in range(1,k+1)] for sj,cj,tj in zip(s,c,t)]
    return rows[:a],rows[a:],gap*k+1

def verify(k,a):
    es,vs,h=affine(a,k)
    n=2*a*k+1
    assert sorted([h]+[z for row in es+vs for z in row])==list(range(1,n+1))
    H=h+sum(es[0]); W=[]
    for i in range(k):
        w=[es[j][i]+vs[j][i]+(es[j+1][i] if j+1<a else 0) for j in range(a)]
        assert all(w[j]!=w[j+1] for j in range(a-1))
        assert w[0]!=H
        W.extend(w)
    assert len(set(W+[H]))==3
    assert comb(k+2,2)>2*n-1
if __name__=='__main__':
    count=0
    for a in [4,6]:
        for k in range(8*a-2,200):
            verify(k,a);count+=1
    print('PASS:',count,'literal spiders')
