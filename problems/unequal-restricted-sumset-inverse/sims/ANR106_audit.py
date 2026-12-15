"""Independent exact eliminant and specialization audit. Python 3/SymPy 1.14."""
import ANR106 as c
from sympy import QQ, Poly, symbols, rem, invert, cancel, factor, resultant, factorint, fraction
from sympy.polys.fields import field
W,B,U,Z=symbols('w b u z')
def expr(x): return x.as_expr() if hasattr(x,'as_expr') else x
def factors(x,vs):
    p=Poly(expr(x),*vs,domain=QQ); k,fs=p.factor_list()
    return k,{f.monic().as_expr() for f,e in fs}
def primes(x):
    n,d=expr(x).as_numer_denom() if hasattr(expr(x),'as_numer_denom') else (x,1)
    return set(factorint(abs(int(n)))) | set(factorint(abs(int(d))))
def unit_test(x,allowed,vs,minp):
    x=cancel(expr(x)); assert x!=0
    n,d=fraction(x); good=set()
    for y in allowed:good |= factors(y,vs)[1]
    for y in [n,d]:
        k,fs=factors(y,vs)
        assert fs<=good,(x,fs-good)
        assert all(p<minp for p in primes(k)),(x,k)
def allowed_size(a,b,lo=5):
    w=a-b;n=a+b
    return [w+i for i in range(-2,9)]+[a+i for i in range(-5,6)]+[b+i for i in range(1-lo,7)]+[n+i for i in range(-9,1)]
def pivots(s,allowed,vs,minp):
    for j,rs,d in s.pivots: unit_test(d,allowed,vs,minp)
def low(s,*,A2=None,B2=None,A3=None):
    s.step(1,[2],[0])
    if B2 is not None:
        s.B[2]=B2;s.step(2,[0,2],[0,1])
    elif A2 is not None:
        s.A[2]=A2;s.step(2,[1,2],[0,1])
    else:
        s.A[2]=s.A2;s.B[2]=s.B2;s.step(2,[2],[0]);assert not s.row(2,1)
    if A3 is None:s.step(3,[0,1,2],[0,1,2])
    else:s.A[3]=A3;s.step(3,[1,2],[0,1])
def modulus(x,q):
    n,d=fraction(cancel(expr(x)));return factor(rem(n*invert(d,q,W),q,W))
def supports(f,g,q):return primes(resultant(f,g,q))
def check_general():
    K,w,b,u,z=field('w,b,u,z',QQ);c.K,c.w,c.u,c.z=K,w,u,z
    a=b+w;n=a+b;E=2*b+w*w-2*w-1;F=6*b+w*w+3*w-16;G=2*b+w*w+w-8
    allowed=allowed_size(a,b)+[E,F]
    for t in (0,1):
        s=c.System(a,b,t);low(s,A2=s.A2+u);pivots(s,allowed,[W,B],17)
        d=s.augmented(4,[0,1,2],[0,1,2,3]);h=u*(3*F*G*u-2*a*(w*w-1)*(a*a-1)*E*t*t)
        unit_test(d/h,allowed,[W,B],17)
    allowed=allowed+[G]
    s=c.System(a,b,1);low(s,A2=s.A2+2*a*(w*w-1)*(a*a-1)*E/(3*F*G))
    s.step(4,[0,1,2],[0,1,2]);assert not s.row(4,3)
    for x in [s.A[4],s.B[4],s.f[4]]:unit_test(x.denom.as_expr(),[F,G],[W,B],17)
    L=-2*b*(w+11)+w**3-6*w*w-31*w+84;N=-2*b*(w-11)+w**3+4*w*w-9*w-84
    unit_test(s.augmented(5,[0,1,2],[0,1,2,3])/L,allowed,[W,B],17)
    unit_test(s.augmented(5,[0,1,2],[1,2,3,4])/N,allowed,[W,B],17)
    assert cancel(resultant(expr(L),expr(N),B)+64*W*(W*W-19))==0
    assert L+N==2*w*(-2*b+w*w-w-20)
    print('PASS general nonsingular and gap-two compatibility',flush=True)
    K,w,u,z=field('w,u,z',QQ);c.K,c.w,c.u,c.z=K,w,u,z
    b=(8-w*w-w)/2;a=b+w;E=7-3*w;F=8-2*w*w
    s=c.System(a,b,0);low(s,A2=u)
    assert not s.augmented(4,[0,1,2],[0,1,2,3]);s.step(4,[0,1,2],[0,1,2]);assert not s.row(4,3)
    s.step(5,[0,1,2],[0,1,2]);assert all(not s.row(5,i) for i in range(5));assert not any((s.A[5],s.B[5],s.f[5]))
    allowed=allowed_size(a,b,6)+[w-3,E,F]
    # At weight five all lower rows vanish, and the general rank lemma forces zero.
    s.pivots=[x for x in s.pivots if x[0]!=5]
    pivots(s,allowed,[W],17);unit_test(s.augmented(6,[0,1,2],[1,2,3,4])/u**3,allowed,[W],17)
    print('PASS G=0, b>=6',flush=True)

def check_singular():
    K,w,u,z=field('w,u,z',QQ);c.K,c.w,c.u,c.z=K,w,u,z
    Q=2*w*w-9*w+13;Q4=2*w*w-11*w+21;Q4p=Q4+4*w;Q5=2*w*w-13*w+29;Q5p=Q5+4*(w+1)
    L=2*w**3+3*w*w-54*w+73;H=2*w**8-11*w**7-27*w**6+285*w**5-519*w**4-69*w**3+739*w*w-877*w+1053;L2=2*w**3-9*w*w+12*w-73
    for r4,r5 in [(0,0),(1,0),(0,1)]:
        s=c.setup('E',1);s.B[2]=s.B2+u;s.step(2,[0,2],[0,1]);assert s.A[2]==s.A2;s.step(3,[0,1,2],[0,1,2])
        a,b=s.a,s.b;allowed=allowed_size(a,b)+[w-3,w-5,Q,Q4p if r4 else Q4,Q5p if r5 else Q5]
        rr=[]
        for j,r in [(4,r4),(5,r5)]:
            s.step(j,[0,1,2],list(range(r,r+3)))
            rr += s.residual(j,[i for i in range(j) if i not in range(r,r+3)])
        pivots(s,allowed,[W],17)
        ps=[Poly(expr(x/u),U) for x in rr];assert all(x.degree()==1 for x in ps)
        for i,k in [(1,L),(2,L2 if r5 else H)]:
            e=ps[0].nth(1)*ps[i].nth(0)-ps[0].nth(0)*ps[i].nth(1)
            unit_test(e/expr(k),allowed,[W],17)
    assert abs(resultant(expr(Q4),expr(Q5),W))==72
    assert supports(expr(L),expr(H),W)=={2,3,7,17,59,277}
    assert supports(expr(Q4),expr(L),W)&supports(expr(Q4),expr(H),W)=={2,3,7}
    assert supports(expr(Q5),expr(L),W)&supports(expr(Q5),expr(L2),W)=={2}
    for t in [0,1]:
        s=c.setup('E',t);s.B[2]=s.B2+u;s.step(2,[0,2],[0,1]);assert s.A[2]==s.A2;s.A[3]=z;s.step(3,[1,2],[0,1])
        allowed=allowed_size(s.a,s.b)+[w-3,w-5];pivots(s,allowed,[W],17)
        P=-w**8+19*w**7-139*w**6+475*w**5-681*w**4+53*w**3+515*w*w-19*w-30
        J=12*w**5-78*w**4+174*w**3-102*w*w-78*w
        assert rem(expr(J),expr(Q),W)==0
        if t==1:unit_test(s.row(3,2)/(u*P+z*J),allowed,[W],17)
        else:
            assert modulus(s.row(3,2),expr(Q))==0
            unit_test(s.augmented(4,[0,1,2],[0,1,2,3])/(u*u*(3*w-7)),allowed,[W],17)
    assert supports(expr(P),expr(Q),W)=={2,3,13,41,47}
    s=c.System(K(22)/9,K(1)/9,0);low(s,B2=u);assert s.A[2]==0
    s.step(4,[0,1,2],[0,1,2]);assert not s.row(4,3)
    s.step(5,[0,1,2],[0,1,2]);assert all(not s.row(5,i) for i in range(5));assert not any((s.A[5],s.B[5],s.f[5]))
    d=s.augmented(6,[0,1,2],[0,1,2,3]);assert d==K(310565443503744)*u**3/1506841189
    bad=set(primes(expr(d/u**3)))
    for j,rs,v in s.pivots:
        if j!=5: bad|=primes(expr(v))
    assert {p for p in bad if p>=17}<={17,19,23,29,31,67},bad
    print('PASS E-locus and intersection all pivots/eliminants',flush=True)
    for t in [0,1]:
        s=c.setup('F',t);s.A[2]=s.A2+u;s.step(2,[1,2],[0,1]);s.A[3]=z;s.step(3,[1,2],[0,1])
        a,b=s.a,s.b;allowed=allowed_size(a,b)+[w-4,w-5,w-7,w-8,Q];pivots(s,allowed,[W],17)
        if t:unit_test(s.row(3,2)/u,allowed,[W],17)
        else:
            assert not s.row(3,2);s.step(4,[0,1,2],[0,1,2]);pivots(s,allowed,[W],17);unit_test(s.row(4,3)/u**2,allowed,[W],17)
        s=c.System(a,b,t);low(s,A3=z);assert not s.row(3,2);s.step(4,[0,1,2],[0,1,2]);allowed=allowed[:-1];pivots(s,allowed,[W],17)
        if t:unit_test(s.row(4,3)/z,allowed,[W],17)
        else:
            s.step(5,[0,1,2],[0,1,2]);assert all(not s.row(5,i) for i in range(5));assert not any((s.A[4],s.B[4],s.f[4],s.A[5],s.B[5],s.f[5]))
            s.step(6,[0,1,2],[0,1,2]);s.pivots=[x for x in s.pivots if x[0]!=5];allowed=allowed_size(a,b,6)+[w-4,w-5,w-7,w-8]
            pivots(s,allowed,[W],17);unit_test(s.row(6,3)/z**2,allowed,[W],17)
    s=c.System(5+w,K(5),0,5);q=W*W+3*W+14;low(s,A3=z);assert modulus(s.row(3,2),q)==0
    for j in [4,5]:s.step(j,[0,1,2],[0,1,2]);assert not any(modulus(s.row(j,i),q) for i in range(j))
    s.step(6,[0,2],[1,2]);assert cancel(modulus(s.row(6,3),q)-27*Z**2*(3*W-41)/128)==0
    assert abs(resultant(q,3*W-41,W))==2176
    s=c.System(w+5,K(5),0,5);q=W*W+W+2;low(s,A2=u)
    for j in [4,5]:s.step(j,[0,1,2],[0,1,2]);assert not any(modulus(s.row(j,i),q) for i in range(j))
    s.step(6,[0,2],[1,2]);lines=[3146523*W+2564857,35570893*W+45910687,14074351*W+71014869];multipliers=[QQ(-27,18037712),QQ(-9,18037712),QQ(-9,9018856)]
    for i,line,m in zip([3,4,5],lines,multipliers):assert cancel(modulus(s.row(6,i),q)-m*U**3*line)==0
    assert set.intersection(*(supports(q,x,W) for x in lines))=={2,7,11,29,37}
    for p in [29,37]:
        for x in range(3,p-10):assert int(q.subs(W,x))%p or int(lines[0].subs(W,x))%p
    print('PASS F-locus and b=5 continuations',flush=True)
if __name__=='__main__':
    check_general();check_singular()
