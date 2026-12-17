"""Exact rational diagnostics for sharp asymptotic step-two AP boundary."""
from fractions import Fraction as F
from random import Random
from itertools import product
from mixed_gap_boundary_agent126 import center, mix, dot, chains, prob


def J(M,k):
    return tuple(tuple(reversed(M[(j+k)%(2*k)])) for j in range(2*k))


def verify(a,R,S,rng):
    k=len(R); B=[2*x for x in R]+[2*x+1 for x in S]; A=list(range(0,2*a,2)); Tset={x+y for x in A for y in B}
    assert len(Tset)==2*a*k
    h=[s-r+1 for r,s in zip(R,S)]; z=[2*x-1 for x in h]; h += [1-x for x in h]
    X=[2*u+1 for u in range(a-1) if all(0<=u+t<a for t in h)]
    E=[{j for j in range(k-1) if L[j+1]-L[j]==a} for L in (R,S)]
    Y=[(2*(L[j]+t)+p,p,j) for p,L in enumerate((R,S)) for j in E[p] for t in range(1,a)]
    if not X or not Y:return 0
    Ms=[center([[int(r+b in {x+v for v in B}) for r in A] for b in B]) for x in X]
    Ns=[center([[int(r+b in {y+v for v in A}) for r in A] for b in B]) for y,_,_ in Y]
    blocks=chains(k,E[0]&E[1]); M3=sum(len(c)**3 for c in blocks)
    C2=F(k*(k*k-1),3)
    assert C2<=F(2*(k-1)*(k*k-1),3)
    # Exact signed-prefix scalar Gram identity.
    cuts=[]; j=0
    for c,d in zip(blocks,blocks[1:]):
        j+=len(c);cuts.append((j,F(len(c)+len(d),2)))
    gram=sum(w*v*(min(j,l)-F(j*l,k)) for j,w in cuts for l,v in cuts)
    assert gram==F(k**3-M3,12)
    T=sum(F(sum(z[j] for j in c)**2,len(c)) for e in E for c in chains(k,e))
    assert T==2 or T>=F(8,3)
    Bn=sorted(b-min(B) for b in B)
    assert (T==2)==(Bn==[t*(2*a+1)+s for t in range(k) for s in (0,1)])
    if k==4 and T>2:assert T>=F(9,4)
    Fa2=F(a*(a*a-1),12); r2=T/(4*Fa2); h2=F(6*(a-1),a*(a+1)); eta=F(1,a-1)
    for _ in range(3):
        p=prob(rng,len(X)); q=prob(rng,len(Y)); U=mix(Ms,p); V=mix(Ns,q)
        Ur=mix(Ms,[p[X.index(2*(a-1)-x)] for x in X]); assert Ur==J(U,k)
        D=sum(px*qy for x,px in zip(X,p) for (y,_,_),qy in zip(Y,q) if x+y not in Tset)
        assert D==-dot(J(U,k),V) and D>=0
        uu,vv,uv=dot(U,U),dot(V,V),dot(U,V)
        # The penalty estimate at the irrational optimizing scale is tested without roots.
        residual=D+2*uv
        if residual<0: assert residual**2<=(2-eta**2/16)**2*uu*vv
        t=F(rng.randrange(1,20),rng.randrange(1,20)); Z=tuple(tuple(x+t*y for x,y in zip(u,v)) for u,v in zip(U,V)); ZZ=dot(Z,Z)
        assert ZZ>=r2
        # t/C <= sqrt(ZZ-r2)+h*r; remove the remaining radicals exactly.
        lhs=t*t/C2; A0=ZZ-r2; B0=h2*r2
        if lhs>A0+B0:assert (lhs-A0-B0)**2<=4*A0*B0
        assert dot(J(V,k),V)>=eta*vv-(1+3*eta)*ZZ/t**2
        assert D==t*dot(J(V,k),V)-dot(J(Z,k),V)
    return 3


def main():
    for a in range(2,31):
        eta=F(1,a-1)
        for l,s in product(range(1,a),repeat=2):
            v=[F(int(i<l))-F(l,a) for i in range(a)]; w=[F(int(i<s))-F(s,a) for i in range(a)]
            c=-sum(x*y for x,y in zip(reversed(v),w)); assert c>0 and c*c>=eta*eta*sum(x*x for x in v)*sum(x*x for x in w)
    assert 18**2*F(3,5)>192 and 12**2*2*F(4,6)==192
    rng=Random(12608); cases=0; mixes=0
    for a,k in product(range(2,9),range(2,10)):
        for pattern in ['parallel','odd','common_tail','common_middle','random']:
            for trial in range(4):
                R=[0]; S=[rng.randrange(-1,2)]
                if pattern=='odd': S=[-1]
                for j in range(k-1):
                    if pattern=='parallel':x=y=0
                    elif pattern=='odd':x,y=j%2,1-j%2
                    elif pattern=='common_tail':x,y=(0,0) if j>=2 else (j%2,1-j%2)
                    elif pattern=='common_middle':x,y=(0,0) if 1<=j<k-2 else (j%2,1-j%2)
                    else:x,y=rng.randrange(3),rng.randrange(3)
                    R.append(R[-1]+a+x); S.append(S[-1]+a+y)
                v=verify(a,R,S,rng); cases+=bool(v); mixes+=v
    print(f'PASS: {cases} finite supports, {mixes} exact mixed residual/penalty checks, row cone through a=30')
if __name__=='__main__':main()
