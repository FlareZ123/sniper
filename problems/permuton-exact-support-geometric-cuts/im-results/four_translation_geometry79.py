from itertools import product

def check(p,q,r):
    # p,q,r are doubled so all endpoints integral, all tests at half-cell midpoints
    d=p+q+r; a=3*p+2*q+3*r; theta=p+q+2*r
    c=(3*a+theta)//2; b=c-d; L=a+b+c
    assert 2*c==3*a+theta and 0<2*d<a<b<c<a+b<b+c<L
    # source sheet maps (cell index maps equal midpoint translations)
    def A(x): return x+b+c if x<a else x-a if x<a+b else x
    def B(x): return x if x<c else x-d if x<c+a else x-a
    inc=[[] for _ in range(L)]
    for x in range(L):
        assert 0<=A(x)<L and 0<=B(x)<L and A(x)!=B(x)
        inc[A(x)].append((x,1));inc[B(x)].append((x,-1))
    for y,pair in enumerate(inc):
        assert len(pair)==2
        expected=[(y+a,1),(y,-1)] if y<b else [(y,-1),(y+d,-1)] if y<c else [(y+d,-1),(y+a,-1)] if y<a+b else [(y,1),(y+a,-1)] if y<b+c else [(y-b-c,1),(y,1)]
        assert sorted(pair)==sorted(expected)
    X=p+q;Y=p+r;Z=q+r
    T=lambda z:(z+theta)%a
    def first(z):return T(z) if T(z)<2*d else T(T(z))
    S=lambda z:z+Y+Z if z<X else z+Z-X if z<X+Y else z-X-Y
    for z in range(2*d,a):assert Z<=T(z)<Y+Z
    for z in range(2*d):assert first(z)==S(z) and 0<=S(z)<2*d
    assert sorted(S(z) for z in range(2*d))==list(range(2*d))
    def V(z):
        t=(z-q)%(2*d)
        if t<2*r:return (q+(t+r)%(2*r))%(2*d)
        if t<2*r+2*p:return (q+2*r+(t-2*r+p)%(2*p))%(2*d)
        return (q+2*r+2*p+(t-2*r-2*p+q)%(2*q))%(2*d)
    for z in range(d):assert V(S(z))==S(z+d) and V(S(z+d))==S(z)
    return L,a,2*d

if __name__=='__main__':
    totals=[0,0,0];count=0
    for p,q,r in product(range(1,11),repeat=3):
        count+=1
        for i,k in enumerate(check(2*p,2*q,2*r)):totals[i]+=k
    print('triples',count,'source/column cells',totals[0],'rotation cells',totals[1],'first-return cells',totals[2])
