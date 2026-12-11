#!/usr/bin/env python3
"""Universal integer polynomial certificates for rank-three + projective geometry."""
from sympy.polys.rings import ring
from sympy import ZZ
R,q0,X,Y,N,a,d,g=ring('q0,X,Y,N,a,d,g',ZZ)
q=q0+2
def negative_part(P,var):
    i=R.gens.index(var);ans=R.zero
    for m,c in P.items():
        if c<0 and m[i]:
            assert m[i]==1,(m,c)
            mm=list(m);mm[i]=0;ans[tuple(mm)]=-c
    return ans
def test(name,x,y,n,A,B,J,e,early):
    p=q*x+1;pp=q*p+1;m=q*y+1;mm=q*m+1;mmm=q*mm+1
    if early:
        T=n+B-A
        M=q*y*m*mm + A*q*p*m*mm + T*x*q*p*mm + x*(x-1)*p
        L=q**3*m*mm*mmm + A*x*q**3*mm*mmm+(T-d)*x*(x-1)*q**2*mmm+x*(x-1)*(x-q-1)
        RR=y*(y-1)*m+(A+e)*y*q*pp*m+(T+d-e)*q*p*pp+x*q*p*pp
    else:
        M=q*y*m*mm + B*q*p*m*mm + n*x*q*p*mm + x*(x-1)*p
        L=q**3*m*mm*mmm + (B-d)*x*q**3*mm*mmm+n*x*(x-1)*q**2*mmm+x*(x-1)*(x-q-1)
        RR=y*(y-1)*m+(B+d)*y*q*pp*m+n*q*p*pp+x*q*p*pp
    F=q**2*mmm*pp*M*M-p*mm*L*RR
    Qg=negative_part(F,g);S=2*F-(n*(n-3)-2*J*d-2*g)*Qg
    assert all(c>=0 for c in Qg.values())
    assert all(c>=0 for c in S.values()),name
    print(name,'raw',len(F),'Qg',len(Qg),'S',len(S),flush=True)
if __name__=='__main__':
    for J,x in [(1,R.one),(2,q+1),(3,q*q+q+1+X)]:
        for e in [0,1]:
            n=N+a+3;A=n+a;B=n+J*d+g
            test(f'early {J} {e}',x,x+Y,n,A,B,J,e,True)
    for J in [1,2,3]:
        for yi,y in [(0,R.zero),(1,R.one),(2,q+1+Y)]:
            if yi>J:continue
            if J==1:x=R.one
            elif J==2:x=q+1;y=q+1 if yi==2 else y
            else:x=q*q+q+1+X if yi<2 else y+X
            n=N+3;B=n+J*d+g
            test(f'late {J} {yi}',x,y,n,n,B,J,0,False)
    print('PASS all fourteen universal inequalities')
