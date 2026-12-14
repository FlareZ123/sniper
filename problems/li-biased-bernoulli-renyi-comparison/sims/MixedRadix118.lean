import Std

/-! Finite core of the heterogeneous-alphabet cyclic coupling. No analytic
    entropy statement is claimed formalized by this file. -/
namespace MixedRadix118

def shift (q y z : Nat) : Nat := if y + z < q then y + z else y + z - q
def wrap (q y z : Nat) : Nat := if y + z < q then 0 else 1

theorem shift_lt (q y z : Nat) (hy : y < q) (hz : z < q) : shift q y z < q := by
  unfold shift
  split <;> omega

theorem shift_wrap (q y z : Nat) (_hy : y < q) (_hz : z < q) :
    shift q y z + q * wrap q y z = y + z := by
  unfold shift wrap
  split <;> simp_all <;> omega

def cyc {q : Nat} (y z : Fin q) : Fin q :=
  ⟨shift q y.val z.val, shift_lt q _ _ y.isLt z.isLt⟩

theorem cyc_injective {q : Nat} (z : Fin q) : Function.Injective (fun y : Fin q => cyc y z) := by
  intro a b h
  apply Fin.ext
  have he := congrArg Fin.val h
  change shift q a.val z.val = shift q b.val z.val at he
  have ha := a.isLt
  have hb := b.isLt
  have hz := z.isLt
  unfold shift at he
  split at he <;> split at he <;> omega

theorem cyc_surjective {q : Nat} (z : Fin q) : Function.Surjective (fun y : Fin q => cyc y z) := by
  intro x
  let y := if z.val ≤ x.val then x.val - z.val else x.val + q - z.val
  have hx := x.isLt
  have hz := z.isLt
  have hy : y < q := by
    dsimp [y]
    split <;> omega
  refine ⟨⟨y,hy⟩, Fin.ext ?_⟩
  change shift q y z.val = x.val
  simp only [y]
  unfold shift
  split <;> split <;> omega

theorem cyc_comm {q : Nat} (y z : Fin q) : cyc y z = cyc z y := by
  apply Fin.ext
  simp only [cyc,shift]
  rw [Nat.add_comm y.val z.val]

-- The exact domain is a dependent product, not a common radix cube.
def Digits {n : Nat} (q : Fin n → Nat) := (i : Fin n) → Fin (q i)
def mixShift {n : Nat} {q : Fin n → Nat} (y z : Digits q) : Digits q :=
  fun i => cyc (y i) (z i)

theorem mix_injective {n : Nat} {q : Fin n → Nat} (z : Digits q) :
    Function.Injective (fun y : Digits q => mixShift y z) := by
  intro y y' h
  funext i
  exact cyc_injective (z i) (congrFun h i)

theorem mix_surjective {n : Nat} {q : Fin n → Nat} (z : Digits q) :
    Function.Surjective (fun y : Digits q => mixShift y z) := by
  intro x
  let y (i : Fin n) : Fin (q i) :=
    ⟨if (z i).val ≤ (x i).val then (x i).val - (z i).val
      else (x i).val + q i - (z i).val,
      by have hz := (z i).isLt; have hx := (x i).isLt; split <;> omega⟩
  refine ⟨y, ?_⟩
  funext i
  apply Fin.ext
  change shift (q i) (y i).val (z i).val = (x i).val
  have hx := (x i).isLt
  have hz := (z i).isLt
  simp only [y]
  unfold shift
  split <;> split <;> omega

theorem mix_comm {n : Nat} {q : Fin n → Nat} (y z : Digits q) :
    mixShift y z = mixShift z y := by
  funext i
  exact cyc_comm (y i) (z i)

theorem mix_right_injective {n : Nat} {q : Fin n → Nat} (y : Digits q) :
    Function.Injective (fun z : Digits q => mixShift y z) := by
  intro z z' h
  exact mix_injective y ((mix_comm y z).symm.trans (h.trans (mix_comm y z')))

theorem mix_right_surjective {n : Nat} {q : Fin n → Nat} (y : Digits q) :
    Function.Surjective (fun z : Digits q => mixShift y z) := by
  intro x
  obtain ⟨z,hz⟩ := mix_surjective y x
  exact ⟨z,(mix_comm y z).trans hz⟩

-- The long-edge sampler uses j and j+floor(q/2) modulo q.
def longDigit (q j b : Nat) : Nat := if b = 0 then j else shift q j (q/2)

theorem long_range (q j b : Nat) (_hq : 2 ≤ q) (hj : j < q) (_hb : b < 2) :
    longDigit q j b < q := by
  unfold longDigit
  split
  · exact hj
  · exact shift_lt q _ _ hj (by omega)

theorem long_gap (q j : Nat) (hq : 2 ≤ q) (hj : j < q) :
    let x := longDigit q j 0
    let y := longDigit q j 1
    let g := max x y - min x y
    0 < g ∧ (2*g = q ∨ 2*g+1 = q ∨ 2*g = q+1) := by
  simp only [longDigit, ite_true, Nat.one_ne_zero, ite_false]
  unfold shift
  split
  · rw [Nat.max_eq_right (by omega), Nat.min_eq_left (by omega)]
    omega
  · rw [Nat.max_eq_left (by omega), Nat.min_eq_right (by omega)]
    omega

theorem long_two_fibers (q d : Nat) (_hq : 2 ≤ q) (hd : d < q) :
    ∃ j₀ j₁ : Nat, j₀ < q ∧ j₁ < q ∧
      ∀ j b, j < q → b < 2 →
        (longDigit q j b = d ↔ (j=j₀ ∧ b=0) ∨ (j=j₁ ∧ b=1)) := by
  let v : Fin q := ⟨q/2, by omega⟩
  let x : Fin q := ⟨d,hd⟩
  obtain ⟨u,hu⟩ := cyc_surjective v x
  refine ⟨d,u.val,hd,u.isLt,?_⟩
  intro j b hj hb
  have he : b = 0 ∨ b = 1 := by omega
  rcases he with h0 | h1
  · subst b
    simp [longDigit]
  · subst b
    simp [longDigit]
    constructor
    · intro h
      have hh : cyc (⟨j,hj⟩ : Fin q) v = x := Fin.ext h
      exact congrArg Fin.val (cyc_injective v (hh.trans hu.symm))
    · intro h
      subst j
      exact congrArg Fin.val hu

-- All radices, shifts and weights may differ by coordinate.
structure Term where
  q : Nat
  y : Nat
  z : Nat
  w : Int

def shVal (p : Term) : Int := p.w * (shift p.q p.y p.z : Int)
def wrVal (p : Term) : Int := p.w * (p.q : Int) * (wrap p.q p.y p.z : Int)
def yVal (p : Term) : Int := p.w * (p.y : Int)
def zVal (p : Term) : Int := p.w * (p.z : Int)

theorem weighted_wrap (p : Term) (hy : p.y < p.q) (hz : p.z < p.q) :
    shVal p + wrVal p = yVal p + zVal p := by
  have h := shift_wrap p.q p.y p.z hy hz
  have h' : (shift p.q p.y p.z : Int) + (p.q : Int) * (wrap p.q p.y p.z : Int) =
      (p.y : Int) + (p.z : Int) := by exact_mod_cast h
  simp only [shVal,wrVal,yVal,zVal]
  rw [Int.mul_assoc, ← Int.mul_add, h', Int.mul_add]

theorem heterogeneous_wrap (ps : List Term) (h : ∀ p ∈ ps, p.y < p.q ∧ p.z < p.q) :
    (ps.map shVal).sum + (ps.map wrVal).sum = (ps.map yVal).sum + (ps.map zVal).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ a ∈ ps, a.y < a.q ∧ a.z < a.q := by
      intro a ha
      exact h a (by simp [ha])
    have a := weighted_wrap p hp.1 hp.2
    have b := ih ht
    simp only [List.map_cons,List.sum_cons]
    omega

-- Splitting q_i into twice the long gap plus a signed correction.
structure GapTerm where
  q : Int
  d : Int
  a : Int
  w : Int
  e : Int

def qVal (p : GapTerm) := p.q * p.w * p.e
def dVal (p : GapTerm) := p.d * p.w * p.e
def aVal (p : GapTerm) := p.a * p.w * p.e

theorem gap_sum_identity (ps : List GapTerm) (h : ∀ p ∈ ps, p.q = 2*p.d+p.a) :
    (ps.map qVal).sum = 2*(ps.map dVal).sum + (ps.map aVal).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ a ∈ ps, a.q = 2*a.d+a.a := by
      intro a ha
      exact h a (by simp [ha])
    have hh : qVal p = 2*dVal p+aVal p := by
      simp only [qVal,dVal,aVal]
      rw [hp,Int.add_mul,Int.add_mul,Int.mul_assoc 2,Int.mul_assoc 2]
    simp only [List.map_cons,List.sum_cons,ih ht]
    omega

#print axioms mix_injective
#print axioms mix_surjective
#print axioms mix_comm
#print axioms mix_right_injective
#print axioms mix_right_surjective
#print axioms long_range
#print axioms long_gap
#print axioms long_two_fibers
#print axioms weighted_wrap
#print axioms heterogeneous_wrap
#print axioms gap_sum_identity
end MixedRadix118
