"""Exact characteristic-zero certificate for Yu S5, k=2, i=j=1, n=7.
Requires SymPy. All calculations are polynomial/rational arithmetic, no sampling.
Run: python S5SevenFrontier.py
"""
from itertools import combinations, product
import sympy as s
from sympy import Poly, QQ


def D(ts):
    """Six-ratio primitive-pairing determinant."""
    assert len(ts)==6
    a,b,c,d,h,k=[sum(s.prod(C) for C in combinations(ts,j)) for j in range(1,7)]
    return 12*a**3*k*k-4*a*a*b*h*k+a*a*c*h*h-4*a*d*h*h+12*h**3


def check_det():
    t=s.symbols('t1:7'); I=list(combinations(range(6),3))
    ms=[((0,1),(2,3),(4,5)),((0,1),(2,5),(3,4)),((0,3),(1,2),(4,5)),
        ((0,5),(1,2),(3,4)),((0,5),(1,4),(2,3))]
    B=[]
    for m in ms:
        v={tuple(sorted(m[j][b] for j,b in enumerate(bits))):(-1)**sum(bits)
           for bits in product(range(2),repeat=3)}
        B.append([v.get(i,0) for i in I])
    B=s.Matrix(B); assert B.rank()==5
    # The multiplication-by-sum map kills these five vectors, by pair differences.
    G=B*s.diag(*(s.prod(t[i] for i in C) for C in I))*B.T
    assert s.Poly(G.det(method='domain-ge')-D(t),*t).is_zero
    print('determinant identity and basis rank verified',flush=True)


def remainder():
    x,S,T,a,b,c,d,R=s.symbols('x S T a b c d R')
    A=S-x; B=T*x-1; s2=a-S*x+x*x; s3=b-x*s2
    P=x**7-S*x**6+a*x**5-b*x**4+c*x**3-d*x**2+R*T*x-R
    H=12*x**5*A**3-4*x**4*A*A*s2*B+x**3*A*A*s3*B**2-4*A*(d*x*x-R*T*x+R)*B**2+12*R*x*B**3
    r=s.rem(H,P,x)
    assert s.expand(r.coeff(x,0)+2*R*S*(S*T-7))==0
    assert s.expand(r.coeff(x,1)-R*(S*S*T*T-2*S*T-17))==0
    # If all seven ratios are distinct, P divides H: S=0 or ST=7;
    # r1/R is respectively -17 or 18. Impossible since R!=0.
    print('7 distinct excluded',flush=True)
    # Six distinct: normalize unique double ratio to 1. r=C P/(x-1).
    # Compare r0,r1; then invert all ratios to interchange S,T. This gives
    # S=T=w, with f(w)=0 as below. See manuscript for this implication.
    w=s.Symbol('w'); f=w**4-2*w**3-12*w**2+14*w+17
    r=r.subs({S:w,T:w}); C=-2*w*(w*w-7)
    Q,rem=s.div(P.subs({S:w,T:w}),x-1,x)
    E=[s.expand(r-C*Q).coeff(x,i) for i in range(7)]+[rem,s.diff(P,x).subs({x:1,S:w,T:w})]
    red=lambda z:s.rem(s.expand(z),f,w)
    A,y=s.linear_eq_to_matrix([red(e) for e in E],[a,b,c,d,R]);
    mat=[list(A.row(i))+[y[i]] for i in range(A.rows)]; row=0
    for col in range(5):
        ii=next((i for i in range(row,len(mat)) if red(mat[i][col])!=0),None)
        if ii is None:continue
        mat[ii],mat[row]=mat[row],mat[ii];iv=s.invert(red(mat[row][col]),f,w)
        mat[row]=[red(z*iv) for z in mat[row]]
        for i in range(len(mat)):
            if i!=row:
                v=mat[i][col];mat[i]=[red(z-v*y) for z,y in zip(mat[i],mat[row])]
        row+=1
    assert any(all(z==0 for z in m[:5]) and s.gcd(m[5],f)==1 for m in mat)
    print('6 distinct excluded',flush=True)


def small_partitions():
    def parts(n,k,m=1):
        if k==1:
            if n>=m:yield(n,)
        else:
            for a in range(m,n//k+1):
                for b in parts(n-a,k-1,a):yield(a,)+b
    for d in range(1,5):
        ts=(s.Integer(1),)+s.symbols('t1:'+str(d));vs=ts[1:];q=s.Symbol('q')
        bad=s.prod(vs)*s.prod(t-1 for t in vs)*s.prod(t-u for t,u in combinations(vs,2))
        for m in parts(7,d):
            if m==(1,2,2,2):continue
            fs=[]
            for j in range(d):
                rem=list(m);rem[j]-=1;tt=sum(([t]*k for t,k in zip(ts,rem)),[])
                f=s.factor(D(tt))
                fs.append(f if d==1 else s.prod(a for a,k in s.factor_list(f)[1] if a not in vs))
            if not any(s.sympify(f).is_number and f!=0 for f in fs):
                assert list(s.groebner(fs+[q*bad-1],q,*vs,order='grevlex',domain=QQ))==[1]
            print('partition',m,'excluded',flush=True)


# D on (1,1,a,b,c,d) in terms of elementary symmetric a,b,c,d of the four other ratios.
a,b,c,d=s.symbols('a b c d')
C0=-a*c+4*d
D0=a*a*c-4*a*a*d+2*a*b*c+4*a*b*d+a*c*c+4*a*c*d+4*a*c+4*a*d*d-16*a*d+4*b*c+8*b*d-4*c*c-16*c*d+4*c-16*d*d-16*d


def check_factors():
    r=s.symbols('r1:5');e=[sum(s.prod(T) for T in combinations(r,j)) for j in range(1,5)]
    assert s.Poly(D([1,1,*r])+ (C0*D0).subs(dict(zip((a,b,c,d),e)),simultaneous=True),*r).is_zero
    t=r[:3];u,v,w=[sum(s.prod(T) for T in combinations(t,j)) for j in range(1,4)]
    assert s.Poly(D([1,1,1,*t])-3*(u+v+3*w+3)*(u*v+u*w+v-3*w)**2,*t).is_zero
    u,x,y=s.symbols('u x y');v=x+y;w=x*y
    assert s.Poly(D([1,1,u,u,x,y])-u*u*v*(2*u*u+u*v+2*w)*(v+2*w+2)*cub(u,v,w),u,x,y).is_zero
    print('repeated-ratio factors verified',flush=True)


def triple():
    x,U,V,W,Z=s.symbols('x U V W Z');Q=x**4-U*x**3+V*x**2-W*x+Z
    A=x**3-(U+1)*x**2+(U+V+3)*x+3*Z
    B=(U+1)*x**3-U*(U+1)*x**2+(U*V+V-W-Z)*x+(U-2)*Z
    E=s.Poly(s.rem(A*B,Q,x),x).all_coeffs()
    for g in [C0,D0]:
        G=s.groebner(E+[g.subs({a:U,b:V,c:W,d:Z},simultaneous=True)],Z,W,V,U,order='grevlex',domain=QQ)
        assert G.reduce(Z)[1]==0
    print('partition (1,1,1,1,3) excluded',flush=True)


def clean(f,vs,bad):
    """Remove factors of a certified nonzero polynomial from a necessary equation."""
    if isinstance(f,Poly):f=f.as_expr()
    P=Poly(s.together(f).as_numer_denom()[0],*vs,domain=QQ)
    B=Poly(s.together(bad).as_numer_denom()[0],*vs,domain=QQ)
    while not P.is_zero:
        g=P.gcd(B)
        if g.total_degree()==0:break
        P=P.exquo(g)
    return P


def three_pairs():
    x,y,z=s.symbols('x y z');a0=[1,1,y,y,z,z,x]
    F=[D(a0[:i]+a0[i+1:]) for i in [0,2,4,6]]
    Q=(y+1)*z*z+(y*y+1)*z+y*y+y
    assert Poly(F[3]-32*y*y*z*z*(y*y+y+1)*(y*y+y*z+z*z)*(z*z+z+1)*Q,y,z).is_zero
    # First branch: by symmetry a pair of doubled ratios has quotient omega.
    omega=(-1+s.sqrt(-3))/2;K=QQ.algebraic_field(omega);fs=[]
    for f in F[:3]:
        fac=Poly(f.subs(y,omega),x,z,domain=K).factor_list()[1]
        for q,e in fac:
            if q.degree(x)==0:assert q.monic()==Poly(z,x,z,domain=K)
        fs.append([q for q,e in fac if q.degree(x)>0])
    for a0,b0,c0 in product(*fs):
        g=Poly(a0.resultant(b0),z,domain=K).gcd(Poly(a0.resultant(c0),z,domain=K))
        bad=Poly(z*(z-1)*(z-omega),z,domain=K)
        while not g.is_zero and g.degree()>0:
            h=g.gcd(bad)
            if h.degree()<=0:break
            g=g.exquo(h)
        assert g.degree()==0 and not g.is_zero
    # Second branch: Q=0. Project through resultants in x and then z.
    fs=[]
    for f in F[:3]:
        fac=Poly(f,x,z,y,domain=QQ).factor_list()[1]
        for q,e in fac:
            if q.degree(x)==0:assert q.monic() in [Poly(z,x,z,y,domain=QQ),Poly(y,x,z,y,domain=QQ)]
        fs.append([q for q,e in fac if q.degree(x)>0])
    q=Poly(Q,z,y,domain=QQ);bad=z*(z-1)*(z-y)*y*(y-1)
    def proj(f,g):return Poly(q.resultant(clean(f.resultant(g),(z,y),bad)),y,domain=QQ)
    t=s.Symbol('t');nz=x*y*z*(x-1)*(y-1)*(z-1)*(x-y)*(x-z)*(y-z)
    for a0,b0,c0 in product(*fs):
        g=clean(proj(a0,b0).gcd(proj(a0,c0)),(y,),y*(y-1))
        if g.is_zero or g.degree()>0:
            assert list(s.groebner([a0.as_expr(),b0.as_expr(),c0.as_expr(),Q,g.as_expr(),t*nz-1],t,x,z,y,order='grevlex',domain=QQ))==[1]
    print('partition (1,2,2,2) excluded',flush=True)


def cub(u,v,w):
    L=u*(u*u+4*u+1); M=2*(u+1)*(u*u+u+1); N=4*(u*u-1)**2
    return L*v*v+M*v*w+u*M*v+N*w


def two_pairs():
    u,x,y,z=s.symbols('u x y z');t=s.Symbol('t')
    # Ratios 1,1,u,u,x,y,z, pairwise distinct values.
    def fs(U,V,W):
        return [[s.factor(f.subs({a:u+U,b:u*U+V,c:u*V+W,d:u*W},simultaneous=True)) for f in [C0,D0]],
            [s.factor(s.together(f.subs({a:(1+U)/u,b:(U+V)/u**2,c:(V+W)/u**3,d:W/u**4},simultaneous=True)).as_numer_denom()[0]) for f in [C0,D0]]]
    def distinct(X,Y,Z):return u*X*Y*Z*(u-1)*(X-1)*(Y-1)*(Z-1)*(X-u)*(Y-u)*(Z-u)*(X-Y)*(X-Z)*(Y-Z)
    def solve(g,es,bad):
        for h,k in product(*es):
            r=clean(s.gcd(g.resultant(h),g.resultant(k)),(u,),u*(u-1))
            if r.is_zero or r.degree()>0:
                G=s.groebner([g.as_expr(),h.as_expr(),k.as_expr(),r.as_expr(),t*s.together(bad).as_numer_denom()[0]-1],t,x,u,order='grevlex',domain=QQ)
                assert list(G)==[1]
    # Each quadratic factor A or B can cover at most one singleton deletion.
    # One C, one A, one B: C at x, A at y, B at z.
    yy=-(x+2)/(2*x+1);zz=-u*(2*u+x)/(u+2*x);bad=distinct(x,yy,zz)*(2*x+1)*(u+2*x)
    es=[[clean(f,(x,u),bad) for f in l] for l in fs(x+yy+zz,x*yy+x*zz+yy*zz,x*yy*zz)]
    solve(clean(cub(u,yy+zz,yy*zz),(x,u),bad),es,bad)
    # Two C, one A (or B by swapping/rescaling doubled ratios).
    Y,Z=s.symbols('Y Z');a2,b2,c2=Poly(cub(u,x+t,x*t),t).all_coeffs()
    assert list(s.groebner([a2,b2,c2,t*u*x*(u-1)*(x-1)*(x-u)-1],t,x,u,order='grevlex',domain=QQ))==[1]
    YY=-b2/a2; ZZ=-u*u-u*YY/2
    bad=u*x*ZZ*(u-1)*(x-1)*(x-u)*(YY*YY-4*ZZ)*(x*x-YY*x+ZZ)*(1-YY+ZZ)*(u*u-u*YY+ZZ)*a2
    es=[[clean(f,(x,u),bad) for f in l] for l in fs(x+YY,x*YY+ZZ,x*ZZ)]
    solve(clean(2*c2+2*u*u*a2-u*b2,(x,u),bad),es,bad)
    # All C: for U=x+y+z,V=xy+xz+yz,W=xyz, let L,M,N be as in cub.
    U,V,W=s.symbols('U V W'); L=u*(u*u+4*u+1);M=2*(u+1)*(u*u+u+1);N=4*(u*u-1)**2
    Q=x**3-U*x*x+V*x-W
    r=s.rem(s.expand(x*x*cub(u,U-x,W/x)),Q,x)
    assert s.Poly(r-((-L*V-M*W)*x*x+(L*U*V+M*U*W+u*M*V+(N+L)*W)*x-W*(L*U+u*M)),x,u,U,V,W).is_zero
    f=u**4-28*u**3-54*u**2-28*u+1
    assert s.gcd(L,M)==1 and s.expand(L*(N+L)-u*M*M-u*u*f)==0
    # W!=0; the equations force L!=0, U=-u*M/L, V=-M*W/L, f(u)=0.
    U0=s.rem(-u*M*s.invert(L,f,u),f,u);V0=s.rem(-M*W*s.invert(L,f,u),f,u)
    f0,f1=fs(U,V,W)
    for h,k in product(f0,f1):
        E=[s.rem(s.expand(g.subs({U:U0,V:V0})),f,u) for g in [h,k]]
        assert s.groebner(E+[f],W,u,order='grevlex',domain=QQ).reduce(W)[1]==0
    # Opposite singleton pair: x,y,-y. Deletion of x is automatic; the
    # other two deletions must use A, B, or C. Each A/B covers at most one.
    yy=u*(2*u+x)/(u+2*x)
    bad=distinct(x,yy,-yy)*(u+2*x)
    es=[[clean(f,(x,u),bad) for f in l] for l in fs(x,-yy*yy,-x*yy*yy)]
    solve(clean(x+yy+2*x*yy+2,(x,u),bad),es,bad) # A and B
    solve(clean(cub(u,x+yy,x*yy),(x,u),bad),es,bad) # A and C; B,C symmetric
    # C and C: odd coefficient b2 vanishes, and y^2=-c2/a2.
    Y2=-c2/a2
    bad=u*x*Y2*(u-1)*(x-1)*(x-u)*(Y2-1)*(Y2-u*u)*(Y2-x*x)*a2
    es=[[clean(f,(x,u),bad) for f in l] for l in fs(x,-Y2,-x*Y2)]
    solve(clean(b2,(x,u),bad),es,bad)
    print('partition (1,1,1,2,2) excluded',flush=True)


if __name__=='__main__':
    check_det();check_factors();remainder();small_partitions();triple();three_pairs();two_pairs()
    print('PASS: all fifteen multiplicity partitions excluded over characteristic zero.',flush=True)
