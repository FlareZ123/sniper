"""Exact local separators for <39,40,47>, dimension 37.
No external libraries. A compact Hensel lift constructs a sparse rational
series with reversed canonical-ideal support; two prime powers suffice.
"""
from math import gcd
D,F=37,389
GEN=(39,40,47)

def semigroup(N):
    S=[True]+[False]*N
    for n in range(1,N+1):
        S[n]=any(n>=a and S[n-a] for a in GEN)
    return S

def eval_jac(z,M):
    u,v,w,a,b,c=z
    P=[[1,0,0]];D=[[[0]*3 for _ in range(3)]]
    for n in range(1,41):
        old=P[-1]; h=old[2]
        P.append([(-w*h)%M,(old[0]-v*h)%M,(old[1]-u*h)%M])
        dn=[]
        for j,dd in enumerate(D[-1]):
            hd=dd[2]; d=[-w*hd,dd[0]-v*hd,dd[1]-u*hd];d[2-j]-=h
            dn.append([k%M for k in d])
        D.append(dn)
    E=[(int(i==0)+a*P[39][i]+b*P[40][i])%M for i in range(3)]+[(int(i==0)+P[7][i]+c*P[39][i])%M for i in range(3)]
    J=[]
    for i in range(3):J.append([(a*D[39][j][i]+b*D[40][j][i])%M for j in range(3)]+[P[39][i],P[40][i],0])
    for i in range(3):J.append([(D[7][j][i]+c*D[39][j][i])%M for j in range(3)]+[0,0,P[39][i]])
    return E,J

def solve2(A,b):
    n=len(A);A=[[(x%2) for x in r]+[y%2] for r,y in zip(A,b)]
    for i in range(n):
        j=next(j for j in range(i,n) if A[j][i]);A[i],A[j]=A[j],A[i]
        for j in range(n):
            if j!=i and A[j][i]:A[j]=[a^b for a,b in zip(A[j],A[i])]
    return [r[-1] for r in A]

def lift2(E):
    z=[0,1,1,1,1,0];v,J=eval_jac(z,2);assert v==[0]*6
    for k in range(1,E):
        h=2**k;v,_=eval_jac(z,2*h);assert all(t%h==0 for t in v)
        z=[a+h*b for a,b in zip(z,solve2(J,[t//h for t in v]))]
    M=2**E;assert eval_jac(z,M)[0]==[0]*6
    return z

def divmonic(P,R,M):
    P=P[:];d=len(R)-1;Q=[0]*(len(P)-d)
    assert R[-1]==1
    for i in range(len(P)-1,d-1,-1):
        a=P[i];Q[i-d]=a
        for j in range(d+1):P[i-d+j]=(P[i-d+j]-a*R[j])%M
    assert not any(P)
    return Q

def mul(P,Q,M):
    R=[0]*(len(P)+len(Q)-1)
    for i,a in enumerate(P):
        for j,b in enumerate(Q):R[i+j]=(R[i+j]+a*b)%M
    return R

def powers(f,N,M):
    d=len(f)-1;assert f[-1]==1
    v=[1]+[0]*(d-1);V=[v]
    for n in range(N):
        v=[((v[i-1] if i else 0)-v[-1]*f[i])%M for i in range(d)];V.append(v)
    return V

def dot(a,b,M):return sum(x*y for x,y in zip(a,b))%M

def local2():
    M=2**(F+1);z=lift2(F+1);u,v,w,a,b,c=z
    R=[w,v,u,1];P=[0]*41;P[0]=1;P[39]=a;P[40]=b
    N=[0]*40;N[0]=N[7]=1;N[39]=c
    Q=divmonic(P,R,M);H=divmonic(N,R,M)
    assert len(Q)==D+1 and len(H)==D and gcd(Q[-1],M)==gcd(Q[0],M)==1
    assert mul(Q,R,M)==P and mul(H,R,M)==N
    # Coefficients of N/P, exact modulo M.
    vv=[]
    for n in range(F+1):
        vv.append(((N[n] if n<len(N) else 0)-(a*vv[n-39] if n>=39 else 0)-(b*vv[n-40] if n>=40 else 0))%M)
    f=[q*pow(Q[-1],-1,M)%M for q in Q];assert f[-1]==1
    # Forward recurrence for w(n)=v(F-n); scale roots by 2.
    fs=[f[i]*2**(D-i)%M for i in range(D+1)]
    ell=[2**i*vv[F-i]%M for i in range(D)]
    V=powers(fs,F+D,M);S=semigroup(F+D)
    assert all(dot(ell,V[n],M)==2**n*vv[F-n]%M for n in range(F+1))
    assert all(not dot(ell,V[n],M) for n in range(F+D+1) if S[n])
    assert dot(ell,V[F],M)==2**F
    return M,z,R,P,N,Q,H,fs,ell

def local79():
    p=79;M=p**(F+1)
    # z0 primitive 39th root modulo p; lift z^39=1 by simple Newton/Hensel.
    z0=next(z for z in range(2,p) if pow(z,39,p)==1 and pow(z,13,p)!=1 and pow(z,3,p)!=1)
    z=z0;h=p
    for _ in range(1,F+1):
        b=(pow(z,39,h*p)-1)//h
        z+=h*((-b)*pow(39*pow(z,38,p),-1,p)%p);h*=p
    assert h==M and pow(z,39,M)==1 and pow(z,13,p)!=1 and pow(z,3,p)!=1
    roots=[p*pow(z,j,M)%M for j in range(D)]
    f=[1]
    for r in roots:f=mul(f,[(-r)%M,1],M)
    S=semigroup(F+D);V=powers(f,F+D,M);cert=[]
    for g in range(1,F):
        if S[g]:continue
        U=sorted({s%39 for s in range(g) if S[s]})
        assert g%39 not in U and len(U)<D
        H=[1]
        for r in U:H=mul(H,[(-pow(z,r,M))%M,1],M)
        # Functional as a sum of evaluations at the roots; use modulus p^(g+1).
        mg=p**(g+1)
        ell=[sum(H[j]*pow(roots[j],i,mg) for j in range(len(H)))%mg for i in range(D)]
        assert all(not dot(ell,V[n],mg) for n in range(F+D+1) if S[n])
        assert dot(ell,V[g],mg)!=0
        cert.append((g,len(U)))
    return M,z0,z,f,cert

def main():
    S=semigroup(F+D);assert not S[F] and all(S[F+1:])
    assert all(S[351:382]) and not S[382]
    M,z,R,P,N,Q,H,f,ell=local2()
    M79,z0,z79,f79,cert=local79()
    assert len(cert)==208
    print('PASS: F=389, 209 gaps; all 209 exact local certificates at dimensions <=37')
    print('max residue width before F:',max(k+1 for _,k in cert),'p79 primitive root',z0)
    print('lift2:',z)
    print('local2 f:',f)
    print('local2 ell:',ell)
    print('CRT modulus bits:',(M*M79).bit_length())
    # Coefficientwise CRT gives a single monic integral polynomial.
    C=[(a+M*((b-a)*pow(M,-1,M79)%M79))%(M*M79) for a,b in zip(f,f79)]
    assert C[-1]==1 and all(c%M==a and c%M79==b for c,a,b in zip(C,f,f79))
    assert C[0]!=0
    return C,M*M79

if __name__=='__main__':main()
