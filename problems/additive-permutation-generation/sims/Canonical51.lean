import Std

namespace Canonical51

/-- The sums here are ordinary natural numbers, not residues. For n=2t+1,
    shift an integer input x to i=x+t and output pi(x) to p(i)=pi(x)+t.
    Then the shifted sum lies in [0,n) exactly when i+p(i) lies in [t,t+n). -/
def LiteralAdditive (n : Nat) (p : List Nat) : Prop :=
  p.Perm (List.range n) ∧
  (List.zipWith (· + ·) (List.range n) p).Perm ((List.range n).map (· + n/2))

def valid (n : Nat) (p : List Nat) : Bool :=
  p.isPerm (List.range n) &&
  (List.zipWith (· + ·) (List.range n) p).isPerm ((List.range n).map (· + n/2))

theorem valid_iff (n : Nat) (p : List Nat) : valid n p = true ↔ LiteralAdditive n p := by
  simp [valid, LiteralAdditive, List.isPerm_iff]

/-- Generate all length-k injective lists using values in avail. -/
def arrangements : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, avail => avail.flatMap fun a => (arrangements k (avail.erase a)).map (a :: ·)

theorem arrangements_complete (p avail : List Nat) (hn : p.Nodup)
    (hs : ∀ a ∈ p, a ∈ avail) : p ∈ arrangements p.length avail := by
  induction p generalizing avail with
  | nil => simp [arrangements]
  | cons a p ih =>
    have hp := List.nodup_cons.mp hn
    have ha : a ∈ avail := hs a (by simp)
    have ht : ∀ x ∈ p, x ∈ avail.erase a := by
      intro x hx
      have hne : x ≠ a := by
        intro h
        subst x
        exact hp.1 hx
      exact (List.mem_erase_of_ne hne).2 (hs x (by simp [hx]))
    simp only [List.length_cons, arrangements, List.mem_flatMap, List.mem_map]
    exact ⟨a, ha, p, ih (avail.erase a) hp.2 ht, rfl⟩

def inversionCount (p : List Nat) : Nat :=
  ((List.range p.length).map fun i =>
    ((List.range p.length).filter fun j => i < j && p.getD j 0 < p.getD i 0).length).sum

def affine7 (p : List Nat) : Bool :=
  (List.range 6).any fun a => (List.range 7).any fun b =>
    p == (List.range 7).map (fun i => ((a+1)*i+b)%7)

def adds7 : List (List Nat) := (arrangements 7 (List.range 7)).filter (valid 7)

theorem additive7_complete (p : List Nat) (h : LiteralAdditive 7 p) : p ∈ adds7 := by
  have hn : (List.range 7).Nodup := by decide
  have hlen : p.length = 7 := by simpa using h.1.length_eq
  have hm := arrangements_complete p (List.range 7) (h.1.symm.nodup hn)
    (fun a ha => h.1.mem_iff.mp ha)
  rw [hlen] at hm
  exact List.mem_filter.mpr ⟨hm, (valid_iff 7 p).mpr h⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem additive7_count : adds7.length = 28 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem odd_affine_certificate : adds7.all (fun p => inversionCount p % 2 == 0 || affine7 p) = true := by decide +kernel

theorem additive7_even_or_affine (p : List Nat) (h : LiteralAdditive 7 p) :
    inversionCount p % 2 = 0 ∨ ∃ a b : Nat, a < 6 ∧ b < 7 ∧
      p = (List.range 7).map (fun i => ((a+1)*i+b)%7) := by
  have hh := List.all_eq_true.mp odd_affine_certificate p (additive7_complete p h)
  simp [affine7, List.any_eq_true, List.mem_range] at hh
  rcases hh with h | ⟨a, ha, b, hb, he⟩
  · exact Or.inl h
  · exact Or.inr ⟨a, b, ha, hb, he⟩

theorem adds_small_exact :
  ((arrangements 1 (List.range 1)).filter (valid 1)) = [[0]] ∧
  ((arrangements 3 (List.range 3)).filter (valid 3)) = [[1,2,0],[2,0,1]] ∧
  ((arrangements 5 (List.range 5)).filter (valid 5)) =
    [[2,3,4,0,1],[2,4,1,3,0],[3,1,4,2,0],[3,4,0,1,2],[4,1,3,0,2],[4,2,0,3,1]] := by decide +kernel

theorem original_odd_witnesses :
  let p := [4,5,6,8,1,7,3,0,2]
  let q := [5,6,4,7,9,10,8,1,3,0,2]
  let r := [6,7,5,8,10,11,12,2,9,1,3,4,0]
  valid 9 p = true ∧ inversionCount p = 23 ∧
  valid 11 q = true ∧ inversionCount q = 35 ∧
  valid 13 r = true ∧ inversionCount r = 49 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_odd7 : adds7.filter (fun p => inversionCount p % 2 == 1) =
  [[3,6,2,5,1,4,0],[5,3,1,6,4,2,0],[6,2,5,1,4,0,3],[6,4,2,0,5,3,1]] := by decide +kernel

#print axioms adds_small_exact
#print axioms original_odd_witnesses
#print axioms exact_odd7
#print axioms valid_iff
#print axioms arrangements_complete
#print axioms additive7_count
#print axioms additive7_even_or_affine
end Canonical51
