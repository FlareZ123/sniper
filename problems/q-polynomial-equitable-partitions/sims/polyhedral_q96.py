#!/usr/bin/env python3
"""Exact polynomial-grade projector enumeration on special rotation orbits.
Requires Python 3 and SymPy. All arithmetic is in Q(sqrt(5)); no floats.
"""
from itertools import product, combinations
from sympy import QQ, sqrt
from sympy.polys.matrices import DomainMatrix as DM

K = QQ.algebraic_field(sqrt(5))
zero, one = K.zero, K.one
phi = K.from_sympy((1 + sqrt(5))/2)

def mat(rows, cols=None):
    n = len(rows)
    m = len(rows[0]) if n else cols
    return DM(rows, (n,m), K).to_dense()

def t(M): return M.transpose()
def addpts(*pts): return tuple(sum((p[i] for p in pts),zero) for i in range(3))
def dot(a,b): return sum((x*y for x,y in zip(a,b)),zero)
def cyc(x): return (x, x[1:]+x[:1], x[2:]+x[:2])
def orbit_sets():
    cube = [tuple(map(K.convert,p)) for p in product((-1,1), repeat=3)]
    tet = [p for p in cube if p[0]*p[1]*p[2]==one]
    octa = [p for s in (-one,one) for p in cyc((s,zero,zero))]
    cuboct = [p for a,b in product((-one,one),repeat=2) for p in cyc((zero,a,b))]
    ico = [p for a,b in product((-one,one),repeat=2) for p in cyc((zero,a,b*phi))]
    # Dot product of adjacent standard icosahedral vertices is phi.
    edges = [(i,j) for i,j in combinations(range(12),2) if dot(ico[i],ico[j])==phi]
    faces = [I for I in combinations(range(12),3) if all(dot(ico[i],ico[j])==phi for i,j in combinations(I,2))]
    assert len(edges)==30 and len(faces)==20
    idd = [addpts(ico[i],ico[j]) for i,j in edges]
    dod = [addpts(*(ico[i] for i in I)) for I in faces]
    return {'tetrahedron':tet,'octahedron':octa,'cube':cube,'cuboctahedron':cuboct,'icosahedron':ico,'dodecahedron':dod,'icosidodecahedron':idd}

def mons(d):
    return [(a,b,d-a-b) for a in range(d+1) for b in range(d-a+1)]

def col_eval(pts, power):
    return [p[0]**power[0]*p[1]**power[1]*p[2]**power[2] for p in pts]

def projectors(pts):
    n=len(pts)
    assert len(set(pts))==n
    assert len(set(dot(p,p) for p in pts))==1
    cols=[]; projs=[]; dims=[]
    old=DM.zeros((n,n),K).to_dense()
    for d in range(n):
        cols.extend(col_eval(pts,power) for power in mons(d))
        B=t(mat(cols)); _,pivot=B.rref()
        B=B.extract(range(n),pivot)
        rank=len(pivot)
        assert rank>sum(dims), ('stalled',d,rank)
        dims.append(rank-sum(dims))
        P=B*(t(B)*B).inv()*t(B)
        projs.append(P-old)
        old=P
        if rank==n:
            assert P==DM.eye(n,K).to_dense()
            break
    assert sum(dims)==n and dims[:2]==[1,3]
    for i,E in enumerate(projs):
        assert E*E==E and t(E)==E
        for j in range(i): assert E*projs[j]==DM.zeros((n,n),K).to_dense()
    return dims, projs

def kstr(x): return str(K.to_sympy(x))

def classify(name,pts):
    n=len(pts)
    dims,E=projectors(pts); k=len(E)
    erows=[e.to_list() for e in E]
    rows=[tuple(erows[h][i][j] for h in range(k)) for i in range(n) for j in range(n)]
    # On a transitive orbit E_i(x,x)=rank(E_i)/n > 0, so one row spans K^k.
    R=mat([list(v) for v in rows[:n]])
    piv=[0]
    for j in range(1,n):
        if R.extract(piv+[j],range(k)).rank()>len(piv): piv.append(j)
        if len(piv)==k: break
    assert len(piv)==k
    M=R.extract(piv,range(k)).inv()
    value_set=set(rows)
    # All vertex pairs with the same projector-value vector need identical adjacency.
    # After inverse interpolation we can test the entire matrix by testing the vectors.
    diag={rows[i*n+i] for i in range(n)}
    assert len(diag)==1
    assert len(value_set)>=k
    valid=[]; distinct=[]; connected=[]; closed=[]; patterns=[]
    for bits in product((zero,one),repeat=k-1):
        theta=[r[0] for r in (M*mat([[zero]]+[[b] for b in bits])).to_list()]
        vals={v:sum((a*b for a,b in zip(v,theta)),zero) for v in value_set}
        if any(a not in (zero,one) for a in vals.values()): continue
        if any(vals[v]!=zero for v in diag): continue
        valid.append(theta)
        if len(set(theta))!=k: continue
        distinct.append(theta)
        A=[[vals[rows[i*n+j]] for j in range(n)] for i in range(n)]
        seen={0}; front=[0]
        while front:
            i=front.pop()
            for j in range(n):
                if A[i][j]==one and j not in seen: seen.add(j);front.append(j)
        if len(seen)!=n: continue
        connected.append(theta)
        # Space spanned by E_i is closed under Schur products iff number of
        # distinct simultaneous entry vectors equals its dimension k.
        isclosed=(len(value_set)==k)
        if isclosed: closed.append(theta)
        patterns.append(tuple(1 if b==one else 0 for b in bits))
    result=(n,tuple(dims),len(value_set),2**(k-1),len(valid),len(distinct),len(connected),len(closed))
    print(name, result, 'pivots',piv, 'full patterns',patterns, flush=True)
    for theta in connected:
        print('  theta:',tuple(kstr(x) for x in theta),flush=True)
    return result

if __name__=='__main__':
    print('columns: n, grade dimensions, distinct simultaneous entries, bit patterns, binary zero-diag, distinct theta, connected, Schur-closed')
    expected={
        'tetrahedron':(4,(1,3),2,2,2,1,1,1),
        'octahedron':(6,(1,3,2),3,4,4,1,1,1),
        'cube':(8,(1,3,3,1),4,8,8,2,2,2),
        'cuboctahedron':(12,(1,3,5,3),5,8,4,0,0,0),
        'icosahedron':(12,(1,3,5,3),4,8,8,4,4,4),
        'dodecahedron':(20,(1,3,5,7,4),6,16,8,0,0,0),
        'icosidodecahedron':(30,(1,3,5,7,9,5),9,32,4,0,0,0),
    }
    for name,pts in orbit_sets().items():
        assert classify(name,pts)==expected[name],name
    print('PASS: 78 patterns, 8 connected survivors, all Schur closed')
