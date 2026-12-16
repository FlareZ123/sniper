import Std

namespace NaplesCircular102

/-- A fixed hole at zero prevents the clockwise route from wrapping. -/
theorem clockwise_no_wrap (N a d : Nat) (free : Nat → Prop)
    (_ha : 0 < a) (haN : a < N) (_hdN : d < N)
    (hzero : free 0) (_hfinal : free ((a+d)%N))
    (hne : (a+d)%N ≠ 0)
    (hearlier : ∀ e, e < d → ¬ free ((a+e)%N)) :
    a+d < N ∧ (a+d)%N = a+d := by
  have hw : a+d < N := by
    by_cases h : a+d < N
    · exact h
    · have hle : N-a ≤ d := by omega
      have heq : a+(N-a)=N := by omega
      by_cases hlt : N-a < d
      · have hh := hearlier (N-a) hlt
        rw [heq, Nat.mod_self] at hh
        exact False.elim (hh hzero)
      · have hh : N-a=d := by omega
        rw [hh] at heq
        exact False.elim (hne (by rw [heq, Nat.mod_self]))
  exact ⟨hw,Nat.mod_eq_of_lt hw⟩

/-- For counterclockwise search use the nonnegative representative
    (a+N-d)%N. Again a fixed hole at zero rules out wrap. -/
theorem counterclockwise_no_wrap (N a d : Nat) (free : Nat → Prop)
    (ha : 0 < a) (haN : a < N) (hdN : d < N)
    (hzero : free 0) (hne : (a+N-d)%N ≠ 0)
    (hearlier : ∀ e, e < d → ¬ free ((a+N-e)%N)) :
    d < a ∧ (a+N-d)%N = a-d := by
  have hw : d < a := by
    by_cases h : d<a
    · exact h
    · have heq : a+N-a=N := by omega
      by_cases hlt : a<d
      · have hh := hearlier a hlt
        rw [heq, Nat.mod_self] at hh
        exact False.elim (hh hzero)
      · have hh : a=d := by omega
        exact False.elim (hne (by rw [← hh, heq, Nat.mod_self]))
  have heq : a+N-d=(a-d)+N := by omega
  rw [heq, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega : a-d<N)]
  exact ⟨hw,rfl⟩

/-- Count the available choices for each of the three literal signs.
    Each preference is eligible for lucky iff free, for either moving sign
    iff occupied. The nearest spot in a chosen direction is then unique. -/
inductive Sign where | lucky | left | right deriving DecidableEq

def choices (spots : List Nat) (free : Nat → Bool) : Sign → List Nat
  | .lucky => spots.filter free
  | .left => spots.filter (fun x => !free x)
  | .right => spots.filter (fun x => !free x)

theorem partition_length (spots : List Nat) (free : Nat → Bool) :
    (spots.filter free).length + (spots.filter (fun x => !free x)).length = spots.length := by
  induction spots with
  | nil => simp
  | cons x xs ih =>
    cases h : free x <;> simp [h] <;> omega

theorem choice_counts (spots : List Nat) (free : Nat → Bool) (N k : Nat)
    (hN : spots.length=N) (hk : (spots.filter free).length=N-k) (hle : k≤N)
    (s : Sign) : (choices spots free s).length = (match s with | .lucky => N-k | .left => k | .right => k) := by
  have hp := partition_length spots free
  cases s <;> simp [choices,hk] <;> omega

/- List-of-paths counts for uniform but history-dependent branching. -/
variable {S : Type}

def paths (step : Nat → S → List S) : Nat → Nat → S → List S
  | 0, _, x => [x]
  | n+1, i, x => (step i x).flatMap (paths step n (i+1))

def prodWidths (w : Nat → Nat) : Nat → Nat → Nat
  | 0, _ => 1
  | n+1, i => w i * prodWidths w n (i+1)

theorem flatMap_uniform (xs : List S) (f : S → List S) (k : Nat)
    (h : ∀ x, x ∈ xs → (f x).length = k) :
    (xs.flatMap f).length = xs.length*k := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y, y ∈ xs → (f y).length=k := by
      intro y hy
      exact h y (by simp [hy])
    simp [hx,ih hxs,Nat.add_mul,Nat.add_comm]

theorem uniform_path_product (step : Nat → S → List S) (w : Nat → Nat)
    (Inv : Nat → S → Prop)
    (hstep : ∀ i x, Inv i x → (step i x).length = w i)
    (hInv : ∀ i x y, Inv i x → y ∈ step i x → Inv (i+1) y)
    (n i : Nat) (x : S) (hx : Inv i x) :
    (paths step n i x).length=prodWidths w n i := by
  induction n generalizing i x with
  | zero => rfl
  | succ n ih =>
    rw [paths,prodWidths]
    rw [flatMap_uniform (step i x) (paths step n (i+1)) (prodWidths w n (i+1))]
    · rw [hstep i x hx]
    · intro y hy
      exact ih (i+1) y (hInv i x y hx hy)

#print axioms clockwise_no_wrap
#print axioms counterclockwise_no_wrap
#print axioms partition_length
#print axioms choice_counts
#print axioms flatMap_uniform
#print axioms uniform_path_product
end NaplesCircular102
