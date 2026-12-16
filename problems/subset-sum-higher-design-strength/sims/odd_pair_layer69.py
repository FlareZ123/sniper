"""Exact scalar and residue diagnostics for fixed-least-prime pair obstruction.
No sampling is a premise of the analytic theorem. Roots of unity are represented
by integer coefficient vectors in Z[X]/(X^p-1); zero at a primitive pth root
means a constant vector.
"""
from math import comb
from fractions import Fraction

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def cv(a,b):
    return tuple(sum(a[i]*b[(j-i)%len(a)] for i in range(len(a))) for j in range(len(a)))

def poly_mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def check():
    coordinates=floors=resonances=coefficients=0
    for p in [3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61]:
        m=(p-1)//2
        for c in range(p):
            P=[0]*p; Q=[0]*p; P2=[0]*p
            for i in range(1,m+1):
                s=-pow(i,-1,p)%p
                for h in range(p-2*i):
                    P[s*(h-c)%p]+=1
                    P2[s*(h-(p-1-c))%p]+=1
                for h in range(2*i): Q[-s*(h-c)%p]+=1
            assert P[0]==(p-1-c)//2 and P[2]==c//2
            assert all(x+y==m for x,y in zip(Q,P2))
            assert sum(P)==sum(P2)==m*m
            assert Fraction(P[0]+P[2],2)!=Fraction(m*m,p)
            coordinates+=1
        Q=[(-1)**i for i in range(p)]; R=Q[:-1]
        Q2=poly_mul(Q,Q); Q2R=poly_mul(Q2,R)
        assert Q2R[p-1]==p*(p+1)//2-1
        assert Q2R[2*p-1]==-(p-1)*(p-2)//2
        for r in range(1,(p-3)//2+1):
            q=p-1-r; t=Fraction(r+1,q)
            A0=Q2R[r-1]*(-1)**(r-1)
            A1=Q2R[p+r-1]*(-1)**(p+r-1)
            A2=Q2R[2*p+r-1]*(-1)**(2*p+r-1)
            assert A0==r*(r+1)//2
            assert A1==(q*q+4*q*r+3*q+r*r+r)//2
            assert A2==q*(q-1)//2
            assert A0-A1*t+A2*t*t==-Fraction((r+1)*p*p,2*q)
            resonances+=1
        for k in range(p+2,40*p+2):
            J=(k-2)//p
            assert (k-2)//(p*p)<J
            assert k//(p+2)<=J
            if k>=2*p+2: assert (k-2*p)//(p*p)<=J-2
            floors+=1
        for N in [7,11,15,21]:
            den=[(-1)**i*(i+1) for i in range(p*N//2+1)]
            for k in range(p*N//2+1):
                direct=sum(C(N-2,j)*den[k-p*j] for j in range(k//p+1))
                t,r=divmod(k,p)
                formula=(-1)**r*((r+1)*C(N-4,t)-(p-1-r)*C(N-4,t-1))
                assert direct==formula
                coefficients+=1
    print(f'PASS {coordinates} coordinate, {resonances} resonance, {floors} floor, {coefficients} coefficient identities')
if __name__=='__main__': check()
