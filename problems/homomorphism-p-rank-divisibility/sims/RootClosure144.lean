import Std

/- The group-specific hypotheses below are elementary finite-p-group facts:
   proper subgroups have larger normalizers, a p-element acting on a nontrivial
   finite p-subgroup has a nonidentity fixed point, and strict centralizer
   inclusion strictly increases cardinality. The new ascent argument itself is
   checked without assuming root-set subgroup closure. -/
namespace RootClosure144

structure Data (G : Type) where
  one : G
  mul : G → G → G
  inv : G → G
  conj : G → G → G
  comm : G → G → Prop
  root : G → Prop
  rank : G → Nat
  bound : Nat
  comm_self : ∀ x, comm x x
  comm_symm : ∀ a b, comm a b → comm b a
  comm_one : ∀ x, comm one x
  comm_mul : ∀ a b x, comm a x → comm b x → comm (mul a b) x
  comm_inv : ∀ a x, comm a x → comm (inv a) x
  conj_surj : ∀ y z, ∃ u, conj y u = z
  conj_comm : ∀ y a b, comm a b → comm (conj y a) (conj y b)
  root_one : root one
  root_mul : ∀ a b, root a → root b → comm a b → root (mul a b)
  root_inv : ∀ a, root a → root (inv a)
  root_conj : ∀ y a, root a → root (conj y a)
  normalizer : ∀ x, ¬ (∀ z, comm x z) →
    ∃ y, ¬ comm x y ∧ (∀ z, comm x (conj y z) ↔ comm x z)
  fixed : ∀ (y : G) (P : G → Prop), P one →
    (∀ a b, P a → P b → P (mul a b)) →
    (∀ a, P a → P (inv a)) →
    (∀ a, P a → P (conj y a)) →
    (∃ a, P a ∧ a ≠ one) → ∃ a, P a ∧ a ≠ one ∧ comm a y
  rank_grows : ∀ x a, (∀ z, comm x z → comm a z) →
    (∃ y, comm a y ∧ ¬ comm x y) → rank x < rank a
  rank_bounded : ∀ x, rank x ≤ bound

variable {G : Type} (D : Data G)

def centralPart (x a : G) : Prop :=
  D.root a ∧ ∀ z, D.comm x z → D.comm a z

theorem part_one (x : G) : centralPart D x D.one :=
  ⟨D.root_one, fun z _ => D.comm_one z⟩

theorem part_mul (x a b : G) (ha : centralPart D x a)
    (hb : centralPart D x b) : centralPart D x (D.mul a b) := by
  have hbx : D.comm b x := hb.2 x (D.comm_self x)
  have hab : D.comm a b := ha.2 b (D.comm_symm b x hbx)
  exact ⟨D.root_mul a b ha.1 hb.1 hab,
    fun z hz => D.comm_mul a b z (ha.2 z hz) (hb.2 z hz)⟩

theorem part_inv (x a : G) (ha : centralPart D x a) :
    centralPart D x (D.inv a) :=
  ⟨D.root_inv a ha.1, fun z hz => D.comm_inv a z (ha.2 z hz)⟩

theorem part_normalized (x y a : G)
    (hn : ∀ z, D.comm x (D.conj y z) ↔ D.comm x z)
    (ha : centralPart D x a) : centralPart D x (D.conj y a) := by
  refine ⟨D.root_conj y a ha.1, ?_⟩
  intro z hz
  obtain ⟨u, hu⟩ := D.conj_surj y z
  have hxu : D.comm x u := (hn u).mp (hu ▸ hz)
  have hau := D.conj_comm y a u (ha.2 u hxu)
  exact hu ▸ hau

theorem centralizer_ascent (x : G) (hx : D.root x) (h1 : x ≠ D.one)
    (hc : ¬ (∀ z, D.comm x z)) :
    ∃ a, D.root a ∧ a ≠ D.one ∧ D.rank x < D.rank a := by
  obtain ⟨y, hy, hn⟩ := D.normalizer x hc
  have hpart : centralPart D x x := ⟨hx, fun _ hz => hz⟩
  obtain ⟨a, ha, ha1, hay⟩ := D.fixed y (centralPart D x)
    (part_one D x) (part_mul D x) (part_inv D x)
    (fun a ha => part_normalized D x y a hn ha) ⟨x, hpart, h1⟩
  exact ⟨a, ha.1, ha1, D.rank_grows x a ha.2 ⟨y, hay, hy⟩⟩

theorem central_root (x : G) (hx : D.root x) (h1 : x ≠ D.one) :
    ∃ a, D.root a ∧ a ≠ D.one ∧ ∀ z, D.comm a z := by
  have aux : ∀ n : Nat, ∀ x : G, D.root x → x ≠ D.one →
      D.bound - D.rank x ≤ n →
      ∃ a, D.root a ∧ a ≠ D.one ∧ ∀ z, D.comm a z := by
    intro n
    induction n with
    | zero =>
      intro x hx h1 hn
      classical
      by_cases hc : ∀ z, D.comm x z
      · exact ⟨x, hx, h1, hc⟩
      · obtain ⟨a, _, _, hgr⟩ := centralizer_ascent D x hx h1 hc
        have hb := D.rank_bounded a
        omega
    | succ n ih =>
      intro x hx h1 hn
      classical
      by_cases hc : ∀ z, D.comm x z
      · exact ⟨x, hx, h1, hc⟩
      · obtain ⟨a, ha, ha1, hgr⟩ := centralizer_ascent D x hx h1 hc
        have hb := D.rank_bounded a
        have hlt : D.bound - D.rank a ≤ n := by omega
        exact ih a ha ha1 hlt
  exact aux _ x hx h1 (Nat.le_refl _)

-- A fibre U -> UZ consists of V and p^(r-1) complements of Z in V.
def mu (p : Int) : Nat → Int
  | 0 => 1
  | r+1 => -(p^r * mu p r)

theorem mobius_fibre (p : Int) (r : Nat) :
    mu p (r+1) + p^r * mu p r = 0 := by
  rw [mu]
  omega

theorem strict_coefficient_bound (P k : Nat) (delta : Bool)
    (hk : k ≤ P) (hP : 1 ≤ P) :
    Int.natAbs ((if delta then 1 else 0 : Int) - (k : Int)) ≤ P := by
  cases delta <;> simp_all <;> omega

theorem equality_requires_nonempty_roots (P k : Nat) (delta : Bool)
    (hk : k ≤ P) (hP : 2 ≤ P)
    (he : Int.natAbs ((if delta then 1 else 0 : Int) - (k : Int)) = P) :
    delta = false ∧ k = P := by
  cases delta <;> simp_all <;> omega

#print axioms central_root
#print axioms centralizer_ascent
#print axioms mobius_fibre
#print axioms strict_coefficient_bound
#print axioms equality_requires_nonempty_roots
end RootClosure144
