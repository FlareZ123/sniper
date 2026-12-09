#!/usr/bin/env python3
"""Exact rational block-norm diagnostics; not a positivity test."""
import sympy as S

def poly(*terms):
    u = [0]*(1+max(i for i,a in terms))
    for i,a in terms: u[i]+=a
    return u

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    return c

def sections(L,u):
    D=len(u)-1; H=D//(L-1)
    return [S.ImmutableMatrix(H+1,H+1,
                lambda i,j: u[L*i+d-j] if 0<=L*i+d-j<=D else 0)
            for d in range(L)]

def restricted(L,u):
    A=sections(L,u); dim=A[0].rows
    basis=[S.eye(dim)[:,0]]; i=0
    while i<len(basis):
        for a in A:
            v=a*basis[i]
            if S.Matrix.hstack(*basis,v).rank()>len(basis): basis.append(v)
        i+=1
    B=S.Matrix.hstack(*basis); rows=list(B.T.rref()[1]); X=B[rows,:]; inv=X.inv()
    M=[S.ImmutableMatrix((a*B)[rows,:]*inv) for a in A]
    for a,m in zip(A,M): assert a*B==B*inv*m*X
    return M,len(basis)

def norm1(m):
    return max(sum(abs(m[i,j]) for i in range(m.rows)) for j in range(m.cols))

def block_certificate(L,u,limit=8,cap=200000):
    M,d=restricted(L,u); c=sum(u); states={S.ImmutableMatrix(S.eye(d))}
    for k in range(1,limit+1):
        states={a*b for a in M for b in states}
        if len(states)>cap: raise RuntimeError('enumeration cap; not a verdict')
        n=max(map(norm1,states))
        if n<c**k: return d,k,len(states),str(n),str(n/S.Integer(c)**k)
    raise RuntimeError('no certificate within depth limit; not a verdict')

def coeff_prefix(L,u,N):
    b=[1]+[0]*N
    for n in range(1,N+1):
        b[n]=sum(u[i]*b[(n-i)//L] for i in range(min(n,len(u)-1)+1) if (n-i)%L==0)
    return b

def main():
    L=5; w=poly((0,1),(1,1)); x=poly((0,1),(1,-1),(2,1))
    plus=mul(w,poly((0,1),(L,-1),(2*L,1)))
    minus=mul(x,poly((0,1),(L,1)))
    e=6**2; c5=mul(poly((0,1),(6,1)),poly((0,1),(e,-1),(2*e,1)))
    extra=poly((e-6+1,1),(e+1,1),(e+6+1,1))
    for i,v in enumerate(extra): c5[i]+=v
    z=S.Symbol('z'); Q=(1-z)**2*S.cyclotomic_poly(3,z)*S.cyclotomic_poly(5,z)*S.cyclotomic_poly(7,z)
    ur,rem=S.div(Q.subs(z,z**2),Q,z); assert rem==0
    rational=[int(S.expand(ur).coeff(z,i)) for i in range(S.degree(ur,z)+1)]
    cases=[('positive digits',3,[1,1]),('signed positive product',L,plus),
           ('signed negative product',L,minus),('dense signed positive product',L,mul(plus,[1]*L)),
           ('rational B=1/(1-z)',3,[1]*3),('dense full-observable',2,[1,3]),
           ('sparse binary c5',6,c5),('eventual-only rational',2,rational)]
    for label,l,u in cases:
        b=coeff_prefix(l,u,5000)
        if label=='signed negative product': assert b[1]==-1
        elif label=='eventual-only rational': assert b[1]==-1 and min(b[1000:])>=0
        else: assert min(b)>=0
        print(label,'L',l,'D',len(u)-1,'c',sum(u),'certificate',block_certificate(l,u),flush=True)
if __name__=='__main__': main()
