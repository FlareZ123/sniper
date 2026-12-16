import Std

namespace HeightSpectrum29

-- A finite atomic price distribution, with natural-valued masses. Scaling
-- gives the same identities for rational masses; the countable real-valued
-- spectrum is proved analytically in the manuscript.
def stopLoss (w : List (Nat × Nat)) (h : Nat) : Nat :=
  (w.map fun p => p.2 * (p.1 - h)).sum

def tailMass (w : List (Nat × Nat)) (h : Nat) : Nat :=
  (w.map fun p => if h < p.1 then p.2 else 0).sum

def massAt (w : List (Nat × Nat)) (j : Nat) : Nat :=
  (w.map fun p => if p.1 = j then p.2 else 0).sum

theorem stopLoss_step (w : List (Nat × Nat)) (h : Nat) :
    stopLoss w h = stopLoss w (h+1) + tailMass w h := by
  induction w with
  | nil => simp [stopLoss, tailMass]
  | cons p w ih =>
    rcases p with ⟨j, a⟩
    by_cases hj : h < j
    · have he : j-h = (j-(h+1))+1 := by omega
      simp only [stopLoss, tailMass, List.map_cons, List.sum_cons, hj, ite_true] at ih ⊢
      rw [he, Nat.mul_add, Nat.mul_one]
      omega
    · have he : j-h=0 := by omega
      have he' : j-(h+1)=0 := by omega
      simp only [stopLoss, tailMass, List.map_cons, List.sum_cons, hj, ite_false] at ih ⊢
      simp only [he, he', Nat.mul_zero, Nat.zero_add]
      omega

theorem tail_step (w : List (Nat × Nat)) (h : Nat) :
    tailMass w h = tailMass w (h+1) + massAt w (h+1) := by
  induction w with
  | nil => simp [tailMass, massAt]
  | cons p w ih =>
    rcases p with ⟨j, a⟩
    simp only [tailMass, massAt, List.map_cons, List.sum_cons] at ih ⊢
    by_cases hj : h < j
    · by_cases hj' : h+1 < j
      · have hn : j ≠ h+1 := by omega
        simp [hj, hj', hn]
        omega
      · have he : j=h+1 := by omega
        simp [he]
        omega
    · have hj' : ¬ h+1 < j := by omega
      have hn : j ≠ h+1 := by omega
      simp [hj, hj', hn]
      omega

theorem stopLoss_convex (w : List (Nat × Nat)) (h : Nat) :
    stopLoss w (h+1) + stopLoss w (h+1) ≤ stopLoss w h + stopLoss w (h+2) := by
  have h0 := stopLoss_step w h
  have h1 : stopLoss w (h+1) = stopLoss w (h+2) + tailMass w (h+1) := stopLoss_step w (h+1)
  have ht := tail_step w h
  omega

theorem stopLoss_monotone (w : List (Nat × Nat)) (h : Nat) :
    stopLoss w (h+1) ≤ stopLoss w h := by
  have hs := stopLoss_step w h
  omega

theorem stopLoss_atom (j a h : Nat) : stopLoss [(j,a)] h = a*(j-h) := by
  simp [stopLoss]

-- Truncating a potential along an arbitrary finite chain realizes exactly
-- the excess of cumulative nonnegative reward over the available height.
def chainLoss (H : Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => (r-H) + chainLoss (H-r) rs

theorem chainLoss_eq (rs : List Nat) (H : Nat) :
    chainLoss H rs = rs.sum-H := by
  induction rs generalizing H with
  | nil => simp [chainLoss]
  | cons r rs ih =>
    simp only [chainLoss, List.sum_cons, ih]
    omega

-- One integer step of the canonical pair (a_prev, a_new, b_new).
-- Source potentials are nonnegative; the target potential can be negative.
theorem chain_slack (H r : Nat) :
    let a : Int := (H-r : Nat)
    let b : Int := min a ((H : Int)-(r : Int))
    a-b = ((r-H : Nat) : Int) := by
  dsimp
  omega

-- Lower bound along any proposed height profile, not just the canonical one.
def chainWeights : Int → List (Int × Int) → Int
  | _, [] => 0
  | a, (r,b)::rs => max 0 (r+b-a) + chainWeights b rs

def chainEnd : Int → List (Int × Int) → Int
  | a, [] => a
  | _, (_,b)::rs => chainEnd b rs

def totalReward (rs : List (Int × Int)) : Int := (rs.map Prod.fst).sum

theorem chain_lower (a : Int) (rs : List (Int × Int)) :
    totalReward rs + chainEnd a rs-a ≤ chainWeights a rs := by
  induction rs generalizing a with
  | nil => simp [totalReward, chainEnd, chainWeights]
  | cons p rs ih =>
    rcases p with ⟨r,b⟩
    have hb := ih b
    simp only [totalReward, List.map_cons, List.sum_cons, chainEnd, chainWeights] at hb ⊢
    omega

theorem chain_nonneg (a : Int) (rs : List (Int × Int)) :
    0 ≤ chainWeights a rs := by
  induction rs generalizing a with
  | nil => simp [chainWeights]
  | cons p rs ih =>
    rcases p with ⟨r,b⟩
    simp only [chainWeights]
    have hb := ih b
    omega

theorem chain_height_lower (a H : Int) (rs : List (Int × Int))
    (ha : a ≤ H) (he : 0 ≤ chainEnd a rs) :
    max 0 (totalReward rs-H) ≤ chainWeights a rs := by
  have hl := chain_lower a rs
  have hn := chain_nonneg a rs
  omega

#print axioms stopLoss_step
#print axioms tail_step
#print axioms stopLoss_convex
#print axioms stopLoss_monotone
#print axioms stopLoss_atom
#print axioms chainLoss_eq
#print axioms chain_slack
#print axioms chain_lower
#print axioms chain_height_lower

end HeightSpectrum29
