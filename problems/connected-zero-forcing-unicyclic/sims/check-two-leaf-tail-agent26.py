"""Exact all-length log-concavity decision for unicyclic two-path graphs."""
from itertools import product
from random import Random
from math import comb


def C(z):
    return comb(z+2,3) if z>0 else 0


def box(a,b,z):
    return C(z)-C(z-a)-C(z-b)+C(z-a-b)


def S(a,x):
    l=min(a,x)
    return l*(x+2)-l*(l+1)//2


def tail(c,a,b,d,x):
    e=c-d
    if x<0:return 0
    k=S(a,x)+S(b,x)+box(a,b,x-d)
    if d==1:
        return k+c-int(x==0)
    return k+min(x,d)+min(x,e)+box(a,b,x-e)


def defect(c,a,b,d,x):
    k=lambda i:tail(c,a,b,d,i)
    return k(x)**2-k(x-1)*k(x+1)


def minima(c,a,b,d):
    """One exact minimum-defect witness per affine-curvature interval."""
    U=c-4
    if U<1:return []
    bps={1,U+1,2,a,a+1,b,b+1}
    for r in ([d] if d==1 else [d,c-d]):
        bps.update([r,r+1,r+a,r+b,r+a+b])
    bps=sorted(k for k in bps if 1<=k<=U+1)
    D=lambda x:defect(c,a,b,d,x)
    ans=[]
    for l,end in zip(bps,bps[1:]):
        r=end-1
        while l<r:
            mid=(l+r)//2
            if D(mid+1)>=D(mid):r=mid
            else:l=mid+1
        ans.append((D(l),l))
    return ans


def is_lc(c,a,b,d):
    return all(v>=0 for v,x in minima(c,a,b,d))


def direct(c,a,b,d):
    e=c-d
    P=[1]+[max(d-m,0)+max(e-m,0) for m in range(1,c-1)]
    Q=[1]+[c-m for m in range(1,c-1)]
    R=[1]+[c-sum(max(m+2-r,0) for r in (d,e) if r>=2) for m in range(1,c-1)]
    F=[0]*(a+b+c-1)
    for i,j in product(range(a),range(b)):
        for m,v in enumerate(P):F[i+j+m]+=v
    for n,l in [(a,b),(b,a)]:
        for i in range(l):
            for m,v in enumerate(Q):F[n+i+m]+=v
    for m,v in enumerate(R):F[a+b+m]+=v
    return F


def expected_d1(c,a,b):
    a,b=sorted((a,b))
    return ((a==1 and b<=2) or (a==2 and c<=13) or c<=8)


def check():
    count=0
    for c in range(3,14):
        for a in range(1,max(1,c-3)+1):
            for b in range(a,max(1,c-3)+1):
                for d in range(1,c//2+1):
                    F=direct(c,a,b,d)
                    Ds=[F[j]**2-F[j-1]*F[j+1] for j in range(1,len(F)-1)]
                    assert all(v>=0 for j,v in enumerate(Ds,1) if j<=a+b+1)
                    for x in range(0,c-2):assert tail(c,a,b,d,x)==F[a+b+c-2-x]
                    assert is_lc(c,a,b,d)==all(v>=0 for v in Ds)
                    if c<=8:assert is_lc(c,a,b,d)==((c,a,b,d)!=(8,2,2,3))
                    if d==1:assert is_lc(c,a,b,d)==expected_d1(c,a,b)
                    if d==2:assert is_lc(c,a,b,d)
                    count+=1
    rng=Random(261202)
    for _ in range(10000):
        c=rng.randrange(3,300);a=rng.randrange(1,1000);b=rng.randrange(1,1000);d=rng.randrange(1,c//2+1)
        z=min((defect(c,a,b,d,x) for x in range(1,c-3)),default=0)
        zz=min((v for v,x in minima(c,a,b,d)),default=0)
        assert z==zz,(c,a,b,d,z,zz)
        if d==1:assert (z>=0)==expected_d1(c,a,b)
        if d==2:assert z>=0
    for _ in range(1000):
        c=rng.randrange(5,10**40); a=rng.randrange(1,10**42); b=rng.randrange(1,10**42);d=rng.randrange(1,c//2+1)
        assert is_lc(c,a,b,d)==is_lc(c,min(a,c-3),min(b,c-3),d)
    print('finite clipped domains',count,'random minimum checks',10000,'huge clipping checks',1000)


def symbolic_certificate():
    """All-length d=2,3 proof: exact polynomial expansions after shifts."""
    import sympy as sp
    y,a,b,t,g=sp.symbols('y a b t g')
    C=lambda u:u*(u+1)*(u+2)/6
    D=lambda F:sp.expand(F(y)**2-F(y-1)*F(y+1))
    A=lambda y:C(y)+4*y+2
    Q=lambda y:C(y)-C(y-a-1)+2*a+2*y+2
    certs=[D(A).subs(y,t+2),D(Q).subs(y,a+1+t),
           ((Q(b+1)-2)**2-Q(b)*(Q(b+2)-5)).subs(b,a+g).subs(a,t+1)]
    A=lambda y:C(y)+6*y+8
    Q=lambda y:C(y)-C(y-a-1)+3*a+3*y+6
    certs += [D(A).subs(y,t+2), D(Q).subs(y,a+1+t).subs(a,g+1),
        (Q(a)**2-A(a-1)*Q(a+1)).subs(a,t+2),
        ((A(a)-4)**2-A(a-1)*(A(a+1)-10)).subs(a,t+2)]
    E=(Q(b)-2)**2-Q(b-1)*(Q(b+1)-5)
    certs += [E.subs(b,a+1+g).subs(a,1),E.subs(b,a+1+g).subs(a,t+2)]
    E=(Q(b+1)-5)**2-(Q(b)-2)*(Q(b+2)-9)
    certs += [E.subs(b,a+1+g).subs(a,t+1),E.subs(b,a).subs(a,t+3)]
    assert sp.expand(E.subs(b,a).subs(a,2))==-4
    for k,f in enumerate(certs):
        assert all(c>=0 for c in sp.Poly(f.expand(),a,b,t,g,y).coeffs()), k
    print('positive-coefficient symbolic certificates:',len(certs))
    for a0 in range(1,4):
        for b0 in range(a0,4):assert defect(20,a0,b0,3,2)>0
    assert defect(20,2,2,3,5)==38
    for c in range(6,50):
        for a0 in range(1,50):
            for b0 in range(a0,50):
                assert is_lc(c,a0,b0,3)==(c<8 or (a0,b0)!=(2,2))
    print('d=3 independent finite sweep passes')


if __name__=='__main__':
    check()
    symbolic_certificate()
