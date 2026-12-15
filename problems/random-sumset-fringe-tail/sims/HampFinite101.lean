import Lean
import Std
namespace HampFinite101
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- The one-sided loss when a monotone hole count is increased.
def score (r x : Nat) : Int :=
  if x = r then 1 else if x+1 = r then -1 else 0

theorem score_loss (r x y : Nat) (h : x ≤ y) :
    score r x - score r y ≤ (if x ≤ r ∧ x < y then 1 else 0) := by
  by_cases a : x = r <;> by_cases b : x+1 = r <;> by_cases c : y = r <;>
    by_cases d : y+1 = r <;> by_cases e : x ≤ r ∧ x < y <;>
    simp [score,a,b,c,d,e] <;> omega

-- Finite Bernoulli Harris inequality, using a recursive exact average.
inductive BitsLE : List Bool → List Bool → Prop where
  | nil : BitsLE [] []
  | cons {x y : Bool} {xs ys : List Bool} : (x = false ∨ y = true) → BitsLE xs ys → BitsLE (x::xs) (y::ys)

theorem bits_refl (xs : List Bool) : BitsLE xs xs := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih => exact .cons (by cases x <;> simp) ih

def Increasing (f : List Bool → Bool) : Prop :=
  ∀ xs ys, BitsLE xs ys → f xs = true → f ys = true

def Decreasing (f : List Bool → Bool) : Prop :=
  ∀ xs ys, BitsLE xs ys → f ys = true → f xs = true

def avg : Nat → (List Bool → Bool) → Rat
  | 0, f => if f [] then 1 else 0
  | n+1, f => (avg n (fun xs => f (false::xs)) + avg n (fun xs => f (true::xs)))/2

theorem avg_mono (n : Nat) (f g : List Bool → Bool)
    (h : ∀ xs, f xs = true → g xs = true) : avg n f ≤ avg n g := by
  induction n generalizing f g with
  | zero =>
    simp only [avg]
    have he := h []
    cases hf : f [] <;> cases hg : g [] <;> simp_all <;> decide +kernel
  | succ n ih =>
    simp only [avg]
    have h0 := ih (fun xs => f (false::xs)) (fun xs => g (false::xs)) (fun xs => h (false::xs))
    have h1 := ih (fun xs => f (true::xs)) (fun xs => g (true::xs)) (fun xs => h (true::xs))
    grind

theorem covariance_step (a0 a1 b0 b1 c0 c1 : Rat)
    (h0 : c0 ≤ a0*b0) (h1 : c1 ≤ a1*b1)
    (ha : a0 ≤ a1) (hb : b1 ≤ b0) :
    (c0+c1)/2 ≤ ((a0+a1)/2)*((b0+b1)/2) := by
  have hpa : 0 ≤ a1-a0 := by grind
  have hpb : 0 ≤ b0-b1 := by grind
  have hp := Rat.mul_nonneg hpa hpb
  grind

theorem harris_opposite (n : Nat) (f g : List Bool → Bool)
    (hf : Increasing f) (hg : Decreasing g) :
    avg n (fun xs => f xs && g xs) ≤ avg n f * avg n g := by
  induction n generalizing f g with
  | zero =>
    by_cases h0 : f [] = true <;> by_cases h1 : g [] = true <;>
      simp [avg,h0,h1] <;> decide +kernel
  | succ n ih =>
    have fm (b : Bool) : Increasing (fun xs => f (b::xs)) := by
      intro xs ys h hx
      exact hf _ _ (.cons (by cases b <;> simp) h) hx
    have gm (b : Bool) : Decreasing (fun xs => g (b::xs)) := by
      intro xs ys h hx
      exact hg _ _ (.cons (by cases b <;> simp) h) hx
    have h0 := ih (fun xs => f (false::xs)) (fun xs => g (false::xs)) (fm false) (gm false)
    have h1 := ih (fun xs => f (true::xs)) (fun xs => g (true::xs)) (fm true) (gm true)
    have ha := avg_mono n (fun xs => f (false::xs)) (fun xs => f (true::xs))
      (fun xs => hf _ _ (.cons (by simp) (bits_refl xs)))
    have hb := avg_mono n (fun xs => g (true::xs)) (fun xs => g (false::xs))
      (fun xs => hg _ _ (.cons (by simp) (bits_refl xs)))
    simp only [avg]
    exact covariance_step _ _ _ _ _ _ h0 h1 ha hb

-- Exact independent-set counts of paths (the graph bridge is in prose).
def I : Nat → Nat
  | 0 => 1
  | 1 => 2
  | n+2 => I (n+1)+I n

theorem I_mono (n : Nat) : I n ≤ I (n+1) := by
  cases n with
  | zero => decide
  | succ n => rw [I]; omega

theorem I_ratio (n : Nat) : 3*I (n+3) ≤ 5*I (n+2) := by
  have h := I_mono n
  have h2 : I (n+2) = I (n+1)+I n := rfl
  have h3 : I (n+3) = I (n+2)+I (n+1) := rfl
  have haux : I (n+1) ≤ 2*I n := by
    cases n with
    | zero => decide
    | succ n => rw [I]; have hh := I_mono n; omega
  omega

def pathLen (n d r : Nat) : Nat := 1+(n-1-r)/d

def anchorCount (n d r : Nat) : Nat :=
  let l := pathLen n d r
  if r = 0 ∧ r = (n-1)%d then
    if l = 2 then 0 else I (l-4)
  else if r = 0 ∨ r = (n-1)%d then I (l-2)
  else I l

def prodNat (l : List Nat) : Nat := l.foldl (·*·) 1

def ap (n d : Nat) : Rat :=
  (prodNat ((List.range d).map (anchorCount n d)) : Rat) / (2^(n-2) : Nat)

def up (n d : Nat) : Rat :=
  (prodNat ((List.range d).map (fun r => I (pathLen n d r))) : Rat) / (2^n : Nat)

def sumRat (l : List Rat) : Rat := l.foldl (·+·) 0

def e23 (n : Nat) : Rat := sumRat ((List.range (n-24)).map (fun d => ap n (d+1)))

def eu (n : Nat) : Rat :=
  sumRat ((List.range (n-n/2-1)).map (fun d => up n (d+1))) + 4*(3/4 : Rat)^(n/2+1)+1/(2^n : Nat)

-- HAMP Table 1, m=23 (the three needed exact entries).
def p0 : Rat := 8592305829704/(2^44 : Nat)
def p1 : Rat := 4442759682300/(2^44 : Nat)
def p2 : Rat := 2367846591103/(2^44 : Nat)
def C : Rat := (p2-p1)/4+(p1-p0)/4+3*p0/16

def harrisError (n : Nat) : Rat :=
  (p0+p1+p2)*e23 n/4+(p0+p1)*e23 (n-1)/4+3*p0*e23 (n-2)/16

def envelope (n : Nat) : Rat := (25/2 : Rat)*(3/4 : Rat)^(n/2)+(3/4 : Rat)^22

def envelopeError (n : Nat) : Rat :=
  (p0+p1+p2)*envelope n/4+(p0+p1)*envelope (n-1)/4+3*p0*envelope (n-2)/16

theorem finite_gap_center : C = 219770133677/70368744177664 := by decide +kernel

theorem finite_48_to_59 : (List.range 12).all (fun i => decide (harrisError (48+i) < C)) = true := by decide +kernel

theorem envelope_from_60 : envelopeError 60 < C := by decide +kernel

theorem other_competitors_48_to_51 :
    (List.range 4).all (fun i => decide (2*eu (48+i) < 2694/100000)) = true := by decide +kernel

theorem other_competitors_envelope_52 :
    (31 : Rat)*(3/4 : Rat)^26+2/(2^52 : Nat) < 2694/100000 := by decide +kernel

#print axioms score_loss
#print axioms avg_mono
#print axioms covariance_step
#print axioms harris_opposite
#print axioms I_mono
#print axioms I_ratio
#print axioms finite_gap_center
#print axioms finite_48_to_59
#print axioms envelope_from_60
#print axioms other_competitors_48_to_51
#print axioms other_competitors_envelope_52
end HampFinite101
