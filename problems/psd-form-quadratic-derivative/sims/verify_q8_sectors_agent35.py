"""Exact rank-sector and quaternionic minimum identities; Python + SymPy."""
from verify_nonseparating_regular_agent35 import census, mul, act, norm
import sympy as S

def prod(G,A,B):
    k,s=A; h,t=B
    return G.index(mul(G[k],G[h])), s ^ act(G[k],t)

def complex_form(G,H):
    HA=[(k,t) for k,s in sorted(H) for t in (s,s^255)]
    J=next(A for A in HA if prod(G,A,A)==(0,255)
           and all(prod(G,A,B)==prod(G,B,A) for B in HA)
           and all(G[A[0]][i]==(i^1) for i in range(8)))
    sig=[(-1)**((J[1]>>(2*i+1))&1) for i in range(4)]
    reps={}
    for k,s in sorted(H):
        p=G[k]; perm=tuple(p[2*i]//2 for i in range(4))
        ph=tuple((-1)**((s>>p[2*i])&1) * (S.I*sig[perm[i]] if p[2*i]%2 else 1) for i in range(4))
        reps.setdefault(perm,(k,s,ph))
    return J,sig,reps

MATCH=[[(0,1),(2,3)],[(0,2),(1,3)],[(0,3),(1,2)]]
L=[S.Matrix([[0,-1,0,0],[1,0,0,0],[0,0,0,-1],[0,0,1,0]]),
   S.Matrix([[0,0,-1,0],[0,0,0,1],[1,0,0,0],[0,-1,0,0]]),
   S.Matrix([[0,0,0,-1],[0,0,-1,0],[0,1,0,0],[1,0,0,0]])]

def check():
    cases=census(); a,b,c,d=S.symbols('a b c d',real=True)
    U=a+S.I*b; V=c+S.I*d
    N=a*a+b*b+c*c+d*d; D=a*a+b*b-c*c-d*d
    Bp=a*a-b*b+c*c-d*d; Bm=a*a-b*b-c*c+d*d
    A=(a-b-c-d)*(a-b+c+d)*(a+b-c+d)*(a+b+c-d)
    A2=(a-b-c+d)*(a-b+c-d)*(a+b-c-d)*(a+b+c+d)
    T=((a-c)**2+(b-d)**2)*((a+c)**2+(b+d)**2)
    W=((a-d)**2+(b+c)**2)*((a+d)**2+(b-c)**2)
    E=((a-b)**2+(c+d)**2)*((a+b)**2+(c-d)**2)
    E2=((a-b)**2+(c-d)**2)*((a+b)**2+(c+d)**2)
    expected={31:[D**2,E,D**2,E2,D**2,E],
              32:[N**2,A,T,Bp**2,W,Bm**2],
              33:[W,Bm**2,N**2,A2,T,Bp**2],
              34:[T,Bp**2,W,Bm**2,N**2,A]}
    for k in (31,32,33,34,35):
        G,H=cases[k][-2:];J,sig,R=complex_form(G,H)
        sq=[]
        for p,(_,_,ph) in R.items():
            M=S.zeros(4)
            for i,j in enumerate(p):M[j,i]=ph[i]**2
            sq.append(M)
        assert sq==[S.eye(4)]+L
        if k==35:continue
        mask=40 if k in (32,33) else 0
        assert {norm(p,s^mask^act(G[p],mask)) for p,s in H}<=cases[35][-1]
        D0={(p,s) for p,s in H if p==0}
        assert len(D0)==4 and all(sum((s>>(2*i))&1 for i in range(4))%2==0 for p,s in D0)
        n=0
        for edges in MATCH:
            for hol in (True,False):
                cols=[]
                for p,(_,_,ph) in R.items():
                    vals=[0,0]
                    for i,(l,r) in enumerate(edges):
                        j=edges.index(tuple(sorted((p[l],p[r]))))
                        v=(U,V)[i]*ph[l]*(ph[r] if hol else S.conjugate(ph[r]))
                        vals[j]=S.conjugate(v) if not hol and p[l]>p[r] else v
                    cols.append([t for v in vals for t in (S.re(v),S.im(v))])
                det=S.expand(S.Matrix.hstack(*map(S.Matrix,cols)).det())
                want=S.expand(expected[k][n]);assert det==want or det==-want,(k,n,det,want)
                n+=1
    assert all(M.T==-M and M*M==-S.eye(4) for M in L)
    assert L[0]*L[1]==L[2] and L[1]*L[0]==-L[2]
    a,b,c,d,e,f=S.symbols('a b c d e f')
    assert S.expand(S.Matrix([[-a,-b,-c],[a,e,-d],[-f,b,d]]).det()+a*b*c+a*d*e+b*d*f+c*e*f)==0
    u=S.Matrix(S.symbols('u0:4'));v=S.Matrix(S.symbols('v0:4'))
    R=[S.Matrix([[0,-1,0,0],[1,0,0,0],[0,0,0,1],[0,0,-1,0]]),
       S.Matrix([[0,0,-1,0],[0,0,0,-1],[1,0,0,0],[0,1,0,0]]),
       S.Matrix([[0,0,0,-1],[0,0,1,0],[0,-1,0,0],[1,0,0,0]])]
    assert all(A*B==B*A for A in L for B in R)
    h=[u.dot(u)-v.dot(v),2*u.dot(v)]+[2*u.dot(B*v) for B in R]
    assert S.expand(sum(t*t for t in h)-(u.dot(u)+v.dot(v))**2)==0
    print('PASS: 24 exact rank determinants, 5 quaternionic actions, subgroup inclusion, Jacobian and Hopf identities')

if __name__=='__main__':check()
