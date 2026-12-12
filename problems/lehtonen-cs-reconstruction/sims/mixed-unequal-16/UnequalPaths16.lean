import Std

/- Symbolic literal edge certificates for the exact unequal-block theorem.
   Integer masses avoid truncated subtraction; every supplied fill is proved nonnegative.
   The extra singleton-position vector is indexed by the paired exclusive unit slots.
   A vertex records side, positive labeled counts, and each exclusive slot's singleton,
   if any. This is precisely the residual cs state when all common singletons are fixed. -/
namespace UnequalPaths16
set_option maxHeartbeats 0
set_option maxRecDepth 8192
abbrev State := List Int × List (Option Nat)
abbrev Vertex := Bool × State

def mass (ws : List Int) (ls : List Nat) (i : Nat) : Int :=
  (ws.zip ls).foldl (fun s (w,j) => if i == j then s+w else s) 0

def counts (ws : List Int) (ls : List Nat) (f : List Int) : List Int :=
  f.zipIdx |>.map (fun (v,i) => v + mass ws ls i)

def positions (c : List Int) (ls us : List Nat) : List (Option Nat) :=
  us.map fun j => let i := ls[j]?.getD ls.length
                  if c[i]?.getD 0 == 1 then some i else none

def state (ws : List Int) (us ls : List Nat) (f : List Int) : State :=
  let c := counts ws ls f
  (c,positions c ls us)

def good (q : Nat) (s : State) : Prop :=
  (∀ x ∈ s.1, 1 ≤ x) ∧
  (∀ i ∈ List.range q, s.1[i]?.getD 0 = 1 → some i ∈ s.2)

def valid (wl wr : List Int) (ul ur : List Nat) (q : Nat)
    (ls : List Nat) (f : List Int) : Prop :=
  ls.length = wl.length ∧ ls.length = wr.length ∧ f.length = q ∧
  (∀ i ∈ ls, i < q) ∧ (∀ x ∈ f, 0 ≤ x) ∧
  good q (state wl ul ls f) ∧ good q (state wr ur ls f)

def cardEdges (R : Vertex → Vertex → Prop) (wl wr : List Int) (ul ur : List Nat) (q : Nat) : Prop :=
  ∀ ls f, valid wl wr ul ur q ls f → R (false,state wl ul ls f) (true,state wr ur ls f)

-- The hypotheses are exactly the literal edges of a fixed two-presentation card.
-- The following lemmas prove that an arbitrary equivalence relation containing them
-- must identify the two copies of the indicated no-singleton profile.

theorem cycle_three_active (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : a+1 ≤ x)
    (h3 : b ≤ y)
    (h4 : b ≤ z)
    (hE : cardEdges R [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3) :
    R (false,([(x), (y), (z)],[none])) (true,([(x), (y), (z)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3 [0, 2, 0] [(-a + x - 1), (y), (-b + z)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1)] [0, 2, 0] [(-a + x - 1), (y), (-b + z)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (a)] [0, 2, 0] [(-a + x - 1), (y), (-b + z)] = [(b + x - 1), (y), (-b + z + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (x) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z)],[none])) (true,([(b + x - 1), (y), (-b + z + 1)],[(if (-b + z + 1) = 1 then some 2 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0] using hE [0, 2, 0] [(-a + x - 1), (y), (-b + z)] v0
  have v1 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3 [1, 2, 0] [(-a + b + x - 1), (-b + y), (-b + z)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1)] [1, 2, 0] [(-a + b + x - 1), (-b + y), (-b + z)] = [(-a + b + x), (a - b + y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (a)] [1, 2, 0] [(-a + b + x - 1), (-b + y), (-b + z)] = [(b + x - 1), (y), (-b + z + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(-a + b + x), (a - b + y), (z)],[(if (-a + b + x) = 1 then some 0 else none)])) (true,([(b + x - 1), (y), (-b + z + 1)],[(if (-b + z + 1) = 1 then some 2 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [1, 2, 0] [(-a + b + x - 1), (-b + y), (-b + z)] v1
  have v2 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3 [1, 0, 0] [(-a + x - 1), (-b + y), (z)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1)] [1, 0, 0] [(-a + x - 1), (-b + y), (z)] = [(-a + b + x), (a - b + y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (a)] [1, 0, 0] [(-a + x - 1), (-b + y), (z)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (x) ≠ 1 := by omega
  have e2 : R (false,([(-a + b + x), (a - b + y), (z)],[(if (-a + b + x) = 1 then some 0 else none)])) (true,([(x), (y), (z)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0] using hE [1, 0, 0] [(-a + x - 1), (-b + y), (z)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem cycle_two_high_buffer (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y w : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : a ≤ x)
    (h3 : b+1 ≤ y)
    (h4 : a ≤ w)
    (hE : cardEdges R [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3) :
    R (false,([(x), (y), (w)],[none])) (true,([(x), (y), (w)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3 [0, 1, 1] [(-a + x), (-b + y - 1), (w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1)] [0, 1, 1] [(-a + x), (-b + y - 1), (w)] = [(x), (y), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (a)] [0, 1, 1] [(-a + x), (-b + y - 1), (w)] = [(-a + b + x), (a - b + y), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (y) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (w)],[none])) (true,([(-a + b + x), (a - b + y), (w)],[(if (a - b + y) = 1 then some 1 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0] using hE [0, 1, 1] [(-a + x), (-b + y - 1), (w)] v0
  have v1 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3 [0, 1, 2] [(-a + x), (a - b + y - 1), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1)] [0, 1, 2] [(-a + x), (a - b + y - 1), (-a + w)] = [(x), (a + y - 1), (-a + w + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (a)] [0, 1, 2] [(-a + x), (a - b + y - 1), (-a + w)] = [(-a + b + x), (a - b + y), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(x), (a + y - 1), (-a + w + 1)],[(if (-a + w + 1) = 1 then some 2 else none)])) (true,([(-a + b + x), (a - b + y), (w)],[(if (a - b + y) = 1 then some 1 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [0, 1, 2] [(-a + x), (a - b + y - 1), (-a + w)] v1
  have v2 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 3 [1, 1, 2] [(x), (-b + y - 1), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1)] [1, 1, 2] [(x), (-b + y - 1), (-a + w)] = [(x), (a + y - 1), (-a + w + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (a)] [1, 1, 2] [(x), (-b + y - 1), (-a + w)] = [(x), (y), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (y) ≠ 1 := by omega
  have e2 : R (false,([(x), (a + y - 1), (-a + w + 1)],[(if (-a + w + 1) = 1 then some 2 else none)])) (true,([(x), (y), (w)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0] using hE [1, 1, 2] [(x), (-b + y - 1), (-a + w)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem cycle_four_active (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z w : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : a ≤ x)
    (h3 : b ≤ y)
    (h4 : b ≤ z)
    (h5 : a ≤ w)
    (hE : cardEdges R [(a), (b), (1)] [(b), (1), (a)] [2] [1] 4) :
    R (false,([(x), (y), (z), (w)],[none])) (true,([(x), (y), (z), (w)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 4 [0, 1, 2] [(-a + x), (-b + y), (z - 1), (w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1)] [0, 1, 2] [(-a + x), (-b + y), (z - 1), (w)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (a)] [0, 1, 2] [(-a + x), (-b + y), (z - 1), (w)] = [(-a + b + x), (-b + y + 1), (a + z - 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (z) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z), (w)],[none])) (true,([(-a + b + x), (-b + y + 1), (a + z - 1), (w)],[(if (-b + y + 1) = 1 then some 1 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0] using hE [0, 1, 2] [(-a + x), (-b + y), (z - 1), (w)] v0
  have v1 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 4 [2, 1, 3] [(-a + b + x), (-b + y), (a - b + z - 1), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1)] [2, 1, 3] [(-a + b + x), (-b + y), (a - b + z - 1), (-a + w)] = [(-a + b + x), (y), (2*a - b + z - 1), (-a + w + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (a)] [2, 1, 3] [(-a + b + x), (-b + y), (a - b + z - 1), (-a + w)] = [(-a + b + x), (-b + y + 1), (a + z - 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(-a + b + x), (y), (2*a - b + z - 1), (-a + w + 1)],[(if (-a + w + 1) = 1 then some 3 else none)])) (true,([(-a + b + x), (-b + y + 1), (a + z - 1), (w)],[(if (-b + y + 1) = 1 then some 1 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [2, 1, 3] [(-a + b + x), (-b + y), (a - b + z - 1), (-a + w)] v1
  have v2 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 4 [2, 2, 3] [(-a + b + x), (y), (a - 2*b + z - 1), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1)] [2, 2, 3] [(-a + b + x), (y), (a - 2*b + z - 1), (-a + w)] = [(-a + b + x), (y), (2*a - b + z - 1), (-a + w + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (a)] [2, 2, 3] [(-a + b + x), (y), (a - 2*b + z - 1), (-a + w)] = [(-a + b + x), (y), (a - b + z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (a - b + z) ≠ 1 := by omega
  have ne2_1 : (y) ≠ 1 := by omega
  have e2 : R (false,([(-a + b + x), (y), (2*a - b + z - 1), (-a + w + 1)],[(if (-a + w + 1) = 1 then some 3 else none)])) (true,([(-a + b + x), (y), (a - b + z), (w)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1] using hE [2, 2, 3] [(-a + b + x), (y), (a - 2*b + z - 1), (-a + w)] v2
  have v3 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 4 [0, 1, 3] [(-a + x), (y - 1), (a - b + z), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(a), (b), (1)] [0, 1, 3] [(-a + x), (y - 1), (a - b + z), (-a + w)] = [(x), (b + y - 1), (a - b + z), (-a + w + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (a)] [0, 1, 3] [(-a + x), (y - 1), (a - b + z), (-a + w)] = [(-a + b + x), (y), (a - b + z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne3_0 : (a - b + z) ≠ 1 := by omega
  have ne3_1 : (y) ≠ 1 := by omega
  have e3 : R (false,([(x), (b + y - 1), (a - b + z), (-a + w + 1)],[(if (-a + w + 1) = 1 then some 3 else none)])) (true,([(-a + b + x), (y), (a - b + z), (w)],[none])) := by
    simpa [state, cL3, cR3, positions, ne3_0, ne3_1] using hE [0, 1, 3] [(-a + x), (y - 1), (a - b + z), (-a + w)] v3
  have v4 : valid [(a), (b), (1)] [(b), (1), (a)] [2] [1] 4 [2, 1, 3] [(x), (y - 1), (-b + z), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(a), (b), (1)] [2, 1, 3] [(x), (y - 1), (-b + z), (-a + w)] = [(x), (b + y - 1), (a - b + z), (-a + w + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (a)] [2, 1, 3] [(x), (y - 1), (-b + z), (-a + w)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (y) ≠ 1 := by omega
  have e4 : R (false,([(x), (b + y - 1), (a - b + z), (-a + w + 1)],[(if (-a + w + 1) = 1 then some 3 else none)])) (true,([(x), (y), (z), (w)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0] using hE [2, 1, 3] [(x), (y - 1), (-b + z), (-a + w)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem gap_large_b (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l i : Int)
    (h0 : 3 ≤ b)
    (h1 : 1 ≤ d)
    (h2 : 0 ≤ l)
    (h3 : 1 ≤ i)
    (h4 : i ≤ 2)
    (h5 : i ≤ d)
    (h6 : 2*d+2 ≤ b)
    (hE : cardEdges R [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3) :
    R (false,([(2*b + d - i), (b + i + l), (b - 1)],[none])) (true,([(2*b + d - i), (b + i + l), (b - 1)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 1, 0] [(b - i - 1), (i + l), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + d), (b), (1)] [0, 1, 0] [(b - i - 1), (i + l), (b - 1)] = [(2*b + d - i), (b + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (b + d)] [0, 1, 0] [(b - i - 1), (i + l), (b - 1)] = [(3*b + d - i - 1), (i + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (2*b + d - i) ≠ 1 := by omega
  have ne0_1 : (b - 1) ≠ 1 := by omega
  have ne0_2 : (i + l + 1) ≠ 1 := by omega
  have e0 : R (false,([(2*b + d - i), (b + i + l), (b - 1)],[none])) (true,([(3*b + d - i - 1), (i + l + 1), (b - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [0, 1, 0] [(b - i - 1), (i + l), (b - 1)] v0
  have v1 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 2, 0] [(b - i - 1), (i + l + 1), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + d), (b), (1)] [0, 2, 0] [(b - i - 1), (i + l + 1), (b - 2)] = [(2*b + d - i), (i + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (b + d)] [0, 2, 0] [(b - i - 1), (i + l + 1), (b - 2)] = [(3*b + d - i - 1), (i + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (2*b + d - i) ≠ 1 := by omega
  have ne1_1 : (b - 1) ≠ 1 := by omega
  have ne1_2 : (i + l + 1) ≠ 1 := by omega
  have e1 : R (false,([(2*b + d - i), (i + l + 1), (2*b - 2)],[none])) (true,([(3*b + d - i - 1), (i + l + 1), (b - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2] using hE [0, 2, 0] [(b - i - 1), (i + l + 1), (b - 2)] v1
  have v2 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 0, 1] [(b + d - i), (i + l), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + d), (b), (1)] [2, 0, 1] [(b + d - i), (i + l), (b - d - 2)] = [(2*b + d - i), (i + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (b + d)] [2, 0, 1] [(b + d - i), (i + l), (b - d - 2)] = [(b + d - i + 1), (b + d + i + l), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (2*b + d - i) ≠ 1 := by omega
  have ne2_1 : (i + l + 1) ≠ 1 := by omega
  have e2 : R (false,([(2*b + d - i), (i + l + 1), (2*b - 2)],[none])) (true,([(b + d - i + 1), (b + d + i + l), (2*b - d - 2)],[(if (b + d - i + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1] using hE [2, 0, 1] [(b + d - i), (i + l), (b - d - 2)] v2
  have v3 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 0, 2] [(d - i), (b + d + i + l), (b - 2*d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + d), (b), (1)] [0, 0, 2] [(d - i), (b + d + i + l), (b - 2*d - 2)] = [(2*b + 2*d - i), (b + d + i + l), (b - 2*d - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (b + d)] [0, 0, 2] [(d - i), (b + d + i + l), (b - 2*d - 2)] = [(b + d - i + 1), (b + d + i + l), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e3 : R (false,([(2*b + 2*d - i), (b + d + i + l), (b - 2*d - 1)],[(if (b - 2*d - 1) = 1 then some 2 else none)])) (true,([(b + d - i + 1), (b + d + i + l), (2*b - d - 2)],[(if (b + d - i + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL3, cR3, positions] using hE [0, 0, 2] [(d - i), (b + d + i + l), (b - 2*d - 2)] v3
  have v4 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 1, 2] [(b + d - i), (d + i + l), (b - 2*d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + d), (b), (1)] [0, 1, 2] [(b + d - i), (d + i + l), (b - 2*d - 2)] = [(2*b + 2*d - i), (b + d + i + l), (b - 2*d - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (b + d)] [0, 1, 2] [(b + d - i), (d + i + l), (b - 2*d - 2)] = [(2*b + d - i), (d + i + l + 1), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e4 : R (false,([(2*b + 2*d - i), (b + d + i + l), (b - 2*d - 1)],[(if (b - 2*d - 1) = 1 then some 2 else none)])) (true,([(2*b + d - i), (d + i + l + 1), (2*b - d - 2)],[(if (d + i + l + 1) = 1 then some 1 else none)])) := by
    simpa [state, cL4, cR4, positions] using hE [0, 1, 2] [(b + d - i), (d + i + l), (b - 2*d - 2)] v4
  have v5 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 1, 0] [(b - i), (d + i + l), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL5 : counts [(b + d), (b), (1)] [2, 1, 0] [(b - i), (d + i + l), (b - d - 2)] = [(b - i + 1), (b + d + i + l), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR5 : counts [(b), (1), (b + d)] [2, 1, 0] [(b - i), (d + i + l), (b - d - 2)] = [(2*b + d - i), (d + i + l + 1), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e5 : R (false,([(b - i + 1), (b + d + i + l), (2*b - 2)],[(if (b - i + 1) = 1 then some 0 else none)])) (true,([(2*b + d - i), (d + i + l + 1), (2*b - d - 2)],[(if (d + i + l + 1) = 1 then some 1 else none)])) := by
    simpa [state, cL5, cR5, positions] using hE [2, 1, 0] [(b - i), (d + i + l), (b - d - 2)] v5
  have v6 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(b - i), (i + l), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL6 : counts [(b + d), (b), (1)] [1, 2, 0] [(b - i), (i + l), (b - 2)] = [(b - i + 1), (b + d + i + l), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR6 : counts [(b), (1), (b + d)] [1, 2, 0] [(b - i), (i + l), (b - 2)] = [(2*b + d - i), (b + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne6_0 : (b - 1) ≠ 1 := by omega
  have e6 : R (false,([(b - i + 1), (b + d + i + l), (2*b - 2)],[(if (b - i + 1) = 1 then some 0 else none)])) (true,([(2*b + d - i), (b + i + l), (b - 1)],[none])) := by
    simpa [state, cL6, cR6, positions, ne6_0] using hE [1, 2, 0] [(b - i), (i + l), (b - 2)] v6
  exact hR.trans (hR.trans (hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)) (hR.symm e5)) (e6)

theorem gap_middle_b (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l i : Int)
    (h0 : 3 ≤ b)
    (h1 : 1 ≤ d)
    (h2 : 0 ≤ l)
    (h3 : 1 ≤ i)
    (h4 : i ≤ 2)
    (h5 : i ≤ d)
    (h6 : d+i+1 ≤ b)
    (h7 : b ≤ d+l+i+1)
    (hE : cardEdges R [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3) :
    R (false,([(2*b + d - i), (b + i + l), (b - 1)],[none])) (true,([(2*b + d - i), (b + i + l), (b - 1)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 1, 1] [(b - i), (i + l - 1), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + d), (b), (1)] [0, 1, 1] [(b - i), (i + l - 1), (b - 1)] = [(2*b + d - i), (b + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (b + d)] [0, 1, 1] [(b - i), (i + l - 1), (b - 1)] = [(2*b - i), (b + d + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (b + d + i + l) ≠ 1 := by omega
  have ne0_1 : (b + i + l) ≠ 1 := by omega
  have ne0_2 : (b - 1) ≠ 1 := by omega
  have e0 : R (false,([(2*b + d - i), (b + i + l), (b - 1)],[none])) (true,([(2*b - i), (b + d + i + l), (b - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [0, 1, 1] [(b - i), (i + l - 1), (b - 1)] v0
  have v1 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(b - d - i), (d + i + l), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + d), (b), (1)] [1, 2, 0] [(b - d - i), (d + i + l), (b - 2)] = [(b - d - i + 1), (b + 2*d + i + l), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (b + d)] [1, 2, 0] [(b - d - i), (d + i + l), (b - 2)] = [(2*b - i), (b + d + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (b + d + i + l) ≠ 1 := by omega
  have ne1_1 : (b - 1) ≠ 1 := by omega
  have e1 : R (false,([(b - d - i + 1), (b + 2*d + i + l), (2*b - 2)],[(if (b - d - i + 1) = 1 then some 0 else none)])) (true,([(2*b - i), (b + d + i + l), (b - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1] using hE [1, 2, 0] [(b - d - i), (d + i + l), (b - 2)] v1
  have v2 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 1, 0] [(b - d - i), (2*d + i + l), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + d), (b), (1)] [2, 1, 0] [(b - d - i), (2*d + i + l), (b - d - 2)] = [(b - d - i + 1), (b + 2*d + i + l), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (b + d)] [2, 1, 0] [(b - d - i), (2*d + i + l), (b - d - 2)] = [(2*b - i), (2*d + i + l + 1), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (2*b - i) ≠ 1 := by omega
  have ne2_1 : (2*d + i + l + 1) ≠ 1 := by omega
  have e2 : R (false,([(b - d - i + 1), (b + 2*d + i + l), (2*b - 2)],[(if (b - d - i + 1) = 1 then some 0 else none)])) (true,([(2*b - i), (2*d + i + l + 1), (2*b - d - 2)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1] using hE [2, 1, 0] [(b - d - i), (2*d + i + l), (b - d - 2)] v2
  have v3 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 0, 0] [(b - d - i - 1), (2*d + i + l + 1), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + d), (b), (1)] [2, 0, 0] [(b - d - i - 1), (2*d + i + l + 1), (b - d - 2)] = [(2*b - d - i), (2*d + i + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (b + d)] [2, 0, 0] [(b - d - i - 1), (2*d + i + l + 1), (b - d - 2)] = [(2*b - i), (2*d + i + l + 1), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne3_0 : (2*b - i) ≠ 1 := by omega
  have ne3_1 : (2*d + i + l + 1) ≠ 1 := by omega
  have e3 : R (false,([(2*b - d - i), (2*d + i + l + 1), (2*b - 2)],[(if (2*b - d - i) = 1 then some 0 else none)])) (true,([(2*b - i), (2*d + i + l + 1), (2*b - d - 2)],[none])) := by
    simpa [state, cL3, cR3, positions, ne3_0, ne3_1] using hE [2, 0, 0] [(b - d - i - 1), (2*d + i + l + 1), (b - d - 2)] v3
  have v4 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(2*b - d - i - 1), (-b + d + i + l + 1), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + d), (b), (1)] [1, 2, 0] [(2*b - d - i - 1), (-b + d + i + l + 1), (b - 2)] = [(2*b - d - i), (2*d + i + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (b + d)] [1, 2, 0] [(2*b - d - i - 1), (-b + d + i + l + 1), (b - 2)] = [(3*b - i - 1), (d + i + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (b - 1) ≠ 1 := by omega
  have ne4_1 : (d + i + l + 1) ≠ 1 := by omega
  have e4 : R (false,([(2*b - d - i), (2*d + i + l + 1), (2*b - 2)],[(if (2*b - d - i) = 1 then some 0 else none)])) (true,([(3*b - i - 1), (d + i + l + 1), (b - 1)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0, ne4_1] using hE [1, 2, 0] [(2*b - d - i - 1), (-b + d + i + l + 1), (b - 2)] v4
  have v5 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 1, 0] [(b - d - i - 1), (d + i + l), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL5 : counts [(b + d), (b), (1)] [0, 1, 0] [(b - d - i - 1), (d + i + l), (b - 1)] = [(2*b - i), (b + d + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR5 : counts [(b), (1), (b + d)] [0, 1, 0] [(b - d - i - 1), (d + i + l), (b - 1)] = [(3*b - i - 1), (d + i + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne5_0 : (b - 1) ≠ 1 := by omega
  have ne5_1 : (d + i + l + 1) ≠ 1 := by omega
  have e5 : R (false,([(2*b - i), (b + d + i + l), (b - 1)],[(if (2*b - i) = 1 then some 0 else none)])) (true,([(3*b - i - 1), (d + i + l + 1), (b - 1)],[none])) := by
    simpa [state, cL5, cR5, positions, ne5_0, ne5_1] using hE [0, 1, 0] [(b - d - i - 1), (d + i + l), (b - 1)] v5
  have v6 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 0] [(b - i - 1), (i + l), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL6 : counts [(b + d), (b), (1)] [1, 0, 0] [(b - i - 1), (i + l), (b - 1)] = [(2*b - i), (b + d + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR6 : counts [(b), (1), (b + d)] [1, 0, 0] [(b - i - 1), (i + l), (b - 1)] = [(2*b + d - i), (b + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne6_0 : (2*b + d - i) ≠ 1 := by omega
  have e6 : R (false,([(2*b - i), (b + d + i + l), (b - 1)],[(if (2*b - i) = 1 then some 0 else none)])) (true,([(2*b + d - i), (b + i + l), (b - 1)],[none])) := by
    simpa [state, cL6, cR6, positions, ne6_0] using hE [1, 0, 0] [(b - i - 1), (i + l), (b - 1)] v6
  exact hR.trans (hR.trans (hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)) (hR.symm e5)) (e6)

theorem gap_small_remainder (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l : Int)
    (h0 : 3 ≤ b)
    (h1 : 1 ≤ d)
    (h2 : 0 ≤ l)
    (h3 : d ≤ l+1)
    (h4 : d+1 ≤ b)
    (hE : cardEdges R [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3) :
    R (false,([(2*b + d - 1), (b + l + 1), (b - 1)],[none])) (true,([(2*b + d - 1), (b + l + 1), (b - 1)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 0] [(b + d - 2), (-d + l + 1), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + d), (b), (1)] [1, 0, 0] [(b + d - 2), (-d + l + 1), (b - 1)] = [(2*b + d - 1), (b + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (b + d)] [1, 0, 0] [(b + d - 2), (-d + l + 1), (b - 1)] = [(2*b + 2*d - 1), (b - d + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (2*b + 2*d - 1) ≠ 1 := by omega
  have ne0_1 : (2*b + d - 1) ≠ 1 := by omega
  have ne0_2 : (b - 1) ≠ 1 := by omega
  have e0 : R (false,([(2*b + d - 1), (b + l + 1), (b - 1)],[none])) (true,([(2*b + 2*d - 1), (b - d + l + 1), (b - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [1, 0, 0] [(b + d - 2), (-d + l + 1), (b - 1)] v0
  have v1 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(b + d - 1), (-d + l + 1), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + d), (b), (1)] [1, 2, 0] [(b + d - 1), (-d + l + 1), (b - 2)] = [(b + d), (b + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (b + d)] [1, 2, 0] [(b + d - 1), (-d + l + 1), (b - 2)] = [(2*b + 2*d - 1), (b - d + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (2*b + 2*d - 1) ≠ 1 := by omega
  have ne1_1 : (b + d) ≠ 1 := by omega
  have ne1_2 : (b + l + 1) ≠ 1 := by omega
  have ne1_3 : (b - 1) ≠ 1 := by omega
  have e1 : R (false,([(b + d), (b + l + 1), (2*b - 2)],[none])) (true,([(2*b + 2*d - 1), (b - d + l + 1), (b - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2, ne1_3] using hE [1, 2, 0] [(b + d - 1), (-d + l + 1), (b - 2)] v1
  have v2 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 2, 1] [0, (b + l), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + d), (b), (1)] [0, 2, 1] [0, (b + l), (b - 2)] = [(b + d), (b + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (b + d)] [0, 2, 1] [0, (b + l), (b - 2)] = [(b), (2*b + d + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (b) ≠ 1 := by omega
  have ne2_1 : (b + d) ≠ 1 := by omega
  have ne2_2 : (b + l + 1) ≠ 1 := by omega
  have ne2_3 : (b - 1) ≠ 1 := by omega
  have e2 : R (false,([(b + d), (b + l + 1), (2*b - 2)],[none])) (true,([(b), (2*b + d + l), (b - 1)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1, ne2_2, ne2_3] using hE [0, 2, 1] [0, (b + l), (b - 2)] v2
  have v3 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 1] [(b - 1), (l), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + d), (b), (1)] [1, 0, 1] [(b - 1), (l), (b - 1)] = [(2*b - 1), (b + d + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (b + d)] [1, 0, 1] [(b - 1), (l), (b - 1)] = [(b), (2*b + d + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne3_0 : (2*b - 1) ≠ 1 := by omega
  have ne3_1 : (b) ≠ 1 := by omega
  have ne3_2 : (b + d + l + 1) ≠ 1 := by omega
  have ne3_3 : (b - 1) ≠ 1 := by omega
  have e3 : R (false,([(2*b - 1), (b + d + l + 1), (b - 1)],[none])) (true,([(b), (2*b + d + l), (b - 1)],[none])) := by
    simpa [state, cL3, cR3, positions, ne3_0, ne3_1, ne3_2, ne3_3] using hE [1, 0, 1] [(b - 1), (l), (b - 1)] v3
  have v4 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 0] [(b - 2), (l + 1), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + d), (b), (1)] [1, 0, 0] [(b - 2), (l + 1), (b - 1)] = [(2*b - 1), (b + d + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (b + d)] [1, 0, 0] [(b - 2), (l + 1), (b - 1)] = [(2*b + d - 1), (b + l + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (2*b + d - 1) ≠ 1 := by omega
  have ne4_1 : (2*b - 1) ≠ 1 := by omega
  have ne4_2 : (b + d + l + 1) ≠ 1 := by omega
  have e4 : R (false,([(2*b - 1), (b + d + l + 1), (b - 1)],[none])) (true,([(2*b + d - 1), (b + l + 1), (b - 1)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0, ne4_1, ne4_2] using hE [1, 0, 0] [(b - 2), (l + 1), (b - 1)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem gap_second_endpoint (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l i : Int)
    (h0 : 3 ≤ b)
    (h1 : 1 ≤ d)
    (h2 : 0 ≤ l)
    (h3 : 1 ≤ i)
    (h4 : i ≤ 2)
    (h5 : i ≤ d)
    (h6 : d ≤ l+i)
    (h7 : d+2 ≤ b)
    (hE : cardEdges R [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3) :
    R (false,([(2*b + d - i), (b + i + l), (b - 1)],[none])) (true,([(2*b + d - i), (b + i + l), (b - 1)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 0] [(b + d - i - 1), (-d + i + l), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + d), (b), (1)] [1, 0, 0] [(b + d - i - 1), (-d + i + l), (b - 1)] = [(2*b + d - i), (b + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (b + d)] [1, 0, 0] [(b + d - i - 1), (-d + i + l), (b - 1)] = [(2*b + 2*d - i), (b - d + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (2*b + 2*d - i) ≠ 1 := by omega
  have ne0_1 : (2*b + d - i) ≠ 1 := by omega
  have ne0_2 : (b - 1) ≠ 1 := by omega
  have e0 : R (false,([(2*b + d - i), (b + i + l), (b - 1)],[none])) (true,([(2*b + 2*d - i), (b - d + i + l), (b - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [1, 0, 0] [(b + d - i - 1), (-d + i + l), (b - 1)] v0
  have v1 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(b + d - i), (-d + i + l), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + d), (b), (1)] [1, 2, 0] [(b + d - i), (-d + i + l), (b - 2)] = [(b + d - i + 1), (b + i + l), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (b + d)] [1, 2, 0] [(b + d - i), (-d + i + l), (b - 2)] = [(2*b + 2*d - i), (b - d + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (2*b + 2*d - i) ≠ 1 := by omega
  have ne1_1 : (b - 1) ≠ 1 := by omega
  have e1 : R (false,([(b + d - i + 1), (b + i + l), (2*b - 2)],[(if (b + d - i + 1) = 1 then some 0 else none)])) (true,([(2*b + 2*d - i), (b - d + i + l), (b - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1] using hE [1, 2, 0] [(b + d - i), (-d + i + l), (b - 2)] v1
  have v2 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 0, 0] [(d - i), (b + i + l), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + d), (b), (1)] [2, 0, 0] [(d - i), (b + i + l), (b - d - 2)] = [(b + d - i + 1), (b + i + l), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (b + d)] [2, 0, 0] [(d - i), (b + i + l), (b - d - 2)] = [(b + 2*d - i + 1), (b + i + l), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e2 : R (false,([(b + d - i + 1), (b + i + l), (2*b - 2)],[(if (b + d - i + 1) = 1 then some 0 else none)])) (true,([(b + 2*d - i + 1), (b + i + l), (2*b - d - 2)],[(if (b + 2*d - i + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL2, cR2, positions] using hE [2, 0, 0] [(d - i), (b + i + l), (b - d - 2)] v2
  have v3 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 0, 1] [(b + 2*d - i), (-d + i + l), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + d), (b), (1)] [2, 0, 1] [(b + 2*d - i), (-d + i + l), (b - d - 2)] = [(2*b + 2*d - i), (-d + i + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (b + d)] [2, 0, 1] [(b + 2*d - i), (-d + i + l), (b - d - 2)] = [(b + 2*d - i + 1), (b + i + l), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e3 : R (false,([(2*b + 2*d - i), (-d + i + l + 1), (2*b - 2)],[(if (-d + i + l + 1) = 1 then some 1 else none)])) (true,([(b + 2*d - i + 1), (b + i + l), (2*b - d - 2)],[(if (b + 2*d - i + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL3, cR3, positions] using hE [2, 0, 1] [(b + 2*d - i), (-d + i + l), (b - d - 2)] v3
  have v4 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 2, 1] [(b + d - i), (-d + i + l), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + d), (b), (1)] [0, 2, 1] [(b + d - i), (-d + i + l), (b - 2)] = [(2*b + 2*d - i), (-d + i + l + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (b + d)] [0, 2, 1] [(b + d - i), (-d + i + l), (b - 2)] = [(2*b + d - i), (b + i + l), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (b - 1) ≠ 1 := by omega
  have e4 : R (false,([(2*b + 2*d - i), (-d + i + l + 1), (2*b - 2)],[(if (-d + i + l + 1) = 1 then some 1 else none)])) (true,([(2*b + d - i), (b + i + l), (b - 1)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0] using hE [0, 2, 1] [(b + d - i), (-d + i + l), (b - 2)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem gap_exact_middle (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (d l : Int)
    (h0 : 2 ≤ d)
    (h1 : 0 ≤ l)
    (hE : cardEdges R [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3) :
    R (false,([(5*d + 1), (2*d + l + 2), (2*d)],[none])) (true,([(5*d + 1), (2*d + l + 2), (2*d)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [0, 1, 1] [(2*d), (l), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(3*d + 1), (2*d + 1), (1)] [0, 1, 1] [(2*d), (l), (2*d)] = [(5*d + 1), (2*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(2*d + 1), (1), (3*d + 1)] [0, 1, 1] [(2*d), (l), (2*d)] = [(4*d + 1), (3*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (2*d + l + 2) ≠ 1 := by omega
  have ne0_1 : (3*d + l + 2) ≠ 1 := by omega
  have ne0_2 : (4*d + 1) ≠ 1 := by omega
  have e0 : R (false,([(5*d + 1), (2*d + l + 2), (2*d)],[none])) (true,([(4*d + 1), (3*d + l + 2), (2*d)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [0, 1, 1] [(2*d), (l), (2*d)] v0
  have v1 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [1, 0, 0] [(d - 1), (d + l + 1), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(3*d + 1), (2*d + 1), (1)] [1, 0, 0] [(d - 1), (d + l + 1), (2*d)] = [(3*d + 1), (4*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(2*d + 1), (1), (3*d + 1)] [1, 0, 0] [(d - 1), (d + l + 1), (2*d)] = [(4*d + 1), (3*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (3*d + 1) ≠ 1 := by omega
  have ne1_1 : (3*d + l + 2) ≠ 1 := by omega
  have ne1_2 : (4*d + 1) ≠ 1 := by omega
  have ne1_3 : (4*d + l + 2) ≠ 1 := by omega
  have e1 : R (false,([(3*d + 1), (4*d + l + 2), (2*d)],[none])) (true,([(4*d + 1), (3*d + l + 2), (2*d)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2, ne1_3] using hE [1, 0, 0] [(d - 1), (d + l + 1), (2*d)] v1
  have v2 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [0, 1, 1] [0, (2*d + l), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(3*d + 1), (2*d + 1), (1)] [0, 1, 1] [0, (2*d + l), (2*d)] = [(3*d + 1), (4*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(2*d + 1), (1), (3*d + 1)] [0, 1, 1] [0, (2*d + l), (2*d)] = [(2*d + 1), (5*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (2*d + 1) ≠ 1 := by omega
  have ne2_1 : (3*d + 1) ≠ 1 := by omega
  have ne2_2 : (4*d + l + 2) ≠ 1 := by omega
  have ne2_3 : (5*d + l + 2) ≠ 1 := by omega
  have e2 : R (false,([(3*d + 1), (4*d + l + 2), (2*d)],[none])) (true,([(2*d + 1), (5*d + l + 2), (2*d)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1, ne2_2, ne2_3] using hE [0, 1, 1] [0, (2*d + l), (2*d)] v2
  have v3 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [1, 0, 1] [(2*d), (l), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(3*d + 1), (2*d + 1), (1)] [1, 0, 1] [(2*d), (l), (2*d)] = [(4*d + 1), (3*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(2*d + 1), (1), (3*d + 1)] [1, 0, 1] [(2*d), (l), (2*d)] = [(2*d + 1), (5*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne3_0 : (2*d + 1) ≠ 1 := by omega
  have ne3_1 : (3*d + l + 2) ≠ 1 := by omega
  have ne3_2 : (4*d + 1) ≠ 1 := by omega
  have ne3_3 : (5*d + l + 2) ≠ 1 := by omega
  have e3 : R (false,([(4*d + 1), (3*d + l + 2), (2*d)],[none])) (true,([(2*d + 1), (5*d + l + 2), (2*d)],[none])) := by
    simpa [state, cL3, cR3, positions, ne3_0, ne3_1, ne3_2, ne3_3] using hE [1, 0, 1] [(2*d), (l), (2*d)] v3
  have v4 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [1, 0, 0] [(2*d - 1), (l + 1), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(3*d + 1), (2*d + 1), (1)] [1, 0, 0] [(2*d - 1), (l + 1), (2*d)] = [(4*d + 1), (3*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(2*d + 1), (1), (3*d + 1)] [1, 0, 0] [(2*d - 1), (l + 1), (2*d)] = [(5*d + 1), (2*d + l + 2), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (3*d + l + 2) ≠ 1 := by omega
  have ne4_1 : (4*d + 1) ≠ 1 := by omega
  have ne4_2 : (5*d + 1) ≠ 1 := by omega
  have e4 : R (false,([(4*d + 1), (3*d + l + 2), (2*d)],[none])) (true,([(5*d + 1), (2*d + l + 2), (2*d)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0, ne4_1, ne4_2] using hE [1, 0, 0] [(2*d - 1), (l + 1), (2*d)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem gapB_large_b (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l i : Int)
    (h0 : 3 ≤ b)
    (h1 : 1 ≤ d)
    (h2 : 0 ≤ l)
    (h3 : 1 ≤ i)
    (h4 : i ≤ 2)
    (h5 : i ≤ d)
    (h6 : 2*d+2 ≤ b)
    (hE : cardEdges R [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3) :
    R (false,([(2*b + i + l - 1), (b + d - i + 1), (b - 1)],[none])) (true,([(2*b + i + l - 1), (b + d - i + 1), (b - 1)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 1, 0] [(b - d + i + l - 2), (d - i + 1), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + d), (b), (1)] [0, 1, 0] [(b - d + i + l - 2), (d - i + 1), (b - 1)] = [(2*b + i + l - 1), (b + d - i + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (b + d)] [0, 1, 0] [(b - d + i + l - 2), (d - i + 1), (b - 1)] = [(3*b + i + l - 2), (d - i + 2), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (2*b + i + l - 1) ≠ 1 := by omega
  have ne0_1 : (b - 1) ≠ 1 := by omega
  have ne0_2 : (d - i + 2) ≠ 1 := by omega
  have e0 : R (false,([(2*b + i + l - 1), (b + d - i + 1), (b - 1)],[none])) (true,([(3*b + i + l - 2), (d - i + 2), (b - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [0, 1, 0] [(b - d + i + l - 2), (d - i + 1), (b - 1)] v0
  have v1 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 2, 0] [(b - d + i + l - 2), (d - i + 2), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + d), (b), (1)] [0, 2, 0] [(b - d + i + l - 2), (d - i + 2), (b - 2)] = [(2*b + i + l - 1), (d - i + 2), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (b + d)] [0, 2, 0] [(b - d + i + l - 2), (d - i + 2), (b - 2)] = [(3*b + i + l - 2), (d - i + 2), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (2*b + i + l - 1) ≠ 1 := by omega
  have ne1_1 : (b - 1) ≠ 1 := by omega
  have ne1_2 : (d - i + 2) ≠ 1 := by omega
  have e1 : R (false,([(2*b + i + l - 1), (d - i + 2), (2*b - 2)],[none])) (true,([(3*b + i + l - 2), (d - i + 2), (b - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2] using hE [0, 2, 0] [(b - d + i + l - 2), (d - i + 2), (b - 2)] v1
  have v2 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 0, 1] [(b + i + l - 1), (d - i + 1), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + d), (b), (1)] [2, 0, 1] [(b + i + l - 1), (d - i + 1), (b - d - 2)] = [(2*b + i + l - 1), (d - i + 2), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (b + d)] [2, 0, 1] [(b + i + l - 1), (d - i + 1), (b - d - 2)] = [(b + i + l), (b + 2*d - i + 1), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (2*b + i + l - 1) ≠ 1 := by omega
  have ne2_1 : (d - i + 2) ≠ 1 := by omega
  have e2 : R (false,([(2*b + i + l - 1), (d - i + 2), (2*b - 2)],[none])) (true,([(b + i + l), (b + 2*d - i + 1), (2*b - d - 2)],[(if (b + i + l) = 1 then some 0 else none)])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1] using hE [2, 0, 1] [(b + i + l - 1), (d - i + 1), (b - d - 2)] v2
  have v3 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 0, 2] [(i + l - 1), (b + 2*d - i + 1), (b - 2*d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + d), (b), (1)] [0, 0, 2] [(i + l - 1), (b + 2*d - i + 1), (b - 2*d - 2)] = [(2*b + d + i + l - 1), (b + 2*d - i + 1), (b - 2*d - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (b + d)] [0, 0, 2] [(i + l - 1), (b + 2*d - i + 1), (b - 2*d - 2)] = [(b + i + l), (b + 2*d - i + 1), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e3 : R (false,([(2*b + d + i + l - 1), (b + 2*d - i + 1), (b - 2*d - 1)],[(if (b - 2*d - 1) = 1 then some 2 else none)])) (true,([(b + i + l), (b + 2*d - i + 1), (2*b - d - 2)],[(if (b + i + l) = 1 then some 0 else none)])) := by
    simpa [state, cL3, cR3, positions] using hE [0, 0, 2] [(i + l - 1), (b + 2*d - i + 1), (b - 2*d - 2)] v3
  have v4 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 1, 2] [(b + i + l - 1), (2*d - i + 1), (b - 2*d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + d), (b), (1)] [0, 1, 2] [(b + i + l - 1), (2*d - i + 1), (b - 2*d - 2)] = [(2*b + d + i + l - 1), (b + 2*d - i + 1), (b - 2*d - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (b + d)] [0, 1, 2] [(b + i + l - 1), (2*d - i + 1), (b - 2*d - 2)] = [(2*b + i + l - 1), (2*d - i + 2), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e4 : R (false,([(2*b + d + i + l - 1), (b + 2*d - i + 1), (b - 2*d - 1)],[(if (b - 2*d - 1) = 1 then some 2 else none)])) (true,([(2*b + i + l - 1), (2*d - i + 2), (2*b - d - 2)],[(if (2*d - i + 2) = 1 then some 1 else none)])) := by
    simpa [state, cL4, cR4, positions] using hE [0, 1, 2] [(b + i + l - 1), (2*d - i + 1), (b - 2*d - 2)] v4
  have v5 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 1, 0] [(b - d + i + l - 1), (2*d - i + 1), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL5 : counts [(b + d), (b), (1)] [2, 1, 0] [(b - d + i + l - 1), (2*d - i + 1), (b - d - 2)] = [(b - d + i + l), (b + 2*d - i + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR5 : counts [(b), (1), (b + d)] [2, 1, 0] [(b - d + i + l - 1), (2*d - i + 1), (b - d - 2)] = [(2*b + i + l - 1), (2*d - i + 2), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e5 : R (false,([(b - d + i + l), (b + 2*d - i + 1), (2*b - 2)],[(if (b - d + i + l) = 1 then some 0 else none)])) (true,([(2*b + i + l - 1), (2*d - i + 2), (2*b - d - 2)],[(if (2*d - i + 2) = 1 then some 1 else none)])) := by
    simpa [state, cL5, cR5, positions] using hE [2, 1, 0] [(b - d + i + l - 1), (2*d - i + 1), (b - d - 2)] v5
  have v6 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(b - d + i + l - 1), (d - i + 1), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL6 : counts [(b + d), (b), (1)] [1, 2, 0] [(b - d + i + l - 1), (d - i + 1), (b - 2)] = [(b - d + i + l), (b + 2*d - i + 1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR6 : counts [(b), (1), (b + d)] [1, 2, 0] [(b - d + i + l - 1), (d - i + 1), (b - 2)] = [(2*b + i + l - 1), (b + d - i + 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne6_0 : (b - 1) ≠ 1 := by omega
  have e6 : R (false,([(b - d + i + l), (b + 2*d - i + 1), (2*b - 2)],[(if (b - d + i + l) = 1 then some 0 else none)])) (true,([(2*b + i + l - 1), (b + d - i + 1), (b - 1)],[none])) := by
    simpa [state, cL6, cR6, positions, ne6_0] using hE [1, 2, 0] [(b - d + i + l - 1), (d - i + 1), (b - 2)] v6
  exact hR.trans (hR.trans (hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)) (hR.symm e5)) (e6)

theorem gapB_first_endpoint (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l : Int)
    (h0 : 3 ≤ b)
    (h1 : 1 ≤ d)
    (h2 : 0 ≤ l)
    (h3 : d+2 ≤ b)
    (hE : cardEdges R [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3) :
    R (false,([(2*b + l), (b + d), (b - 1)],[none])) (true,([(2*b + l), (b + d), (b - 1)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 0] [(b + l - 1), 0, (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + d), (b), (1)] [1, 0, 0] [(b + l - 1), 0, (b - 1)] = [(2*b + l), (b + d), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (b + d)] [1, 0, 0] [(b + l - 1), 0, (b - 1)] = [(2*b + d + l), (b), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (2*b + d + l) ≠ 1 := by omega
  have ne0_1 : (2*b + l) ≠ 1 := by omega
  have ne0_2 : (b - 1) ≠ 1 := by omega
  have e0 : R (false,([(2*b + l), (b + d), (b - 1)],[none])) (true,([(2*b + d + l), (b), (b - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [1, 0, 0] [(b + l - 1), 0, (b - 1)] v0
  have v1 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(b + l), 0, (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + d), (b), (1)] [1, 2, 0] [(b + l), 0, (b - 2)] = [(b + l + 1), (b + d), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (b + d)] [1, 2, 0] [(b + l), 0, (b - 2)] = [(2*b + d + l), (b), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (2*b + d + l) ≠ 1 := by omega
  have ne1_1 : (b - 1) ≠ 1 := by omega
  have e1 : R (false,([(b + l + 1), (b + d), (2*b - 2)],[(if (b + l + 1) = 1 then some 0 else none)])) (true,([(2*b + d + l), (b), (b - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1] using hE [1, 2, 0] [(b + l), 0, (b - 2)] v1
  have v2 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 0, 0] [(l), (b + d), (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + d), (b), (1)] [2, 0, 0] [(l), (b + d), (b - d - 2)] = [(b + l + 1), (b + d), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (b + d)] [2, 0, 0] [(l), (b + d), (b - d - 2)] = [(b + d + l + 1), (b + d), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e2 : R (false,([(b + l + 1), (b + d), (2*b - 2)],[(if (b + l + 1) = 1 then some 0 else none)])) (true,([(b + d + l + 1), (b + d), (2*b - d - 2)],[(if (b + d + l + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL2, cR2, positions] using hE [2, 0, 0] [(l), (b + d), (b - d - 2)] v2
  have v3 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [2, 0, 1] [(b + d + l), 0, (b - d - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + d), (b), (1)] [2, 0, 1] [(b + d + l), 0, (b - d - 2)] = [(2*b + d + l), (1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (b + d)] [2, 0, 1] [(b + d + l), 0, (b - d - 2)] = [(b + d + l + 1), (b + d), (2*b - d - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e3 : R (false,([(2*b + d + l), (1), (2*b - 2)],[(if (1) = 1 then some 1 else none)])) (true,([(b + d + l + 1), (b + d), (2*b - d - 2)],[(if (b + d + l + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL3, cR3, positions] using hE [2, 0, 1] [(b + d + l), 0, (b - d - 2)] v3
  have v4 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 2, 1] [(b + l), 0, (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + d), (b), (1)] [0, 2, 1] [(b + l), 0, (b - 2)] = [(2*b + d + l), (1), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (b + d)] [0, 2, 1] [(b + l), 0, (b - 2)] = [(2*b + l), (b + d), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (b - 1) ≠ 1 := by omega
  have e4 : R (false,([(2*b + d + l), (1), (2*b - 2)],[(if (1) = 1 then some 1 else none)])) (true,([(2*b + l), (b + d), (b - 1)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0] using hE [0, 2, 1] [(b + l), 0, (b - 2)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem gapB_small_remainder (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l : Int)
    (h0 : 3 ≤ b)
    (h1 : 1 ≤ d)
    (h2 : 0 ≤ l)
    (h3 : d ≤ l+1)
    (h4 : d+1 ≤ b)
    (hE : cardEdges R [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3) :
    R (false,([(2*b + l), (b + d), (b - 1)],[none])) (true,([(2*b + l), (b + d), (b - 1)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 0] [(b + l - 1), 0, (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + d), (b), (1)] [1, 0, 0] [(b + l - 1), 0, (b - 1)] = [(2*b + l), (b + d), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (b + d)] [1, 0, 0] [(b + l - 1), 0, (b - 1)] = [(2*b + d + l), (b), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (2*b + d + l) ≠ 1 := by omega
  have ne0_1 : (2*b + l) ≠ 1 := by omega
  have ne0_2 : (b - 1) ≠ 1 := by omega
  have e0 : R (false,([(2*b + l), (b + d), (b - 1)],[none])) (true,([(2*b + d + l), (b), (b - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [1, 0, 0] [(b + l - 1), 0, (b - 1)] v0
  have v1 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 2, 0] [(b + l), 0, (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + d), (b), (1)] [1, 2, 0] [(b + l), 0, (b - 2)] = [(b + l + 1), (b + d), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (b + d)] [1, 2, 0] [(b + l), 0, (b - 2)] = [(2*b + d + l), (b), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (2*b + d + l) ≠ 1 := by omega
  have ne1_1 : (b + d) ≠ 1 := by omega
  have ne1_2 : (b + l + 1) ≠ 1 := by omega
  have ne1_3 : (b - 1) ≠ 1 := by omega
  have e1 : R (false,([(b + l + 1), (b + d), (2*b - 2)],[none])) (true,([(2*b + d + l), (b), (b - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2, ne1_3] using hE [1, 2, 0] [(b + l), 0, (b - 2)] v1
  have v2 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [0, 2, 1] [(-d + l + 1), (b + d - 1), (b - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + d), (b), (1)] [0, 2, 1] [(-d + l + 1), (b + d - 1), (b - 2)] = [(b + l + 1), (b + d), (2*b - 2)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (b + d)] [0, 2, 1] [(-d + l + 1), (b + d - 1), (b - 2)] = [(b - d + l + 1), (2*b + 2*d - 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (b + d) ≠ 1 := by omega
  have ne2_1 : (b + l + 1) ≠ 1 := by omega
  have ne2_2 : (b - 1) ≠ 1 := by omega
  have ne2_3 : (b - d + l + 1) ≠ 1 := by omega
  have e2 : R (false,([(b + l + 1), (b + d), (2*b - 2)],[none])) (true,([(b - d + l + 1), (2*b + 2*d - 1), (b - 1)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1, ne2_2, ne2_3] using hE [0, 2, 1] [(-d + l + 1), (b + d - 1), (b - 2)] v2
  have v3 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 1] [(b - d + l), (d - 1), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + d), (b), (1)] [1, 0, 1] [(b - d + l), (d - 1), (b - 1)] = [(2*b - d + l), (b + 2*d), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(b), (1), (b + d)] [1, 0, 1] [(b - d + l), (d - 1), (b - 1)] = [(b - d + l + 1), (2*b + 2*d - 1), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne3_0 : (2*b - d + l) ≠ 1 := by omega
  have ne3_1 : (b + 2*d) ≠ 1 := by omega
  have ne3_2 : (b - 1) ≠ 1 := by omega
  have ne3_3 : (b - d + l + 1) ≠ 1 := by omega
  have e3 : R (false,([(2*b - d + l), (b + 2*d), (b - 1)],[none])) (true,([(b - d + l + 1), (2*b + 2*d - 1), (b - 1)],[none])) := by
    simpa [state, cL3, cR3, positions, ne3_0, ne3_1, ne3_2, ne3_3] using hE [1, 0, 1] [(b - d + l), (d - 1), (b - 1)] v3
  have v4 : valid [(b + d), (b), (1)] [(b), (1), (b + d)] [2] [1] 3 [1, 0, 0] [(b - d + l - 1), (d), (b - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + d), (b), (1)] [1, 0, 0] [(b - d + l - 1), (d), (b - 1)] = [(2*b - d + l), (b + 2*d), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(b), (1), (b + d)] [1, 0, 0] [(b - d + l - 1), (d), (b - 1)] = [(2*b + l), (b + d), (b - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (2*b + l) ≠ 1 := by omega
  have ne4_1 : (2*b - d + l) ≠ 1 := by omega
  have ne4_2 : (b + 2*d) ≠ 1 := by omega
  have e4 : R (false,([(2*b - d + l), (b + 2*d), (b - 1)],[none])) (true,([(2*b + l), (b + d), (b - 1)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0, ne4_1, ne4_2] using hE [1, 0, 0] [(b - d + l - 1), (d), (b - 1)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem gapB_exact_middle (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (d l : Int)
    (h0 : 2 ≤ d)
    (h1 : 0 ≤ l)
    (h2 : d ≤ l+2)
    (hE : cardEdges R [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3) :
    R (false,([(4*d + l + 3), (3*d), (2*d)],[none])) (true,([(4*d + l + 3), (3*d), (2*d)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [0, 1, 1] [(d + l + 2), (d - 2), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(3*d + 1), (2*d + 1), (1)] [0, 1, 1] [(d + l + 2), (d - 2), (2*d)] = [(4*d + l + 3), (3*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(2*d + 1), (1), (3*d + 1)] [0, 1, 1] [(d + l + 2), (d - 2), (2*d)] = [(3*d + l + 3), (4*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (3*d) ≠ 1 := by omega
  have ne0_1 : (3*d + l + 3) ≠ 1 := by omega
  have ne0_2 : (4*d) ≠ 1 := by omega
  have e0 : R (false,([(4*d + l + 3), (3*d), (2*d)],[none])) (true,([(3*d + l + 3), (4*d), (2*d)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [0, 1, 1] [(d + l + 2), (d - 2), (2*d)] v0
  have v1 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [1, 0, 0] [(l + 1), (2*d - 1), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(3*d + 1), (2*d + 1), (1)] [1, 0, 0] [(l + 1), (2*d - 1), (2*d)] = [(2*d + l + 3), (5*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(2*d + 1), (1), (3*d + 1)] [1, 0, 0] [(l + 1), (2*d - 1), (2*d)] = [(3*d + l + 3), (4*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (2*d + l + 3) ≠ 1 := by omega
  have ne1_1 : (3*d + l + 3) ≠ 1 := by omega
  have ne1_2 : (4*d) ≠ 1 := by omega
  have ne1_3 : (5*d) ≠ 1 := by omega
  have e1 : R (false,([(2*d + l + 3), (5*d), (2*d)],[none])) (true,([(3*d + l + 3), (4*d), (2*d)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2, ne1_3] using hE [1, 0, 0] [(l + 1), (2*d - 1), (2*d)] v1
  have v2 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [0, 1, 1] [(-d + l + 2), (3*d - 2), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(3*d + 1), (2*d + 1), (1)] [0, 1, 1] [(-d + l + 2), (3*d - 2), (2*d)] = [(2*d + l + 3), (5*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(2*d + 1), (1), (3*d + 1)] [0, 1, 1] [(-d + l + 2), (3*d - 2), (2*d)] = [(d + l + 3), (6*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (2*d + l + 3) ≠ 1 := by omega
  have ne2_1 : (5*d) ≠ 1 := by omega
  have ne2_2 : (6*d) ≠ 1 := by omega
  have ne2_3 : (d + l + 3) ≠ 1 := by omega
  have e2 : R (false,([(2*d + l + 3), (5*d), (2*d)],[none])) (true,([(d + l + 3), (6*d), (2*d)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1, ne2_2, ne2_3] using hE [0, 1, 1] [(-d + l + 2), (3*d - 2), (2*d)] v2
  have v3 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [1, 0, 1] [(d + l + 2), (d - 2), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(3*d + 1), (2*d + 1), (1)] [1, 0, 1] [(d + l + 2), (d - 2), (2*d)] = [(3*d + l + 3), (4*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(2*d + 1), (1), (3*d + 1)] [1, 0, 1] [(d + l + 2), (d - 2), (2*d)] = [(d + l + 3), (6*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne3_0 : (3*d + l + 3) ≠ 1 := by omega
  have ne3_1 : (4*d) ≠ 1 := by omega
  have ne3_2 : (6*d) ≠ 1 := by omega
  have ne3_3 : (d + l + 3) ≠ 1 := by omega
  have e3 : R (false,([(3*d + l + 3), (4*d), (2*d)],[none])) (true,([(d + l + 3), (6*d), (2*d)],[none])) := by
    simpa [state, cL3, cR3, positions, ne3_0, ne3_1, ne3_2, ne3_3] using hE [1, 0, 1] [(d + l + 2), (d - 2), (2*d)] v3
  have v4 : valid [(3*d + 1), (2*d + 1), (1)] [(2*d + 1), (1), (3*d + 1)] [2] [1] 3 [1, 0, 0] [(d + l + 1), (d - 1), (2*d)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(3*d + 1), (2*d + 1), (1)] [1, 0, 0] [(d + l + 1), (d - 1), (2*d)] = [(3*d + l + 3), (4*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(2*d + 1), (1), (3*d + 1)] [1, 0, 0] [(d + l + 1), (d - 1), (2*d)] = [(4*d + l + 3), (3*d), (2*d)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (3*d + l + 3) ≠ 1 := by omega
  have ne4_1 : (4*d) ≠ 1 := by omega
  have ne4_2 : (4*d + l + 3) ≠ 1 := by omega
  have e4 : R (false,([(3*d + l + 3), (4*d), (2*d)],[none])) (true,([(4*d + l + 3), (3*d), (2*d)],[none])) := by
    simpa [state, cL4, cR4, positions, ne4_0, ne4_1, ne4_2] using hE [1, 0, 0] [(d + l + 1), (d - 1), (2*d)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem a_swap_triangle (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : a ≤ x)
    (h3 : 2 ≤ y)
    (h4 : a ≤ z)
    (hE : cardEdges R [(a), (1), (b)] [(1), (a), (b)] [1] [0] 3) :
    R (false,([(x), (y), (z)],[none])) (true,([(x), (y), (z)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (1), (b)] [(1), (a), (b)] [1] [0] 3 [0, 1, 2] [(-a + x), (y - 1), (-b + z)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (1), (b)] [0, 1, 2] [(-a + x), (y - 1), (-b + z)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (a), (b)] [0, 1, 2] [(-a + x), (y - 1), (-b + z)] = [(-a + x + 1), (a + y - 1), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (y) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z)],[none])) (true,([(-a + x + 1), (a + y - 1), (z)],[(if (-a + x + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0] using hE [0, 1, 2] [(-a + x), (y - 1), (-b + z)] v0
  have v1 : valid [(a), (1), (b)] [(1), (a), (b)] [1] [0] 3 [0, 2, 1] [(-a + x), (a - b + y - 1), (-a + z)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (1), (b)] [0, 2, 1] [(-a + x), (a - b + y - 1), (-a + z)] = [(x), (a + y - 1), (-a + z + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (a), (b)] [0, 2, 1] [(-a + x), (a - b + y - 1), (-a + z)] = [(-a + x + 1), (a + y - 1), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(x), (a + y - 1), (-a + z + 1)],[(if (-a + z + 1) = 1 then some 2 else none)])) (true,([(-a + x + 1), (a + y - 1), (z)],[(if (-a + x + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [0, 2, 1] [(-a + x), (a - b + y - 1), (-a + z)] v1
  have v2 : valid [(a), (1), (b)] [(1), (a), (b)] [1] [0] 3 [1, 2, 0] [(-b + x), (y - 1), (-a + z)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (1), (b)] [1, 2, 0] [(-b + x), (y - 1), (-a + z)] = [(x), (a + y - 1), (-a + z + 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (a), (b)] [1, 2, 0] [(-b + x), (y - 1), (-a + z)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (y) ≠ 1 := by omega
  have e2 : R (false,([(x), (a + y - 1), (-a + z + 1)],[(if (-a + z + 1) = 1 then some 2 else none)])) (true,([(x), (y), (z)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0] using hE [1, 2, 0] [(-b + x), (y - 1), (-a + z)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem b_swap_triangle (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z w : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : b ≤ x)
    (h3 : 2 ≤ y)
    (h4 : b ≤ z)
    (h5 : a ≤ w)
    (hE : cardEdges R [(b), (1), (a)] [(1), (b), (a)] [1] [0] 4) :
    R (false,([(x), (y), (z), (w)],[none])) (true,([(x), (y), (z), (w)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b), (1), (a)] [(1), (b), (a)] [1] [0] 4 [0, 1, 3] [(-b + x), (y - 1), (z), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b), (1), (a)] [0, 1, 3] [(-b + x), (y - 1), (z), (-a + w)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (b), (a)] [0, 1, 3] [(-b + x), (y - 1), (z), (-a + w)] = [(-b + x + 1), (b + y - 1), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (y) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z), (w)],[none])) (true,([(-b + x + 1), (b + y - 1), (z), (w)],[(if (-b + x + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0] using hE [0, 1, 3] [(-b + x), (y - 1), (z), (-a + w)] v0
  have v1 : valid [(b), (1), (a)] [(1), (b), (a)] [1] [0] 4 [0, 2, 3] [(-b + x), (b + y - 1), (-b + z), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b), (1), (a)] [0, 2, 3] [(-b + x), (b + y - 1), (-b + z), (-a + w)] = [(x), (b + y - 1), (-b + z + 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (b), (a)] [0, 2, 3] [(-b + x), (b + y - 1), (-b + z), (-a + w)] = [(-b + x + 1), (b + y - 1), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(x), (b + y - 1), (-b + z + 1), (w)],[(if (-b + z + 1) = 1 then some 2 else none)])) (true,([(-b + x + 1), (b + y - 1), (z), (w)],[(if (-b + x + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [0, 2, 3] [(-b + x), (b + y - 1), (-b + z), (-a + w)] v1
  have v2 : valid [(b), (1), (a)] [(1), (b), (a)] [1] [0] 4 [1, 2, 3] [(x), (y - 1), (-b + z), (-a + w)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b), (1), (a)] [1, 2, 3] [(x), (y - 1), (-b + z), (-a + w)] = [(x), (b + y - 1), (-b + z + 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (b), (a)] [1, 2, 3] [(x), (y - 1), (-b + z), (-a + w)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (y) ≠ 1 := by omega
  have e2 : R (false,([(x), (b + y - 1), (-b + z + 1), (w)],[(if (-b + z + 1) = 1 then some 2 else none)])) (true,([(x), (y), (z), (w)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0] using hE [1, 2, 3] [(x), (y - 1), (-b + z), (-a + w)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem b_swap_concentrated (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b y : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : 2 ≤ y)
    (hE : cardEdges R [(b), (1), (a)] [(1), (b), (a)] [1] [0] 2) :
    R (false,([(a + b), (y)],[none])) (true,([(a + b), (y)],[none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b), (1), (a)] [(1), (b), (a)] [1] [0] 2 [0, 1, 0] [0, (y - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b), (1), (a)] [0, 1, 0] [0, (y - 1)] = [(a + b), (y)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (b), (a)] [0, 1, 0] [0, (y - 1)] = [(a + 1), (b + y - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (a + 1) ≠ 1 := by omega
  have ne0_1 : (b + y - 1) ≠ 1 := by omega
  have ne0_2 : (y) ≠ 1 := by omega
  have e0 : R (false,([(a + b), (y)],[none])) (true,([(a + 1), (b + y - 1)],[none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2] using hE [0, 1, 0] [0, (y - 1)] v0
  have v1 : valid [(b), (1), (a)] [(1), (b), (a)] [1] [0] 2 [1, 1, 0] [(1), (y - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b), (1), (a)] [1, 1, 0] [(1), (y - 2)] = [(a + 1), (b + y - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (b), (a)] [1, 1, 0] [(1), (y - 2)] = [(a + 1), (b + y - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (a + 1) ≠ 1 := by omega
  have ne1_1 : (b + y - 1) ≠ 1 := by omega
  have e1 : R (false,([(a + 1), (b + y - 1)],[none])) (true,([(a + 1), (b + y - 1)],[none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1] using hE [1, 1, 0] [(1), (y - 2)] v1
  have v2 : valid [(b), (1), (a)] [(1), (b), (a)] [1] [0] 2 [1, 0, 0] [0, (y - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b), (1), (a)] [1, 0, 0] [0, (y - 1)] = [(a + 1), (b + y - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (b), (a)] [1, 0, 0] [0, (y - 1)] = [(a + b), (y)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (a + 1) ≠ 1 := by omega
  have ne2_1 : (b + y - 1) ≠ 1 := by omega
  have ne2_2 : (y) ≠ 1 := by omega
  have e2 : R (false,([(a + 1), (b + y - 1)],[none])) (true,([(a + b), (y)],[none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1, ne2_2] using hE [1, 0, 0] [0, (y - 1)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem disjoint_a_triangle (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z w : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : a ≤ x)
    (h3 : 2 ≤ y)
    (h4 : a ≤ z)
    (h5 : b+1 ≤ w)
    (hE : cardEdges R [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4) :
    R (false,([(x), (y), (z), (w)],[none, none])) (true,([(x), (y), (z), (w)],[none, none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4 [0, 3, 1, 3] [(-a + x), (y - 1), (z), (-b + w - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1), (1)] [0, 3, 1, 3] [(-a + x), (y - 1), (z), (-b + w - 1)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (1), (a), (b)] [0, 3, 1, 3] [(-a + x), (y - 1), (z), (-b + w - 1)] = [(-a + x + 1), (a + y - 1), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (w) ≠ 1 := by omega
  have ne0_1 : (y) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z), (w)],[none, none])) (true,([(-a + x + 1), (a + y - 1), (z), (w)],[(if (-a + x + 1) = 1 then some 0 else none), (if (w) = 1 then some 3 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1] using hE [0, 3, 1, 3] [(-a + x), (y - 1), (z), (-b + w - 1)] v0
  have v1 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4 [0, 3, 2, 3] [(-a + x), (a + y - 1), (-a + z), (-b + w - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1), (1)] [0, 3, 2, 3] [(-a + x), (a + y - 1), (-a + z), (-b + w - 1)] = [(x), (a + y - 1), (-a + z + 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (1), (a), (b)] [0, 3, 2, 3] [(-a + x), (a + y - 1), (-a + z), (-b + w - 1)] = [(-a + x + 1), (a + y - 1), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(x), (a + y - 1), (-a + z + 1), (w)],[(if (-a + z + 1) = 1 then some 2 else none), (if (w) = 1 then some 3 else none)])) (true,([(-a + x + 1), (a + y - 1), (z), (w)],[(if (-a + x + 1) = 1 then some 0 else none), (if (w) = 1 then some 3 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [0, 3, 2, 3] [(-a + x), (a + y - 1), (-a + z), (-b + w - 1)] v1
  have v2 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4 [1, 3, 2, 3] [(x), (y - 1), (-a + z), (-b + w - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1), (1)] [1, 3, 2, 3] [(x), (y - 1), (-a + z), (-b + w - 1)] = [(x), (a + y - 1), (-a + z + 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (1), (a), (b)] [1, 3, 2, 3] [(x), (y - 1), (-a + z), (-b + w - 1)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (w) ≠ 1 := by omega
  have ne2_1 : (y) ≠ 1 := by omega
  have e2 : R (false,([(x), (a + y - 1), (-a + z + 1), (w)],[(if (-a + z + 1) = 1 then some 2 else none), (if (w) = 1 then some 3 else none)])) (true,([(x), (y), (z), (w)],[none, none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1] using hE [1, 3, 2, 3] [(x), (y - 1), (-a + z), (-b + w - 1)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem disjoint_b_triangle (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z w : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : b ≤ x)
    (h3 : 2 ≤ y)
    (h4 : b ≤ z)
    (h5 : a+1 ≤ w)
    (hE : cardEdges R [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4) :
    R (false,([(x), (y), (z), (w)],[none, none])) (true,([(x), (y), (z), (w)],[none, none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4 [3, 0, 3, 1] [(-b + x), (y - 1), (z), (-a + w - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1), (1)] [3, 0, 3, 1] [(-b + x), (y - 1), (z), (-a + w - 1)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (1), (a), (b)] [3, 0, 3, 1] [(-b + x), (y - 1), (z), (-a + w - 1)] = [(-b + x + 1), (b + y - 1), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (w) ≠ 1 := by omega
  have ne0_1 : (y) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z), (w)],[none, none])) (true,([(-b + x + 1), (b + y - 1), (z), (w)],[(if (w) = 1 then some 3 else none), (if (-b + x + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1] using hE [3, 0, 3, 1] [(-b + x), (y - 1), (z), (-a + w - 1)] v0
  have v1 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4 [3, 0, 3, 2] [(-b + x), (b + y - 1), (-b + z), (-a + w - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1), (1)] [3, 0, 3, 2] [(-b + x), (b + y - 1), (-b + z), (-a + w - 1)] = [(x), (b + y - 1), (-b + z + 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (1), (a), (b)] [3, 0, 3, 2] [(-b + x), (b + y - 1), (-b + z), (-a + w - 1)] = [(-b + x + 1), (b + y - 1), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(x), (b + y - 1), (-b + z + 1), (w)],[(if (w) = 1 then some 3 else none), (if (-b + z + 1) = 1 then some 2 else none)])) (true,([(-b + x + 1), (b + y - 1), (z), (w)],[(if (w) = 1 then some 3 else none), (if (-b + x + 1) = 1 then some 0 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [3, 0, 3, 2] [(-b + x), (b + y - 1), (-b + z), (-a + w - 1)] v1
  have v2 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 4 [3, 1, 3, 2] [(x), (y - 1), (-b + z), (-a + w - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1), (1)] [3, 1, 3, 2] [(x), (y - 1), (-b + z), (-a + w - 1)] = [(x), (b + y - 1), (-b + z + 1), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (1), (a), (b)] [3, 1, 3, 2] [(x), (y - 1), (-b + z), (-a + w - 1)] = [(x), (y), (z), (w)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (w) ≠ 1 := by omega
  have ne2_1 : (y) ≠ 1 := by omega
  have e2 : R (false,([(x), (b + y - 1), (-b + z + 1), (w)],[(if (w) = 1 then some 3 else none), (if (-b + z + 1) = 1 then some 2 else none)])) (true,([(x), (y), (z), (w)],[none, none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1] using hE [3, 1, 3, 2] [(x), (y - 1), (-b + z), (-a + w - 1)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem disjoint_three_labels (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : a ≤ x)
    (h3 : a ≤ y)
    (h4 : b+2 ≤ z)
    (hE : cardEdges R [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3) :
    R (false,([(x), (y), (z)],[none, none])) (true,([(x), (y), (z)],[none, none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [0, 2, 2, 2] [(-a + x), (y), (-b + z - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1), (1)] [0, 2, 2, 2] [(-a + x), (y), (-b + z - 2)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (1), (a), (b)] [0, 2, 2, 2] [(-a + x), (y), (-b + z - 2)] = [(-a + x + 1), (y), (a + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (z) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z)],[none, none])) (true,([(-a + x + 1), (y), (a + z - 1)],[(if (-a + x + 1) = 1 then some 0 else none), (if (a + z - 1) = 1 then some 2 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0] using hE [0, 2, 2, 2] [(-a + x), (y), (-b + z - 2)] v0
  have v1 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [0, 2, 1, 2] [(-a + x), (-a + y), (a - b + z - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1), (1)] [0, 2, 1, 2] [(-a + x), (-a + y), (a - b + z - 2)] = [(x), (-a + y + 1), (a + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (1), (a), (b)] [0, 2, 1, 2] [(-a + x), (-a + y), (a - b + z - 2)] = [(-a + x + 1), (y), (a + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(x), (-a + y + 1), (a + z - 1)],[(if (-a + y + 1) = 1 then some 1 else none), (if (a + z - 1) = 1 then some 2 else none)])) (true,([(-a + x + 1), (y), (a + z - 1)],[(if (-a + x + 1) = 1 then some 0 else none), (if (a + z - 1) = 1 then some 2 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [0, 2, 1, 2] [(-a + x), (-a + y), (a - b + z - 2)] v1
  have v2 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [2, 2, 1, 2] [(x), (-a + y), (-b + z - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1), (1)] [2, 2, 1, 2] [(x), (-a + y), (-b + z - 2)] = [(x), (-a + y + 1), (a + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (1), (a), (b)] [2, 2, 1, 2] [(x), (-a + y), (-b + z - 2)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (z) ≠ 1 := by omega
  have e2 : R (false,([(x), (-a + y + 1), (a + z - 1)],[(if (-a + y + 1) = 1 then some 1 else none), (if (a + z - 1) = 1 then some 2 else none)])) (true,([(x), (y), (z)],[none, none])) := by
    simpa [state, cL2, cR2, positions, ne2_0] using hE [2, 2, 1, 2] [(x), (-a + y), (-b + z - 2)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem disjoint_concentrated (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b x y z : Int)
    (h0 : 2 ≤ b)
    (h1 : b < a)
    (h2 : a+b ≤ x)
    (h3 : 2 ≤ y)
    (h4 : 2 ≤ z)
    (hE : cardEdges R [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3) :
    R (false,([(x), (y), (z)],[none, none])) (true,([(x), (y), (z)],[none, none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [0, 0, 1, 2] [(-a - b + x), (y - 1), (z - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1), (1)] [0, 0, 1, 2] [(-a - b + x), (y - 1), (z - 1)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (1), (a), (b)] [0, 0, 1, 2] [(-a - b + x), (y - 1), (z - 1)] = [(-a - b + x + 2), (a + y - 1), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (-a - b + x + 2) ≠ 1 := by omega
  have ne0_1 : (a + y - 1) ≠ 1 := by omega
  have ne0_2 : (b + z - 1) ≠ 1 := by omega
  have ne0_3 : (y) ≠ 1 := by omega
  have ne0_4 : (z) ≠ 1 := by omega
  have e0 : R (false,([(x), (y), (z)],[none, none])) (true,([(-a - b + x + 2), (a + y - 1), (b + z - 1)],[none, none])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1, ne0_2, ne0_3, ne0_4] using hE [0, 0, 1, 2] [(-a - b + x), (y - 1), (z - 1)] v0
  have v1 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [1, 2, 1, 2] [(-a - b + x + 2), (y - 2), (z - 2)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1), (1)] [1, 2, 1, 2] [(-a - b + x + 2), (y - 2), (z - 2)] = [(-a - b + x + 2), (a + y - 1), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (1), (a), (b)] [1, 2, 1, 2] [(-a - b + x + 2), (y - 2), (z - 2)] = [(-a - b + x + 2), (a + y - 1), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (-a - b + x + 2) ≠ 1 := by omega
  have ne1_1 : (a + y - 1) ≠ 1 := by omega
  have ne1_2 : (b + z - 1) ≠ 1 := by omega
  have e1 : R (false,([(-a - b + x + 2), (a + y - 1), (b + z - 1)],[none, none])) (true,([(-a - b + x + 2), (a + y - 1), (b + z - 1)],[none, none])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2] using hE [1, 2, 1, 2] [(-a - b + x + 2), (y - 2), (z - 2)] v1
  have v2 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [1, 2, 0, 0] [(-a - b + x), (y - 1), (z - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1), (1)] [1, 2, 0, 0] [(-a - b + x), (y - 1), (z - 1)] = [(-a - b + x + 2), (a + y - 1), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (1), (a), (b)] [1, 2, 0, 0] [(-a - b + x), (y - 1), (z - 1)] = [(x), (y), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (-a - b + x + 2) ≠ 1 := by omega
  have ne2_1 : (a + y - 1) ≠ 1 := by omega
  have ne2_2 : (b + z - 1) ≠ 1 := by omega
  have ne2_3 : (y) ≠ 1 := by omega
  have ne2_4 : (z) ≠ 1 := by omega
  have e2 : R (false,([(-a - b + x + 2), (a + y - 1), (b + z - 1)],[none, none])) (true,([(x), (y), (z)],[none, none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1, ne2_2, ne2_3, ne2_4] using hE [1, 2, 0, 0] [(-a - b + x), (y - 1), (z - 1)] v2
  exact hR.trans (hR.trans (e0) (hR.symm e1)) (e2)

theorem disjoint_two_high (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (a b z : Int)
    (h0 : 3 ≤ b)
    (h1 : b < a)
    (h2 : a-1 ≤ z)
    (hE : cardEdges R [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3) :
    R (false,([(a), (a), (z)],[none, none])) (true,([(a), (a), (z)],[none, none])) := by
  unfold cardEdges at hE
  have v0 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [0, 1, 1, 2] [0, (a - b - 1), (z - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(a), (b), (1), (1)] [0, 1, 1, 2] [0, (a - b - 1), (z - 1)] = [(a), (a), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (1), (a), (b)] [0, 1, 1, 2] [0, (a - b - 1), (z - 1)] = [(1), (2*a - b), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (a) ≠ 1 := by omega
  have ne0_1 : (z) ≠ 1 := by omega
  have e0 : R (false,([(a), (a), (z)],[none, none])) (true,([(1), (2*a - b), (b + z - 1)],[(if (1) = 1 then some 0 else none), (if (2*a - b) = 1 then some 1 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0, ne0_1] using hE [0, 1, 1, 2] [0, (a - b - 1), (z - 1)] v0
  have v1 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [0, 1, 2, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(a), (b), (1), (1)] [0, 1, 2, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] = [(a), (2*a - b), (-a + b + z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (1), (a), (b)] [0, 1, 2, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] = [(1), (2*a - b), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne1_0 : (-a + b + z) ≠ 1 := by omega
  have ne1_1 : (2*a - b) ≠ 1 := by omega
  have ne1_2 : (a) ≠ 1 := by omega
  have e1 : R (false,([(a), (2*a - b), (-a + b + z)],[none, none])) (true,([(1), (2*a - b), (b + z - 1)],[(if (1) = 1 then some 0 else none), (if (2*a - b) = 1 then some 1 else none)])) := by
    simpa [state, cL1, cR1, positions, ne1_0, ne1_1, ne1_2] using hE [0, 1, 2, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] v1
  have v2 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [1, 0, 1, 0] [(a - b - 1), (a - b - 1), (-a + b + z)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(a), (b), (1), (1)] [1, 0, 1, 0] [(a - b - 1), (a - b - 1), (-a + b + z)] = [(a), (2*a - b), (-a + b + z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (1), (a), (b)] [1, 0, 1, 0] [(a - b - 1), (a - b - 1), (-a + b + z)] = [(a), (2*a - b), (-a + b + z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne2_0 : (-a + b + z) ≠ 1 := by omega
  have ne2_1 : (2*a - b) ≠ 1 := by omega
  have ne2_2 : (a) ≠ 1 := by omega
  have e2 : R (false,([(a), (2*a - b), (-a + b + z)],[none, none])) (true,([(a), (2*a - b), (-a + b + z)],[none, none])) := by
    simpa [state, cL2, cR2, positions, ne2_0, ne2_1, ne2_2] using hE [1, 0, 1, 0] [(a - b - 1), (a - b - 1), (-a + b + z)] v2
  have v3 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [2, 1, 0, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(a), (b), (1), (1)] [2, 1, 0, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] = [(1), (2*a - b), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(1), (1), (a), (b)] [2, 1, 0, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] = [(a), (2*a - b), (-a + b + z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne3_0 : (-a + b + z) ≠ 1 := by omega
  have ne3_1 : (2*a - b) ≠ 1 := by omega
  have ne3_2 : (a) ≠ 1 := by omega
  have e3 : R (false,([(1), (2*a - b), (b + z - 1)],[(if (1) = 1 then some 0 else none), (if (2*a - b) = 1 then some 1 else none)])) (true,([(a), (2*a - b), (-a + b + z)],[none, none])) := by
    simpa [state, cL3, cR3, positions, ne3_0, ne3_1, ne3_2] using hE [2, 1, 0, 1] [0, (2*a - 2*b - 1), (-a + b + z - 1)] v3
  have v4 : valid [(a), (b), (1), (1)] [(1), (1), (a), (b)] [2, 3] [0, 1] 3 [1, 2, 0, 1] [0, (a - b - 1), (z - 1)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(a), (b), (1), (1)] [1, 2, 0, 1] [0, (a - b - 1), (z - 1)] = [(1), (2*a - b), (b + z - 1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(1), (1), (a), (b)] [1, 2, 0, 1] [0, (a - b - 1), (z - 1)] = [(a), (a), (z)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (a) ≠ 1 := by omega
  have ne4_1 : (z) ≠ 1 := by omega
  have e4 : R (false,([(1), (2*a - b), (b + z - 1)],[(if (1) = 1 then some 0 else none), (if (2*a - b) = 1 then some 1 else none)])) (true,([(a), (a), (z)],[none, none])) := by
    simpa [state, cL4, cR4, positions, ne4_0, ne4_1] using hE [1, 2, 0, 1] [0, (a - b - 1), (z - 1)] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)

theorem disjoint_critical (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b : Int)
    (h0 : 3 ≤ b)
    (hE : cardEdges R [(b + 1), (b), (1), (1)] [(1), (1), (b + 1), (b)] [2, 3] [0, 1] 4) :
    R (false,([(b + 1), (b), (b), (b)],[none, none])) (true,([(b + 1), (b), (b), (b)],[none, none])) := by
  unfold cardEdges at hE
  have v0 : valid [(b + 1), (b), (1), (1)] [(1), (1), (b + 1), (b)] [2, 3] [0, 1] 4 [0, 1, 2, 2] [0, 0, (b - 2), (b)] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL0 : counts [(b + 1), (b), (1), (1)] [0, 1, 2, 2] [0, 0, (b - 2), (b)] = [(b + 1), (b), (b), (b)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR0 : counts [(1), (1), (b + 1), (b)] [0, 1, 2, 2] [0, 0, (b - 2), (b)] = [(1), (1), (3*b - 1), (b)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne0_0 : (b) ≠ 1 := by omega
  have e0 : R (false,([(b + 1), (b), (b), (b)],[none, none])) (true,([(1), (1), (3*b - 1), (b)],[(if (1) = 1 then some 0 else none), (if (1) = 1 then some 1 else none)])) := by
    simpa [state, cL0, cR0, positions, ne0_0] using hE [0, 1, 2, 2] [0, 0, (b - 2), (b)] v0
  have v1 : valid [(b + 1), (b), (1), (1)] [(1), (1), (b + 1), (b)] [2, 3] [0, 1] 4 [0, 1, 2, 3] [0, 0, (2*b - 2), 0] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL1 : counts [(b + 1), (b), (1), (1)] [0, 1, 2, 3] [0, 0, (2*b - 2), 0] = [(b + 1), (b), (2*b - 1), (1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR1 : counts [(1), (1), (b + 1), (b)] [0, 1, 2, 3] [0, 0, (2*b - 2), 0] = [(1), (1), (3*b - 1), (b)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e1 : R (false,([(b + 1), (b), (2*b - 1), (1)],[(if (2*b - 1) = 1 then some 2 else none), (if (1) = 1 then some 3 else none)])) (true,([(1), (1), (3*b - 1), (b)],[(if (1) = 1 then some 0 else none), (if (1) = 1 then some 1 else none)])) := by
    simpa [state, cL1, cR1, positions] using hE [0, 1, 2, 3] [0, 0, (2*b - 2), 0] v1
  have v2 : valid [(b + 1), (b), (1), (1)] [(1), (1), (b + 1), (b)] [2, 3] [0, 1] 4 [2, 1, 2, 3] [(b + 1), 0, (b - 3), 0] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL2 : counts [(b + 1), (b), (1), (1)] [2, 1, 2, 3] [(b + 1), 0, (b - 3), 0] = [(b + 1), (b), (2*b - 1), (1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR2 : counts [(1), (1), (b + 1), (b)] [2, 1, 2, 3] [(b + 1), 0, (b - 3), 0] = [(b + 1), (1), (2*b - 1), (b)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e2 : R (false,([(b + 1), (b), (2*b - 1), (1)],[(if (2*b - 1) = 1 then some 2 else none), (if (1) = 1 then some 3 else none)])) (true,([(b + 1), (1), (2*b - 1), (b)],[(if (2*b - 1) = 1 then some 2 else none), (if (1) = 1 then some 1 else none)])) := by
    simpa [state, cL2, cR2, positions] using hE [2, 1, 2, 3] [(b + 1), 0, (b - 3), 0] v2
  have v3 : valid [(b + 1), (b), (1), (1)] [(1), (1), (b + 1), (b)] [2, 3] [0, 1] 4 [2, 1, 0, 3] [0, 0, (2*b - 2), 0] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL3 : counts [(b + 1), (b), (1), (1)] [2, 1, 0, 3] [0, 0, (2*b - 2), 0] = [(1), (b), (3*b - 1), (1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR3 : counts [(1), (1), (b + 1), (b)] [2, 1, 0, 3] [0, 0, (2*b - 2), 0] = [(b + 1), (1), (2*b - 1), (b)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have e3 : R (false,([(1), (b), (3*b - 1), (1)],[(if (1) = 1 then some 0 else none), (if (1) = 1 then some 3 else none)])) (true,([(b + 1), (1), (2*b - 1), (b)],[(if (2*b - 1) = 1 then some 2 else none), (if (1) = 1 then some 1 else none)])) := by
    simpa [state, cL3, cR3, positions] using hE [2, 1, 0, 3] [0, 0, (2*b - 2), 0] v3
  have v4 : valid [(b + 1), (b), (1), (1)] [(1), (1), (b + 1), (b)] [2, 3] [0, 1] 4 [2, 2, 0, 3] [0, (b), (b - 2), 0] := by
    simp [valid, good, state, counts, mass, positions, List.zipIdx, List.range_succ] <;> omega
  have cL4 : counts [(b + 1), (b), (1), (1)] [2, 2, 0, 3] [0, (b), (b - 2), 0] = [(1), (b), (3*b - 1), (1)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have cR4 : counts [(1), (1), (b + 1), (b)] [2, 2, 0, 3] [0, (b), (b - 2), 0] = [(b + 1), (b), (b), (b)] := by
    simp [counts, mass, List.zipIdx] <;> omega
  have ne4_0 : (b) ≠ 1 := by omega
  have e4 : R (false,([(1), (b), (3*b - 1), (1)],[(if (1) = 1 then some 0 else none), (if (1) = 1 then some 3 else none)])) (true,([(b + 1), (b), (b), (b)],[none, none])) := by
    simpa [state, cL4, cR4, positions, ne4_0] using hE [2, 2, 0, 3] [0, (b), (b - 2), 0] v4
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm e1)) (e2)) (hR.symm e3)) (e4)
#print axioms cycle_three_active
#print axioms cycle_two_high_buffer
#print axioms cycle_four_active
#print axioms gap_large_b
#print axioms gap_middle_b
#print axioms gap_small_remainder
#print axioms gap_second_endpoint
#print axioms gap_exact_middle
#print axioms gapB_large_b
#print axioms gapB_first_endpoint
#print axioms gapB_small_remainder
#print axioms gapB_exact_middle
#print axioms a_swap_triangle
#print axioms b_swap_triangle
#print axioms b_swap_concentrated
#print axioms disjoint_a_triangle
#print axioms disjoint_b_triangle
#print axioms disjoint_three_labels
#print axioms disjoint_concentrated
#print axioms disjoint_two_high
#print axioms disjoint_critical
/-- The two cyclic gaps determined by residue `b mod d`. -/
def lam (b d : Int) : Int := max (b % d) (d - b % d)

theorem lam_bounds (b d : Int) (hd : 1 ≤ d) : 1 ≤ lam b d ∧ lam b d ≤ d := by
  have hn := Int.emod_nonneg b (by omega : d ≠ 0)
  have hl := Int.emod_lt_of_pos b (by omega : 0 < d)
  simp [lam]
  omega

theorem lam_shift (b d : Int) (hd : 1 ≤ d) :
    lam (b-1) d ≤ lam b d+1 ∧ lam b d ≤ lam (b-1) d+1 := by
  have hn := Int.emod_nonneg b (by omega : d ≠ 0)
  have hl := Int.emod_lt_of_pos b (by omega : 0 < d)
  have hsub : (b-1) % d = (b%d-1) % d := (Int.emod_sub_emod b d 1).symm
  by_cases he : b%d = 0
  · have hs : (b-1)%d = d-1 := by
      rw [hsub,he]
      have ha : ((0:Int)-1) % d = (d-1) % d := by
        apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
        rw [show (0:Int)-1-(d-1) = -d by omega]
        simp
      rw [ha]
      exact Int.emod_eq_of_lt (by omega) (by omega)
    simp [lam,he,hs]
    omega
  · have hs : (b-1)%d = b%d-1 := by
      rw [hsub]
      exact Int.emod_eq_of_lt (by omega) (by omega)
    simp [lam,hs]
    omega

theorem mod_one_block (b d : Int) (hd : 1 ≤ d) (hb : d ≤ b) (hb' : b < 2*d) :
    b%d = b-d := by
  have he : b = (b-d)+d := by omega
  conv => lhs; rw [he]
  rw [Int.add_emod, Int.emod_self]
  simp only [Int.add_zero,Int.emod_emod]
  exact Int.emod_eq_of_lt (by omega) (by omega)

theorem mod_two_blocks (b d : Int) (hd : 1 ≤ d) (hb : 2*d ≤ b) (hb' : b < 3*d) :
    b%d = b-2*d := by
  have he : b = (b-2*d)+2*d := by omega
  conv => lhs; rw [he]
  rw [Int.add_mul_emod_self_right]
  exact Int.emod_eq_of_lt (by omega) (by omega)

/-- Every uncovered safe residue is represented within two positions of a loop
    interval, and these five symbolic literal paths cover all such positions. -/
theorem gap_coverage (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l i : Int) (hb : 3 ≤ b) (hd : 1 ≤ d) (ha : 5 ≤ b+d)
    (hl : 0 ≤ l) (hlo : lam b d-1 ≤ l) (hgap : l < lam (b-1) d)
    (hbudget : 2*d ≤ b+l) (hi : 1 ≤ i) (higap : i ≤ lam (b-1) d-l)
    (hE : cardEdges R [b+d,b,1] [b,1,b+d] [2] [1] 3) :
    R (false,([2*b+d-i,b+i+l,b-1],[none]))
      (true,([2*b+d-i,b+i+l,b-1],[none])) := by
  have hB := lam_bounds (b-1) d hd
  have hshift := lam_shift b d hd
  have hi2 : i ≤ 2 := by omega
  have hid : i ≤ d := by omega
  by_cases hlarge : 2*d+2 ≤ b
  · exact gap_large_b R hR b d l i hb hd hl hi hi2 hid hlarge hE
  by_cases heq : b=2*d+1
  · have hd2 : 2 ≤ d := by omega
    by_cases hi1 : i=1
    · subst i
      subst b
      have hw : 2*d+1+d=3*d+1 := by omega
      rw [hw] at hE
      have h := gap_exact_middle R hR d l hd2 hl hE
      simpa only [show 2*(2*d+1)+d-1=5*d+1 by omega,
        show 2*d+1+1+l=2*d+l+2 by omega,show 2*d+1-1=2*d by omega] using h
    · have hmod := mod_two_blocks b d hd (by omega) (by omega)
      have hr : b%d=1 := by omega
      have hld : d-1 ≤ lam b d := by simp [lam,hr]; omega
      have hb2 : d+2≤b := by omega
      exact gap_second_endpoint R hR b d l i hb hd hl hi hi2 hid (by omega) hb2 hE
  have hbd : d<b := by omega
  have hb2d : b≤2*d := by omega
  by_cases heq2 : b=2*d
  · have hd2 : 2≤d := by omega
    have hmod := mod_two_blocks b d hd (by omega) (by omega)
    have hr : b%d=0 := by omega
    have hmod' := mod_one_block (b-1) d hd (by omega) (by omega)
    have hs : (b-1)%d=d-1 := by omega
    have h1 : lam b d=d := by simp [lam,hr]; omega
    have h2 : lam (b-1) d=d-1 := by simp [lam,hs]; omega
    omega
  have hmod := mod_one_block b d hd (by omega) (by omega)
  have hmod' := mod_one_block (b-1) d hd (by omega) (by omega)
  have hrem : 1≤b-d ∧ b-d<d := by omega
  have hL : lam b d = max (b-d) (2*d-b) := by
    rw [lam,hmod]
    congr 1 <;> omega
  have hLp : lam (b-1) d = max (b-d-1) (2*d-b+1) := by
    rw [lam,hmod']
    congr 1 <;> omega
  by_cases hmid : d+i+1≤b
  · have hbound : b≤d+l+i+1 := by rw [hL] at hlo; omega
    exact gap_middle_b R hR b d l i hb hd hl hi hi2 hid hmid hbound hE
  by_cases hr1 : b=d+1
  · have hi1 : i=1 := by rw [hLp] at higap; omega
    have hld : d≤l+1 := by omega
    subst i
    simpa only [show b+1+l=b+l+1 by omega] using gap_small_remainder R hR b d l hb hd hl hld (by omega) hE
  rw [hLp] at higap
  omega

#print axioms lam_bounds
#print axioms lam_shift
#print axioms mod_one_block
#print axioms mod_two_blocks
#print axioms gap_coverage

/-- The other loop interval has a different endpoint after reduction modulo d.
    Reflection does NOT justify reusing the first endpoint theorem. -/
theorem gapB_coverage (R : Vertex → Vertex → Prop) (hR : Equivalence R)
    (b d l i : Int) (hb : 3≤b) (hd : 1≤d) (ha : 5≤b+d)
    (hl : 0≤l) (hlo : lam b d-1≤l) (hgap : l<lam (b-1) d)
    (hbudget : 2*d≤b+l) (hi : 1≤i) (higap : i≤lam (b-1) d-l)
    (hE : cardEdges R [b+d,b,1] [b,1,b+d] [2] [1] 3) :
    R (false,([2*b+i+l-1,b+d-i+1,b-1],[none]))
      (true,([2*b+i+l-1,b+d-i+1,b-1],[none])) := by
  have hB := lam_bounds (b-1) d hd
  have hshift := lam_shift b d hd
  have hi2 : i≤2 := by omega
  have hid : i≤d := by omega
  by_cases hlarge : 2*d+2≤b
  · exact gapB_large_b R hR b d l i hb hd hl hi hi2 hid hlarge hE
  by_cases heq : b=2*d+1
  · have hd2 : 2≤d := by omega
    by_cases hi1 : i=1
    · subst i
      simpa only [show 2*b+1+l-1=2*b+l by omega,show b+d-1+1=b+d by omega]
        using gapB_first_endpoint R hR b d l hb hd hl (by omega) hE
    · have hmod := mod_two_blocks b d hd (by omega) (by omega)
      have hr : b%d=1 := by omega
      have hld : d-1≤lam b d := by simp [lam,hr]; omega
      have hi' : i=2 := by omega
      subst i
      subst b
      have hw : 2*d+1+d=3*d+1 := by omega
      rw [hw] at hE
      have h := gapB_exact_middle R hR d l hd2 hl (by omega) hE
      simpa only [show 2*(2*d+1)+2+l-1=4*d+l+3 by omega,
        show 2*d+1+d-2+1=3*d by omega,show 2*d+1-1=2*d by omega] using h
  have hbd : d<b := by omega
  have hb2d : b≤2*d := by omega
  by_cases heq2 : b=2*d
  · have hd2 : 2≤d := by omega
    have hmod := mod_two_blocks b d hd (by omega) (by omega)
    have hr : b%d=0 := by omega
    have hmod' := mod_one_block (b-1) d hd (by omega) (by omega)
    have hs : (b-1)%d=d-1 := by omega
    have h1 : lam b d=d := by simp [lam,hr]; omega
    have h2 : lam (b-1) d=d-1 := by simp [lam,hs]; omega
    omega
  have hmod := mod_one_block b d hd (by omega) (by omega)
  have hmod' := mod_one_block (b-1) d hd (by omega) (by omega)
  have hL : lam b d = max (b-d) (2*d-b) := by
    rw [lam,hmod]
    congr 1 <;> omega
  have hLp : lam (b-1) d = max (b-d-1) (2*d-b+1) := by
    rw [lam,hmod']
    congr 1 <;> omega
  have hi1 : i=1 := by rw [hL] at hlo; rw [hLp] at higap; omega
  subst i
  by_cases hsmall : b=d+1
  · simpa only [show 2*b+1+l-1=2*b+l by omega,show b+d-1+1=b+d by omega]
      using gapB_small_remainder R hR b d l hb hd hl (by omega) (by omega) hE
  · simpa only [show 2*b+1+l-1=2*b+l by omega,show b+d-1+1=b+d by omega]
      using gapB_first_endpoint R hR b d l hb hd hl (by omega) hE

#print axioms gapB_coverage
/-- Integer formulation of the exact threshold. -/
def bound (a b k : Int) : Int :=
  max ((a-1)*k+1) ((b-1)*k+a+1+lam b (a-b))

theorem bound_b2 (a q : Int) (ha : 5 ≤ a) (hq : 3 ≤ q) :
    bound a 2 q = (a-1)*q+1 := by
  have hL := lam_bounds 2 (a-2) (by omega)
  have hmul := Int.mul_le_mul_of_nonneg_left hq (by omega : 0 ≤ a-2)
  simp only [Int.sub_mul] at hmul
  -- the preceding lower bound on (a-2)q dominates a+lambda
  unfold bound
  apply Int.max_eq_left
  simp only [Int.reduceSub,Int.one_mul,Int.sub_mul]
  omega

theorem bound_strict_slack (a b k q L n : Int)
    (ha : 5 ≤ a) (hb : 2 ≤ b) (hab : b<a) (hq : 3 ≤ q)
    (hL : 0 ≤ L) (hk : q+L≤k) (hn : bound a b k≤n) :
    bound a b q + (k-q) ≤ n-L := by
  have hka : q≤k := by omega
  by_cases hb2 : b=2
  · subst b
    rw [bound_b2 a k ha (by omega)] at hn
    rw [bound_b2 a q ha hq]
    have hmul := Int.mul_nonneg (show 0≤a-3 by omega) (show 0≤k-q by omega)
    simp only [Int.mul_sub,Int.sub_mul] at hmul
    simp only [Int.sub_mul] at hn ⊢
    omega
  · have hma := Int.mul_nonneg (show 0≤a-3 by omega) (show 0≤k-q by omega)
    have hmb := Int.mul_nonneg (show 0≤b-3 by omega) (show 0≤k-q by omega)
    simp only [Int.mul_sub,Int.sub_mul] at hma hmb
    simp only [bound,Int.sub_mul] at hn ⊢
    omega

theorem binary_residual_mass (a b k q L n : Int)
    (ha : 5≤a) (hb : 2≤b) (hab : b<a) (hk : 4≤k) (hq : q=2)
    (hL : 0≤L) (hkl : q+L≤k) (hn : bound a b k≤n) :
    4*a-5 ≤ n-L := by
  have hmul := Int.mul_le_mul_of_nonneg_left hk (show 0≤a-2 by omega)
  simp only [Int.sub_mul] at hmul
  simp only [bound,Int.sub_mul,Int.one_mul] at hn
  omega

theorem common_slots (a b k n r : Int)
    (ha : 5≤a) (hb : 2≤b) (hab : b<a) (hk : 4≤k)
    (hr : r≤2) (hn : bound a b k≤n) :
    k+1 ≤ n-a-b-r := by
  have hmul := Int.mul_le_mul_of_nonneg_left hk (show 0≤a-2 by omega)
  simp only [Int.sub_mul] at hmul
  simp only [bound,Int.sub_mul,Int.one_mul] at hn
  omega

theorem safe_binary_bound (a b : Int) (ha : 5≤a) (hb : 2≤b) (hab : b<a) :
    a+2*b+lam (b-1) (a-b) ≤ 4*a-5 := by
  have h := lam_bounds (b-1) (a-b) (by omega)
  omega

/-- Normalize the first loop start to 0 and the second to s.
    Any residue outside both cyclic intervals is a point within the
    uncovered gap after at least one of the two interval ends. -/
theorem residue_arc (d s L r : Int) (hd : 1≤d)
    (hs : 0≤s ∧ s<d) (hL : 0≤L) (hr : 0≤r ∧ r<d) :
    r<L ∨ (s≤r ∧ r-s<L) ∨
    (∃ i : Int, 1≤i ∧ i≤max s (d-s)-L ∧ r=L+i-1) ∨
    (∃ i : Int, 1≤i ∧ i≤max s (d-s)-L ∧ r=s+L+i-1) := by
  by_cases h : r<s
  · by_cases h' : r<L
    · exact Or.inl h'
    · exact Or.inr (Or.inr (Or.inl ⟨r-L+1,by omega,by omega,by omega⟩))
  · by_cases h' : r-s<L
    · exact Or.inr (Or.inl ⟨by omega,h'⟩)
    · exact Or.inr (Or.inr (Or.inr ⟨r-s-L+1,by omega,by omega,by omega⟩))

-- If the profile has at most one singleton, its value is content-only,
-- regardless of where that singleton lies relative to the ordinary slots.
-- This is used ONLY at full support with no already-fixed singletons.
def simpleGood (c : List Int) : Prop := (∀ x∈c, 1≤x) ∧ c.Pairwise (fun x y => x ≠ 1 ∨ y ≠ 1)
abbrev SimpleVertex := Bool × List Int

def simpleEdges (R : SimpleVertex → SimpleVertex → Prop) (wl wr : List Int) (q : Nat) : Prop :=
  ∀ ls f, ls.length=wl.length → ls.length=wr.length → f.length=q →
    (∀ i∈ls,i<q) → (∀ v∈f,0≤v) →
    simpleGood (counts wl ls f) → simpleGood (counts wr ls f) →
    R (false,counts wl ls f) (true,counts wr ls f)

-- Critical profile repairs are generated below using the same weighted-word semantics.

theorem critical_cycle (R : SimpleVertex → SimpleVertex → Prop) (hR : Equivalence R) (a b : Int)
    (h0 : 2≤b)
    (h1 : b<a)
    (ha0 : R (false,[(b), (a - b), (2*a - 2)]) (true,[(b), (a - b), (2*a - 2)]))
    (ha1 : R (false,[(1), (2*a - b - 1), (a + b - 2)]) (true,[(1), (2*a - b - 1), (a + b - 2)]))
    (hE : simpleEdges R [(a), (b), (1)] [(b), (1), (a)] 3) :
    R (false,[(a), (a - 1), (a - 1)]) (true,[(a), (a - 1), (a - 1)]) := by
  unfold simpleEdges at hE
  have cL0 : counts [(a), (b), (1)] [0, 1, 2] [0, (a - b - 1), (a - 2)] = [(a), (a - 1), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have cR0 : counts [(b), (1), (a)] [0, 1, 2] [0, (a - b - 1), (a - 2)] = [(b), (a - b), (2*a - 2)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have e0 : R (false,[(a), (a - 1), (a - 1)]) (true,[(b), (a - b), (2*a - 2)]) := by
    rw [← cL0,← cR0]
    apply hE [0, 1, 2] [0, (a - b - 1), (a - 2)] <;> simp [simpleGood, counts,mass,List.zipIdx,List.count_cons] <;> omega
  have cL1 : counts [(a), (b), (1)] [2, 0, 1] [0, (a - b - 1), (a - 2)] = [(b), (a - b), (2*a - 2)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have cR1 : counts [(b), (1), (a)] [2, 0, 1] [0, (a - b - 1), (a - 2)] = [(1), (2*a - b - 1), (a + b - 2)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have e1 : R (false,[(b), (a - b), (2*a - 2)]) (true,[(1), (2*a - b - 1), (a + b - 2)]) := by
    rw [← cL1,← cR1]
    apply hE [2, 0, 1] [0, (a - b - 1), (a - 2)] <;> simp [simpleGood, counts,mass,List.zipIdx,List.count_cons] <;> omega
  have cL2 : counts [(a), (b), (1)] [1, 2, 0] [0, (a - b - 1), (a - 2)] = [(1), (2*a - b - 1), (a + b - 2)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have cR2 : counts [(b), (1), (a)] [1, 2, 0] [0, (a - b - 1), (a - 2)] = [(a), (a - 1), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have e2 : R (false,[(1), (2*a - b - 1), (a + b - 2)]) (true,[(a), (a - 1), (a - 1)]) := by
    rw [← cL2,← cR2]
    apply hE [1, 2, 0] [0, (a - b - 1), (a - 2)] <;> simp [simpleGood, counts,mass,List.zipIdx,List.count_cons] <;> omega
  exact hR.trans (hR.trans (hR.trans (hR.trans (e0) (hR.symm ha0)) e1) (hR.symm ha1)) e2
#print axioms critical_cycle

theorem critical_a_swap (R : SimpleVertex → SimpleVertex → Prop) (hR : Equivalence R) (a b : Int)
    (h0 : 2≤b)
    (h1 : b<a)
    (ha0 : R (false,[(1), (2*a - 2), (a - 1)]) (true,[(1), (2*a - 2), (a - 1)]))
    (hE : simpleEdges R [(a), (1), (b)] [(1), (a), (b)] 3) :
    R (false,[(a), (a - 1), (a - 1)]) (true,[(a), (a - 1), (a - 1)]) := by
  unfold simpleEdges at hE
  have cL0 : counts [(a), (1), (b)] [0, 1, 2] [0, (a - 2), (a - b - 1)] = [(a), (a - 1), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have cR0 : counts [(1), (a), (b)] [0, 1, 2] [0, (a - 2), (a - b - 1)] = [(1), (2*a - 2), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have e0 : R (false,[(a), (a - 1), (a - 1)]) (true,[(1), (2*a - 2), (a - 1)]) := by
    rw [← cL0,← cR0]
    apply hE [0, 1, 2] [0, (a - 2), (a - b - 1)] <;> simp [simpleGood, counts,mass,List.zipIdx,List.count_cons] <;> omega
  have cL1 : counts [(a), (1), (b)] [1, 0, 2] [0, (a - 2), (a - b - 1)] = [(1), (2*a - 2), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have cR1 : counts [(1), (a), (b)] [1, 0, 2] [0, (a - 2), (a - b - 1)] = [(a), (a - 1), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have e1 : R (false,[(1), (2*a - 2), (a - 1)]) (true,[(a), (a - 1), (a - 1)]) := by
    rw [← cL1,← cR1]
    apply hE [1, 0, 2] [0, (a - 2), (a - b - 1)] <;> simp [simpleGood, counts,mass,List.zipIdx,List.count_cons] <;> omega
  exact hR.trans (hR.trans (e0) (hR.symm ha0)) e1
#print axioms critical_a_swap

theorem critical_disjoint (R : SimpleVertex → SimpleVertex → Prop) (hR : Equivalence R) (a b : Int)
    (h0 : 2≤b)
    (h1 : b+2≤a)
    (ha0 : R (false,[(1), (2*a - 2), (a - 1)]) (true,[(1), (2*a - 2), (a - 1)]))
    (hE : simpleEdges R [(a), (b), (1), (1)] [(1), (1), (a), (b)] 3) :
    R (false,[(a), (a - 1), (a - 1)]) (true,[(a), (a - 1), (a - 1)]) := by
  unfold simpleEdges at hE
  have cL0 : counts [(a), (b), (1), (1)] [0, 2, 1, 2] [0, (a - 2), (a - b - 2)] = [(a), (a - 1), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have cR0 : counts [(1), (1), (a), (b)] [0, 2, 1, 2] [0, (a - 2), (a - b - 2)] = [(1), (2*a - 2), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have e0 : R (false,[(a), (a - 1), (a - 1)]) (true,[(1), (2*a - 2), (a - 1)]) := by
    rw [← cL0,← cR0]
    apply hE [0, 2, 1, 2] [0, (a - 2), (a - b - 2)] <;> simp [simpleGood, counts,mass,List.zipIdx,List.count_cons] <;> omega
  have cL1 : counts [(a), (b), (1), (1)] [1, 2, 0, 2] [0, (a - 2), (a - b - 2)] = [(1), (2*a - 2), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have cR1 : counts [(1), (1), (a), (b)] [1, 2, 0, 2] [0, (a - 2), (a - b - 2)] = [(a), (a - 1), (a - 1)] := by
    simp [counts,mass,List.zipIdx] <;> omega
  have e1 : R (false,[(1), (2*a - 2), (a - 1)]) (true,[(a), (a - 1), (a - 1)]) := by
    rw [← cL1,← cR1]
    apply hE [1, 2, 0, 2] [0, (a - 2), (a - b - 2)] <;> simp [simpleGood, counts,mass,List.zipIdx,List.count_cons] <;> omega
  exact hR.trans (hR.trans (e0) (hR.symm ha0)) e1
#print axioms critical_disjoint
#print axioms bound_b2
#print axioms bound_strict_slack
#print axioms binary_residual_mass
#print axioms common_slots
#print axioms safe_binary_bound
#print axioms residue_arc
end UnequalPaths16
