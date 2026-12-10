import Std

namespace PathAbsorption16

-- The left and right regular slices have been identified by the original
-- matching. The exceptional endpoint is `none` on each side. At most one
-- distinguished element per regular slice is moved by the augmentation.
abbrev V (n : Nat) (α : Type) := Option (Fin n × α)

def forward {n : Nat} {α : Type} [DecidableEq α] (p : Fin n → α) : V n α → V n α
  | none => if h : 0 < n then some (⟨0,h⟩, p ⟨0,h⟩) else none
  | some (i,x) =>
    if x = p i then
      if h : i.val + 1 < n then some (⟨i.val+1,h⟩,p ⟨i.val+1,h⟩) else none
    else some (i,x)

def backward {n : Nat} {α : Type} [DecidableEq α] (p : Fin n → α) : V n α → V n α
  | none => if h : 0 < n then some (⟨n-1, by omega⟩, p ⟨n-1, by omega⟩) else none
  | some (i,x) =>
    if x = p i then
      if h : 0 < i.val then some (⟨i.val-1, by omega⟩,p ⟨i.val-1,by omega⟩) else none
    else some (i,x)

theorem backward_forward {n : Nat} {α : Type} [DecidableEq α] (p : Fin n → α) (v : V n α) :
    backward p (forward p v) = v := by
  cases v with
  | none =>
    by_cases h : 0 < n <;> simp [forward, backward, h]
  | some t =>
    obtain ⟨i,x⟩ := t
    by_cases hx : x = p i
    · subst x
      by_cases hi : i.val+1 < n
      · have hp : 0 < i.val+1 := by omega
        simp [forward, backward, hi, hp]
      · have hn : 0 < n := by omega
        have he : n-1 = i.val := by omega
        have hf : (⟨n-1, by omega⟩ : Fin n) = i := Fin.ext he
        simp [forward, backward, hi, hn, hf]
    · simp [forward, backward, hx]

theorem forward_backward {n : Nat} {α : Type} [DecidableEq α] (p : Fin n → α) (v : V n α) :
    forward p (backward p v) = v := by
  cases v with
  | none =>
    by_cases h : 0 < n
    · have hlast : ¬ n-1+1 < n := by omega
      simp [forward, backward, h, hlast]
    · simp [forward, backward, h]
  | some t =>
    obtain ⟨i,x⟩ := t
    by_cases hx : x = p i
    · subst x
      by_cases hi : 0 < i.val
      · have hp : i.val-1+1 < n := by omega
        have he : i.val-1+1 = i.val := by omega
        have hf : (⟨i.val-1+1, hp⟩ : Fin n) = i := Fin.ext he
        simp [backward, forward, hi, hp, hf]
      · have hn : 0 < n := by omega
        have hf : (⟨0, hn⟩ : Fin n) = i := Fin.ext (by change 0 = i.val; omega)
        simp [backward, forward, hi, hn, hf]
    · simp [backward, forward, hx]

-- A relation contains the old matching on ordinary slices and the chosen
-- edges of a simple alternating path. This gives a literal total bijection,
-- not merely a cardinality count or an assumption of Hall's theorem.
theorem absorb {n : Nat} {α : Type} [DecidableEq α]
    (p : Fin n → α) (R : V n α → V n α → Prop)
    (hbase : ∀ i x, R (some (i,x)) (some (i,x)))
    (hzero : n = 0 → R none none)
    (hstart : ∀ (h : 0 < n), R none (some (⟨0,h⟩, p ⟨0,h⟩)))
    (hstep : ∀ (i : Fin n) (h : i.val+1<n),
      R (some (i,p i)) (some (⟨i.val+1,h⟩,p ⟨i.val+1,h⟩)))
    (hend : ∀ (i : Fin n), i.val+1 = n → R (some (i,p i)) none) :
    ∃ f g : V n α → V n α, (∀ v, g (f v) = v) ∧ (∀ v, f (g v) = v) ∧
      ∀ v, R v (f v) := by
  refine ⟨forward p, backward p, backward_forward p, forward_backward p, ?_⟩
  intro v
  cases v with
  | none =>
    by_cases h : 0 < n
    · simpa [forward,h] using hstart h
    · simpa [forward,h] using hzero (by omega)
  | some t =>
    obtain ⟨i,x⟩ := t
    by_cases hx : x = p i
    · subst x
      by_cases h : i.val+1<n
      · simpa [forward,h] using hstep i h
      · simpa [forward,h] using hend i (by omega)
    · simpa [forward,hx] using hbase i x

-- Construct the distinguished path vertices, rather than assuming that a
-- simultaneous choice of them is possible. Only outgoing neighbors are needed.
def walk {n : Nat} {α : Type} (start : α)
    (next : (i : Fin n) → (h : i.val+1<n) → α → α) : Nat → α
  | 0 => start
  | k+1 => if h : k+1<n then next ⟨k,by omega⟩ h (walk start next k) else start

theorem absorb_from_transitions {n : Nat} {α : Type} [DecidableEq α]
    (start : α) (next : (i : Fin n) → (h : i.val+1<n) → α → α)
    (R : V n α → V n α → Prop)
    (hbase : ∀ i x, R (some (i,x)) (some (i,x)))
    (hzero : n = 0 → R none none)
    (hstart : ∀ (h : 0 < n), R none (some (⟨0,h⟩, start)))
    (hnext : ∀ (i : Fin n) (h : i.val+1<n) (x : α),
      R (some (i,x)) (some (⟨i.val+1,h⟩,next i h x)))
    (hend : ∀ (i : Fin n), i.val+1 = n → ∀ x, R (some (i,x)) none) :
    ∃ f g : V n α → V n α, (∀ v, g (f v) = v) ∧ (∀ v, f (g v) = v) ∧
      ∀ v, R v (f v) := by
  let p : Fin n → α := fun i => walk start next i.val
  apply absorb p R hbase hzero
  · intro h
    simpa [p,walk] using hstart h
  · intro i h
    simpa [p,walk,h] using hnext i h (p i)
  · intro i hi
    exact hend i hi (p i)

#print axioms backward_forward
#print axioms forward_backward
#print axioms absorb
#print axioms absorb_from_transitions
end PathAbsorption16
