"""Exact arithmetic certificates for Hoffman-colorability author candidates.

Python 3 + SymPy. No optimization solver or floating-point threshold.
"""
import sympy as s
from itertools import product

def adj(n, edges):
    A=s.zeros(n)
    for i,j in edges:
        assert i!=j
        A[i,j]=A[j,i]=1
    return A

def check_45():
    R={0,1,3,7}; T={5,9,11,12}
    assert not ({(r+r2)%15 for r in R for r2 in R}&T)
    edges=[]
    for i in range(15):
        for r in R:
            edges.extend([(i,15+(i+r)%15),(15+i,30+(i+r)%15)])
        for t in T: edges.append((i,30+(i+t)%15))
    A=adj(45,edges)
    assert A*s.ones(45,1)==8*s.ones(45,1)
    assert s.trace(A**3)==0
    x=s.symbols('x')
    target=(x-8)*(x-2)**4*(x-1)**16*(x+2)**4*(x+4)**4*(x*x+x-11)**8
    assert s.expand(A.charpoly(x).as_expr()-target)==0
    c=[0]*15
    for r,r2,t in product(R,R,T):
        c[(r+r2-t)%15]+=1
        c[(t-r-r2)%15]+=1
    assert c==[0,9,9,8,9,12,8,9,9,8,12,9,8,9,9]
    assert [s.rem(sum(c[i]*x**i for i in range(15)),s.cyclotomic_poly(d,x),x) for d in [1,3,5,15]]==[128,-16,-2,-11]
    for D in (R,T):
        assert [sum((a-b)%15==d for a,b in product(D,D)) for d in range(15)]==[4 if d==0 else 0 if d in (5,10) else 1 for d in range(15)]

def check_core():
    A=adj(7,[(0,3),(0,4),(1,3),(1,4),(3,4),(0,5),(0,6),(2,5),(2,6),(5,6),(1,2)])
    mp=[0,1,2,3,3,4,4,5,6]
    G=s.Matrix([[A[i,j] for j in mp] for i in mp])
    def leading(M): return [M[:i,:i].det() for i in range(1,M.rows+1)]
    assert leading(16*s.eye(7)-5*A)==[16,256,3696,46961,342426,3663891,2873556]
    assert (9*s.eye(7)+5*A).det()==-8256
    assert leading(7*s.eye(9)+3*G)==[7,49,280,1159,2506,10297,21364,67963,201880]
    assert (21*s.eye(9)-5*G).det()==-14222816244
    assert not any(all(c[i]!=c[j] for i in range(7) for j in range(i) if A[i,j]) for c in product(range(3),repeat=7))
    for v in range(7):
        assert any(all(c[i]!=c[j] for i in range(7) for j in range(i) if v not in (i,j) and A[i,j]) for c in product(range(3),repeat=7))

def check_extensions():
    E=s.zeros(6,6)
    for i in range(6): E[i,i]=E[i,(i+1)%6]=1
    A=E*E.T-2*s.eye(6)
    for rows in ([0,2,4],[1,3,5]):
        B=E[rows,:]; assert B.T*B*s.ones(6,1)==2*s.ones(6,1)
    K=s.zeros(12,6)
    for i in range(12): K[i,i//2]=1
    P=K*K.T
    assert P*P==2*P
    for t in (1,2,3,5,8):
        F=s.Matrix.vstack(E,*([K]*t))
        R=s.diag(s.zeros(6),*([2*s.eye(12)-P]*t))
        H=F*F.T+R-2*s.eye(6+12*t)
        assert all(H[i,i]==0 for i in range(H.rows))
        assert set(H)<=set([0,1])
        p=F*s.ones(6,1)
        assert H*p==2*(t+1)*p
        assert H[:6,:6]==A
        for i in range(t):
            assert H[6+12*i:18+12*i,6+12*i:18+12*i]==s.zeros(12)
        # R PSD since the new blocks square to twice themselves.
        assert R*R==2*R

if __name__=='__main__':
    check_45(); check_core(); check_extensions()
    print('PASS: 45-vertex exact spectrum and triangle-freeness, core certificates, five exact extension instances')
