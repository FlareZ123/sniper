"""Exact b=6 closure at n=36,38; standard library only."""
from fractions import Fraction as Q
from math import ceil
from intersection_spectrum_agent23 import C,H
from asymmetric_six_certificate import ref,verify_q2
from interleaved_agent1 import dense

# Old one-reference method; these are new exact allocation witnesses.
REF={
36:((1,1,4,4),(1,2,4,1),(2,2,3,2),(2,3,3,2),(1,5,7,0),(1,6,6,0)),
38:((1,1,4,4),(1,2,4,1),(2,2,3,2),(2,3,3,2),(1,5,7,0),(1,6,7,0),(1,7,6,0))
}
def saving_bound(n,d,k):
    A=(n-1)//2;p=n-d-1
    assert 1<=k<=A-d
    f1=Q(1,d)+Q(d-1,d)*H(p-1,k,max(d,A-d)-1)
    f2=max(Q(d-h,d)*H(p-1,k,d-h) for h in range(2,d+1))
    # m singleton traces, distributed across d reference-neighbor groups.
    # Each group with >=3 vertices permits floor(m_x/2) disjoint repair pairs.
    z,m=max((d+k+Q(p-k,p)*(m*f1+(p-m)*f2)-
             H(p,k,3)*Q(max(0,ceil(Q(m-2*d,2))),d),m)
             for m in range(p+1))
    return z,m

def prof_cost(n,d,g,h,j,v):
    p=n-d-1;r,s,x,y=v;k=r+s if g==0 else x+y;m=d if g==0 else p
    if k==m:return Q(1)
    T=d-(g==0);X=p-(g!=0)
    R=H(T,r,h)*H(X,x,j);B=H(T,s,h)*H(X,y,j)
    Z=H(T,r+s,h)*H(X,x+y,j)
    return Q(k,m)+Q(m-k,m)*(R+B-Z)

def mixture36():
    n,d,A=36,9,17;p=n-d-1
    theta=Q(-29,5000)
    W=((Q(777,1000),(2,2,5,5)),(Q(223,1000),(8,1,0,6)))
    assert sum(w for w,_ in W)==1
    for w,(r,s,x,y) in W:
        assert w>0 and r>0 and s>0 and r+s<=d and x+y<=p
    def prof(g):
        return [(h,j) for h in range(1,d-(g==0)+1)
                for j in range(max(0,max(d,A-d if h==1 else 0)-h-int(g==0)),p-(g==1)+1)]
    T=max(sum(w*prof_cost(n,d,0,h,j,v) for w,v in W)+theta*j for h,j in prof(0))
    X=max(sum(w*prof_cost(n,d,1,h,j,v) for w,v in W)-theta*h for h,j in prof(1))
    return d*T+p*X

def verify():
    for n in (36,38):
        A=(n-1)//2
        verify_q2(n) # inherited min-pair 0 or >=2 certificate
        for d in range(10,n):
            assert dense(n,0,0,d,A)
        for d,v in enumerate(REF[n],2):
            assert ref(n,d,A,v)<A+1
    z,m=saving_bound(36,8,6)
    assert (z,m)==(Q(42247219,2368080),16) and z<18
    print("36 d8",z,"worst singleton count",m)
    z,m=saving_bound(38,9,6)
    assert (z,m)==(Q(2297866,121095),28) and z<19
    print("38 d9",z,"worst singleton count",m)
    z=mixture36()
    assert z==Q(404864809,22496760) and z<18
    print("36 d9",z)
    print("PASS b=6 n=36,38; combined with residual-witness certificate, cutoff 36")
if __name__=="__main__":verify()
