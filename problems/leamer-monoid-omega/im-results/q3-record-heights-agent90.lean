import Std

namespace Q3Records

def rho (D h : Nat) : Nat := (3 - ((D * h) % 3)) % 3

def strictRecord (D h : Nat) : Prop :=
  ∀ j, 1 ≤ j → j < h → rho D h < rho D j

lemma rho_periodic (D h : Nat) : rho D (h + 3) = rho D h := by
  unfold rho
  have hmod : (D * (h + 3)) % 3 = (D * h) % 3 := by
    simp [Nat.mul_add, Nat.add_mod, Nat.mul_mod]
  rw [hmod]

lemma rho_one_mod_one (D : Nat) (hd : D % 3 = 1) : rho D 1 = 2 := by
  simp [rho, hd]

lemma rho_two_mod_one (D : Nat) (hd : D % 3 = 1) : rho D 2 = 1 := by
  simp [rho, hd]

lemma rho_three (D : Nat) : rho D 3 = 0 := by
  simp [rho]

lemma rho_one_mod_two (D : Nat) (hd : D % 3 = 2) : rho D 1 = 1 := by
  simp [rho, hd]

lemma rho_two_mod_two (D : Nat) (hd : D % 3 = 2) : rho D 2 = 2 := by
  simp [rho, hd]

theorem strictRecord_mod_one {D h : Nat} (hh : 2 ≤ h) (hd : D % 3 = 1) :
    strictRecord D h ↔ h = 2 ∨ h = 3 := by
  constructor
  · intro hs
    by_cases h2 : h = 2
    · exact Or.inl h2
    by_cases h3 : h = 3
    · exact Or.inr h3
    have h4 : 4 ≤ h := by omega
    let j := h - 3
    have hj1 : 1 ≤ j := by dsimp [j]; omega
    have hjh : j < h := by dsimp [j]; omega
    have heq : rho D h = rho D j := by
      have hrepr : h = j + 3 := by dsimp [j]; omega
      rw [hrepr, rho_periodic]
    have hstrict := hs j hj1 hjh
    omega
  · intro hcase
    rcases hcase with rfl | rfl
    · intro j hj1 hjlt
      have hj : j = 1 := by omega
      subst j
      rw [rho_two_mod_one D hd, rho_one_mod_one D hd]
    · intro j hj1 hjlt
      have hj : j = 1 ∨ j = 2 := by omega
      rcases hj with rfl | rfl
      · rw [rho_three, rho_one_mod_one D hd]
      · rw [rho_three, rho_two_mod_one D hd]

theorem strictRecord_mod_two {D h : Nat} (hh : 2 ≤ h) (hd : D % 3 = 2) :
    strictRecord D h ↔ h = 3 := by
  constructor
  · intro hs
    by_cases h2 : h = 2
    · subst h
      have hbad := hs 1 (by omega) (by omega)
      rw [rho_two_mod_two D hd, rho_one_mod_two D hd] at hbad
      omega
    by_cases h3 : h = 3
    · exact h3
    have h4 : 4 ≤ h := by omega
    let j := h - 3
    have hj1 : 1 ≤ j := by dsimp [j]; omega
    have hjh : j < h := by dsimp [j]; omega
    have heq : rho D h = rho D j := by
      have hrepr : h = j + 3 := by dsimp [j]; omega
      rw [hrepr, rho_periodic]
    have hstrict := hs j hj1 hjh
    omega
  · intro h3
    subst h3
    intro j hj1 hjlt
    have hj : j = 1 ∨ j = 2 := by omega
    rcases hj with rfl | rfl
    · rw [rho_three, rho_one_mod_two D hd]
    · rw [rho_three, rho_two_mod_two D hd]

def ceilDiv3 (n : Nat) : Nat := (n + 2) / 3
def ceilTwoDiv3 (n : Nat) : Nat := (2 * n + 2) / 3

lemma three_ceilDiv3_mod_one (D : Nat) (hd : D % 3 = 1) :
    3 * ceilDiv3 D = D + 2 := by
  dsimp [ceilDiv3]
  omega

lemma three_ceilDiv3_mod_two (D : Nat) (hd : D % 3 = 2) :
    3 * ceilDiv3 D = D + 1 := by
  dsimp [ceilDiv3]
  omega

lemma three_ceilTwoDiv3_mod_one (D : Nat) (hd : D % 3 = 1) :
    3 * ceilTwoDiv3 D = 2 * D + 1 := by
  dsimp [ceilTwoDiv3]
  omega

lemma three_ceilTwoDiv3_mod_two (D : Nat) (hd : D % 3 = 2) :
    3 * ceilTwoDiv3 D = 2 * D + 2 := by
  dsimp [ceilTwoDiv3]
  omega

lemma block_relation_mod_one (D : Nat) (hd : D % 3 = 1) :
    2 * (2 * ceilDiv3 D - 1) = D + ceilDiv3 D := by
  have h := three_ceilDiv3_mod_one D hd
  omega

lemma triple_relation_mod_one (D : Nat) (hd : D % 3 = 1) :
    3 * ceilDiv3 D = (2 * ceilDiv3 D - 1) + (ceilDiv3 D + 1) := by
  omega

lemma quadruple_relation_mod_one (D : Nat) (hd : D % 3 = 1) :
    4 * ceilDiv3 D = D + (ceilDiv3 D + 2) := by
  have h := three_ceilDiv3_mod_one D hd
  omega

lemma quadruple_relation_mod_two (D : Nat) (hd : D % 3 = 2) :
    4 * ceilDiv3 D = D + (ceilDiv3 D + 1) := by
  have h := three_ceilDiv3_mod_two D hd
  omega


def rhoFull (g D h : Nat) : Nat :=
  (3 * g - ((D * g * h) % (3 * g))) % (3 * g)

lemma scaled_mod (g D h : Nat) (hg : 0 < g) :
    (D * g * h) % (3 * g) = g * ((D * h) % 3) := by
  have hdiv : D * h = 3 * ((D * h) / 3) + (D * h) % 3 := by omega
  have hrem := Nat.mod_lt (D * h) (by decide : 0 < 3)
  have hsmall : g * ((D * h) % 3) < 3 * g := by omega
  have hmul : D * g * h = (3 * g) * ((D * h) / 3) + g * ((D * h) % 3) := by
    calc
      D * g * h = g * (D * h) := by
        simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ = g * (3 * ((D * h) / 3) + (D * h) % 3) := by rw [← hdiv]
      _ = (3 * g) * ((D * h) / 3) + g * ((D * h) % 3) := by
        simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  rw [hmul]
  simp [Nat.add_mod, Nat.mod_eq_of_lt hsmall]

lemma rhoFull_eq_scaled (g D h : Nat) (hg : 0 < g) :
    rhoFull g D h = g * rho D h := by
  unfold rhoFull rho
  rw [scaled_mod g D h hg]
  by_cases hr0 : (D * h) % 3 = 0
  · simp [hr0]
  · have hr : (D * h) % 3 = 1 ∨ (D * h) % 3 = 2 := by omega
    rcases hr with hr1 | hr2
    · rw [hr1]
      have hlt : 2 * g < 3 * g := by omega
      rw [Nat.mod_eq_of_lt hlt]
      omega
    · rw [hr2]
      have hsub : 3 * g - 2 * g = g := by omega
      rw [hsub]
      have hlt : g < 3 * g := by omega
      rw [Nat.mod_eq_of_lt hlt]
      omega

end Q3Records
