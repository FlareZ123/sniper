import Std

namespace MixedStrong66

/-- The nonunit joint slots contribute their number plus the excess. -/
theorem specialMassBound (S t E J W : Nat)
    (hr : E ≤ 2 * (S-t)) (ht : t ≤ S) (hj : J ≤ 4*t)
    (hw : W = J+E) : W ≤ 2*(S+t) := by omega

/-- A nonzero slot difference has a positive complement on either side. -/
theorem transferMasses (W u d h h' : Nat)
    (_hu : 0 < u) (_hd : 0 < d) (hh' : 0 < h')
    (hs : W = h+u) (ht : W = h'+(u+d)) :
    h = h'+d ∧ d+u+1 ≤ W := by omega

/-- The transfer preserves mass and both active labels. -/
theorem forwardTransfer (a c h u d : Nat) (hu : 0 < u)
    (hh : d < h) (ha : h ≤ a) (hc : u ≤ c) :
    0 < a-d ∧ 0 < c+d ∧ (a-d)+(c+d)=a+c ∧
    a-d ≥ h-d ∧ c+d ≥ u+d := by omega

/-- Residue-conserving transfers with unit recipient permit reverse concentration. -/
theorem reverseConcentrate (a c h d r : Nat)
    (hd : 0 < d) (hr : 0 < r) (hc : c ≥ r+d) (ha : a ≥ h) :
    c ≥ d+1 ∧ c-d ≥ r ∧ a+d ≥ h ∧ (a+d)+(c-d)=a+c := by omega

/-- A common-unit slot can place all but one singleton at arbitrary positions. -/
theorem ordinaryBudget (n H k W l : Nat) (hk : k ≤ H*k)
    (hn : H*(k+1) ≤ n) (hw : W ≤ H) (hl : l ≤ k) : l ≤ n-W := by
  rw [Nat.mul_add] at hn
  simp at hn
  omega

/-- The smaller repeated representative of a positive residue is at most d+1. -/
def repeatRep (r d : Nat) : Nat := if r=1 then r+d else r

theorem repeatRepBounds (r d : Nat) (hr : 0 < r) (_hd : 0 < d)
    (hrd : r ≤ d) : 2 ≤ repeatRep r d ∧ repeatRep r d ≤ d+1 := by
  unfold repeatRep
  split <;> omega

theorem repeatRepResidue (r d : Nat) : repeatRep r d % d = r % d := by
  unfold repeatRep
  split
  · simp
  · rfl

/-- The single reservoir can promote every singleton without running out of mass. -/
theorem promotionBudget (n H k d s : Nat) (hs : s ≤ k)
    (hk : 1 ≤ k) (hd : d+1 ≤ H) (hn : H*(k+1) ≤ n) :
    H ≤ n-(s-1)*(d+1) := by
  have h1 : (s-1)*(d+1) ≤ (k-1)*H :=
    Nat.le_trans (Nat.mul_le_mul_right _ (by omega)) (Nat.mul_le_mul_left _ hd)
  have h2 : (k-1)*H+H = k*H := by
    have he : k - 1 + 1 = k := by omega
    calc
      (k-1)*H+H = (k-1+1)*H := by rw [Nat.add_mul]; simp
      _ = k*H := by rw [he]
  rw [Nat.mul_add, Nat.mul_comm H k] at hn
  simp at hn
  omega

/-- Two concentrated repeated representatives have ample combined mass. -/
theorem twoReservoirBudget (n H k d s : Nat) (hs : s ≤ k)
    (hk : 2 ≤ k) (hd : d+1 ≤ H) (hn : H*(k+1) ≤ n) :
    2*H ≤ n-(s-2)*(d+1) := by
  have h1 : (s-2)*(d+1) ≤ (k-2)*H :=
    Nat.le_trans (Nat.mul_le_mul_right _ (by omega)) (Nat.mul_le_mul_left _ hd)
  have h2 : (k-2)*H+2*H = k*H := by
    rw [← Nat.add_mul]
    congr 1 <;> omega
  rw [Nat.mul_add, Nat.mul_comm H k] at hn
  simp at hn
  omega

theorem forwardOrReverse (a c h d : Nat) (hh : d < h)
    (ha : d+1 ≤ a) (hs : 2*h ≤ a+c) :
    h ≤ a ∨ (d+1 ≤ a ∧ h-d ≤ c) := by omega

/-- Raising the minimal positive residues of just two labels costs at most H. -/
theorem residueLiftBudget (n H k d h u : Nat) (hd : d ≤ H)
    (hw : h+u ≤ H) (hn : H*(k+1) ≤ n) : k*d+h+u ≤ n := by
  have h1 : k*d ≤ k*H := Nat.mul_le_mul_left _ hd
  rw [Nat.mul_add, Nat.mul_comm H k] at hn
  simp at hn
  omega

/-- Exact, bounded positive representative with specified lower bound. -/
def liftResidue (r d h : Nat) : Nat :=
  if h ≤ r then r else r+d*((h-r+d-1)/d)

theorem liftResidueMod (r d h : Nat) : liftResidue r d h % d = r % d := by
  unfold liftResidue
  split
  · rfl
  · exact Nat.add_mul_mod_self_left _ _ _

theorem liftResidueBounds (r d h : Nat) (_hr : 0 < r) (hd : 0 < d)
    (hrd : r ≤ d) (hh : 0 < h) : h ≤ liftResidue r d h ∧ liftResidue r d h < h+d := by
  unfold liftResidue
  split
  · rename_i hle
    omega
  · rename_i hn
    have he : d*((h-r+d-1)/d)+(h-r+d-1)%d=h-r+d-1 := Nat.div_add_mod _ _
    have hm : (h-r+d-1)%d<d := Nat.mod_lt _ hd
    omega

/-- Counting nonunit residues in a fixed mark multiset forces all free slots to be units. -/
def nonunit (D w : Nat) : Bool := w % D != 1 % D

theorem countUnitCopies (D m : Nat) :
    List.countP (nonunit D) (List.replicate m 1) = 0 := by
  simp [List.countP_replicate, nonunit]

theorem allOrdinaryUnits (D m : Nat) (shape blocks free : List Nat)
    (hp : (blocks++free).Perm (shape++List.replicate m 1))
    (hb : (blocks.map (fun x => x%D)).Perm (shape.map (fun x => x%D))) :
    ∀ x ∈ free, x%D=1%D := by
  have he := hp.countP_eq (nonunit D)
  rw [List.countP_append, List.countP_append, countUnitCopies] at he
  have hb' := hb.countP_eq (fun x => x != 1%D)
  simp only [List.countP_map, Function.comp_def] at hb'
  change List.countP (nonunit D) blocks = List.countP (nonunit D) shape at hb'
  have hz : List.countP (nonunit D) free=0 := by omega
  intro x hx
  have hn := (List.countP_eq_zero.mp hz) x hx
  simp [nonunit] at hn
  exact hn

/-- A local representation cannot have more nonunit classes than the shape has marks. -/
theorem nonunitBound (D m : Nat) (shape weights : List Nat)
    (hp : weights.Perm (shape++List.replicate m 1)) :
    List.countP (nonunit D) weights ≤ shape.length := by
  rw [hp.countP_eq (nonunit D), List.countP_append, countUnitCopies, Nat.add_zero]
  exact List.countP_le_length

/-- Integer periods admit Euclid's algorithm, with no division by a period in the proof. -/
def Period {β : Type} (f : Int → β) (d : Nat) : Prop := ∀ x, f (x+(d:Int))=f x

theorem periodZero {β : Type} (f : Int → β) : Period f 0 := by
  intro x; simp

theorem periodMul {β : Type} (f : Int → β) (d : Nat) (hp : Period f d) (q : Nat) :
    Period f (d*q) := by
  induction q with
  | zero => simp [periodZero]
  | succ q ih =>
    intro x
    rw [Nat.mul_succ]
    have he : x+((d*q+d:Nat):Int) = (x+(d*q:Nat))+(d:Int) := by
      simp [Int.add_assoc]
    rw [he, hp, ih]

theorem periodSub {β : Type} (f : Int → β) (a b : Nat)
    (ha : Period f a) (hb : Period f b) (hle : b ≤ a) : Period f (a-b) := by
  intro x
  have he : x+((a-b:Nat):Int)+(b:Int)=x+(a:Int) := by omega
  calc
    f (x+((a-b:Nat):Int)) = f (x+((a-b:Nat):Int)+(b:Int)) := (hb _).symm
    _ = f (x+(a:Int)) := by rw [he]
    _ = f x := ha _

theorem periodGcd {β : Type} (f : Int → β) (a b : Nat)
    (ha : Period f a) (hb : Period f b) : Period f (Nat.gcd a b) := by
  by_cases hz : a=0
  · subst a; simpa using hb
  · rw [Nat.gcd_rec]
    have hrem : b-a*(b/a)=b%a := by
      have he := Nat.div_add_mod b a
      omega
    have hle : a*(b/a)≤b := by
      have he := Nat.div_add_mod b a
      omega
    have hper := periodSub f b (a*(b/a)) hb (periodMul f a ha (b/a)) hle
    rw [hrem] at hper
    exact periodGcd f (b%a) a hper ha
termination_by a
decreasing_by exact Nat.mod_lt _ (Nat.pos_of_ne_zero hz)

#print axioms specialMassBound
#print axioms transferMasses
#print axioms forwardTransfer
#print axioms reverseConcentrate
#print axioms ordinaryBudget
#print axioms repeatRepBounds
#print axioms repeatRepResidue
#print axioms promotionBudget
#print axioms twoReservoirBudget
#print axioms forwardOrReverse
#print axioms residueLiftBudget
#print axioms liftResidueMod
#print axioms liftResidueBounds
#print axioms allOrdinaryUnits
#print axioms nonunitBound
#print axioms periodGcd

end MixedStrong66
