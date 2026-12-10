from pathlib import Path
D=Path(__file__).parent
blocks=[]
for j,start in enumerate(range(4,68,4)):
    name=f'NoncentralRows43_{j:02d}'
    blocks.append(name)
    lines=['import NoncentralSimple43','namespace NoncentralSimple43','set_option maxRecDepth 1000000','set_option maxHeartbeats 0','']
    for r in range(start,min(68,start+4)):
        lines += [f'theorem row_{r} : row {r} = true := by decide',f'#print axioms row_{r}','']
    lines += ['end NoncentralSimple43','']
    (D/(name+'.lean')).write_text('\n'.join(lines))
lines=['import '+b for b in blocks]+['namespace NoncentralSimple43','set_option maxHeartbeats 0','', 'theorem all_rows (r : Nat) (hlo : 4≤r) (hhi : r≤67) : row r = true := by']
for r in range(4,67):
    lines += [f'  by_cases h : r={r}',f'  · subst r; exact row_{r}']
lines += ['  have h : r=67 := by omega','  subst r; exact row_67','',
'''theorem nonsaturated_box (m r : Nat) (hr : 4≤r) (hr' : r≤67)
    (hm : 2*r+2≤m) (hm' : m<71*r) (ht : m%(r+1)≠r)
    (h : Necessary m r) : m=245 ∧ r=7 :=
  row_sound r m (all_rows r hr hr') hm hm' ht h

/-- The arithmetic box plus the actual order-two character equation
    excludes all nonsaturated cases. The existence of that character
    at the even-order residual is a separate finite abelian argument. -/
theorem nonsaturated_box_with_sign (m r : Nat) (hr : 4≤r) (hr' : r≤67)
    (hm : 2*r+2≤m) (hm' : m<71*r) (ht : m%(r+1)≠r)
    (h : Necessary m r)
    (sign : m=245 → r=7 → ∃ b : Nat, b≤245 ∧ signedP (245-2*(Int.ofNat b)) 7 = 0) : False := by
  obtain ⟨hm0,hr0⟩ := nonsaturated_box m r hr hr' hm hm' ht h
  obtain ⟨b,hb,hz⟩ := sign hm0 hr0
  exact residual_sign_obstruction b hb hz

#print axioms all_rows
#print axioms nonsaturated_box
#print axioms nonsaturated_box_with_sign
end NoncentralSimple43
''']
(D/'NoncentralBox43.lean').write_text('\n'.join(lines))
