import Std

namespace BoundedRunReserve100

-- A marker contributes L to an a-gap.  Quotient/remainder recovers both
-- the original gap and the number of inserted markers.
theorem decodeGap (L x y p q : Nat) (hL : 0 < L)
    (hx : x < L) (hy : y < L) (h : x + L*p = y + L*q) :
    x = y ∧ p = q := by
  have hm := congrArg (fun n => n % L) h
  simp [Nat.add_mod, Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] at hm
  subst y
  have hpq : L*p = L*q := Nat.add_left_cancel h
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left hL hpq⟩

def encode (L : Nat) (gaps markers : List Nat) : List Nat :=
  List.zipWith (fun x p => x + L*p) gaps markers

theorem decodeGapVector (L : Nat) (hL : 0 < L) (g h p q : List Nat)
    (hg : ∀ x ∈ g, x < L) (hh : ∀ x ∈ h, x < L)
    (hlg : g.length = p.length) (hlh : h.length = q.length)
    (he : encode L g p = encode L h q) : g = h ∧ p = q := by
  induction g generalizing h p q with
  | nil =>
    have hp : p = [] := by simpa using hlg.symm
    subst p
    cases h with
    | nil =>
      have hq : q = [] := List.length_eq_zero_iff.mp hlh.symm
      simp [hq]
    | cons y ys =>
      cases q with
      | nil => simp at hlh
      | cons z zs => simp [encode] at he
  | cons x xs ih =>
    cases p with
    | nil => simp at hlg
    | cons u us =>
      cases h with
      | nil =>
        have hq : q = [] := List.length_eq_zero_iff.mp hlh.symm
        subst q
        simp [encode] at he
      | cons y ys =>
        cases q with
        | nil => simp at hlh
        | cons v vs =>
          simp only [encode, List.zipWith, List.cons.injEq] at he
          have hxy := decodeGap L x y u v hL (hg x (by simp)) (hh y (by simp)) he.1
          have htail := ih ys us vs
            (fun z hz => hg z (by simp [hz]))
            (fun z hz => hh z (by simp [hz]))
            (by simpa using hlg) (by simpa using hlh) he.2
          simp [hxy.1, hxy.2, htail.1, htail.2]

-- Encode a b-ended binary word by the number of a's before each b.
def gapWord : List Nat → List Bool
  | [] => []
  | n :: ns => List.replicate n true ++ [false] ++ gapWord ns

def firstRun : List Bool → Nat
  | true :: xs => 1 + firstRun xs
  | _ => 0

@[simp] theorem firstRun_replicate_false (n : Nat) (s : List Bool) :
    firstRun (List.replicate n true ++ false :: s) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, firstRun, ih, Nat.add_comm]

-- A literal prefix between b-ended words reflects to a gap-list prefix.
theorem gapWord_prefix_reflect (g h : List Nat) (s : List Bool)
    (he : gapWord g ++ s = gapWord h) : ∃ t, g ++ t = h := by
  induction g generalizing h s with
  | nil => exact ⟨h, rfl⟩
  | cons x xs ih =>
    cases h with
    | nil => simp [gapWord] at he
    | cons y ys =>
      have he' : List.replicate x true ++ (false :: (gapWord xs ++ s)) =
          List.replicate y true ++ (false :: gapWord ys) := by
        simpa only [gapWord, List.append_assoc, List.singleton_append, List.cons_append,
          List.nil_append] using he
      have hr := congrArg firstRun he'
      rw [firstRun_replicate_false, firstRun_replicate_false] at hr
      subst y
      have ht : gapWord xs ++ s = gapWord ys :=
        (List.cons.inj (List.append_cancel_left he')).2
      obtain ⟨t, ht⟩ := ih ys s ht
      exact ⟨t, by simp [ht]⟩

-- Stop after exactly m b's, counting the b terminating the first
-- a-run longer than T.  Arbitrary gap lengths are allowed thereafter.
def firstBig (T : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => if T < x then 0 else firstBig T xs + 1

theorem firstBig_append (T : Nat) (g h : List Nat)
    (hb : firstBig T g < g.length) : firstBig T (g ++ h) = firstBig T g := by
  induction g with
  | nil => simp [firstBig] at hb
  | cons x xs ih =>
    by_cases hx : T < x
    · simp [firstBig, hx]
    · simp [firstBig, hx] at hb ⊢
      exact ih hb

def Stopped (T m : Nat) (g : List Nat) : Prop :=
  0 < m ∧ g.length = firstBig T g + m

theorem stopped_prefix_free (T m : Nat) (g h : List Nat) (s : List Bool)
    (hg : Stopped T m g) (hh : Stopped T m h)
    (he : gapWord g ++ s = gapWord h) : g = h := by
  obtain ⟨t, ht⟩ := gapWord_prefix_reflect g h s he
  have hb : firstBig T g < g.length := by unfold Stopped at hg; omega
  have hfb := firstBig_append T g t hb
  rw [← ht] at hh
  unfold Stopped at hg hh
  rw [hfb, List.length_append] at hh
  have ht0 : t.length = 0 := by omega
  have htn : t = [] := List.length_eq_zero_iff.mp ht0
  simpa [htn] using ht

-- Every selected marker leaf can be replaced by the same suffix forest.
-- The weighted mass is multiplicative, even when the marker leaves have
-- different individual weights.
def acount (w : List Bool) : Nat := w.countP id
def weight (w : List Bool) : Nat := 2 ^ acount w

theorem weight_append (u v : List Bool) : weight (u ++ v) = weight u * weight v := by
  simp [weight, acount, List.countP_append, Nat.pow_add]

def mass (ws : List (List Bool)) : Nat := (ws.map weight).sum

theorem mass_append_suffix (us : List (List Bool)) (v : List Bool) :
    mass (us.map (fun u => u ++ v)) = mass us * weight v := by
  induction us with
  | nil => simp [mass]
  | cons u us ih =>
    change weight (u ++ v) + mass (us.map (fun x => x ++ v)) =
      (weight u + mass us) * weight v
    rw [weight_append, ih, Nat.add_mul]

theorem marker_transport (us : List (List Bool)) (v : List Bool) (L : Nat)
    (h : mass us = 2^L) : mass (us.map (fun u => u ++ v)) = 2^(L + acount v) := by
  rw [mass_append_suffix, h, weight, Nat.pow_add]

#print axioms decodeGap
#print axioms decodeGapVector
#print axioms gapWord_prefix_reflect
#print axioms firstBig_append
#print axioms stopped_prefix_free
#print axioms weight_append
#print axioms mass_append_suffix
#print axioms marker_transport

end BoundedRunReserve100
