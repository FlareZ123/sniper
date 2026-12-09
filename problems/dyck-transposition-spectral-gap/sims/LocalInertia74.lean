import Std
open Std
set_option maxHeartbeats 6000000
namespace LocalInertia74

abbrev Q := Rat

def sq (a : Q) : Q := a*a

theorem sq_nonneg (a : Q) : 0 ≤ sq a := by
  unfold sq
  rcases (Rat.le_total : 0 ≤ a ∨ a ≤ 0) with ha | ha
  · exact Rat.mul_nonneg ha ha
  · have h : 0 ≤ -a := by grind
    have hh := Rat.mul_nonneg h h
    grind

theorem div_nonneg {a b : Q} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ a/b := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hb))

theorem variance2 (s t a b : Q) (hs : 0 < s) (ht : 0 < t) :
  a*a/s+b*b/t-(a+b)*(a+b)/(s+t) = sq (t*a-s*b)/(s*t*(s+t)) := by
  have hst : 0 < s+t := by grind
  have hp := Rat.mul_pos (Rat.mul_pos hs ht) hst
  unfold sq
  grind

theorem variance2_nonneg (s t a b : Q) (hs : 0 < s) (ht : 0 < t) :
  (a+b)*(a+b)/(s+t) ≤ a*a/s+b*b/t := by
  have hst : 0 < s+t := by grind
  have hp := Rat.mul_pos (Rat.mul_pos hs ht) hst
  have he := variance2 s t a b hs ht
  have h := div_nonneg (sq_nonneg (t*a-s*b)) hp
  grind

-- A weighted finite vector, with arbitrary positive rational weights.
def mass (xs : List (Q × Q)) : Q := (xs.map Prod.snd).sum
def weight (xs : List (Q × Q)) : Q := (xs.map Prod.fst).sum
def energy (xs : List (Q × Q)) : Q := (xs.map fun p => p.2*p.2/p.1).sum

def good (xs : List (Q × Q)) : Prop := ∀ p ∈ xs, 0 < p.1

theorem weight_pos (xs : List (Q × Q)) (hn : xs ≠ []) (h : good xs) : 0 < weight xs := by
  induction xs with
  | nil => contradiction
  | cons p ps ih =>
    have hp : 0 < p.1 := h p (by simp)
    have hps : good ps := fun a ha => h a (by simp [ha])
    simp [weight]
    by_cases hnil : ps=[]
    · simp [hnil]
      grind
    · have h2 := ih hnil hps
      unfold weight at h2
      grind

theorem weighted_cauchy (xs : List (Q × Q)) (h : good xs) :
  mass xs * mass xs / weight xs ≤ energy xs := by
  induction xs with
  | nil => simp [mass,weight,energy]; grind
  | cons p ps ih =>
    have hp : 0 < p.1 := h p (by simp)
    have hps : good ps := fun a ha => h a (by simp [ha])
    by_cases hnil : ps=[]
    · subst ps
      simp [mass,weight,energy]
      grind
    · have ht := weight_pos ps hnil hps
      have hc := variance2_nonneg p.1 (weight ps) p.2 (mass ps) hp ht
      have hi := ih hps
      simp only [mass,weight,energy,List.map_cons,List.sum_cons] at *
      grind

-- Merge two source rows of sizes s and t, with common target weights.
structure Entry where
  u : Q
  a : Q
  b : Q
  deriving Repr

def colWeight (xs : List Entry) : Q := (xs.map Entry.u).sum
def rowA (xs : List Entry) : Q := (xs.map Entry.a).sum
def rowB (xs : List Entry) : Q := (xs.map Entry.b).sum
def rowEnergyA (xs : List Entry) : Q := (xs.map fun p => p.a*p.a/p.u).sum
def rowEnergyB (xs : List Entry) : Q := (xs.map fun p => p.b*p.b/p.u).sum
def mergedEnergy (xs : List Entry) : Q := (xs.map fun p => (p.a+p.b)*(p.a+p.b)/p.u).sum

def defectVector (s t : Q) (xs : List Entry) : List (Q × Q) :=
  xs.map fun p => (p.u,t*p.a-s*p.b)

theorem defect_mass (s t : Q) (xs : List Entry) :
  mass (defectVector s t xs) = t*rowA xs-s*rowB xs := by
  induction xs with
  | nil => simp [mass,defectVector,rowA,rowB]; grind
  | cons p ps ih =>
    simp only [mass,defectVector,rowA,rowB,List.map_cons,List.sum_cons] at *
    grind

theorem defect_weight (s t : Q) (xs : List Entry) : weight (defectVector s t xs) = colWeight xs := by
  induction xs with
  | nil => simp [weight,defectVector,colWeight]
  | cons p ps ih =>
    simp only [weight,defectVector,colWeight,List.map_cons,List.sum_cons] at *
    rw [ih]

theorem merge_exact (s t : Q) (hs : 0 < s) (ht : 0 < t) (xs : List Entry) :
  rowEnergyA xs / s + rowEnergyB xs / t - mergedEnergy xs/(s+t) =
  energy (defectVector s t xs)/(s*t*(s+t)) := by
  have hst : 0 < s+t := by grind
  have hp := Rat.mul_pos (Rat.mul_pos hs ht) hst
  induction xs with
  | nil => simp [rowEnergyA,rowEnergyB,mergedEnergy,energy,defectVector]; grind
  | cons p ps ih =>
    have hv := variance2 s t p.a p.b hs ht
    have hv' : (p.a*p.a/p.u)/s+(p.b*p.b/p.u)/t-((p.a+p.b)*(p.a+p.b)/p.u)/(s+t) =
        ((t*p.a-s*p.b)*(t*p.a-s*p.b)/p.u)/(s*t*(s+t)) := by
      unfold sq at hv
      grind
    simp only [rowEnergyA,rowEnergyB,mergedEnergy,defectVector,energy,List.map_cons,List.sum_cons] at *
    grind

theorem merge_lower (s t : Q) (hs : 0 < s) (ht : 0 < t) (xs : List Entry)
  (hx : ∀ p ∈ xs, 0 < p.u) :
  mergedEnergy xs/(s+t) +
  (rowA xs*rowA xs/s+rowB xs*rowB xs/t-(rowA xs+rowB xs)*(rowA xs+rowB xs)/(s+t))/colWeight xs
  ≤ rowEnergyA xs/s + rowEnergyB xs/t := by
  have hst : 0 < s+t := by grind
  have hp := Rat.mul_pos (Rat.mul_pos hs ht) hst
  have hg : good (defectVector s t xs) := by
    intro p hp
    unfold defectVector at hp
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hp
    exact hx a ha
  have hc := weighted_cauchy (defectVector s t xs) hg
  rw [defect_mass,defect_weight] at hc
  have he := merge_exact s t hs ht xs
  have hvar := variance2 s t (rowA xs) (rowB xs) hs ht
  have hi := Rat.mul_le_mul_of_nonneg_left hc (Rat.le_of_lt (Rat.inv_pos.mpr hp))
  have hh : sq (t*rowA xs-s*rowB xs)/(s*t*(s+t))/colWeight xs ≤ energy (defectVector s t xs)/(s*t*(s+t)) := by
    unfold sq
    simp only [Rat.div_def] at hi ⊢
    have heq : ((t*rowA xs-s*rowB xs)*(t*rowA xs-s*rowB xs))*(s*t*(s+t))⁻¹*(colWeight xs)⁻¹ =
        (s*t*(s+t))⁻¹*(((t*rowA xs-s*rowB xs)*(t*rowA xs-s*rowB xs))*(colWeight xs)⁻¹) := by grind
    rw [heq]
    exact (by simpa only [Rat.mul_comm (s*t*(s+t))⁻¹ (energy (defectVector s t xs))] using hi)
  rw [hvar]
  calc
    _ ≤ mergedEnergy xs/(s+t)+energy (defectVector s t xs)/(s*t*(s+t)) := Rat.add_le_add_left.mpr hh
    _ = _ := by rw [← he]; grind

-- Boundary absorption identity; this is the specific Dyck endpoint size two.
theorem endpoint_identity (l u z w : Q) (hu : 1 ≤ u) (hl : u+2 ≤ l) :
  z*z/2+(l-2)*(z-w)*(z-w)/(2*u)+(l/(2*(l-u))-1)*w*w =
  (l-2+u)/(2*u)*sq (z-(l-2)/(l-2+u)*w)+u*(u-1)/((l-u)*(l-2+u))*sq w := by
  have hu0 : 0 < u := by grind
  have h1 : 0 < l-u := by grind
  have h2 : 0 < l-2+u := by grind
  have h3 := Rat.mul_pos h1 h2
  have h4 := Rat.mul_pos (show (0:Q)<2 by decide) hu0
  have h5 := Rat.mul_pos (show (0:Q)<2 by decide) h1
  unfold sq
  grind

theorem endpoint_absorption (l u z w : Q) (hu : 1 ≤ u) (hl : u+2 ≤ l) :
  0 ≤ z*z/2+(l-2)*(z-w)*(z-w)/(2*u)+(l/(2*(l-u))-1)*w*w := by
  rw [endpoint_identity l u z w hu hl]
  have hu0 : 0 < u := by grind
  have h1 : 0 < l-u := by grind
  have h2 : 0 < l-2+u := by grind
  have h3 := Rat.mul_pos h1 h2
  have h4 := Rat.mul_pos (show (0:Q)<2 by decide) hu0
  have h5 : 0 ≤ u-1 := by grind
  exact Rat.add_nonneg (Rat.mul_nonneg (div_nonneg (Rat.le_of_lt h2) h4) (sq_nonneg _))
    (Rat.mul_nonneg (div_nonneg (Rat.mul_nonneg (Rat.le_of_lt hu0) h5) h3) (sq_nonneg _))

theorem cut_coeff (s t : Q) (hs : 2 ≤ s) (ht : 2 ≤ t) :
  (1:Q)/2 ≤ 1-(s+t-2)/(s*t) := by
  have hp := Rat.mul_pos (show 0 < s by grind) (show 0 < t by grind)
  have h := Rat.mul_nonneg (show 0 ≤ s-2 by grind) (show 0 ≤ t-2 by grind)
  have he : 1-(s+t-2)/(s*t)-(1:Q)/2 = (s-2)*(t-2)/(2*(s*t)) := by grind
  have h2 := div_nonneg h (Rat.mul_pos (show (0:Q)<2 by decide) hp)
  grind

-- The exact overlap count: the intersection of two intervals is itself an interval.
def overlapCuts (a b c d : Nat) : Nat := min b d + 1 - max a c
def overlapAdjacent (a b c d : Nat) : Nat := min b d - max a c

theorem overlap_count (a b c d : Nat) :
  overlapCuts a b c d - overlapAdjacent a b c d = if max a c ≤ min b d then 1 else 0 := by
  unfold overlapCuts overlapAdjacent
  split <;> omega

-- Sharpness construction: two adjacent singleton contributions have squared cost at most twice their separate cost.
theorem adj_sq_bound (a b : Q) : sq (a+b) ≤ 2*(sq a+sq b) := by
  have h := sq_nonneg (a-b)
  unfold sq at *
  grind


-- Exact scalar Schur complement at each cut.  No finite enumeration.
theorem three_square_identity (a b c z x y : Q)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 < c) :
  a*sq (z-x)+b*sq (z-y)+c*sq z =
  (a+b+c)*sq (z-(a*x+b*y)/(a+b+c)) +
  (a*b*sq (x-y)+a*c*sq x+b*c*sq y)/(a+b+c) := by
  have h : 0 < a+b+c := by grind
  unfold sq
  grind

theorem three_square_min (a b c z x y : Q)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 < c) :
  (a*b*sq (x-y)+a*c*sq x+b*c*sq y)/(a+b+c) ≤
  a*sq (z-x)+b*sq (z-y)+c*sq z := by
  rw [three_square_identity a b c z x y ha hb hc]
  have h : 0 ≤ a+b+c := by grind
  have h0 := Rat.mul_nonneg h (sq_nonneg (z-(a*x+b*y)/(a+b+c)))
  grind

theorem three_square_attain (a b c x y : Q)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 < c) :
  let z := (a*x+b*y)/(a+b+c)
  a*sq (z-x)+b*sq (z-y)+c*sq z =
  (a*b*sq (x-y)+a*c*sq x+b*c*sq y)/(a+b+c) := by
  dsimp only
  rw [three_square_identity _ _ _ _ _ _ ha hb hc]
  unfold sq
  grind

end LocalInertia74
#print axioms LocalInertia74.weighted_cauchy
#print axioms LocalInertia74.merge_exact
#print axioms LocalInertia74.merge_lower
#print axioms LocalInertia74.endpoint_absorption
#print axioms LocalInertia74.cut_coeff
#print axioms LocalInertia74.overlap_count
#print axioms LocalInertia74.adj_sq_bound

#print axioms LocalInertia74.three_square_identity
#print axioms LocalInertia74.three_square_min
#print axioms LocalInertia74.three_square_attain
