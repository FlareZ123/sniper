"""Exact rational certificates for the generalized Kneser k=5,t=2 threshold."""
from itertools import combinations, product
from math import comb, prod, lcm
from fractions import Fraction as F

K = 5
def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def masks(n):
    return [sum(1<<i for i in a) for a in combinations(range(n), K)]

def edges_and_triples(n):
    """Cover every ordered connected component of size two or three up to relabeling."""
    S = masks(n)
    a = S[0]
    for o in (0,1):
        b = next(x for x in S if (a&x).bit_count()==o)
        yield (a,b)
        if n != 12:
            continue
        cells = (a&b, a&~b, b&~a, ((1<<n)-1)&~(a|b))
        seen = set()
        for c in S:
            if c in (a,b) or min((a&c).bit_count(),(b&c).bit_count()) >= 2:
                continue
            t = tuple((c&v).bit_count() for v in cells)
            if t not in seen:
                seen.add(t)
                yield (a,b,c)

def local(m,p,q,j,z):
    return sum((-1)**(j-l)*C(j,l)*C(p-l,z-l)*C(m-p-j+l,q-j-z+l)
               for l in range(j+1))

def coeffs(ms,p,q,js):
    c0,c1 = 1,0
    for m,a,b,j in zip(ms,p,q,js):
        z0,z1 = local(m,a,b,j,0),local(m,a,b,j,1)
        c0,c1 = c0*z0,c1*z0+c0*z1
    return c0,c1

def positive_definite(B):
    """Sylvester's criterion, exact fraction-free leading minors."""
    B = [list(row) for row in B]
    assert all(B[i][j]==B[j][i] for i in range(len(B)) for j in range(i))
    prev = 1
    for k in range(len(B)):
        p = B[k][k]
        assert p > 0, (k,p)
        for i in range(k+1,len(B)):
            for j in range(k+1,len(B)):
                num = p*B[i][j]-B[i][k]*B[k][j]
                assert num % prev == 0
                B[i][j] = num//prev
        prev = p

def certify(n,comp):
    # Residual vertices are common non-neighbors of all component vertices.
    ms = [sum(sum(((x>>i)&1)<<a for a,x in enumerate(comp)) == v
              for i in range(n)) for v in range(1<<len(comp))]
    types = [p for p in product(*(range(m+1) for m in ms))
             if sum(p)==K and all(sum(p[v] for v in range(len(ms)) if v>>a&1)>=2
                                  for a in range(len(comp)))]
    if n == 12:
        w,D = F(-13,5),F(189,10)
    else:
        w,D = {13:(F(-2),F(34)),14:(F(-7,5),F(56)),15:(F(-1),F(84))}[n]
    if len(comp)==2:
        s=F(1)
    else:
        n_edges=sum((a&b).bit_count()<2 for a,b in combinations(comp,2))
        s=F(2) if n_edges==3 else F(4,3)
    target=C(n-2,3)+1-len(comp)
    c=(D+s)/target
    scale=lcm(w.denominator,D.denominator,c.denominator)
    W0,DD,JJ=int(scale*w),int(scale*D),int(scale*c)
    blocks=0; largest=0
    for js in product(*(range(m//2+1) for m in ms)):
        ps=[p for p in types if all(j<=min(a,m-a) for m,a,j in zip(ms,p,js))]
        if not ps:
            continue
        d=[prod(C(m-2*j,a-j) for m,a,j in zip(ms,p,js)) for p in ps]
        B=[]
        for i,p in enumerate(ps):
            row=[]
            for j,q in enumerate(ps):
                a0,a1=coeffs(ms,p,q,js)
                x=d[i]*(W0*a0+scale*a1+(DD if i==j else 0))
                if not any(js):
                    x-=JJ*d[i]*d[j]
                row.append(x)
            B.append(row)
        positive_definite(B)
        blocks+=1
        largest=max(largest,len(ps))
    return blocks,largest

def main():
    for n in range(12,16):
        comps=list(edges_and_triples(n))
        ans=[certify(n,c) for c in comps]
        print(n,"component types",len(comps),"positive definite blocks",sum(x for x,y in ans),
              "largest block",max(y for x,y in ans))
    for n,q in [(12,4),(13,3),(14,3),(15,3),(16,2)]:
        N=C(n,5); T=N-C(n-2,3)
        d=C(n-5,5)+5*C(n-5,4)
        lams=[(-1)**j*(C(n-5-j,5-j)+5*C(n-5-j,4-j)-j*C(n-4-j,5-j)) for j in range(1,6)]
        g=d-max(lams)
        assert g*q*(N-q)>=N*T
        if n==16:
            assert 2*d-2>=T
    assert 2*(C(12,5)+5*C(12,4))>C(17,5)
    assert 4*C(7,2)+C(7,1)>C(9,3)
    print("All exact hitting, egg-cut, and endpoint inequalities passed.")

if __name__=="__main__":
    main()
