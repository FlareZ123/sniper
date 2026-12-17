"""Exact arithmetic and mixed-product direction replay for Agent30's theorem."""
from math import isqrt
from itertools import product

PROFILES=[
 ((10,25,25),[(101,14),(151,143)]),
 ((14,49,49),[(197,161),(491,105),(63211,36113),(119267,19110)]),
 ((13,52,52),[(157,46),(6709,2553),(13417,3955),(20593,15034)]),
 ((32,64,64),[(257,223),(641,160),(14657,1434),(27457,18530),(65921,5216),(204353,58590)]),
 ((17,17,34),[(307,9),(613,227)]),
]
def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def order(a,p):
    x=a%p;h=1
    while x!=1:
        x=x*a%p;h+=1
        assert h<p
    return h
def gens(a,p):
    return (a,(1-a)%p,a*pow(a-1,-1,p)%p)
def values(s,a,p):
    return ((s,(s-1)*pow(s-a,-1,p)%p),
            ((1-s)%p,s*pow(s-a,-1,p)%p),
            ((a-s)*pow(a,-1,p)%p,s*pow(s-1,-1,p)%p))
def pair_types(a):
    return (((None,0),(1,a)),((None,1),(0,a)),((None,a),(0,1)))
def det(u,v):
    return u[0]*v[1]-u[1]*v[0]
def vec(d):
    return (0,1) if d is None else (1,d)
def ratio(d,e,f,p):
    return det(vec(d),vec(f))*pow(det(vec(e),vec(f)),-1,p)%p

def check_seed(p,a,hs):
    assert prime(p) and 1<a<p
    assert tuple(order(g,p) for g in gens(a,p))==hs
    assert all((p-1)%h==0 for h in hs)
    caps=[(p-1)//h*(2*h//3) for h in hs]
    K=max(caps)
    assert K>=10 and 5*K>3*p and K%2==0
    good=[i for i in range(3) if caps[i]==K and hs[i]%3==1]
    assert good
    j=good[0];g=gens(a,p)[j]
    H={pow(g,k,p) for k in range(hs[j])}
    assert len(H)==hs[j]
    ss=H if j==0 else {(1-t)%p for t in H} if j==1 else {a*(1-t)%p for t in H}
    for s in ss-{0,1,a}:
        assert pow(values(s,a,p)[j][0],hs[j],p)==1
        assert any(pow(t,hs[i],p)!=1 for i in good for t in values(s,a,p)[i]),(p,a,s)
    if p<=1000:
        # Independent complete base slope check.
        for s in range(p):
            if s not in (0,1,a):
                assert any(pow(t,hs[i],p)!=1 for i in good for t in values(s,a,p)[i])
    print(f"PASS p={p} lambda={a} orders={hs}, m={K+1}, compact coverage {len(ss-{0,1,a})} candidate slopes")
    return good

def tags(p,a,hs,good):
    T=(None,0,1,a); types=[None]+list(range(p))+["zero"]
    data={}
    for i in good:
        for j,(d,e) in enumerate(pair_types(a)[i]):
            f,g=[f for f in T if f not in (d,e)]
            A=ratio(d,e,f,p); B=ratio(d,e,g,p);step=B*pow(A,-1,p)%p
            ex={pow(step,k,p):k for k in range(hs[i])}
            assert len(ex)==hs[i]
            D=det(vec(d),vec(e))
            for s in types:
                w=(0,0) if s=="zero" else vec(s)
                x=-det(w,vec(e))*pow(D,-1,p)%p
                y=det(vec(d),w)*pow(D,-1,p)%p
                if x==y==0: tag="any"
                elif x==0 or y==0:tag="different"
                else:tag=ex.get(y*pow(A*x,-1,p)%p,"different")
                data[(i,j,s)]=(x,y,tag)
    return types,data

def check_mixed():
    p,a,q,b=101,14,151,143;hs=(10,25,25);good=[1,2]
    xs,X=tags(p,a,hs,good);ys,Y=tags(q,b,hs,good)
    # Corresponding selected labels must be compared, not numeric slopes.
    def label(s,a):
        if s=="zero":return "zero"
        if s is None:return "inf"
        if s in (0,1):return s
        if s==a:return "lambda"
        return "nonedge"
    total=edges=nonedges=0
    for s,t in product(xs,ys):
        if s==t=="zero":continue
        L={label(s,a),label(t,b)}-{"zero"}
        edge=len(L)==1 and "nonedge" not in L
        hit=False
        for i in good:
            for j in (0,1):
                x1,y1,k1=X[(i,j,s)];x2,y2,k2=Y[(i,j,t)]
                if (x1==x2==0) or (y1==y2==0):continue
                ks={k1,k2}-{"any"}
                same="different" not in ks and len(ks)==1
                if edge:
                    # In a valid orientation the old cross edge is one of
                    # the two multiplier matchings, hence common power 0 or 1.
                    if same and ks<={0,1}:hit=True
                elif not same:hit=True
        assert hit,(s,t,edge)
        total+=1;edges+=edge;nonedges+=not edge
    assert total==(p+2)*(q+2)-1
    N=p*q;K=16*(N-1)//25
    assert 5*K>3*N and K+1==9761
    print(f"PASS mixed F101 x F151: {total} nonzero direction types ({edges} edges, {nonedges} nonedges), m={K+1}")
if __name__=="__main__":
    for hs,seeds in PROFILES:
        for p,a in seeds:check_seed(p,a,hs)
    check_mixed()
    print("PASS 18 seeds in five common-order profiles; unbounded product closure proved analytically")


def check_heterogeneous():
    from math import lcm,gcd
    from fractions import Fraction
    from itertools import combinations
    profiles=[(10,25),(14,49),(7,28),(13,52),(32,64)]
    check_seed(197,178,(7,28,28))
    checked=0
    for k in range(1,len(profiles)+1):
        for S in combinations(profiles,k):
            B=lcm(*(b for b,h in S)); H=lcm(*(h for b,h in S))
            assert H%3==1 and B%3 and H>=2*B and H>=25
            assert Fraction(2*B//3,B)<=Fraction(2*H//3,H)
            checked+=1
    assert checked==31
    p,a,q,b=101,14,197,161
    hp=(10,25,25); hq=(14,49,49);good=[1,2]
    xs,X=tags(p,a,hp,good); ys,Y=tags(q,b,hq,good)
    def label(s,a):
        if s=="zero":return "zero"
        if s is None:return "inf"
        if s in (0,1):return s
        if s==a:return "lambda"
        return "nonedge"
    total=edges=nonedges=0
    for s,t in product(xs,ys):
        if s==t=="zero":continue
        L={label(s,a),label(t,b)}-{"zero"}
        edge=len(L)==1 and "nonedge" not in L
        hit=False
        for i in good:
            for j in (0,1):
                x1,y1,k1=X[(i,j,s)];x2,y2,k2=Y[(i,j,t)]
                if (x1==x2==0) or (y1==y2==0):continue
                if "different" in (k1,k2):same=False
                elif "any" in (k1,k2):same=True
                else:same=(k1-k2)%gcd(hp[i],hq[i])==0
                if edge:
                    ks={k1,k2}-{"any"}
                    if same and len(ks)==1 and ks<={0,1}:hit=True
                elif not same:hit=True
        assert hit,(s,t,edge)
        total+=1;edges+=edge;nonedges+=not edge
    assert total==(p+2)*(q+2)-1
    N=p*q;H=lcm(25,49)
    K=(p-1)//25*(2*25//3)+(q-1)//49*(2*49//3)+(p-1)*(q-1)//H*(2*H//3)
    assert K==13248 and K+1==13249 and 5*K>3*N and N*N==395890609
    print(f"PASS all {checked} heterogeneous support profile comparisons; F101 x F197: {total} nonzero direction types ({edges} edges, {nonedges} nonedges), m={K+1}")

if __name__=="__main__":
    check_heterogeneous()
