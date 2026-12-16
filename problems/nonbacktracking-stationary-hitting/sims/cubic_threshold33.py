"""Independent exact per-row arithmetic check for the N=12100 threshold.
The graph inequalities reducing the problem to these rows are in the manuscript.
"""
from fractions import Fraction as Q
B=4600; N=12100; z=14
beta=Q(25,3024); delta=4*beta

def local(u):return Q(0) if u==0 else Q(71,1260) if u==3 else Q(13,63) if u==4 else Q(907,6300) if u==5 else Q(u,75)
def mass_h(b):
    return max(((b-4*q)//6).bit_length()+(min(q,1) if (b-4*q)//6 else q) for q in range(3) if 4*q<=b)
def base(b,R,h):
    p=max(Q(0),2*z-Q(5)-beta*b+Q(b,16*N))
    M=Q(N,N-R)*p+Q(1,3)
    C=Q(b,16)+Q(10*b,9)+31+2*R*M+2*(R+5)*h
    S=Q(6*R,N-R)
    return C,S
rows=[]
for b in range(3,B+1):
    C,S=base(b,8,2)
    G=local(b)
    t=2*min(b-1,24)*b
    assert C+t<N*G and S<G
    rows.append(((C+t)/(N*G),'contract',b,0))
    if b<4:continue
    C,S=base(b,b,mass_h(b));D=2*min(b-1,24)
    if b>=20:
        G=beta*(b-8)
        assert D<=N*(Q(1,75)-beta)
        assert C<N*G and S<G
        rows.append((C/(N*G),'regular big',b,0))
    else:
        for d in range(b//4+1):
            u=b-4*d
            if u in (1,2) or (u==0 and d<3):continue
            G=delta*(d-d%3) if u==0 else local(u)+delta*max(0,d-2)
            assert C+D*u<N*G and S<G, (b,d,u)
            rows.append(((C+D*u)/(N*G),'regular small',b,u))
print('PASS',len(rows),'max',max(rows),'float',float(max(rows)[0]))
