"""Exact prime-field certificate for eight additional four-direction crown families.
No floating point or untrusted optimization. Uses projective slope tests and
literal pairwise graph adjacency of the selected witness; extension theorem
is proved in the accompanying manuscript, not inferred from this replay.
"""
from itertools import combinations
from math import isqrt

TINF = None
SEEDS = [
    (151,9,(25,10,25),97), (157,8,(52,52,13),103),
    (197,16,(49,49,14),129), (197,20,(28,7,28),127),
    (239,23,(34,34,34),155), (241,6,(20,40,40),157),
    (257,23,(64,64,32),169), (307,9,(17,17,34),199),
]
def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def order(a,p):
    x=a%p; h=1
    while x!=1:
        x=x*a%p; h+=1
        assert h<p
    return h
def det(u,v):
    return u[0]*v[1]-u[1]*v[0]
def vec(d):
    return (0,1) if d is None else (1,d)
def ratio(d,e,f,p):
    return det(vec(d),vec(f))*pow(det(vec(e),vec(f)),-1,p)%p
def mul(x,u,p):
    return (x*u[0]%p,x*u[1]%p)
def plus(u,v,p):
    return ((u[0]+v[0])%p,(u[1]+v[1])%p)
def neg(u,p):
    return (-u[0]%p,-u[1]%p)
def cycles(d,e,T,p):
    other=[f for f in T if f not in (d,e)]
    a,b=[ratio(d,e,f,p) for f in other]
    step=b*pow(a,-1,p)%p; seen=set(); out=[]
    for x0 in range(1,p):
        if x0 in seen:continue
        x=x0; C=[]
        while x not in seen:
            seen.add(x); C.extend(((0,x),(1,b*x%p))); x=x*step%p
        assert x==x0
        out.append(C)
    assert len(seen)==p-1
    return out, a,b
def regular(C):
    k=len(C)//3
    return [C[3*j+i] for j in range(k) for i in (0,1)]
def rotate(C,i):
    return C[i:]+C[:i]
def deletion(C,L,R):
    assert len(C)%3==2
    i=next(i for i in range(len(C)) if {C[i],C[(i+1)%len(C)]}=={L,R})
    C=rotate(C,(i-1)%len(C)); k=len(C)//3
    return C[:4]+[C[5+3*j+i] for j in range(k-1) for i in (0,1)]
def singleton(C,v):
    assert len(C)%3==2
    C=rotate(C,C.index(v)); k=len(C)//3
    return C[:1]+[C[2+3*j+i] for j in range(k) for i in (0,1)]
def bad_values(s,a,p):
    return ((s,(s-1)*pow(s-a,-1,p)%p),
            ((1-s)%p,s*pow(s-a,-1,p)%p),
            ((a-s)*pow(a,-1,p)%p,s*pow(s-1,-1,p)%p))
def verify_witness(p,lam,s,pair,cs,m,delete):
    d,e=pair; u,v=vec(d),vec(e); w=vec(s); D=det(u,v)
    x=-det(w,v)*pow(D,-1,p)%p
    y=det(u,w)*pow(D,-1,p)%p
    assert x and y
    L,R=(0,x),(1,y)
    il=next(i for i,C in enumerate(cs) if L in C)
    ir=next(i for i,C in enumerate(cs) if R in C)
    if delete and il!=ir:return False
    if not delete and il==ir:return False
    selected=[]
    for i,C in enumerate(cs):
        if delete and i==il:
            if not any({C[j],C[(j+1)%len(C)]}=={L,R} for j in range(len(C))):
                return False
            selected+=deletion(C,L,R)
        elif not delete and i in (il,ir):
            selected+=singleton(C,L if i==il else R)
        else:selected+=regular(C)
    I=neg(mul(x,u,p),p)
    left=[plus(I,mul(t,u,p),p) for side,t in selected if side==0]
    right=[plus(I,mul(t,v,p),p) for side,t in selected if side==1]
    assert len(left)==len(right)==m
    assert len(set(left+right))==2*m
    O=(0,0); assert O in left and w in right
    def adj(P,Q):
        dx=(Q[0]-P[0])%p; dy=(Q[1]-P[1])%p
        assert dx or dy
        return dx==0 or dy==0 or dx==dy or dy==lam*dx%p
    assert adj(O,w)==delete
    assert all(adj(P,Q) for P,Q in combinations(left,2))
    assert all(adj(P,Q) for P,Q in combinations(right,2))
    col=[0]*m
    for P in left:
        row=0
        for j,Q in enumerate(right):
            edge=adj(P,Q) ^ (P==O and Q==w)
            row+=edge; col[j]+=edge
        assert row==1
    assert col==[1]*m
    return True
def run():
    total=0
    for p,a,expected_h,m in SEEDS:
        assert prime(p) and 1<a<p
        T=(None,0,1,a)
        gens=(a,(1-a)%p,a*pow(a-1,-1,p)%p)
        hs=tuple(order(g,p) for g in gens)
        assert hs==expected_h
        caps=[(p-1)//h*(2*h//3) for h in hs]
        K=max(caps)
        assert m==K+1 and m>=11 and 5*K>3*p and m%2
        good=[i for i in range(3) if caps[i]==K and hs[i]%3==1]
        assert good
        pairtypes=(((None,0),(1,a)),((None,1),(0,a)),((None,a),(0,1)))
        all_pairs=[]
        for i,pairs in enumerate(pairtypes):
            for d,e in pairs:
                cs,ar,br=cycles(d,e,T,p)
                assert order(br*pow(ar,-1,p)%p,p)==hs[i]
                assert sum(len(C)//3 for C in cs)==caps[i]
                if i in good:all_pairs.append((i,(d,e),cs,ar))
        for s in [None]+list(range(p)):
            delete=s in T
            if not delete:
                vv=bad_values(s,a,p)
                assert any(pow(t,hs[i],p)!=1 for i in good for t in vv[i]),(p,a,s)
            success=False
            for i,(d,e),cs,ar in all_pairs:
                if s in (d,e):continue
                if not delete:
                    # Independent determinant-based same-component predicate.
                    z=ratio(d,e,s,p)*pow(ar,-1,p)%p
                    index=pairtypes[i].index((d,e))
                    assert (pow(z,hs[i],p)==1)==(pow(bad_values(s,a,p)[i][index],hs[i],p)==1)
                    if pow(z,hs[i],p)==1:continue
                if verify_witness(p,a,s,(d,e),cs,m,delete):
                    success=True;break
            assert success,(p,a,s)
            total+=1
        print(f"PASS p={p} lambda={a} orders={hs} m={m}, {p+1} direction witnesses")
    print(f"PASS {len(SEEDS)} seeds, {total} literal direction witnesses; exact arbitrary-extension reduction in manuscript")
if __name__=="__main__":
    run()
