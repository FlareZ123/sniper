import Std

namespace GeodesicWidthDirector

-- Product of paired factors on first i widths, single factors on next j.
def arm (i j : Nat) (w : List Nat) : Nat :=
  match w with
  | [] => 1
  | a :: as => match i,j with
    | i+1,j => a*(a-1)*arm i j as
    | 0,j+1 => a*arm 0 j as
    | 0,0 => 1

theorem pair_mono {a b : Nat} (h : a ≤ b) : a*(a-1) ≤ b*(b-1) :=
  Nat.mul_le_mul h (Nat.sub_le_sub_right h 1)

theorem swap_head (i j a b : Nat) (w : List Nat) (h : a ≤ b) :
    arm i j (a::b::w) ≤ arm i j (b::a::w) := by
  cases i with
  | zero =>
    cases j with
    | zero => simp [arm]
    | succ j =>
      cases j with
      | zero => simpa [arm] using h
      | succ j => simp [arm, Nat.mul_left_comm]
  | succ i =>
    cases i with
    | succ i => simp [arm, Nat.mul_left_comm, Nat.mul_comm, Nat.mul_assoc]
    | zero =>
      cases j with
      | zero => simpa [arm] using pair_mono h
      | succ j =>
        simp only [arm]
        have ht := Nat.mul_le_mul_left (a*b) (Nat.sub_le_sub_right h 1)
        have hh := Nat.mul_le_mul_right (arm 0 j w) ht
        simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh

theorem cons_mono (i j a : Nat) (w v : List Nat)
    (h : ∀ i j, arm i j w ≤ arm i j v) : arm i j (a::w) ≤ arm i j (a::v) := by
  cases i with
  | succ i => exact Nat.mul_le_mul_left _ (h i j)
  | zero =>
    cases j with
    | zero => simp [arm]
    | succ j => exact Nat.mul_le_mul_left _ (h 0 j)

def insertDown (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b::w => if b ≤ a then a::b::w else b::insertDown a w

def sortDown : List Nat → List Nat
  | [] => []
  | a::w => insertDown a (sortDown w)

theorem insert_arm (a : Nat) (w : List Nat) :
    ∀ i j, arm i j (a::w) ≤ arm i j (insertDown a w) := by
  induction w with
  | nil => simp [insertDown]
  | cons b w ih =>
    intro i j
    by_cases h : b ≤ a
    · simp [insertDown,h]
    · simp only [insertDown, ite_eq_right h]
      exact Nat.le_trans (swap_head i j a b w (by omega)) (cons_mono i j b _ _ ih)

theorem sort_arm (w : List Nat) : ∀ i j, arm i j w ≤ arm i j (sortDown w) := by
  induction w with
  | nil => simp [sortDown]
  | cons a w ih =>
    intro i j
    exact Nat.le_trans (cons_mono i j a _ _ ih) (insert_arm a (sortDown w) i j)

theorem insert_perm (a : Nat) (w : List Nat) : (a::w).Perm (insertDown a w) := by
  induction w with
  | nil => simp [insertDown]
  | cons b w ih =>
    by_cases h : b ≤ a
    · simp [insertDown,h]
    · simp only [insertDown, ite_eq_right h]
      exact (List.Perm.swap b a w).trans (List.Perm.cons b ih)

theorem sort_perm (w : List Nat) : w.Perm (sortDown w) := by
  induction w with
  | nil => simp [sortDown]
  | cons a w ih => exact (List.Perm.cons a ih).trans (insert_perm a (sortDown w))

theorem perm_sum {w v : List Nat} (h : w.Perm v) : w.sum = v.sum := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [ih]
  | swap a b w => simp [Nat.add_left_comm]
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem insert_sorted (a : Nat) (w : List Nat) (h : w.Pairwise (fun a b => b ≤ a)) :
    (insertDown a w).Pairwise (fun a b => b ≤ a) := by
  induction w with
  | nil => simp [insertDown]
  | cons b w ih =>
    obtain ⟨hb, hw⟩ := List.pairwise_cons.mp h
    by_cases hab : b ≤ a
    · simp only [insertDown, ite_eq_left hab, List.pairwise_cons]
      exact ⟨fun x hx => by
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hab
        · exact Nat.le_trans (hb x hx) hab, hb, hw⟩
    · simp only [insertDown, ite_eq_right hab, List.pairwise_cons]
      refine ⟨?_,ih hw⟩
      intro x hx
      have hx' := (insert_perm a w).mem_iff.mpr hx
      rcases List.mem_cons.mp hx' with rfl | hx'
      · omega
      · exact hb x hx'

theorem sort_sorted (w : List Nat) : (sortDown w).Pairwise (fun a b => b ≤ a) := by
  induction w with
  | nil => simp [sortDown]
  | cons a w ih => exact insert_sorted a _ ih

-- All positive, nonincreasing length-k lists of sum n with entries <= cap.
def parts : Nat → Nat → Nat → List (List Nat)
  | n,0,_ => if n == 0 then [[]] else []
  | n,k+1,cap => if cap*(k+1) < n then [] else (List.range (min cap (n-k))).flatMap fun a =>
      (parts (n-(a+1)) k (a+1)).map fun w => (a+1)::w

theorem length_le_sum (w : List Nat) (h : ∀ a ∈ w, 0 < a) : w.length ≤ w.sum := by
  induction w with
  | nil => simp
  | cons a w ih =>
    have ha := h a (by simp)
    have hw := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons, List.sum_cons]
    omega

theorem sum_le_cap (w : List Nat) (cap : Nat) (h : ∀ a ∈ w, a ≤ cap) : w.sum ≤ cap*w.length := by
  induction w with
  | nil => simp
  | cons a w ih =>
    have ha := h a (by simp)
    have hw := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_one]
    omega

theorem mem_parts (w : List Nat) (cap : Nat)
    (hp : ∀ a ∈ w, 0 < a) (hc : ∀ a ∈ w, a ≤ cap)
    (hs : w.Pairwise (fun a b => b ≤ a)) : w ∈ parts w.sum w.length cap := by
  induction w generalizing cap with
  | nil => simp [parts]
  | cons a w ih =>
    have ha := hp a (by simp)
    have hac := hc a (by simp)
    have hwp : ∀ b ∈ w, 0 < b := fun b hb => hp b (by simp [hb])
    obtain ⟨hwc,hws⟩ := List.pairwise_cons.mp hs
    have hl := length_le_sum w hwp
    have hcap : ¬ cap*(w.length+1) < a+w.sum := by
      have hh := sum_le_cap (a::w) cap hc
      simpa using Nat.not_lt_of_ge hh
    have htail := ih a hwp hwc hws
    simp only [List.sum_cons, List.length_cons, parts, ite_eq_right hcap, List.mem_flatMap, List.mem_range, List.mem_map]
    refine ⟨a-1, ?_, w, ?_, ?_⟩
    · omega
    · have h₁ : a-1+1 = a := by omega
      rw [h₁, Nat.add_sub_cancel_left]
      exact htail
    · have h₁ : a-1+1 = a := by omega
      rw [h₁]

-- The exact width bound of A18 §6, written in terms of arm.
def balanced (k m : Nat) : Nat :=
  if m < k then 0 else (m/k)^(k-m%k) * (m/k+1)^(m%k)
def target (n : Nat) : Nat :=
  if n % 3 == 0 then let k := (n-6)/3; (121*3^k+66*k-9)/4
  else if n % 3 == 1 then let k := (n-10)/3; (529*3^k+66*k+31)/4
  else let k := (n-8)/3; (253*3^k+66*k+11)/4

def capAt (s d : Nat) (w : List Nat) : Nat :=
  let b := s-(d-1)
  let one := 1+b+b*(b-1)/2
  let endpoints := ((List.range d).map fun a =>
    let j := a+1
    arm 0 j w * balanced (j+2) (s-(d-j-1)+2)).sum
  let inside := ((List.range d).map fun a =>
    let i := a+1
    ((List.range (d-i+1)).map fun b =>
      let j := i+b
      (arm i (j-i) w / (if i == j then 2 else 1)) * balanced (i+j+2) (s-(d-j-1)+2)).sum).sum
  one + endpoints + inside

theorem sum_mono (l : List Nat) (f g : Nat → Nat) (h : ∀ a, f a ≤ g a) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add (h a) ih

theorem sort_cap (s d : Nat) (w : List Nat) : capAt s d w ≤ capAt s d (sortDown w) := by
  unfold capAt
  apply Nat.add_le_add
  · apply Nat.add_le_add_left
    apply sum_mono
    intro a
    exact Nat.mul_le_mul_right _ (sort_arm w 0 (a+1))
  · apply sum_mono
    intro a
    apply sum_mono
    intro b
    apply Nat.mul_le_mul_right
    exact Nat.div_le_div_right (sort_arm w (a+1) (a+1+b-(a+1)))

def highParts (n : Nat) : Bool :=
  (List.range (n/2)).all fun x =>
    let r := x+1
    let s := n-r
    (List.range (r-9)).all fun y =>
      let d := y+9
      (parts (r-1) d (r-1)).all fun w => capAt s d w < target n-target (n-1)

theorem highParts_sound (n r d : Nat) (w : List Nat)
    (hr : 0 < r) (hr₂ : r ≤ n/2) (hd₁ : 9 ≤ d) (hd₂ : d < r)
    (hl : w.length = d) (hs : w.sum = r-1) (hp : ∀ a ∈ w, 0 < a)
    (h : highParts n = true) : capAt (n-r) d w < target n-target (n-1) := by
  have p := sort_perm w
  have hl' : (sortDown w).length = d := p.length_eq.symm.trans hl
  have hs' : (sortDown w).sum = r-1 := (perm_sum p).symm.trans hs
  have hp' : ∀ a ∈ sortDown w, 0 < a := fun a ha => hp a (p.mem_iff.mpr ha)
  have cap_bound : ∀ l : List Nat, ∀ a ∈ l, a ≤ l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons b l ih =>
      intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · simp
      · have hb := ih a ha
        simp only [List.sum_cons]
        omega
  have hc' : ∀ a ∈ sortDown w, a ≤ r-1 := by
    intro a ha
    rw [← hs']
    exact cap_bound _ a ha
  have hm := mem_parts (sortDown w) (r-1) hp' hc' (sort_sorted w)
  rw [hl', hs'] at hm
  unfold highParts at h
  have h₁ := List.all_eq_true.mp h (r-1) (List.mem_range.mpr (by omega))
  have hrr : r-1+1 = r := by omega
  simp only [hrr] at h₁
  have h₂ := List.all_eq_true.mp h₁ (d-9) (List.mem_range.mpr (by omega))
  have hdd : d-9+9 = d := by omega
  simp only [hdd] at h₂
  have h₃ := List.all_eq_true.mp h₂ (sortDown w) hm
  have hb : capAt (n-r) d (sortDown w) < target n-target (n-1) := of_decide_eq_true h₃
  exact Nat.lt_of_le_of_lt (sort_cap _ _ _) hb

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option maxRecDepth 100000 in
theorem high20 : highParts 20 = true := by decide
set_option maxRecDepth 100000 in
theorem high21 : highParts 21 = true := by decide
set_option maxRecDepth 100000 in
theorem high22 : highParts 22 = true := by decide
set_option maxRecDepth 100000 in
theorem high23 : highParts 23 = true := by decide
set_option maxRecDepth 100000 in
theorem high24 : highParts 24 = true := by decide
set_option maxRecDepth 100000 in
theorem high25 : highParts 25 = true := by decide
set_option maxRecDepth 100000 in
theorem high26 : highParts 26 = true := by decide
set_option maxRecDepth 100000 in
theorem high27 : highParts 27 = true := by decide
set_option maxRecDepth 100000 in
theorem high28 : highParts 28 = true := by decide
set_option maxRecDepth 100000 in
theorem high29 : highParts 29 = true := by decide
set_option maxRecDepth 100000 in
theorem high30 : highParts 30 = true := by decide

theorem high_all (n : Nat) (h₁ : 20 ≤ n) (h₂ : n ≤ 30) : highParts n = true := by
  have h : n=20 ∨ n=21 ∨ n=22 ∨ n=23 ∨ n=24 ∨ n=25 ∨ n=26 ∨ n=27 ∨ n=28 ∨ n=29 ∨ n=30 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact high20
  · exact high21
  · exact high22
  · exact high23
  · exact high24
  · exact high25
  · exact high26
  · exact high27
  · exact high28
  · exact high29
  · exact high30

theorem literal_width_exclusion (n r d : Nat) (w : List Nat)
    (hn₁ : 20 ≤ n) (hn₂ : n ≤ 30) (hr : 0 < r) (hr₂ : r ≤ n/2)
    (hd₁ : 9 ≤ d) (hd₂ : d < r) (hl : w.length = d) (hs : w.sum = r-1)
    (hp : ∀ a ∈ w, 0 < a) : capAt (n-r) d w < target n-target (n-1) :=
  highParts_sound n r d w hr hr₂ hd₁ hd₂ hl hs hp (high_all n hn₁ hn₂)

#print axioms swap_head
#print axioms sort_arm
#print axioms mem_parts
#print axioms literal_width_exclusion
end GeodesicWidthDirector
