import Std
namespace GroupPaletteDirector

def threshold (b j : Nat) : Nat := j + 2 * ((j - 2) / b + 1)

theorem bipartite_imbalance_capacity (b x y e : Nat)
    (hy : x ≤ y) (hc : x + y ≤ e + 1) (hd : e ≤ (b + 2) * x) :
    y - x ≤ b * x + 1 := by
  rw [Nat.add_mul] at hd
  omega

theorem minimal_order (b j x y e : Nat)
    (hb : 0 < b) (hj : 2 ≤ j) (hgap : j ≤ y - x)
    (hc : x + y ≤ e + 1) (hd : e ≤ (b + 2) * x) :
    threshold b j ≤ x + y := by
  have hy : x ≤ y := by omega
  have hcap := bipartite_imbalance_capacity b x y e hy hc hd
  have hprod : j - 2 < x * b := by rw [Nat.mul_comm]; omega
  have hdiv := (Nat.div_lt_iff_lt_mul hb).2 hprod
  unfold threshold
  omega

theorem construction_capacity (b j : Nat) (hb : 0 < b) (hj : 2 ≤ j) :
    let x := (j - 2) / b + 1
    0 < x ∧ j + 1 ≤ b * x + 2 ∧ threshold b j = x + (x + j) := by
  dsimp
  have hlt : (j - 2) / b < (j - 2) / b + 1 := by omega
  have hprod := (Nat.div_lt_iff_lt_mul hb).1 hlt
  rw [Nat.mul_comm] at hprod
  refine ⟨Nat.succ_pos _, ?_, ?_⟩
  · omega
  · unfold threshold; omega

theorem degree_two_no_imbalance (x y e : Nat) (hy : x ≤ y)
    (hc : x + y ≤ e + 1) (hd : e ≤ 2 * x) : y - x ≤ 1 := by
  omega

theorem minimal_order_strict_gap (b j x y e : Nat)
    (hb : 0 < b) (hj : 2 ≤ j) (hgap : j ≤ y - x)
    (hc : x + y ≤ e + 1) (hd : e ≤ (b + 2) * x)
    (hn : x + y ≤ threshold b j) : y - x = j := by
  have hy : x ≤ y := by omega
  have hcap := bipartite_imbalance_capacity b x y e hy hc hd
  have hprod : j - 2 < x * b := by rw [Nat.mul_comm]; omega
  have hdiv := (Nat.div_lt_iff_lt_mul hb).2 hprod
  unfold threshold at hn
  omega

def encode (b : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => x + b * encode b xs

theorem encode_injective_bounded (b : Nat) (hb : 0 < b) (xs ys : List Nat)
    (hlen : xs.length = ys.length) (hx : ∀ x ∈ xs, x < b)
    (hy : ∀ y ∈ ys, y < b) (he : encode b xs = encode b ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hx0 := hx x (by simp)
      have hy0 := hy y (by simp)
      simp only [encode] at he
      have hm := congrArg (fun n : Nat => n % b) he
      simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hx0, Nat.mod_eq_of_lt hy0] at hm
      have htail : encode b xs = encode b ys := by
        apply Nat.eq_of_mul_eq_mul_left hb
        omega
      have htlen : xs.length = ys.length := by simpa using hlen
      have hxt : ∀ z ∈ xs, z < b := fun z hz => hx z (by simp [hz])
      have hyt : ∀ z ∈ ys, z < b := fun z hz => hy z (by simp [hz])
      have ht := ih ys htlen hxt hyt htail
      simp [hm, ht]

theorem large_modulus_residue (d p a b : Nat) (hp : d < p)
    (ha : a ≤ d) (hb : b ≤ d) : (a % p = b % p) ↔ a = b := by
  have h1 : a < p := by omega
  have h2 : b < p := by omega
  simp [Nat.mod_eq_of_lt h1, Nat.mod_eq_of_lt h2]

abbrev Color := Fin 3
abbrev Profile := Color → Nat

def twoSingles (v : Profile) : Prop := ∃ i j : Color, i ≠ j ∧ v i = 1 ∧ v j = 1

def shape (v : Profile) : Prop := (∃ i : Color, v i = 0) ∨ twoSingles v

def childSafe (incoming : Color) (v : Profile) : Prop :=
  ∀ c : Color, (if c = incoming then 1 else 0) < v c →
    ∃ z : Color, z ≠ c ∧ v z = 1

def near (u v : Profile) : Prop := ∃ c : Color, u c + 1 = v c ∨ v c + 1 = u c

def total (v : Profile) : Nat := v 0 + v 1 + v 2

def zeroChild (c z : Color) (d : Nat) : Profile := fun i => if i = c ∨ i = z then 1 else d - 2

def singleChild (c z : Color) (d : Nat) : Profile := fun i => if i = c then 1 else if i = z then 0 else d - 1

-- All three named colours are exhaustively represented by the finite indices.
theorem color_cases (c : Color) : c = 0 ∨ c = 1 ∨ c = 2 := by
  have h : ∀ c : Color, c = 0 ∨ c = 1 ∨ c = 2 := by decide
  exact h c

theorem zero_child_total (c z : Color) (hcz : c ≠ z) (d : Nat) (hd : 2 ≤ d) :
    total (zeroChild c z d) = d := by
  rcases color_cases c with hc|hc|hc <;> rcases color_cases z with hz|hz|hz <;>
    subst c <;> subst z <;> simp_all [total, zeroChild] <;> omega

theorem single_child_total (c z : Color) (hcz : c ≠ z) (d : Nat) (hd : 2 ≤ d) :
    total (singleChild c z d) = d := by
  rcases color_cases c with hc|hc|hc <;> rcases color_cases z with hz|hz|hz <;>
    subst c <;> subst z <;> simp_all [total, singleChild] <;> omega

theorem two_singles_safe (incoming : Color) (v : Profile) (h : twoSingles v) : childSafe incoming v := by
  rcases h with ⟨i,j,hij,hi,hj⟩
  intro c hc
  by_cases hci : c = i
  · subst c
    exact ⟨j, Ne.symm hij, hj⟩
  · exact ⟨i, Ne.symm hci, hi⟩

theorem child_transition (u : Profile) (hu : shape u) (c : Color) (hc : 0 < u c)
    (d : Nat) (hd : 2 ≤ d) :
    ∃ v : Profile, total v = d ∧ 0 < v c ∧ shape v ∧ childSafe c v ∧ near u v := by
  rcases hu with ⟨z,hz⟩ | ⟨a,b,hab,ha,hb⟩
  · have hcz : c ≠ z := by intro h; subst z; omega
    let v := zeroChild c z d
    have vc : v c = 1 := by simp [v, zeroChild]
    have vz : v z = 1 := by simp [v, zeroChild]
    have hs : twoSingles v := ⟨c,z,hcz,vc,vz⟩
    refine ⟨v, zero_child_total c z hcz d hd, by omega, Or.inr hs, two_singles_safe c v hs, ?_⟩
    exact ⟨z, Or.inl (by omega)⟩
  · have hz : ∃ z : Color, c ≠ z ∧ u z = 1 := by
      by_cases hca : c = a
      · subst c; exact ⟨b,hab,hb⟩
      · exact ⟨a,hca,ha⟩
    rcases hz with ⟨z,hcz,hz⟩
    let v := singleChild c z d
    have vc : v c = 1 := by simp [v, singleChild]
    have vz : v z = 0 := by simp [v, singleChild, Ne.symm hcz]
    have hs : childSafe c v := by
      intro i hi
      have hic : i ≠ c := by intro h; subst i; simp [vc] at hi
      exact ⟨c, Ne.symm hic, vc⟩
    refine ⟨v, single_child_total c z hcz d hd, by omega, Or.inl ⟨z,vz⟩, hs, ?_⟩
    exact ⟨z, Or.inr (by omega)⟩

def leaf (c : Color) : Profile := fun i => if i = c then 1 else 0

theorem leaf_compatible (u : Profile) (incoming c : Color) (hs : childSafe incoming u)
    (hc : (if c = incoming then 1 else 0) < u c) : near u (leaf c) := by
  rcases hs c hc with ⟨z,hzc,hz⟩
  exact ⟨z, Or.inr (by simp [leaf,hzc,hz])⟩

-- Root with at least two singleton coordinates, so every possible leaf-child is safe.
theorem root_profile (d : Nat) (hd : 2 ≤ d) :
    ∃ v : Profile, total v = d ∧ twoSingles v ∧ ∀ c : Color, ∃ z : Color, z ≠ c ∧ v z = 1 := by
  let v := zeroChild 0 1 d
  have h01 : (0 : Color) ≠ 1 := by decide
  have h0 : v 0 = 1 := by simp [v, zeroChild]
  have h1 : v 1 = 1 := by simp [v, zeroChild]
  refine ⟨v, zero_child_total 0 1 h01 d hd, ⟨0,1,h01,h0,h1⟩, ?_⟩
  intro c
  by_cases hc : c = 0
  · subst c; exact ⟨1, Ne.symm h01, h1⟩
  · exact ⟨0, Ne.symm hc, h0⟩

#print axioms minimal_order
#print axioms construction_capacity
#print axioms degree_two_no_imbalance
#print axioms minimal_order_strict_gap
#print axioms encode_injective_bounded
#print axioms large_modulus_residue
#print axioms child_transition
#print axioms leaf_compatible
#print axioms root_profile
end GroupPaletteDirector
