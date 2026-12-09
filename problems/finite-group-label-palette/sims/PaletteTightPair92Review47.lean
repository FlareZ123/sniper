import Lean

/-!
Independent kernel-checked arithmetic for the signed two-root repair and the
three closure gadgets in Agent 92's genuine-tight-pair descent.

This file formalizes only the finite modular arithmetic. It does not claim
to formalize the graph-theoretic compression, odd-split reduction, or the
minimal-counterexample argument.
-/

namespace PaletteTightPair92Review47

def signSum (n k : Nat) : Int := (2 : Int) * (k : Int) - (n : Int)

def pairTarget (bu bv : Nat) : Int := (2 : Int) * (1 - (bu : Int) - (bv : Int))

theorem pairTarget_mod4 (bu bv : Nat) (hbu : bu ≤ 1) (hbv : bv ≤ 1) :
    pairTarget bu bv % 4 = (if bu = bv then 2 else 0) := by
  by_cases h : bu = bv <;> simp [pairTarget, h] <;> omega

theorem even_sign_sum_hits_both_even_residues (n : Nat)
    (he : n % 2 = 0) (hn : 2 ≤ n) :
    (∃ k ≤ n, signSum n k % 4 = 0) ∧
    (∃ k ≤ n, signSum n k % 4 = 2) := by
  constructor
  · refine ⟨n / 2, ?_, ?_⟩
    · omega
    · unfold signSum; omega
  · refine ⟨n / 2 + 1, ?_, ?_⟩
    · omega
    · unfold signSum; omega

theorem independent_sign_sum_reaches_pair_target (n bu bv : Nat)
    (he : n % 2 = 0) (hn : 2 ≤ n) (hbu : bu ≤ 1) (hbv : bv ≤ 1) :
    ∃ k ≤ n, signSum n k % 4 = pairTarget bu bv % 4 := by
  have ht := pairTarget_mod4 bu bv hbu hbv
  rw [ht]
  by_cases h : bu = bv
  · refine ⟨n / 2 + 1, ?_, ?_⟩
    · omega
    · unfold signSum; omega
  · refine ⟨n / 2, ?_, ?_⟩
    · omega
    · unfold signSum; omega

theorem even_sign_sum_has_three_mod8_residues (n : Nat)
    (he : n % 2 = 0) (hn : 2 ≤ n) :
    (∃ k ≤ n, signSum n k % 8 = 6) ∧
    (∃ k ≤ n, signSum n k % 8 = 0) ∧
    (∃ k ≤ n, signSum n k % 8 = 2) := by
  constructor
  · refine ⟨n / 2 - 1, ?_, ?_⟩
    · omega
    · unfold signSum; omega
  constructor
  · refine ⟨n / 2, ?_, ?_⟩
    · omega
    · unfold signSum; omega
  · refine ⟨n / 2 + 1, ?_, ?_⟩
    · omega
    · unfold signSum; omega

theorem odd_sign_sum_has_all_odd_mod8_residues (n : Nat)
    (ho : n % 2 = 1) (hn : 3 ≤ n) :
    (∃ k ≤ n, signSum n k % 8 = 5) ∧
    (∃ k ≤ n, signSum n k % 8 = 7) ∧
    (∃ k ≤ n, signSum n k % 8 = 1) ∧
    (∃ k ≤ n, signSum n k % 8 = 3) := by
  constructor
  · refine ⟨(n - 3) / 2, ?_, ?_⟩
    · omega
    · unfold signSum; omega
  constructor
  · refine ⟨(n - 3) / 2 + 1, ?_, ?_⟩
    · omega
    · unfold signSum; omega
  constructor
  · refine ⟨(n - 3) / 2 + 2, ?_, ?_⟩
    · omega
    · unfold signSum; omega
  · refine ⟨(n - 3) / 2 + 3, ?_, ?_⟩
    · omega
    · unfold signSum; omega

theorem even_residue_set_avoids_two (a b : Nat) :
    (a % 8 ≠ 0 ∧ b % 8 ≠ 0) ∨
    (a % 8 ≠ 2 ∧ b % 8 ≠ 2) ∨
    (a % 8 ≠ 6 ∧ b % 8 ≠ 6) := by
  omega

theorem odd_residue_set_avoids_two (a b : Nat) :
    (a % 8 ≠ 1 ∧ b % 8 ≠ 1) ∨
    (a % 8 ≠ 3 ∧ b % 8 ≠ 3) ∨
    (a % 8 ≠ 5 ∧ b % 8 ≠ 5) ∨
    (a % 8 ≠ 7 ∧ b % 8 ≠ 7) := by
  omega

theorem even_sign_sum_avoids_two_forbidden_residues (n a b : Nat)
    (he : n % 2 = 0) (hn : 2 ≤ n) :
    ∃ k ≤ n, signSum n k % 8 ≠ a % 8 ∧ signSum n k % 8 ≠ b % 8 := by
  obtain ⟨⟨k6, hk6, r6⟩, ⟨k0, hk0, r0⟩, ⟨k2, hk2, r2⟩⟩ :=
    even_sign_sum_has_three_mod8_residues n he hn
  have hav := even_residue_set_avoids_two a b
  rcases hav with h | h | h
  · exact ⟨k0, hk0, by omega, by omega⟩
  · exact ⟨k2, hk2, by omega, by omega⟩
  · exact ⟨k6, hk6, by omega, by omega⟩

theorem odd_sign_sum_avoids_two_forbidden_residues (n a b : Nat)
    (ho : n % 2 = 1) (hn : 3 ≤ n) :
    ∃ k ≤ n, signSum n k % 8 ≠ a % 8 ∧ signSum n k % 8 ≠ b % 8 := by
  obtain ⟨⟨k5, hk5, r5⟩, ⟨k7, hk7, r7⟩, ⟨k1, hk1, r1⟩, ⟨k3, hk3, r3⟩⟩ :=
    odd_sign_sum_has_all_odd_mod8_residues n ho hn
  have hav := odd_residue_set_avoids_two a b
  rcases hav with h | h | h | h
  · exact ⟨k1, hk1, by omega, by omega⟩
  · exact ⟨k3, hk3, by omega, by omega⟩
  · exact ⟨k5, hk5, by omega, by omega⟩
  · exact ⟨k7, hk7, by omega, by omega⟩

def spinU (p : Nat) (g e D Cu : Int) : Int :=
  g - ((p : Int) - 1) * e + D + 2 * Cu

def spinV (p : Nat) (g e D Cv : Int) : Int :=
  g - ((p : Int) - 1) * e - D + 2 * Cv

def rootWeight (d s : Int) : Int := 2 * d + s

theorem choose_genuine_spin (p M : Nat) (e D Cu : Int)
    (he : e = 1 ∨ e = -1)
    (hD : D % 2 = (M : Int) % 2)
    (hodd : (p + M) % 2 = 1) :
    ∃ g : Int, (g = 1 ∨ g = -1) ∧
      (g - (p : Int) * e + D + 2 * Cu) % 4 = 0 := by
  rcases he with he | he
  · subst e
    have hoddRhs : ((p : Int) - D - 2 * Cu) % 2 = 1 := by omega
    have hres : ((p : Int) - D - 2 * Cu) % 4 = 1 ∨
        ((p : Int) - D - 2 * Cu) % 4 = 3 := by omega
    rcases hres with h1 | h3
    · refine ⟨1, Or.inl rfl, ?_⟩ <;> omega
    · refine ⟨-1, Or.inr rfl, ?_⟩ <;> omega
  · subst e
    have hoddRhs : (-(p : Int) - D - 2 * Cu) % 2 = 1 := by omega
    have hres : (-(p : Int) - D - 2 * Cu) % 4 = 1 ∨
        (-(p : Int) - D - 2 * Cu) % 4 = 3 := by omega
    rcases hres with h1 | h3
    · refine ⟨1, Or.inl rfl, ?_⟩ <;> omega
    · refine ⟨-1, Or.inr rfl, ?_⟩ <;> omega

theorem root_spins_have_required_middle (p : Nat) (g e D Cu Cv : Int)
    (he : e = 1 ∨ e = -1)
    (hg : (g - (p : Int) * e + D + 2 * Cu) % 4 = 0)
    (heven : (D + Cu - Cv) % 2 = 0) :
    spinU p g e D Cu % 4 = e % 4 ∧
    spinV p g e D Cv % 4 = e % 4 := by
  rcases he with he | he
  · subst e
    constructor
    · unfold spinU; omega
    · unfold spinV; omega
  · subst e
    constructor
    · unfold spinU; omega
    · unfold spinV; omega

theorem genuine_edge_difference_is_four (n lu lv bu bv : Nat)
    (D Cu Cv : Int)
    (hlu : (lu : Int) % 2 = (bu : Int) % 2)
    (hlv : (lv : Int) % 2 = (bv : Int) % 2)
    (hpair : (D + Cu - Cv) % 4 = pairTarget bu bv % 4)
    (hbu : bu ≤ 1) (hbv : bv ≤ 1) :
    (rootWeight (n + 2 * lu) (D + 2 * Cu) -
      rootWeight (n + 2 * lv) (-D + 2 * Cv)) % 8 = 4 := by
  have ht := pairTarget_mod4 bu bv hbu hbv
  unfold rootWeight pairTarget at *
  rw [ht] at hpair
  omega

def wt (d r : Nat) : Nat := (d + 2 * r) % 8

theorem N2_connector_forces_different (x y z : Nat)
    (hx : x ≤ 1) (hy : y ≤ 1) :
    (wt 2 (x + z) ≠ wt 2 (z + y)) ↔ x ≠ y := by
  unfold wt
  omega

theorem N6_internal_path_forces_equal_ends (z0 z2 z4 : Nat)
    (h02 : z0 ≤ 1) (h22 : z2 ≤ 1) (h42 : z4 ≤ 1)
    (hne1 : z0 ≠ z2) (hne2 : z2 ≠ z4) : z0 = z4 := by
  omega

theorem N6_connector_forces_different (x y z0 z4 h : Nat)
    (hx : x ≤ 1) (hy : y ≤ 1) (hz0 : z0 ≤ 1) (hz4 : z4 ≤ 1) (hh : h ≤ 1)
    (heq : z0 = z4) :
    (wt 3 (x + z0 + h) ≠ wt 3 (y + z4 + h)) ↔ x ≠ y := by
  subst z4
  unfold wt
  omega

theorem P4_triangle_forces_opposite_stubs (a b c : Nat)
    (ha : a ≤ 1) (hb : b ≤ 1) :
    (wt 2 (a + c) ≠ wt 2 (b + c)) ↔ a ≠ b := by
  unfold wt
  omega

theorem P4_connector_forces_equal_boundary (x y u v w : Nat)
    (hx : x ≤ 1) (hy : y ≤ 1) (hu : u ≤ 1) (hv : v ≤ 1)
    (hopp : u ≠ v) :
    (wt 5 (x + y + w + u + v) ≠ wt 1 w) ↔ x = y := by
  have huv : u + v = 1 := by omega
  unfold wt
  omega

def B (d : Nat) : Nat := (d / 2) % 2

theorem zero_pair_target_when_root_B_diff (bu bv : Nat)
    (hbu : bu ≤ 1) (hbv : bv ≤ 1) (hne : bu ≠ bv) :
    pairTarget bu bv % 4 = 0 := by
  rw [pairTarget_mod4 bu bv hbu hbv]
  simp [hne]

theorem root_loop_parity (n lu lv : Nat) (hn : n % 2 = 1) :
    (B (n + 2 * lu) + B (n + 2 * lv)) % 2 = (lu + lv) % 2 := by
  unfold B
  omega

theorem negative_cross_positive_loop_count_even
    (M P L Nneg BuBv : Nat)
    (hroot : BuBv % 2 = L % 2)
    (hloops : Nneg + P = L)
    (htotal : (BuBv + M + Nneg) % 2 = 0) :
    (M + P) % 2 = 0 := by
  omega

theorem N2_gadget_B_even : (B 2 + B 2) % 2 = 0 := by decide

theorem N6_gadget_B_even : (B 3 + B 3 + B 2 + B 2 + B 2 + B 2) % 2 = 0 := by decide

theorem P4_gadget_B_even : (B 5 + B 1 + B 2 + B 2) % 2 = 0 := by decide

theorem N2_color_increment (c : Nat) (hc : c ≤ 1) :
    ((1 - c) + c) % 2 = 1 := by omega

theorem N6_color_increment :
    (0 + 1 + 0 + 1 + 0 + 1) % 2 = 1 := by decide

theorem P4_color_increment :
    (0 + 1 + 0 + 1) % 2 = 0 := by decide

theorem closure_remains_parity_bad (colorE colorGadget BE BG : Nat)
    (hcolor : colorE % 2 = colorGadget % 2)
    (hBE : BE % 2 = 1) (hBG : BG % 2 = 0) :
    (colorE + colorGadget) % 2 = 0 ∧
    (BE + BG) % 2 = 1 := by
  omega

end PaletteTightPair92Review47
