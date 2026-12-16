import Std

namespace NBNeighborBudget36

def firstNeighbor {V : Type} (adj : V → V → Prop) (path : Nat → V)
    (v u : V) (t : Nat) : Prop :=
  path 0 ≠ v ∧ path t = u ∧ adj v u ∧ ∀ i < t, ¬ adj v (path i)

-- The two entrance events on an undirected edge cannot occur on one walk.
theorem opposite_first_neighbor_disjoint {V : Type} (adj : V → V → Prop)
    (path : Nat → V) (symm : ∀ a b, adj a b → adj b a)
    (step : ∀ i, adj (path i) (path (i+1)))
    (u v : V) (huv : u ≠ v) (t s : Nat)
    (h : firstNeighbor adj path v u t) : ¬ firstNeighbor adj path u v s := by
  intro k
  rcases h with ⟨h0, ht, _, hfirst⟩
  rcases k with ⟨k0, ks, _, kfirst⟩
  rcases Nat.lt_trichotomy t s with hlt | heq | hgt
  · cases t with
    | zero => exact k0 ht
    | succ i =>
      have hi : i < s := by omega
      have hadj := symm _ _ (step i)
      have hpath : path (i+1) = u := ht
      rw [hpath] at hadj
      exact kfirst i hi hadj
  · subst s
    exact huv (ht.symm.trans ks)
  · cases s with
    | zero => exact h0 ks
    | succ i =>
      have hi : i < t := by omega
      have hadj := symm _ _ (step i)
      have hpath : path (i+1) = v := ks
      rw [hpath] at hadj
      exact hfirst i hi hadj

-- Endpoint-share projection and its lost Foster budget (cleared denominators).
theorem share_loss (s t ell : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hs1 : s < 1) (ht1 : t < 1)
    (hell : ell*(1-s*t)=s+t-2*s*t) : s+t-ell ≤ 2*s*t := by
  have hst := Rat.mul_le_mul_of_nonneg_right (by grind : s ≤ 1) ht
  have hpos : 0 < 1-s*t := by grind
  have ha := Rat.mul_nonneg hs (by grind : 0 ≤ 1-t)
  have hb := Rat.mul_nonneg ht (by grind : 0 ≤ 1-s)
  have hc : 0 ≤ s+t-2*s*t := by grind
  have hd := Rat.mul_nonneg (Rat.mul_nonneg hs ht) hc
  have hm : (s+t-ell)*(1-s*t) ≤ (2*s*t)*(1-s*t) := by grind
  exact Rat.le_of_mul_le_mul_right hm hpos

theorem share_product_cap (s t a : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hsa : s ≤ a) (hta : t ≤ a) : 2*s*t ≤ a*(s+t) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hsa ht
  have h2 := Rat.mul_le_mul_of_nonneg_right hta hs
  grind

theorem spike_cap (s t b : Rat) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hs1 : s < 1) (ht1 : t < 1) (hb : b*(1-s*t)=t*(1-s)) :
    0 ≤ b ∧ b ≤ t := by
  have hst := Rat.mul_le_mul_of_nonneg_right (by grind : s ≤ 1) ht
  have hpos : 0 < 1-s*t := by grind
  have h1 := Rat.mul_nonneg ht (by grind : 0 ≤ 1-s)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg hs ht) (by grind : 0 ≤ 1-t)
  constructor
  · have hh : 0*(1-s*t) ≤ b*(1-s*t) := by grind
    exact Rat.le_of_mul_le_mul_right hh hpos
  · have hh : b*(1-s*t) ≤ t*(1-s*t) := by grind
    exact Rat.le_of_mul_le_mul_right hh hpos

-- The target-centered baseline/residual cross term is the residual diagonal,
-- not its square root.  All quantities are finite rational weighted sums.
theorem cross_exact (b s delta base2 res2 cross norm2 : Rat)
    (hbase : base2=b*b*(1-s)) (hcross : cross=b*delta)
    (hexpand : norm2=base2+2*cross+res2) :
    norm2=res2+2*b*delta+b*b*(1-s) := by grind

theorem centered_column_bound (a b s delta res2 z : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hba : b ≤ a)
    (hs : 0 ≤ s) (hd : 0 ≤ delta) (hr : res2 ≤ delta)
    (hz : z=res2+2*b*delta+b*b*(1-s)) :
    z ≤ (1+2*a)*delta+a*a := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hba hd
  have h2 := Rat.mul_le_mul_of_nonneg_right hba hb
  have h3 := Rat.mul_le_mul_of_nonneg_left hba ha
  have h4 := Rat.mul_nonneg (Rat.mul_nonneg hb hb) hs
  grind

theorem charge_edge (q r delta : Rat) (h : q+r ≤ 1) (hd : 0 ≤ delta) :
    q*delta+r*delta ≤ delta := by
  have hh := Rat.mul_le_mul_of_nonneg_right h hd
  grind

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

theorem charge_sum {I : Type} (xs : List I) (q r delta : I → Rat)
    (h : ∀ e ∈ xs, q e+r e ≤ 1 ∧ 0 ≤ delta e) :
    sumOn xs (fun e => q e*delta e+r e*delta e) ≤ sumOn xs delta := by
  induction xs with
  | nil => simp [sumOn]
  | cons e xs ih =>
    have he := h e (by simp)
    have h1 := charge_edge (q e) (r e) (delta e) he.1 he.2
    have h2 := ih (fun f hf => h f (by simp [hf]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem foster_budget (n a loss excess : Rat)
    (hl : loss ≤ a*n) (hf : excess=loss-1) : excess ≤ a*n-1 := by grind

theorem normalized_coeff (D a k : Rat) (_hD : 2 < D)
    (ha : a*(D-1)=1) (hk : k*(D-2)=D-1) :
    ((D-2)*(D-1))*(D*k*(a+3*a*a))=D*(D+2) := by
  have h1 : (D-2)*k=D-1 := by grind
  have h2 : (D-1)*a=1 := by grind
  calc
    ((D-2)*(D-1))*(D*k*(a+3*a*a)) =
        D*((D-2)*k)*((D-1)*a+3*((D-1)*a)*a) := by grind
    _ = D*(D-1)*(1+3*a) := by rw [h1,h2]; grind
    _ = D*((D-1)+3*((D-1)*a)) := by grind
    _ = D*(D+2) := by rw [h2]; grind

#print axioms opposite_first_neighbor_disjoint
#print axioms share_loss
#print axioms share_product_cap
#print axioms spike_cap
#print axioms cross_exact
#print axioms centered_column_bound
#print axioms charge_edge
#print axioms charge_sum
#print axioms foster_budget
#print axioms normalized_coeff
end NBNeighborBudget36
