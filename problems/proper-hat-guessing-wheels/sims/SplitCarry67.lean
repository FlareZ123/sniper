import Std

namespace SplitCarry67

/-- Sum over the initial segment 0,...,n-1, kept elementary for core Lean. -/
def nsum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => nsum f n + f n

theorem nsum_add (f h : Nat → Nat) (n : Nat) :
    nsum (fun j => f j + h j) n = nsum f n + nsum h n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [nsum, ih]; omega

theorem nsum_const (b n : Nat) : nsum (fun _ => b) n = n*b := by
  induction n with
  | zero => simp [nsum]
  | succ n ih => simp only [nsum, ih, Nat.succ_mul]

theorem nsum_mono (f h : Nat → Nat) (n : Nat)
    (hh : ∀ j, j < n → f j ≤ h j) : nsum f n ≤ nsum h n := by
  induction n with
  | zero => simp [nsum]
  | succ n ih =>
    simp only [nsum]
    exact Nat.add_le_add (ih (fun j hj => hh j (by omega))) (hh n (by omega))

theorem nsum_congr (f h : Nat → Nat) (n : Nat)
    (hh : ∀ j, j < n → f j = h j) : nsum f n = nsum h n := by
  apply Nat.le_antisymm
  · exact nsum_mono f h n (fun j hj => Nat.le_of_eq (hh j hj))
  · exact nsum_mono h f n (fun j hj => Nat.le_of_eq (hh j hj).symm)

theorem nsum_append (f : Nat → Nat) (r n : Nat) :
    nsum f (r+n) = nsum f r + nsum (fun j => f (r+j)) n := by
  induction n with
  | zero => simp [nsum]
  | succ n ih =>
    rw [Nat.add_succ, nsum, nsum, ih]
    omega

/-- Number of visited residues in the terminal cyclic window of length w,
    starting with phase c. All translated ordinary source windows are obtained
    by changing c. The index j ranges over d consecutive target positions. -/
def visits (q a c w d : Nat) : Nat :=
  nsum (fun j => if q ≤ (c+a*j)%q+w then 1 else 0) d

theorem floor_step (q a c g j : Nat) (hq : 0 < q) (hw : g*a < q) :
    (c+a*(g+j))/q = (c+a*j)/q +
      (if q ≤ (c+a*j)%q+g*a then 1 else 0) := by
  have he : c+a*(g+j) = (c+a*j)+g*a := by
    rw [Nat.mul_add, Nat.mul_comm a g]; omega
  rw [he, Nat.add_div hq, Nat.div_eq_of_lt hw, Nat.mod_eq_of_lt hw]
  simp

theorem floor_span (q a c b d j : Nat) (hq : 0 < q)
    (hd : a*d ≤ q*b) :
    (c+a*(d+j))/q ≤ (c+a*j)/q+b := by
  have he : c+a*(d+j) ≤ (c+a*j)+q*b := by
    rw [Nat.mul_add]; omega
  calc
    (c+a*(d+j))/q ≤ ((c+a*j)+q*b)/q := Nat.div_le_div_right he
    _ = (c+a*j)/q+b := Nat.add_mul_div_left _ _ hq

/-- Exact cap for a length-(g*a) interval and a d-term progression of step a.
    No coprimality is needed for the count; it is needed only for relabeling
    the whole palette bijectively. -/
theorem split_carry_cap (q a c g b d : Nat) (hq : 0 < q)
    (hw : g*a < q) (hd : a*d ≤ q*b) :
    visits q a c (g*a) d ≤ g*b := by
  let F : Nat → Nat := fun j => (c+a*j)/q
  let I : Nat → Nat := fun j => if q ≤ (c+a*j)%q+g*a then 1 else 0
  have hstep : ∀ j, F (g+j) = F j + I j := fun j => floor_step q a c g j hq hw
  have h1 : nsum (fun j => F (g+j)) d = nsum F d + nsum I d := by
    rw [← nsum_add]
    exact nsum_congr _ _ _ (fun j _ => hstep j)
  have h2 := nsum_append F g d
  have h3 := nsum_append F d g
  rw [Nat.add_comm g d] at h2
  have htel : nsum F g + nsum I d = nsum (fun j => F (d+j)) g := by omega
  have hbound : nsum (fun j => F (d+j)) g ≤ nsum (fun j => F j+b) g := by
    exact nsum_mono _ _ _ (fun j _ => floor_span q a c b d j hq hd)
  rw [nsum_add, nsum_const] at hbound
  change nsum I d ≤ g*b
  omega

/-- Product-cap arithmetic for the source factorization w=g*a, s=g*b. -/
theorem factor_cap (q a c g b d : Nat) (hq : 0 < q) (hg : 0 < g)
    (hw : g*a < q) (hd : (g*a)*d ≤ q*(g*b)) :
    visits q a c (g*a) d ≤ g*b := by
  apply split_carry_cap q a c g b d hq hw
  apply Nat.le_of_mul_le_mul_left _ hg
  simpa only [Nat.mul_assoc, Nat.mul_left_comm q g b] using hd

/-- Equal modular images of two palette positions imply equality. -/
theorem unit_injective (q a x y : Nat) (hc : Nat.Coprime a q)
    (hx : x < q) (hy : y < q) (he : a*x%q = a*y%q) : x = y := by
  have lecase (u v : Nat) (hu : u < q) (hv : v ≤ u)
      (he : a*u%q = a*v%q) : u = v := by
    have hz := Nat.sub_mod_eq_zero_of_mod_eq he
    rw [← Nat.mul_sub_left_distrib] at hz
    have hd := hc.symm.dvd_of_dvd_mul_left (Nat.dvd_of_mod_eq_zero hz)
    have hz2 := Nat.mod_eq_zero_of_dvd hd
    rw [Nat.mod_eq_of_lt (by omega : u-v < q)] at hz2
    omega
  rcases Nat.le_total y x with h | h
  · exact lecase x y hx h he
  · exact (lecase y x hy h he.symm).symm

/-- The multiplier really is a color permutation, not just a progression. -/
theorem unit_permutation (q a : Nat) (hq : 0 < q) (hc : Nat.Coprime a q) :
    ((List.range q).map (fun j => a*j%q)).Perm (List.range q) := by
  let l := (List.range q).map (fun j => a*j%q)
  have hl : l.length = q := by simp [l]
  have hn : l.Nodup := by
    change List.Pairwise (fun x y => x ≠ y) l
    rw [List.pairwise_iff_getElem]
    intro i j hi hj hij he
    have hi' : i < q := by omega
    have hj' : j < q := by omega
    simp only [l, List.getElem_map, List.getElem_range] at he
    exact (Nat.ne_of_lt hij) (unit_injective q a i j hc hi' hj' he)
  have hs : l ⊆ List.range q := by
    intro x hx
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (Nat.mod_lt _ hq)
  apply (List.perm_ext_iff_of_nodup hn List.nodup_range).mpr
  intro x
  refine ⟨fun h => hs h, fun h => ?_⟩
  apply Classical.byContradiction
  intro hm
  have nd : (x::l).Nodup := List.nodup_cons.mpr ⟨hm, hn⟩
  have sub : (x::l) ⊆ List.range q := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact h
    · exact hs hy
  have bad := nd.length_le_of_subset sub
  simp only [List.length_cons, hl, List.length_range] at bad
  omega

/-- Translating the ordinary initial window to the terminal window. -/
theorem initial_terminal (q w x : Nat) (hq : 0 < q) (hw : w < q) :
    x%q < w ↔ q ≤ (x+(q-w))%q+w := by
  rw [← Nat.mod_add_mod]
  have hx := Nat.mod_lt x hq
  by_cases h : x%q < w
  · have hlt : x%q+(q-w) < q := by omega
    rw [Nat.mod_eq_of_lt hlt]
    omega
  · have hge : q ≤ x%q+(q-w) := by omega
    rw [Nat.mod_eq_sub_mod hge]
    have hlt : x%q+(q-w)-q < q := by omega
    rw [Nat.mod_eq_of_lt hlt]
    omega

/-- Actual ordinary cyclic interval overlap: domain positions u+j (mod q),
    mapped by the unit multiplier, tested against the source cyclic interval
    starting at v. The count is over target positions, which are distinct for
    d<=q; unit_permutation proves the relabeling preserves distinctness. -/
def overlap (q a u v w d : Nat) : Nat :=
  nsum (fun j => if ((a*((u+j)%q))%q+(q-v))%q < w then 1 else 0) d

theorem ordinary_interval_cap (q a u v g b d : Nat) (hq : 0 < q)
    (hg : 0 < g) (hw : g*a < q) (hd : (g*a)*d ≤ q*(g*b)) :
    overlap q a u v (g*a) d ≤ g*b := by
  let c := a*u+(q-v)+(q-g*a)
  have h : overlap q a u v (g*a) d = visits q a c (g*a) d := by
    unfold overlap visits
    apply nsum_congr
    intro j _
    have e1 : ((a*((u+j)%q))%q+(q-v))%q = (a*(u+j)+(q-v))%q := by
      rw [Nat.mul_mod_mod, Nat.mod_add_mod]
    have e2 : a*(u+j)+(q-v)+(q-g*a) = c+a*j := by
      dsimp [c]
      rw [Nat.mul_add]
      omega
    rw [e1]
    have hi := initial_terminal q (g*a) (a*(u+j)+(q-v)) hq hw
    rw [e2] at hi
    simp only [hi]
  rw [h]
  exact factor_cap q a c g b d hq hg hw hd

/-- The three prior gaps use the ordinary odd interval orientation. -/
theorem three_arithmetic_certificates :
    (Nat.Coprime 2399 32760 ∧ 7*2399 = 16793 ∧ 7*1170 = 8190 ∧
      16793*15977 ≤ 32760*8190) ∧
    (Nat.Coprime 2543 35224 ∧ 7*2543 = 17801 ∧ 7*1258 = 8806 ∧
      17801*17425 ≤ 35224*8806) ∧
    (Nat.Coprime 1663 37884 ∧ 11*1663 = 18293 ∧ 11*861 = 9471 ∧
      18293*19614 ≤ 37884*9471) := by decide

#print axioms nsum_append
#print axioms floor_step
#print axioms floor_span
#print axioms split_carry_cap
#print axioms factor_cap
#print axioms unit_injective
#print axioms unit_permutation
#print axioms initial_terminal
#print axioms ordinary_interval_cap
#print axioms three_arithmetic_certificates
end SplitCarry67
