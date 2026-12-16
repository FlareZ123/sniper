import Std

namespace ForestFourCut32

-- With just two coefficient positions in the top residue, c_B=1 forces carry 1.
theorem top_two (c C : Nat) (hc : c ≤ 4) (_hC : 0 < C) (he : c+2 = 4*C) : C = 1 := by
  omega

-- The two digits of every positive carry below 4.
theorem carry_cases (C : Nat) (hp : 0 < C) (h : C < 4) :
    (C=1 ∧ C.testBit 0=true ∧ C.testBit 1=false) ∨
    (C=2 ∧ C.testBit 0=false ∧ C.testBit 1=true) ∨
    (C=3 ∧ C.testBit 0=true ∧ C.testBit 1=true) := by
  have hC : C=1 ∨ C=2 ∨ C=3 := by omega
  rcases hC with h1|h2|h3 <;> subst C <;> decide

theorem full_window (B d s e j : Nat) (hs : B+d+2 ≤ s) (he : e ≤ B+d)
    (hj : j ≤ 1) : d+e+d*j < s+2*d := by
  have hm := Nat.mul_le_mul_left d hj
  omega

theorem wide_gap (B d s e j : Nat) (hs : B+2*d ≤ s) (he : e ≤ B+d)
    (hj : j ≤ 1) : d+e+d*j ≤ s+d := by
  have hm := Nat.mul_le_mul_left d hj
  omega

-- Carry 1 in the top residue appears before the end of the required two-bit window.
theorem top_one_impossible (B d s : Nat) (hs : B+d+2 ≤ s) (h : B+2*d=s+d) : False := by
  omega

-- Once B>=2d, at most one endpoint can produce a correction before s+2d.
theorem one_short (B d s a b c : Nat) (hB : 2*d ≤ B) (hs : B+d+2 ≤ s)
    (hab : a+b=s+d) : ¬ (a+c < 2*d ∧ b+c < 2*d) := by
  omega

-- The short-prefix Minkowski sum has no wrap modulo d.
theorem no_wrap (d ell a c T b v s : Nat) (hc : 0<c) (he : 2≤ell)
    (ht : T+ell+c+a=2*d) (hab : a+b=s+d) (hv : b+v<s) : T+v<d := by
  omega

-- Sumset count once the nonwrapped additive chain is injected into active residues.
theorem count_contradiction (u r h : Nat) (hr : 4≤r)
    (he : h=u+1) (hl : u+r≤h+2) : False := by
  omega

-- The two endpoint corrections are separated from the first two target digits.
theorem correction_position (s d a c g : Nat) (ha : d<a) (hc : 0<c)
    (hg : c+a+g < 2*d) : s+d < s+c+a+g ∧ s+c+a+g < s+2*d := by
  omega

-- Exact scalar cutoff for the extra digits.
theorem prefix_cutoff (B d s ell a c T g : Nat) (hs : s=B+d+ell)
    (ht : T+ell+c+a=2*d) : s+c+a+g ≤ B+3*d ↔ g≤T := by
  omega

-- A constructive finite-sumset lower bound.  Take all x+0 and then
-- max(A)+y for positive y in B.  These are distinct, and after deleting
-- zero all inject into the active residues when the sumset does not wrap.
theorem nonwrapped_sumset (A B H : List Nat) (m d : Nat)
    (hA : A.Nodup) (hB : B.Nodup) (hA0 : 0 ∈ A) (hB0 : 0 ∈ B)
    (hm : m ∈ A) (hmax : ∀ a ∈ A, a ≤ m)
    (hwrap : ∀ a ∈ A, ∀ b ∈ B, a+b<d)
    (hres : ∀ a ∈ A, ∀ b ∈ B, 0<a+b → (a+b)%d ∈ H) :
    A.length+B.length ≤ H.length+2 := by
  let C := A ++ (B.erase 0).map (fun b => m+b)
  have hC : C.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hA, ?_, ?_⟩
    · apply List.pairwise_map.mpr
      exact (hB.erase 0).imp (by intro a b h; omega)
    · intro a ha b hb heq
      obtain ⟨z, hz, hz_eq⟩ := List.mem_map.mp hb
      have hn : z ≠ 0 := by
        intro h
        subst z
        exact hB.not_mem_erase hz
      have ha_max := hmax a ha
      omega
  have hC0 : 0 ∈ C := List.mem_append.mpr (Or.inl hA0)
  have hmem : ∀ z ∈ C.erase 0, z ∈ H := by
    intro z hz
    have hn : z≠0 := by
      intro heq
      subst z
      exact hC.not_mem_erase hz
    have hc := List.mem_of_mem_erase hz
    rcases List.mem_append.mp hc with ha | hb
    · have hlt : z+0<d := hwrap z ha 0 hB0
      have hh := hres z ha 0 hB0 (by omega)
      rw [Nat.mod_eq_of_lt hlt, Nat.add_zero] at hh
      exact hh
    · obtain ⟨b,hb,hb_eq⟩ := List.mem_map.mp hb
      have hbB := List.mem_of_mem_erase hb
      have hlt := hwrap m hm b hbB
      have hh := hres m hm b hbB (by omega)
      rw [Nat.mod_eq_of_lt hlt,hb_eq] at hh
      exact hh
  have hl := (hC.erase 0).length_le_of_subset hmem
  have hlen : (C.erase 0).length = A.length + (B.length-1)-1 := by
    rw [List.length_erase_of_mem hC0]
    simp [C,List.length_erase_of_mem hB0]
  rw [hlen] at hl
  omega

#print axioms top_two
#print axioms carry_cases
#print axioms full_window
#print axioms wide_gap
#print axioms top_one_impossible
#print axioms one_short
#print axioms no_wrap
#print axioms count_contradiction
#print axioms correction_position
#print axioms prefix_cutoff
#print axioms nonwrapped_sumset

end ForestFourCut32
