import Lean

/- The numerical square/bridge lemmas used in the two-exception NCI proof.
   No axioms beyond Lean's standard foundations; all inequalities are over Int. -/
namespace NCI

def Edge (Q l u r : Int) : Prop := l ≤ r ∧ r ≤ Q-u

def Both (Q ly uy lz uz r : Int) : Prop :=
  (Edge Q ly uy r ∨ Edge Q ly uy (r + uz-lz)) ∧
  (Edge Q lz uz r ∨ Edge Q lz uz (r + uy-ly))

def A00 (Q ly uy lz uz r : Int) : Prop :=
  Edge Q ly uy r ∨ Edge Q lz uz r

def A10 (Q ly uy lz uz r : Int) : Prop :=
  Edge Q ly uy r ∨ Edge Q lz uz (r + uy-ly)

def A01 (Q ly uy lz uz r : Int) : Prop :=
  Edge Q lz uz r ∨ Edge Q ly uy (r + uz-lz)

def A11 (Q ly uy lz uz r : Int) : Prop :=
  Edge Q ly uy (r + uz-lz) ∨ Edge Q lz uz (r + uy-ly)

theorem middle10 (Q ly uy lz uz r : Int)
    (hy : ly ≤ uy) (hz : lz ≤ uz) (hp : uy+uz ≤ Q)
    (hb : Both Q ly uy lz uz r) : A10 Q ly uy lz uz r := by
  unfold Both A10 Edge at *
  omega

theorem middle01 (Q ly uy lz uz r : Int)
    (hy : ly ≤ uy) (hz : lz ≤ uz) (hp : uy+uz ≤ Q)
    (hb : Both Q ly uy lz uz r) : A01 Q ly uy lz uz r := by
  unfold Both A01 Edge at *
  omega

theorem low_isolated (Q ly uy lz uz r : Int)
    (hy : ly ≤ uy) (hz : lz ≤ uz)
    (hb : Both Q ly uy lz uz r) (hn : ¬ A00 Q ly uy lz uz r) :
    r < ly ∧ r < lz := by
  unfold Both A00 Edge at *
  omega

theorem high_isolated (Q ly uy lz uz r : Int)
    (hy : ly ≤ uy) (hz : lz ≤ uz)
    (hb : Both Q ly uy lz uz r) (hn : ¬ A11 Q ly uy lz uz r) :
    Q-uy < r+uz-lz ∧ Q-uz < r+uy-ly := by
  unfold Both A11 Edge at *
  omega

-- Upward atom edge at 00, with 00 isolated in at least one layer.
-- It may be shifted to 10, which is active in both layers.
theorem shift_low (Q la ua ly uy lz uz r : Int)
    (ha : la ≤ ua) (hy : ly ≤ uy) (hz : lz ≤ uz)
    (hp : ua+uy ≤ Q)
    (hpre : Both Q ly uy lz uz r)
    (hpost : Both Q ly uy lz uz (r+ua-la))
    (he : Edge Q la ua r)
    (hn : ¬ A00 Q ly uy lz uz r ∨ ¬ A00 Q ly uy lz uz (r+ua-la)) :
    Edge Q la ua (r+uy-ly) := by
  have hlo : r < ly := by
    rcases hn with h | h
    · exact (low_isolated Q ly uy lz uz r hy hz hpre h).1
    · have h' := (low_isolated Q ly uy lz uz (r+ua-la) hy hz hpost h).1
      omega
  unfold Edge at *
  omega

-- Upward atom edge at 11, with 11 isolated in at least one layer.
-- It may be shifted to 01, which is active in both layers.
theorem shift_high (Q la ua ly uy lz uz r : Int)
    (ha : la ≤ ua) (hy : ly ≤ uy) (hz : lz ≤ uz)
    (hp : ua+uy ≤ Q)
    (hpre : Both Q ly uy lz uz r)
    (hpost : Both Q ly uy lz uz (r+ua-la))
    (he : Edge Q la ua (r+uy-ly+uz-lz))
    (hn : ¬ A11 Q ly uy lz uz r ∨ ¬ A11 Q ly uy lz uz (r+ua-la)) :
    Edge Q la ua (r+uz-lz) := by
  have hhi : Q-uy < r+ua-la+uz-lz := by
    rcases hn with h | h
    · have h' := (high_isolated Q ly uy lz uz r hy hz hpre h).1
      omega
    · exact (high_isolated Q ly uy lz uz (r+ua-la) hy hz hpost h).1
  unfold Edge at *
  omega

-- The complete bridge statement: one of the four a-edges joins active vertices.
theorem bridge (Q la ua ly uy lz uz r : Int)
    (ha : la ≤ ua) (hy : ly ≤ uy) (hz : lz ≤ uz)
    (hay : ua+uy ≤ Q) (hyz : uy+uz ≤ Q)
    (hpre : Both Q ly uy lz uz r)
    (hpost : Both Q ly uy lz uz (r+ua-la))
    (he : Edge Q la ua r ∨ Edge Q la ua (r+uy-ly) ∨
          Edge Q la ua (r+uz-lz) ∨ Edge Q la ua (r+uy-ly+uz-lz)) :
    (Edge Q la ua r ∧ A00 Q ly uy lz uz r ∧ A00 Q ly uy lz uz (r+ua-la)) ∨
    (Edge Q la ua (r+uy-ly) ∧ A10 Q ly uy lz uz r ∧ A10 Q ly uy lz uz (r+ua-la)) ∨
    (Edge Q la ua (r+uz-lz) ∧ A01 Q ly uy lz uz r ∧ A01 Q ly uy lz uz (r+ua-la)) ∨
    (Edge Q la ua (r+uy-ly+uz-lz) ∧ A11 Q ly uy lz uz r ∧ A11 Q ly uy lz uz (r+ua-la)) := by
  classical
  have h10 : A10 Q ly uy lz uz r ∧ A10 Q ly uy lz uz (r+ua-la) :=
    ⟨middle10 Q ly uy lz uz r hy hz hyz hpre,
     middle10 Q ly uy lz uz (r+ua-la) hy hz hyz hpost⟩
  have h01 : A01 Q ly uy lz uz r ∧ A01 Q ly uy lz uz (r+ua-la) :=
    ⟨middle01 Q ly uy lz uz r hy hz hyz hpre,
     middle01 Q ly uy lz uz (r+ua-la) hy hz hyz hpost⟩
  rcases he with e | e | e | e
  · by_cases h : A00 Q ly uy lz uz r ∧ A00 Q ly uy lz uz (r+ua-la)
    · exact Or.inl ⟨e,h⟩
    · have hn : ¬ A00 Q ly uy lz uz r ∨ ¬ A00 Q ly uy lz uz (r+ua-la) := by
        by_cases h' : A00 Q ly uy lz uz r
        · exact Or.inr (fun hh => h ⟨h', hh⟩)
        · exact Or.inl h'
      exact Or.inr (Or.inl ⟨shift_low Q la ua ly uy lz uz r ha hy hz hay hpre hpost e hn,h10⟩)
  · exact Or.inr (Or.inl ⟨e,h10⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨e,h01⟩))
  · by_cases h : A11 Q ly uy lz uz r ∧ A11 Q ly uy lz uz (r+ua-la)
    · exact Or.inr (Or.inr (Or.inr ⟨e,h⟩))
    · have hn : ¬ A11 Q ly uy lz uz r ∨ ¬ A11 Q ly uy lz uz (r+ua-la) := by
        by_cases h' : A11 Q ly uy lz uz r
        · exact Or.inr (fun hh => h ⟨h', hh⟩)
        · exact Or.inl h'
      exact Or.inr (Or.inr (Or.inl ⟨shift_high Q la ua ly uy lz uz r ha hy hz hay hpre hpost e hn,h01⟩))

#print axioms bridge
end NCI
