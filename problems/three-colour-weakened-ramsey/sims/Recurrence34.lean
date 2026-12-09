import Std

namespace AntiRamseyRecurrence34
abbrev Col := Fin 3
abbrev Colouring := Nat → Nat → Col
abbrev Threshold := Col → Nat

def validOn (f : Colouring) (V : List Nat) (t : Threshold) : Prop :=
  ∀ c : Col, ∀ S : List Nat, S.Nodup → (∀ x ∈ S, x ∈ V) →
    S.length = t c → ¬ S.Pairwise (fun a b => f a b ≠ c)

def Symmetric (f : Colouring) : Prop := ∀ a b, f a b = f b a

def Bound (t : Threshold) (N : Nat) : Prop :=
  ∀ f : Colouring, Symmetric f → ∀ V : List Nat, V.Nodup → validOn f V t → V.length ≤ N

def lower (t : Threshold) (c : Col) : Threshold := fun j =>
  if j = c then t j - 1 else t j

def nonN (f : Colouring) (v : Nat) (c : Col) (W : List Nat) : List Nat :=
  W.filter fun x => decide (f v x ≠ c)

theorem nonN_valid (f : Colouring) (v : Nat) (W : List Nat) (t : Threshold)
    (hv : v ∉ W) (ht : ∀ c, 0 < t c) (h : validOn f (v::W) t) (c : Col) :
    validOn f (nonN f v c W) (lower t c) := by
  intro j S hn hs hl hp
  have hw : ∀ x ∈ S, x ∈ W ∧ f v x ≠ c := by
    intro x hx
    have hh := hs x hx
    simpa [nonN,List.mem_filter] using hh
  by_cases hj : j = c
  · subst j
    apply h c (v::S)
    · exact List.nodup_cons.mpr ⟨fun hm => hv (hw v hm).1,hn⟩
    · intro x hx
      simp only [List.mem_cons] at hx ⊢
      rcases hx with rfl | hx
      · exact Or.inl rfl
      · exact Or.inr (hw x hx).1
    · simp [lower] at hl
      simp
      have hh := ht c
      omega
    · exact List.pairwise_cons.mpr ⟨fun x hx => (hw x hx).2,hp⟩
  · apply h j S hn (fun x hx => by simp [(hw x hx).1])
    · simpa [lower,hj] using hl
    · exact hp

theorem col_cases (c : Col) : c = 0 ∨ c = 1 ∨ c = 2 := by
  have h := c.isLt
  have hh : c.val = 0 ∨ c.val = 1 ∨ c.val = 2 := by omega
  rcases hh with h0 | h1 | h2
  · exact Or.inl (Fin.ext h0)
  · exact Or.inr (Or.inl (Fin.ext h1))
  · exact Or.inr (Or.inr (Fin.ext h2))

theorem nonN_length_sum (f : Colouring) (v : Nat) (W : List Nat) :
    (nonN f v 0 W).length + (nonN f v 1 W).length + (nonN f v 2 W).length = 2*W.length := by
  induction W with
  | nil => rfl
  | cons x W ih =>
    rcases col_cases (f v x) with h | h | h <;>
      simp [nonN, h] at ih ⊢ <;> omega

theorem recur_non (t : Threshold) (a b c : Nat) (ht : ∀ i, 0 < t i)
    (h0 : Bound (lower t 0) a) (h1 : Bound (lower t 1) b)
    (h2 : Bound (lower t 2) c) : Bound t ((a+b+c)/2+1) := by
  intro f hf V hn hg
  cases V with
  | nil => simp
  | cons v W =>
    rw [List.nodup_cons] at hn
    have b0 := h0 f hf (nonN f v 0 W) (hn.2.filter _) (nonN_valid f v W t hn.1 ht hg 0)
    have b1 := h1 f hf (nonN f v 1 W) (hn.2.filter _) (nonN_valid f v W t hn.1 ht hg 1)
    have b2 := h2 f hf (nonN f v 2 W) (hn.2.filter _) (nonN_valid f v W t hn.1 ht hg 2)
    have sum := nonN_length_sum f v W
    simp
    omega

def triple (a b c : Nat) : Threshold := fun i => if i=0 then a else if i=1 then b else c

theorem triple_pos (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    ∀ i, 0 < triple a b c i := by
  intro i
  rcases col_cases i with h | h | h <;> subst i <;> simp [triple,ha,hb,hc]

theorem lower0 (a b c : Nat) : lower (triple a b c) 0 = triple (a-1) b c := by
  funext i; rcases col_cases i with h | h | h <;> subst i <;> simp [lower,triple]

theorem lower1 (a b c : Nat) : lower (triple a b c) 1 = triple a (b-1) c := by
  funext i; rcases col_cases i with h | h | h <;> subst i <;> simp [lower,triple]

theorem lower2 (a b c : Nat) : lower (triple a b c) 2 = triple a b (c-1) := by
  funext i; rcases col_cases i with h | h | h <;> subst i <;> simp [lower,triple]

theorem recur_triple (a b c x y z : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h0 : Bound (triple (a-1) b c) x) (h1 : Bound (triple a (b-1) c) y)
    (h2 : Bound (triple a b (c-1)) z) : Bound (triple a b c) ((x+y+z)/2+1) := by
  apply recur_non (triple a b c) x y z (triple_pos a b c ha hb hc)
  · simpa [lower0] using h0
  · simpa [lower1] using h1
  · simpa [lower2] using h2

theorem permBound (p q : Col → Col) (hpq : ∀ c, p (q c) = c) (_hqp : ∀ c, q (p c) = c)
    (t : Threshold) (N : Nat) (h : Bound t N) : Bound (fun i => t (p i)) N := by
  intro f hf V hn hg
  apply h (fun a b => p (f a b)) (fun a b => congrArg p (hf a b)) V hn
  intro c S hs hm hl hpair
  apply hg (q c) S hs hm
  · simpa [hpq c] using hl
  · apply hpair.imp
    intro a b hh he
    exact hh (by change p (f a b) = c; rw [he,hpq c])

def s01 (i : Col) : Col := if i=0 then 1 else if i=1 then 0 else 2

def s12 (i : Col) : Col := if i=1 then 2 else if i=2 then 1 else 0

theorem s01_invol (i : Col) : s01 (s01 i) = i := by
  rcases col_cases i with h | h | h <;> subst i <;> decide

theorem s12_invol (i : Col) : s12 (s12 i) = i := by
  rcases col_cases i with h | h | h <;> subst i <;> decide

theorem swap01 (a b c N : Nat) (h : Bound (triple a b c) N) : Bound (triple b a c) N := by
  have hh := permBound s01 s01 s01_invol s01_invol _ _ h
  have he : (fun i => triple a b c (s01 i)) = triple b a c := by
    funext i; rcases col_cases i with hi | hi | hi <;> subst i <;> simp [s01,triple]
  rw [he] at hh
  exact hh

theorem swap12 (a b c N : Nat) (h : Bound (triple a b c) N) : Bound (triple a c b) N := by
  have hh := permBound s12 s12 s12_invol s12_invol _ _ h
  have he : (fun i => triple a b c (s12 i)) = triple a c b := by
    funext i; rcases col_cases i with hi | hi | hi <;> subst i <;> simp [s12,triple]
  rw [he] at hh
  exact hh

theorem upper555 (m : Nat) (h : Bound (triple 5 5 4) m) :
    Bound (triple 5 5 5) ((m+m+m)/2+1) :=
  recur_triple 5 5 5 m m m (by decide) (by decide) (by decide)
    (swap01 5 4 5 m (swap12 5 5 4 m h)) (swap12 5 5 4 m h) h

-- The exact literature inputs are explicit hypotheses, not axioms hidden by sorry.
theorem upper666 (m : Nat) (h554 : Bound (triple 5 5 4) m)
    (h356 : Bound (triple 3 5 6) 10) (h446 : Bound (triple 4 4 6) 12)
    (h366 : Bound (triple 3 6 6) 12) :
    let a := (10+12+m)/2+1
    let b := (12+a+a)/2+1
    let c := (a+a+((m+m+m)/2+1))/2+1
    let d := (b+c+c)/2+1
    Bound (triple 6 6 6) ((d+d+d)/2+1) := by
  dsimp
  have h455 := swap01 5 4 5 m (swap12 5 5 4 m h554)
  have h555 := upper555 m h554
  have h456 := recur_triple 4 5 6 10 12 m (by decide) (by decide) (by decide) h356 h446 h455
  have h466 := recur_triple 4 6 6 12 _ _ (by decide) (by decide) (by decide) h366 h456 (swap12 4 5 6 _ h456)
  have h556 := recur_triple 5 5 6 _ _ _ (by decide) (by decide) (by decide) h456 (swap01 4 5 6 _ h456) h555
  have h566 := recur_triple 5 6 6 _ _ _ (by decide) (by decide) (by decide) h466 h556 (swap12 5 5 6 _ h556)
  exact recur_triple 6 6 6 _ _ _ (by decide) (by decide) (by decide) h566 (swap01 5 6 6 _ h566) (swap12 6 5 6 _ (swap01 5 6 6 _ h566))

theorem upper6_68 (h554 : Bound (triple 5 5 4) 15)
    (h356 : Bound (triple 3 5 6) 10) (h446 : Bound (triple 4 4 6) 12)
    (h366 : Bound (triple 3 6 6) 12) : Bound (triple 6 6 6) 68 := by
  exact upper666 15 h554 h356 h446 h366

theorem upper5_22 (h554 : Bound (triple 5 5 4) 14) : Bound (triple 5 5 5) 22 := by
  exact upper555 14 h554


#print axioms upper5_22
#print axioms recur_non
#print axioms upper555
#print axioms upper6_68
end AntiRamseyRecurrence34
