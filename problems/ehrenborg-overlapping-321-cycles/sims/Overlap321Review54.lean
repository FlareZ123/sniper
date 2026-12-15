import Std
set_option autoImplicit false
set_option warningAsError true

namespace Overlap321Review54

/-- A local inversion relation of span at most n, periodic under a shift d.
    The two triangle conditions encode total ordering and 321 avoidance. -/
structure Local321 (n d : Nat) where
  inv : Int → Int → Prop
  span : ∀ {i j}, inv i j → i < j ∧ j-i ≤ (n:Int)
  periodic : ∀ i j, inv i j ↔ inv (i+(d:Int)) (j+(d:Int))
  noConsecutive : ∀ {i j k}, i < j → j < k → k-i ≤ (n:Int) →
    inv i j → inv j k → False
  splitInv : ∀ {i j k}, i < j → j < k → k-i ≤ (n:Int) →
    inv i k → inv i j ∨ inv j k

theorem no_high_to_low {n d : Nat} (P : Local321 n d) (hn : d+1 ≤ n)
    {i t : Int} (hH : P.inv t (i+(d:Int))) (hL : P.inv i (t+1)) : False := by
  have hs := (P.periodic i (t+1)).mp hL
  have hs1 := P.span hH
  have hs2 := P.span hs
  exact P.noConsecutive hs1.1 hs2.1 (by omega) hH hs

theorem interval_high {n d : Nat} (P : Local321 n d) (hn : d+1 ≤ n)
    {i a b : Int} (hab : a ≤ b) (hA : P.inv a (i+(d:Int)))
    (hcover : ∀ t : Int, a ≤ t → t ≤ b → P.inv t (i+(d:Int)) ∨ P.inv i t) :
    P.inv b (i+(d:Int)) := by
  have hrec : ∀ k : Nat, a+(k:Int) ≤ b → P.inv (a+(k:Int)) (i+(d:Int)) := by
    intro k
    induction k with
    | zero => intro _; simpa using hA
    | succ k ih =>
      intro hb
      have hp := ih (by omega)
      rcases hcover (a+((k+1:Nat):Int)) (by omega) hb with hh | hl
      · exact hh
      · have hL : P.inv i ((a+(k:Int))+1) := by
          have he : a+((k+1:Nat):Int) = (a+(k:Int))+1 := by omega
          rw [he] at hl
          exact hl
        exact False.elim (no_high_to_low P hn hp hL)
  let k := (b-a).toNat
  have he : a+(k:Int) = b := by dsimp [k]; omega
  have hh := hrec k (by omega)
  rw [he] at hh
  exact hh

/-- For n>d>0, same-residue positions one period apart cannot invert. -/
theorem same_residue_increasing {n d : Nat} (P : Local321 n d)
    (hd : 0 < d) (hn : d+1 ≤ n) (i : Int) :
    ¬ P.inv i (i+(d:Int)) := by
  intro h
  by_cases hd1 : d = 1
  · have hs := (P.periodic i (i+(d:Int))).mp h
    exact P.noConsecutive (by omega) (by omega) (by omega) h hs
  · have hfirst : P.inv (i+1) (i+(d:Int)) := by
      rcases P.splitInv (by omega : i < i+1) (by omega : i+1 < i+(d:Int))
          (by omega) h with hl | hh
      · have hs := (P.periodic i (i+1)).mp hl
        exact False.elim (P.noConsecutive (by omega) (by omega) (by omega) h hs)
      · exact hh
    have hlast : P.inv i (i+(d:Int)-1) := by
      rcases P.splitInv (by omega : i < i+(d:Int)-1)
          (by omega : i+(d:Int)-1 < i+(d:Int)) (by omega) h with hl | hh
      · exact hl
      · have hback : P.inv (i-1) i := by
          apply (P.periodic (i-1) i).mpr
          have he : i-1+(d:Int) = i+(d:Int)-1 := by omega
          rw [he]
          exact hh
        exact False.elim (P.noConsecutive (by omega) (by omega) (by omega) hback h)
    have hcover : ∀ t : Int, i+1 ≤ t → t ≤ i+(d:Int)-1 →
        P.inv t (i+(d:Int)) ∨ P.inv i t := by
      intro t ht1 ht2
      exact (P.splitInv (by omega : i < t) (by omega : t < i+(d:Int))
        (by omega) h).symm
    have hh := interval_high P hn (by omega) hfirst hcover
    exact P.noConsecutive (by omega) (by omega) (by omega) hlast hh

/-- Every incoming inversion can be shortened below one period at its fixed sink. -/
theorem short_incoming {n d : Nat} (P : Local321 n d)
    (hd : 0 < d) (hn : d+1 ≤ n) {a b : Int} (h : P.inv a b) :
    ∃ a', P.inv a' b ∧ b-a' < (d:Int) := by
  have hs := P.span h
  by_cases hlt : b-a < (d:Int)
  · exact ⟨a,h,hlt⟩
  · have hgt : a+(d:Int) < b := by
      by_cases he : b = a+(d:Int)
      · exact False.elim (same_residue_increasing P hd hn a (he ▸ h))
      · omega
    have h' : P.inv (a+(d:Int)) b := by
      rcases P.splitInv (by omega : a < a+(d:Int)) hgt hs.2 h with h0 | h1
      · exact False.elim (same_residue_increasing P hd hn a h0)
      · exact h1
    exact short_incoming P hd hn h'
termination_by (b-a).toNat
decreasing_by omega

/-- Every outgoing inversion can be shortened below one period at its fixed source. -/
theorem short_outgoing {n d : Nat} (P : Local321 n d)
    (hd : 0 < d) (hn : d+1 ≤ n) {a b : Int} (h : P.inv a b) :
    ∃ b', P.inv a b' ∧ b'-a < (d:Int) := by
  have hs := P.span h
  by_cases hlt : b-a < (d:Int)
  · exact ⟨b,h,hlt⟩
  · have hgt : a < b-(d:Int) := by
      by_cases he : b = a+(d:Int)
      · exact False.elim (same_residue_increasing P hd hn a (he ▸ h))
      · omega
    have h' : P.inv a (b-(d:Int)) := by
      rcases P.splitInv hgt (by omega : b-(d:Int) < b) hs.2 h with h0 | h1
      · exact h0
      · have he : b-(d:Int)+(d:Int) = b := by omega
        exact False.elim (same_residue_increasing P hd hn (b-(d:Int)) (by rw [he]; exact h1))
    exact short_outgoing P hd hn h'
termination_by (b-a).toNat
decreasing_by omega

/-- The nontrivial source/sink dichotomy in the stable range. -/
theorem no_source_sink {n d : Nat} (P : Local321 n d)
    (hd : 0 < d) (hn : d+1 ≤ n) {a i b : Int}
    (hin : P.inv a i) (hout : P.inv i b) : False := by
  obtain ⟨a', ha, hal⟩ := short_incoming P hd hn hin
  obtain ⟨b', hb, hbl⟩ := short_outgoing P hd hn hout
  have hsa := P.span ha
  have hsb := P.span hb
  by_cases hs : b'-a' ≤ (n:Int)
  · exact P.noConsecutive hsa.1 hsb.1 hs ha hb
  · have hA := (P.periodic a' i).mp ha
    have hcover : ∀ t : Int, a'+(d:Int) ≤ t → t ≤ b' →
        P.inv t (i+(d:Int)) ∨ P.inv i t := by
      intro t h1 h2
      by_cases he1 : t = a'+(d:Int)
      · exact Or.inl (he1 ▸ hA)
      by_cases he2 : t = b'
      · exact Or.inr (he2 ▸ hb)
      rcases P.splitInv (by omega : a'+(d:Int) < t)
          (by omega : t < i+(d:Int)) (by omega) hA with hat | hhigh
      · rcases P.splitInv (by omega : i < t)
            (by omega : t < b') (by omega) hb with hlow | htb
        · exact Or.inr hlow
        · exact False.elim (P.noConsecutive (by omega) (by omega) (by omega) hat htb)
      · exact Or.inl hhigh
    have hH := interval_high P hn (by omega) hA hcover
    exact P.noConsecutive (by omega) (by omega) (by omega) hb hH

/-- Periodicity extends to every integral number of periods. -/
theorem periodic_nat {n d : Nat} (P : Local321 n d) (k : Nat) (i j : Int) :
    P.inv i j ↔ P.inv (i+(k:Int)*(d:Int)) (j+(k:Int)*(d:Int)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [ih]
    have hi : i+((k+1:Nat):Int)*(d:Int) = (i+(k:Int)*(d:Int))+(d:Int) := by
      simp only [Int.natCast_succ, Int.add_mul, Int.one_mul]
      omega
    have hj : j+((k+1:Nat):Int)*(d:Int) = (j+(k:Int)*(d:Int))+(d:Int) := by
      simp only [Int.natCast_succ, Int.add_mul, Int.one_mul]
      omega
    rw [hi, hj]
    exact P.periodic _ _

theorem periodic_int {n d : Nat} (P : Local321 n d) (k i j : Int) :
    P.inv i j ↔ P.inv (i+k*(d:Int)) (j+k*(d:Int)) := by
  by_cases hk : 0 ≤ k
  · have he : (k.toNat:Int) = k := by omega
    simpa [he] using periodic_nat P k.toNat i j
  · have he : ((-k).toNat:Int) = -k := by omega
    have h := periodic_nat P (-k).toNat (i+k*(d:Int)) (j+k*(d:Int))
    rw [he, Int.neg_mul] at h
    have hi : i+k*(d:Int)+ -(k*(d:Int)) = i := by omega
    have hj : j+k*(d:Int)+ -(k*(d:Int)) = j := by omega
    rw [hi,hj] at h
    exact h.symm

/-- A residue class cannot be both an inversion source and a sink.
    Endpoints are not required to be chosen from the same representative. -/
theorem no_residue_source_sink {n d : Nat} (P : Local321 n d)
    (hd : 0 < d) (hn : d+1 ≤ n) {a i j b k : Int}
    (hshift : j = i+k*(d:Int))
    (hin : P.inv a i) (hout : P.inv j b) : False := by
  have hh := (periodic_int P (-k) j b).mp hout
  rw [hshift,Int.neg_mul] at hh
  have he : i+k*(d:Int)+ -(k*(d:Int)) = i := by omega
  rw [he] at hh
  exact no_source_sink P hd hn hin hh

/-- The order on the values at two positions, defined entirely by local
    inversions. For a finite window, it determines a tournament. -/
def valLT {n d : Nat} (P : Local321 n d) (i j : Int) : Prop :=
  (i < j ∧ ¬ P.inv i j) ∨ (j < i ∧ P.inv j i)

theorem valLT_irrefl {n d : Nat} (P : Local321 n d) (i : Int) :
    ¬ valLT P i i := by
  intro h
  rcases h with h | h <;> omega

theorem valLT_total {n d : Nat} (P : Local321 n d) {i j : Int}
    (hne : i ≠ j) : valLT P i j ∨ valLT P j i := by
  by_cases hij : i < j
  · by_cases h : P.inv i j
    · exact Or.inr (Or.inr ⟨hij,h⟩)
    · exact Or.inl (Or.inl ⟨hij,h⟩)
  · have hji : j < i := by omega
    by_cases h : P.inv j i
    · exact Or.inl (Or.inr ⟨hji,h⟩)
    · exact Or.inr (Or.inl ⟨hji,h⟩)

theorem valLT_asymm {n d : Nat} (P : Local321 n d) {i j : Int}
    (h : valLT P i j) : ¬ valLT P j i := by
  intro h'
  rcases h with h | h <;> rcases h' with h' | h'
  · omega
  · exact h.2 h'.2
  · exact h'.2 h.2
  · omega

/-- Transitivity on any interval [a,a+n], so each window has a unique
    standardization. The six positional orderings reduce to the two
    local triangle inequalities. -/
theorem valLT_trans_window {n d : Nat} (P : Local321 n d) {a i j k : Int}
    (hi : a ≤ i ∧ i ≤ a+(n:Int))
    (hj : a ≤ j ∧ j ≤ a+(n:Int))
    (hk : a ≤ k ∧ k ≤ a+(n:Int))
    (hij : valLT P i j) (hjk : valLT P j k) :
    valLT P i k := by
  rcases hij with h1 | h1 <;> rcases hjk with h2 | h2
  · -- i<j<k, neither short pair is inverted.
    refine Or.inl ⟨by omega,?_⟩
    intro h
    rcases P.splitInv h1.1 h2.1 (by omega) h with h | h
    · exact h1.2 h
    · exact h2.2 h
  · -- i<j, k<j, (k,j) inverted, (i,j) not.
    by_cases h : i < k
    · refine Or.inl ⟨h,?_⟩
      intro h'
      exact P.noConsecutive h h2.1 (by omega) h' h2.2
    · by_cases he : i=k
      · subst k
        exact False.elim (h1.2 h2.2)
      · have hk' : k < i := by omega
        rcases P.splitInv hk' h1.1 (by omega) h2.2 with hh | hh
        · exact Or.inr ⟨hk',hh⟩
        · exact False.elim (h1.2 hh)
  · -- j<i, j<k, (j,i) inverted, (j,k) not.
    by_cases h : i < k
    · refine Or.inl ⟨h,?_⟩
      intro h'
      exact P.noConsecutive h1.1 h (by omega) h1.2 h'
    · by_cases he : i=k
      · subst k
        exact False.elim (h2.2 h1.2)
      · have hk' : k < i := by omega
        rcases P.splitInv h2.1 hk' (by omega) h1.2 with hh | hh
        · exact False.elim (h2.2 hh)
        · exact Or.inr ⟨hk',hh⟩
  · -- k<j<i, two consecutive inversions are forbidden.
    exact False.elim (P.noConsecutive h2.1 h1.1 (by omega) h2.2 h1.2)

theorem no321_window {n d : Nat} (P : Local321 n d) {i j k : Int}
    (hij : i < j) (hjk : j < k) (hspan : k-i ≤ (n:Int)) :
    ¬ (valLT P k j ∧ valLT P j i) := by
  intro h
  rcases h.1 with h1 | h1 <;> rcases h.2 with h2 | h2
  · omega
  · omega
  · omega
  · exact P.noConsecutive hij hjk hspan h2.2 h1.2

end Overlap321Review54

#print axioms Overlap321Review54.no_high_to_low
#print axioms Overlap321Review54.interval_high
#print axioms Overlap321Review54.same_residue_increasing
#print axioms Overlap321Review54.short_incoming
#print axioms Overlap321Review54.short_outgoing
#print axioms Overlap321Review54.no_source_sink

#print axioms Overlap321Review54.periodic_int
#print axioms Overlap321Review54.no_residue_source_sink

#print axioms Overlap321Review54.valLT_total
#print axioms Overlap321Review54.valLT_asymm
#print axioms Overlap321Review54.valLT_trans_window
#print axioms Overlap321Review54.no321_window
