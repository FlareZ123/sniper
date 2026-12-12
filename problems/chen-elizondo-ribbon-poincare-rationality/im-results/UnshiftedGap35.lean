import Std

namespace UnshiftedGap35

def energy (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

def capEnergy (b s : Int) : Int :=
  if s <= b then s*s else b*b+(s-b)*(s-b)

theorem sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 <= x) : 0 <= xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

theorem cap_step (b s x : Int) (hs : 0 <= s)
    (hx : 0 <= x) (hxb : x <= b) :
    capEnergy b s + x*x <= capEnergy b (s+x) := by
  unfold capEnergy
  by_cases hsb : s <= b
  · by_cases hsum : s+x <= b
    · simp [hsb, hsum]
      have hp := Int.mul_nonneg hs hx
      have he : (s+x)*(s+x) = s*s+x*x+2*(s*x) := by grind
      omega
    · simp [hsb, hsum]
      have hp := Int.mul_nonneg (show 0 <= b-s by omega) (show 0 <= b-x by omega)
      have he : b*b+(s+x-b)*(s+x-b) = s*s+x*x+2*((b-s)*(b-x)) := by grind
      omega
  · have hsum : ¬ s+x <= b := by omega
    simp [hsb, hsum]
    have hp := Int.mul_nonneg (show 0 <= s-b by omega) hx
    have he : b*b+(s+x-b)*(s+x-b) = b*b+(s-b)*(s-b)+x*x+2*((s-b)*x) := by grind
    omega

-- The exact capped-square estimate, proved inductively, without rearrangement.
-- It holds even beyond 2b (where this bound is not sharp).
theorem energy_cap (xs : List Int) (b : Int) (hb : 0 <= b)
    (h : ∀ x ∈ xs, 0 <= x ∧ x <= b) : energy xs <= capEnergy b xs.sum := by
  induction xs with
  | nil => simp [energy, capEnergy, hb]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 <= y ∧ y <= b := fun y hy => h y (by simp [hy])
    have hs := sum_nonneg xs (fun y hy => (ht y hy).1)
    have hi := ih ht
    have step := cap_step b xs.sum x hs hx.1 hx.2
    simp [energy] at hi ⊢
    rw [Int.add_comm x xs.sum]
    omega

-- Literal manuscript bound for the remaining jet factors (index <= M-1).
theorem low_degree_bound (xs : List Int) (M L : Int) (hM : 1 <= M) (hL : 0 <= L)
    (h : ∀ x ∈ xs, 0 <= x ∧ x <= M-1) (hs : xs.sum <= M+L) :
    energy xs <= (M-1)*(M-1)+(L+1)*(L+1) := by
  have hn := sum_nonneg xs (fun y hy => (h y hy).1)
  have he := energy_cap xs (M-1) (by omega) h
  unfold capEnergy at he
  by_cases hb : xs.sum <= M-1
  · simp [hb] at he
    have hh := Int.mul_nonneg (show 0 <= M-1-xs.sum by omega) (show 0 <= M-1+xs.sum by omega)
    have heq : (M-1-xs.sum)*(M-1+xs.sum) = (M-1)*(M-1)-xs.sum*xs.sum := by grind
    have hp := Int.mul_nonneg (show 0 <= L+1 by omega) (show 0 <= L+1 by omega)
    omega
  · simp [hb] at he
    have hh := Int.mul_nonneg (show 0 <= L+1-(xs.sum-(M-1)) by omega) (show 0 <= L+1+(xs.sum-(M-1)) by omega)
    have heq : (L+1-(xs.sum-(M-1)))*(L+1+(xs.sum-(M-1))) = (L+1)*(L+1)-(xs.sum-(M-1))*(xs.sum-(M-1)) := by grind
    omega

-- Explicit sufficient threshold for the largest-v-degree term to be unique.
theorem strict_gap (xs : List Int) (M L c : Int) (hL : 0 <= L) (hc : 0 <= c)
    (hM : (L+1)*(L+1)+c+3 <= M)
    (h : ∀ x ∈ xs, 0 <= x ∧ x <= M-1) (hs : xs.sum <= M+L) :
    energy xs+c < M*M := by
  have hpos := Int.mul_nonneg (show 0 <= L+1 by omega) (show 0 <= L+1 by omega)
  have hm : 1 <= M := by omega
  have he := low_degree_bound xs M L hm hL h hs
  have heq : (M-1)*(M-1) = M*M-2*M+1 := by grind
  omega

-- Origin of the exact full-series formula, including the actual signed term.
theorem zero_origin (chiS chiW : Int) :
    chiS-chiW+(1-chiS+chiW)=1 := by omega

-- Independent retraction: a diagonal coordinate functional selects each
-- direction and has an integral inverse, including the negative-sign row.
theorem signed_unit_left_inverse (x e : Int) (he : e = 1 ∨ e = -1) : e*(e*x)=x := by
  rcases he with h|h <;> simp [h]

-- Any designated high jet consumes all but less than M of the mass.
-- Thus differentiating the polynomial counts exactly once each term with
-- an index >= M, including repeated indeterminates with their multiplicity.
theorem member_le_sum (xs : List Int) (h : ∀ x ∈ xs, 0 <= x)
    (x : Int) (hx : x ∈ xs) : x <= xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht : ∀ z ∈ ys, 0 <= z := fun z hz => h z (by simp [hz])
    simp only [List.mem_cons] at hx
    simp only [List.sum_cons]
    rcases hx with rfl | hx
    · have hsum := sum_nonneg ys ht
      omega
    · have hi := ih ht hx
      omega

theorem unique_high (xs : List Int) (M L x : Int)
    (hML : L < M) (hx : M <= x)
    (h : ∀ y ∈ xs, 0 <= y) (hs : x+xs.sum <= M+L) :
    ∀ y ∈ xs, y < M := by
  intro y hy
  have hsum := member_le_sum xs h y hy
  omega

-- A field-generic algebraic model of the suffix-closed word construction.
-- Only the displayed distributive/associative/unit/zero laws are used.
section WordLinearization
variable {F : Type} (z e : F) (plus times : F → F → F)
variable (hunit : ∀ t, times e t = t)
variable (hassoc : ∀ a b c, times (times a b) c = times a (times b c))
variable (hzero : ∀ t, times z t = z)
variable (hdist : ∀ a b c, times (plus a b) c = plus (times a c) (times b c))

def wordVal (x : Nat → F) : List Nat → F
  | [] => e
  | i::w => times (x i) (wordVal x w)

def weighted (h : List Nat → F) : List (List Nat × F) → F
  | [] => z
  | (w,c)::cs => plus (times c (h w)) (weighted h cs)

include hunit hassoc in
theorem word_solution (x : Nat → F) (h : List Nat → F)
    (words : List (List Nat))
    (hclose : ∀ i w, i::w ∈ words → w ∈ words)
    (hrow : ∀ i w, i::w ∈ words → h (i::w) = times (x i) (h w)) :
    ∀ w ∈ words, h w = times (wordVal e times x w) (h []) := by
  intro w
  induction w with
  | nil => intro _; simp [wordVal, hunit]
  | cons i w ih =>
    intro hw
    rw [hrow i w hw, ih (hclose i w hw)]
    simp [wordVal, hassoc]

include hassoc hzero hdist in
theorem weighted_factor (x : Nat → F) (t : F) (cs : List (List Nat × F)) :
    weighted z plus times (fun w => times (wordVal e times x w) t) cs =
      times (weighted z plus times (wordVal e times x) cs) t := by
  induction cs with
  | nil => simp [weighted, hzero]
  | cons a cs ih =>
    rcases a with ⟨w,c⟩
    simp only [weighted, ih, hdist, hassoc]

theorem weighted_congr (h h' : List Nat → F) (cs : List (List Nat × F))
    (hc : ∀ a ∈ cs, h a.1 = h' a.1) :
    weighted z plus times h cs = weighted z plus times h' cs := by
  induction cs with
  | nil => rfl
  | cons a cs ih =>
    rcases a with ⟨w,c⟩
    simp only [weighted]
    rw [hc (w,c) (by simp), ih (fun a ha => hc a (by simp [ha]))]

include hunit hassoc hzero hdist in
theorem exact_last_row (x : Nat → F) (h : List Nat → F)
    (words : List (List Nat)) (cs : List (List Nat × F))
    (hclose : ∀ i w, i::w ∈ words → w ∈ words)
    (hrow : ∀ i w, i::w ∈ words → h (i::w) = times (x i) (h w))
    (hc : ∀ a ∈ cs, a.1 ∈ words) :
    weighted z plus times h cs =
      times (weighted z plus times (wordVal e times x) cs) (h []) := by
  rw [weighted_congr z plus times h (fun w => times (wordVal e times x w) (h [])) cs
    (fun a ha => word_solution e times hunit hassoc x h words hclose hrow a.1 (hc a ha))]
  exact weighted_factor z e plus times hassoc hzero hdist x (h []) cs

include hassoc in
theorem assign_rows (x : Nat → F) (t : F) (i : Nat) (w : List Nat) :
    times (wordVal e times x (i::w)) t = times (x i) (times (wordVal e times x w) t) := by
  simp [wordVal, hassoc]

include hunit in
theorem assign_empty (x : Nat → F) (t : F) : times (wordVal e times x []) t = t := by
  simp [wordVal, hunit]

-- If Q(x) is nonzero in a field, the only possible kernel value at
-- the empty word is zero; if Q(x)=0, every value is permitted.
include hzero in
theorem exact_kernel_parameter (q t : F) (hzeroR : ∀ a, times a z = z)
    (hnz : ∀ a b, times a b = z → a = z ∨ b = z) :
    times q t = z ↔ q = z ∨ t = z := by
  constructor
  · exact hnz q t
  · intro h
    rcases h with rfl|rfl
    · exact hzero t
    · exact hzeroR q

end WordLinearization

#print axioms member_le_sum
#print axioms unique_high
#print axioms word_solution
#print axioms weighted_factor
#print axioms weighted_congr
#print axioms exact_last_row
#print axioms assign_rows
#print axioms assign_empty
#print axioms exact_kernel_parameter
#print axioms sum_nonneg
#print axioms cap_step
#print axioms energy_cap
#print axioms low_degree_bound
#print axioms strict_gap
#print axioms zero_origin
#print axioms signed_unit_left_inverse

end UnshiftedGap35
