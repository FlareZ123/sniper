import Std

namespace GapBlock14

abbrev Word := List Int

def words : Nat → List Word
  | 0 => [[]]
  | n+1 => (words n).flatMap (fun w => [-1,0,1].map (· :: w))

def neg (z : Word) : Word := z.map (fun x => -x)
def add (z w : Word) : Word := List.zipWith (· + ·) z w
def sub (z w : Word) : Word := List.zipWith (· - ·) z w

def ge (z : Word) (k : Int) : Bool :=
  decide (k ≤ z.sum) && (List.range z.length).all
    (fun j => j == 0 || decide (0 ≤ (z.drop j).sum))

def candidate (z : Word) : Bool :=
  z.contains 1 && z.contains (-1) && !(ge z 1) && !(ge (neg z) 0)

def candidates (n : Nat) : List Word := (words n).filter candidate

def compatible (z : Word) (p : Nat) : Bool :=
  z.zipIdx.all (fun (v,i) => if v == 1 then p.testBit i else if v == -1 then !p.testBit i else true)

def conflict (z w : Word) : Bool :=
  ge (add z w) 2 || ge (neg (add z w)) 0 || ge (sub z w) 1 || ge (sub w z) 1

def row (z : Word) (p : Nat) (w : Word) : Bool := compatible w p && !conflict z w

def survive (n : Nat) (l : List Word) (z : Word) : Bool :=
  (List.range (2^n)).all (fun p => !compatible z p || decide (3 ≤ (l.filter (row z p)).length))

def prune (n : Nat) (l : List Word) : List Word := l.filter (survive n l)

def valid (n : Nat) (a : List Word) : Prop :=
  ∀ z ∈ a, ∀ p ∈ List.range (2^n), compatible z p = true → 3 ≤ (a.filter (row z p)).length

theorem stable {n : Nat} {a l : List Word} (hv : valid n a) (h : a.Sublist l) :
    a.Sublist (prune n l) := by
  have hs : ∀ z ∈ a, survive n l z = true := by
    intro z hz
    apply List.all_eq_true.mpr
    intro p hp
    cases hc : compatible z p with
    | false => simp
    | true =>
      have hn := hv z hz p hp hc
      have hm := (h.filter (row z p)).length_le
      have h3 : 3 ≤ (l.filter (row z p)).length := by omega
      simp [h3]
  have hf := h.filter (survive n l)
  rw [List.filter_eq_self.mpr hs] at hf
  exact hf

def run (n : Nat) : Nat → List Word → List Word
  | 0, l => l
  | r+1, l => run n r (prune n l)

theorem stable_run {n : Nat} {a l : List Word} (hv : valid n a) (h : a.Sublist l) (r : Nat) :
    a.Sublist (run n r l) := by
  induction r generalizing l with
  | zero => exact h
  | succ r ih => exact ih (stable hv h)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert4 : run 4 2 (candidates 4) = [] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert5 : run 5 6 (candidates 5) = [] := by decide

theorem no4 {a : List Word} (h : a.Sublist (candidates 4)) (hv : valid 4 a) : a = [] := by
  have h' := stable_run hv h 2
  rw [cert4] at h'
  cases a with
  | nil => rfl
  | cons z zs => cases h'

theorem no5 {a : List Word} (h : a.Sublist (candidates 5)) (hv : valid 5 a) : a = [] := by
  have h' := stable_run hv h 6
  rw [cert5] at h'
  cases a with
  | nil => rfl
  | cons z zs => cases h'

#print axioms stable
#print axioms stable_run
#print axioms cert4
#print axioms cert5
#print axioms no4
#print axioms no5
end GapBlock14
