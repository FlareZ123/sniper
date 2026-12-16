"""Independent exact H-polytope reconstruction, no third-party dependencies."""
from itertools import combinations
from fractions import Fraction as Q
from collections import Counter


def rank(mat):
    a = [list(map(Q, r)) for r in mat]
    if not a:
        return 0
    i = 0
    for j in range(len(a[0])):
        k = next((k for k in range(i, len(a)) if a[k][j]), None)
        if k is None:
            continue
        a[i], a[k] = a[k], a[i]
        v = a[i][j]
        a[i] = [x / v for x in a[i]]
        for k in range(i + 1, len(a)):
            if a[k][j]:
                v = a[k][j]
                a[k] = [x - v * y for x, y in zip(a[k], a[i])]
        i += 1
        if i == len(a):
            break
    return i


def solve(mat, rhs):
    n = len(mat)
    a = [list(map(Q, r)) + [Q(b)] for r, b in zip(mat, rhs)]
    for i in range(n):
        k = next((k for k in range(i, n) if a[k][i]), None)
        if k is None:
            return None
        a[i], a[k] = a[k], a[i]
        v = a[i][i]
        a[i] = [x / v for x in a[i]]
        for k in range(n):
            if k != i and a[k][i]:
                v = a[k][i]
                a[k] = [x - v * y for x, y in zip(a[k], a[i])]
    return tuple(r[-1] for r in a)


def dot(a, b):
    return sum(x*y for x,y in zip(a,b))


def inequalities(n, cut):
    # all in Ax <= b in x-space, then eliminate last coordinate
    full = [([-int(i==j) for j in range(n)], 0) for i in range(n)]
    full += [([int(k in (i,j)) for k in range(n)], 2) for i,j in combinations(range(n),2)]
    if cut:
        assert n == 6
        full += [([0,-2,-4,-200,-202,-204], -103)]
    return [(tuple(c-cs[-1] for c in cs[:-1]), b-3*cs[-1]) for cs,b in full]


def vertices(A, dim):
    V=set()
    tested=0
    for ids in combinations(range(len(A)),dim):
        tested+=1
        a,b=zip(*(A[i] for i in ids))
        x=solve(a,b)
        if x is not None and all(dot(c,x)<=b for c,b in A):
            V.add(x)
    print('bases',tested,'vertices',len(V),flush=True)
    return sorted(V)


def faces(V,A):
    full = (1<<len(V))-1
    facets=[sum(1<<i for i,x in enumerate(V) if dot(c,x)==b) for c,b in A]
    F={full}; pending=[full]
    while pending:
        f=pending.pop()
        for g in facets:
            h=f&g
            if h and h not in F:
                F.add(h); pending.append(h)
    # dimension by affine rank; facets of a face are maximal proper intersections
    def ids(f): return [i for i in range(len(V)) if (f>>i)&1]
    dims={}
    for f in F:
        a,*rest=[V[i] for i in ids(f)]
        dims[f]=rank([[x-y for x,y in zip(v,a)] for v in rest])
    def face_facets(f):
        return {f&g for g in facets if f&g and dims[f&g]==dims[f]-1}
    print('f-vector',dict(sorted(Counter(dims.values()).items())),flush=True)
    print('3-face (vertices, facets) histogram',sorted(Counter((f.bit_count(),len(face_facets(f))) for f in F if dims[f]==3).items()),flush=True)
    print('2-face size histogram',sorted(Counter(f.bit_count() for f in F if dims[f]==2).items()),flush=True)
    assert all(f.bit_count()>=len(face_facets(f))+1 for f in F if dims[f]==3)
    return facets, dims


def deformation_rank(V,A,dim):
    # Support variables b_j. For each vertex, impose only linear relations
    # among the incident outward normals, using exact rational arithmetic.
    normals=[c for c,b in A]
    rel=[]
    for x in V:
        I=[i for i,(c,b) in enumerate(A) if dot(c,x)==b]
        basis=[]
        for i in I:
            if rank([normals[j] for j in basis+[i]])>len(basis):
                basis.append(i)
            if len(basis)==dim: break
        assert len(basis)==dim
        T=list(zip(*(normals[j] for j in basis)))
        for i in I:
            if i in basis: continue
            lam=solve(T,normals[i]); assert lam is not None
            row=[Q(0)]*len(A); row[i]=1
            for j,l in zip(basis,lam): row[j]-=l
            assert all(sum(row[j]*normals[j][k] for j in range(len(A)))==0 for k in range(dim))
            rel.append(row)
    r=rank(rel)
    print('support variables',len(A),'local relations',len(rel),'rank',r,'deformation dimension',len(A)-r,flush=True)
    assert len(A)-r==dim+1
    return rel


def main():
    for n,cut in [(6,True),(5,False)]:
        A=inequalities(n,cut)
        V=vertices(A,n-1)
        fs,dims=faces(V,A)
        assert len(set(fs))==len(A) and all(dims[f]==n-2 for f in fs)
        deformation_rank(V,A,n-1)
        if cut:
            assert len(V)==123 and any(f.bit_count()==3 for f in dims if dims[f]==2)
        else:
            assert len(V)==35
    print('PASS')

if __name__=='__main__': main()
