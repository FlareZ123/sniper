import Std
open Lean.Grind

namespace Agent40.Biro

section Moment
variable {K : Type} [Field K]
local instance : NatCast K := Semiring.natCast

def coefficient (roots : List K) (j : Int) : K :=
  match roots with
  | [] => if j = 0 then 1 else 0
  | a :: rs => coefficient rs (j-1) - a * coefficient rs j

def evaluate (roots : List K) (x : K) : K :=
  (roots.map (fun r => x-r)).prod

def weighted (xs : List (K × K)) (f : K → K) : K :=
  (xs.map (fun e => e.2 * f e.1)).sum

def moment (xs : List (K × K)) (i : Nat) : K := weighted xs (fun x => x^i)

theorem weightedSubScale (xs : List (K × K)) (f g : K → K) (a : K) :
    weighted xs (fun x => f x-a*g x) = weighted xs f-a*weighted xs g := by
  induction xs with
  | nil => simp [weighted]; grind
  | cons e xs ih => simp [weighted] at ih ⊢; grind

theorem weightedCongr (xs : List (K × K)) (f g : K → K)
    (h : ∀ e ∈ xs, f e.1 = g e.1) : weighted xs f = weighted xs g := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    have he := h e (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp [weighted] at ht ⊢
    rw [he,ht]

theorem weightedZero (xs : List (K × K)) : weighted xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
    change e.2 * 0 + weighted xs (fun _ => 0) = 0
    rw [ih]; grind

theorem evaluateZero (roots : List K) (x : K) (hx : x ∈ roots) : evaluate roots x = 0 := by
  induction roots with
  | nil => simp at hx
  | cons a rs ih =>
    simp [List.mem_cons] at hx
    rcases hx with h | h
    · simp [evaluate,h]; grind
    · have h0 := ih h
      simp [evaluate] at h0 ⊢
      rw [h0]; grind

theorem coeffNeg (roots : List K) (i : Int) (hi : i < 0) : coefficient roots i = 0 := by
  induction roots generalizing i with
  | nil => simp [coefficient,show i ≠ 0 by omega]
  | cons a rs ih =>
    rw [coefficient,ih (i-1) (by omega),ih i hi]; grind

theorem coeffConstNonzero (roots : List K) (hr : ∀ x ∈ roots, x ≠ 0) : coefficient roots 0 ≠ 0 := by
  induction roots with
  | nil => simp [coefficient]; grind
  | cons a rs ih =>
    rw [coefficient,coeffNeg rs (0-1) (by omega)]
    have ha := hr a (by simp)
    have ht := ih (fun x hx => hr x (by simp [hx]))
    intro h
    have hz : a * coefficient rs 0 = 0 := by grind
    rcases Field.of_mul_eq_zero hz with h | h
    · exact ha h
    · exact ht h

-- A single nonzero moment extracts exactly one coefficient of any root polynomial.
theorem singleMoment (xs : List (K × K)) (roots : List K) (j c : Nat) (M : K)
    (hm : ∀ i, j ≤ i → i ≤ j+roots.length → moment xs i = if i=c then M else 0) :
    weighted xs (fun x => x^j * evaluate roots x) = coefficient roots ((c:Int)-(j:Int))*M := by
  induction roots generalizing j with
  | nil =>
    have h := hm j (by omega) (by simp)
    simp [evaluate,Semiring.mul_one,coefficient]
    change moment xs j = _
    rw [h]
    split <;> split <;> (try omega) <;> grind
  | cons a rs ih =>
    have h0 := ih j (fun i hi hj => hm i hi (by simp; omega))
    have h1 := ih (j+1) (fun i hi hj => hm i (by omega) (by simp; omega))
    have he : weighted xs (fun x => x^j * evaluate (a::rs) x) =
        weighted xs (fun x => x^(j+1)*evaluate rs x - a*(x^j*evaluate rs x)) := by
      apply weightedCongr
      intro e _
      simp [evaluate,Semiring.pow_succ]; grind
    rw [he,weightedSubScale,h0,h1,coefficient]
    have hj : (c:Int)-((j+1:Nat):Int) = (c:Int)-(j:Int)-1 := by omega
    rw [hj]; grind

-- If the symmetric single-moment window has width 2h-1, a root annihilator
-- of degree <= h must have degree h and no internal coefficients.
theorem criticalAnnihilator (xs : List (K × K)) (roots : List K) (h c : Nat) (M : K)
    (hh : 1 ≤ h) (hc : h-1 ≤ c) (hl : roots.length ≤ h)
    (hn : ∀ x ∈ roots, x ≠ 0) (hs : ∀ e ∈ xs, e.1 ∈ roots) (hM : M ≠ 0)
    (hm : ∀ i, c-(h-1) ≤ i → i ≤ c+(h-1) → moment xs i = if i=c then M else 0) :
    roots.length = h ∧ ∀ j : Nat, 1 ≤ j → j < h → coefficient roots j = 0 := by
  have hz (start : Nat) : weighted xs (fun x => x^start*evaluate roots x) = 0 := by
    rw [← weightedZero xs]
    apply weightedCongr
    intro e he
    rw [evaluateZero roots e.1 (hs e he)]; grind
  have hlen : roots.length = h := by
    apply Classical.byContradiction
    intro ht
    have h0 := singleMoment xs roots c c M (fun i hi hj => hm i (by omega) (by omega))
    rw [hz c] at h0
    have hcoef : coefficient roots 0 * M = 0 := by simpa using h0.symm
    rcases Field.of_mul_eq_zero hcoef with hbad | hbad
    · exact coeffConstNonzero roots hn hbad
    · exact hM hbad
  refine ⟨hlen,?_⟩
  intro j hj hjh
  have he := singleMoment xs roots (c-j) c M (fun i hi hix => hm i (by omega) (by omega))
  rw [hz (c-j)] at he
  have hcast : (c:Int)-((c-j:Nat):Int) = (j:Int) := by omega
  rw [hcast] at he
  rcases Field.of_mul_eq_zero he.symm with hbad | hbad
  · exact hbad
  · exact False.elim (hM hbad)

end Moment

section Lift
variable {R : Type} [CommRing R]
local instance : NatCast R := Semiring.natCast

theorem squareZeroProduct (p a b x y : R) (hp : p*p = 0) (hn : p ≠ 0)
    (ha : a=p*x) (hb : b=p*y) (hab : a*b=p) : False := by
  have hz : a*b = 0 := by grind
  exact hn (hab.symm.trans hz)

-- Binomial expansion in a square-zero ideal, indexed to avoid negative powers.
theorem liftExpansion (a u : R) (hu : u*u=0) (n : Nat) :
    (a+u)^(n+1) = a^(n+1)+u*(↑(n+1):R)*a^n := by
  induction n with
  | zero =>
    simp [Semiring.pow_succ,Semiring.pow_zero,Semiring.natCast_succ,Semiring.natCast_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ,ih,Semiring.pow_succ a (n+1),Semiring.pow_succ a n,Semiring.natCast_succ]
    grind

-- One Hensel step: the derivative has an inverse modulo the nilpotent ideal.
theorem liftRoot (p a c d : R) (n : Nat) (hp : p*p=0)
    (ha : a^(n+1)=1+p*c) (hd : (↑(n+1):R)*a^n*d=1) :
    (a-p*c*d)^(n+1)=1 := by
  have hu : (-p*c*d)*(-p*c*d)=0 := by grind
  have he := liftExpansion a (-p*c*d) hu n
  have heq : a-p*c*d=a+(-p*c*d) := by grind
  rw [heq,he,ha]
  grind

end Lift

-- Exact exponent arithmetic that produces the two reciprocal zeros.
theorem reciprocalExponent (h j k : Nat) (hj : j ≤ h) (hk : h-j+1=4*k) :
    (h+1)*(h-j)+j = 4*h*k := by
  have hh : h-j+j=h := by omega
  calc
    (h+1)*(h-j)+j = h*(h-j)+(h-j+j) := by grind
    _ = h*(h-j+1) := by rw [hh,Nat.mul_add,Nat.mul_one]
    _ = 4*h*k := by rw [hk]; grind

-- The literal F9 obstruction and its eight affine lines avoiding zero.
def add9 (a b : Nat) : Nat := ((a%3+b%3)%3)+3*((a/3+b/3)%3)
def mul9 (a b : Nat) : Nat := ((a%3*(b%3)+2*(a/3)*(b/3))%3)+3*((a%3*(b/3)+(a/3)*(b%3))%3)
def triples : List (Nat × Nat × Nat) := (List.range 8).flatMap (fun x =>
  (List.range 8).flatMap (fun y => (List.range 8).filterMap (fun z =>
  if x < y ∧ y < z then some (x+1,y+1,z+1) else none)))
def lines9 := triples.filter (fun (x,y,z) => add9 (add9 x y) z == 0)
def squares9 (x y z : Nat) : Nat := add9 (add9 (mul9 x x) (mul9 y y)) (mul9 z z)
theorem countLines9 : lines9.length = 8 := by decide
theorem allSecondNonzero : (lines9.all (fun (x,y,z) => squares9 x y z != 0)) = true := by decide

#print axioms criticalAnnihilator
#print axioms squareZeroProduct
#print axioms liftExpansion
#print axioms liftRoot
#print axioms reciprocalExponent
#print axioms countLines9
#print axioms allSecondNonzero
end Agent40.Biro
