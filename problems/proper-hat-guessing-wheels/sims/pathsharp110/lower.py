#!/usr/bin/env python3
"""Generate literal arbitrary-rule losing-path theorems from A19's join lemma."""
from pathlib import Path
from sharp import CASES

def lower_case(s,K):
    q=4*s;n=2*K+2
    c=[f'x{i}' for i in range(n)]
    f=['L'+str(i) for i in range(1,K+1)]
    g=['R'+str(i) for i in range(1,K+1)]
    out=[f'theorem path{n}_s{s}_losing (F H : End {q})', f'    ( {" ".join(f+g)} : Rule {q})',f'    (hF : ∀ a, (F a).length ≤ {s}) (hH : ∀ a, (H a).length ≤ {s})']
    out += [f'    (h{name} : ∀ a b, ({name} a b).length ≤ {s})' for name in f+g]
    out[-1]+=' :'
    clauses=[f'{c[i]} ≠ {c[i+1]}' for i in range(n-1)]+[f'{c[0]} ∉ F {c[1]}']+[f'{c[i]} ∉ L{i} {c[i-1]} {c[i+1]}' for i in range(1,K+1)]+[f'{c[n-1]} ∉ H {c[n-2]}']+[f'{c[n-1-i]} ∉ R{i} {c[n-i]} {c[n-2-i]}' for i in range(1,K+1)]
    out += [f'    ∃ ( {" ".join(c)} : Fin {q}),', '      '+' ∧\n      '.join(clauses)+' := by']
    ll='['+', '.join(f[::-1])+']';rr='['+', '.join(g[::-1])+']'
    out += [f'  have hls : ∀ G ∈ ({ll} : List (Rule {q})), ∀ a b, (G a b).length ≤ {s} := by',f'    intro G hG',f'    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG',f'    rcases hG with '+ ' | '.join(['rfl']*K),*[f'    · exact h{x}' for x in f[::-1]],f'  have hrs : ∀ G ∈ ({rr} : List (Rule {q})), ∀ a b, (G a b).length ≤ {s} := by',f'    intro G hG',f'    simp only [List.mem_cons, List.not_mem_nil, or_false] at hG',f'    rcases hG with '+ ' | '.join(['rfl']*K),*[f'    · exact h{x}' for x in g[::-1]],f'  obtain ⟨x{K}, x{K+1}, hl, hr⟩ := join_dense {q} {s} (by decide) F H {ll} {rr} hF hH hls hrs (by simp only [List.length_cons, List.length_nil]; decide)']
    for i in range(K,0,-1):out += [f'  rcases hl with ⟨neL{i}, x{i-1}, hl, missL{i}⟩']
    out += ['  rcases hl with ⟨neL0, missL0⟩']
    for i in range(K,0,-1):out += [f'  rcases hr with ⟨neR{i}, x{n-i}, hr, missR{i}⟩']
    out += ['  rcases hr with ⟨neR0, missR0⟩']
    # left gives all edges 0..K, right includes central in reverse and edges K+1..n-2
    facts=[f'neL{i}' for i in range(K+1)]+[f'neR{i}.symm' for i in range(K-1,-1,-1)]+[f'missL{i}' for i in range(K+1)]+[f'missR{i}' for i in range(K+1)]
    out+=['  exact ⟨'+', '.join(c+facts)+'⟩',f'#print axioms path{n}_s{s}_losing','']
    return '\n'.join(out)

if __name__=='__main__':
    Path('PathSharpLower110.lean').write_text('import PathLength19\n\nnamespace PathSharpLower110\nopen PathLength19\nset_option maxHeartbeats 0\n'+ '\n'.join(lower_case(s,len(ms)-1) for s,ms in CASES.items())+'\nend PathSharpLower110\n')
