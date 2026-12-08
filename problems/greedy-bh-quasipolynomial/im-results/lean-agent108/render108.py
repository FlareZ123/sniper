#!/usr/bin/env python3
"""Translate untrusted cover producer output to small independently checked Lean proofs."""
import ast, re, sys
from pathlib import Path
PREFIX = {
    311: [1,312,97033,15185664,3148494648,520768198705,62232351390997],
    312: [1,313,97657,15283477,3184057709,529508359361,61641902683550],
}
CHUNK = 255

def vec(v): return '['+','.join(map(str,v))+']'
def source(h,step,layer,wi,tree):
    a=PREFIX[h]; w=list(reversed(a[:step-1])); x=a[step-1]
    hi=[x//w[0]-1+layer]+[(u-1)//v for u,v in zip(w,w[1:])]
    lo=[1 if layer==0 else x//w[0]]+[0]*(len(w)-1)
    W=vec(w); name=f'Cover108_{h}_{step}_{layer}'
    lines=['import Monotonicity108Core','set_option maxHeartbeats 0','set_option maxRecDepth 10000',
           f'namespace {name}','open GreedyBh9 GreedyBh108',
           f'private theorem hw : ∀ w∈({W} : List Int), 0≤w := by simp <;> omega']
    sizes=[]
    for node in tree:
        sizes.append(1+sizes[node[3]]+sizes[node[4]] if node[0]=='branch' else 1)
    count=0
    def expr(i):
        n=tree[i]
        if n[0]=='invalid': return '.invalid'
        if n[0]=='witness':
            q,c=wi[n[1]]
            return f'(.witness {q} {vec(c)})'
        _,j,k,l,r=n
        return f'(.branch {j} {k} {expr(l)} {expr(r)})'
    def proof(i,lo,hi):
        nonlocal count
        statement=f'Covered {h} {W} {x} {vec(lo)} {vec(hi)}'
        if sizes[i]<=CHUNK:
            count+=1; tag=f'box{count}'
            lines.append(f'private theorem {tag} : {statement} :=\n  check_sound {h} {W} {x} {vec(lo)} {vec(hi)} {expr(i)} hw (by decide)')
            return tag
        _,j,k,l,r=tree[i]
        lh=hi.copy();lh[j]=k;rl=lo.copy();rl[j]=k+1
        left=proof(l,lo,lh);right=proof(r,rl,hi)
        count+=1;tag=f'box{count}'
        lines.append(f'private theorem {tag} : {statement} :=\n  covered_split {h} {W} {x} {vec(lo)} {vec(hi)} {j} {k} {left} {right}')
        return tag
    root=proof(len(tree)-1,lo,hi)
    lines.extend([f'theorem layer : Covered {h} {W} {x} {vec(lo)} {vec(hi)} := {root}',f'#print axioms layer',f'end {name}'])
    Path(name+'.lean').write_text('\n'.join(lines)+'\n')
    print(name,len(tree),count)

def main():
    data=Path(sys.argv[1]).read_text()
    pattern=re.compile(r'def data(\d+)_(\d+)_(\d+) : Array \(Int × List Int\) := #\[\n(.*?)\]\ndef tree\1_\2_\3 : Array Node := #\[\n(.*?)\]\n',re.S)
    seen=set()
    for match in pattern.finditer(data):
        h,step,layer=map(int,match.group(1,2,3)); seen.add((h,step,layer))
        wi=ast.literal_eval('['+match.group(4)+']')
        tree=[]
        for s in match.group(5).strip().split(',\n'):
            t=s.strip().lstrip('.').split()
            tree.append((t[0],*map(int,t[1:])))
        source(h,step,layer,wi,tree)
    assert seen=={(h,s,l) for h in PREFIX for s in range(2,8) for l in (0,1)}
    lines=[]
    for h,s,l in sorted(seen): lines.append(f'import Cover108_{h}_{s}_{l}')
    lines += ['set_option maxHeartbeats 0','set_option maxRecDepth 10000','namespace GreedyBh108','open GreedyBh9']
    for h,a in PREFIX.items():
        lines += [f'theorem prefix{h}_1 : GreedyPrefix {h} [1] := checkPrefix_sound _ _ (by decide)']
        for s in range(2,8):
            w=list(reversed(a[:s-1])); x=a[s-1]
            lines += [f'theorem prefix{h}_{s} : GreedyPrefix {h} {vec([x]+w)} :=\n  extend_certified {h} {w[0]} {x} {vec(w[1:])} prefix{h}_{s-1} (by rfl) (by decide) (by decide) Cover108_{h}_{s}_0.layer Cover108_{h}_{s}_1.layer']
    lines += ['theorem strict_monotonicity_false : ∃ a b : List Int, GreedyPrefix 311 a ∧ GreedyPrefix 312 b ∧ a.length=7 ∧ b.length=7 ∧ b.headD 0<a.headD 0 := by',
              '  exact ⟨_,_,prefix311_7,prefix312_7,by decide,by decide,by decide⟩',
              'theorem unique_prefix (h : Int) (a b : List Int) (ha : GreedyPrefix h a) (hb : GreedyPrefix h b) (hlen : a.length=b.length) : a=b := by',
              '  induction a generalizing b with',
              '  | nil => cases b <;> simp_all',
              '  | cons x xs ih =>',
              '    cases b with',
              '    | nil => simp at hlen',
              '    | cons y ys =>',
              '      have ht := ih ys ha.1 hb.1 (by simpa using hlen)',
              '      subst ys',
              '      have hx := ha.2.2.1',
              '      have hy := hb.2.2.1',
              '      have he : x=y := by',
              '        by_cases hn : x=y',
              '        · exact hn',
              '        · exfalso',
              '          by_cases hlt : x<y',
              '          · exact hb.2.2.2 x hx hlt ha.2.1',
              '          · exact ha.2.2.2 y hy (by omega) hb.2.1',
              '      rw [he]',
              'theorem literal_counterexample : ¬ (∀ h : Int, 1≤h → ∀ a b : List Int, GreedyPrefix h a → GreedyPrefix (h+1) b → a.length=b.length → 2≤a.length → a.headD 0<b.headD 0) := by',
              '  intro H',
              '  have q := H 311 (by decide) _ _ prefix311_7 prefix312_7 (by decide) (by decide)',
              '  exact (by decide : ¬ (62232351390997 : Int) < 61641902683550) q',
              '#print axioms prefix311_7','#print axioms prefix312_7','#print axioms strict_monotonicity_false','#print axioms unique_prefix','#print axioms literal_counterexample','end GreedyBh108']
    Path('Monotonicity108Final.lean').write_text('\n'.join(lines)+'\n')

if __name__=='__main__': main()
