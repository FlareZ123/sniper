"""Exact integral known-sum local inverse table for five-vertex graphs."""
from pathlib import Path
from itertools import permutations,combinations
from math import lcm,prod
import json
import sympy as S
x=S.Symbol('x');n=5;edges=list(combinations(range(n),2));index={e:i for i,e in enumerate(edges)}
perms=list(permutations(range(n)));seen=set();records=[];factor_set=set()

def polynomial_matrix(coefficients,M):
    out=S.zeros(n)
    for c in coefficients:out=out*M+int(c)*S.eye(n)
    return out

for mask in range(1<<len(edges)):
    if mask in seen:continue
    orbit=set()
    for p in perms:
        bit=0
        for i,(a,b) in enumerate(edges):
            if mask>>i&1:bit|=1<<index[tuple(sorted((p[a],p[b])))]
        orbit.add(bit)
    seen.update(orbit)
    A=S.zeros(n)
    for i,(a,b) in enumerate(edges):
        if mask>>i&1:A[a,b]=A[b,a]=1
    O=S.ones(1,n);row=O
    for j in range(1,n):
        row=row*A;O=O.col_join(row)
    d=O.rank();O0=O[:d,:];assert O0.rank()==d
    null=O0.nullspace()
    if null:
        V=S.Matrix.hstack(*null);AV=A*V;rr=list(V.T.rref()[1]);R=V[rr,:].inv()*AV[rr,:]
        assert AV==V*R
        g=S.Poly((-R).charpoly(x).as_expr(),x).sqf_part().monic()
    else:g=S.Poly(1,x)
    assert all(c.q==1 for c in g.all_coeffs())
    coeff=list(map(int,g.all_coeffs()));G=polynomial_matrix(coeff,-A)
    cols=list(O0.rref()[1]);C=G[:,cols]*O0[:,cols].inv();assert C*O0==G
    D=lcm(*(int(c.q) for c in C));CI=D*C
    assert all(c.q==1 for c in CI) and CI*O0==D*G
    factors=[]
    for f,e in S.factor_list(g.as_expr(),x)[1]:
        assert e==1
        ff=tuple(map(int,S.Poly(f,x).monic().all_coeffs()));factor_set.add(ff);factors.append(ff)
    records.append({'representative_mask':mask,'labeled_graphs':len(orbit),'krylov_rank':d,
                    'integer_denominator':D,'polynomial_coefficients':coeff,
                    'factor_coefficients':factors,'integer_matrix_C':[[int(c) for c in CI.row(i)] for i in range(n)]})
assert len(seen)==1024 and len(records)==34
factors=sorted(factor_set,key=lambda c:(len(c),c));ids={f:i for i,f in enumerate(factors)};types={}
for R in records:
    key=tuple(sorted(ids[tuple(f)] for f in R.pop('factor_coefficients')));R['factor_ids']=list(key)
    if key not in types:types[key]={'factor_ids':list(key),'integer_denominator':1,'labeled_graphs':0}
    types[key]['integer_denominator']=lcm(types[key]['integer_denominator'],R['integer_denominator'])
    types[key]['labeled_graphs']+=R['labeled_graphs']
result={'matrix_count':1024,'unlabeled_graphs':34,'local_types':len(types),'factor_count':len(factors),
        'factors':[{'coefficients':list(c),'polynomial':str(S.Poly.from_list(c,x).as_expr())} for c in factors],
        'types':list(types.values()),'integer_identity_records':records}
Path(__file__).with_name('cone_quintic_known_sum63_output.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({'factors':result['factors'],'types':result['types'],'denominators':sorted(set(r['integer_denominator'] for r in records))},indent=2))
print('PASS: 1024 labeled graphs,34 isomorphism representatives, all exact known-sum identities')
