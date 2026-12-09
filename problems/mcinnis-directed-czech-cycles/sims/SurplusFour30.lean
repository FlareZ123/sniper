import Std

namespace SurplusFour30

-- A row of mask m and multiplicity n represents n vertices incident to
-- exactly those column types whose bit is set.
def bit (m i : Nat) : Nat := (m / 2^i) % 2

def rowWeight (weights : List Nat) (m : Nat) : Nat :=
  ((List.range weights.length).map fun i => bit m i * weights[i]!).sum

def colSize (rows : List (Nat × Nat)) (i : Nat) : Nat :=
  (rows.map fun r => bit r.1 i * r.2).sum

def certificate (k r : Nat) (weights : List Nat) (rows : List (Nat × Nat)) : Bool :=
  weights.length == 6 &&
  weights.all (fun w => 0 < w && w < k) &&
  rows.all (fun r => 0 < r.1 && r.1 < 64 && 0 < r.2 && rowWeight weights r.1 == k) &&
  (rows.map Prod.snd).sum == 2*k+r &&
  (List.range 6).all (fun i => colSize rows i == k) &&
  (List.range 6).all (fun i => (List.range 6).all fun j =>
    i == j || rows.any (fun r => bit r.1 i != bit r.1 j))

theorem fifth : certificate 5 1 [1,1,1,2,2,4]
  [(15,1),(23,1),(26,3),(28,1),(33,3),(36,2)] = true := by decide

theorem sixth : certificate 6 1 [1,1,1,3,3,4]
  [(15,1),(23,1),(24,5),(35,2),(37,2),(38,2)] = true := by decide

theorem seventh : certificate 7 1 [1,1,2,3,3,5]
  [(15,1),(23,1),(25,3),(26,3),(35,2),(36,5)] = true := by decide

theorem twoSevenths : certificate 7 2 [1,1,2,3,4,5]
  [(15,2),(21,1),(22,1),(24,5),(35,4),(36,3)] = true := by decide

theorem eighth : certificate 8 1 [1,2,2,3,4,5]
  [(15,1),(22,5),(25,3),(35,2),(37,2),(40,4)] = true := by decide

-- Isolated-edge peeling leaves at most three full k-blocks worth of
-- vertices in a support-surplus-four instance.
theorem residualBound (p k r s : Nat) (_hk : 0 < k) (hr : 0 < r)
    (hs : s ≤ p+4) (hinc : 2*(p*k+r) ≤ s*k) : p ≤ 3 := by
  by_cases hp : p ≤ 3
  · exact hp
  · have h1 : s*k ≤ (p+4)*k := Nat.mul_le_mul_right k hs
    have h2 : (p+4)*k ≤ (p+p)*k := Nat.mul_le_mul_right k (by omega)
    simp only [Nat.add_mul] at h1 h2
    omega

-- For p=3 and s=7 the incidence bound gives r <= k/2.
theorem halfBound (k r : Nat) (h : 2*(3*k+r) ≤ 7*k) : 2*r ≤ k := by omega

#print axioms fifth
#print axioms sixth
#print axioms seventh
#print axioms twoSevenths
#print axioms eighth
#print axioms residualBound
#print axioms halfBound

end SurplusFour30
