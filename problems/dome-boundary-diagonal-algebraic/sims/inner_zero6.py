"""Exact circle-path exclusions for k=2,3 unattached extras.
Uses integer arithmetic in the chart polynomial ring and A37 cert_gb.py.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import GF
from cert_gb import certify
import sys

C=[[-2500,8400,-8856,3024,-324],
   [2425,-6756,6902,-1956,153],
   [-774,1864,-1684,360,-22],
   [81,-180,118,-20,1]]

def check_resultant():
    import sympy as s
    x,y,z=s.symbols('x y z');r=4-x
    G=s.Matrix([[r,r-2*z,r-2*y],[r-2*z,r,r-2],[r-2*y,r-2,r]]).det()
    H=x*(4-y)**2-(8-3*y)**2
    P=sum(C[i][j]*x**i*z**j for i in range(4) for j in range(5))
    assert s.expand(s.resultant(G,H,y)-16*(x-4)*P)==0

def system(case,p,mask):
    R,*t=ring('t0,t1,t2,t3',GF(p),'grevlex')
    M=[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5)]
    U=[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
    V=[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
    d=[];N=[]
    for i in range(4):
        x,y=(R.zero,R.one) if mask>>i&1 else (R.one,t[i]);d.append(x*x+y*y)
        N.append([u*(x*x-y*y)+2*v*x*y for u,v in zip(U[i],V[i])])
    dot=lambda a,b:sum(c*x*y for c,x,y in zip((1,3,3),a,b))
    def dist(i,j):
        w=[a-b for a,b in zip(M[i],M[j])];di,dj=d[i],d[j]
        return (dot(w,w)+2400)*di*dj+2*dot(w,N[i])*dj-2*dot(w,N[j])*di-2*dot(N[i],N[j])
    E=lambda i,j:dist(i,j)-1600*d[i]*d[j]
    fs=[E(i,(i+1)%4) for i in range(4)]
    # X/H=distance squared between centers 0,2; Z/J for 1,3.
    X,H=dist(0,2),1600*d[0]*d[2];Z,J=dist(1,3),1600*d[1]*d[3]
    if case=='doublefan':fs.append(Z*(4*H-X)**2-J*(8*H-3*X)**2)
    elif case=='chain4':fs.append(Z*(4*H-X)**3-16*J*(3*H-X)*(2*H-X)**2)
    elif case=='triangle':
        # Resultant in y of x*(4-y)^2-(8-3*y)^2 and
        # det Gram(5,7,9)/4; divide by nonzero (x-4) and constant 16.
        f=sum(C[i][j]*X**i*H**(3-i)*Z**j*J**(4-j) for i in range(4) for j in range(5))
        fs.append(f)
    else:raise ValueError(case)
    return R,[f for f in fs if f]

def replay(case,p,mask):
    R,fs=system(case,p,mask)
    n,t,_=certify(p,4,[{e:int(c)%p for e,c in f.items()} for f in fs],[{(0,)*4:1}])
    return n,t
if __name__=='__main__':
    check_resultant()
    case,p=sys.argv[1],int(sys.argv[2]);masks=[int(x) for x in sys.argv[3:]] or range(16)
    N=T=0
    for mask in masks:
        n,t=replay(case,p,mask);N+=n;T+=t;print(case,p,mask,'PASS',n,t,flush=True)
    print('TOTAL',N,T,flush=True)
