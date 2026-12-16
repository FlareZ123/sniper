import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

namespace RankElevenOdd90

private def C2 (n : Nat) : Nat := n*(n-1)/2
private def highFuel : Nat → Nat → Nat → List (List Nat)
  | 0, _, _ => [[]]
  | fuel+1, m, hi => [] :: ((List.range (min hi (2*m+1)+1)).filter (· ≥ 2)).flatMap
      (fun i => (highFuel fuel (m-i/2) i).map (i::·))
private def high (m hi : Nat) := highFuel m m hi

/-- The arithmetic enumeration includes every recursively admissible profile. -/
private def admissible (m hi : Nat) : List Nat → Prop
  | [] => True
  | i::H => 2 ≤ i ∧ i ≤ hi ∧ i/2 ≤ m ∧ admissible (m-i/2) i H

theorem high_complete (H : List Nat) (m hi fuel : Nat)
    (ha : admissible m hi H) (hlen : H.length ≤ fuel) :
    H ∈ highFuel fuel m hi := by
  induction H generalizing m hi fuel with
  | nil => cases fuel <;> simp [highFuel]
  | cons i H ih =>
    cases fuel with
    | zero => simp at hlen
    | succ fuel =>
      obtain ⟨hl, hh, hm, ht⟩ := ha
      have hlen' : H.length ≤ fuel := by simp at hlen; omega
      have hi' : i ∈ (List.range (min hi (2*m+1)+1)).filter (· ≥ 2) := by
        simp only [List.mem_filter, List.mem_range, decide_eq_true_eq]
        exact ⟨by omega, hl⟩
      simp only [highFuel, List.mem_cons, List.cons_ne_nil, false_or, List.mem_flatMap]
      exact ⟨i, hi', List.mem_map.mpr ⟨H, ih (m-i/2) i fuel ht hlen', rfl⟩⟩

private def deg (H : List Nat) : Nat := (H.map (fun i => C2 (i+1))).sum
private def paircap (H : List Nat) : Nat :=
  match H with
  | [] => 0
  | i::T => (T.map (fun j => min ((i+1)/2) ((j+1)/2))).sum + paircap T
private def crosscap (H O : List Nat) : Nat :=
  (H.map (fun i => (O.map (fun j => min ((i+1)/2) ((j+1)/2))).sum)).sum
private def degreeOK (low : Nat) (H : List Nat) : Bool :=
  (List.range (H.length+1)).all (fun k =>
    decide (deg (H.take k) ≤ low+2*paircap (H.take k)+crosscap (H.take k) (H.drop k)))
private def frontier (e tmin qmin hi : Nat) : List (Nat × List Nat) :=
  ((high ((e-tmin)/2) hi).filterMap fun H =>
    let low := e-H.sum
    let t := low+(H.map (· % 2)).sum
    let q := low+(H.map (fun i => i*i)).sum
    if H.sum ≤ e ∧ tmin ≤ t ∧ qmin ≤ q ∧ (q+e)%4=0 ∧ degreeOK low H
    then some (low,H) else none)

theorem no_43_49 : frontier 59 49 181 9 = [] := by decide

theorem three_47_45 : frontier 67 47 173 10 =
    [(45,[7,7,5,3]), (45,[9,5,3,3,2]), (44,[9,5,3,3,3])] := by decide
#print axioms high_complete
#print axioms no_43_49
#print axioms three_47_45
end RankElevenOdd90
