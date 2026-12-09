import Std

/-! Agent54: exact arithmetic of balanced ownership and independent marker pools.
The graph decomposition, proper skeleton coloring, and finite affine relation
are separate mathematical obligations. These lemmas use literal Nat counts. -/
namespace BalancedPorts54

theorem total_pool (Lf Lg Tf Tg xf xg F delta d nf ng : Nat)
    (hf : 5 * nf <= Lf) (hg : 5 * ng <= Lg)
    (hx : Tf <= 2 * xf + nf) (hy : Tg <= 2 * xg + ng)
    (hd : delta <= nf + ng)
    (hdeg : d = Lf + Lg + Tf + Tg + F + delta) :
    d + 3 * (nf + ng) + F <= 2 * (Lf + xg + (Lg + xf) + F) := by
  omega

theorem large_pool (Lf Lg Tf Tg xf xg F delta d nf ng : Nat)
    (hf : 5 * nf <= Lf) (hg : 5 * ng <= Lg)
    (hx : Tf <= 2 * xf + nf) (hy : Tg <= 2 * xg + ng)
    (hd : delta <= nf + ng)
    (hdeg : d = Lf + Lg + Tf + Tg + F + delta) :
    (d + 3 * (nf + ng) + 1) / 2 <= (Lf + xg + F) + (Lg + xf) := by
  have h := total_pool Lf Lg Tf Tg xf xg F delta d nf ng hf hg hx hy hd hdeg
  omega

theorem large_pool_floor (Lf Lg Tf Tg xf xg F delta d nf ng : Nat)
    (hf : 5 * nf <= Lf) (hg : 5 * ng <= Lg)
    (hx : Tf <= 2 * xf + nf) (hy : Tg <= 2 * xg + ng)
    (hd : delta <= nf + ng) (hn : 2 <= nf + ng)
    (hs : Lg + xf <= 12)
    (hdeg : d = Lf + Lg + Tf + Tg + F + delta) :
    d / 2 - 9 <= Lf + xg + F := by
  have h := total_pool Lf Lg Tf Tg xf xg F delta d nf ng hf hg hx hy hd hdeg
  omega

theorem independent_deficits (A B Cf Cg F : Nat)
    (ha : A <= Cf + F) (hb : B <= Cg + F)
    (ht : A + B <= Cf + Cg + F) :
    (A - Cf) + (B - Cg) <= F := by
  omega

theorem capacity_split (Cf Cg F bf bg L : Nat)
    (hf : bf <= Cf) (hg : bg <= Cg)
    (hl : bf + bg <= L) (ht : L <= Cf + Cg + F) :
    ∃ x y : Nat, bf <= x ∧ bg <= y ∧ x + y = L ∧
      (x - Cf) + (y - Cg) <= F := by
  by_cases h : Cf <= L - bg
  · refine ⟨Cf, L-Cf, hf, ?_, ?_, ?_⟩ <;> omega
  · refine ⟨L-bg, bg, ?_, Nat.le_refl _, ?_, ?_⟩ <;> omega

theorem leaf_allocation (x y F D : Nat) (la lb : Bool)
    (ht : x + y <= F + D)
    (hu : (if la then 0 else x) + (if lb then 0 else y) <= F) :
    ∃ u v : Nat, u <= x ∧ v <= y ∧ u+v <= F ∧
      (x-u)+(y-v) <= D ∧ (la = false → u = x) ∧ (lb = false → v = y) := by
  cases la <;> cases lb
  · simp at hu
    exact ⟨x,y,Nat.le_refl _,Nat.le_refl _,hu,by omega,by simp,by simp⟩
  · simp at hu
    by_cases h : y <= F-x
    · exact ⟨x,y,Nat.le_refl _,Nat.le_refl _,by omega,by omega,by simp,by simp⟩
    · exact ⟨x,F-x,Nat.le_refl _,by omega,by omega,by omega,by simp,by simp⟩
  · simp at hu
    by_cases h : x <= F-y
    · exact ⟨x,y,Nat.le_refl _,Nat.le_refl _,by omega,by omega,by simp,by simp⟩
    · exact ⟨F-y,y,by omega,Nat.le_refl _,by omega,by omega,by simp,by simp⟩
  · by_cases hx : x <= F
    · by_cases hy : y <= F-x
      · exact ⟨x,y,Nat.le_refl _,Nat.le_refl _,by omega,by omega,by simp,by simp⟩
      · exact ⟨x,F-x,Nat.le_refl _,by omega,by omega,by omega,by simp,by simp⟩
    · exact ⟨F,0,by omega,by omega,by omega,by omega,by simp,by simp⟩

theorem half_capacity (Cf Cg F D U delta d : Nat)
    (hdeg : d = Cf+Cg+F+D+U+delta)
    (hdelta : delta <= 4) (h : D+U <= F) :
    (d-3)/2 <= max Cf Cg + F := by
  have h1 : Cf <= max Cf Cg := Nat.le_max_left _ _
  have h2 : Cg <= max Cf Cg := Nat.le_max_right _ _
  omega

theorem dual_capacity (Cf Cg F d n : Nat)
    (hn : 2 <= n) (hd : 46 <= d)
    (ht : d+3*n+F <= 2*(Cf+Cg+F)) :
    26 <= Cf+Cg+F := by omega

theorem bounded_both (Cf Cg F d n : Nat)
    (hn : 2 <= n) (hd : 46 <= d) (hf : Cf <= 12) (hg : Cg <= 12)
    (ht : d+3*n+F <= 2*(Cf+Cg+F)) :
    13 <= Cf+F ∧ 13 <= Cg+F ∧ 26 <= Cf+Cg+F := by omega

end BalancedPorts54
#print axioms BalancedPorts54.total_pool
#print axioms BalancedPorts54.large_pool
#print axioms BalancedPorts54.large_pool_floor
#print axioms BalancedPorts54.independent_deficits
#print axioms BalancedPorts54.capacity_split
#print axioms BalancedPorts54.leaf_allocation
#print axioms BalancedPorts54.half_capacity
#print axioms BalancedPorts54.dual_capacity
#print axioms BalancedPorts54.bounded_both
