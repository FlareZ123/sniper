from pathlib import Path
import json
root = Path(__file__).resolve().parent
data = json.loads((root/'two_copy_integer_certificate_agent44.json').read_text())
prefix = (root/'ErdosPotential44.lean').read_text()
def match_def(name, fin, values):
    lines=[f'def {name} (i : Fin {fin}) : '+('Nat' if name=='supportMask' else 'Int')+' :=', '  match i.val with']
    for i,v in enumerate(values[:-1]): lines.append(f'  | {i} => {v}')
    lines.append(f'  | _ => {values[-1]}')
    return '\n'.join(lines)+'\n'
body = r'''

/-! Literal order-72 prefix-factor counterexample.  The preceding generic
+additive-potential criterion is copied verbatim from Agent 44's independently
+kernel-checked ErdosPotential44.lean.  All finite certificates below use
+ordinary kernel `decide`, never native_decide. -/

namespace PrefixCounterexample44
open ErdosPotential44
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def denom : Int := 20711697897040605

def rowType (i : Fin 72) : Fin 8 :=
  if i.val < 3 then 0
  else if h : i.val < 8 then ⟨i.val - 2, by omega⟩
  else if i.val < 69 then 6 else 7

def columnType (i : Fin 72) : Fin 9 :=
  if h : i.val < 6 then ⟨i.val, by omega⟩
  else if i.val < 9 then 6
  else if i.val < 69 then 7 else 8

@DATA@

def hasEdge (i : Fin 8) (j : Fin 9) : Bool :=
  Nat.testBit (supportMask i) j.val

def blockNumerator (i : Fin 8) (j : Fin 9) : Int :=
  if hasEdge i j = true then rowNumerator i + columnNumerator j else 0

def numerator (i j : Fin 72) : Int := blockNumerator (rowType i) (columnType j)

def matrix (i j : Fin 72) : Rat := (numerator i j : Rat) / (denom : Rat)

def rowPotential (i : Fin 72) : Rat := (rowNumerator (rowType i) : Rat) / (denom : Rat)
def columnPotential (j : Fin 72) : Rat := (columnNumerator (columnType j) : Rat) / (denom : Rat)

def isum {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | a :: as, f => f a + isum as f

def matching (i : Fin 72) : Fin 72 :=
  match i.val with
  | 0 => 0
  | 1 => 6
  | 2 => 7
  | 3 => 1
  | 4 => 3
  | 5 => 4
  | 6 => 2
  | 7 => 5
  | _ => i

-- Only eight row types and nine column types are checked.  Each of these
-- sums still ranges over every one of the 72 literal opposite vertices.
theorem row_certificate : ∀ i : Fin 8,
    isum (indices 72) (fun j => blockNumerator i (columnType j)) = denom := by decide

theorem column_certificate : ∀ j : Fin 9,
    isum (indices 72) (fun i => blockNumerator (rowType i) j) = denom := by decide

theorem potential_certificate : ∀ i : Fin 8, ∀ j : Fin 9,
    0 ≤ rowNumerator i + columnNumerator j := by decide

theorem matching_permutation : IsPermutation 72 matching := by
  unfold IsPermutation
  decide

theorem matching_support : ∀ i : Fin 72, numerator i (matching i) ≠ 0 := by decide

theorem denom_nonzero : denom ≠ 0 := by decide

theorem denom_rat_nonzero : (denom : Rat) ≠ 0 := by
  intro h
  exact denom_nonzero (Rat.intCast_eq_zero_iff.mp h)

theorem qsum_scale {α : Type} (as : List α) (f : α → Int) (D : Rat) :
    qsum as (fun a => (f a : Rat) / D) = (isum as f : Rat) / D := by
  induction as with
  | nil => simp only [qsum, isum, Rat.intCast_zero, Rat.div_def, Rat.zero_mul]
  | cons a as ih =>
      simp only [qsum, isum]
      rw [ih]
      simp only [Rat.intCast_add, Rat.div_def, Rat.add_mul]

theorem scale_add (a b : Int) (D : Rat) :
    ((a + b : Int) : Rat) / D = (a : Rat) / D + (b : Rat) / D := by
  simp only [Rat.intCast_add, Rat.div_def, Rat.add_mul]

theorem scale_cancel (a : Int) :
    (denom : Rat) * ((a : Rat) / (denom : Rat)) = (a : Rat) := by
  rw [Rat.div_def, ← Rat.mul_assoc, Rat.mul_comm (denom : Rat) (a : Rat),
    Rat.mul_assoc, Rat.mul_inv_cancel _ denom_rat_nonzero, Rat.mul_one]

theorem matrix_clearing (i j : Fin 72) :
    (denom : Rat) * matrix i j = (numerator i j : Rat) := scale_cancel (numerator i j)

theorem row_margins (i : Fin 72) : qsum (indices 72) (matrix i) = 1 := by
  unfold matrix numerator
  rw [qsum_scale, row_certificate]
  exact Rat.mul_inv_cancel _ denom_rat_nonzero

theorem column_margins (j : Fin 72) :
    qsum (indices 72) (fun i => matrix i j) = 1 := by
  unfold matrix numerator
  rw [qsum_scale, column_certificate]
  exact Rat.mul_inv_cancel _ denom_rat_nonzero

theorem positive_extension (i j : Fin 72) :
    0 ≤ rowPotential i + columnPotential j := by
  unfold rowPotential columnPotential
  rw [← scale_add]
  have hp : (0 : Rat) ≤ ((rowNumerator (rowType i) + columnNumerator (columnType j) : Int) : Rat) :=
    Rat.intCast_nonneg.mpr (potential_certificate (rowType i) (columnType j))
  have hd : (0 : Rat) < (denom : Rat) := Rat.intCast_pos.mpr (by decide)
  exact Rat.mul_nonneg hp (Rat.le_of_lt (Rat.inv_pos.mpr hd))

theorem support_value (i j : Fin 72) (hne : matrix i j ≠ 0) :
    matrix i j = rowPotential i + columnPotential j := by
  by_cases h : hasEdge (rowType i) (columnType j) = true
  · unfold matrix numerator rowPotential columnPotential
    rw [blockNumerator, if_pos h, scale_add]
  · have hz : matrix i j = 0 := by
      simp only [matrix, numerator, blockNumerator, if_neg h,
        Rat.intCast_zero, Rat.div_def, Rat.zero_mul]
    exact False.elim (hne hz)

theorem matching_nonzero (i : Fin 72) : matrix i (matching i) ≠ 0 := by
  intro h
  have hc := matrix_clearing i (matching i)
  rw [h, Rat.mul_zero] at hc
  exact matching_support i (Rat.intCast_eq_zero_iff.mp hc.symm)

theorem literal_erdos : Erdos 72 matrix :=
  additive_erdos 72 matrix rowPotential columnPotential
    row_margins column_margins positive_extension support_value
    matching matching_permutation matching_nonzero

-- Exact least denominator, using a single actual entry plus an explicit
-- Bezout certificate.  This is stronger than only checking L clears E.
def Clears (d : Int) : Prop :=
  ∀ i j : Fin 72, ∃ a : Int, (d : Rat) * matrix i j = (a : Rat)

theorem denom_clears : Clears denom := by
  intro i j
  exact ⟨numerator i j, matrix_clearing i j⟩

theorem witness_numerator : numerator 0 69 = 2342376780835529 := by decide

theorem witness_bezout :
    (7007412733824974 : Int) * 2342376780835529 +
      (-792499048751969) * denom = 1 := by decide

theorem clears_implies_multiple (d : Int) (hd : Clears d) : denom ∣ d := by
  obtain ⟨a, ha⟩ := hd 0 69
  have hb := matrix_clearing 0 69
  rw [witness_numerator] at hb
  have hx : d * 2342376780835529 = denom * a := by
    apply Rat.intCast_inj.mp
    simp only [Rat.intCast_mul]
    rw [← hb, ← Rat.mul_assoc, Rat.mul_comm (d : Rat) (denom : Rat),
      Rat.mul_assoc, ha]
  refine ⟨7007412733824974 * a + (-792499048751969) * d, ?_⟩
  calc
    d = d * ((7007412733824974 : Int) * 2342376780835529 +
        (-792499048751969) * denom) := by rw [witness_bezout, Int.mul_one]
    _ = 7007412733824974 * (d * 2342376780835529) +
        denom * ((-792499048751969) * d) := by grind
    _ = 7007412733824974 * (denom * a) +
        denom * ((-792499048751969) * d) := by rw [hx]
    _ = denom * (7007412733824974 * a + (-792499048751969) * d) := by grind

theorem exact_lcd : 0 < denom ∧ Clears denom ∧
    ∀ d : Int, Clears d → denom ∣ d :=
  ⟨by decide, denom_clears, clears_implies_multiple⟩

-- The literal entry differences carry the weighted length-three chain
-- with word (65,65,65), initial group size 3, and source 1/3.
def x1 : Rat := matrix 3 65 - matrix 0 65
def x2 : Rat := matrix 65 1 - matrix 65 0
def x3 : Rat := matrix 7 65 - matrix 6 65

theorem difference_clearing (i j k l : Fin 72) :
    (denom : Rat) * (matrix i j - matrix k l) =
      ((numerator i j - numerator k l : Int) : Rat) := by
  simp only [Rat.intCast_sub, Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg]
  rw [matrix_clearing, matrix_clearing]

theorem mode_clearings :
    (denom : Rat) * x1 = 106289324946816 ∧
    (denom : Rat) * x2 = -4906822529505 ∧
    (denom : Rat) * x3 = 75489577377 := by
  have h1 := difference_clearing 3 65 0 65
  have h2 := difference_clearing 65 1 65 0
  have h3 := difference_clearing 7 65 6 65
  have n1 : numerator 3 65 - numerator 0 65 = 106289324946816 := by decide
  have n2 : numerator 65 1 - numerator 65 0 = -4906822529505 := by decide
  have n3 : numerator 7 65 - numerator 6 65 = 75489577377 := by decide
  rw [n1] at h1
  rw [n2] at h2
  rw [n3] at h3
  exact ⟨h1, h2, h3⟩

theorem mode_equations :
    65 * x1 + x2 = (1 : Rat) / 3 ∧
    3 * x1 + 65 * x2 + x3 = 0 ∧ x2 + 65 * x3 = 0 := by
  obtain ⟨h1, h2, h3⟩ := mode_clearings
  simp only [denom, Rat.intCast_ofNat] at h1 h2 h3
  grind

theorem source_continuants :
    (65 : Int) * 65 - 3 = 4222 ∧ 65 * 4222 - 65 = 274365 := by decide

theorem full_endpoint : (274365 : Rat) * x3 = 1 := by
  obtain ⟨h1, h2, h3⟩ := mode_equations
  grind

theorem full_divides : (274365 : Int) ∣ denom := by decide

theorem prefix_failure : ¬ (4222 : Int) ∣ 2 * denom := by decide

#print axioms literal_erdos
#print axioms exact_lcd
#print axioms mode_equations
#print axioms full_endpoint
#print axioms prefix_failure

end PrefixCounterexample44
'''
body=body.replace('\n+','\n')
defs=match_def('rowNumerator',8,data['row_type_potential_numerators'])+'\n'+match_def('columnNumerator',9,data['column_type_potential_numerators'])+'\n'+match_def('supportMask',8,data['row_type_column_type_support_masks'])
body=body.replace('@DATA@',defs)
(root/'PrefixCounterexample44.lean').write_text(prefix+body)
expected={
 'PrefixCounterexample44.literal_erdos':'ErdosPotential44.Erdos 72 PrefixCounterexample44.matrix',
 'PrefixCounterexample44.exact_lcd':'0 < (20711697897040605 : Int) ∧ (∀ i j : Fin 72, ∃ a : Int, (20711697897040605 : Rat) * PrefixCounterexample44.matrix i j = (a : Rat)) ∧ ∀ d : Int, (∀ i j : Fin 72, ∃ a : Int, (d : Rat) * PrefixCounterexample44.matrix i j = (a : Rat)) → (20711697897040605 : Int) ∣ d',
 'PrefixCounterexample44.mode_equations':'(65 : Rat) * (PrefixCounterexample44.matrix 3 65 - PrefixCounterexample44.matrix 0 65) + (PrefixCounterexample44.matrix 65 1 - PrefixCounterexample44.matrix 65 0) = (1 : Rat) / 3 ∧ 3 * (PrefixCounterexample44.matrix 3 65 - PrefixCounterexample44.matrix 0 65) + 65 * (PrefixCounterexample44.matrix 65 1 - PrefixCounterexample44.matrix 65 0) + (PrefixCounterexample44.matrix 7 65 - PrefixCounterexample44.matrix 6 65) = 0 ∧ (PrefixCounterexample44.matrix 65 1 - PrefixCounterexample44.matrix 65 0) + 65 * (PrefixCounterexample44.matrix 7 65 - PrefixCounterexample44.matrix 6 65) = 0',
 'PrefixCounterexample44.full_endpoint':'(274365 : Rat) * (PrefixCounterexample44.matrix 7 65 - PrefixCounterexample44.matrix 6 65) = 1',
 'PrefixCounterexample44.prefix_failure':'¬ (4222 : Int) ∣ 2 * (20711697897040605 : Int)'
}
(root/'prefix_counterexample_expected.json').write_text(json.dumps(expected,indent=2,ensure_ascii=False)+'\n')
print('source lines',len((prefix+body).splitlines()),'bytes',len((prefix+body).encode()))
print('strict statements',len(expected))
