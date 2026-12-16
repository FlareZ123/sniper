import Std
namespace MixedStep114

/-- The list of sums of all sublists of the given positive steps. -/
def cube : List (Nat × Int) → List Nat
  | [] => [0]
  | (a,_)::xs => cube xs ++ (cube xs).map (fun n => a+n)

def total : List (Nat × Int) → Nat
  | [] => 0
  | (a,_)::xs => a+total xs

/-- Evaluation of the product of commuting binomial shift operators.
    Integer-valued sequences modulo an arbitrary integer divisor are used
    as a self-contained Lean core; the prose argument works in the ring
    of algebraic integers and is applied to matrix entries. -/
def diff (u : Nat → Int) : List (Nat × Int) → Nat → Int
  | [], n => u n
  | (a,c)::xs,n => diff u xs (n+a) - c*diff u xs n

theorem cube_le_total (xs : List (Nat × Int)) (s : Nat) (hs : s ∈ cube xs) :
    s ≤ total xs := by
  induction xs generalizing s with
  | nil => simp [cube,total] at *; omega
  | cons ac xs ih =>
    rcases ac with ⟨a,c⟩
    simp only [cube,List.mem_append,List.mem_map] at hs
    simp only [total]
    rcases hs with h | ⟨x,h,rfl⟩
    · have hh := ih s h
      omega
    · have hh := ih x h
      omega

theorem diff_dvd_of_all (D : Int) (u : Nat → Int) (xs : List (Nat × Int)) (n : Nat)
    (h : ∀ s ∈ cube xs, D ∣ u (n+s)) : D ∣ diff u xs n := by
  induction xs generalizing n with
  | nil =>
    simpa [diff,cube] using h 0 (by simp [cube])
  | cons ac xs ih =>
    rcases ac with ⟨a,c⟩
    have h0 : D ∣ diff u xs n := ih n (fun s hs => h s (by simp [cube,hs]))
    have h1 : D ∣ diff u xs (n+a) := ih (n+a) (fun s hs => by
      have hh := h (a+s) (by simp [cube, List.mem_map,hs])
      simpa [Nat.add_assoc] using hh)
    simp only [diff]
    apply Int.dvd_sub h1
    obtain ⟨k,hk⟩ := h0
    exact ⟨c*k, by rw [hk]; ac_rfl⟩

/-- If all proper vertices of the cube have integral values, and the
    product of the shift operators is zero modulo D, so does the last vertex.
    All steps must be positive, so proper subsets have strictly smaller sum. -/
theorem diff_leading_dvd (D : Int) (u : Nat → Int) (xs : List (Nat × Int)) (n : Nat)
    (hpos : ∀ ac ∈ xs, 0 < ac.1)
    (hproper : ∀ s ∈ cube xs, s < total xs → D ∣ u (n+s))
    (hzero : D ∣ diff u xs n) : D ∣ u (n+total xs) := by
  induction xs generalizing n with
  | nil => simpa [diff,total] using hzero
  | cons ac xs ih =>
    rcases ac with ⟨a,c⟩
    have ha : 0<a := hpos (a,c) (by simp)
    have hrest : D ∣ diff u xs n := diff_dvd_of_all D u xs n (fun s hs => by
      apply hproper s (by simp [cube,hs])
      have hh := cube_le_total xs s hs
      simp [total]
      omega)
    have hc : D ∣ c*diff u xs n := by
      obtain ⟨k,hk⟩ := hrest
      exact ⟨c*k, by rw [hk]; ac_rfl⟩
    have hz : D ∣ diff u xs (n+a) := by
      have hh := Int.dvd_add hzero hc
      simpa [diff] using hh
    have htail : ∀ ac ∈ xs, 0 < ac.1 := fun ac hm => hpos ac (by simp [hm])
    have hp : ∀ s ∈ cube xs, s < total xs → D ∣ u (n+a+s) := by
      intro s hs hlt
      have hh := hproper (a+s) (by simp [cube,List.mem_map,hs]) (by simp [total]; omega)
      simpa [Nat.add_assoc] using hh
    have h := ih (n+a) htail hp hz
    simpa [total,Nat.add_assoc] using h

/-- An explicit example beating every arithmetic progression of length 3. -/
def ExS (n : Nat) : Prop := n=0 ∨ n=8 ∨ n=9 ∨ n=11 ∨ n=12 ∨ n=14 ∨ 16≤n

instance (n : Nat) : Decidable (ExS n) := by unfold ExS; infer_instance

theorem example_closed (x y : Nat) (hx : ExS x) (hy : ExS y) : ExS (x+y) := by
  unfold ExS at *
  omega

theorem example_cube : ¬ ExS 15 ∧
    ∀ s ∈ cube [(1,0),(3,0),(3,0)], s < 7 → ExS (8+s) := by
  simp [cube,ExS]

-- All possible last gaps and positive progression steps are covered by Fin 16.
theorem example_no_three_AP : ∀ g q : Fin 16,
    0 < q.val → 3*q.val ≤ g.val → ¬ ExS g.val →
    ¬ (ExS (g.val-q.val) ∧ ExS (g.val-2*q.val) ∧ ExS (g.val-3*q.val)) := by
  decide

/-- A two-point residue set in an odd cyclic group has no nonconstant
    three-term arithmetic progression. The modulus need not be prime. -/
theorem two_residue_progression (p a x y z : Nat)
    (ha : 0<a ∧ a<p) (hodd : p%2=1)
    (hx : x%p=0 ∨ x%p=a) (hy : y%p=0 ∨ y%p=a) (hz : z%p=0 ∨ z%p=a)
    (hAP : x+z=y+y) : x%p=y%p ∧ y%p=z%p := by
  have h2a : (a+a)%p ≠ a := by
    intro h
    by_cases hlt : a+a<p
    · rw [Nat.mod_eq_of_lt hlt] at h
      omega
    · have hlt' : a+a-p<p := by omega
      rw [Nat.mod_eq_sub_mod (by omega : a+a≥p),Nat.mod_eq_of_lt hlt'] at h
      omega
  have h20 : (a+a)%p ≠ 0 := by
    intro h
    by_cases hlt : a+a<p
    · rw [Nat.mod_eq_of_lt hlt] at h
      omega
    · have hlt' : a+a-p<p := by omega
      rw [Nat.mod_eq_sub_mod (by omega : a+a≥p),Nat.mod_eq_of_lt hlt'] at h
      omega
  have hmod : (x%p+z%p)%p = (y%p+y%p)%p := by
    rw [←Nat.add_mod,←Nat.add_mod,hAP]
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> rcases hz with hz|hz <;>
    simp [hx,hy,hz,Nat.mod_eq_of_lt ha.2] at hmod ⊢ <;> omega

theorem coprime_prod (p : Nat) (ps : List Nat)
    (h : ∀ q ∈ ps, Nat.Coprime p q) : Nat.Coprime p ps.prod := by
  induction ps with
  | nil => simp
  | cons q qs ih =>
    rw [List.prod_cons]
    exact Nat.Coprime.mul_right (h q (by simp)) (ih (fun r hr => h r (by simp [hr])))

theorem prod_dvd_of_all (ps : List Nat) (n : Nat)
    (hcop : ps.Pairwise Nat.Coprime) (h : ∀ p ∈ ps, p ∣ n) : ps.prod ∣ n := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := List.pairwise_cons.mp hcop
    rw [List.prod_cons]
    exact (coprime_prod p ps hp.1).mul_dvd_of_dvd_of_dvd
      (h p (by simp)) (ih hp.2 (fun q hq => h q (by simp [hq])))

/-- The CRT uniqueness statement used for the short interval. -/
theorem residues_unique (ps : List Nat) (x y : Nat)
    (hcop : ps.Pairwise Nat.Coprime) (hsmall : x-y<ps.prod ∧ y-x<ps.prod)
    (hres : ∀ p ∈ ps, x%p=y%p) : x=y := by
  have hd1 := prod_dvd_of_all ps (x-y) hcop (fun p hp =>
    Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq (hres p hp)))
  have hd2 := prod_dvd_of_all ps (y-x) hcop (fun p hp =>
    Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq (hres p hp).symm))
  by_cases he : x=y
  · exact he
  · by_cases hxy : x<y
    · have hh := Nat.le_of_dvd (by omega : 0<y-x) hd2
      omega
    · have hh := Nat.le_of_dvd (by omega : 0<x-y) hd1
      omega

/-- No nonconstant three-term AP in a short CRT box of two residues per modulus. -/
theorem crt_box_no_AP (ps : List Nat) (a : Nat → Nat) (x y z : Nat)
    (hcop : ps.Pairwise Nat.Coprime)
    (hmod : ∀ p ∈ ps, (0<a p ∧ a p<p) ∧ p%2=1)
    (hx : ∀ p ∈ ps, x%p=0 ∨ x%p=a p)
    (hy : ∀ p ∈ ps, y%p=0 ∨ y%p=a p)
    (hz : ∀ p ∈ ps, z%p=0 ∨ z%p=a p)
    (hsmall : x-y<ps.prod ∧ y-x<ps.prod) (hAP : x+z=y+y) : x=y ∧ y=z := by
  have hxy := residues_unique ps x y hcop hsmall (fun p hp =>
    (two_residue_progression p (a p) x y z (hmod p hp).1 (hmod p hp).2
      (hx p hp) (hy p hp) (hz p hp) hAP).1)
  exact ⟨hxy,by omega⟩

/-- A sum of numbers all divisible by p is divisible by p. -/
theorem sum_map_dvd (p : Nat) (xs : List Nat) (a : Nat → Nat)
    (h : ∀ x ∈ xs, p ∣ a x) : p ∣ (xs.map a).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    exact Nat.dvd_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

/-- If the steps are coordinate-selective, their selected sum has precisely
    the expected residue at every coordinate, including omitted coordinates. -/
theorem selective_sum_mod (p : Nat) (xs : List Nat) (a : Nat → Nat)
    (hnd : xs.Nodup) (hsel : ∀ x ∈ xs, x≠p → p ∣ a x) :
    ((xs.map a).sum)%p = if p∈xs then (a p)%p else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hnd' := List.nodup_cons.mp hnd
    by_cases he : x=p
    · subst x
      have hd := sum_map_dvd p xs a (fun x hx =>
        hsel x (by simp [hx]) (by intro h; exact hnd'.1 (h ▸ hx)))
      simp only [List.map_cons,List.sum_cons,List.mem_cons, true_or,ite_true]
      rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,Nat.add_zero,Nat.mod_mod]
    · have hd := hsel x (by simp) he
      have hi := ih hnd'.2 (fun y hy hne => hsel y (by simp [hy]) hne)
      simp only [List.map_cons,List.sum_cons,List.mem_cons,Ne.symm he,false_or]
      rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,Nat.zero_add,Nat.mod_mod,hi]

/-- Every selected sum has cardinality as its residue in the global modulus
    whenever each individual step has residue 1. -/
theorem global_sum_mod (q : Nat) (xs : List Nat) (a : Nat → Nat)
    (h : ∀ x ∈ xs, a x%q=1) : ((xs.map a).sum)%q=xs.length%q := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hi := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    rw [Nat.add_mod,hx,hi,Nat.add_comm, Nat.mod_add_mod]

#print axioms cube_le_total
#print axioms diff_dvd_of_all
#print axioms diff_leading_dvd
#print axioms example_closed
#print axioms example_cube
#print axioms example_no_three_AP
#print axioms two_residue_progression
#print axioms coprime_prod
#print axioms prod_dvd_of_all
#print axioms residues_unique
#print axioms crt_box_no_AP
#print axioms sum_map_dvd
#print axioms selective_sum_mod
#print axioms global_sum_mod
end MixedStep114
