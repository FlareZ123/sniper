import Std

namespace ParityImpact17

theorem tailFromRecorded (initial observed hidden c : Nat)
    (hi : initial = 2) (ho : observed <= 1) (hh : hidden <= 1)
    (hc : c + observed + hidden = initial) (hn : c = 1 -> False) :
    c = 2 * (1 - observed) := by
  by_cases h : observed = 0
  · by_cases g : c = 1
    · exact False.elim (hn g)
    · omega
  · by_cases g : c = 1
    · exact False.elim (hn g)
    · omega

theorem carryFromTail (d q r t : Nat)
    (h : d = q + 2*t) (h' : d = r + 2*t) : q = r := by omega

theorem impactCap (d q t : Nat) (hq : 0 < q)
    (h : d = q + 2*t) : t <= (d-1)/2 := by omega

theorem smallHidden (d q t : Nat) (hq : 0 < q)
    (hd : d <= 2) (h : d = q + 2*t) : t = 0 := by omega

theorem orientationBalance (init obs known hidden s : Nat)
    (hs : s <= 1) (h : init = obs + known + hidden + s) :
    init - obs - known = hidden + s := by omega

theorem zeroImpactOrientation (a h k s t : Nat)
    (h0 : h = 0) (k0 : k = 0) (h1 : a = h+s) (h2 : a = k+t) : s = t := by omega

theorem localResidual (a h s : Nat) (hs : s <= 1)
    (he : a = h+s) : h = (a-1) + (if a > 0 ∧ s = 0 then 1 else 0) := by
  split <;> omega

def residual (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => p.1 - 1)).sum

def deviations (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => if p.1 > 0 ∧ p.2 = 0 then 1 else 0)).sum

def impacts (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => p.1 - p.2)).sum

theorem totalResidual (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.2 <= 1 ∧ p.2 <= p.1) :
    impacts xs = residual xs + deviations xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    have hp := h p (by simp)
    have hx : ∀ q ∈ xs, q.2 <= 1 ∧ q.2 <= q.1 := by
      intro q hq
      exact h q (by simp [hq])
    have eq := localResidual p.1 (p.1-p.2) p.2 hp.1 (by omega)
    simp [impacts, residual, deviations] at ih ⊢
    have hi := ih (fun a b hab => hx (a,b) hab)
    simp only [gt_iff_lt] at eq
    omega

theorem budgetResidual (base deviation cap : Nat)
    (h : base+deviation <= cap) : deviation <= cap-base := by omega

theorem zeroRoot (q s h : Nat) (hs : s <= 1)
    (ho : (s=0 → q=1 → h=0)) (hc : (s=1 → h=q+1))
    (ha : (s=0 → q=h+1)) : (h=0 ↔ s=0 ∧ q=1) := by
  constructor
  · intro hh
    by_cases h0 : s=0
    · have hq := ha h0
      omega
    · have h1 : s=1 := by omega
      have he := hc h1
      omega
  · intro h'
    exact ho h'.1 h'.2

#print axioms tailFromRecorded
#print axioms carryFromTail
#print axioms impactCap
#print axioms smallHidden
#print axioms orientationBalance
#print axioms zeroImpactOrientation
#print axioms localResidual
#print axioms totalResidual
#print axioms budgetResidual
#print axioms zeroRoot
end ParityImpact17
