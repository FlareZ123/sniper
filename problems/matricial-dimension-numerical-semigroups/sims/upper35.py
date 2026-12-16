#!/usr/bin/env python3
"""Independent exact upper witness: Newton doubling and two maximal gaps."""
from math import gcd
from hashlib import sha256

# Dual-number monic quotient recurrence; all derivatives are exact mod M.
def equations(x,M):
    u,v,w,a,b,c=x
    V=[(t,[int(i==j) for i in range(6)]) for j,t in enumerate(x)]
    def const(t):return t%M,[0]*6
    def add(A,B):return (A[0]+B[0])%M,[(x+y)%M for x,y in zip(A[1],B[1])]
    def neg(A):return (-A[0])%M,[(-x)%M for x in A[1]]
    def mul(A,B):return A[0]*B[0]%M,[(A[0]*y+B[0]*x)%M for x,y in zip(A[1],B[1])]
    r=[const(1),const(0),const(0)];powers=[r]
    for i in range(40):
        r=[neg(mul(V[2],r[2])),add(r[0],neg(mul(V[1],r[2]))),add(r[1],neg(mul(V[0],r[2])))];powers.append(r)
    E=[]
    for j in range(3):E.append(add(add(powers[0][j],mul(V[3],powers[39][j])),mul(V[4],powers[40][j])))
    for j in range(3):E.append(add(add(powers[0][j],powers[7][j]),mul(V[5],powers[39][j])))
    return [t[0] for t in E],[t[1] for t in E]

def solve(A,b,M):
    A=[[x%M for x in row]+[y%M] for row,y in zip(A,b)]
    for i in range(len(b)):
        k=next(k for k in range(i,len(b)) if A[k][i]%2)
        A[i],A[k]=A[k],A[i]
        v=pow(A[i][i],-1,M);A[i]=[x*v%M for x in A[i]]
        for k in range(len(b)):
            if k!=i:
                v=A[k][i];A[k]=[(x-v*y)%M for x,y in zip(A[k],A[i])]
    return [row[-1] for row in A]

def divmonic(f,r,M):
    f=[t%M for t in f];q=[0]*(len(f)-len(r)+1)
    for j in range(len(q)-1,-1,-1):
        q[j]=f[j+len(r)-1]
        for i,t in enumerate(r):f[j+i]=(f[j+i]-t*q[j])%M
    assert not any(f)
    return q

def mul(f,g,M):
    out=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g):out[i+j]=(out[i+j]+a*b)%M
    return out

def sparse_series(numer,denom,F,M):
    v=[];supp=[(i,x) for i,x in enumerate(denom) if i and x]
    for n in range(F+1):
        v.append(((numer[n] if n<len(numer) else 0)-sum(q*v[n-i] for i,q in supp if n>=i))*pow(denom[0],-1,M)%M)
    return v

def check_local(f,v,F,p,S,M):
    d=len(f)-1;assert f[-1]==1 and len(v)==F+1
    # Verify the reversed denominator recurrence and scaled sequence explicitly.
    z=[pow(p,n,M)*v[F-n]%M for n in range(F+1)]
    assert z[F]!=0
    assert all(z[n]==0 for n in S if n<=F)
    assert all(sum(f[i]*z[n+i] for i in range(d+1))%M==0 for n in range(F+1-d))
    # All later scaled coefficients vanish, since p^(F+1)=0.
    # Crossing the endpoint, every recurrence term has factor p^(n+d),
    # so terms vanish even if w beyond F was not specified.
    for n in range(F+1,F+d+1):z.append(0)
    assert all(sum(f[i]*z[n+i] for i in range(d+1))%M==0 for n in range(F+1-d,F+1)) # exact crossing recurrence
    r=[1]+[0]*(d-1)
    for n in range(F+d+1):
        assert sum(a*b for a,b in zip(r,z[:d]))%M==z[n]
        c=r[-1];r=[(-c*f[0])%M]+[(r[i-1]-c*f[i])%M for i in range(1,d)]
    return z

def main():
    S={39*i+40*j+47*k for i in range(12) for j in range(12) for k in range(10)}
    assert [g for g in range(1,390) if g not in S and all(g+s in S for s in (39,40,47))]==[382,389]
    assert all(n in S for n in range(390,429)) and 389 not in S
    x=[0,1,1,1,1,0];E,J=equations(x,2);assert not any(E)
    assert J==[[1,1,0,0,1,0],[0,1,1,1,1,0],[1,1,1,1,1,0],[0,0,1,0,0,0],[0,1,0,0,0,1],[1,0,0,0,0,1]]
    # Newton doubling: with precision k, solve exact Jacobian at mod2^min(2k,390).
    k=1;steps=[]
    while k<390:
        n=min(2*k,390);M=1<<n
        E,J=equations(x,M);assert all(t%(1<<k)==0 for t in E)
        delta=solve(J,[(-t)%M for t in E],M);assert all(t%(1<<k)==0 for t in delta)
        x=[(t+d)%M for t,d in zip(x,delta)];assert not any(equations(x,M)[0]);k=n;steps.append(k)
    print('Hensel precisions',steps)
    u,v,w,a,b,c=x;M=1<<390;R=[w,v,u,1];P=[1]+[0]*38+[a,b];N=[1]+[0]*6+[1]+[0]*31+[c]
    Q=divmonic(P,R,M);H=divmonic(N,R,M);assert mul(Q,R,M)==P and mul(H,R,M)==N
    assert len(Q)==38 and len(H)==37 and Q[0]%2 and Q[-1]%2
    V=sparse_series(N,P,389,M);assert V==sparse_series(H,Q,389,M)
    f2=[pow(2,37-i,M)*q*pow(Q[-1],-1,M)%M for i,q in enumerate(Q)]
    z2=check_local(f2,V,389,2,S,M);print('F389 verified, value',z2[389])
    M3=3**383;Q3=[int(i%8==0) for i in range(33)];V3=[1 if j%40==0 else -1 if j%40==32 else 0 for j in range(383)]
    f3=[pow(3,32-i,M3)*q%M3 for i,q in enumerate(Q3)]
    z3=check_local(f3,V3,382,3,S,M3);print('F382 verified, value',z3[382])
    f3=[0]*5+f3;B=M*M3
    f=[(a+M*((b-a)*pow(M,-1,M3)%M3))%B for a,b in zip(f2,f3)]
    assert f[-1]==1 and [x%M for x in f]==f2 and [x%M3 for x in f]==f3
    print('CRT monic degree37, modulus bits',B.bit_length(), 'coefficient digest',sha256(','.join(map(str,f)).encode()).hexdigest())
    # For padded polynomial, the same functional is pulled back from degree32.
    print('ALL PASS')
if __name__=='__main__':main()
