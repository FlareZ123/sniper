#!/usr/bin/env python3
"""Independent exact regression for the many-active-leg spider theorem.
No external packages; all coefficient and inequality checks are integers.
"""
from itertools import product
from random import Random


def add(*ps):
    n = max(map(len, ps))
    q = tuple(sum(p[i] for p in ps if i < len(p)) for i in range(n))
    return trim(q)


def trim(p):
    n = len(p)
    while n > 1 and p[n-1] == 0:
        n -= 1
    return tuple(p[:n])


def shift(p, k=1):
    return (0,)*k + p


def conv(p, q):
    z = [0]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        if a:
            for j, b in enumerate(q):
                if b:
                    z[i+j] += a*b
    return trim(z)


def mul(ps):
    z = (1,)
    for p in ps:
        z = conv(z, p)
    return z


def coef(p, i):
    return p[i] if 0 <= i < len(p) else 0


def lr(p, q):
    # Adjacent comparisons suffice on interval supports with ordered ends.
    a = [i for i, x in enumerate(p) if x]
    b = [i for i, x in enumerate(q) if x]
    if not a or not b:
        return True
    assert a == list(range(a[0], a[-1]+1))
    assert b == list(range(b[0], b[-1]+1))
    return a[0] <= b[0] and a[-1] <= b[-1] and all(
        coef(p,i)*coef(q,i+1) >= coef(p,i+1)*coef(q,i)
        for i in range(min(a[0],b[0]), max(a[-1],b[-1])))


def ulc(p,L):
    return all(p[i]*p[i]*i*(L-i) >= p[i-1]*p[i+1]*(i+1)*(L-i+1)
               for i in range(1,len(p)-1))


def e_num(p,j,fixed):
    # expected legal extensions = numerator/denominator
    assert coef(p,j)>0
    return (j+1-fixed)*coef(p,j+1),p[j]


def ext_diff(p,j,f,q,k,g,bound):
    a,b=e_num(p,j,f);c,d=e_num(q,k,g)
    assert abs(a*d-b*c)<=bound*b*d,(p,q,j,k,bound,a,b,c,d)


def tables(Lmax):
    H=[(1,),(1,1),(1,2)]
    for L in range(3,Lmax+1):
        H.append(add(H[-1],shift(H[-2]),shift(H[-3],2)))
    K=[(1,),(1,)]+[add(H[L-1],shift(H[L-2])) for L in range(2,Lmax+1)]
    J=[(0,),(0,)]+[shift(H[L-2]) for L in range(2,Lmax+1)]
    return H,K,J


def valid(bits,hub):
    # hub=0 means selected, hub=1 omitted, bit=1 means omitted
    n=len(bits);x=(hub,)+tuple(bits)
    return all(not all(x[v-1:min(n,v+1)+1]) for v in range(1,n+1))


def test_legs(H,K,J):
    exact_configs=blocked=0
    for L in range(1,13):
        hs=[0]*(L+1);ks=[0]*(L+1);js=[0]*(L+1)
        for bits in product(range(2),repeat=L):
            j=sum(bits);exact_configs+=1
            if valid(bits,0):
                hs[j]+=1
                forbidden=0
                for i,x in enumerate(bits):
                    if not x:
                        new=bits[:i]+(1,)+bits[i+1:]
                        forbidden+=not valid(new,0)
                assert forbidden<=j
                blocked+=1
            if valid(bits,1):
                ks[j]+=1
                if bits[0]:js[j]+=1
        assert trim(hs)==H[L] and trim(ks)==K[L] and trim(js)==J[L]
    rows=0
    for L in range(1,len(H)):
        h,k,z=H[L],K[L],J[L]
        assert ulc(h,L) and ulc(k,L)
        assert lr(k,h) and lr(h,shift(k,2))
        if L>=2: assert lr(k,z) and lr(z,shift(k))
        for p,fixed in ((h,0),(k,0),(z,1)):
            for j in range(len(p)-1):
                if p[j] and p[j+1]:
                    ext_diff(p,j,fixed,p,j+1,fixed,8);rows+=1
        for j in range(len(k)):
            if k[j]:ext_diff(h,j,0,k,j,0,5);rows+=1
            if coef(z,j)>0:ext_diff(k,j,0,z,j,1,3);rows+=1
    print('leg bitstrings',exact_configs,'; blocked bound configurations',blocked,
          '; local expectation checks',rows,flush=True)


def test_replacement(H,K,J):
    rng=Random(41230);rows=0
    for _ in range(250):
        lengths=[rng.randint(1,45) for _ in range(rng.randint(1,9))]
        l=lengths.pop()
        for kind in (0,1):
            if kind==1 and l==1:continue
            # Other legs independently H, K or J with nonzero support.
            factors=[];fixed=0
            for L in lengths:
                ty=rng.randrange(2+(L>=2));factors.append((H,K,J)[ty][L]);fixed+=ty==2
            w=mul(factors)
            if kind==0:
                p=conv(H[l],w);q=conv(K[l],w);f=g=fixed;bd=40
            else:
                p=conv(K[l],w);q=conv(J[l],w);f=fixed;g=fixed+1;bd=20
            for j in range(max(len(p),len(q))):
                if coef(p,j) and coef(q,j):
                    ext_diff(p,j,f,q,j,g,bd);rows+=1
    print('global one-leg replacement expectation checks',rows,flush=True)


def test_spider(lengths,H,K,J):
    N=sum(lengths);k=sum(L!=2 for L in lengths);b=lengths.count(2)
    U=mul(H[L] for L in lengths);K0=mul(K[L] for L in lengths);Z=mul(J[L] for L in lengths)
    V=trim(tuple(coef(K0,i)-coef(Z,i) for i in range(len(K0))))
    assert min(V)>=0 and lr(V,U) and ulc(U,N)
    R=add(U,shift(V));M=max(i for i,x in enumerate(U) if x==max(U))
    low=3*(N+2)//11
    assert all(R[i]>R[i-1] for i in range(1,low+1))
    assert all(coef(R,i)>=coef(R,i+1) for i in range(M+1,len(R)))
    rows=0
    for j in range((N+3)//4,len(U)):
        assert coef(K0,j)*22**k<=U[j]*21**k
        assert coef(Z,j)*2**b<=coef(K0,j)
        rows+=1
    for i in range(low+1,M+1):
        j=i-2;assert 4*j>=N
        num=coef(V,j)*U[j+1]-coef(V,j+1)*U[j]
        assert num>=0
        assert N*num*22**k<=(328*k+168)*21**k*U[j]*U[j+1]
        assert R[i]**2>coef(R,i-1)*coef(R,i+1)
        rows+=1
    assert max(R)>0
    mode=max(i for i,x in enumerate(R) if x==max(R))
    assert all(R[i-1]<=R[i] for i in range(1,mode+1))
    assert all(R[i]>=R[i+1] for i in range(mode,len(R)-1))
    return N,k,b,rows,M,mode


if __name__=='__main__':
    assert 21*328<328*230+168
    assert 2*(328*230+168)*21**230*10 < 39*22**230
    assert 40*230*231 >= 39*(232)**2
    H,K,J=tables(250)
    test_legs(H,K,J);test_replacement(H,K,J)
    rng=Random(4109)
    tests=[[1]*230,[3]*230,[4]*230,[2]*300+[3]*230,
           [2]*500+[1]*230,[2]*260+[4]*229+[7],
           [rng.choice([1,3,4,5,7,9]) for _ in range(240)],
           [2]*100+[rng.choice([3,4,5,7,12]) for _ in range(230)]]
    for ls in tests:print('large spider (N,active,b,checks,U-mode,R-mode):',test_spider(ls,H,K,J),flush=True)
    print('PASS')
