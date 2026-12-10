import Std
namespace StripPeriod72

/-! Abstract periodic profile certificate. A profile stores upper bounds on
minimum feedback deletions minus the target budget, for every frontier
order. The algorithmic finite checks instantiate `covers` and `closed`;
the induction itself is not a finite-length extrapolation. -/
abbrev Profile (S : Type) := S → Int

def LEP {S : Type} (p q : Profile S) : Prop := ∀ s, p s ≤ q s

def Covered {S I : Type} (family : I → Profile S → Prop)
    (i : I) (p : Profile S) : Prop := ∃ q, family i q ∧ LEP p q

theorem lep_refl {S : Type} (p : Profile S) : LEP p p := fun _ => Int.le_refl _
theorem lep_trans {S : Type} {p q r : Profile S} (h : LEP p q) (j : LEP q r) :
    LEP p r := fun s => Int.le_trans (h s) (j s)

theorem covered_induction {S I A : Type}
    (family : I → Profile S → Prop) (next : I → I)
    (step : I → A → Profile S → Profile S)
    (mono : ∀ i a p q, LEP p q → LEP (step i a p) (step i a q))
    (closed : ∀ i a p, family i p → Covered family (next i) (step i a p))
    (phase : Nat → I) (actual : Nat → Profile S) (input : Nat → A)
    (phase_next : ∀ n, phase (n+1) = next (phase n))
    (initial : Covered family (phase 0) (actual 0))
    (advance : ∀ n, LEP (actual (n+1)) (step (phase n) (input n) (actual n))) :
    ∀ n, Covered family (phase n) (actual n) := by
  intro n
  induction n with
  | zero => exact initial
  | succ n ih =>
    obtain ⟨p,hp,hdom⟩ := ih
    obtain ⟨q,hq,hqdom⟩ := closed (phase n) (input n) p hp
    refine ⟨q, ?_, lep_trans (advance n) (lep_trans (mono _ _ _ _ hdom) hqdom)⟩
    rw [phase_next]; exact hq

theorem budget_from_cover {S I : Type} (family : I → Profile S → Prop)
    (good : ∀ i q, family i q → ∃ s, q s ≤ 0)
    (i : I) (p : Profile S) (h : Covered family i p) : ∃ s, p s ≤ 0 := by
  obtain ⟨q,hq,hpq⟩ := h
  obtain ⟨s,hs⟩ := good i q hq
  exact ⟨s,Int.le_trans (hpq s) hs⟩

-- A finite initial segment followed by a cycle of phases. n=0 represents
-- the first column. The phase numbering is zero-based.
def cyclePhase (base period n : Nat) : Nat :=
  if n < base then n else base + (n-base)%period

theorem cyclePhase_lt (base period n : Nat) (hp : 0 < period) :
    cyclePhase base period n < base+period := by
  unfold cyclePhase
  split
  · omega
  · have h := Nat.mod_lt (n-base) hp
    omega

theorem cyclePhase_period (base period n : Nat) (hp : 0 < period) (hb : base ≤ n) :
    cyclePhase base period (n+period) = cyclePhase base period n := by
  simp only [cyclePhase, if_neg (by omega : ¬ n < base),if_neg (by omega : ¬ n+period < base)]
  have he : n + period - base = (n-base)+period := by omega
  rw [he,Nat.add_mod_right]

-- Normalization increments in the two certificates repeat with the
-- chosen period. This is the only arithmetic premise of periodic reuse.
def d5 (n : Nat) : Nat := 6*(n+1)/5 - 6*n/5
def d6 (n : Nat) : Nat := 3*(n+1)/2 - 3*n/2

theorem d5_period (n : Nat) : d5 (n+5) = d5 n := by
  unfold d5
  have h1 : 6*(n+5+1) = 6*(n+1)+6*5 := by omega
  have h2 : 6*(n+5) = 6*n+6*5 := by omega
  rw [h1,h2,Nat.add_mul_div_right _ _ (by decide : 0 < 5),
    Nat.add_mul_div_right _ _ (by decide : 0 < 5),Nat.add_sub_add_right]
theorem d6_period (n : Nat) : d6 (n+2) = d6 n := by
  unfold d6
  have h1 : 3*(n+2+1) = 3*(n+1)+3*2 := by omega
  have h2 : 3*(n+2) = 3*n+3*2 := by omega
  rw [h1,h2,Nat.add_mul_div_right _ _ (by decide : 0 < 2),
    Nat.add_mul_div_right _ _ (by decide : 0 < 2),Nat.add_sub_add_right]

-- Width-five tiling arithmetic: q many 5x5 tiles and one residual tile,
-- with lengths 0,2,3,4,6 and respective ranks 0,2,3,4,7.
def remRank (r : Nat) : Nat := if r=6 then 7 else r

theorem width5_tiles (n : Nat) (hn : 2 ≤ n) :
    ∃ q r : Nat, n = 5*q+r ∧ (r=0 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=6) ∧
      6*n/5 = 6*q+remRank r := by
  have hm := Nat.mod_lt n (by decide : 0 < 5)
  have hd := Nat.mod_add_div n 5
  by_cases h : n%5 = 1
  · have hq : 1 ≤ n/5 := by omega
    refine ⟨n/5-1,6,?_,Or.inr (Or.inr (Or.inr (Or.inr rfl))),?_⟩
    · omega
    · simp [remRank]; omega
  · refine ⟨n/5,n%5,?_,?_,?_⟩
    · omega
    · omega
    · have h6 : n%5 ≠ 6 := by omega
      simp [remRank,h6]
      omega

-- Width-six tiling arithmetic: pairs of columns (rank 3), with a
-- terminal length-three tile (rank 4) only when n is odd.
theorem width6_tiles (n : Nat) (hn : 2 ≤ n) :
    ∃ q r : Nat, n=2*q+r ∧ (r=0 ∨ r=3) ∧
      3*n/2=3*q+(if r=3 then 4 else 0) := by
  have hm := Nat.mod_lt n (by decide : 0 < 2)
  have hd := Nat.mod_add_div n 2
  by_cases h : n%2=0
  · refine ⟨n/2,0,?_,Or.inl rfl,?_⟩ <;> (try simp) <;> omega
  · have hq : 1 ≤ n/2 := by omega
    refine ⟨n/2-1,3,?_,Or.inr rfl,?_⟩ <;> (try simp) <;> omega

#print axioms covered_induction
#print axioms budget_from_cover
#print axioms cyclePhase_lt
#print axioms cyclePhase_period
#print axioms d5_period
#print axioms d6_period
#print axioms width5_tiles
#print axioms width6_tiles
end StripPeriod72
