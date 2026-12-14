"""Independent, exact verifier and homogeneous ordered-ring Lean generator.
Input is Agent36's pinned gzip JSON certificate, no search or numerical solver.
"""
import gzip, json, itertools, hashlib
from pathlib import Path
P = Path(__file__).parent
raw = gzip.decompress((P/'ratio3_cert.json.gz').read_bytes())
assert hashlib.sha256(raw).hexdigest() == 'd73a40ea935764e45a7f183595ce31296f0c0bec9b2ffcdf3d1dae0d0892e156'
forest = json.loads(raw)
# Row vectors include the right side as tenth component; homogeneous in T.
def vec(terms=(), rhs=0):
    z=[0]*10
    for k,c in terms: z[k]+=c
    z[9]=rhs
    return tuple(z)
def plus(*vs): return tuple(sum(w) for w in zip(*vs))
def scale(k,v): return tuple(k*x for x in v)
def minus(a,b): return plus(a,scale(-1,b))
R=[vec((3*i+j,1) for j in range(3)) for i in range(3)]
C=[vec((3*i+j,1) for i in range(3)) for j in range(3)]
common=[vec([(k,-1)]) for k in range(9)]+[plus(c,vec(rhs=1)) for c in C]+[minus(R[1],R[0]),minus(R[2],R[1]),vec([(1,1),(0,-1)]),vec([(2,1),(1,-1)])]
# Directly rebuild each legal branch, retaining exactly the ordering in the pinned format.
D=[]
for i,j in itertools.combinations(range(3),2):
    for I in range(1,8):
        for J in range(7):
            v=vec([(3*i+k,1) for k in range(3) if I & (1<<k)]+[(3*j+k,-1) for k in range(3) if J & (1<<k)])
            w=minus(minus(R[i],R[j]),v)
            if v<=w: D.append((v,w))
assert len(D)==63
orders=list(itertools.permutations(range(3)))
assert len(forest)==len(orders)
leaf_count=0; maxdepth=0; pieces=[]; roots=[]; used_ineq=set()
names='abcdefghi'
def expr(v):
    p=[]
    for k,c in enumerate(v[:9]):
        if c: p.append((c, names[k]))
    if not p:return '0'
    return ' + '.join((str(c)+'*'+x if c!=1 else x) for c,x in p)
def prop(v): return '('+expr(v)+') ≤ '+str(v[9])+'*T'
args='(a b c d e f g h i T : R)'
allargs='a b c d e f g h i T'
goal='12*(a+b+c) ≤ 13*T'
for order,tree in zip(orders,forest):
    u,v,w=order
    base=common+[plus(scale(-1,C[u]),vec(rhs=-1)),minus(C[v],C[u]),minus(C[w],C[v]),minus(C[w],R[2]),plus(scale(3,R[0]),scale(-1,C[v]),C[w],vec(rhs=3))]
    used=set()
    def walk(t, rows, hs, depth=0, indent='  '):
        global leaf_count,maxdepth
        assert isinstance(t,list)
        if type(t[0]) is int:
            assert len(t)==3 and 0<=t[0]<len(D)
            idx=t[0];used.add(idx);used_ineq.add(idx)
            h='p'+str(depth)
            branches=[walk(t[k+1],rows+[D[idx][k]],hs+[h],depth+1,indent+'  ') for k in range(2)]
            return indent+f'rcases d{idx} with {h} | {h}\n'+''.join(indent+'· '+s.lstrip() for s in branches)
        assert t[0]=='U' and type(t[1]) is int and t[1]>0 and len(t)%2==0
        den=t[1]; ix=t[2::2]; mult=t[3::2]
        assert len(set(ix))==len(ix) and all(type(k) is int and 0<=k<len(rows) for k in ix) and all(type(k) is int and k>0 for k in mult)
        comb=plus(*(scale(k,rows[i]) for i,k in zip(ix,mult)))
        assert comb[:9]==scale(den,R[0])[:9] and 12*comb[9]<=13*den
        leaf_count+=1; maxdepth=max(maxdepth,depth)
        lname=f'leaf{leaf_count}'
        pieces.append(f'private theorem {lname} {args} (hT : 0 ≤ T)\n  '+' '.join(f'(h{k} : {prop(rows[i])})' for k,i in enumerate(ix))+' : '+goal+' := by\n  grind\n')
        return indent+'exact '+lname+' '+allargs+' hT '+' '.join(hs[i] for i in ix)+'\n'
    body=walk(tree,base,['h'+str(k) for k in range(len(base))])
    label=''.join(map(str,order))
    roots.append('theorem bound'+label+' '+args+' (hT : 0 ≤ T)\n'+'\n'.join(f'  (h{k} : {prop(r)})' for k,r in enumerate(base))+'\n'+'\n'.join(f'  (d{k} : {prop(D[k][0])} ∨ {prop(D[k][1])})' for k in sorted(used))+' : '+goal+' := by\n'+body+'\n#print axioms bound'+label+'\n')
assert (leaf_count,maxdepth)==(194,12)
print('import Lean\nopen Std Lean.Grind\nnamespace RatioThree40\nvariable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]\nset_option maxHeartbeats 800000\nset_option maxRecDepth 8192\n')
print('\n'.join(pieces+roots))
print('end RatioThree40')
