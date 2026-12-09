import Std.Tactic.BVDecide

namespace C7Triangle28

-- A triangle in the overlap graph survives a losing-prefix transition.
-- Stronger: one predecessor belongs to three distinct new columns.
def overlap {α : Type} (R : α → α → Prop) (a b : α) : Prop :=
  ∃ x, R a x ∧ R b x

def triangle {α : Type} (R : α → α → Prop) : Prop :=
  ∃ a b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ overlap R a b ∧ overlap R a c ∧ overlap R b c

def step {α : Type} (R : α → α → Prop) (g : α → α → α) (c z : α) : Prop :=
  z ≠ c ∧ ∃ u, R z u ∧ g u c ≠ z

theorem retain_pair {α : Type} {R : α → α → Prop} {g : α → α → α}
    {a b c : α} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (h : overlap R a b) : step R g c a ∨ step R g c b := by
  obtain ⟨u, hu, hv⟩ := h
  by_cases hga : g u c = a
  · right
    exact ⟨hbc, u, hv, fun hgb => hab (hga.symm.trans hgb)⟩
  · exact Or.inl ⟨hac, u, hu, hga⟩

-- Three inner rows have >=1 of the two allowed labels; each outsider
-- has >=2 of the three. Thus >=7 entries in three columns, so one
-- column has >=3 entries. The fixed Boolean tautology is kernel checked.
def triple4 (a b c d : Bool) : Bool :=
  (a && b && c) || (a && b && d) || (a && c && d) || (b && c && d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seven_in_three : ∀ ab ac ba bc ca cb da db dc ea eb ec : Bool,
    (ab || ac) = true → (ba || bc) = true →
    (ca || cb) = true →
    (da || db) = true → (da || dc) = true →
    (db || dc) = true →
    (ea || eb) = true → (ea || ec) = true →
    (eb || ec) = true →
    (triple4 ba ca da ea || triple4 ab cb db eb || triple4 ac bc dc ec) = true := by decide

-- The proposition-level lifting, for any type and any five distinct colors.
theorem strong_step_triangle_of_five {α : Type} (R : α → α → Prop) (g : α → α → α)
    (a b c d e : α) (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hae : a ≠ e)
    (hbc : b ≠ c) (hbd : b ≠ d) (hbe : b ≠ e)
    (hcd : c ≠ d) (hce : c ≠ e) (hde : d ≠ e)
    (oab : overlap R a b) (oac : overlap R a c) (obc : overlap R b c) :
    ∃ z i j k, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧ step R g i z ∧ step R g j z ∧ step R g k z := by
  classical
  have ha := retain_pair (g := g) hbc hab.symm hac.symm obc
  have hb := retain_pair (g := g) hac hab hbc.symm oac
  have hc := retain_pair (g := g) hab hac hbc oab
  have hdab := retain_pair (g := g) hab had hbd oab
  have hdac := retain_pair (g := g) hac had hcd oac
  have hdbc := retain_pair (g := g) hbc hbd hcd obc
  have heab := retain_pair (g := g) hab hae hbe oab
  have heac := retain_pair (g := g) hac hae hce oac
  have hebc := retain_pair (g := g) hbc hbe hce obc
  have h := seven_in_three
    (decide (step R g a b)) (decide (step R g a c))
    (decide (step R g b a)) (decide (step R g b c))
    (decide (step R g c a)) (decide (step R g c b))
    (decide (step R g d a)) (decide (step R g d b)) (decide (step R g d c))
    (decide (step R g e a)) (decide (step R g e b)) (decide (step R g e c))
    (by simpa using ha) (by simpa using hb) (by simpa using hc)
    (by simpa using hdab) (by simpa using hdac) (by simpa using hdbc)
    (by simpa using heab) (by simpa using heac) (by simpa using hebc)
  simp only [triple4, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with (h|h)|h
  · rcases h with ((h|h)|h)|h
    · exact ⟨a,b,c,d,hbc,hbd,hcd,h.1.1,h.1.2,h.2⟩
    · exact ⟨a,b,c,e,hbc,hbe,hce,h.1.1,h.1.2,h.2⟩
    · exact ⟨a,b,d,e,hbd,hbe,hde,h.1.1,h.1.2,h.2⟩
    · exact ⟨a,c,d,e,hcd,hce,hde,h.1.1,h.1.2,h.2⟩
  · rcases h with ((h|h)|h)|h
    · exact ⟨b,a,c,d,hac,had,hcd,h.1.1,h.1.2,h.2⟩
    · exact ⟨b,a,c,e,hac,hae,hce,h.1.1,h.1.2,h.2⟩
    · exact ⟨b,a,d,e,had,hae,hde,h.1.1,h.1.2,h.2⟩
    · exact ⟨b,c,d,e,hcd,hce,hde,h.1.1,h.1.2,h.2⟩
  · rcases h with ((h|h)|h)|h
    · exact ⟨c,a,b,d,hab,had,hbd,h.1.1,h.1.2,h.2⟩
    · exact ⟨c,a,b,e,hab,hae,hbe,h.1.1,h.1.2,h.2⟩
    · exact ⟨c,a,d,e,had,hae,hde,h.1.1,h.1.2,h.2⟩
    · exact ⟨c,b,d,e,hbd,hbe,hde,h.1.1,h.1.2,h.2⟩

theorem two_outside : ∀ a b c : Fin 5, a ≠ b → a ≠ c → b ≠ c →
    ∃ d e : Fin 5, a ≠ d ∧ a ≠ e ∧ b ≠ d ∧ b ≠ e ∧ c ≠ d ∧ c ≠ e ∧ d ≠ e := by decide

theorem step_triangle (R : Fin 5 → Fin 5 → Prop) (g : Fin 5 → Fin 5 → Fin 5)
    (h : triangle R) : triangle (step R g) := by
  obtain ⟨a,b,c,hab,hac,hbc,oab,oac,obc⟩ := h
  obtain ⟨d,e,had,hae,hbd,hbe,hcd,hce,hde⟩ := two_outside a b c hab hac hbc
  obtain ⟨z,i,j,k,hij,hik,hjk,hi,hj,hk⟩ :=
    strong_step_triangle_of_five R g a b c d e hab hac had hae hbc hbd hbe hcd hce hde oab oac obc
  exact ⟨i,j,k,hij,hik,hjk,⟨z,hi,hj⟩,⟨z,hi,hk⟩,⟨z,hj,hk⟩⟩

-- A set of four colors obtained by omitting one color cannot be pairwise
-- disjoint if the overlap graph has a triangle.
def disjoint_except (R : Fin 5 → Fin 5 → Prop) (a : Fin 5) : Prop :=
  ∀ i j, i ≠ j → i ≠ a → j ≠ a → ¬ overlap R i j

theorem triangle_not_disjoint_except (R : Fin 5 → Fin 5 → Prop) (x : Fin 5)
    (h : triangle R) : ¬ disjoint_except R x := by
  obtain ⟨a,b,c,hab,hac,hbc,oab,oac,obc⟩ := h
  intro hD
  by_cases hax : a = x
  · exact hD b c hbc (fun h => hab (hax.trans h.symm)) (fun h => hac (hax.trans h.symm)) obc
  · by_cases hbx : b = x
    · exact hD a c hac hax (fun h => hbc (hbx.trans h.symm)) oac
    · exact hD a b hab hax hbx oab

def run (R : Fin 5 → Fin 5 → Prop) : List (Fin 5 → Fin 5 → Fin 5) → Fin 5 → Fin 5 → Prop
  | [] => R
  | g :: gs => run (step R g) gs

theorem run_triangle (R : Fin 5 → Fin 5 → Prop) (gs : List (Fin 5 → Fin 5 → Fin 5))
    (h : triangle R) : triangle (run R gs) := by
  induction gs generalizing R with
  | nil => exact h
  | cons g gs ih => exact ih (step R g) (step_triangle R g h)

theorem no_terminal_four (R : Fin 5 → Fin 5 → Prop) (gs : List (Fin 5 → Fin 5 → Fin 5))
    (x : Fin 5) (h : triangle R) : ¬ disjoint_except (run R gs) x :=
  triangle_not_disjoint_except _ _ (run_triangle R gs h)

#print axioms retain_pair
#print axioms seven_in_three
#print axioms strong_step_triangle_of_five
#print axioms two_outside
#print axioms step_triangle
#print axioms run_triangle
#print axioms no_terminal_four
end C7Triangle28
