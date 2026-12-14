"""Exact constructor for (r+2,3,1^(s-1))/(2). Python stdlib only."""
from fractions import Fraction as F
from math import comb, factorial, prod


def cap(r, s):
    return max(r, s, 3) - 1 + int((r == s and r >= 3) or (r, s) in ((3, 1), (3, 2)))


def coeff(r, s):
    n, p = r + s, r * s
    a = (r * (r - 1) + s * (s - 1)) // 2
    q2 = F(1, n + 2)
    q1 = F(a, (n + 1) * (n + 2)) - F(1, n + 1) - F(1, 2)
    q0 = F(2*n*(n+1) + p*(2*n+1) + p*p, n*(n+1)*(n+2))
    p2 = F(1, 2) - F(1, (r+1)*(r+2)) - F(1, s+2) + F(1, (r+1)*(s+1)) - q2/(s+1)
    p1 = F(1, 2) - F(r-1, (r+1)*(r+2)) + F(s-1, (s+1)*(s+2)) - F(2, (r+1)*(s+1)) - q1/(s+1)
    p0 = F(r, (r+1)*(r+2)) + F(2, (s+1)*(s+2)) + F(1, (r+1)*(s+1)) - q0/(s+1)
    return p2, p1, p0


def construct(r, s):
    K, n = cap(r, s), r+s
    C = (n+1)*(n+2)*comb(n,s)
    coeffs = tuple(C*v for v in coeff(r,s))
    assert all(v.denominator == 1 for v in coeffs)
    L, M, D = map(int, coeffs)
    words = []  # missing pole k, replacement shifts, multiplicity
    H0 = (r+1)*r*s
    q, z = divmod(H0,K**3); a,z = divmod(z,K*K); b,c = divmod(z,K)
    for i,j,z,m in [(K,K,K,q),(K,K,a,int(a>0)),(K,b,1,int(b>0)),(c,1,1,int(c>0))]:
        if m:
            words.append((0,(i,j,z),m)); L-=m; M-=m*(i+j+z); D-=m*(i*j+i*z+j*z)
    for k in range(1,min(r,s)):
        H = H0*comb(r-1,k)*comb(s-1,k)
        if (r,s) == (4,2):
            assert k == 1 and H == 120
            words.append((1,(0,0,3),60)); L-=60; M-=120; D+=120
            continue
        q,z = divmod(H,k*k); a,b = divmod(z,k)
        for i,j,c in [(0,0,q),(0,k-a,int(a>0)),(k-b,k-1,int(b>0))]:
            if c:
                words.append((k,(i,j,k+1),c)); L-=c; M-=c*(i+j+1); D-=c*(i*j+i+j-k)
    assert D >= 0, (r,s,L,M,D)
    q,z = divmod(D,K*K); a,b = divmod(z,K)
    pairs = [(K,K,q),(K,a,int(a>0)),(1,b,int(b>0))]
    for i,j,c in pairs:
        L-=c; M-=c*(i+j)
    assert M >= 0, (r,s,L,M)
    q,b = divmod(M,K); pairs.extend([(0,K,q),(0,b,int(b>0))]); L-=q+int(b>0)
    assert L >= 0, (r,s,L)
    pairs.append((0,0,L))
    # Independently reassemble all residues and polynomial coefficients.
    residues = [0]*min(r,s); restored = [0,0,0]
    for k,(i,j,z),m in words:
        assert 0 <= k < len(residues) and 0 <= min(i,j,z) <= max(i,j,z) <= K and m > 0
        a1,a2 = i+j+z,i*j+i*z+j*z
        residues[k] += m*(i-k)*(j-k)*(z-k)
        restored[0] += m; restored[1] += m*(a1-k); restored[2] += m*(a2-k*(a1-k))
    for i,j,m in pairs:
        assert 0 <= i <= K and 0 <= j <= K and m >= 0
        restored[0] += m; restored[1] += m*(i+j); restored[2] += m*i*j
    assert tuple(restored) == coeffs
    assert residues == [H0*comb(r-1,k)*comb(s-1,k) for k in range(min(r,s))]
    return K,words,pairs


def literal(r,s,t):
    f = lambda j,v: comb(v+j-1,j) if v else 0
    return sum((f(r,t)-f(r,t-v))*sum(f(s,t)-f(s,t-u) for u in range(1,v+1)) for v in range(1,t+1))


def eval_words(r,s,t,words,pairs):
    arms = list(range(r))+list(range(s))
    base = prod(t+i for i in arms)
    out = sum(m*base*(t+i)*(t+j) for i,j,m in pairs)
    for k,w,m in words:
        rest = arms.copy(); rest.remove(k)
        out += m*prod(t+i for i in rest)*prod(t+i for i in w)
    return out

# Small exact bivariate polynomial implementation, checking the all-order bound.
def add(a,b):
    c=a.copy()
    for k,v in b.items(): c[k]=c.get(k,0)+v
    return {k:v for k,v in c.items() if v}
def mul(a,b):
    c={}
    for (i,j),v in a.items():
        for (k,l),w in b.items(): c[i+k,j+l]=c.get((i+k,j+l),0)+v*w
    return {k:v for k,v in c.items() if v}
def scale(a,c): return {k:c*v for k,v in a.items() if c*v}
def pm(*xs):
    out={(0,0):1}
    for a in xs: out=mul(out,a)
    return out
def plus(*xs):
    out={}
    for a in xs: out=add(out,a)
    return out

MATRIX=[
[81504,172776,145076,64856,16856,2552,212,8],
[190824,376622,291161,121144,29878,4350,345,12],
[177684,319065,216960,79184,17296,2219,148,4],
[86536,138816,78696,23262,4065,394,15,0],
[23912,33882,14984,3185,376,21,0,0],
[3720,4650,1463,182,9,0,0,0],
[292,325,60,3,0,0,0,0],
[8,8,0,0,0,0,0,0]]

def check_matrix():
    one={(0,0):1}; two=scale(one,2); x={(1,0):1}; y={(0,1):1}
    r=add(x,two); s=add(y,two); n=add(r,s); p=mul(r,s)
    rm=add(r,scale(one,-1)); rp=add(r,one); r2=add(r,two)
    sm=add(s,scale(one,-1)); sp=add(s,one); s2=add(s,two)
    nm=add(n,scale(one,-1)); np=add(n,one); n2=add(n,two)
    q=plus(scale(mul(n,np),2),mul(p,add(scale(n,2),one)),mul(p,p))
    pos=plus(scale(pm(r,rm,n,sm,sp,s2,nm,np,n2),4),scale(pm(rm,rp,r2,n,sm,nm,np,n2),8),
             scale(pm(rm,r2,n,sm,s2,nm,np,n2),4),scale(pm(rp,p,p,add(n,scale(one,-2)),rp,r2,sp,s2),4))
    neg=plus(scale(pm(q,rm,rp,r2,sm,s2,nm),4),pm(rm,rp,r2,sm,sp,s2,nm,np,n2))
    expected={(i,j):v for i,row in enumerate(MATRIX) for j,v in enumerate(row) if v}
    assert all(v>0 for v in expected.values()) and pos==add(neg,expected)

if __name__ == '__main__':
    check_matrix()
    checks=0
    for r in range(1,128):
        for s in range(1,128):
            construct(r,s); checks+=1
    literal_checks=0
    for r in range(1,11):
        for s in range(1,11):
            K,words,pairs=construct(r,s)
            for t in range(r+s+3):
                assert eval_words(r,s,t,words,pairs)==factorial(r+s+2)*literal(r,s,t)
                literal_checks+=1
    for r,s in [(128,1),(1,128),(128,2),(2,128),(128,3),(3,128),(128,128),(256,3),(3,256),(256,256),(1000,1),(1,1000),(1000,2),(2,1000),(1000,3),(3,1000),(1000,1000)]:
        construct(r,s)
    print('PASS',checks,'finite pairs;',literal_checks,'literal evaluations; 17 tail cases; exact positive matrix')
