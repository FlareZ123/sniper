"""Exact diagnostics for sharp five-point horizontal-tail count.

The proof is analytic. These seeded tests exercise the delicate short/long
star residual and scalar estimates, not an exhaustive proof of Q1.
Requires axis_pencils92.py in the same directory; no third-party packages.
"""
from itertools import product
from math import comb
from random import Random
from axis_pencils92 import min_corners, corner, actual_deficit


def G(h, w):
    return comb(h-w+4, 4) if w <= h else 0


def w(u, v, j):
    return sum(corner(u, v, j, 1))


def join(u, v, p, q):
    a,b=p; c,d=q
    return sum(max(0,a*x+b*y,c*x+d*y) for x,y in zip(u,v))


def compressed(u,v,h,r):
    # labels A, B (long pair), C, E (short pair), F (spare)
    a,nb,c,nd,e=u
    b=-nb; s=c-b; x=v[1]; delta=v[2]; V=x+delta
    U=sum(max(0,z) for z in u)
    beta=U-c
    assert s>0 and 0<delta<c and x>(r-1)*b
    w0=V+b-delta
    J0=V+U-delta; K0=V+b
    assert w(u,v,-1)==w0
    assert join(u,v,(1,0),(0,1))==J0
    assert join(u,v,(-1,1),(0,1))==K0
    C=int(x-r*b<0)
    E=int(J0<=h); b0=int(K0<=h)
    D=0; P=0; Q=0; R=0
    result=G(h,U)+G(h,w0)+G(h,V)-G(h,J0)-G(h,K0)
    for j in range(1,r+1):
        W=V+j*s+(max(0,r*b-x) if j==r else 0)
        J=W+beta; K=V+j*s+b; diag=V+(j-1)*s+U
        assert w(u,v,j)==W
        assert join(u,v,(1,0),(j,1))==J
        assert join(u,v,(j-1,1),(j,1))==K
        assert w(u,v,j-1)+U==diag
        result+=G(h,W)-G(h,J)-G(h,K)+G(h,diag)
        P+=int(K<=h); R+=int(diag<=h)
        if j==r and C:
            D=int(J<=h)
        else:
            Q+=int(J<=h)
    A=r+1-C-P-b0; B=Q-R
    return result,(A,B,E,C,D,P,Q,R,b0)


def leading_identity(mask, r, X,Y,Z):
    A,B,E,C,D,P,Q,R,b0=mask
    # b,s fixed: highest homogeneous part of every included argument.
    raw=(X**4+(r+1-C)*Y**4+Z**4+C*(Y-Z)**4
         -(P+b0)*Y**4-Q*(X+Y)**4+R*(X+Y)**4
         -E*(X+Z)**4-D*(X+Y-Z)**4)
    combined=(X**4+A*Y**4-B*(X+Y)**4+Z**4-E*(X+Z)**4
              +C*(Y-Z)**4-D*(X+Y-Z)**4)
    assert raw==combined


def run(ntrials=12000):
    rng=Random(92021306)
    admitted=0; exits=[0,0]; masks=set(); example=None
    for _ in range(ntrials):
        r=rng.randint(4,15); b=rng.randint(8,30)
        a=rng.randint(1,max(1,b//3)); s=rng.randint(1,4)
        c=b+s; e=rng.choice([z for z in range(-a+1,max(2,b//4)) if z])
        d=a+s+e
        if d<=0: continue
        u=(a,-b,c,-d,e)
        x=r*b+rng.choice((-1,1))*rng.randint(1,b-1) # both near tip sign patterns
        delta=rng.randint(1,b-1); V=x+delta; U=sum(max(0,z) for z in u)
        minA=r*a+1; minE=d+1; minF=(r*e+1 if e>0 else -e+1)
        left=V-minA-minE-minF
        if left<0 or V<=2*U+2: continue
        p=rng.randint(0,left); q=rng.randint(0,left-p)
        v=(-minA-p,x,delta,-minE-q,-minF-(left-p-q))
        h=rng.randint(max(V+U,w(u,v,r)), max(V+U,w(u,v,r))+max(1,U//2))
        if h>=2*V-U: continue
        P=min_corners(u,v,h)
        if P is None: continue
        want={(1,0),(-1,0)}|{(j,1) for j in range(-1,r+1)}|{(-j,-1) for j in range(-1,r+1)}
        if set(P)!=want: continue
        # First selected row is negative on all q_j, so its anchor is valid.
        expected=actual_deficit(u,v,h,P,0)
        got,mask=compressed(u,v,h,r)
        assert expected==got,(u,v,h,r,expected,got,mask)
        leading_identity(mask,r,*[rng.randint(-30,30) for _ in range(3)])
        admitted+=1; exits[mask[3]]+=1; masks.add(mask[:5])
        if example is None: example=(u,v,h,r,expected,mask)
    # R=3*g31-2*g22 at p=-4,q=-3; each linear form contributes
    # 12*a^2*b*(a-b). Nonzero for all six admissible patterns.
    def mixed(a,b): return 12*a*a*b*(a-b)
    p,q=-4,-3
    witnesses=[]
    for E,C,D in product([0,1],repeat=3):
        if D>C: continue
        z=(mixed(p,q)-E*mixed(1+p,q)+C*mixed(-p,1-q)-D*mixed(1-p,1-q))
        assert z!=0
        witnesses.append((E,C,D,z))
    # Cross-multiplied scalar inequalities used in the two-side balances,
    # with a=m/L,b=M/L and f=1/(1+a*T).
    scalar=0
    for L in range(1,25):
        for T in range(1,L+1):
            for m in range(1,L+1):
                for M in range(m,L+1):
                    # ab K_M^3 K_m f^2 <= 8 T^2
                    assert m*M*(L+M*T)**3 <= 8*T*T*L**4*(L+m*T)
                    # ab K_M^3 K_m f/T <= 8 T^2
                    assert m*M*(L+M*T)**3 <= 8*T**3*L**5
                    # ab K_M^2 f^2 <= 4 T
                    assert m*M*(L+M*T)**2 <= 4*T*L**2*(L+m*T)**2
                    scalar+=1
    assert admitted>100 and min(exits)>100,(admitted,exits)
    print(dict(admitted_residual_charts=admitted,distinct_masks=len(masks),
               exits=exits,scalar_balances=scalar,witnesses=witnesses,
               first_example=example))


if __name__=='__main__':
    run()
