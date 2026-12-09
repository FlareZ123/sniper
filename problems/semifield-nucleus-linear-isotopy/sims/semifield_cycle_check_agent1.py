"""Independent exact sanity checks for the odd-cycle cross-product theorem.
No external libraries. Finite tests are not the all-order proof.
"""
from itertools import product
from random import Random

rng = Random(20261202)


def rank(a, p):
    a = [list(row) for row in a]
    r = 0
    for j in range(len(a[0])):
        k = next((k for k in range(r, len(a)) if a[k][j] % p), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        v = pow(a[r][j] % p, -1, p)
        a[r] = [v*x % p for x in a[r]]
        for k in range(r+1, len(a)):
            v = a[k][j] % p
            if v:
                a[k] = [(x-v*y) % p for x, y in zip(a[k], a[r])]
        r += 1
        if r == len(a):
            break
    return r


def mm(a,b,p):
    return [[sum(x*y for x,y in zip(row,col))%p for col in zip(*b)] for row in a]


def skew(v):
    x,y,z=v
    return [[0,-z,y],[z,0,-x],[-y,x,0]]


def transpose(a):
    return list(map(list,zip(*a)))


def rank_form(n,p,cs,forms):
    a=[[0]*(3*n) for _ in range(3*n)]
    for i, v in forms.items():
        j=(i+1)%n
        d=mm(skew(v),cs[i],p)
        for r in range(3):
            for s in range(3):
                a[3*i+r][3*j+s]=d[r][s]
                a[3*j+s][3*i+r]=d[r][s]
    return rank(a,p)


def local_test(n,p):
    cs=[]
    for _ in range(n):
        while True:
            c=[[rng.randrange(p) for _ in range(3)] for _ in range(3)]
            if rank(c,p)==3:
                cs.append(c);break
    vs=[v for v in product(range(p),repeat=3) if any(v)]
    single=adjacent=wide=0
    for i in range(n):
        for v in vs:
            assert rank_form(n,p,cs,{i:v})==4
            single+=1
        j=(i+1)%n
        for v,w in product(vs,repeat=2):
            # At the common vertex, the two image planes coincide iff
            # the horizontal concatenation has rank 2.
            l=transpose(mm(skew(v),cs[i],p))
            r=mm(skew(w),cs[j],p)
            pr=rank([a+b for a,b in zip(l,r)],p)
            assert pr in (2,3)
            assert rank_form(n,p,cs,{i:v,j:w})==2*pr
            adjacent+=1
    for _ in range(1200):
        ids=rng.sample(range(n),rng.randrange(2,n+1))
        if not any((i-j)%n not in (0,1,n-1) for i in ids for j in ids):
            continue
        fs={i:rng.choice(vs) for i in ids}
        assert rank_form(n,p,cs,fs)>=8
        wide+=1
    print(f'n={n} p={p}: {single} single, {adjacent} adjacent, {wide} disjoint-support tests PASS')


def f9_example():
    # Independent integer polynomial arithmetic over F3[t]/(t^6+t+2).
    def digits(a):
        return [(a//3**i)%3 for i in range(6)]
    def enc(a):
        return sum((x%3)*3**i for i,x in enumerate(a))
    def add(a,b):
        return enc([x+y for x,y in zip(digits(a),digits(b))])
    def mul(a,b):
        c=[0]*11
        for i,x in enumerate(digits(a)):
            for j,y in enumerate(digits(b)):
                c[i+j]+=x*y
        for i in range(10,5,-1):
            c[i-6]-=2*c[i];c[i-5]-=c[i]
        return enc(c[:6])
    def pw(a,e):
        r=1
        while e:
            if e&1:r=mul(r,a)
            a=mul(a,a);e//=2
        return r
    assert all(pw(a,728)==1 for a in range(1,729))
    rho=9
    assert pw(rho,364)==1 and all(pw(rho,364//d)!=1 for d in (2,7,13))
    a,b,c=131,231,231
    roots=[pw(rho,i) for i in (1,9,81)]
    assert roots==[9,55,149]
    assert all(pw(x,9)==x for x in (a,b,c))
    for r in roots:
        assert add(add(pw(r,3),mul(b,pw(r,2))),add(mul(mul(a,c),r),mul(a,a)))==0
    ds=lambda es:{(i-j)%364 for i in es for j in es if i!=j}
    assert ds([3,27,243]).isdisjoint(ds([1,9,81]))
    # Analytic uniform witness: the quotient order is s^2+s+1,
    # and p has order exactly 3k in its multiplicative group.
    for p in (3,5,7,11,13):
        for k in range(1,13):
            s=p**k;v=s*s+s+1
            assert pow(p,3*k,v)==1
            assert all(pow(p,j,v)!=1 for j in range(1,3*k))
    print('F9 coefficients/spectra and 60 uniform quotient orders PASS')

if __name__=='__main__':
    f9_example()
    local_test(5,3)
    local_test(7,3)
