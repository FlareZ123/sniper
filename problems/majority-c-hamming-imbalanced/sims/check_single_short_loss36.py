"""Exact finite load-state regressions and explicit special-block constructions.

The theorem is unbounded, analytic. Finite tests are not a proof.
"""
from fractions import Fraction
from itertools import combinations


def data(h,r,m):
    a=h-r
    k=h-m+1
    assert 2<=m<h and 1<=r<h and a<m
    if r<m:
        C=m*k
        G,s=divmod(r,k)
        bound=0
    else:
        C=r*(a+1)
        G,s=divmod(m,a+1)
        bound=(2 if a==2 else 1) if s==a else 0
    T=r*m-C*G
    gamma=min([Fraction(C-h)]+[Fraction(C-r)-Fraction(a,a-j)*(Fraction(C,j+1)-r) for j in range(1,a)])
    assert gamma>0
    if a>=2:
        assert gamma==min(C-h,Fraction(C*(a-2)+2*r,2*(a-1)))
    if r<m:
        assert 2*gamma>T
        assert m*s-(m-1)*(k-1)<(m-r)*(m-1)
    else:
        assert gamma== (Fraction(a*r,2) if a>=2 else r-1)
        if a==2 and s==a: assert 2*gamma==T
    return G,bound,gamma,T


def loss(loads,h,r):
    return sum(max(0,(w-r+h-1)//h) for w in loads)


def search(h,r,m):
    """All support multisets, compressed only by permuting layer loads.
    Each update adds one crossing row on an arbitrary subset of layers.
    Future minimal capacities depend only on current loads, so this state
    compression does not exclude any minimum-weight incidence profile.
    The preceding unbounded gamma bound limits optimum losses to <=2.
    """
    G,bound,gamma,T=data(h,r,m)
    lim=int(T//gamma)
    assert lim<=2
    states={(0,)*m}
    found=set()
    count=1
    choices=[(h+1-u,inds) for u in range(2,m+1) for inds in combinations(range(m),u)]
    for X in range(1,G+lim+1):
        nxt=set()
        for loads in states:
            for q,inds in choices:
                w=list(loads)
                for i in inds: w[i]+=q
                z=tuple(sorted(w))
                if loss(z,h,r)<=lim: nxt.add(z)
        states=nxt
        count+=len(states)
        for z in states:
            L=loss(z,h,r)
            assert X-L<=G,(h,r,m,X,z)
            if X-L==G:
                found.add(L)
                assert L<=bound,(h,r,m,X,z)
    assert found==set(range(bound+1)),(h,r,m,found,bound)
    return count


def construct(a,r,t,p,L):
    h=r+a
    m=t*(a+1)+a
    assert r>=m and t>=1 and p>=1
    n=p*h+r
    base=(p-1)*h
    special=list(range(base,n))
    colors={}
    def add(vertices,label):
        for v in vertices:
            assert v not in colors
            colors[v]=label
    for y in range(m):
        for i in range(p-1):
            add(((x,y) for x in range(i*h,(i+1)*h)),('fixed',i,y))
    if L==0:
        groups=[list(range(i*(a+1),(i+1)*(a+1))) for i in range(t)]
    elif L==1:
        # t+1 groups; first and second meet at layer a, then disjoint.
        groups=[list(range(a+1))]+[list(range(a+i*(a+1),a+(i+1)*(a+1))) for i in range(t)]
        assert groups[-1][-1]==m-1
    elif L==2 and a==2:
        groups=[list(range(3*i,3*i+3)) for i in range(t)]
    else:
        raise ValueError(L)
    for i,Y in enumerate(groups):
        U=special[r:2*r] if L==1 and i==1 else special[:r]
        add(((x,y) for x in U for y in Y),('cross',i))
    if L==1:
        add(((x,a) for x in special[2*r:]),('cross',0))
    if L==2:
        Y=[m-2,m-1]
        for i in range(2):
            U=special[i*(r+1):(i+1)*(r+1)]
            add(((x,y) for x in U for y in Y),('pair',i))
    for y in range(m):
        left=[(x,y) for x in special if (x,y) not in colors]
        if left:
            assert len(left)>=h
            add(left,('local',y))
    assert len(colors)==n*m
    # In a product of two cliques, count each color in its row and column.
    from collections import Counter,defaultdict
    xc=Counter((x,c) for (x,y),c in colors.items())
    yc=Counter((y,c) for (x,y),c in colors.items())
    layers=defaultdict(set)
    for (x,y),c in colors.items():
        assert xc[x,c]+yc[y,c]-2>=h-1
        layers[c].add(y)
    assert len(layers)==p*m+t
    assert p*m-sum(len(Y)==1 for Y in layers.values())==L
    # Majority realization: special line plus fixed h-cliques; exact degrees.
    S=h+r+m
    D=S+h-1
    assert S+(h+r-1)+2*h+(m-1)==2*D
    assert (h+r)*(h+1)**2==h*((h+r)*(h+2)+1)+r
    return len(colors)


def main():
    profiles=0
    states=0
    searches=0
    for h in range(3,51):
        for m in range(2,h):
            for r in range(h-m+1,h):
                data(h,r,m)
                profiles+=1
                if h<=10 and m<=7:
                    states+=search(h,r,m)
                    searches+=1
    constructions=vertices=0
    for a in range(1,9):
        for t in range(1,4):
            m=t*(a+1)+a
            for r in range(m,m+4):
                for p in (1,2,4):
                    for L in range(3 if a==2 else 2):
                        vertices+=construct(a,r,t,p,L)
                        constructions+=1
    print(f'PASS: {profiles} exact scalar profiles; {searches} complete small load-state searches ({states} states); {constructions} explicit optimal partitions ({vertices} vertices).')

if __name__=='__main__':
    main()
