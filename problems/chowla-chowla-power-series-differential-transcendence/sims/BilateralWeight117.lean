import Std

/-! Coefficient-level arithmetic certificate for the bilateral polynomial-weight
    theorem. Finite polynomials are coefficient functions with bounded support.
    We verify the actual triangular basis x^(n%d) P^(n/d) over Rat, not merely
    the distinct degree indices, and the reflection projections on all functions
    Int -> Rat. The analytic saddle, Fourier, and transcendence arguments are
    not formalized here. -/
namespace BilateralWeight117

abbrev Coeff := Nat → Rat

def sumTo (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumTo f n + f n

theorem sumTo_congr {f g : Nat → Rat} (N : Nat)
    (h : ∀ i < N, f i = g i) : sumTo f N = sumTo g N := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [sumTo,sumTo,ih (fun i hi => h i (by omega)),h N (by omega)]

theorem sumTo_zero (f : Nat → Rat) (N : Nat)
    (h : ∀ i < N, f i = 0) : sumTo f N = 0 := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [sumTo,ih (fun i hi => h i (by omega)),h N (by omega),Rat.add_zero]

theorem sumTo_single (f : Nat → Rat) (N k : Nat) (hk : k < N)
    (h : ∀ i < N, i ≠ k → f i = 0) : sumTo f N = f k := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases e : k = N
    · subst k
      rw [sumTo,sumTo_zero f N (fun i hi => h i (by omega) (by omega)),Rat.zero_add]
    · have hlt : k < N := by omega
      rw [sumTo,ih hlt (fun i hi hne => h i (by omega) hne),h N (by omega) (Ne.symm e),Rat.add_zero]

def mul (p q : Coeff) (n : Nat) : Rat := sumTo (fun i => p i * q (n-i)) (n+1)

def bounded (p : Coeff) (d : Nat) : Prop := ∀ n, d < n → p n = 0

def leading (p : Coeff) (d : Nat) : Prop := bounded p d ∧ p d ≠ 0

theorem mul_bounded {p q : Coeff} {d e : Nat}
    (hp : bounded p d) (hq : bounded q e) : bounded (mul p q) (d+e) := by
  intro n hn
  apply sumTo_zero
  intro i hi
  by_cases h : d < i
  · rw [hp i h,Rat.zero_mul]
  · have he : e < n-i := by omega
    rw [hq (n-i) he,Rat.mul_zero]

theorem mul_top {p q : Coeff} {d e : Nat}
    (hp : bounded p d) (hq : bounded q e) : mul p q (d+e) = p d * q e := by
  unfold mul
  have h := sumTo_single (fun i => p i * q (d+e-i)) (d+e+1) d (by omega) (by
    intro i hi hne
    by_cases hd : d < i
    · rw [hp i hd,Rat.zero_mul]
    · have he : e < d+e-i := by omega
      rw [hq _ he,Rat.mul_zero])
  rw [h,show d+e-d=e by omega]

theorem mul_leading {p q : Coeff} {d e : Nat}
    (hp : leading p d) (hq : leading q e) : leading (mul p q) (d+e) := by
  refine ⟨mul_bounded hp.1 hq.1,?_⟩
  rw [mul_top hp.1 hq.1]
  intro h
  exact (Rat.mul_eq_zero.mp h).elim hp.2 hq.2

def one : Coeff := fun n => if n=0 then 1 else 0

def power (p : Coeff) : Nat → Coeff
  | 0 => one
  | n+1 => mul p (power p n)

theorem power_leading {p : Coeff} {d : Nat} (hp : leading p d) (s : Nat) :
    leading (power p s) (d*s) := by
  induction s with
  | zero =>
    simp only [power,Nat.mul_zero]
    constructor
    · intro n hn; simp [one,show n ≠ 0 by omega]
    · decide
  | succ s ih =>
    rw [power,Nat.mul_succ,Nat.add_comm (d*s) d]
    exact mul_leading hp ih

def shift (k : Nat) (p : Coeff) : Coeff := fun n => if k ≤ n then p (n-k) else 0

theorem shift_leading {p : Coeff} {d : Nat} (hp : leading p d) (k : Nat) :
    leading (shift k p) (k+d) := by
  constructor
  · intro n hn
    have hk : k ≤ n := by omega
    simp only [shift,ite_eq_left hk]
    exact hp.1 (n-k) (by omega)
  · simp only [shift,ite_eq_left (show k ≤ k+d by omega)]
    rw [show k+d-k=d by omega]
    exact hp.2

def basis (p : Coeff) (d n : Nat) : Coeff := shift (n%d) (power p (n/d))

theorem basis_leading {p : Coeff} {d : Nat} (hp : leading p d) (n : Nat) :
    leading (basis p d n) n := by
  have h := shift_leading (power_leading hp (n/d)) (n%d)
  rw [Nat.mod_add_div] at h
  exact h

/-- Coefficient vector of a finite linear combination of an indexed family. -/
def combination (b : Nat → Coeff) (N : Nat) (c : Nat → Rat) : Coeff :=
  fun j => sumTo (fun i => c i * b i j) N

theorem combination_congr (b : Nat → Coeff) (N : Nat) (c c' : Nat → Rat)
    (h : ∀ i < N, c i = c' i) : combination b N c = combination b N c' := by
  funext j
  apply sumTo_congr
  intro i hi
  rw [h i hi]

/-- The actual triangular-basis spanning theorem for every coefficient function
    of bounded support, including zero and all leading-coefficient choices. -/
theorem triangular_span (b : Nat → Coeff) (hb : ∀ n, leading (b n) n)
    (N : Nat) (f : Coeff) (hf : ∀ j, N ≤ j → f j = 0) :
    ∃ c : Nat → Rat, combination b N c = f := by
  induction N generalizing f with
  | zero =>
    refine ⟨fun _ => 0,?_⟩
    funext j
    exact (hf j (by omega)).symm
  | succ N ih =>
    let a : Rat := f N / b N N
    have ha : a * b N N = f N := Rat.div_mul_cancel (hb N).2
    let g : Coeff := fun j => f j - a * b N j
    have hg : ∀ j, N ≤ j → g j = 0 := by
      intro j hj
      by_cases e : j = N
      · subst j; simp [g,ha,Rat.sub_self]
      · have hlt : N < j := by omega
        simp [g,hf j (by omega),(hb N).1 j hlt,Rat.sub_self]
    obtain ⟨c,hc⟩ := ih g hg
    let c' : Nat → Rat := fun i => if i=N then a else c i
    have he : combination b N c' = combination b N c :=
      combination_congr b N c' c (by intro i hi; simp [c',show i ≠ N by omega])
    refine ⟨c',?_⟩
    funext j
    change combination b N c' j + c' N * b N j = f j
    rw [he,hc]
    simp only [c',ite_eq_left rfl,g]
    grind

/-- A zero finite combination in a triangular basis has every coefficient zero. -/
theorem triangular_independent (b : Nat → Coeff) (hb : ∀ n, leading (b n) n)
    (N : Nat) (c : Nat → Rat) (h : ∀ j, combination b N c j = 0) :
    ∀ i < N, c i = 0 := by
  induction N with
  | zero => omega
  | succ N ih =>
    have he : combination b N c N = 0 := by
      apply sumTo_zero
      intro i hi
      rw [(hb i).1 N hi,Rat.mul_zero]
    have hn := h N
    change combination b N c N + c N * b N N = 0 at hn
    rw [he,Rat.zero_add] at hn
    have hc : c N = 0 := (Rat.mul_eq_zero.mp hn).resolve_right (hb N).2
    have hrest : ∀ j, combination b N c j = 0 := by
      intro j
      have hh := h j
      change combination b N c j + c N * b N j = 0 at hh
      simpa [hc,Rat.add_zero] using hh
    intro i hi
    by_cases e : i=N
    · simpa [e] using hc
    · exact ih hrest i (by omega)

theorem polynomial_power_span {p : Coeff} {d : Nat} (hp : leading p d)
    (N : Nat) (f : Coeff) (hf : ∀ j, N ≤ j → f j = 0) :
    ∃ c, combination (basis p d) N c = f :=
  triangular_span (basis p d) (basis_leading hp) N f hf

theorem polynomial_power_independent {p : Coeff} {d : Nat} (hp : leading p d)
    (N : Nat) (c : Nat → Rat) (h : ∀ j, combination (basis p d) N c j = 0) :
    ∀ i < N, c i = 0 :=
  triangular_independent (basis p d) (basis_leading hp) N c h

/-- Reflection about -a/2, acting on the integer lattice for integer a. -/
def reflect (a : Int) (f : Int → Rat) : Int → Rat := fun n => f (-n-a)

def plus (a : Int) (f : Int → Rat) : Int → Rat := fun n => (f n + reflect a f n)/2

def minus (a : Int) (f : Int → Rat) : Int → Rat := fun n => (f n - reflect a f n)/2

theorem reflect_involution (a : Int) (f : Int → Rat) : reflect a (reflect a f) = f := by
  funext n
  simp [reflect,show -(-n-a)-a=n by omega]

theorem plus_invariant (a : Int) (f : Int → Rat) : reflect a (plus a f) = plus a f := by
  funext n
  simp only [reflect,plus,show -(-n-a)-a=n by omega,Rat.add_comm]

theorem minus_anti (a : Int) (f : Int → Rat) : reflect a (minus a f) = fun n => -minus a f n := by
  funext n
  simp only [reflect,minus,show -(-n-a)-a=n by omega]
  grind

theorem reflection_decomposition (a : Int) (f : Int → Rat) (n : Int) :
    plus a f n + minus a f n = f n := by
  unfold plus minus
  grind

theorem reflection_kernel (a : Int) (f : Int → Rat) :
    (∀ n, plus a f n = 0) ↔ ∀ n, reflect a f n = -f n := by
  constructor
  · intro h n
    have hn := h n
    unfold plus at hn
    grind
  · intro h n
    unfold plus
    rw [h n]
    grind

theorem invariant_multiplier (a : Int) (P f : Int → Rat)
    (hP : reflect a P = P) : plus a (fun n => P n * f n) = fun n => P n * plus a f n := by
  funext n
  have hp := congrFun hP n
  change P (-n-a)=P n at hp
  simp only [plus,reflect,hp]
  grind

/-- Count a free reflection-invariant module basis: one degree-d block per
    two-residue orbit, and d/2 even-degree basis elements per fixed residue. -/
theorem invariant_rank (d pairs fixed : Nat) (hd : d%2=0) :
    2*(d*pairs + (d/2)*fixed) = d*(2*pairs+fixed) := by
  have he : 2*(d/2)=d := by omega
  have h : 2*((d/2)*fixed) = d*fixed := by rw [← Nat.mul_assoc,he]
  calc
    2*(d*pairs + (d/2)*fixed) = 2*(d*pairs)+2*((d/2)*fixed) := Nat.mul_add ..
    _ = d*(2*pairs)+d*fixed := by rw [h]; congr 1; grind
    _ = d*(2*pairs+fixed) := (Nat.mul_add ..).symm

#print axioms sumTo_congr
#print axioms sumTo_zero
#print axioms sumTo_single
#print axioms mul_bounded
#print axioms mul_top
#print axioms mul_leading
#print axioms power_leading
#print axioms shift_leading
#print axioms basis_leading
#print axioms triangular_span
#print axioms triangular_independent
#print axioms polynomial_power_span
#print axioms polynomial_power_independent
#print axioms reflect_involution
#print axioms plus_invariant
#print axioms minus_anti
#print axioms reflection_decomposition
#print axioms reflection_kernel
#print axioms invariant_multiplier
#print axioms invariant_rank

end BilateralWeight117
