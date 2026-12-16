import Std

namespace PowerCount88

def Sumset (B C : Nat → Prop) (x : Nat) : Prop :=
  ∃ b c, B b ∧ C c ∧ b+c=x

def Error (A B C : Nat → Prop) (x : Nat) : Prop :=
  (A x ∧ ¬ Sumset B C x) ∨ (¬ A x ∧ Sumset B C x)

-- A fixed bad-residue witness translates every offending summand into
-- a discrepancy, unless the sum is in the old prefix or beyond N.
theorem global_bad_image (A B C R : Nat → Prop) (q p N b c : Nat)
    (hb : B b) (hc : C c) (hbad : ¬ R ((b+c)%q))
    (hmask : ∀ x, p ≤ x → x < N → A x → R (x%q)) :
    b+c < p ∨ N ≤ b+c ∨ Error A B C (b+c) := by
  by_cases hlo : b+c < p
  · exact Or.inl hlo
  by_cases hhi : N ≤ b+c
  · exact Or.inr (Or.inl hhi)
  right; right; right
  exact ⟨fun ha => hbad (hmask _ (by omega) (by omega) ha), ⟨b,c,hb,hc,rfl⟩⟩

private theorem translate_nodup (b : Nat) (cs : List Nat) (hcs : cs.Nodup) :
    (cs.map (fun c => b+c)).Nodup := by
  change List.Pairwise (fun a z => a ≠ z) (cs.map (fun c => b+c))
  rw [List.pairwise_map]
  exact hcs.imp (fun h => by omega)

-- This is the actual global short-stage counting bound per bad residue.
-- No assumption l/N -> 0 occurs: all old support fits in [0,p).
theorem global_bad_count (A B C R : Nat → Prop) (q p N b : Nat)
    (cs errors : List Nat) (hcs : cs.Nodup) (hb : B b)
    (hpts : ∀ c ∈ cs, C c ∧ c < N ∧ ¬ R ((b+c)%q))
    (hmask : ∀ x, p ≤ x → x < N → A x → R (x%q))
    (herr : ∀ x, x < N → Error A B C x → x ∈ errors) :
    cs.length ≤ p+b+errors.length := by
  let tail := (List.range b).map (fun i => N+i)
  have hsub : cs.map (fun c => b+c) ⊆ List.range p ++ tail ++ errors := by
    intro x hx
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hx
    obtain ⟨hcC,hcN,hcR⟩ := hpts c hc
    rcases global_bad_image A B C R q p N b c hb hcC hcR hmask with h | h | h
    · simp only [List.mem_append]
      exact Or.inl (Or.inl (List.mem_range.mpr h))
    · have ht : b+c-N < b := by omega
      have he : N+(b+c-N)=b+c := by omega
      simp only [List.mem_append]
      exact Or.inl (Or.inr (List.mem_map.mpr ⟨b+c-N,List.mem_range.mpr ht,he⟩))
    · by_cases hN : b+c < N
      · simp only [List.mem_append]
        exact Or.inr (herr _ hN h)
      · have ht : b+c-N < b := by omega
        have he : N+(b+c-N)=b+c := by omega
        simp only [List.mem_append]
        exact Or.inl (Or.inr (List.mem_map.mpr ⟨b+c-N,List.mem_range.mpr ht,he⟩))
  have hlen := (translate_nodup b cs hcs).length_le_of_subset hsub
  simpa [tail,Nat.add_assoc] using hlen

-- The one-sided local count used only after a factor is known to be a
-- translate of the coding universe. Relevant other-factor points lie in
-- [l-2*beta,N), not the whole enormous prefix.
theorem local_bad_count (A B C R : Nat → Prop) (q l N beta b : Nat)
    (hbeta : 2*beta ≤ l) (cs errors : List Nat) (hcs : cs.Nodup) (hb : B b)
    (hpts : ∀ c ∈ cs, C c ∧ l-2*beta ≤ c ∧ c < N ∧ ¬ R ((b+c)%q))
    (hmask : ∀ x, l ≤ x → x < N → A x → R (x%q))
    (herr : ∀ x, x < N → Error A B C x → x ∈ errors) :
    cs.length ≤ 2*beta+b+errors.length := by
  let left := (List.range (2*beta)).map (fun i => l-2*beta+i)
  let tail := (List.range b).map (fun i => N+i)
  have hsub : cs.map (fun c => b+c) ⊆ left ++ tail ++ errors := by
    intro x hx
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hx
    obtain ⟨hcC,hcl,hcN,hcR⟩ := hpts c hc
    rcases global_bad_image A B C R q l N b c hb hcC hcR hmask with h | h | h
    · have ht : b+c-(l-2*beta) < 2*beta := by omega
      have he : l-2*beta+(b+c-(l-2*beta))=b+c := by omega
      simp only [List.mem_append]
      exact Or.inl (Or.inl (List.mem_map.mpr ⟨b+c-(l-2*beta),List.mem_range.mpr ht,he⟩))
    · have ht : b+c-N < b := by omega
      have he : N+(b+c-N)=b+c := by omega
      simp only [List.mem_append]
      exact Or.inl (Or.inr (List.mem_map.mpr ⟨b+c-N,List.mem_range.mpr ht,he⟩))
    · by_cases hN : b+c < N
      · simp only [List.mem_append]
        exact Or.inr (herr _ hN h)
      · have ht : b+c-N < b := by omega
        have he : N+(b+c-N)=b+c := by omega
        simp only [List.mem_append]
        exact Or.inl (Or.inr (List.mem_map.mpr ⟨b+c-N,List.mem_range.mpr ht,he⟩))
  have hlen := (translate_nodup b cs hcs).length_le_of_subset hsub
  simpa [left,tail,Nat.add_assoc] using hlen

-- Rootability uses actual integer representatives, so translations and
-- negative differences are interpreted modulo q without natural subtraction.
def Rootable (q : Int) (P R : Int → Prop) : Prop :=
  ∃ b, P b ∧ ∀ x, P x → R ((x-b)%q)
def Bad (q : Int) (P R : Int → Prop) (c : Int) : Prop :=
  ∃ x, P x ∧ ¬ R ((x+c)%q)

theorem one_side_bad {q b c : Int} {P R : Int → Prop}
    (hb : P b) (hz : (b+c)%q=0) (hnr : ¬ Rootable q P R) : Bad q P R c := by
  classical
  apply Classical.byContradiction
  intro hbad
  apply hnr
  refine ⟨b,hb,?_⟩
  intro x hx
  have he : (x+c)%q=(x-b)%q := by
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    have h : x+c-(x-b)=b+c := by omega
    rwa [h]
  rw [←he]
  apply Classical.byContradiction
  intro hn
  exact hbad ⟨x,hx,hn⟩

-- At a zero free position in a short progress interval, the rigid factor
-- lies in [0,2*beta] and every witness uses the other factor's local bad part.
-- The converse is included: the two restricted sumsets coincide on free bits.
theorem local_zero_sum_iff {q l N beta x : Int} {B C R : Int → Prop}
    (hb0 : ∀ b, B b → 0 ≤ b) (hc0 : ∀ c, C c → 0 ≤ c)
    (hsmall : ∀ b, B b → b < N → b ≤ 2*beta)
    (hnr : ¬ Rootable q B R) (hxlo : l ≤ x) (hxhi : x < N) (hxq : x%q=0) :
    (∃ b c, B b ∧ C c ∧ b+c=x) ↔
    (∃ b c, B b ∧ 0 ≤ b ∧ b ≤ 2*beta ∧ C c ∧ l-2*beta ≤ c ∧ c < N ∧ Bad q B R c ∧ b+c=x) := by
  constructor
  · rintro ⟨b,c,hb,hc,he⟩
    have hb' := hb0 b hb
    have hc' := hc0 c hc
    have hs := hsmall b hb (by omega)
    have hz : (b+c)%q=0 := by rwa [he]
    exact ⟨b,c,hb,hb',hs,hc,by omega,by omega,one_side_bad hb hz hnr,he⟩
  · rintro ⟨b,c,hb,_,_,hc,_,_,_,he⟩
    exact ⟨b,c,hb,hc,he⟩

-- A finite factor and a bounded-prefix rigid factor cannot reach a far-out
-- hard stage; likewise two rigid factors cannot reach it.
theorem bounded_factors_no_far_sum {B C : Nat → Prop} {N a b x : Nat}
    (hB : ∀ u, B u → u < N → u ≤ a)
    (hC : ∀ v, C v → v < N → v ≤ b)
    (hlo : a+b < x) (hhi : x < N) : ¬ Sumset B C x := by
  rintro ⟨u,v,hu,hv,he⟩
  have hu' := hB u hu (by omega)
  have hv' := hC v hv (by omega)
  omega

-- Literal marker schedule. A main marker is unconditional at depth t;
-- a progress marker is at the unique first one at/after t.
def FirstOne (y : Nat → Bool) (t j : Nat) : Prop :=
  t ≤ j ∧ y j = true ∧ ∀ k, t ≤ k → k < j → y k = false

theorem firstOne_unique {y : Nat → Bool} {t i j : Nat}
    (hi : FirstOne y t i) (hj : FirstOne y t j) : i=j := by
  obtain ⟨hti,hiy,hi'⟩ := hi
  obtain ⟨htj,hjy,hj'⟩ := hj
  rcases Nat.lt_trichotomy i j with h | h | h
  · have := hj' i hti h
    simp_all
  · exact h
  · have := hi' j htj h
    simp_all

theorem firstOne_exists_bounded (y : Nat → Bool) (t n : Nat)
    (h : ∃ j, t ≤ j ∧ j ≤ n ∧ y j = true) : ∃ j, j ≤ n ∧ FirstOne y t j := by
  induction n with
  | zero =>
    obtain ⟨j,ht,hj,hy⟩ := h
    have hj' : j=0 := by omega
    subst j
    exact ⟨0,by omega,ht,hy,fun k _ hk => by omega⟩
  | succ n ih =>
    by_cases h' : ∃ j, t ≤ j ∧ j ≤ n ∧ y j=true
    · obtain ⟨j,hj,hfirst⟩ := ih h'
      exact ⟨j,by omega,hfirst⟩
    · obtain ⟨j,ht,hj,hy⟩ := h
      have hje : j=n+1 := by
        apply Classical.byContradiction
        intro hn
        exact h' ⟨j,ht,by omega,hy⟩
      subst j
      refine ⟨n+1,by omega,ht,hy,?_⟩
      intro k htk hkn
      cases hk : y k with
      | false => rfl
      | true => exact False.elim (h' ⟨k,htk,by omega,hk⟩)

theorem no_late_progress_marker {y : Nat → Bool} {t j : Nat}
    (hzero : ∀ k, t ≤ k → y k=false) : ¬ FirstOne y t j := by
  rintro ⟨ht,hj,_⟩
  have := hzero j ht
  simp_all

-- Sparse radix chain: from S consecutive integers, starts at spacing L*h
-- number at most S/(L*h)+1. Multiplication by h clears the chain denominator.
theorem radix_chain_budget (S L h : Nat) (hL : 0 < L) (hh : 0 < h) :
    h*(S/(L*h)+1) ≤ S/L+h := by
  have hdiv := Nat.mul_div_le S (L*h)
  have hmul : L*(h*(S/(L*h))) ≤ S := by simpa [Nat.mul_assoc] using hdiv
  have hd : h*(S/(L*h)) ≤ S/L := by
    apply (Nat.le_div_iff_mul_le hL).mpr
    simpa [Nat.mul_comm L (h*(S/(L*h)))] using hmul
  rw [Nat.mul_add, Nat.mul_one]
  omega

#print axioms global_bad_image
#print axioms global_bad_count
#print axioms local_bad_count
#print axioms one_side_bad
#print axioms local_zero_sum_iff
#print axioms bounded_factors_no_far_sum
#print axioms firstOne_unique
#print axioms firstOne_exists_bounded
#print axioms no_late_progress_marker
#print axioms radix_chain_budget
end PowerCount88
