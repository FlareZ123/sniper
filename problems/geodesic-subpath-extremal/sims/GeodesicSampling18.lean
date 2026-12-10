import Std

namespace GeodesicSampling18

-- Arithmetic core of inverse-survival weighted row deletion.
-- Each path record stores (number of rows, before weight, after weight).
-- Graph incidence/shortest-path retention is proved analytically.
def sumN : List Nat → Nat
  | [] => 0
  | a :: as => a + sumN as

def beforeSum : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.2.1 + beforeSum ps

def survivalSum (q : Nat) : List (Nat × Nat × Nat) → Nat
  | [] => 0
  | p :: ps => (q - p.1) * p.2.2 + survivalSum q ps

theorem survival_weight_identity (q : Nat) (paths : List (Nat × Nat × Nat))
    (h : ∀ p ∈ paths, (q - p.1) * p.2.2 = q * p.2.1) :
    survivalSum q paths = q * beforeSum paths := by
  induction paths with
  | nil => simp [survivalSum, beforeSum]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ z ∈ ps, (q - z.1) * z.2.2 = q * z.2.1 := by
      intro z hz
      exact h z (by simp [hz])
    simp [survivalSum, beforeSum, hp, ih ht, Nat.mul_add]

theorem sumN_cap (scores : List Nat) (m : Nat)
    (h : ∀ z ∈ scores, z ≤ m) : sumN scores ≤ scores.length * m := by
  induction scores with
  | nil => simp [sumN]
  | cons a as ih =>
    have ha := h a (by simp)
    have ht : ∀ z ∈ as, z ≤ m := by
      intro z hz
      exact h z (by simp [hz])
    have hb := ih ht
    simp only [sumN, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem some_score_ge (q v : Nat) (scores : List Nat)
    (hq : 0 < q) (hl : scores.length = q) (hs : q * v ≤ sumN scores) :
    ∃ z ∈ scores, v ≤ z := by
  classical
  by_cases hn : ∃ z, z ∈ scores ∧ v ≤ z
  · exact hn
  exfalso
  have hall : ∀ z ∈ scores, z < v := by
    intro z hz
    by_cases h : v ≤ z
    · exact False.elim (hn ⟨z, hz, h⟩)
    · omega
  have hv : 0 < v := by
    cases scores with
    | nil => simp at hl; omega
    | cons a as => have hh := hall a (by simp); omega
  have hb : ∀ z ∈ scores, z ≤ v-1 := by
    intro z hz
    have hh := hall z hz
    omega
  have hc := sumN_cap scores (v-1) hb
  rw [hl] at hc
  have ht : q * (v-1) < q * v := Nat.mul_lt_mul_of_pos_left (by omega) hq
  omega

theorem weighted_row_chain_step (q : Nat) (paths : List (Nat × Nat × Nat))
    (scores : List Nat) (hq : 0 < q) (hl : scores.length = q)
    (hcoeff : ∀ p ∈ paths, (q - p.1) * p.2.2 = q * p.2.1)
    (hretained : survivalSum q paths ≤ sumN scores) :
    ∃ z ∈ scores, beforeSum paths ≤ z := by
  apply some_score_ge q (beforeSum paths) scores hq hl
  rw [← survival_weight_identity q paths hcoeff]
  exact hretained

-- Independent arithmetic implementation of the high-half-square-diameter
-- exclusion. Width lists omit the unique root layer of width 1.
def target (n : Nat) : Nat :=
  if n % 3 == 0 then let k := (n-6)/3; (121*3^k+66*k-9)/4
  else if n % 3 == 1 then let k := (n-10)/3; (529*3^k+66*k+31)/4
  else let k := (n-8)/3; (253*3^k+66*k+11)/4

def balanced (k m : Nat) : Nat :=
  if m < k then 0 else (m/k)^(k-m%k) * (m/k+1)^(m%k)

def compositions : Nat → Nat → List (List Nat)
  | rem, 0 => if rem == 0 then [[]] else []
  | rem, k+1 => (List.range (rem-k)).flatMap fun i =>
      (compositions (rem-(i+1)) k).map fun ws => (i+1)::ws

def product (xs : List Nat) : Nat := xs.foldl (· * ·) 1

def widthCap (s : Nat) (w : List Nat) : Nat :=
  let d := w.length
  let b := s - (d-1)
  let one := 1+b+b*(b-1)/2
  let endpoints := sumN ((List.range d).map fun a =>
    let j := a+1
    product (w.take j) * balanced (j+2) (s-(d-j-1)+2))
  let inside := sumN ((List.range d).map fun a =>
    let i := a+1
    sumN ((List.range (d-i+1)).map fun b =>
      let j := i+b
      let cnt := product ((w.take i).map fun x => x*(x-1)) * product ((w.drop i).take (j-i))
      (if i == j then cnt/2 else cnt) * balanced (i+j+2) (s-(d-j-1)+2)))
  one + endpoints + inside

def highOK (n : Nat) : Bool :=
  (List.range (n/2)).all fun x =>
    let r := x+1
    let s := n-r
    (List.range (r-9)).all fun y =>
      let d := y+9
      (compositions (r-1) d).all fun w => widthCap s w < target n - target (n-1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high20 : highOK 20 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high21 : highOK 21 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high22 : highOK 22 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high23 : highOK 23 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high24 : highOK 24 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high25 : highOK 25 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high26 : highOK 26 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high27 : highOK 27 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high28 : highOK 28 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high29 : highOK 29 = true := by native_decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem high30 : highOK 30 = true := by native_decide

#print axioms survival_weight_identity
#print axioms sumN_cap
#print axioms some_score_ge
#print axioms weighted_row_chain_step
#print axioms high20
#print axioms high21
#print axioms high22
#print axioms high23
#print axioms high24
#print axioms high25
#print axioms high26
#print axioms high27
#print axioms high28
#print axioms high29
#print axioms high30

end GeodesicSampling18
