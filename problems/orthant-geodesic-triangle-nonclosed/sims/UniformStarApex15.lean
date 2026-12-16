import Std
set_option maxHeartbeats 1200000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace UniformStarApex15

abbrev B := Fin 3
abbrev X := B → B × Rat

def pt (j k : B) (r : Rat) : B × Rat := if r = 0 then (j, 0) else (k,r)

def combine (j : B) (p q : B × Rat) : B × Rat :=
  if p.1 = q.1 then pt j p.1 (p.2+q.2)
  else if q.2 ≤ p.2 then pt j p.1 (p.2-q.2) else pt j q.1 (q.2-p.2)

def add (p q : X) : X := fun j => combine j (p j) (q j)
def scale (s : Rat) (p : X) : X := fun j => pt j (p j).1 (s*(p j).2)
def anchor (t : Rat) (i : B) : X := fun j => (i, if j=i then t else 1)
def axis (i : B) (r : Rat) : X := fun j => (j, if j=i then r else 0)
def edge (i j : B) (r : Rat) : X := fun k => if k=i then pt k i r else if k=j then (i,1) else (k,0)
def zero : X := fun j => (j,0)

inductive Cone (t : Rat) : X → Prop
  | gen (i : B) : Cone t (anchor t i)
  | mul (s : Rat) (hs : 0 < s) {p : X} : Cone t p → Cone t (scale s p)
  | sum {p q : X} : Cone t p → Cone t q → Cone t (add p q)

theorem pair_axis_sum (t : Rat) (ht : 1 < t) (i j : B) (h : i ≠ j) :
  add (anchor t i) (anchor t j) = add (axis i (t-1)) (axis j (t-1)) := by
  funext k
  by_cases hi : k=i <;> by_cases hj : k=j <;>
    simp [add,anchor,axis,combine,pt,hi,hj,h,Ne.symm h] <;> grind

theorem axis_build (t : Rat) (ht : 1 < t) (i j k : B)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
  add (add (add (anchor t i) (anchor t j)) (add (anchor t i) (anchor t k)))
      (scale (t-1) (anchor t i)) = axis i ((t-1)*(t+2)) := by
  have all : ∀ l : B, l=i ∨ l=j ∨ l=k := by
    intro l
    revert l i j k
    decide +kernel
  rw [pair_axis_sum t ht i j hij, pair_axis_sum t ht i k hik]
  have h1 : t-1 ≠ 0 := by grind
  have h2 : (t-1)*t ≠ 0 := by have := Rat.mul_pos (show 0<t-1 by grind) (show 0<t by grind); grind
  have h3 : t-1+t-1 ≠ 0 := by grind
  have h4 : t-1+(t-1) ≠ 0 := by grind
  have h5 : (t-1)*(t+2) ≠ 0 := by have := Rat.mul_pos (show 0<t-1 by grind) (show 0<t+2 by grind); grind
  funext l
  rcases all l with rfl|rfl|rfl <;>
    simp [add,anchor,axis,combine,scale,pt,hij,hik,hjk,Ne.symm hij,Ne.symm hik,Ne.symm hjk,h1,h2,h3,h4,h5] <;> grind

-- Avoid relying on a choice of two auxiliary indices in the proof of axis generation.
theorem axis_rescale (i : B) (a b : Rat) (ha : 0 < a) (hb : 0 < b) :
    scale (b/a) (axis i a) = axis i b := by
  have h : b/a*a=b := by grind
  funext j
  by_cases he : j=i <;> simp [scale,axis,pt,he,h, Rat.ne_of_gt hb]

theorem axis_cone (t : Rat) (ht : 1 < t) (i : B) (r : Rat) (hr : 0 < r) : Cone t (axis i r) := by
  have ex : ∀ i : B, ∃ j k : B, i ≠ j ∧ i ≠ k ∧ j ≠ k := by decide +kernel
  obtain ⟨j,k,hij,hik,hjk⟩ := ex i
  have hpos : 0 < (t-1)*(t+2) := Rat.mul_pos (by grind) (by grind)
  have h := Cone.sum (Cone.sum (Cone.sum (.gen (t:=t) i) (.gen j)) (Cone.sum (.gen i) (.gen k)))
    (Cone.mul (t-1) (by grind) (.gen i))
  rw [axis_build t ht i j k hij hik hjk] at h
  have h2 := Cone.mul (r/((t-1)*(t+2))) ((Rat.lt_div_iff hpos).2 (by simpa using hr)) h
  rwa [axis_rescale i _ r hpos hr] at h2

theorem edge_start (t : Rat) (ht : 1 < t) (i j k : B)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    add (anchor t i) (axis k 1) = edge i j t := by
  have all : ∀ l : B, l=i ∨ l=j ∨ l=k := by
    intro l
    revert l i j k
    decide +kernel
  funext l
  rcases all l with rfl|rfl|rfl <;>
    simp [add,anchor,axis,edge,combine,pt,hij,hik,hjk,Ne.symm hij,Ne.symm hik,Ne.symm hjk] <;> grind

def Edges (t r : Rat) : Prop := ∀ i j : B, i ≠ j → Cone t (edge i j r)

theorem edges_start (t : Rat) (ht : 1 < t) : Edges t t := by
  intro i j hij
  have ex : ∀ i j : B, i ≠ j → ∃ k : B, i ≠ k ∧ j ≠ k := by decide +kernel
  obtain ⟨k,hik,hjk⟩ := ex i j hij
  rw [← edge_start t ht i j k hij hik hjk]
  exact Cone.sum (.gen i) (axis_cone t ht k 1 (by decide))

theorem edge_step (t r : Rat) (ht : 1 < t) (hr : 1 < r) (i j k : B)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    add (anchor t j) (scale (1/r) (edge i j r)) = edge j k (t-1/r) := by
  have hp : 0 < 1/r := (Rat.lt_div_iff (show 0<r by grind)).2 (by simp; decide)
  have he : (1/r)*r=1 := by grind
  have hlt : 1/r < 1 := (Rat.div_lt_iff (show 0<r by grind)).2 (by simpa using hr)
  have hd : 0 < t-1/r := by grind
  have all : ∀ l : B, l=i ∨ l=j ∨ l=k := by
    intro l
    revert l i j k
    decide +kernel
  funext l
  rcases all l with rfl|rfl|rfl <;>
    simp [add,anchor,edge,combine,scale,pt,hij,hik,hjk,Ne.symm hij,Ne.symm hik,Ne.symm hjk,he] <;> grind

theorem edges_step (t r : Rat) (ht : 1 < t) (hr : 1 < r) (h : Edges t r) : Edges t (t-1/r) := by
  intro j k hjk
  have ex : ∀ j k : B, j ≠ k → ∃ i : B, i ≠ j ∧ i ≠ k := by decide +kernel
  obtain ⟨i,hij,hik⟩ := ex j k hjk
  rw [← edge_step t r ht hr i j k hij hik hjk]
  exact Cone.sum (.gen j) (Cone.mul _ ((Rat.lt_div_iff (show 0<r by grind)).2 (by simp; decide)) (h i j hij))

theorem reverse_edges (r : Rat) (hr : 0 < r) (hle : r ≤ 1) :
    add (edge 0 1 r) (edge 1 0 r) = fun j => if j=0 then pt j 1 (1-r) else if j=1 then pt j 0 (1-r) else (j,0) := by
  funext j
  have hj : j=0 ∨ j=1 ∨ j=2 := by revert j; decide +kernel
  rcases hj with rfl|rfl|rfl <;> simp [add,edge,combine,pt] <;> grind

theorem finish_zero (r : Rat) (hr : 0 < r) (hlt : r < 1) :
    add (add (add (edge 0 1 r) (edge 1 0 r)) (axis 0 (1-r))) (axis 1 (1-r)) = zero := by
  rw [reverse_edges r hr (by grind)]
  funext j
  have hj : j=0 ∨ j=1 ∨ j=2 := by revert j; decide +kernel
  rcases hj with rfl|rfl|rfl <;> simp [add,axis,combine,pt,zero] <;> grind

theorem edges_finish (t r : Rat) (ht : 1 < t) (hr : 0 < r) (hle : r ≤ 1) (h : Edges t r) : Cone t zero := by
  have h0 := Cone.sum (h 0 1 (by decide)) (h 1 0 (by decide))
  by_cases e : r=1
  · subst r
    have hz : add (edge 0 1 1) (edge 1 0 1) = zero := by funext j; revert j; decide +kernel
    rwa [hz] at h0
  · have hlt : r<1 := by grind
    have hh := Cone.sum (Cone.sum h0 (axis_cone t ht 0 (1-r) (by grind))) (axis_cone t ht 1 (1-r) (by grind))
    rwa [finish_zero r hr hlt] at hh

-- Positive ratio decrement; the exact geometric construction is independent of
-- the quantitative bound used to prove that it terminates.
theorem ratio_decrement (t r : Rat) (hr : 1 < r) : t-1/r ≤ r-(2-t) := by
  have hsq : 0 ≤ (r-1)*(r-1) := Rat.mul_nonneg (by grind) (by grind)
  have hp : 0 < r := by grind
  have hd : (1/r)*r=1 := by grind
  have h : 0 ≤ (r-2+1/r)*r := by grind
  by_cases hn : t-1/r ≤ r-(2-t)
  · exact hn
  · have hh : r-2+1/r < 0 := by grind
    have hm := (Rat.mul_neg_iff_of_pos_right hp).2 hh
    grind

theorem bounded_finish (t : Rat) (ht : 1 < t) (ht2 : t < 2) (n : Nat) (r : Rat)
    (hr : 0 < r) (h : Edges t r) (bound : r ≤ 1+(n:Rat)*(2-t)) : Cone t zero := by
  induction n generalizing r with
  | zero => exact edges_finish t r ht hr (by grind) h
  | succ n ih =>
    by_cases hle : r ≤ 1
    · exact edges_finish t r ht hr hle h
    · have hgt : 1 < r := by grind
      have hp : 0 < t-1/r := by
        have hlt : 1/r < 1 := (Rat.div_lt_iff (show 0<r by grind)).2 (by simpa using hgt)
        grind
      apply ih (t-1/r) hp (edges_step t r ht hgt h)
      have hd := ratio_decrement t r hgt
      have hn : ((n+1:Nat):Rat)=(n:Rat)+1 := by simp
      rw [hn] at bound
      grind

theorem finite_apex_of_bound (t : Rat) (ht : 1 < t) (ht2 : t < 2) (n : Nat)
    (bound : t ≤ 1+(n:Rat)*(2-t)) : Cone t zero :=
  bounded_finish t ht ht2 n t (by grind) (edges_start t ht) bound

theorem finite_apex_large (t : Rat) (ht : 1 < t) (ht2 : t < 2) : Cone t zero := by
  let q := (t-1)/(2-t)
  let n := q.ceil.toNat
  have hpos : 0 < 2-t := by grind
  have hq : 0 ≤ q := by
    have h : 0 < (t-1)/(2-t) := (Rat.lt_div_iff hpos).2 (by grind)
    exact Rat.le_of_lt h
  have hceil : q ≤ (q.ceil : Rat) := Rat.le_ceil
  have hceil0 : 0 ≤ q.ceil := Rat.intCast_le_intCast.mp (show ((0:Int):Rat) ≤ (q.ceil:Rat) from Rat.le_trans hq hceil)
  have hn : (n : Int) = q.ceil := Int.toNat_of_nonneg hceil0
  have hn' : (n : Rat) = (q.ceil : Rat) := by rw [← hn]; rfl
  have hmul := Rat.mul_le_mul_of_nonneg_right hceil (Rat.le_of_lt hpos)
  have he : q*(2-t)=t-1 := Rat.div_mul_cancel (Rat.ne_of_gt hpos)
  rw [he, ← hn'] at hmul
  apply finite_apex_of_bound t ht ht2 n
  grind

-- The small-ratio regime has a fixed depth-three construction with two
-- cyclically permuted equal-radius points in opposite branches.
def smallWeight (t : Rat) : Rat := (1-t)/(1+t)
def smallPoint (t : Rat) (i j k : B) : X :=
  add (add (anchor t i) (anchor t j)) (scale (smallWeight t) (anchor t k))
def smallExplicit (t : Rat) (i j k : B) : X := fun l =>
  (if l=i then j else if l=j then i else k, smallWeight t*t)

theorem small_formula (t : Rat) (ht0 : 0<t) (ht1 : t<1) (i j k : B)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    smallPoint t i j k = smallExplicit t i j k := by
  have wpos : 0<smallWeight t := (Rat.lt_div_iff (show 0<1+t by grind)).2 (by grind)
  have hw : smallWeight t*(1+t)=1-t := Rat.div_mul_cancel (by grind)
  have hprod : 0<smallWeight t*t := Rat.mul_pos wpos ht0
  have h1 : smallWeight t<1-t := by grind
  have h2 : smallWeight t*t ≠ 0 := Rat.ne_of_gt hprod
  have h3 : smallWeight t ≠ 0 := Rat.ne_of_gt wpos
  have h4 : 1-t ≠ 0 := by grind
  have h5 : 1-t-smallWeight t ≠ 0 := by grind
  have h6 : ¬1 ≤ t := by grind
  have h7 : t ≤ 1 := by grind
  have h8 : ¬1-t ≤ 0 := by grind
  have h9 : ¬smallWeight t ≤ 0 := by grind
  have all : ∀ l : B, l=i ∨ l=j ∨ l=k := by
    intro l
    revert l i j k
    decide +kernel
  funext l
  rcases all l with rfl|rfl|rfl <;>
    simp [smallPoint,smallExplicit,add,scale,anchor,combine,pt,hij,hik,hjk,Ne.symm hij,Ne.symm hik,Ne.symm hjk,h2,h3,h4,h5,h6,h7,h8,h9] <;> grind

theorem finite_apex_small (t : Rat) (ht0 : 0<t) (ht1 : t<1) : Cone t zero := by
  have wpos : 0<smallWeight t := (Rat.lt_div_iff (show 0<1+t by grind)).2 (by grind)
  have h0 : Cone t (smallPoint t 0 1 2) := Cone.sum (Cone.sum (.gen 0) (.gen 1)) (Cone.mul _ wpos (.gen 2))
  have h1 : Cone t (smallPoint t 1 2 0) := Cone.sum (Cone.sum (.gen 1) (.gen 2)) (Cone.mul _ wpos (.gen 0))
  rw [small_formula t ht0 ht1 0 1 2 (by decide) (by decide) (by decide)] at h0
  rw [small_formula t ht0 ht1 1 2 0 (by decide) (by decide) (by decide)] at h1
  have h := Cone.sum h0 h1
  have hz : add (smallExplicit t 0 1 2) (smallExplicit t 1 2 0) = zero := by
    funext l
    have hl : l=0 ∨ l=1 ∨ l=2 := by revert l; decide +kernel
    rcases hl with rfl|rfl|rfl <;> simp [smallExplicit,add,combine,pt,zero] <;> grind
  rwa [hz] at h

theorem finite_apex (t : Rat) (ht0 : 0<t) (ht2 : t<2) : Cone t zero := by
  by_cases h : t<1
  · exact finite_apex_small t ht0 h
  by_cases h1 : t=1
  · subst t
    have hz : add (anchor 1 0) (anchor 1 1) = zero := by funext l; revert l; decide +kernel
    rw [← hz]
    exact Cone.sum (.gen 0) (.gen 1)
  exact finite_apex_large t (by grind) ht2

#print axioms axis_build
#print axioms axis_cone
#print axioms edges_start
#print axioms edge_step
#print axioms edges_step
#print axioms edges_finish
#print axioms ratio_decrement
#print axioms finite_apex_of_bound
#print axioms finite_apex_large
#print axioms small_formula
#print axioms finite_apex_small
#print axioms finite_apex
end UniformStarApex15
