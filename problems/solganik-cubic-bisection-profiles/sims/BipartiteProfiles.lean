import Lean

/-! Arithmetic certificate for the bipartite-block profile construction.
The graph-theoretic encoding and child profiles are proved separately. -/
namespace Agent31

theorem interval_realization (r b x y h : Int)
    (hr : 0 ≤ x ∧ x ≤ r) (hb : 0 ≤ y ∧ y ≤ b)
    (hl : x-y-(r-x) ≤ h) (hu : h ≤ x-y+(b-y)) :
    ∃ a c : Int, 0 ≤ a ∧ a ≤ r-x ∧ 0 ≤ c ∧ c ≤ b-y ∧
      h = x-y-a+c := by
  by_cases hh : h ≤ x-y
  · exact ⟨x-y-h, 0, by omega, by omega, by omega, by omega, by omega⟩
  · exact ⟨0, h-(x-y), by omega, by omega, by omega, by omega, by omega⟩

theorem bipartite_profile (r b z d h : Int)
    (hr : 0 ≤ r) (hb : 0 ≤ b) (hports : r+1-b=3*z)
    (htarget : (d=1 ∧ (h=0 ∨ h=1)) ∨ (d= -1 ∧ h= -1)) :
    ∃ x y a c : Int,
      0 ≤ x ∧ x ≤ r ∧ 0 ≤ y ∧ y ≤ b ∧
      0 ≤ a ∧ a ≤ r-x ∧ 0 ≤ c ∧ c ≤ b-y ∧
      d=1-2*z+2*(x-y) ∧ h=x-y-a+c := by
  let k := z+(d-1)/2
  have hd : d=1-2*z+2*k := by
    rcases htarget with ⟨hd,_⟩ | ⟨hd,_⟩ <;> simp [k,hd] <;> omega
  by_cases hk : 0 ≤ k
  · have hx : 0 ≤ k ∧ k ≤ r := by
      rcases htarget with ⟨hd,_⟩ | ⟨hd,_⟩ <;> simp [k,hd] at hk ⊢ <;> omega
    have hl : k-0-(r-k) ≤ h := by
      rcases htarget with ⟨hd,hh⟩ | ⟨hd,hh⟩ <;> simp [k,hd] at hk ⊢ <;> omega
    have hu : h ≤ k-0+(b-0) := by
      rcases htarget with ⟨hd,hh⟩ | ⟨hd,hh⟩ <;> simp [k,hd] at hk ⊢ <;> omega
    obtain ⟨a,c,ha,ha',hc,hc',he⟩ := interval_realization r b k 0 h hx (by omega) hl hu
    exact ⟨k,0,a,c,hx.1,hx.2,by omega,hb,ha,ha',hc,by omega,by omega,by omega⟩
  · have hy : 0 ≤ -k ∧ -k ≤ b := by
      rcases htarget with ⟨hd,_⟩ | ⟨hd,_⟩ <;> simp [k,hd] at hk ⊢ <;> omega
    have hl : 0-(-k)-(r-0) ≤ h := by
      rcases htarget with ⟨hd,hh⟩ | ⟨hd,hh⟩ <;> simp [k,hd] at hk ⊢ <;> omega
    have hu : h ≤ 0-(-k)+(b-(-k)) := by
      rcases htarget with ⟨hd,hh⟩ | ⟨hd,hh⟩ <;> simp [k,hd] at hk ⊢ <;> omega
    obtain ⟨a,c,ha,ha',hc,hc',he⟩ := interval_realization r b 0 (-k) h (by omega) hy hl hu
    exact ⟨0,-k,a,c,by omega,hr,hy.1,hy.2,ha,by omega,hc,hc',by omega,by omega⟩

#print axioms interval_realization
#print axioms bipartite_profile
end Agent31
