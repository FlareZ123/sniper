#!/usr/bin/env python3
"""Additional exact k=1 branch constraints, arbitrary r (unique r=3 candidate)."""
from early_branch_agent26 import *
def moment_trace_zero(n,B,u,Z,K,degree):
    X=Z-B;w=K-Z*Z
    J=((0,n,0,0),(1,B,u,0),(0,1,X,w),(0,0,1,-Z))
    row=[1,0,0,0]
    for _ in range(degree):row=[sum(row[k]*J[k][j] for k in range(4)) for j in range(4)]
    return row[0]

def integral(x):return F(x).denominator==1

def higher(x,y):
    C,m=moments(x,y,degree=10);n,p,q,c3,c4,c5,c6,c7,c8=C
    if not p:return 'late'
    if n<10:return 'small'
    status=arithmetic(C,1)
    if status!='possible':return status
    delta=(4*n+82)*p-2*c3
    Lnum=-6*q+3*n*n+265*n+15666
    Mnum=-6*q+3*n*n+385*n+6016
    if (Lnum-450)*delta%10800:return 'factorial5'
    if 4*p*delta*(Mnum-840)%302400:return 'factorial8'
    L=F(Lnum,90);M=F(4*p*Mnum,15)
    if not (c5+L*delta)**2<=q*(c8+M*delta):return 'gram5'
    if len(y)<3:return 'two-corner'
    B=F(m[3],n);u=F(m[4],n)-n-B*B
    Z=(F(m[5],n)-B**3-B*u-2*B*n)/u
    K=(F(m[6],n)-B**4-2*B*B*u-3*B*B*n-u*u-2*u*n-n*n)/u
    Zp=2*B*(3*n+83-B*B-u)/u-Z
    wp=K-Zp*Zp
    if wp<=0:return 'beta3'
    m7p=m[7]+(6*L+10+4*n)*delta
    m8p=m[8]+120*p*delta
    tp=(m7p-moment_trace_zero(n,B,u,Zp,K,7))/(n*u*wp)
    beta4p=(m8p-moment_trace_zero(n,B,u,Zp,K,8))/(n*u*wp)-tp*tp
    if len(y)>3:return 'beta4' if beta4p<=0 else 'possible'
    if not integral(tp):return 'trace-integrality'
    if beta4p:return 'rank3-m8'
    P,Q=poly4(n,B,u,Zp,K,tp)
    xx=integer_roots(Q,n);yy=integer_roots(P,n)
    if xx is None or yy is None or not all(xx[i]<yy[i]<xx[i+1] for i in range(3)):
        return 'integer-interlacing'
    return ('survivor',xx,yy)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=64);args=ap.parse_args()
    ctr=Counter()
    for x,y in three_corners(args.max_n):
        z=higher(x,y);ctr[str(z)]+=1
        if isinstance(z,tuple):print(x,y,z,flush=True)
    print(dict(ctr),sum(ctr.values()))
