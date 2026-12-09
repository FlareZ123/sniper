#!/usr/bin/env python3
"""Generate ordinary-kernel Lean certificates for the exact small strict cases.
The literal matrix predicates are independently defined in ZLSupport12.lean.
Each generated residual list is checked against buildEdges, so the generator
is not trusted for the correctness of the upper bound.
"""
from itertools import combinations
from pathlib import Path

CASES = [
 (5,5,[3,5,9,17,30],4,None),
 (5,5,[3,5,10,22,25],4,[(2,18),(6,14),(10,22)]),
 (6,5,[3,5,10,12,22,25],4,[(2,8),(4,23),(10,16)]),
 (6,6,[3,12,21,26,38,41],5,[(2,10),(3,11),(13,23),(24,34)]),
]

def graph(m,n,rows):
    B={i*n+j for i in range(m) for j in range(n) if rows[i]>>j&1}
    H=sorted(set(range(m*n))-B)
    ind={c:i for i,c in enumerate(H)}
    edges=[]
    for u,v in combinations(H,2):
        i,j=divmod(u,n);p,q=divmod(v,n)
        pats=[]
        if i!=p and j!=q:pats.append({i*n+q,p*n+j})
        pats += [{k*n+l,k*n+j,k*n+q,i*n+l,p*n+l}
                 for k in range(m) if k not in (i,p)
                 for l in range(n) if l not in (j,q)]
        bad={sum(1<<ind[c] for c in s-B-{u,v}) for s in pats}
        if 0 in bad:continue
        minimal=sorted(f for f in bad if not any(g!=f and g&f==g for g in bad))
        edges.append((ind[u],ind[v],minimal))
    return H,edges


def gen(idx,m,n,rows,k,witness):
    name=f'ZLCase{idx+1}12';g=f'edges{idx+1}';hs=f'hs{idx+1}'
    H,E=graph(m,n,rows);h=len(H);a=(1<<h)-1
    code=['import ZLSupport12','open ZLSupport12','set_option maxHeartbeats 0','set_option maxRecDepth 100000',f'namespace {name}']
    # Split the exact residual-data equality by first endpoint; independent
    # reduction of each short list avoids one giant equality normalization.
    for i in range(h):
        pairs=[f'  \u27e8{(1<<u)|(1<<v)}, {bad}\u27e9' for u,v,bad in E if u==i]
        code.append(f'def g{i} : List Edge := [\n'+',\n'.join(pairs)+'\n]')
    code.append(f'def {g} : List Edge := '+ ' ++ '.join(f'g{i}' for i in range(h)))
    code.append(f'def {hs} := holes {n} {rows}')
    code.append(f'theorem holes_eq : {hs} = {H} := by decide +kernel')
    for i in range(h):
        code.append(f'theorem data{i} : ({list(range(h))} : List Nat).filterMap (fun j => if {i} < j && !(residuals {m} {n} {hs} {i} j).contains 0 then some (edgeData {m} {n} {hs} {i} j) else none) = g{i} := by decide +kernel')
    # Unfold only the outer flatMap on an explicit first-index list.
    code.append(f'theorem exact_data : buildEdges {m} {n} {hs} = {g} := by\n  unfold buildEdges {g}\n  have hr : List.range {hs}.length = {list(range(h))} := by decide +kernel\n  rw [hr]\n  simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil, List.append_assoc, '+', '.join(f'data{i}' for i in range(h))+']')
    # 32 small independent evaluations for 6x6; smaller cases use whole search.
    depth=5 if (m,n)==(6,6) else 0
    for p in range(1<<depth):
        aa=a^(((1<<depth)-1)^p)
        code.append(f'theorem cert{p} : Excludes {g} {h} {2*k} {p} {aa} :=\n  excludes_of_search (fuel:={h+1}) (by decide +kernel)')
    def split(i,p):
        if i==depth:return f'cert{p}'
        return f'(split_excludes (i:={i}) {split(i+1,p)} {split(i+1,p|(1<<i))})'
    code.append(f'theorem certAll : Excludes {g} {h} {2*k} 0 {a} :=\n  {split(0,0)}')
    code.append(f'theorem upper : forall x : Nat, Sub x (2^{hs}.length-1) -> count {hs}.length x = {2*k} -> Not (LiteralCover {m} {n} {hs} x) := by\n  have hlen : {hs}.length = {h} := by decide +kernel\n  rw [hlen]\n  intro x hx hn hc\n  have hcov := literal_to_cover hc\n  rw [exact_data] at hcov\n  apply certAll x _ hx hn hcov\n  intro i hi; simp at hi')
    code.append(f'theorem upperMatching : forall x : Nat, forall es : List (Nat × Nat), Matching {m} {n} {hs} x es -> es.length < {k} := no_matching_ge upper')
    if witness is not None:
        es=[tuple(sorted((H.index(u),H.index(v)))) for u,v in witness]
        code.append('def exampleMatching : List (Nat × Nat) := '+str(es))
        code.append(f'theorem lowerMatching : Matching {m} {n} {hs} (occupancyOf exampleMatching) exampleMatching := witnessOK_sound (by decide +kernel)')
        code.append(f'theorem exactLowerSize : exampleMatching.length = {len(es)} := by decide +kernel\n#print axioms lowerMatching')
    code.append('#print axioms exact_data\n#print axioms upperMatching\nend '+name+'\n')
    Path(name+'.lean').write_text('\n'.join(code))

if __name__=='__main__':
    for idx,case in enumerate(CASES):gen(idx,*case)
