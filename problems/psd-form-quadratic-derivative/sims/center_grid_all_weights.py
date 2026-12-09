"""Exact all-weight central-augmented 4x4 sixth-moment certificates.
Requires Python 3 and SymPy (tested 1.14). No numerical solver is used.
The 14 intervals are in u=b^2; each has 12 explicit orbit templates.
See im-results/central-grid-all-weights-agent35.md for the derivation.
"""
from fractions import Fraction as F
from math import comb, prod
from sympy import QQ, symbols
from sympy.polys.matrices import DomainMatrix as DM

TABLE = r"""
@ 0 1/256 1/2
L 1 1 0 3/4 0 0
L 1 1 1/2 1 1/3 0
N 0 1 3/4 0 1 3/4 0
L 1 1 1 1/2 0 0
L 1 1 1/3 -1 1/4 1/4
L 1 1 1/4 1 1/4 1/4
B 1 1 1 1 -1
B 3 1 1 1 2
B 4 1 1 1 16
O 1 1 1 1/4
O 1 1 1 1/3
O 1 1 3/4 1/4
@ 1/256 1/128 1/2
N 0 1 1 0 1 1 0
L 1 3/4 0 1 1/3 1/3
L 1 1 1 3/4 0 0
L 1 1 1/3 1 1/2 0
L 1 1 1/4 -1 1/4 1/4
L 1 1 3/4 1/8 1/8 0
B 1 1 1 1 -1
B 2 1 1 1 4
B 2 1 1 1 8
O 1 1 1 1/3
B 6 1 1/2 1/4 6
O 1 3/4 3/4 1/4
@ 1/128 1/64 1/2
L 1 1 0 3/4 3/4 0
L 1 1 0 1 1/2 0
L 1 1 1/2 1 1/4 0
L 1 1 1/3 8/9 2/9 0
L 1 1/3 0 8/9 2/3 0
L 1 1 1/4 -1 1/3 1/3
L 1 1 3/4 1/4 1/4 0
B 1 1 1 1 -1
B 3/2 1 1 1 -2
B 2 1 1 1 6
O 1 1 1 1/3
B 6 1 3/4 3/4 8
@ 1/64 3/128 1/2
L 1 1 0 1 1/2 0
L 1 1 1/2 1 1/4 0
L 1 1 1/3 8/9 2/9 0
L 1 1/3 0 8/9 2/3 0
L 1 1 1/4 1 2/3 2/3
L 1 1 1/4 1 3/4 1/2
L 1 1 3/4 1/4 1/4 0
B 1 1 1 1 -1
O 1 1 1 1/3
B 6 1 1/4 1/4 1
B 3/2 1 3/4 3/4 6
B 2 1 3/4 3/4 4
@ 3/128 1/32 1/2
N 0 1 1 0 1 1 0
L 1 2/3 0 8/9 2/3 0
L 1 3/4 0 1 1/3 1/3
L 1 1 1/3 1 1/2 0
L 1 1 1/4 1 1/4 1/4
L 1 1 3/4 1 1/3 0
B 1 1 1 1 1
B 2 1 1 1 3
O 1 1 1 6
B 6 1 3/4 1/4 1
B 3/2 1 1 3/4 4
O 1 1 3/4 1/4
@ 1/32 1/16 1/2
C
L 1 1 0 1 1/2 0
L 1 2/3 0 1 1/2 0
L 1 1 1 2/3 0 0
L 1 2/3 1/3 1 2/3 0
L 1 1 2/3 -1 2/3 2/3
L 1 1 3/4 -2/3 1/6 1/6
L 1 1 3/4 -1 1/4 1/4
L 1 1 1/4 3/4 3/4 9/16
B 3/2 1 1 1 4
B 3 1 2/3 2/3 3
B 1 1 1 3/4 1
@ 1/16 193/2048 3/4
L 1 1 0 1 0 0
L 1 1/3 0 2/3 2/3 2/3
L 1 1 1/2 1 1/4 0
L 1 1 1/3 1 2/3 2/3
L 1 2/3 2/3 -3/4 3/4 1/2
L 1 1 1/3 1 3/4 1/2
L 1 1/4 1/4 -2/3 2/3 1/2
L 1 1 3/4 -2/3 1/3 1/6
L 1 1 3/4 -2/3 1/2 1/3
B 3/2 1 1 1 3
B 1/4 1 1 1/3 -1
B 3/2 1 3/4 3/4 3
@ 193/2048 451/4096 3/4
L 1 1 0 1 1/2 0
L 1 1/3 0 8/9 2/3 0
L 1 1 1 1 0 0
L 1 1 1/4 -1 1/3 1/3
L 1 1 1/4 1 3/4 1/2
L 1 3/4 3/4 -1 2/3 1/3
L 1 1/4 1/4 -3/4 3/4 9/16
B 3/2 1 1 1 3
O 1 1 1 3/2
O 1 1 1 4
B 6 1 1/2 1/2 -1
O 1 1 3/4 2
@ 451/4096 129/1024 3/4
L 1 0 0 3/4 3/4 0
N 0 1 1 0 1 1 0
N 1/4 1 1 0 1 1 0
L 1 1 0 1 1/2 0
L 1 3/4 0 3/4 3/8 3/16
L 1 1 1/3 1 2/3 2/3
L 1 1 2/3 -2/3 2/3 2/3
L 1 2/3 1/3 8/9 2/3 2/3
L 1 1/4 1/4 -2/3 2/3 1/2
L 1 1/2 1/4 3/4 3/4 9/16
B 3/2 1 1 1 2
O 1 1 1 4
@ 129/1024 323/2048 3/4
L 1 0 0 3/4 3/4 0
N 0 1 1 0 1 1 0
N 1/4 1 1 0 1 1 0
L 1 1 0 1 1/2 0
L 1 1/3 1/3 3/4 3/4 1/2
L 1 1/4 1/4 -2/3 2/3 1/2
L 1 1/2 1/4 3/4 3/4 9/16
L 1 1 3/4 -3/4 9/16 9/16
B 3/2 1 1 1 2
O 1 1 1 3
O 1 1 1 4
B 1/4 1 1 1/4 -2
@ 323/2048 97/512 3/4
L 1 0 0 3/4 3/4 0
N 0 1 1 0 1 1 0
N 1/4 1 1 0 1 1 0
L 1 1 0 1 1/2 0
L 1 0 0 2/3 2/3 2/3
L 1 1/4 1/4 -2/3 2/3 1/2
L 1 1/2 1/4 3/4 3/4 9/16
L 1 1 3/4 -3/4 9/16 9/16
B 3/2 1 1 1 2
O 1 1 1 2
B 1/4 1 1 1/4 -2
O 1 1 3/4 3/2
@ 97/512 453/2048 3/4
L 1 1 0 1 0 0
N 0 1 1 0 1 1 0
L 1 2/3 0 1 1/4 0
L 1 3/4 0 3/4 3/16 3/16
L 1 0 0 2/3 2/3 2/3
L 1 1 1 -1/2 1/2 1/2
L 1 1/2 1/2 3/4 3/4 3/4
L 1 3/4 1/4 1 2/3 2/3
B 2 1 1 1 2
O 1 1 1 3/2
B 6 1 1/4 1/4 1
B 1/4 1 3/4 1/4 -2
@ 453/2048 259/1024 3/4
L 1 1 0 1 0 0
N 0 1 1 0 1 1 0
L 1 2/3 0 8/9 2/3 0
L 1 1 1 0 0 0
L 1 0 0 2/3 2/3 2/3
L 1 1/4 1/4 3/4 3/4 1/2
L 1 2/3 1/3 3/4 3/4 1/2
L 1 2/3 0 8/9 2/3 4/9
L 1 1/2 1/4 3/4 9/16 3/8
L 1 2/3 1/3 8/9 2/3 2/3
L 1 1/4 1/4 3/4 3/4 9/16
O 1 1 3/4 1/2
@ 259/1024 81/256 3/4
L 1 1 0 3/4 3/4 0
N 0 1 1 0 1 1 0
L 1 1 0 1 1/2 0
L 1 2/3 0 8/9 2/3 0
L 1 0 0 3/4 3/4 3/4
L 1 0 0 2/3 2/3 2/3
L 1 1/2 1/2 3/4 3/4 3/4
L 1 1/2 1/2 3/4 3/4 1/2
L 1 1/4 1/4 -2/3 2/3 1/2
L 1 2/3 2/3 -8/9 8/9 2/3
O 1 1 1 1/2
O 1 1 1 2
"""
B=QQ.poly_ring(symbols('b')); U=QQ.poly_ring(symbols('u'))
b=B.gens[0]; u=U.gens[0]
Q=lambda x: QQ.convert(F(x))
keep=(0,1,2,3,5,6,7,8,9,10,11,13)

def templates(line,r):
    kind,*args=line.split(); a=list(map(Q,args))
    if kind=='C':
        assert not a
        return [(B.one,[B.one]+[B.zero]*6)]
    if kind=='L':
        assert len(a)==6
        x,y=a[:3],a[3:]; h=prod(x)-prod(y); d=sum(z*z for z in x)-sum(z*z for z in y)
        assert d
        return [(B.one,[B(2*h/d)*b,*map(B,a)])]
    if kind=='N':
        assert len(a)==7
        return [(B.one,list(map(B,a)))]
    if kind=='B':
        assert len(a)==5
        s,*x,d=a; assert F(d.numerator,d.denominator)**2*r<=1
        y=[-x[0],x[1],x[2]]
        return [((1+B(d)*b)/2,list(map(B,[s,*x,*x]))),((1-B(d)*b)/2,list(map(B,[s,*y,*y])))]
    if kind=='O':
        assert len(a)==4
        *x,h=a; R=sum(z*z for z in x); H=prod(x); assert R and h
        s=B(H/(R*h))+B(3*h*H/R)*b**2
        v=[B(z)*(1+B(h)*b) for z in x]
        w=[B(z)*(1-B(h)*b) for z in [-x[0],x[1],x[2]]]
        return [(B.one,[s,*v,*w])]
    raise ValueError(kind)

def moments(v):
    s,*z=v;x=z[:3];y=z[3:]
    p2=sum(a*a for a in x);q2=sum(a*a for a in y)
    p4=sum(a**4 for a in x);q4=sum(a**4 for a in y)
    p6=sum(a**6 for a in x);q6=sum(a**6 for a in y)
    ha=prod(x);hb=prod(y);pa=(p2*p2-p4)/2;pb=(q2*q2-q4)/2
    # The cubic facial constraint, checked directly as a polynomial identity.
    assert s*(p2-q2)==2*b*(ha-hb)
    return [s**6,s**4*(p2+q2)/6,s**2*(p4+q4)/6,s**2*(pa+pb)/6,
            s**2*p2*q2/9,(p6+q6)/6,(p4*p2+q4*q2-p6-q6)/12,
            (p4*q2+q4*p2)/18,(ha*ha+hb*hb)/2,(pa*q2+pb*p2)/18,
            s**3*(ha+hb)/2,s*(ha*p2+hb*q2)/6,s*(ha*q2+hb*p2)/6,ha*hb]

def column(line,r):
    ts=templates(line,r)
    assert sum(w for w,_ in ts)==1
    p=[B.zero]*14
    for w,v in ts:p=[x+w*y for x,y in zip(p,moments(v))]
    out=[]
    for i,pol in enumerate(p):
        shift=int(10<=i<=12);terms=pol.to_dict()
        assert all(j[0]>=shift and (j[0]-shift)%2==0 for j in terms)
        out.append(sum((U(c)*u**((j[0]-shift)//2) for j,c in terms.items()),U.zero))
    return out

def target(k):
    k=Q(k)
    return [U(k),(1+6*k*u)/15,(k+6*u)/15,(k+2*u)/15,(k+2*u)/15,
            U.one,U(Q('7/15')),U(Q('7/15')),U(Q('1/5')),U(Q('1/5')),
            U(k/5),U(Q('1/5')),U(Q('1/15')),U.zero]

def coeffs(p):
    if not p:return [F(0)]
    d=p.to_dict();return [F(int(d.get((i,),0).numerator),int(d.get((i,),0).denominator)) for i in range(max(j[0] for j in d)+1)]

def bernstein(p,l,r):
    c=coeffs(p);n=len(c)-1
    a=[sum(c[j]*comb(j,i)*l**(j-i)*(r-l)**i for j in range(i,n+1)) for i in range(n+1)]
    return [sum(a[i]*F(comb(j,i),comb(n,i)) for i in range(j+1)) for j in range(n+1)]

def verify_sign(p,l,r,strict,depth=0):
    z=bernstein(p,l,r)
    if min(z)>0 or (not strict and min(z)>=0):return 1,depth
    assert depth<6,('Bernstein sign not certified',l,r,strict)
    m=(l+r)/2
    n1,d1=verify_sign(p,l,m,strict,depth+1);n2,d2=verify_sign(p,m,r,strict,depth+1)
    return n1+n2,max(d1,d2)

def verify_interval(l,r,k,lines):
    assert len(lines)==12 and 0<=l<r and k>0
    cs=[column(line,r) for line in lines];t=target(k)
    M=DM([[c[j] for c in cs] for j in keep],(12,12),U)
    rhs=DM([[t[j]] for j in keep],(12,1),U)
    n,d=M.solve_den(rhs);ns=[a[0] for a in n.to_list()]
    g=d
    for f in ns:g=U.gcd(g,f)
    d=U.exquo(d,g);ns=[U.exquo(f,g) for f in ns]
    mid=Q((l+r)/2)
    assert d(mid)
    if d(mid)<0:d=-d;ns=[-f for f in ns]
    # Verify the full vector, not merely the 12 equations used to solve.
    for j in range(14):assert sum(c[j]*f for c,f in zip(cs,ns))==t[j]*d
    checks=[verify_sign(d,l,r,True)]+[verify_sign(f,l,r,False) for f in ns]
    return sum(a for a,_ in checks),max(z for _,z in checks),max(len(coeffs(f))-1 for f in [d,*ns])

def main():
    end=F(0);count=leaf=depth=deg=0;rows=TABLE.strip().split('@ ')[1:]
    for row in rows:
        h,*lines=row.strip().splitlines();l,r,k=map(F,h.split());assert l==end
        n,d,g=verify_interval(l,r,k,lines);leaf+=n;depth=max(depth,d);deg=max(deg,g);count+=1;end=r
        print(f'PASS [{l},{r}], k={k}: {n} Bernstein leaves, depth {d}, max degree {g}')
    assert end==F(81,256) and 10*end*end>1
    print(f'PASS {count} contiguous intervals, {leaf} sign leaves, maximum depth {depth}, degree {deg}; all 14 moments exact.')

if __name__=='__main__':main()
