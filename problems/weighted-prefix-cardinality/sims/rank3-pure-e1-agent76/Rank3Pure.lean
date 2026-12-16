import Std

namespace Rank3Pure

-- The scaled stock lower bound grows beyond the quadratic future cap.
theorem quadraticDouble (s : Nat) (hs : 2 ≤ s) :
    (s+1)^2 + 7*(s+1) + 14 ≤ 2*(s^2+7*s+14) := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add]
  omega

-- Use an algebraic rewriting of the growth step, avoiding nonlinear automation.
theorem cutoff3 (s : Nat) (hs : 6 ≤ s) :
    s^2+7*s+14 ≤ 2 + 3*2^(s-1) := by
  induction s with
  | zero => omega
  | succ s ih =>
    by_cases h : s < 6
    · have : s = 5 := by omega
      subst s
      decide
    · have ih' := ih (by omega)
      have hp : (s+1-1) = s := by omega
      have hp' : s = (s-1)+1 := by omega
      have hex : 2^s = 2*2^(s-1) := calc
        2^s = 2^((s-1)+1) := congrArg (fun n : Nat => 2^n) hp'
        _ = 2*2^(s-1) := by rw [Nat.pow_succ, Nat.mul_comm]
      have hd : (s+1)^2+7*(s+1)+14+2 ≤ 2*(s^2+7*s+14) := by
        simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add]
        omega
      rw [hp, hex]
      omega

-- Generic propagation of the seed-stock inequality from an explicit cutoff.
theorem cutoffFrom (h N : Nat) (hN : 2 ≤ N)
    (base : N^2+7*N+14 ≤ 2+h*2^(N-1)) (s : Nat) (hs : N ≤ s) :
    s^2+7*s+14 ≤ 2+h*2^(s-1) := by
  induction s with
  | zero => omega
  | succ s ih =>
    by_cases hn : N ≤ s
    · have hp : (s+1-1) = s := by omega
      have hp' : s = (s-1)+1 := by omega
      have hex : 2^s = 2*2^(s-1) := calc
        2^s = 2^((s-1)+1) := congrArg (fun n : Nat => 2^n) hp'
        _ = 2*2^(s-1) := by rw [Nat.pow_succ, Nat.mul_comm]
      have hd : (s+1)^2+7*(s+1)+14+2 ≤ 2*(s^2+7*s+14) := by
        simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add]
        omega
      have hc : h * (2 * 2^(s-1)) = 2*(h*2^(s-1)) := by
        rw [← Nat.mul_assoc, Nat.mul_comm h 2, Nat.mul_assoc]
      rw [hp, hex, hc]
      have hh := ih hn
      omega
    · have he : s+1 = N := by omega
      rw [he]
      exact base

theorem cutoff1 (s : Nat) (hs : 9 ≤ s) : s^2+7*s+14 ≤ 2+1*2^(s-1) :=
  cutoffFrom 1 9 (by decide) (by decide) s hs

theorem cutoff2 (s : Nat) (hs : 7 ≤ s) : s^2+7*s+14 ≤ 2+2*2^(s-1) :=
  cutoffFrom 2 7 (by decide) (by decide) s hs

-- The scaled scaledPart evaluation and stock are finite recurrences over Int.
def stock (h : Nat → Int) : Nat → Int
  | 0 => 0
  | s+1 => 2*stock h s+h s

def scaledPart (h : Nat → Int) : Nat → Int
  | 0 => h 0
  | s+1 => 2*scaledPart h s + h (s+1)-3*h s

theorem telescope (h : Nat → Int) (s : Nat) : scaledPart h s = h s-stock h s := by
  induction s with
  | zero => simp [scaledPart, stock]
  | succ s ih => simp only [scaledPart, stock, ih]; omega

theorem stockLower (h : Nat → Int) (s : Nat) (hs : 2 ≤ s)
    (nonneg : ∀ i, i<s → 0 ≤ h i) :
    (2:Int)^(s-2)*h 1 ≤ stock h s := by
  induction s with
  | zero => omega
  | succ s ih =>
    by_cases hn : 2 ≤ s
    · have hi := ih hn (fun i hi => nonneg i (by omega))
      have hx : s+1-2 = (s-2)+1 := by omega
      have hhs := nonneg s (by omega)
      simp only [stock, hx, Int.pow_succ]
      rw [Int.mul_comm ((2:Int)^(s-2)) 2, Int.mul_assoc]
      omega
    · have he : s=1 := by omega
      subst s
      simp [stock]
      have h0 := nonneg 0 (by decide)
      omega

theorem badPartial (h : Nat → Int) (s : Nat) (hh : h (s+1)-h s ≤ -1) :
    scaledPart h (s+1) ≤ -1-2*stock h s := by
  rw [telescope, stock]
  omega

-- Exact dual bound for any finite list of selected options (cost, Kraft weight).
theorem sumDual (l d : Nat) (xs : List (Nat × Nat × Nat))
    (h : ∀ p ∈ xs, d*p.1 ≤ l*p.2.1 + p.2.2) :
    d*(xs.map (fun p => p.1)).sum ≤
      l*(xs.map (fun p => p.2.1)).sum + (xs.map (fun p => p.2.2)).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

theorem dualExclusion (l d K B : Nat) (xs : List (Nat × Nat × Nat))
    (h : ∀ p ∈ xs, d*p.1 ≤ l*p.2.1 + p.2.2)
    (hK : (xs.map (fun p => p.2.1)).sum ≤ K)
    (hcert : l*K+(xs.map (fun p => p.2.2)).sum < d*(B+1)) :
    (xs.map (fun p => p.1)).sum ≤ B := by
  have h1 := sumDual l d xs h
  have h2 := Nat.mul_le_mul_left l hK
  by_cases hn : (xs.map (fun p => p.1)).sum ≤ B
  · exact hn
  · have h3 := Nat.mul_le_mul_left d (show B+1 ≤ (xs.map (fun p => p.1)).sum by omega)
    omega

def g : Nat → Nat → Nat
  | 0, k => 3^k
  | j+1, k => (List.range (k+1)).foldl (fun n v => n + g j v) 0

def c (i j k : Nat) : Nat :=
  if i < j then g (j-i) k else
  if i-j ≤ k then 2^(i-j)*g 0 (k-(i-j)) else 0

def offset (s m j : Nat) : Nat :=
  g j s - (if m ≤ s then g j (s-m) else 0) - c 3 j s

def cap (t m k : Nat) : Nat :=
  match k with
  | 0 => if t%m = 0 then 0 else 1
  | 1 => t
  | 2 => t*(t+1)/2
  | 3 => t*(t+1)*(t+2)/6-1
  | _ => 0

def weight (s t i : Nat) : Nat := 2^(s+3-t-i)

def penalty (s t j k l d : Nat) : Nat :=
  (List.range 3).foldl (fun v i => if k ≤ i+1 then max v (d*c (i+1) j (s-t)-l*weight s t (i+1)) else v) 0

def totalPenalty (s m j l d : Nat) : Nat :=
  ((List.range (s+1)).drop 2).foldl (fun v t => v + (List.range 4).foldl
    (fun q k => q + cap t m k * penalty s t j k l d) 0) 0

def budget (s m : Nat) : Nat := 2^(s+3)-2^s-(if m ≤ s then 2^(s+3-m) else 0)-1

def multipliers (s m j : Nat) : Nat × Nat :=
  if s ≤ 2 || (s=3 && !(m=2 && j=3)) then (0,1)
  else if s=4 && m=5 && j=2 then (1,2) else (1,1)

def check (s m j : Nat) : Bool :=
  let (l,d) := multipliers s m j
  l*budget s m + totalPenalty s m j l d < d*(offset s m j + 1)

-- All 30 cases; no native_decide, SAT, or external axioms used.
theorem finiteCertificates :
    ((List.range 5).all fun s => ((List.range (s+1)).all fun m =>
      [2,3].all fun j => check (s+1) (m+2) j)) = true := by decide

#print axioms quadraticDouble
#print axioms cutoff3
#print axioms cutoffFrom
#print axioms cutoff1
#print axioms cutoff2
#print axioms telescope
#print axioms stockLower
#print axioms badPartial
#print axioms sumDual
#print axioms dualExclusion
#print axioms finiteCertificates
end Rank3Pure
