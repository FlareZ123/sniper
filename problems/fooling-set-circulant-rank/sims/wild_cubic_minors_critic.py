"""Independent, standard-library-only finite-field minor certificate.
Every exclusion uses an exact characteristic-zero upper bound on the
coefficient rank and a larger modular augmented rank. See companion review.
"""
from itertools import combinations, product
from math import isqrt

PAIRS = (1, 2, 4)
ORIENT = tuple(product(*((i, 9-i) for i in PAIRS)))
TRIPLES = tuple(product(PAIRS, (3, 6)))
MASKS = range(512)


def roots(p, n):
    assert p > 2 and all(p % d for d in range(2, isqrt(p)+1))
    z = next(x for x in range(2, p) if pow(x,n,p)==1 and pow(x,n//3,p)!=1)
    return [pow(z,i,p) for i in range(n)]


def rref(rows, ncols, p):
    a = [list(row) for row in rows]
    k = 0
    for j in range(ncols):
        pivot = next((i for i in range(k,len(a)) if a[i][j] % p), None)
        if pivot is None:
            continue
        a[k],a[pivot] = a[pivot],a[k]
        v = pow(a[k][j] % p,-1,p)
        a[k] = [x*v % p for x in a[k]]
        for i in range(len(a)):
            if i != k and a[i][j] % p:
                v = a[i][j]
                a[i] = [(x-v*y)%p for x,y in zip(a[i],a[k])]
        k += 1
    return k,a


def mat(z, rows, cols):
    return [[z[(i*j)%len(z)] for j in cols] for i in rows]


def cosine(z, i, p):
    return (z[i%len(z)] + z[-i%len(z)]) * pow(2,-1,p) % p


def rhs(z,j,s,p):
    return [(-cosine(z,j*(s-1),p))%p, pow(2,-1,p),
            (-cosine(z,2*j,p))%p, 0,0,0]


def local_necessity():
    p=109; z=roots(p,9); count=0
    for bits in range(32):
        S=sorted(({0} if bits&1 else set()) |
                 {x for i in range(1,5) if bits>>i&1 for x in (i,9-i)})
        prim=sum(x%3!=0 for x in S)
        if prim==6 or (prim==4 and 3 in S):
            continue
        for o in ORIENT:
            rows=(0,3,6)+o
            # Columns divisible by 3 depend only on row residue mod 3.
            # Their char-zero rank <= number of distinct row residues.
            ub=prim+min(len(S)-prim,len({i%3 for i in rows}))
            A=mat(z,rows,S)
            for j,s in TRIPLES:
                aug=[a+[b] for a,b in zip(A,rhs(z,j,s,p))]
                assert rref(aug,len(S)+1,p)[0]>ub, (S,o,j,s)
                count+=1
    assert count==1056
    print('PASS 1056 forbidden local systems: certified modular minor exceeds exact rank ceiling')


def rank32_unexcluded(p):
    z=roots(p,9); missed=set(); count=0
    for base in combinations(PAIRS,2):
        J=sorted(set(base)|{-j%9 for j in base}); S=J+[3,6]
        constraints={}
        for mask in MASKS:
            rows=[t for t in range(9) if mask>>t&1]
            k,A=rref(mat(z,rows,S),4,p)
            constraints[mask]=(k,tuple(tuple(row[-2:]) for row in A[k:]))
        def excludes(mask,A,B):
            k,cs=constraints[mask]
            # Need rank 5 in the AUGMENTED system, not merely
            # augmented rank > reduced coefficient rank.
            return k==4 and any((u*A+v*B)%p for u,v in cs)
        for o in ORIENT:
            rows=(0,3,6)+o
            for j,s in TRIPLES:
                aug=[a+[b] for a,b in zip(mat(z,rows,S),rhs(z,j,s,p))]
                k,M=rref(aug,6,p)
                assert k==6, (p,base,o,j,s)
                A,B=(row[-1] for row in M[-2:])
                for v in PAIRS:
                    a,b=(A,B) if v%3==1 else (B,A)
                    c,d=a*z[v]%p,b*z[-v%9]%p
                    e,f=b*z[v]%p,a*z[-v%9]%p
                    if v%3==2:
                        c,d=d,c; e,f=f,e
                    for mask in MASKS:
                        if not(excludes(mask,c,d) or excludes(511^mask,e,f)):
                            missed.add((base,o,j,s,v,mask))
                        count+=1
    assert count==221184
    print('prime',p,':',count-len(missed),'certified exclusions,',len(missed),'unexcluded')
    return missed


def witnesses():
    p=109; z=roots(p,27)
    S=(0,2,4,5,7,11,12,13,14,15,16,20,22,23,25)
    group=[u for u in range(27) if u%9 in (1,8)]
    assert len(group)==6 and all({u*t%27 for t in S}==set(S) for u in group)
    rows=[0,9,18]+[i for i in range(1,14) if i!=9]
    g=[-cosine(z,6,p)%p,pow(2,-1,p),-cosine(z,6,p)%p]+[0]*12
    A=[a+[b] for a,b in zip(mat(z,rows,S),g)]
    k,R=rref(A,15,p)
    assert k==15 and R[0][-1]!=0
    # Nonzero constant mode of F certifies the nonzero mean of h.
    masks=(7,31,31)
    ZA=[c+3*t for c,m in enumerate(masks) for t in range(9) if m>>t&1]
    ZB=[(-c-3*t)%27 for c,m in enumerate(masks) for t in range(9) if not m>>t&1]
    assert len(ZA)==13 and len(ZB)==14
    assert all(t in ZA or -t%27 in ZB for t in range(27))
    for Z in (ZA,ZB):
        assert rref(mat(z,Z,S[1:]),14,p)[0]==len(Z)
    print('PASS full-rank interpolation and nonzero mean; complementary full row ranks 13,14')


if __name__=='__main__':
    local_necessity()
    m109=rank32_unexcluded(109)
    m127=rank32_unexcluded(127)
    assert not(m109&m127)
    print('PASS all 221184 rank-32 mask cases certified by at least one prime')
    witnesses()
