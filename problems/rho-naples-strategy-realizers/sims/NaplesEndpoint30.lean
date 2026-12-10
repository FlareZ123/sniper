import Std

namespace NaplesEndpoint30

def fac : Nat → Nat
  | 0 => 1
  | k+1 => (k+1) * fac k

def elem : List Nat → Nat → Nat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | a::as, k+1 => elem as (k+1) + a * elem as k

@[simp] theorem elem_zero (xs : List Nat) : elem xs 0 = 1 := by
  cases xs <;> rfl

theorem pow_linear_lower (x s k : Nat) :
    s^(k+1) + (k+1)*x*s^k ≤ (s+x)^(k+1) := by
  induction k with
  | zero => simp [Nat.pow_succ, Nat.add_comm]
  | succ k ih =>
    have h := Nat.mul_le_mul_right (s+x) ih
    rw [← Nat.pow_succ] at h
    calc
      s^(k+1+1) + (k+1+1)*x*s^(k+1)
          ≤ (s^(k+1) + (k+1)*x*s^k)*(s+x) := by
            rw [Nat.pow_succ s (k+1), Nat.pow_succ s k]
            simp only [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.mul_assoc,
              Nat.mul_comm, Nat.mul_left_comm]
            grind
      _ ≤ (s+x)^(k+1+1) := h

theorem elementary_factorial_bound (xs : List Nat) (k : Nat) :
    fac k * elem xs k ≤ xs.sum ^ k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [fac, elem]
  | cons a xs ih =>
    cases k with
    | zero => simp [fac, elem]
    | succ k =>
      have h1 := ih (k+1)
      have h2 := Nat.mul_le_mul_left ((k+1)*a) (ih k)
      calc
        fac (k+1) * elem (a::xs) (k+1)
            = fac (k+1)*elem xs (k+1) + ((k+1)*a)*(fac k * elem xs k) := by
                simp [elem, fac, Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
        _ ≤ xs.sum^(k+1) + ((k+1)*a)*xs.sum^k := Nat.add_le_add h1 h2
        _ ≤ (a::xs).sum^(k+1) := by
          simpa [List.sum_cons, Nat.add_comm] using pow_linear_lower a xs.sum k

-- A factor stores (nonbackward weight, backward weight, cleared ratio).
structure Factor where
  a : Nat
  b : Nat
  w : Nat

def top : List Factor → Nat
  | [] => 1
  | f::fs => f.b * top fs

def defectCoeff : List Factor → Nat → Nat
  | [], 0 => 1
  | [], _+1 => 0
  | f::fs, 0 => f.b * defectCoeff fs 0
  | f::fs, k+1 => f.b * defectCoeff fs (k+1) + f.a * defectCoeff fs k

-- All-order cleared-denominator identity, with no division or positivity premise.
theorem cleared_defect (fs : List Factor) (L k : Nat)
    (h : ∀ f ∈ fs, L*f.a = f.b*f.w) :
    L^k * defectCoeff fs k = top fs * elem (fs.map Factor.w) k := by
  induction fs generalizing k with
  | nil => cases k <;> simp [top, defectCoeff, elem]
  | cons f fs ih =>
    have hf := h f (by simp)
    have ht : ∀ g ∈ fs, L*g.a = g.b*g.w := by
      intro g hg
      exact h g (by simp [hg])
    cases k with
    | zero =>
      have hz := ih 0 ht
      simp [top, defectCoeff] at hz ⊢
      rw [hz]
    | succ k =>
      have h1 := ih (k+1) ht
      have h2 := ih k ht
      calc
        L^(k+1) * defectCoeff (f::fs) (k+1)
            = f.b*(L^(k+1)*defectCoeff fs (k+1)) +
                (L*f.a)*(L^k*defectCoeff fs k) := by
                  simp [defectCoeff, Nat.pow_succ, Nat.mul_add,
                    Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
        _ = top (f::fs) * elem ((f::fs).map Factor.w) (k+1) := by
          rw [h1,h2,hf]
          simp [top, elem, Nat.mul_add, Nat.mul_assoc, Nat.mul_left_comm]

theorem weighted_defect_bound (fs : List Factor) (L k : Nat)
    (h : ∀ f ∈ fs, L*f.a = f.b*f.w) :
    fac k * (L^k * defectCoeff fs k) ≤
      top fs * (fs.map Factor.w).sum^k := by
  rw [cleared_defect fs L k h]
  have hb := Nat.mul_le_mul_left (top fs) (elementary_factorial_bound (fs.map Factor.w) k)
  simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hb

-- The pole order of a product of positive-index components loses one per factor.
theorem pole_loss (xs : List Nat) (h : ∀ i ∈ xs, 0 < i) :
    (xs.map (fun i => i-1)).sum + xs.length = xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ i ∈ xs, 0 < i := by
      intro i hi
      exact h i (by simp [hi])
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

def nonsingletons (xs : List Nat) : Nat := (xs.filter (fun i => i ≠ 1)).length

theorem high_log_loss (xs : List Nat) (h : ∀ i ∈ xs, 0 < i) :
    (xs.map (fun i => if i = 1 then 1 else i-1)).sum + nonsingletons xs = xs.sum := by
  induction xs with
  | nil => simp [nonsingletons]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ i ∈ xs, 0 < i := by
      intro i hi
      exact h i (by simp [hi])
    have hi := ih ht
    by_cases he : x = 1
    · simp [he, nonsingletons] at hi ⊢
      omega
    · simp [he, nonsingletons] at hi ⊢
      omega

-- Literal weighted bit strings, recorded by (#ones, product of bit weights).
def bitRows (p r : Nat) : Nat → List (Nat × Nat)
  | 0 => [(0,1)]
  | n+1 => (bitRows p r n).map (fun (k,w) => (k,r*w)) ++
             (bitRows p r n).map (fun (k,w) => (k+1,p*w))

def mass (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum

def first (xs : List (Nat × Nat)) : Nat := (xs.map (fun (k,w) => k*w)).sum

def second (xs : List (Nat × Nat)) : Nat := (xs.map (fun (k,w) => k*k*w)).sum

theorem moment_step (xs : List (Nat × Nat)) (p r : Nat) :
  let ys := xs.map (fun (k,w) => (k,r*w)) ++ xs.map (fun (k,w) => (k+1,p*w))
  mass ys = (p+r)*mass xs ∧
  first ys = (p+r)*first xs + p*mass xs ∧
  second ys = (p+r)*second xs + 2*p*first xs + p*mass xs := by
  simp only [mass, first, second, List.map_append, List.sum_append, List.map_map]
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rcases x with ⟨k,w⟩
    rcases ih with ⟨h0,h1,h2⟩
    simp only [List.map_cons, List.sum_cons, Function.comp_apply] at *
    constructor
    · grind
    constructor <;> grind

theorem bit_mass (p r j : Nat) : mass (bitRows p r j) = (p+r)^j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have h := (moment_step (bitRows p r j) p r).1
    change mass (bitRows p r (j+1)) = (p+r)*mass (bitRows p r j) at h
    rw [h,ih,Nat.pow_succ,Nat.mul_comm]

theorem bit_first (p r j : Nat) :
    (p+r)*first (bitRows p r j) = j*p*mass (bitRows p r j) := by
  induction j with
  | zero => simp [bitRows,first]
  | succ j ih =>
    have hs := moment_step (bitRows p r j) p r
    obtain ⟨hm,hf,hs⟩ := hs
    change mass (bitRows p r (j+1)) = (p+r)*mass (bitRows p r j) at hm
    change first (bitRows p r (j+1)) = (p+r)*first (bitRows p r j)+p*mass (bitRows p r j) at hf
    rw [hf,hm]
    grind

-- Unnormalized variance identity; conditional variance = j p r/(p+r)^2.
theorem bit_variance (p r j : Nat) :
    let xs := bitRows p r j
    (p+r)^2 * second xs * mass xs =
      (p+r)^2 * (first xs)^2 + j*p*r*(mass xs)^2 := by
  induction j with
  | zero => simp [bitRows, mass, first, second]
  | succ j ih =>
    obtain ⟨hm,hf,hs⟩ := moment_step (bitRows p r j) p r
    change mass (bitRows p r (j+1)) = (p+r)*mass (bitRows p r j) at hm
    change first (bitRows p r (j+1)) = (p+r)*first (bitRows p r j)+p*mass (bitRows p r j) at hf
    change second (bitRows p r (j+1)) = (p+r)*second (bitRows p r j)+2*p*first (bitRows p r j)+p*mass (bitRows p r j) at hs
    dsimp at ih ⊢
    rw [hm,hf,hs]
    grind

#print axioms moment_step
#print axioms bit_mass
#print axioms bit_first
#print axioms bit_variance

#print axioms cleared_defect
#print axioms weighted_defect_bound
#print axioms pole_loss
#print axioms high_log_loss
#print axioms pow_linear_lower
#print axioms elementary_factorial_bound

end NaplesEndpoint30
