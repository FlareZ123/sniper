#!/usr/bin/env python3
"""Independent exact enumeration for the tripartite spectral distance problem.
All polynomial, root-count, and comparison arithmetic is integer arithmetic.
"""
from itertools import permutations, product, combinations
from functools import lru_cache
from math import comb
from collections import defaultdict

D=10000

def edges(n): return list(combinations(range(n),2))

def mat(n,mask):
    a=[[0]*n for _ in range(n)]
    for i,(u,v) in enumerate(edges(n)):
        if mask>>i&1: a[u][v]=a[v][u]=1
    return a

def canonical(a):
    n=len(a); by=defaultdict(list)
    for i,r in enumerate(a): by[sum(r)].append(i)
    groups=[by[d] for d in sorted(by)]
    E=edges(n); best=None
    for p0 in product(*(permutations(g) for g in groups)):
        p=sum(p0,()); m=sum(a[p[u]][p[v]]<<i for i,(u,v) in enumerate(E))
        if best is None or m<best: best=m
    return best

def all_unlabeled(nmax):
    old={0}
    for n in range(2,nmax+1):
        new=set()
        for m in old:
            a0=mat(n-1,m)
            for ext in range(1<<(n-1)):
                adj=[r+[ext>>j&1] for j,r in enumerate(a0)]
                adj.append([ext>>j&1 for j in range(n-1)]+[0])
                new.add(canonical(adj))
        old=new
        print('unlabeled',n,len(old),flush=True)
        yield n,old

def charpoly(a):
    # Faddeev-LeVerrier, not determinant expansion or a floating eigenvalue computation.
    n=len(a); B=[[int(i==j) for j in range(n)] for i in range(n)]; c=[1]
    for k in range(1,n+1):
        B=[[sum(a[i][u]*B[u][j] for u in range(n)) for j in range(n)] for i in range(n)]
        v=-sum(B[i][i] for i in range(n)); q,r=divmod(v,k); assert r==0
        c.append(q)
        for i in range(n): B[i][i]+=q
    return tuple(c)

def nonzero(c):
    while len(c)>1 and c[-1]==0: c=c[:-1]
    return c

def signs(c):
    s=[v>0 for v in c if v]
    return sum(a!=b for a,b in zip(s,s[1:]))

@lru_cache(maxsize=600000)
def above(c,t,d=D):
    # Descartes is exact for real-rooted p. Q(X)=d^degree*p((X+t)/d).
    k=len(c)-1
    q=[sum(c[i]*comb(k-i,j)*t**(k-i-j)*d**i for i in range(k-j+1)) for j in range(k+1)]
    return signs(q)

def below(c,t,d=D):
    k=len(c)-1
    return above(tuple(v*(-1)**i for i,v in enumerate(c)),-t,d)

@lru_cache(maxsize=100000)
def root_interval(c,j,bound,d=D):
    # jth largest root, strict > criterion, [lo,hi].
    lo=-bound*d; hi=bound*d
    assert above(c,lo,d)>=j and above(c,hi,d)<j
    while hi-lo>1:
        mid=(lo+hi)//2
        if above(c,mid,d)>=j: lo=mid
        else: hi=mid
    return lo,hi

def abs_int(lo,hi,t=0):
    return max(0,lo-t,t-hi),max(abs(lo-t),abs(hi-t))

def retained(c,bound):
    k=len(c)-1; assert above(c,0)>=1 and below(c,0)>=2
    return [abs_int(*root_interval(c,j,bound)) for j in range(2,k-1)]

def rank_cert():
    J=[[int(i==4 or j==4 or abs(i-j)==1) if i!=j else 0 for j in range(5)] for i in range(5)]
    C=[[int((i-j)%5 in (1,4)) for j in range(5)] for i in range(5)]
    jm=canonical(J); cm=canonical(C)
    for n,reps in all_unlabeled(7):
        if n<5: continue
        minima=[10**30]*3; ct=0; exc=[]
        for m in reps:
            c=charpoly(mat(n,m))
            if c[-1]==0: continue
            ct+=1; l=[a for a,b in retained(c,n)]
            sq=sum(a*a for a in l); ab=sum(l); mx=max(l)
            minima=[min(a,b) for a,b in zip(minima,(sq,ab,mx))]
            if n==5 and m not in (jm,cm):
                assert 100*sq>79*D*D and 3*mx>2*D,(m,c,l)
            if n>=6: assert 100*sq>79*D*D and 3*ab>4*D,(n,m,c,l)
            if n==5 and m==cm:
                assert above(c,0)==3 and 4*sq>3*D*D and 6*ab>4*D
                assert 100*(3*sq+ab*ab)>237*D*D
            if n==5 and m in (jm,cm): exc.append((m,c,l))
        print('rank_cert',n,ct,minima,'exceptions',exc,flush=True)
    col=[sum(J[i][j]<<i for i in range(5)) for j in range(5)]
    nondup=0; rankfive=0
    for m in range(32):
        a=[r+[m>>j&1] for j,r in enumerate(J)]+[[m>>j&1 for j in range(5)]+[0]]
        c=nonzero(charpoly(a))
        if len(c)!=6: continue
        rankfive+=1
        if m==0 or m in col: continue
        nondup+=1; l=[x for x,y in retained(c,6)]
        assert 100*sum(x*x for x in l)>79*D*D and 3*max(l)>2*D,(m,c,l)
    assert rankfive==12 and nondup==6
    print('J extensions',rankfive,nondup)
    for w in [(2,1,1,1,1),(1,2,1,1,1),(1,3,1,1,1),(1,4,1,1,1),(1,2,2,1,1)]:
        c=nonzero(charpoly([[J[i][j]*w[j] for j in range(5)] for i in range(5)])); l=[x for x,y in retained(c,sum(w))]
        print('J weighted',w,l,sum(x*x for x in l))
        assert 3*max(l)>2*D
        if w in [(2,1,1,1,1),(1,4,1,1,1),(1,2,2,1,1)]: assert 100*sum(x*x for x in l)>79*D*D
        if w==(1,3,1,1,1): assert 4*sum(x*x for x in l)>3*D*D
        if w==(1,2,1,1,1): assert 100*sum(x*x for x in l)>72*D*D
    print('rank certificate PASS',flush=True)

BASE=[[(0,1),(0,2),(1,2)],[(0,1),(0,2),(1,2),(0,3)],[(0,1),(0,2),(1,2),(0,3),(2,4)],[(0,1),(0,2),(1,2),(0,3),(2,4),(3,4)]]

def weighted_poly(typ,w):
    n=len(w); a=[[0]*n for _ in range(n)]
    for i,j in BASE[typ]:a[i][j]=w[j];a[j][i]=w[i]
    return nonzero(charpoly(a))

def fast_poly(typ,w):
    a,b,c=w[:3]; S=a*b+a*c+b*c; P=a*b*c
    if typ==0:return (1,0,-S,-2*P)
    d=w[3]; S+=a*d
    if typ==1:r=a*b*c*d
    elif typ==2:
        e=w[4];S+=c*e;r=a*c*(b*d+b*e+d*e)
    else:
        e=w[4]; S+=c*e+d*e;r=b*(a*c*d+a*c*e+a*d*e+c*d*e)
    return (1,0,-S,-2*P,r)

def ev(c,t,d=1):return sum(v*t**(len(c)-1-i)*d**i for i,v in enumerate(c))

def values(typ,n,w,bound=None):
    c=fast_poly(typ,w); assert c==weighted_poly(typ,w)
    k=len(c)-1; np=above(c,0); assert np==k-2
    targets=[2*n]+[0]*(np-1)+[-n,-n]
    pairs=[abs_int(*root_interval(c,j,3*n+1),t*D) for j,t in enumerate(targets,1)]
    return (sum(a for a,b in pairs),sum(b for a,b in pairs),sum(a*a for a,b in pairs),sum(b*b for a,b in pairs))

def finite_cert():
    for n in range(3,13):
        H=values(1,n,(n-1,n,n,1)); J=values(0,n,(n-1,n,n+1)); assert H[1]<J[0] and H[3]<J[2]
        assert 3*J[1]<4*D and 4*J[3]<3*D*D
        near=[]; tested=[0]*4; kept=[0]*4
        # All positive bag sizes, sum<=3n (rest isolates). Symmetries are actual automorphisms.
        for typ,k in enumerate((3,4,5,5)):
            for sep in combinations(range(1,3*n+1),k):
                w=tuple(b-a for a,b in zip((0,)+sep,sep))
                if typ==0 and not w[0]<=w[1]<=w[2]:continue
                if typ==1 and w[1]>w[2]:continue
                if typ==0 and w in ((n,n,n),(n-1,n,n+1)):continue
                if typ==1 and w==(n-1,n,n,1):continue
                tested[typ]+=1
                a,b,c=w[:3]
                if 2*a*b*c<=2*n**3-6*n*n+2*n-1:continue
                P=fast_poly(typ,w)
                # Necessary eigenvalue bounds for either distance <= J.
                if above(P,8*n-3,4)!=1:continue
                if above(P,3,4)>1:continue
                if below(P,-4*n-3,4)>0:continue
                if below(P,-4*n+3,4)!=2:continue
                kept[typ]+=1
                v=values(typ,n,w)
                if not(v[0]>J[1] and v[2]>J[3]): near.append((typ,w,v,J))
        print('finite',n,'test',tested,'kept',kept,'J',J,'nonexcluded',near,flush=True)
        assert not near
    print('finite certificate PASS',flush=True)

def diffs(v):
    r=[]
    while v:r.append(v[0]);v=[b-a for a,b in zip(v,v[1:])]
    return r

def signcheck(typ,xyz,t,d,sign,degree):
    x,y,z=xyz
    v=[]
    for n in range(13,13+degree+1):
        w=(n+x,n+y,n+z)+((1,) if typ else ())
        P=fast_poly(typ,w);v.append(sign*ev(P,t(n),d))
    a=diffs(v)
    return a[0]>0 and min(a)>=0,a

def low_rank_cert():
    P=[[int((min(i,j),max(i,j)) in BASE[1]) for j in range(4)] for i in range(4)]
    inv=[[0,0,0,1],[0,0,1,-1],[0,1,0,-1],[1,-1,-1,2]]
    assert [[sum(P[i][k]*inv[k][j] for k in range(4)) for j in range(4)] for i in range(4)]==[[int(i==j) for j in range(4)] for i in range(4)]
    def bil(u,v):return sum(u[i]*inv[i][j]*v[j] for i in range(4) for j in range(4))
    masks=[tuple(m>>i&1 for i in range(4)) for m in range(16)]
    valid=[u for u in masks if bil(u,u)==0]
    cols=[tuple(P[i][j] for i in range(4)) for j in range(4)]
    extras=[u for u in valid if u not in cols and any(u)]
    assert len(valid)==9 and set(extras)=={masks[i] for i in (2,4,10,12)}
    compat=0
    for u,v in combinations(extras,2):
        d=bil(u,v)
        if d not in (0,1):continue
        compat+=1
        a=[r+[u[i],v[i]] for i,r in enumerate(P)]+[list(u)+[0,d],list(v)+[d,0]]
        assert above(charpoly(a),3,4)>=2
    assert compat==4
    print('low rank types',len(valid),'extra compatible pairs',compat)
    for t in range(4):
        k=(3,4,5,5)[t]
        for w in product(range(1,4),repeat=k):assert fast_poly(t,w)==weighted_poly(t,w)
    print('low rank certificate PASS',flush=True)

def infinite_cert():
    for typ,w in [(1,(5,5,5,2)),(2,(5,5,5,1,1)),(3,(5,5,5,1,1)),(1,(3,3,3,1))]:
        p=weighted_poly(typ,w);q=3 if w[0]==5 else 2;r=4 if w[0]==5 else 5
        assert above(p,q,r)>=2,(typ,w,p)
    failures=[];ct=[0]*5
    for xyz in product(range(-10,12),repeat=3):
        x,y,z=xyz;s=x+y+z
        checks=[]
        if s==0 and tuple(sorted(xyz)) not in ((0,0,0),(-1,0,1)):
            checks += [(0,lambda n:-4*n-3,4,1,1,0),(0,lambda n:-4*n+3,4,1,1,0)]
        if s==-1:
            checks += [(0,lambda n:-5*n+3,5,1,1,1)]
            if not (x==-1 and y==z==0):
                checks += [(1,lambda n:-2*n-1,2,-1,2,2),(1,lambda n:-2*n+1,2,-1,2,2),(1,lambda n:6*n-1,3,1,3,3)]
        if s<=-2:
            checks += [(1,lambda n:8*n-3,4,1,3,4)]
        for typ,t,d,sign,deg,i in checks:
            ok,a=signcheck(typ,xyz,t,d,sign,deg)
            ct[i]+=1
            if not ok:failures.append((i,xyz,a))
    print('infinite tests',ct,'failures',len(failures),failures[:30],flush=True)
    assert not failures
    print('infinite certificate PASS',flush=True)

if __name__=='__main__':
    import sys
    for name in sys.argv[1:] or ['rank','low_rank','finite','infinite']:
        globals()[name+'_cert']()
