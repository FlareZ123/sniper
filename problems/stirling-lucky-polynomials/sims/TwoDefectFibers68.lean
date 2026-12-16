import Std

/-! Finite excursion classification and an unbounded-size path-count certificate
for the two-internal-deletion case of reverse Stirling parking. The mathematical
manuscript supplies the bridge from arbitrary parking states to these rules. -/
namespace TwoDefectFibers68

def nz (a : Fin 3) : Nat := if a.val = 0 then 0 else 1

def weight (w : List (Fin 3)) : Nat := (w.map Fin.val).sum

def support (w : List (Fin 3)) : Nat := (w.map nz).sum

def carry (w : List (Fin 3)) : List Nat :=
  w.scanl (fun q a => q + a.val - 1) 0

def closed (w : List (Fin 3)) : Prop :=
  2 <= w.length ∧ weight w = w.length ∧
  (carry w).getD w.length 1 = 0 ∧
  ((List.range (w.length - 1)).all (fun i => (carry w).getD (i+1) 0 > 0)) = true

instance (w : List (Fin 3)) : Decidable (closed w) := by
  unfold closed
  infer_instance

def candidate (w : List (Fin 3)) (j : Nat) : Prop :=
  j + 1 < w.length ∧ (w.getD j 0).val > 0 ∧
  (List.range w.length).all (fun i => i <= j || (w.getD i 0).val != 1) = true ∧
  support w + (if (w.getD j 0).val = 2 ∧ (carry w).getD (j+1) 0 >= 2 then 1 else 0) <= 2

instance (w : List (Fin 3)) (j : Nat) : Decidable (candidate w j) := by
  unfold candidate
  infer_instance

theorem weight_le (w : List (Fin 3)) : weight w <= 2 * support w := by
  induction w with
  | nil => simp [weight, support]
  | cons a w ih =>
    have ha := a.isLt
    change a.val + weight w <= 2 * (nz a + support w)
    have hn : a.val <= 2 * nz a := by
      unfold nz
      by_cases h : a.val = 0 <;> simp [h] <;> omega
    omega

theorem length_le_four (w : List (Fin 3)) (h : closed w) (hc : support w <= 2) :
    w.length <= 4 := by
  have hw := weight_le w
  unfold closed at h
  omega

theorem shape_two : ∀ a b : Fin 3, ∀ j : Fin 2,
    closed [a,b] → candidate [a,b] j.val →
    a.val = 2 ∧ b.val = 0 ∧ j.val = 0 := by decide

theorem shape_three : ∀ a b c : Fin 3, ∀ j : Fin 3,
    closed [a,b,c] → candidate [a,b,c] j.val →
    a.val = 2 ∧ b.val = 1 ∧ c.val = 0 ∧ j.val = 1 := by decide

theorem shape_four : ∀ a b c d : Fin 3, ∀ j : Fin 4,
    closed [a,b,c,d] → candidate [a,b,c,d] j.val →
    a.val = 2 ∧ b.val = 2 ∧ c.val = 0 ∧ d.val = 0 ∧ j.val = 0 := by decide

/- The arbitrary-length conclusion, not just a finite list of examples. -/
theorem internal_candidate (w : List (Fin 3)) (j : Nat)
    (h : closed w) (hc : candidate w j) :
    w.length - 1 - j = 1 ∨ (w = [2,2,0,0] ∧ j = 0) := by
  have hj : j + 1 < w.length := hc.1
  have hs : support w <= 2 := by
    have hh := hc.2.2.2
    omega
  have hl := length_le_four w h hs
  cases w with
  | nil => simp at hj
  | cons a w =>
    cases w with
    | nil => simp at hj
    | cons b w =>
      cases w with
      | nil =>
        have h' := shape_two a b ⟨j, by simp at hj; omega⟩ h hc
        have hj0 : j = 0 := h'.2.2
        simp [hj0]
      | cons c w =>
        cases w with
        | nil =>
          have h' := shape_three a b c ⟨j, by simp at hj; omega⟩ h hc
          have hj1 : j = 1 := h'.2.2.2
          simp [hj1]
        | cons d w =>
          have hw : w = [] := by
            apply List.length_eq_zero_iff.mp
            simp only [List.length_cons] at hl
            omega
          subst w
          have h' := shape_four a b c d ⟨j, by simp at hj; omega⟩ h hc
          right
          refine ⟨?_, h'.2.2.2.2⟩
          have ha : a = 2 := Fin.ext h'.1
          have hb : b = 2 := Fin.ext h'.2.1
          have hc' : c = 0 := Fin.ext h'.2.2.1
          have hd : d = 0 := Fin.ext h'.2.2.2.1
          simp [ha,hb,hc',hd]

/- Counts of successful completions of a fixed suffix. Rules omit the
   deterministic zero move; failing branches may be represented by `fail`.
   The e=2 mixed rule uses the special external-branch bound from the text;
   at e>=3 two successful mixed branches are impossible when m<=2. -/
inductive Cert : Nat → Nat → Nat → Prop where
  | fail (m e : Nat) : Cert m e 0
  | done : Cert 0 0 1
  | external {m e c : Nat} : Cert m e c → Cert m (e+1) c
  | intOne {e c : Nat} : Cert 0 e c → Cert 1 e c
  | intTwo {e a b : Nat} : Cert 1 e a → Cert 1 e b → Cert 2 e (a+b)
  | mixOne {a b : Nat} : Cert 0 1 a → Cert 1 0 b → Cert 1 1 (a+b)
  | mixTwoOne {a b c : Nat} : Cert 1 1 a → Cert 1 1 b → Cert 2 0 c → Cert 2 1 (a+b+c)
  | mixTwoTwo {a b : Nat} : Cert 1 2 a → b <= 2 → Cert 2 2 (a+b)

def cap (m e : Nat) : Nat :=
  if m = 0 then 1 else if m = 1 then (if e = 0 then 1 else 2)
  else (if e = 0 then 2 else 6)

theorem cap_mono_e (m e : Nat) : cap m e <= cap m (e+1) := by
  by_cases hm : m = 0
  · simp [cap,hm]
  by_cases h1 : m = 1
  · by_cases he : e = 0 <;> simp [cap,hm,h1,he]
  · by_cases he : e = 0 <;> simp [cap,hm,h1,he]

theorem count_bound {m e c : Nat} (h : Cert m e c) : c <= cap m e := by
  induction h with
  | fail m e => omega
  | done => decide
  | @external m e c _ ih => exact Nat.le_trans ih (cap_mono_e m e)
  | @intOne e c _ ih =>
    simp [cap] at ih ⊢
    split <;> omega
  | @intTwo e a b _ _ ha hb =>
    simp [cap] at ha hb ⊢
    split at ha <;> simp_all <;> omega
  | mixOne _ _ ha hb => simp [cap] at ha hb ⊢; omega
  | mixTwoOne _ _ _ ha hb hc => simp [cap] at ha hb hc ⊢; omega
  | mixTwoTwo _ hb ha => simp [cap] at ha ⊢; omega

theorem sharp_upper {e c : Nat} (h : Cert 2 e c) : c <= 6 := by
  have hc := count_bound h
  simp [cap] at hc
  split at hc <;> omega

/- Literal small-order insertion enumeration and actual first-free parking. -/
def stirling : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (stirling n).flatMap fun w =>
      (List.range (w.length+1)).map fun i => w.take i ++ [n+1,n+1] ++ w.drop i

def displacementAux (N : Nat) (used : List Nat) : List Nat → Option (List Nat)
  | [] => some []
  | j::w =>
      match (List.range N).find? (fun i => j <= i+1 && !used.contains (i+1)) with
      | none => none
      | some i => (displacementAux N ((i+1)::used) w).map (fun d => (i+1-j)::d)

def displacement (n : Nat) (w : List Nat) : List Nat :=
  (displacementAux (2*n) [] w).getD []

def deficitWords (n k : Nat) : List (List Nat) :=
  ((stirling n).map (displacement n)).filter (fun w => w.count 0 + k == n)

def maxFiber (n k : Nat) : Nat :=
  let ws := deficitWords n k
  (ws.map fun w => ws.count w).foldl max 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem small_orders : maxFiber 3 2 = 1 ∧ maxFiber 4 2 = 2 := by decide

def sixWitnesses : List (List Nat) := [
  [1,1,3,3,5,5,2,2,4,4], [1,1,5,5,3,3,2,2,4,4],
  [3,3,1,1,5,5,2,2,4,4], [3,3,5,5,1,1,2,2,4,4],
  [5,5,1,1,3,3,2,2,4,4], [5,5,3,3,1,1,2,2,4,4]]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem literal_six_witness :
    sixWitnesses.Nodup ∧
    sixWitnesses.all (fun w => (stirling 5).contains w) = true ∧
    sixWitnesses.all (fun w => displacement 5 w == [0,1,0,1,0,1,5,6,5,6]) = true := by decide

#print axioms weight_le
#print axioms internal_candidate
#print axioms count_bound
#print axioms sharp_upper
#print axioms small_orders
#print axioms literal_six_witness
end TwoDefectFibers68
