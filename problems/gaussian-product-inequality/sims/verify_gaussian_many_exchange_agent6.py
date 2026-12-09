"""Exact diagnostics for the rank-two and many-block exchange theorem."""
from functools import lru_cache
from itertools import product


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b):
            c[i+j]+=v*w
    return tuple(c)


def prod(ps):
    a=(1,)
    for p in ps:a=mul(a,p)
    return a


def sub(a,b):
    return tuple((a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b))))


def trim(a):
    a=list(a)
    while len(a)>1 and a[-1]==0:a.pop()
    return tuple(a)


def qi(n):return (1,)*n if n else (0,)

@lru_cache(None)
def G(n,r):
    if r<0 or r>n:return (0,)
    if r==0 or r==n:return (1,)
    a=G(n-1,r);b=G(n-1,r-1);d=n-r
    c=[0]*max(len(a),len(b)+d)
    for i,v in enumerate(a):c[i]+=v
    for i,v in enumerate(b):c[i+d]+=v
    return tuple(c)


def threshold(rs):
    K=sum(rs)
    return (K*K+sum(r*r for r in rs)+2*K-1)//(2*K)


def check(blocks,singles,x,y,slack):
    R=sum(r for C,r in blocks)+len(singles)
    N=x+y+R+slack
    def A(z):return prod([G(z+C,r) for C,r in blocks]+[qi(z+c) for c in singles])
    P=mul(A(x),G(N,y));Q=mul(A(y),G(N,x))
    D=sub(P,Q)
    assert min(D)>=0,(blocks,singles,x,y,slack)
    return D


def main():
    identities=rank2=many=0
    for r in range(2,7):
        for s in range(1,8):
            for C in range(s+r,s+r+5):
                for z in range(4):
                    L=mul(G(z+C-1,r),qi(z+s+r))
                    R=mul(G(z+C,r),qi(z+s))
                    rhs=(0,)*(z+s)+mul(qi(C-s-r),G(z+C-1,r-1))
                    assert trim(sub(L,R))==trim(rhs),(r,s,C,z)
                    identities+=1
    for k in range(2,12):
        for m in range(1,10):
            l=threshold([k,2]+[1]*m)
            for ell in (l,l+1):
                if ell>=5:
                    holes=[i for i in range(1,ell-k+1)]
                    holes+=list(range(ell+3,ell+3+m))
                    assert all(j*ell-4>=sum(holes[:j]) for j in range(1,m+1))
                for x,y,s in ((0,1,0),(1,2,0),(1,3,1),(2,3,0)):
                    D=check([(ell,k),(ell,2)],[ell]*m,x,y,s)
                    assert next(i for i,v in enumerate(D) if v)==x+1 and D[x+1]==1
                    rank2+=1
    for small in ((3,),(4,),(2,2),(2,3),(3,3),(2,2,2)):
        E=sum(r-1 for r in small);R=sum(small)
        W=(R*R+sum(r*r for r in small))//2
        for k,m,delta in product((2,5,10),(E-1,E+1),(0,1)):
            ell=max(W+1,threshold([k,*small]+[1]*m))+delta
            K=k+R+m
            holes=list(range(1,ell-k+1))+list(range(ell+R+1,ell+R+m+1))
            assert all(j*ell-W>=sum(holes[:j]) for j in range(1,m+1))
            for x,y,slack in ((0,1,0),(1,2,0),(1,3,1)):
                check([(ell,k)]+[(ell,r) for r in small],[ell]*m,x,y,slack)
                many+=1
            check([(ell,k)]+[(ell+i+1,r) for i,r in enumerate(small)],
                  [ell]*(E-1)+[ell+2]*(m-E+1),1,2,0)
            many+=1
    print('PASS',identities,'exchange identities;',rank2,'rank-two comparisons;',many,'many-block comparisons')


if __name__=='__main__':main()
