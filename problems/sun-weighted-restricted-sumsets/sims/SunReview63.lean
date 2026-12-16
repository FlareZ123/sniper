import Std

/-! Independent literal characteristic-zero counterexample to Sun's MO 316143.
    Uses the core Lean rational type, not a surrogate residue count. -/
namespace SunReview63

def A : List Rat := [0,1,2,3]
def w (i : Fin 3) : Nat := if i = 2 then 2 else 1

def sourceSum (a : Fin 3 → Rat) : Rat :=
  (List.ofFn (fun i => (w i : Rat) * a i)).sum

def literalImage (s : Rat) : Prop :=
  ∃ a : Fin 3 → Rat, Function.Injective a ∧ (∀ i, a i ∈ A) ∧ s = sourceSum a

def vals : List Rat := [3,4,5,7,8,9]

def tuple (x y z : Rat) : Fin 3 → Rat :=
  fun i => if i = 0 then x else if i = 1 then y else z

theorem fin3_cases (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by
  omega

theorem tuple_eq (a : Fin 3 → Rat) : a = tuple (a 0) (a 1) (a 2) := by
  funext i
  rcases fin3_cases i with h | h | h <;> subst i <;> simp [tuple]

theorem sum_tuple (x y z : Rat) : sourceSum (tuple x y z) = x + y + 2*z := by
  simp [sourceSum, List.ofFn_succ, w, tuple]
  simp [Rat.add_zero, Rat.add_assoc]

theorem tuple_inj {x y z : Rat} (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    Function.Injective (tuple x y z) := by
  intro i j h
  rcases fin3_cases i with hi | hi | hi <;> subst i <;>
    rcases fin3_cases j with hj | hj | hj <;> subst j <;> simp_all [tuple]

theorem tuple_mem {x y z : Rat} (hx : x ∈ A) (hy : y ∈ A) (hz : z ∈ A) :
    ∀ i, tuple x y z i ∈ A := by
  intro i
  rcases fin3_cases i with h | h | h <;> subst i <;> simp_all [tuple]

theorem lift_mem (x : Rat) (h : x ∈ A) : ∃ i : Fin 4, x = (i.val : Rat) := by
  simp [A] at h
  rcases h with h | h | h | h
  · exact ⟨0,h⟩
  · exact ⟨1,h⟩
  · exact ⟨2,h⟩
  · exact ⟨3,h⟩

def natVals : List Nat := [3,4,5,7,8,9]

theorem cast_weighted_rat (x y z : Nat) :
    ((x+y+2*z : Nat) : Rat) = (x : Rat) + (y : Rat) + 2*(z : Rat) := by
  simp only [Rat.natCast_add, Rat.natCast_mul]
  rfl

theorem finite_upper_nat : ∀ i j k : Fin 4, i ≠ j → i ≠ k → j ≠ k →
    i.val+j.val+2*k.val ∈ natVals := by decide

theorem finite_upper (i j k : Fin 4) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    (i.val : Rat) + (j.val : Rat) + 2*(k.val : Rat) ∈ vals := by
  rw [← cast_weighted_rat]
  change ((i.val+j.val+2*k.val : Nat) : Rat) ∈ natVals.map (fun (x : Nat) => (x : Rat))
  exact List.mem_map.mpr ⟨_, finite_upper_nat i j k hij hik hjk, rfl⟩

theorem rat_witness_eq (x y z s : Nat) (hs : s = x+y+2*z) :
    (s : Rat) = (x : Rat)+(y : Rat)+2*(z : Rat) := by
  rw [← cast_weighted_rat, hs]

theorem literal_to_vals (s : Rat) : literalImage s → s ∈ vals := by
  rintro ⟨a,inj,mem,hs⟩
  obtain ⟨i,hi⟩ := lift_mem (a 0) (mem 0)
  obtain ⟨j,hj⟩ := lift_mem (a 1) (mem 1)
  obtain ⟨k,hk⟩ := lift_mem (a 2) (mem 2)
  have hij : i ≠ j := by
    intro h; subst j
    have e : (0 : Fin 3) = 1 := inj (hi.trans hj.symm)
    omega
  have hik : i ≠ k := by
    intro h; subst k
    have e : (0 : Fin 3) = 2 := inj (hi.trans hk.symm)
    omega
  have hjk : j ≠ k := by
    intro h; subst k
    have e : (1 : Fin 3) = 2 := inj (hj.trans hk.symm)
    omega
  have hsum : sourceSum a = a 0 + a 1 + 2*a 2 := by
    conv => lhs; rw [tuple_eq a]
    exact sum_tuple _ _ _
  rw [hs,hsum,hi,hj,hk]
  exact finite_upper i j k hij hik hjk

theorem witness (x y z s : Rat) (hx : x ∈ A) (hy : y ∈ A) (hz : z ∈ A)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) (hs : s = x+y+2*z) :
    literalImage s := by
  exact ⟨tuple x y z,tuple_inj hxy hxz hyz,tuple_mem hx hy hz,hs.trans (sum_tuple x y z).symm⟩

theorem vals_to_literal (s : Rat) : s ∈ vals → literalImage s := by
  intro h
  simp [vals] at h
  rcases h with h | h | h | h | h | h <;> subst s
  · exact witness 1 2 0 3 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (rat_witness_eq 1 2 0 3 (by decide))
  · exact witness 1 3 0 4 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (rat_witness_eq 1 3 0 4 (by decide))
  · exact witness 0 1 2 5 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (rat_witness_eq 0 1 2 5 (by decide))
  · exact witness 0 3 2 7 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (rat_witness_eq 0 3 2 7 (by decide))
  · exact witness 0 2 3 8 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (rat_witness_eq 0 2 3 8 (by decide))
  · exact witness 1 2 3 9 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (rat_witness_eq 1 2 3 9 (by decide))

theorem exact_image (s : Rat) : literalImage s ↔ s ∈ vals :=
  ⟨literal_to_vals s, vals_to_literal s⟩

-- Literal arithmetic hypotheses and source bound in characteristic zero.
def n : Nat := 3
def weightList : List Nat := List.ofFn w
def m : Nat := A.length

def sourceBound : Nat :=
  (m-n)*weightList.sum +
  ((List.range (n/2)).map (fun i =>
    (n+1-2*(i+1))*(weightList[n-(i+1)]! - weightList[i]!))).sum + 1

theorem hypotheses : n ≥ 3 ∧ A.Nodup ∧ m ≥ n + (if n = 3 then 1 else 0) ∧
    weightList.length = n ∧ (∀ x ∈ weightList, 0 < x) ∧
    weightList.foldl Nat.gcd 0 = 1 ∧
    (∀ i : Fin 2, w i.succ - w i.castSucc ∈ ([0,1] : List Nat) ∧ w i.castSucc ≤ w i.succ) := by decide

theorem exact_counterexample :
    A.Nodup ∧ vals.Nodup ∧ (∀ s : Rat, literalImage s ↔ s ∈ vals) ∧
    sourceBound = 7 ∧ vals.length = 6 ∧ vals.length < sourceBound := by
  exact ⟨by decide,by decide,exact_image,by decide,by decide,by decide⟩

#print axioms fin3_cases
#print axioms tuple_eq
#print axioms sum_tuple
#print axioms tuple_inj
#print axioms lift_mem
#print axioms finite_upper
#print axioms exact_image
#print axioms hypotheses
#print axioms exact_counterexample
end SunReview63
