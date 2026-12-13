"""Constructive Lin-Fu six-statistic and truncated tree bijections.
No global sorting/matching. Trees are (label, tuple(children)), root label 0.
"""
from itertools import permutations, product
from functools import lru_cache

EMPTY=(0,())
def label(T): return T[0]
def kids(T): return T[1]
def size(T): return sum(1+size(S) for S in kids(T))
def leaves(T): return tuple(x for S in kids(T) for x in leaves(S)) if kids(T) else (label(T),)
def relabel(T, f): return (f(label(T)),tuple(relabel(S,f) for S in kids(T)))
def standard(T):
    vals=sorted(vertices(T)); mp={v:i for i,v in enumerate(vals)}
    return relabel(T,mp.__getitem__)
def vertices(T): return (label(T),)+tuple(x for S in kids(T) for x in vertices(S))
def shift(T,delta): return relabel(T,lambda v:v+delta if v else 0)
def degree(T): return len(kids(T))
def f(T): return min(leaves(T))
def p(T):
    assert size(T)>0
    target=size(T); S=T
    while True:
        C=kids(S)[-1]
        if label(C)==target: return label(S)+1
        S=C

def depth(T): return 0 if not kids(T) else 1+depth(kids(T)[-1])
def rho(T):
    if not kids(T): return 0
    def rec(S,prev):
        if not kids(S):return 0,label(S)
        z=int(len(kids(S))>=2 or prev<label(S))
        for C in kids(S):
            dz,prev=rec(C,prev); z+=dz
        return z,prev
    z,_=rec(T,0)
    # root branch or unary always marked by baseline 1 (root label 0)
    return z+int(degree(T)==1)
def D(T,d):
    z=0
    while kids(T):
        z+=int(degree(T)==1 and label(T)<d)
        T=kids(T)[0]
    return z

def E(T,r): return D(T,r+1)-int(degree(T)==1)
def valid(T):
    vs=vertices(T); ls=leaves(T)
    def inc(S): return all(label(C)>label(S) and inc(C) for C in kids(S))
    return sorted(vs)==list(range(len(vs))) and ls==tuple(sorted(ls)) and inc(T)

def leaf_left(T):
    assert size(T)>0
    return (0,((1,()),)+kids(shift(T,1)))
def unleaf_left(T):
    assert kids(T)[0]==(1,())
    return shift((0,kids(T)[1:]),-1)
def leaf_right(T):
    assert size(T)>0
    return (0,kids(T)+((size(T)+1,()),))
def unleaf_right(T):
    assert kids(T)[-1]==(size(T),())
    return (0,kids(T)[:-1])

# Block indexed (start a, length b), a=0,...,k-b.
def insert(T,op):
    a,b=op; k=degree(T); assert 0<=a and 1<=b and a+b<=k
    C=kids(shift(T,1));return (0,C[:a]+((1,C[a:a+b]),)+C[a+b:])
def contract(T):
    C=kids(T); a=next(i for i,S in enumerate(C) if label(S)==1)
    S=C[a]; b=degree(S); assert b>=1
    return shift((0,C[:a]+kids(S)+C[a+1:]),-1),(a,b)

def I_to_B(T):
    # I: f>1, B: p>1. Move last root leaf to the left until p>1.
    assert f(T)>1
    n=size(T)
    for _ in range(n):
        if p(T)>1:return T
        T=leaf_left(unleaf_right(T))
    raise AssertionError('termination')
def B_to_I(T):
    assert p(T)>1
    n=size(T)
    for _ in range(n):
        if f(T)>1:return T
        T=leaf_right(unleaf_left(T))
    raise AssertionError('termination')

def theta(T):
    """Preserves degree, leaf count and rho, sends f(output)=min(p(T),f(T)+1)."""
    n=size(T)
    if n<=2:return T
    g=min(p(T),f(T)+1)
    if g==1:return leaf_left(unleaf_right(T))
    if g>=3:
        S,op=contract(T);return insert(theta(S),op)
    if f(T)==1:
        # leaf after a B object -> leaf after an I object -> block before rightmost after leaf
        S,op=contract(B_to_I(unleaf_left(T)))
        return insert(leaf_left(S),op)
    # g=2, f>=2: p=2, internal block contains rightmost child
    S,op=contract(T)
    return insert(leaf_left(unleaf_right(S)),op)

def untheta(T):
    n=size(T)
    if n<=2:return T
    h=f(T)
    if h==1:return leaf_right(unleaf_left(T))
    S,op=contract(T)
    if h>=3:return insert(untheta(S),op)
    B=unleaf_left(S);a,b=op
    if a+b==degree(S):return insert(leaf_right(B),op)
    return leaf_left(I_to_B(insert(B,op)))

def isS(op):return op==(0,1)
def slide(ops,i):
    """N,M -> M,N or reverse, preserving degree history endpoints and weight."""
    if isS(ops[i]) != isS(ops[i+1]):ops[i],ops[i+1]=ops[i+1],ops[i]

def row_swap(k,op):
    if k==1:return op
    if op==(0,1):return (0,k)
    if op==(0,k):return (0,1)
    return op

def strip(T,r):
    ops=[]
    for _ in range(r):T,op=contract(T);ops.append(op)
    return T,list(reversed(ops))
def replay(T,ops):
    for op in ops:T=insert(T,op)
    return T

def kappa(T,r):
    """f>=r,p>r -> f>r; preserve leaf count and rho-D_r -> rho-E_r."""
    assert f(T)>=r and p(T)>r
    if r==0:return T
    X,ops=strip(T,r-1)
    S,op=contract(B_to_I(X));ops=[op]+ops
    for i in range(r-1):slide(ops,i)
    Y=replay(S,ops[:-1]);return insert(Y,row_swap(degree(Y),ops[-1]))

def unkappa(T,r):
    assert f(T)>r
    if r==0:return T
    S,ops=strip(T,r)
    Y=replay(S,ops[:-1]);ops[-1]=row_swap(degree(Y),ops[-1])
    for i in range(r-2,-1,-1):slide(ops,i)
    X=I_to_B(insert(S,ops[0]));return replay(X,ops[1:])

def std(P):
    d={v:i+1 for i,v in enumerate(sorted(P))};return tuple(d[x] for x in P)
def u(P):return min((b-1 for a,b in zip(P,P[1:]) if a<b),default=len(P))
def rmax(P,d=0):return sum(x>d and all(x>y for y in P[i+1:]) for i,x in enumerate(P))
def rmin(P):return sum(all(x<y for y in P[i+1:]) for i,x in enumerate(P))
def lmin(P):return sum(all(x<y for y in P[:i]) for i,x in enumerate(P))
def asc(P):return sum(a<b for a,b in zip(P,P[1:]))
def avoids(P):
    n=len(P)
    return not any(P[j]<P[i]<P[i+1]<P[k] for i in range(n-3) for j in range(i+2,n-1) for k in range(j+1,n))

def combine(U,V,lv,rv):
    # lv,rv are sorted disjoint sets partitioning 2,...,n.
    n=len(lv)+len(rv)+1
    V=relabel(V,lambda j: lv[j]-1 if j<len(lv) else n)
    U=relabel(U,lambda j:rv[j-1]-1 if j else 0)
    return (0,kids(U)+(V,))
def split(T):
    V=kids(T)[-1]; U=(0,kids(T)[:-1]);n=size(T)
    lv=sorted(v+1 for v in vertices(V) if v!=n)
    rv=sorted(v+1 for v in vertices(U) if v)
    return standard(U),standard(V),lv,rv

def phi(P,d=None):
    """d=None: six-stat bijection; d>=0: cutoff bijection."""
    n=len(P)
    if n==0:return EMPTY
    if n==1:return (0,((1,()),))
    if d==0:d=None
    if d is not None:assert u(P)>=d
    i=P.index(1); L=P[:i];R=P[i+1:];lv=sorted(L);rv=sorted(R)
    if not R:
        V=phi(std(L),None if d is None else d-1)
        return combine(EMPTY,V,lv,rv)
    a=sum(x<max(R) for x in L)
    V=phi(std(L),a)
    if d is None:U=theta(phi(std(R)))
    else:
        r=sum(x<=d for x in R)
        U=kappa(phi(std(R),r),r)
    return combine(U,V,lv,rv)
def unphi(T,d=None):
    n=size(T)
    if n==0:return ()
    if n==1:return (1,)
    if d==0:d=None
    if d is not None:assert f(T)>=d
    U,V,lv,rv=split(T)
    if not rv:
        L=unphi(V,None if d is None else d-1)
        return tuple(lv[j-1] for j in L)+(1,)
    a=sum(x<max(rv) for x in lv)
    L=unphi(V,a)
    if d is None:R=unphi(untheta(U))
    else:
        r=sum(x<=d for x in rv)
        R=unphi(unkappa(U,r),r)
    return tuple(lv[j-1] for j in L)+(1,)+tuple(rv[j-1] for j in R)

def inv_avoids(e):
    return all(0<=x<=i for i,x in enumerate(e)) and not any(e[i]==e[j]>e[k] for i in range(len(e)) for j in range(i+1,len(e)) for k in range(j+1,len(e)))
def invstats(e): return e.count(0),sum(i==x for i,x in enumerate(e)),rmin(e),len(e)-len(set(e))
def toinv(T):
    n=size(T)
    if n<=1:return (0,)*n
    if f(T)==1:
        e=toinv(unleaf_left(T));return (0,)+tuple(x+1 if x else 0 for x in e)
    S,(a,b)=contract(T);e=toinv(S);k=degree(S);j=k-b+1
    c=j-1-a; z=-1; out=[0]
    for x in e:
        if x:out.append(x+1)
        else:
            z+=1;out.append(int(z==c or z>=j))
    return tuple(out)
def frominv(e):
    n=len(e)
    if n==0:return EMPTY
    if n==1:return (0,((1,()),))
    S=frominv(tuple(max(0,x-1) for x in e[1:]))
    mask=[x for x in e[1:] if x<=1];k=len(mask);j=e.count(0)
    if j==k+1:return leaf_left(S)
    c=mask.index(1);assert c<j
    return insert(S,(j-1-c,k-j+1))

def check(nmax=7):
    for n in range(1,nmax+1):
        cnt=0;cc=0
        for P in permutations(range(1,n+1)):
            if not avoids(P):continue
            cnt+=1;T=phi(P)
            assert valid(T) and unphi(T)==P,(P,T)
            assert (rmin(P),lmin(P),rmax(P),asc(P),P[0],u(P))==(degree(T),depth(T),rho(T),len(leaves(T))-1,p(T),f(T)),(P,T)
            S=theta(T);assert untheta(S)==T and valid(S) and f(S)==min(p(T),f(T)+1) and (degree(S),rho(S),len(leaves(S)))==(degree(T),rho(T),len(leaves(T)))
            for d in range(u(P)+1):
                cc+=1;V=phi(P,d)
                assert valid(V) and unphi(V,d)==P and f(V)>=d
                assert (lmin(P),asc(P),P[0],rmax(P,d))==(depth(V),len(leaves(V))-1,p(V),rho(V)-D(V,d)),(P,d,V)
                if p(V)>d:
                    W=kappa(V,d);assert valid(W) and unkappa(W,d)==V and f(W)>d
                    assert (len(leaves(V)),rho(V)-D(V,d))==(len(leaves(W)),rho(W)-E(W,d)),(P,d,V,W)
            e=toinv(T);assert inv_avoids(e) and frominv(e)==T
            assert invstats(e)==(rmin(P),lmin(P),rmax(P),asc(P)),(P,e)
        print(n,cnt,cc,flush=True)
if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 7)
