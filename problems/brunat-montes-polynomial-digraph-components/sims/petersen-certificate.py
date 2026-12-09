#!/usr/bin/env python3
"""Integer arithmetic verification on projective Q(sqrt(-3)) labels."""
from itertools import combinations

def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[0],-a[1])
def sub(a,b): return add(a,neg(b))
def mul(a,b): return (a[0]*b[0]-3*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(n,a): return (n*a[0],n*a[1])
def sq(a): return mul(a,a)
def cube(a): return mul(sq(a),a)
def H(P,Q):
    u,v=P;p,q=Q
    return add(add(add(add(add(
      scale(6,mul(sub(cube(u),mul(u,sq(v))),sub(cube(p),mul(p,sq(q))))),
      scale(5,mul(mul(sq(u),v),mul(sq(p),q)))),
      scale(-12,mul(mul(sq(u),v),cube(q)))),
      scale(-12,mul(cube(v),mul(sq(p),q)))),
      scale(21,mul(mul(u,sq(v)),mul(p,sq(q))))),
      scale(-9,mul(cube(v),cube(q))))

def det(P,Q): return sub(mul(P[0],Q[1]),mul(P[1],Q[0]))
# P=(u,v) represents the projective coordinate [u:v].
DATA=[((1,0),0,(1,2)),((0,0),1,(3,4)),((1,0),1,(3,5)),((-1,0),1,(4,5)),
      ((0,1),2,(1,5)),((0,-1),2,(2,5)),((3,1),2,(2,4)),((3,-1),2,(1,4)),
      ((-3,-1),2,(1,3)),((-3,1),2,(2,3))]
P=[(u,(v,0)) for u,v,_ in DATA]
MASK=[sum(1<<(i-1) for i in ij) for _,_,ij in DATA]
# h([u:v]) = [v:u-2v]. Q(x,y)=H((2x+1,x),(2y+1,y)).
X=[(v,sub(u,scale(2,v))) for u,v in P]

PC=[[-9,0,-12,0],[0,27,0,-6],[-12,0,5,0],[0,-6,0,6]]
AC=[0,27,0,0,0,-36,0,13,0,-4,0]
BC=[324,0,1620,0,-1935,0,90,0,220,0,24]
RC=[[-972,0,1296,0,-432,0,108],[0,1944,0,-2565,0,1062,0],
    [1296,0,-2673,0,2151,0,108],[0,-2565,0,3807,0,-66,0],
    [-432,0,2151,0,-360,0,-36],[0,1062,0,-66,0,-212,0],
    [108,0,108,0,-36,0,16]]

def coeff_identity():
    rhs={}
    for i in range(4):
        for j in range(4):
            for k in range(7):
                for l in range(7):
                    v=PC[i][j]*RC[k][l]
                    rhs[i+k+1,j+l]=rhs.get((i+k+1,j+l),0)+v
                    rhs[i+k,j+l+1]=rhs.get((i+k,j+l+1),0)-v
    assert all(AC[i]*BC[j]-BC[i]*AC[j]==rhs.get((i,j),0)
               for i in range(11) for j in range(11))
    print('PASS: all 121 coefficients of A(x)B(y)-B(x)A(y)=(x-y)P(x,y)R(x,y)')

def main():
    coeff_identity()
    assert len(set(MASK))==10
    assert set(MASK)=={(1<<i)+(1<<j) for i,j in combinations(range(5),2)}
    assert all(v!=(0,0) for u,v in X)
    assert all(det(P[i],P[j])!=(0,0) and det(X[i],X[j])!=(0,0) for i,j in combinations(range(10),2))
    for i in range(10):
        adj=[]
        for j in range(10):
            v=H(P[i],P[j]); assert v==H(P[j],P[i]);
            assert (v==(0,0)) == ((MASK[i]&MASK[j])==0)
            if v==(0,0): adj.append(j)
        assert len(adj)==3 and i not in adj
        print(i,DATA[i],adj)
    print('PASS: ten finite distinct labels, exact symmetric bidegree-(3,3) zero pattern KG(5,2)')
if __name__=='__main__':main()
