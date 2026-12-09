import Lean

/-! Kernel-checked algebra for the odd-ambient generalized theta theorem.
The large concrete finite closures remain the separately replayable C++ certificate.
-/
namespace PaletteOddTheta27

abbrev Z4 := Fin 4
abbrev Pair := Z4 × Z4
abbrev Rel := Pair → Prop

def plus (p q : Pair) : Pair :=
  (⟨(p.1.val + q.1.val) % 4, by omega⟩,
   ⟨(p.2.val + q.2.val) % 4, by omega⟩)

def sum4 (p : Pair) : Nat := (p.1.val + p.2.val) % 4
def sum2 (p : Pair) : Nat := (p.1.val + p.2.val) % 2

def join (A B : Rel) : Rel := fun z => ∃ p q, A p ∧ B q ∧ z = plus p q

theorem plus_cancel_right (p p' q : Pair) (h : plus p q = plus p' q) : p = p' := by
  have h₁ := congrArg (fun x : Pair => x.1.val) h
  have h₂ := congrArg (fun x : Pair => x.2.val) h
  simp [plus] at h₁ h₂
  apply Prod.ext
  · apply Fin.ext; omega
  · apply Fin.ext; omega

theorem sum4_plus (p q : Pair) : sum4 (plus p q) = (sum4 p + sum4 q)%4 := by
  simp only [sum4, plus]
  rw [Nat.mod_add_mod, Nat.add_mod_mod, Nat.mod_add_mod, Nat.add_mod_mod]
  congr 1
  omega

theorem sum4_cancel (p p' q : Pair) (h : sum4 (plus p q) = sum4 (plus p' q)) :
    sum4 p = sum4 p' := by
  rw [sum4_plus, sum4_plus] at h
  have ha : sum4 p < 4 := Nat.mod_lt _ (by decide)
  have hb : sum4 p' < 4 := Nat.mod_lt _ (by decide)
  have hc : sum4 q < 4 := Nat.mod_lt _ (by decide)
  omega

theorem sum2_eq (p : Pair) : sum2 p = sum4 p % 2 := by
  simp only [sum2,sum4]
  exact (Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 4)).symm

theorem sum2_plus (p q : Pair) : sum2 (plus p q) = (sum2 p + sum2 q)%2 := by
  rw [sum2_eq, sum4_plus, Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 4)]
  rw [sum2_eq p, sum2_eq q, Nat.mod_add_mod, Nat.add_mod_mod]

theorem sum2_cancel (p p' q : Pair) (h : sum2 (plus p q) = sum2 (plus p' q)) :
    sum2 p = sum2 p' := by
  rw [sum2_plus, sum2_plus] at h
  have ha : sum2 p < 2 := Nat.mod_lt _ (by decide)
  have hb : sum2 p' < 2 := Nat.mod_lt _ (by decide)
  have hc : sum2 q < 2 := Nat.mod_lt _ (by decide)
  omega

theorem join_sum4_reflect (A B : Rel) (hB : ∃ q, B q)
    (h : ∀ x y, join A B x → join A B y → sum4 x = sum4 y) :
    ∀ x y, A x → A y → sum4 x = sum4 y := by
  obtain ⟨q,hq⟩ := hB
  intro x y hx hy
  exact sum4_cancel x y q (h _ _ ⟨x,q,hx,hq,rfl⟩ ⟨y,q,hy,hq,rfl⟩)

theorem join_sum2_reflect (A B : Rel) (hB : ∃ q, B q)
    (h : ∀ x y, join A B x → join A B y → sum2 x = sum2 y) :
    ∀ x y, A x → A y → sum2 x = sum2 y := by
  obtain ⟨q,hq⟩ := hB
  intro x y hx hy
  exact sum2_cancel x y q (h _ _ ⟨x,q,hx,hq,rfl⟩ ⟨y,q,hy,hq,rfl⟩)

theorem join_singleton_reflect (A B : Rel) (hB : ∃ q, B q)
    (h : ∀ x y, join A B x → join A B y → x = y) :
    ∀ x y, A x → A y → x = y := by
  obtain ⟨q,hq⟩ := hB
  intro x y hx hy
  exact plus_cancel_right x y q (h _ _ ⟨x,q,hx,hq,rfl⟩ ⟨y,q,hy,hq,rfl⟩)

theorem join_saturated (A B : Rel) (hA : ∀ p, A p) (hB : ∃ q, B q) :
    ∀ z, join A B z := by
  obtain ⟨q,hq⟩ := hB
  intro z
  let p : Pair := (⟨(z.1.val + 4 - q.1.val) % 4, by omega⟩,
                   ⟨(z.2.val + 4 - q.2.val) % 4, by omega⟩)
  refine ⟨p,q,hA p,hq,?_⟩
  apply Prod.ext
  · apply Fin.ext; simp [plus,p]; omega
  · apply Fin.ext; simp [plus,p]; omega

theorem join_mono {A A' B B' : Rel} (ha : ∀ p, A p → A' p)
    (hb : ∀ p, B p → B' p) : ∀ z, join A B z → join A' B' z := by
  rintro z ⟨p,q,hp,hq,hz⟩
  exact ⟨p,q,ha p hp,hb q hq,hz⟩

theorem complement_pair_parity (x y : Fin 2) :
    ((1-x.val)+(1-y.val))%2 = (x.val+y.val)%2 := by omega

theorem complement_opposite_balance (x y : Fin 2) (h : x.val+y.val=1) :
    (1-x.val)+(1-y.val)=1 := by omega

theorem round_odd_ambient (m t e : Nat) (h : t ≤ m) :
    (m+(m-t)+e)%4 = (((2*m+1)%4)+7-(t%4)+e)%4 := by omega

theorem ambient_weight (m : Nat) : ((2*m+1)%4)/2 = m%2 := by omega

theorem degree_period (d : Nat) : ((d+8)/2)%4 = (d/2)%4 := by omega

theorem round_flip (m t e : Nat) (ht : t ≤ m) (he : e ≤ 1) :
    (m+(m-t)+(1-e))%4 =
      (((2*m+1)%4)+7-(t%4)+(1-e))%4 := by omega

-- A path state is (incoming bit, preceding residue). The outgoing state
-- is (outgoing bit, current residue). Its equation is exactly the source model.
abbrev State := Fin 2 × Fin 4

def vertex (a : Fin 4) (p q : State) : Prop :=
  p.2 ≠ q.2 ∧ q.2.val = (a.val+p.1.val+q.1.val)%4

def word : List (Fin 4) → State → State → Prop
  | [], p, q => p = q
  | a::as, p, q => ∃ t, vertex a p t ∧ word as t q

theorem word_append (as bs : List (Fin 4)) (p q : State) :
    word (as ++ bs) p q ↔ ∃ t, word as p t ∧ word bs t q := by
  induction as generalizing p with
  | nil => simp [word]
  | cons a as ih =>
    constructor
    · rintro ⟨u,hv,hw⟩
      obtain ⟨t,ha,hb⟩ := (ih u).mp hw
      exact ⟨t,⟨u,hv,ha⟩,hb⟩
    · rintro ⟨t,⟨u,hv,ha⟩,hb⟩
      exact ⟨u,hv,(ih u).mpr ⟨t,ha,hb⟩⟩

def endpoints (as : List (Fin 4)) (r s : Fin 4) (x y : Fin 2) : Prop :=
  ∃ u : Fin 4, u ≠ s ∧ word as (x,r) (y,u)

-- Monotone extraction: strengthening a path matrix cannot remove a witness.
theorem endpoints_mono (as bs : List (Fin 4))
    (h : ∀ p q, word as p q → word bs p q) (r s : Fin 4) (x y : Fin 2) :
    endpoints as r s x y → endpoints bs r s x y := by
  rintro ⟨u,hu,hw⟩
  exact ⟨u,hu,h _ _ hw⟩

-- The finite closure induction is over all words, not only sampled lengths.
theorem closed_fold {S A : Type} (good : S → Prop) (step : S → A → S)
    (hstep : ∀ s a, good s → good (step s a))
    (l : List A) (s : S) (hs : good s) : good (l.foldl step s) := by
  induction l generalizing s with
  | nil => exact hs
  | cons a l ih => exact ih _ (hstep s a hs)

#print axioms plus_cancel_right
#print axioms sum4_cancel
#print axioms sum2_cancel
#print axioms join_sum4_reflect
#print axioms join_sum2_reflect
#print axioms join_singleton_reflect
#print axioms join_saturated
#print axioms join_mono
#print axioms complement_pair_parity
#print axioms complement_opposite_balance
#print axioms round_odd_ambient
#print axioms ambient_weight
#print axioms degree_period
#print axioms round_flip
#print axioms word_append
#print axioms endpoints_mono
#print axioms closed_fold

end PaletteOddTheta27
