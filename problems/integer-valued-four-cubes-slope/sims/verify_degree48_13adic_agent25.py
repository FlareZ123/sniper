#!/usr/bin/env python3
"""Reproducible finite 3-adic lift for one degree-48 four-cubes residue branch.

This verifies a local congruence solution, not an integer-valued polynomial
counterexample and not an exact Z_3 solution. It checks the three exact
coefficient equations modulo successively higher powers of 3.
"""
from random import Random

A0=((1,0,2),(1,1,0),(1,1,0),(1,1,1))
B0=((1,1,1),(0,0,1),(0,0,2),(2,1,2))
C0=((0,1,1),(0,0,0),(0,1,2),(1,0,0))
X1=[1,2,0,1,1,1,2,1,2,2,1,1,2,1,0,2,1,2,1,1,2,1,2,0,2,2,0,1,1,1,2,1,1,0,1,0]
EXPECTED_A=((174736621345,148088770008,12969090857),(94548911251,211318348090,1367850054),(21835680595,103819405891,44233963440),(90163497616,154337253772,57402309073))
EXPECTED_B=((226660572376,236732654812,162557563870),(124188442512,162600960513,76924799593),(170345045217,163408288332,145586218949),(197298043736,253026885940,225348578237))
EXPECTED_C=((3055138557,181174081165,269108500888),(46189921278,31669116393,65895398364),(6691216425,54319913779,181990404860),(190614911266,8090282586,48024027828))

def padd(*ps,mod):
    n=max((len(p) for p in ps),default=0)
    return tuple(sum(p[i] if i<len(p) else 0 for p in ps)%mod for i in range(n))
def pmul(a,b,mod):
    if not a or not b:return ()
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return tuple(x%mod for x in z)
def pshift(a,k,mod):return (0,)*k+tuple(x%mod for x in a)
def pad9(p):return tuple((list(p)+[0]*9)[:9])

def equations(A,B,C,mod):
    def S(*ps):return pad9(padd(*ps,mod=mod))
    def M(a,b):return pmul(a,b,mod)
    def Sh(a,k):return pshift(a,k,mod)
    E0=S(*(M(M(A[i],A[i]),A[i]) for i in range(4)),
         Sh(tuple(3*x for x in S(*(M(M(B[i],B[i]),B[i]) for i in range(4)))),2),
         Sh(tuple(9*x for x in S(*(M(M(C[i],C[i]),C[i]) for i in range(4)))),1),
         Sh(tuple(18*x for x in S(*(M(M(A[i],B[i]),C[i]) for i in range(4)))),1))
    E1=S(S(*(M(M(A[i],A[i]),C[i]) for i in range(4))),
         Sh(S(*(M(A[i],M(B[i],B[i])) for i in range(4))),1),
         Sh(tuple(3*x for x in S(*(M(B[i],M(C[i],C[i])) for i in range(4)))),1))
    E2=S(S(*(M(M(A[i],A[i]),B[i]) for i in range(4))),
         tuple(3*x for x in S(*(M(A[i],M(C[i],C[i])) for i in range(4)))),
         Sh(tuple(3*x for x in S(*(M(M(B[i],B[i]),C[i]) for i in range(4)))),1))
    E0=list(E0);E0[0]=(E0[0]-4)%mod
    E1=list(E1);E1[0]=(E1[0]-1)%mod
    return tuple(E0),tuple(E1),E2

def jacobian(A,B,C):
    cols=[]
    for cls in range(3):
        for i in range(4):
            for j in range(3):
                aa=[(),(),(),()];bb=[(),(),(),()];cc=[(),(),(),()]
                e=tuple(1 if k==j else 0 for k in range(3))
                (aa if cls==0 else bb if cls==1 else cc)[i]=e
                e0=padd(*(pmul(pmul(A[k],A[k],3),aa[k],3) for k in range(4)),mod=3)
                e1t=[];e2t=[]
                for k in range(4):
                    e1t += [pmul(pmul((2,),A[k],3),pmul(aa[k],C[k],3),3),
                            pmul(pmul(A[k],A[k],3),cc[k],3),
                            pshift(pmul(aa[k],pmul(B[k],B[k],3),3),1,3),
                            pshift(pmul((2,),pmul(pmul(A[k],B[k],3),bb[k],3),3),1,3)]
                    e2t += [pmul((2,),pmul(pmul(A[k],aa[k],3),B[k],3),3),
                            pmul(pmul(A[k],A[k],3),bb[k],3)]
                e1=padd(*e1t,mod=3);e2=padd(*e2t,mod=3)
                col=[0]*25
                for d in range(9):col[d]=e0[d] if d<len(e0) else 0
                for d in range(8):col[9+d]=e1[d] if d<len(e1) else 0
                for d in range(8):col[17+d]=e2[d] if d<len(e2) else 0
                cols.append(col)
    return [[cols[c][r]%3 for c in range(36)] for r in range(25)]

def solve(J,rhs,free_values=None):
    a=[[x%3 for x in J[i]]+[rhs[i]%3] for i in range(25)]
    piv=[];row=0
    for col in range(36):
        p=next((i for i in range(row,25) if a[i][col]),None)
        if p is None:continue
        a[row],a[p]=a[p],a[row]
        inv=1 if a[row][col]==1 else 2
        a[row]=[x*inv%3 for x in a[row]]
        for i in range(25):
            if i!=row and a[i][col]:
                q=a[i][col];a[i]=[(x-q*y)%3 for x,y in zip(a[i],a[row])]
        piv.append(col);row+=1
        if row==25:break
    free=[c for c in range(36) if c not in piv]
    if any(all(line[c]==0 for c in range(36)) and line[36] for line in a):
        return None,free
    vals=[0]*len(free) if free_values is None else free_values
    x=[0]*36
    for c,v in zip(free,vals):x[c]=v%3
    for i,c in enumerate(piv):x[c]=(a[i][36]-sum(a[i][f]*x[f] for f in free))%3
    return x,free

def update(A,B,C,x,scale):
    return ([tuple(A[i][j]+scale*x[i*3+j] for j in range(3)) for i in range(4)],
            [tuple(B[i][j]+scale*x[12+i*3+j] for j in range(3)) for i in range(4)],
            [tuple(C[i][j]+scale*x[24+i*3+j] for j in range(3)) for i in range(4)])

def lift_rhs(A,B,C,k):
    m0,m1=3**(k+2),3**(k+1)
    E0=equations(A,B,C,m0)[0];E1=equations(A,B,C,m1)[1];E2=equations(A,B,C,m1)[2]
    rhs=[]
    for v in E0:
        if v%(m0//3):return None
        rhs.append((-v//(m0//3))%3)
    for E in (E1,E2):
        for v in E[:8]:
            if v%(m1//3):return None
            rhs.append((-v//(m1//3))%3)
    return rhs

def main():
    assert tuple(sum(A0[i][j] for i in range(4))%3 for j in range(3))==(1,0,0)
    assert B0[2]==tuple((-x)%3 for x in B0[1]) and B0[1][2]==1
    F0,F1,F2=equations(A0,B0,C0,27)
    assert all(v%9==0 for v in F0)
    assert all(v%3==0 for v in F1[:8]) and all(v%3==0 for v in F2[:8])
    def imul(a,b):
        z=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):z[i+j]+=x*y
        return z
    def icube(p):return imul(imul(p,p),p)
    b5=sum(icube(p)[5] if len(icube(p))>5 else 0 for p in B0)
    h0=sum((1+2*A0[i][2]*B0[i][2])*C0[i][2] for i in range(4))%3
    h2=sum(B0[i][2]**2*C0[i][2] for i in range(4))%3
    assert b5==15 and h0==(-b5//3)%3 and h2==0
    J=jacobian(A0,B0,C0);_,free=solve(J,[0]*25)
    assert len(free)==14
    A,B,C=update(A0,B0,C0,X1,3)
    rhs=lift_rhs(A,B,C,2)
    assert rhs is not None and solve(J,rhs)[0] is not None
    rng=Random(20261215);max_digit=24
    for k in range(2,max_digit):
        rhs=lift_rhs(A,B,C,k);assert rhs is not None
        particular,free=solve(J,rhs);assert particular is not None
        for trial in range(10000):
            vals=[rng.randrange(3) for _ in free]
            correction,_=solve(J,rhs,vals)
            AA,BB,CC=update(A,B,C,correction,3**k)
            nr=lift_rhs(AA,BB,CC,k+1)
            if nr is not None and solve(J,nr)[0] is not None:
                A,B,C=AA,BB,CC;break
        else:raise AssertionError(f"no extension at digit {k}")
    rhs=lift_rhs(A,B,C,max_digit)
    assert rhs is not None and solve(J,rhs)[0] is not None
    assert tuple(A)==EXPECTED_A and tuple(B)==EXPECTED_B and tuple(C)==EXPECTED_C
    print(f"PASS: exact coefficient equations compatible through modulus 3^{max_digit}; next digit liftable")
    print("Finite local evidence only; not an exact Z_3 lift or a global polynomial solution.")

if __name__=="__main__":main()
