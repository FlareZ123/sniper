#!/usr/bin/env python3
"""Independent exact replay for the five small generalized-dihedral quotient motifs.
Checks determinant bound, exhaustive HNF index <=9 census, every embedding,
and all certificate walks, complete collision lists and integer coefficients.
No networkx, sympy, search code, or nonstandard libraries required.
Optional --lean writes explicit Lean proof terms from the checked literals.
"""
import argparse,json
from pathlib import Path
from itertools import product,combinations
from collections import Counter

D=((0,0),(1,0),(-1,0),(0,1),(0,-1),(1,-1),(-1,1))
DV=((2,0),(0,2),(2,-2))

def canon(v):return tuple(-x for x in v) if next((x for x in v if x),0)<0 else tuple(v)
def lin(B,c,r):
    assert len(B)==len(c) and all(len(v)==r for v in B) and all(type(a) is int for a in c)
    return tuple(sum(a*v[j] for a,v in zip(c,B)) for j in range(r))
def rem(v,m,k,n):
    x,y=v;q,y=divmod(y,n);return ((x-q*k)%m,y)

def verify_one(item):
    name,edges,chords,forbidden,nodes=item;r=len(chords);zero=(0,)*r
    assert r==3 and not forbidden and len({frozenset(e) for e in edges})==len(edges)
    tree=[e for i,e in enumerate(edges) if i not in chords];verts=set(sum(edges,[]));seen={min(verts)}
    assert all(a!=b for a,b in edges)
    while True:
        new=seen|{b for a,b in tree if a in seen}|{a for a,b in tree if b in seen}
        if new==seen:break
        seen=new
    assert seen==verts and len(tree)==len(verts)-1
    V=[]
    for i,(a,b) in enumerate(edges):
        w=tuple(int(i==j) for j in chords);V.extend([(a,b,w),(b,a,tuple(-x for x in w))])
    counts=Counter()
    for i,(B,root,word,net,c,branches) in enumerate(nodes):
        assert len(word) in (4,8,16,32)
        u=root;p=zero;prefix=[]
        for e in word:
            a,b,w=V[e];assert u==a;prefix.append((u,p));u=b;p=tuple(x+y for x,y in zip(p,w))
        assert u==root and p==tuple(net)==lin(B,c,r)
        collisions=[]
        for j,(u,p) in enumerate(prefix):
            for v,q in prefix[j+1:]:
                if u==v:
                    z=canon(tuple(x-y for x,y in zip(q,p)))
                    if z not in collisions:collisions.append(z)
        assert collisions==[tuple(v) for v,_,_ in branches]
        for v,child,cs in branches:
            assert 0<=child<i
            target=nodes[child][0];assert len(cs)==len(target)
            assert all(lin(B+[v],a,r)==tuple(t) for a,t in zip(cs,target))
        counts['walks']+=1;counts['branches']+=len(branches);counts[f'length {len(word)}']+=1
    assert not nodes[-1][0]
    print(name,len(nodes),'nodes',dict(counts));return counts

def verify_embeddings(obj):
    for ds in product(D,repeat=3):
        R=[tuple(x-y for x,y in zip(v,d)) for v,d in zip(DV,ds)]
        assert any(0<abs(a*d-b*c)<=9 for (a,b),(c,d) in combinations(R,2))
    expected=[]
    for m in range(1,10):
        for n in range(1,10//m+1):
            for k in range(m):
                rs={rem(v,m,k,n) for v in D}
                if any(rem(v,m,k,n)==(0,0) for v in D[1:]):continue
                if any(rem(v,m,k,n) not in rs for v in DV):continue
                expected.append((m,k,n))
    rows=obj['embeddings'];assert [(m,k,n) for m,k,n,i,e in rows]==expected
    motifs={int(x[0][5:]):x[1] for x in obj['certificates']}
    motifs[0]=[(u,v) for u in (0,1) for v in (2,3,4)]
    motifs[1]=[(u,u^d) for u in range(8) for d in (1,2,4) if u<(u^d)]
    for m,k,n,i,emb in rows:
        B=list(product(range(m),range(n)));N=len(B);ix={v:j for j,v in enumerate(B)}
        E={frozenset((j,N+ix[rem((x+a,y+b),m,k,n)])) for j,(x,y) in enumerate(B) for a,b in ((0,0),(1,0),(0,1))}
        M=dict(enumerate(emb)) if i<2 else dict(emb)
        verts={v for e in motifs[i] for v in e}
        assert set(M)==verts and len(M)==len(set(M.values())) and all(0<=v<2*N for v in M.values())
        assert all(frozenset((M[u],M[v])) in E for u,v in motifs[i])
    print('PASS 343 determinant choices; all',len(rows),'HNF quotient embeddings',dict(Counter(row[3] for row in rows)))

# Generate explicit proof terms using the already-checked integer coefficients.
# MetabelianCover79.lean is the prior independently checked proof vocabulary.
def emit_lean(obj,out,base):
    src=base.read_text();src=src[:src.index('def prism : List Edge')].replace('namespace MetabelianCover79','namespace DihedralCover79')
    V=lambda v:'('+','.join(map(str,list(v)+[0]*(5-len(v))))+')'
    L=lambda xs:'['+', '.join(map(str,xs))+']'
    def expr(c,refs):
        terms=[]
        for a,h in zip(c,refs):terms.extend([h if a>0 else '(H.neg_mem _ '+h+')']*abs(a))
        if not terms:return 'H.zero_mem'
        e=terms[0]
        for t in terms[1:]:e='(H.add_mem _ _ '+e+' '+t+')'
        return e
    lines=[src]
    for name,edges,chords,_,nodes in obj['certificates']:
        G=[]
        for i,(a,b) in enumerate(edges):
            w=[int(i==j) for j in chords];G.extend([f'⟨{a},{b},{V(w)}⟩',f'⟨{b},{a},{V([-x for x in w])}⟩'])
        lines.append(f'def {name} : List Edge := '+L(G)+'\n')
        for i,(B,root,word,net,c,branches) in enumerate(nodes):
            refs=[f'h{j}' for j in range(len(B))];args=' '.join(f'({h} : R {V(v)})' for h,v in zip(refs,B))
            lines.append(f'private theorem {name}_node_{i} (R : V → Prop) (H : Closed R) (bad : ¬ HasWitness {name} R) {args} : False := by')
            lines.append(f'  have cl : R {V(net)} := {expr(c,refs)}')
            lines.append(f'  have ok : certWalk {name} {root} {L(word)} = some ({V(net)}, {L([V(b[0]) for b in branches])}) := by rfl')
            lines.append('  obtain ⟨v,hv,hr⟩ := forced_collision bad ok cl')
            if not branches:lines.append('  simp at hv\n');continue
            lines.append('  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hv')
            if len(branches)>1:lines.append('  rcases hv with '+' | '.join(['hv']*len(branches)))
            for v,j,cs in branches:
                es=' '.join(f'(show R {V(t)} from {expr(a,refs+["hr"])})' for t,a in zip(nodes[j][0],cs))
                pref='  · ' if len(branches)>1 else '  ';indent='    ' if len(branches)>1 else '  '
                lines.extend([pref+'subst v',indent+f'exact {name}_node_{j} R H bad {es}'])
            lines.append('')
        lines.append(f'theorem {name}_witness (R : V → Prop) (H : Closed R) : HasWitness {name} R := by\n  classical\n  by_cases bad : HasWitness {name} R\n  · exact bad\n  · exact False.elim ({name}_node_{len(nodes)-1} R H bad)\n#print axioms {name}_witness\n')
    lines.append('end DihedralCover79\n');out.write_text('\n'.join(lines))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--lean',type=Path);args=ap.parse_args()
    here=Path(__file__).parent;obj=json.loads((here/'dihedral-cover79-data.json').read_text());total=Counter()
    assert [i[0] for i in obj['certificates']]==['small2','small3','small4','small5','small6']
    for i in obj['certificates']:total.update(verify_one(i))
    verify_embeddings(obj);print('PASS',dict(total))
    if args.lean:emit_lean(obj,args.lean,here/'MetabelianCover79.lean')
