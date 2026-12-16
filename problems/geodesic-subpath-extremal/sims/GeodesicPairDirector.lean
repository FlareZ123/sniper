import Std

namespace GeodesicPairDirector

-- A two-arm geodesic contains induced matchings at each doubled-layer step.
def link {A : Type} (E : A -> A -> Prop) (p q : A × A) : Prop :=
  E p.1 q.1 ∧ E p.2 q.2 ∧ ¬ E p.1 q.2 ∧ ¬ E p.2 q.1

def samePair {A : Type} (p q : A × A) : Prop := p = q ∨ p = q.swap

theorem link_flip {A : Type} (E : A -> A -> Prop) (p q : A × A) :
    link E p q -> link E p.swap q.swap := by
  intro h; exact ⟨h.2.1,h.1,h.2.2.2,h.2.2.1⟩

theorem link_next_unique {A : Type} {E : A -> A -> Prop} {p q q' : A × A}
    (h : link E p q) (h' : link E p q') (hs : samePair q q') : q = q' := by
  rcases hs with he | he
  · exact he
  · have hh : E p.1 q.2 := by rw [he]; exact h'.1
    exact False.elim (h.2.2.1 hh)

def chain {A : Type} (E : A -> A -> Prop) : List (A × A) -> Prop
  | [] => True
  | [_] => True
  | p :: q :: rest => link E p q ∧ chain E (q::rest)

theorem chain_flip {A : Type} (E : A -> A -> Prop) (ps : List (A × A)) :
    chain E ps -> chain E (ps.map Prod.swap) := by
  induction ps with
  | nil => simp [chain]
  | cons p ps ih =>
    cases ps with
    | nil => simp [chain]
    | cons q qs =>
      intro h; exact ⟨link_flip E p q h.1, ih h.2⟩

inductive Pointwise {A : Type} (R : A -> A -> Prop) : List A -> List A -> Prop where
  | nil : Pointwise R [] []
  | cons : R x y -> Pointwise R xs ys -> Pointwise R (x::xs) (y::ys)

theorem chain_head_unique {A : Type} {E : A -> A -> Prop}
    (p : A × A) (xs ys : List (A × A))
    (h : chain E (p::xs)) (h' : chain E (p::ys))
    (hs : Pointwise samePair xs ys) : xs = ys := by
  induction hs generalizing p with
  | nil => rfl
  | cons hsame hs ih =>
    have he := link_next_unique h.1 h'.1 hsame
    subst he
    exact congrArg (List.cons _) (ih _ h.2 h'.2)

theorem samePair_swap_right {A : Type} {p q : A × A} (h : samePair p q) :
    samePair p q.swap := by
  rcases h with h | h
  · exact Or.inr (by simpa using h)
  · exact Or.inl h

theorem samePair_map_swap {A : Type} {xs ys : List (A × A)}
    (h : Pointwise samePair xs ys) : Pointwise samePair xs (ys.map Prod.swap) := by
  induction h with
  | nil => exact Pointwise.nil
  | cons h hs ih => exact Pointwise.cons (samePair_swap_right h) ih

-- For equal-length arms there is at most one unordered trace for each
-- sequence of unordered layer pairs (up to simultaneous orientation reversal).
theorem chain_unique_up_to_swap {A : Type} {E : A -> A -> Prop}
    (p q : A × A) (xs ys : List (A × A))
    (h : chain E (p::xs)) (h' : chain E (q::ys))
    (hp : samePair p q) (hs : Pointwise samePair xs ys) :
    p::xs = q::ys ∨ p::xs = (q::ys).map Prod.swap := by
  rcases hp with he | he
  · subst q; exact Or.inl (congrArg (List.cons p) (chain_head_unique p xs ys h h' hs))
  · have hf := chain_flip E (q::ys) h'
    have hh : chain E (p::ys.map Prod.swap) := by simpa [he] using hf
    exact Or.inr (by simp only [List.map_cons]; rw [← he, chain_head_unique p xs _ h hh (samePair_map_swap hs)])

-- For unequal-length arms orient the pairs from the farthest doubled layer
-- towards the root; the first single vertex of the longer arm fixes the head.
theorem anchored_pair_unique {A : Type} {E : A -> A -> Prop} {z : A} {p q : A × A}
    (h : E z p.1 ∧ ¬ E z p.2) (h' : E z q.1 ∧ ¬ E z q.2)
    (hs : samePair p q) : p = q := by
  rcases hs with he | he
  · exact he
  · have hh : E z p.2 := by rw [he]; exact h'.1
    exact False.elim (h.2 hh)

theorem anchored_chain_unique {A : Type} {E : A -> A -> Prop} {z : A}
    (p q : A × A) (xs ys : List (A × A))
    (h : chain E (p::xs)) (h' : chain E (q::ys))
    (hz : E z p.1 ∧ ¬ E z p.2) (hz' : E z q.1 ∧ ¬ E z q.2)
    (hp : samePair p q) (hs : Pointwise samePair xs ys) : p::xs = q::ys := by
  have he := anchored_pair_unique hz hz' hp
  subst q
  exact congrArg (List.cons p) (chain_head_unique p xs ys h h' hs)

#print axioms chain_unique_up_to_swap
#print axioms anchored_chain_unique

-- Ordered pairs product, divided by 2^i after multiplication. For a profile
-- of actual widths this equals the product of binomial(w_a,2) on i layers.
def arm (i j : Nat) (w : List Nat) : Nat :=
  match w with
  | [] => 1
  | a :: as => match i,j with
    | i+1,j => a*(a-1)*arm i j as
    | 0,j+1 => a*arm 0 j as
    | 0,0 => 1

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
      | zero => simpa [arm] using Nat.mul_le_mul h (Nat.sub_le_sub_right h 1)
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

def profiles : Nat → Nat → Nat → List (List Nat)
  | n,0,_ => if n == 0 then [[]] else []
  | n,k+1,cap => if cap*(k+1) < n then [] else (List.range (min cap (n-k))).flatMap fun a =>
      (profiles (n-(a+1)) k (a+1)).map fun w => (a+1)::w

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

theorem profiles_complete (w : List Nat) (cap : Nat)
    (hp : ∀ a ∈ w, 0 < a) (hc : ∀ a ∈ w, a ≤ cap)
    (hs : w.Pairwise (fun a b => b ≤ a)) : w ∈ profiles w.sum w.length cap := by
  induction w generalizing cap with
  | nil => simp [profiles]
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
    simp only [List.sum_cons, List.length_cons, profiles, ite_eq_right hcap, List.mem_flatMap, List.mem_range, List.mem_map]
    refine ⟨a-1, ?_, w, ?_, ?_⟩
    · omega
    · have h₁ : a-1+1 = a := by omega
      rw [h₁, Nat.add_sub_cancel_left]
      exact htail
    · have h₁ : a-1+1 = a := by omega
      rw [h₁]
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
    let j := a+1
    ((List.range (min j (d-j))).map fun b =>
      let i := b+1
      (arm i (j-i) w / 2^i) * balanced (i+j+2) (s-(d-j-1)+2)).sum).sum
  one + endpoints + inside

def threshold (n : Nat) : Nat :=
  if n ≤ 16 then 5 else if n ≤ 20 then 6 else if n ≤ 24 then 7
  else if n ≤ 28 then 8 else 9

def checkSplit (n r : Nat) : Bool :=
  (List.range (r-threshold n)).all fun y =>
    let d := y+threshold n
    (profiles (r-1) d (r-1)).all fun w => capAt (n-r) d w < target n-target (n-1)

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
    exact Nat.div_le_div_right (sort_arm w (b+1) (a+1-(b+1)))

theorem checkSplit_sound (n r d : Nat) (w : List Nat)
    (hr : 0 < r) (hd₁ : threshold n ≤ d) (hd₂ : d < r)
    (hl : w.length = d) (hs : w.sum = r-1) (hp : ∀ a ∈ w, 0 < a)
    (h : checkSplit n r = true) : capAt (n-r) d w < target n-target (n-1) := by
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
  have hm := profiles_complete (sortDown w) (r-1) hp' hc' (sort_sorted w)
  rw [hl', hs'] at hm
  unfold checkSplit at h
  have h₁ := List.all_eq_true.mp h (d-threshold n) (List.mem_range.mpr (by omega))
  have he : d-threshold n+threshold n = d := by omega
  simp only [he] at h₁
  exact Nat.lt_of_le_of_lt (sort_cap _ _ _) (of_decide_eq_true (List.all_eq_true.mp h₁ (sortDown w) hm))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def checkOrder (n : Nat) : Bool :=
  (List.range (n/2)).all fun a => checkSplit n (a+1)

theorem checkOrder_sound (n r : Nat) (hr : 0 < r) (hr' : r ≤ n/2)
    (h : checkOrder n = true) : checkSplit n r = true := by
  have hh := List.all_eq_true.mp h (r-1) (List.mem_range.mpr (by omega))
  have he : r-1+1=r := by omega
  simpa only [he] using hh

theorem check15 : checkOrder 15 = true := by decide
theorem check16 : checkOrder 16 = true := by decide
theorem check17 : checkOrder 17 = true := by decide
theorem check18 : checkOrder 18 = true := by decide
theorem check19 : checkOrder 19 = true := by decide
theorem check20 : checkOrder 20 = true := by decide
theorem check21 : checkOrder 21 = true := by decide
theorem check22 : checkOrder 22 = true := by decide
theorem check23 : checkOrder 23 = true := by decide
theorem check24 : checkOrder 24 = true := by decide
theorem check25 : checkOrder 25 = true := by decide
theorem check26 : checkOrder 26 = true := by decide
theorem check27 : checkOrder 27 = true := by decide
theorem check28 : checkOrder 28 = true := by decide
theorem check29 : checkOrder 29 = true := by decide
theorem check30 : checkOrder 30 = true := by decide

theorem checkAll (n : Nat) (h1 : 15 ≤ n) (h2 : n ≤ 30) : checkOrder n = true := by
  have h : n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 ∨ n=20 ∨ n=21 ∨ n=22 ∨ n=23 ∨ n=24 ∨ n=25 ∨ n=26 ∨ n=27 ∨ n=28 ∨ n=29 ∨ n=30 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact check15
  · exact check16
  · exact check17
  · exact check18
  · exact check19
  · exact check20
  · exact check21
  · exact check22
  · exact check23
  · exact check24
  · exact check25
  · exact check26
  · exact check27
  · exact check28
  · exact check29
  · exact check30

theorem literal_pair_exclusion (n r d : Nat) (w : List Nat)
    (h1 : 15 ≤ n) (h2 : n ≤ 30) (hr : 0 < r) (hr' : r ≤ n/2)
    (hd₁ : threshold n ≤ d) (hd₂ : d < r) (hl : w.length = d)
    (hs : w.sum = r-1) (hp : ∀ a ∈ w, 0 < a) :
    capAt (n-r) d w < target n-target (n-1) :=
  checkSplit_sound n r d w hr hd₁ hd₂ hl hs hp (checkOrder_sound n r hr hr' (checkAll n h1 h2))

#print axioms profiles_complete
#print axioms check15
#print axioms check30
#print axioms literal_pair_exclusion
end GeodesicPairDirector
