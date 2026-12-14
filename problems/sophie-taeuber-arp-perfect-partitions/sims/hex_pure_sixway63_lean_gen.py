#!/usr/bin/env python3
"""Generate ordinary kernel proof modules for the exact Bernstein certificate.
Run in a directory with HexPureSixway63Base.lean and hex_pure_sixway63.py.
The Python program is untrusted: the concrete coefficient checks are Lean
`decide` proofs using structurally recursive lists, not native_decide.
"""
from pathlib import Path
from hex_pure_sixway63 import R,C,inds,split
initial=[sum(v*3**sum(m)*C[i][m[0]]*C[j][m[1]]*C[k][m[2]] for m,v in R.items()) for i,j,k in inds]
parts=[]; nodes=0
from io import StringIO
components=[]
def count(B,box,dep):
    if all(99*m<=100*l and 100*h<=101*m for m,l,h in box) or min(B)>=0: return 1
    axis=dep%3; L,H=split(B,axis);m,l,h=box[axis]
    left=list(box);left[axis]=(2*m,2*l,l+h)
    right=list(box);right[axis]=(2*m,l+h,2*h)
    return 1+count(L,left,dep+1)+count(H,right,dep+1)
header='import HexPureSixway63Base\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace HexPureSixway63\n'
def boxstr(box): return ' '.join(f'(⟨{m},{l},{h}⟩ : Interval)' for m,l,h in box)
def emit(f,B,box,path,main):
    global nodes
    dep=len(path); name='n'+path if path else 'initial'
    if main and dep>0 and count(B,box,dep)<=32:
        g=StringIO(); size=count(B,box,dep)
        emit(g,B,box,path,False)
        components.append((size,g.getvalue()))
        return name
    nodes+=1
    if path:
        f.write(f'\ndef {name} : Tensor := ⟨#[{", ".join(map(str,B))}], by decide⟩\n')
    goal=f'Cert {name} {boxstr(box)}'
    if all(99*m<=100*l and 100*h<=101*m for m,l,h in box):
        f.write(f'theorem {name}_cert : {goal} := Cert.near _ _ _ _ (by decide)\n');return name
    if min(B)>=0:
        f.write(f'theorem {name}_cert : {goal} := certPosList _ _ _ _ (by decide)\n');return name
    axis=dep%3; xyz='XYZ'[axis]; xy='xyz'[axis]; L,H=split(B,axis)
    m,l,h=box[axis]
    left=list(box);left[axis]=(2*m,2*l,l+h)
    right=list(box);right[axis]=(2*m,l+h,2*h)
    ln=emit(f,L,left,path+'0',main);rn=emit(f,H,right,path+'1',main)
    for child,b in [(ln,'false'),(rn,'true')]:
        f.write(f'theorem {child}_eq : split{xyz} {name} {b} = {child} := split{xyz}_eq_of_list _ _ _ (by decide)\n')
    f.write(f'theorem {name}_cert : {goal} := by\n'
            f'  apply Cert.split{xy}\n'
            f'  · rw [{ln}_eq]; exact {ln}_cert\n'
            f'  · rw [{rn}_eq]; exact {rn}_cert\n')
    return name
from io import StringIO
f=StringIO();emit(f,initial,[(1,0,3)]*3,'',True)
assert nodes==281
groups=[(0,[]) for _ in range(6)]
for size,source in sorted(components,key=lambda x:-x[0]):
    i=min(range(len(groups)),key=lambda i:groups[i][0])
    groups[i]=(groups[i][0]+size,groups[i][1]+[source])
for i,(size,sources) in enumerate(groups):
    part='HexPureSixway63Part'+str(i);parts.append(part)
    Path(part+'.lean').write_text(header+''.join(sources)+'end HexPureSixway63\n')
    print(part,size)
with open('HexPureSixway63.lean','w') as g:
    g.write(''.join(f'import {p}\n' for p in parts)+header+f.getvalue())
    g.write('''theorem universal_polyR_nonneg (a b c s : Int) (hs : 0<s)
    (ha : 0≤a ∧ a≤3*s) (hb : 0≤b ∧ b≤3*s) (hc : 0≤c ∧ c≤3*s) :
    0≤polyR a b c s := universal_of_cert initial_cert a b c s hs ha hb hc
#print axioms universal_polyR_nonneg
end HexPureSixway63
''')
Path('parts.txt').write_text('\n'.join(parts)+'\n')
print('Generated',nodes,'nodes in',len(parts),'submodules and root')
