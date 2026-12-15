#!/usr/bin/env python3
"""Generate pure-kernel Lean certificates from MLBetaFold53.py JSON.
Leaf checks use an independent Horner Bernstein conversion rather than
Python's de Casteljau subdivision arithmetic. Small modules bound memory.
"""
import json,sys
from pathlib import Path
D=json.load(open(sys.argv[1]));dst=Path(sys.argv[2]);dst.mkdir(parents=True,exist_ok=True)
def write(name,lines):
    (dst/(name+'.lean')).write_text('\n'.join(lines+['end MLBeta53'])+'\n')
def header(*modules):
    return ['import '+m for m in modules]+['namespace MLBeta53','set_option maxHeartbeats 0','set_option maxRecDepth 100000']
out=header('MLBetaFoldCore53')
for name in ['cL','cU']:
    out.append('def '+name+' : Coeffs := ['+',\n'.join(f'({a},{b})' for a,b in D[name])+']')
assert D['cB']==[[u[0],l[1]] for l,u in zip(D['cL'],D['cU'])]
out.append('def cB : Coeffs := List.zipWith (fun l u => (u.1,l.2)) cL cU')
out.append('theorem table_shape : cL.length=66 ∧ cU.length=66 ∧ cB.length=66 ∧ (cB.all fun x => 0≤x.1 && x.1≤x.2)=true := by decide +kernel')
for name,co,der,up,pair,sign in [('negativeWitness','cL',0,True,'X0','<0'),('derivativeLeft','cB',1,True,'XL','<0'),('derivativeRight','cB',1,False,'XU','>0')]:
    p,q=D[pair];out.append(f'theorem {name} : evalNumerator (truncPoly {co} {der} {str(up).lower()}) {p} {q} {sign} := by decide +kernel')
for task in D['tasks']:
    n=task['name'];c='cU' if n=='BU' else 'cB';der=task['der'];out.append(f'def poly_{n} := truncPoly {c} {der} false')
for name in ['table_shape','negativeWitness','derivativeLeft','derivativeRight']:out.append(f'#print axioms {name}')
write('MLBetaFoldSigns53',out)
leaves=[];cover=[]
for task in D['tasks']:
    n=task['name'];l=task['l'];r=task['r'];paths=task['paths'];pn=f'poly_{n}'
    for i,path in enumerate(paths):
        m=int(path or '0',2);d=len(path)
        leaves.append(f'theorem {n}_{i} : leafPositive {pn} {l} {r} {m} {d} = true := by decide +kernel')
    pathset={p:i for i,p in enumerate(paths)}
    def build(prefix):
        if prefix in pathset:return 'Partition.leaf',f'{n}_{pathset[prefix]}'
        assert any(p.startswith(prefix+'0') for p in paths) and any(p.startswith(prefix+'1') for p in paths)
        lt,lp=build(prefix+'0');rt,rp=build(prefix+'1')
        return f'(Partition.branch {lt} {rt})',f'⟨{lp},{rp}⟩'
    tree,proof=build('');cover.append(f'def part_{n} : Partition := {tree}')
    pred=f'(fun m d => leafPositive {pn} {l} {r} m d = true)'
    cover.append(f'theorem complete_{n} : EveryLeaf part_{n} {pred} 0 0 := {proof}')
    cover.append(f'theorem cover_{n} (x y : Nat) (h : x≤y) : Covers part_{n} {pred} 0 0 x y := by\n  apply coverage part_{n} {pred} 0 0 x y complete_{n}\n  · simp\n  · simpa using h')
    cover.append(f'#print axioms cover_{n}')
modules=[]
for i in range(0,len(leaves),5):
    name=f'MLBetaFoldLeaves53_{i//5}';modules.append(name);write(name,header('MLBetaFoldSigns53')+leaves[i:i+5])
write('MLBetaFoldCover53',header(*modules)+cover)
print('generated',len(leaves),'leaf checks,',len(modules),'modules')
