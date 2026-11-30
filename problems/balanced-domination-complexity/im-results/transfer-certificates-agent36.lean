import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BalancedDomination

def Ternary (x : Int) : Prop := -1 ≤ x ∧ x ≤ 1

theorem six_edge_path_contract
    (x0 x1 x2 x3 x4 x5 x6 L R : Int)
    (h1 : x0 + x1 + x2 = 0) (h2 : x1 + x2 + x3 = 0)
    (h3 : x2 + x3 + x4 = 0) (h4 : x3 + x4 + x5 = 0)
    (h5 : x4 + x5 + x6 = 0)
    (hl : x0 + x1 + L = 0) (hr : x6 + x5 + R = 0) :
    x3 = x0 ∧ x6 = x0 ∧ x4 = x1 ∧ x5 = x2 ∧
    x1 = R ∧ x2 = L ∧ x0 + L + R = 0 ∧
    x0 + x1 + x2 + x3 + x4 + x5 + x6 = x0 := by
  omega

theorem six_edge_path_extend
    (x L R : Int) (hx : Ternary x) (hL : Ternary L)
    (hR : Ternary R) (h : x + L + R = 0) :
    x + R + L = 0 ∧ R + L + x = 0 ∧ L + x + R = 0 ∧
    x + R + L + x + R + L + x = x ∧
    Ternary x ∧ Ternary R ∧ Ternary L := by
  unfold Ternary at *
  omega

def trit (i : Fin 3) : Int := (i.val : Int) - 1

local instance fin3ForallDecidable (P : Fin 3 → Prop) [DecidablePred P] :
    Decidable (∀ i, P i) :=
  decidable_of_iff (P 0 ∧ P 1 ∧ P 2)
    (Fin.forall_fin_succ.trans (and_congr_right fun _ => Fin.forall_fin_two)).symm

theorem cubic_port_finite_certificate :
    ∀ a b c d e f g h : Fin 3,
      (-491 * trit a + 613 * trit b - 103 * trit c -
        135 * trit d - 299 * trit e + 221 * trit f -
        11 * trit g + 205 * trit h) % 976 = 0 →
      a = b ∧ a = c ∧ a = d ∧ a = e ∧ a = f ∧ a = g ∧ a = h := by
  decide

theorem ternary_is_trit (x : Int) (hx : Ternary x) :
    ∃ i : Fin 3, trit i = x := by
  have h : x = -1 ∨ x = 0 ∨ x = 1 := by
    unfold Ternary at hx
    omega
  rcases h with h | h | h
  · exact ⟨0, by simp [trit, h]⟩
  · exact ⟨1, by simp [trit, h]⟩
  · exact ⟨2, by simp [trit, h]⟩

theorem cubic_port_congruence
    (a b c d e f g h : Int)
    (ha : Ternary a) (hb : Ternary b) (hc : Ternary c)
    (hd : Ternary d) (he : Ternary e) (hf : Ternary f)
    (hg : Ternary g) (hh : Ternary h)
    (hz : (-491*a + 613*b - 103*c - 135*d - 299*e +
      221*f - 11*g + 205*h) % 976 = 0) :
    a = b ∧ a = c ∧ a = d ∧ a = e ∧ a = f ∧ a = g ∧ a = h := by
  obtain ⟨aa, rfl⟩ := ternary_is_trit a ha
  obtain ⟨bb, rfl⟩ := ternary_is_trit b hb
  obtain ⟨cc, rfl⟩ := ternary_is_trit c hc
  obtain ⟨dd, rfl⟩ := ternary_is_trit d hd
  obtain ⟨ee, rfl⟩ := ternary_is_trit e he
  obtain ⟨ff, rfl⟩ := ternary_is_trit f hf
  obtain ⟨gg, rfl⟩ := ternary_is_trit g hg
  obtain ⟨hh', rfl⟩ := ternary_is_trit h hh
  have hs := cubic_port_finite_certificate aa bb cc dd ee ff gg hh' hz
  rcases hs with ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp

#print axioms six_edge_path_contract
#print axioms six_edge_path_extend
#print axioms cubic_port_finite_certificate
#print axioms cubic_port_congruence

end BalancedDomination
