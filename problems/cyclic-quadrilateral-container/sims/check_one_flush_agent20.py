"""Exact rational certificate for two cyclic-quadrilateral one-flush examples.
The analytic local/global proof is in review-one-flush-agent20.md.
"""
from fractions import Fraction as F
from itertools import product

def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def det(a,b): return a[0]*b[1]-a[1]*b[0]

def geometry(P):
    assert all(dot(p,p)==1 for p in P)
    E=[sub(P[(i+1)%4],P[i]) for i in range(4)]
    assert all(det(E[i],E[(i+1)%4])>0 for i in range(4))
    return E,[dot(e,e) for e in E]

B=[(0,0),(1,0),(1,1),(0,1)]
s=[1,-1,1,-1]

def pd(H,expected,expected_det):
    assert H==expected and H[0][1]==H[1][0]
    d=H[0][0]*H[1][1]-H[0][1]**2
    assert H[0][0]>0 and d==expected_det>0
    return d

def area():
    P=[(F(1),F(0)),(F(4,5),F(3,5)),(F(7,25),F(24,25)),(F(0),F(-1))]
    E,L=geometry(P)
    assert L==[F(2,5),F(2,5),F(98,25),F(2)]
    lam=F(3,8)
    f=[(1+s[i]*lam/L[i])/2 for i in range(4)]
    assert f==[F(31,32),F(1,32),F(859,1568),F(13,32)]
    assert all(0<x<1 for x in f) and F(15,16)<f[0]<F(63,64)
    assert all((2*f[i]-1)*L[i]==s[i]*lam for i in range(4))
    H=[[F(0) for _ in range(2)] for _ in range(2)]
    for i in range(4):
        j=(i+1)%4; D=dot(E[i],E[j]); T=det(E[i],E[j])
        for u,v in product(range(2),repeat=2):
            H[u][v]-=(D*((1-f[i])**2*L[i]*B[i][u]*B[i][v]+f[j]**2*L[j]*B[j][u]*B[j][v])+(1-f[i])*f[j]*L[i]*L[j]*(B[i][u]*B[j][v]+B[j][u]*B[i][v]))/T
    return H,pd(H,[[F(84211,235200),F(8879,156800)],[F(8879,156800),F(9393,313600)]],F(943,125440))

def perimeter():
    P=[(F(1),F(0)),(F(1081,1369),F(840,1369)),(F(119,169),F(120,169)),(F(-1),F(0))]
    E,L=geometry(P); ell=[F(24,37),F(62,481),F(24,13),F(2)]
    assert L==[x*x for x in ell]
    c=[];sn=[]
    for i in range(4):
        j=(i+1)%4;c.append(dot(E[i],E[j])/(ell[i]*ell[j]));sn.append(det(E[i],E[j])/(ell[i]*ell[j]))
    tau=[sn[i]/(1+c[i]) for i in range(4)]
    assert tau==[F(1,5),F(5,7),F(5),F(7,5)]
    a=[ell[i]*tau[i]/(tau[i-1]+tau[i]) for i in range(4)]
    b=[ell[i]-a[i] for i in range(4)]
    assert a==[F(3,37),F(775,7696),F(21,13),F(7,16)]
    assert b==[F(21,37),F(217,7696),F(3,13),F(25,16)]
    assert min(a+b)>0 and F(1,16)<a[0]/ell[0]<F(3,16)
    assert all(a[i]*tau[i-1]-b[i]*tau[i]==0 for i in range(4))
    H=[[F(0) for _ in range(2)] for _ in range(2)]
    for i in range(4):
        j=(i+1)%4
        for u,v in product(range(2),repeat=2):
            H[u][v]+=tau[i]**2*(b[i]*B[i][u]*B[i][v]+a[j]*B[j][u]*B[j][v])-(b[i]+a[j])/(1+c[i])*(B[i][u]*B[j][v]+B[j][u]*B[i][v])
    return H,pd(H,[[F(15891,3848),F(-607,182)],[F(-607,182),F(2343,728)]],F(42506483,19609408))

if __name__=='__main__':
    for label,check in [('area',area),('perimeter',perimeter)]:
        H,d=check()
        print(label,'PASS Hessian',H,'determinant',d)
