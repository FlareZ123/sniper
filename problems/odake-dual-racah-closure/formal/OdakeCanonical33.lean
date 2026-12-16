import Std
namespace OdakeCanonical33

-- The degree spectrum of the divided-difference multiplier algebra.
def ordinary (m k : Nat) : Prop := k = 0 ∨ m ≤ k

def apery (m d r : Nat) : Nat := if r = 0 then 0 else if r < m then d+r else r

theorem apery_in_spectrum (m d r : Nat) (hm : m ≤ d) (_hd : 0 < d)
    (hr : r < d) : ordinary m (apery m d r) ∧ apery m d r % d = r := by
  unfold apery ordinary
  by_cases h0 : r=0
  · subst r; simp
  · simp only [h0, ite_false]
    by_cases h : r<m
    · simp only [h, ite_true]
      constructor
      · omega
      · rw [Nat.add_mod, Nat.mod_self, Nat.mod_eq_of_lt hr, Nat.zero_add,
          Nat.mod_eq_of_lt hr]
    · simp only [h, ite_false]
      exact ⟨Or.inr (by omega), Nat.mod_eq_of_lt hr⟩

theorem apery_minimal (m d r k : Nat) (_hm : m≤d) (_hd : 0<d)
    (_hr : r<d) (hk : ordinary m k) (hres : k%d=r) : apery m d r ≤ k := by
  unfold apery ordinary at *
  by_cases h0 : r=0
  · simp [h0]
  · simp only [h0, ite_false]
    by_cases h : r<m
    · simp only [h, ite_true]
      have hmod := Nat.mod_add_div k d
      rw [hres] at hmod
      have hk0 : k≠0 := by intro hh; subst k; simp at hres; omega
      have hmk : m≤k := hk.resolve_left hk0
      have hq : 0<k/d := by
        by_cases hz : k/d=0
        · rw [hz, Nat.mul_zero, Nat.add_zero] at hmod
          omega
        · exact Nat.pos_of_ne_zero hz
      have hh := Nat.mul_le_mul_left d (show 1≤k/d by omega)
      simp only [Nat.mul_one] at hh
      omega
    · simp only [h, ite_false]
      have hmod := Nat.mod_le k d
      omega

theorem apery_max_bound (m d r : Nat) (hm : 2≤m) (_hd : m≤d)
    (hr : r<d) : apery m d r ≤ d+m-1 := by
  unfold apery
  split <;> try omega
  split <;> omega

theorem apery_max_attained (m d : Nat) (hm : 2≤m) (hd : m≤d) :
    m-1<d ∧ apery m d (m-1)=d+m-1 := by
  constructor
  · omega
  · have h0 : m-1≠0 := by omega
    have h1 : m-1<m := by omega
    simp only [apery, h0, ite_false, h1, ite_true]
    omega

-- Any two-generated polynomial subalgebra with fraction field K(u) has
-- a reflected Apery set, by the trace-dual proof in the manuscript.
-- An ordinary degree spectrum with m>=3 cannot have that property.
theorem ordinary_not_reflected (m d M : Nat) (hm : 3≤m) (hd : m≤d)
    (href : ∀ r, r<d → ∃ s, s<d ∧ apery m d r + apery m d s = M) : False := by
  have hd0 : 0<d := by omega
  obtain ⟨s0, hs0, hM⟩ := href 0 hd0
  have hzero : apery m d 0=0 := by simp [apery]
  rw [hzero,Nat.zero_add] at hM
  have hMle := apery_max_bound m d s0 (by omega) hd hs0
  obtain ⟨hr, hmax⟩ := apery_max_attained m d (by omega) hd
  obtain ⟨s, hs, hsum⟩ := href (m-1) hr
  rw [hmax] at hsum
  have hMeq : M=d+m-1 := by omega
  have hr2 : m-2<d := by omega
  have h02 : m-2≠0 := by omega
  have h12 : m-2<m := by omega
  have hap : apery m d (m-2)=d+(m-2) := by simp [apery, h02, h12]
  obtain ⟨v,hv,hvsum⟩ := href (m-2) hr2
  rw [hap, hMeq] at hvsum
  have hone : apery m d v=1 := by omega
  have hmem := (apery_in_spectrum m d v hd hd0 hv).1
  unfold ordinary at hmem
  rw [hone] at hmem
  omega

-- A codimension-one ordinary spectrum has the expected reflection.
theorem codim_one_reflected (d : Nat) (hd : 2≤d) :
    ∀ r, r<d → ∃ s, s<d ∧ apery 2 d r+apery 2 d s=d+1 := by
  intro r hr
  by_cases h0 : r=0
  · subst r
    refine ⟨1,by omega,?_⟩
    simp [apery]
  · by_cases h1 : r=1
    · subst r
      exact ⟨0,by omega,by simp [apery]⟩
    · have h2 : ¬r<2 := by omega
      refine ⟨d+1-r,by omega,?_⟩
      have h3 : d+1-r≠0 := by omega
      have h4 : ¬d+1-r<2 := by omega
      simp only [apery,h0,h2,h3,h4,ite_false]
      omega

#print axioms apery_in_spectrum
#print axioms apery_minimal
#print axioms apery_max_bound
#print axioms apery_max_attained
#print axioms ordinary_not_reflected
#print axioms codim_one_reflected

-- The surviving products modulo the regular parameter T in a weighted
-- tangent path. false = G, true = H. The zero output is none.
def gh (r : Nat → Nat) (i j : Nat) : Option (Nat × Bool) :=
  if j ≤ i ∧ r i % 2 = 0 ∧ r j = 1 then some (i,true) else none

def hh (r : Nat → Nat) (i j : Nat) : Option (Nat × Bool) :=
  if i ≤ j then
    if r i = 1 ∧ r j % 2 = 1 then some (j,false) else none
  else if r j = 1 ∧ r i % 2 = 1 then some (i,false) else none

def prod (r : Nat → Nat) (i : Nat) (u : Bool) (j : Nat) (v : Bool) : Option (Nat × Bool) :=
  match u,v with
  | false,false => none
  | false,true => gh r i j
  | true,false => gh r j i
  | true,true => hh r i j

theorem early_socle (r : Nat → Nat) (i j : Nat) (u v : Bool)
    (h : ∀ k, k ≤ i → r k ≠ 1) : prod r i u j v = none := by
  have hi := h i (by omega)
  by_cases hj : j ≤ i
  · have hj1 := h j hj
    cases u <;> cases v <;> simp [prod, gh, hh, hj1, hi, hj]
  · have hij : i ≤ j := by omega
    cases u <;> cases v <;> simp [prod, gh, hh, hi, hj, hij]

theorem odd_G_socle (r : Nat → Nat) (i j : Nat) (v : Bool)
    (h : r i % 2 = 1) : prod r i false j v = none := by
  cases v <;> simp [prod, gh, show ¬r i % 2 = 0 by omega]

theorem even_H_socle (r : Nat → Nat) (i j : Nat) (v : Bool)
    (h : r i % 2 = 0) : prod r i true j v = none := by
  have hn : r i ≠ 1 := by omega
  cases v <;> simp [prod, gh, hh, hn, show ¬r i % 2 = 1 by omega]

theorem late_even_detected (r : Nat → Nat) (p i : Nat)
    (hp : r p = 1) (hi : p ≤ i) (he : r i % 2 = 0) :
    prod r i false p true = some (i,true) := by
  simp [prod, gh, hp, hi, he]

theorem late_odd_detected (r : Nat → Nat) (p i : Nat)
    (hp : r p = 1) (hi : p ≤ i) (ho : r i % 2 = 1) :
    prod r i true p true = some (i,false) := by
  change hh r i p = some (i,false)
  by_cases h : i ≤ p
  · have heq : i = p := by omega
    subst i
    simp [hh, hp]
  · simp [hh, h, hp, ho]

theorem socle_count (n p : Nat) (h : p ≤ n) : 2*p+(n-p)=n+p := by omega

theorem loop_extra_socle (r0 a b e : Nat) (hr : 1 ≤ r0) (_he : e ≤ 1) :
    0 < 2*r0+1 ∧ 0 < r0+e ∧ 0 < r0+1-e ∧ 0 < r0+a ∧ 0 < r0+b := by omega

#print axioms early_socle
#print axioms odd_G_socle
#print axioms even_H_socle
#print axioms late_even_detected
#print axioms late_odd_detected
#print axioms socle_count
#print axioms loop_extra_socle
end OdakeCanonical33
