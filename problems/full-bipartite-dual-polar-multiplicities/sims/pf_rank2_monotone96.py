"""Exact scaled-integer complete rectangle certificate; Python 3 standard library."""
from math import isqrt

M = 1 << 16
H = 8 * M**3

def Snum(Q, V):
    return Q*(V*V+V*M+2*M*M)+2*M**3-V*M*M

def Dnum(Q, V):
    return Snum(Q,V)**2-4*V*V*(Q+M)**2*M*M

def exclude(Q,V):
    return (Q-M)*V*V >= 4*V*M*M+8*M**3

def bounds(Q0,Q1,V0,V1):
    s0,s1=Snum(Q0,V0),Snum(Q1,V1)
    D0,D1=Dnum(Q0,V0),Dnum(Q1,V1)
    assert D0>0 and D1>0
    n0,n1=isqrt(D0),isqrt(D1)
    assert n0*n0<=D0<(n0+1)**2 and n1*n1<=D1<(n1+1)**2
    xl,yl,yu=s0+n0,s0-n0-1,min(H,s1-n1)
    d=xl-yu
    cq=2*M*V1*(V1+2*M)
    cv=lambda Q:2*(Q*V1*V1-2*Q*M*M-2*M**3)
    c=max(cq,cv(Q0),cv(Q1))
    return 0<yl<H<xl and 0<=c<d and (H-yl)*(d+c)**2*H**2 < 25*yl*(xl-H)**2*(d-c)**2

def main():
    pending=[(2*M,13*M,M,11*M//2,0)]
    visited=skipped=accepted=maxdepth=0
    while pending:
        q0,q1,v0,v1,depth=pending.pop()
        visited+=1
        if exclude(q0,v0):
            skipped+=1; maxdepth=max(maxdepth,depth); continue
        if bounds(q0,q1,v0,v1):
            accepted+=1; maxdepth=max(maxdepth,depth); continue
        assert depth<13, (q0,q1,v0,v1,depth)
        if q1-q0>=v1-v0:
            assert (q0+q1)%2==0
            m=(q0+q1)//2
            pending.extend([(q0,m,v0,v1,depth+1),(m,q1,v0,v1,depth+1)])
        else:
            assert (v0+v1)%2==0
            m=(v0+v1)//2
            pending.extend([(q0,q1,v0,m,depth+1),(q0,q1,m,v1,depth+1)])
    assert (visited,skipped,accepted,maxdepth)==(205,20,83,13)
    print(f'PASS: {visited} nodes, {skipped} excluded, {accepted} certified, depth {maxdepth}')
if __name__=='__main__':main()
