import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace CPDB11Agent147

-- Literal 0-based entries of the order-eight matrix.
def entry (i j : Nat) : Int :=
  if i == j + 1 then 1
  else if j == i + 1 || j == i + 2 || j == i + 6 then 2
  else 0

def witness (i j : Fin 8) : Int := entry i.val j.val

def family (n : Nat) (H : Fin n -> Fin n -> Int) : Prop :=
  forall i j,
    if i.val == j.val + 1 then H i j = 1
    else if i.val >= j.val then H i j = 0
    else Or (H i j = 0) (Or (H i j = 1) (H i j = 2))

theorem witness_in_family : family 8 witness := by
  intro i j
  unfold witness entry
  by_cases h : i.val = j.val + 1
  · simp [h]
  · by_cases hge : j.val <= i.val
    · simp [h, hge] <;> omega
    · simp [h, hge] <;> omega

-- Direct cofactor coefficient expansion of xI-H, not the Hessenberg recurrence.
-- Rows and columns retain their original indices. The sign is the position
-- of the chosen column in the current minor. Off-diagonal zero terms are skipped.
def coefficient (H : Nat -> Nat -> Int) (rows cols : List Nat) (k : Nat) : Int :=
  match rows with
  | [] => if k == 0 then 1 else 0
  | i :: rs => (cols.zipIdx).foldl (fun total (j,t) =>
      let sign : Int := if t % 2 == 0 then 1 else -1
      if i == j then
        if k == 0 then total
        else total + sign * coefficient H rs (cols.eraseIdx t) (k-1)
      else
        let a := H i j
        if a == 0 then total
        else total - sign * a * coefficient H rs (cols.eraseIdx t) k) 0

def coefficients (n : Nat) (H : Nat -> Nat -> Int) : List Int :=
  (List.range (n+1)).map (fun k => coefficient H (List.range n) (List.range n) k)

def height (xs : List Int) : Nat := xs.foldl (fun m a => max m a.natAbs) 0

theorem witness_coefficients : coefficients 8 entry =
  [-8,-100,-56,80,60,-12,-14,0,1] := by decide

theorem witness_height : height (coefficients 8 entry) = 100 := by
  rw [witness_coefficients]
  decide

theorem refutes_96 : not (height (coefficients 8 entry) <= 96) := by
  rw [witness_height]
  decide

-- The exact cancellation in the grouped two-block/one-block recurrence.
theorem grouped_weight_bound : forall (a b c : Fin 3),
    ((Int.ofNat a.val * Int.ofNat b.val - Int.ofNat c.val).natAbs <= 4) := by decide

-- Rational certificates for the companion growth bounds.
theorem upper_rate : 463 * (463-200)^2 > 4 * (200:Nat)^3 := by decide

theorem lower_rate :
  25*51^9 + 2*25^2*51^8 + 2*25^6*51^4 + 2*25^10 > (51:Nat)^10 := by decide

-- Independently of the direct order-eight cofactor audit, evaluate the
-- Toeplitz Hessenberg recurrence for the order-eleven/twelve witnesses.
def polynomials (lengths : List Nat) : Nat -> List (List Int)
  | 0 => [[1]]
  | n+1 =>
    let prev := polynomials lengths n
    let p := (List.range (n+2)).map (fun k =>
      (if k == 0 then 0 else (prev.headD [])[k-1]?.getD 0) -
      (lengths.filter (fun l => l <= n+1)).foldl (fun s l =>
        s + 2 * ((prev[l-1]?.getD [])[k]?.getD 0)) 0)
    p :: prev

theorem witness11_recurrence : (polynomials [2,3,6,7] 11).headD [] =
  [-168,216,976,160,-850,-376,224,144,-18,-20,0,1] := by decide

theorem witness12_recurrence : (polynomials [2,3,6,7] 12).headD [] =
  [-244,-928,576,2240,400,-1356,-574,288,180,-20,-22,0,1] := by decide

-- The exact final count inequalities, conditional on the block counts
-- and injection established in the prose and independent Python census.
theorem r9_bounds : (1104-16*12 <= (976:Nat)) /\
    (2480-16*30 <= (2240:Nat)) /\
    (16*60+4*24-8*10 = (976:Nat)) /\
    (16*140+4*40-8*20 = (2240:Nat)) := by decide

theorem r10_bounds : (2568-16*24 <= (2240:Nat)) /\
    (2328-88 = (2240:Nat)) /\
    (2328-8*(30-12) <= (2240:Nat)) := by decide

#print axioms witness_in_family
#print axioms witness_coefficients
#print axioms witness_height
#print axioms refutes_96
#print axioms grouped_weight_bound
#print axioms upper_rate
#print axioms lower_rate
#print axioms witness11_recurrence
#print axioms witness12_recurrence
#print axioms r9_bounds
#print axioms r10_bounds

end CPDB11Agent147
