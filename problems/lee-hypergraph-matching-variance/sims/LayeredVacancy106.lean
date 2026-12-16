import Std

/-! Finite algebra for the layered configuration vacancy counterexample.
The graph repair count, logarithmic calculus, and probability estimates are
proved in the analytic manuscript, not asserted as Lean axioms. -/
namespace LayeredVacancy106
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def fall (n : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => n*fall (n-1) j

theorem fact_split (n j : Nat) (h : j ≤ n) :
    fact n = fall n j * fact (n-j) := by
  induction j generalizing n with
  | zero => simp [fall]
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      have hn : j ≤ n := by omega
      have hs : n+1-(j+1) = n-j := by omega
      rw [hs]
      simp only [fact, fall, Nat.add_sub_cancel]
      rw [ih n hn]
      ac_rfl

theorem fall_add (n a b : Nat) (h : a+b ≤ n) :
    fall n (a+b) = fall n a * fall (n-a) b := by
  induction a generalizing n with
  | zero => simp [fall]
  | succ a ih =>
    cases n with
    | zero => omega
    | succ n =>
      have hn : a+b ≤ n := by omega
      have hs : n+1-(a+1) = n-a := by omega
      have ht : a+1+b = (a+b)+1 := by omega
      rw [ht,hs]
      simp only [fall, Nat.add_sub_cancel]
      rw [ih n hn]
      ac_rfl

-- The m-dependent denominator of an annealed random-layer count.
def randDen (L r m u v : Nat) : Nat :=
  fact m * fall (r*L) (r*m) * fact u * fact v

theorem random_layer_denominator_ratio (L r m u v : Nat)
    (hm : m+1 ≤ L) (hu : 1 ≤ u) (hv : r ≤ v) :
    randDen L r (m+1) (u-1) (v-r) * u * fall v r =
      randDen L r m u v * (m+1) * fall (r*L-r*m) r := by
  have hmul : r*m+r ≤ r*L := by
    have h := Nat.mul_le_mul_left r hm
    simpa [Nat.mul_add] using h
  have hfall : fall (r*L) (r*(m+1)) = fall (r*L) (r*m) * fall (r*L-r*m) r := by
    rw [Nat.mul_add, Nat.mul_one]
    exact fall_add _ _ _ hmul
  have hfu : fact u = u * fact (u-1) := by
    have h := fact_split u 1 hu
    simpa [fall] using h
  have hfv : fact v = fall v r * fact (v-r) := fact_split _ _ hv
  unfold randDen
  rw [hfall, hfu, hfv]
  simp only [fact]
  ac_rfl

theorem random_layer_numerator_ratio (D b r m : Nat) :
    D^(m+1) * b^(r*(m+1)) = (D^m*b^(r*m)) * D*b^r := by
  rw [Nat.mul_add, Nat.mul_one]
  simp only [Nat.pow_add, Nat.pow_one]
  ac_rfl

-- Terminal clique-cell factor (the common fact C is omitted).
def motifNum (k N m : Nat) : Nat := (k+1)^m * fact (N-k*m)
def motifDen (C m u : Nat) : Nat := fact m * fact (C-m) * fact u

theorem motif_layer_ratio (C k N m u : Nat)
    (hm : m+1 ≤ C) (hN : k*(m+1) ≤ N) (hu : k ≤ u) :
    motifNum k N (m+1) * motifDen C m u * (m+1) * fall (N-k*m) k =
      motifNum k N m * motifDen C (m+1) (u-k) * (k+1) * (C-m) * fall u k := by
  have hk : k ≤ N-k*m := by
    rw [Nat.mul_add, Nat.mul_one] at hN
    omega
  have hsub : N-k*m-k = N-k*(m+1) := by
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have hC : 1 ≤ C-m := by omega
  have hCsub : C-m-1 = C-(m+1) := by omega
  have hnf : fact (N-k*m) = fall (N-k*m) k * fact (N-k*(m+1)) := by
    rw [fact_split _ _ hk, hsub]
  have hcf : fact (C-m) = (C-m) * fact (C-(m+1)) := by
    have h := fact_split (C-m) 1 hC
    simpa [fall, hCsub] using h
  have huf : fact u = fall u k * fact (u-k) := fact_split _ _ hu
  unfold motifNum motifDen
  rw [hnf, hcf, huf, Nat.pow_succ]
  simp only [fact]
  ac_rfl

-- Degree recurrence after subtracting the regular reference (real equation
-- cleared of denominators; Int is sufficient for the polynomial identity).
theorem interior_degree_difference (d b p p0 x x0 y : Int)
    (h : p+b*y+(d-b)*x=1) (h0 : p0+d*x0=1) :
    (d-b)*(x-x0) = -(p-p0)-b*(y-x0) := by grind

theorem bottom_degree_difference (d p p0 x x0 y : Int)
    (h : p+(d-2)*y+2*x=1) (h0 : p0+d*x0=1) :
    2*(x-x0) = -(p-p0)-(d-2)*(y-x0) := by grind

-- Exact numerator after differentiating the motif-vs-ordinary log ratio.
-- x is represented by a/b, and this identity is denominator-cleared.
theorem terminal_derivative_numerator (k a b : Int) :
    -2*k*(b-(k+1)*a)*(b-a)
      +(k+1)*(b-2*a)*(b-a)
      +(k-1)*(b-2*a)*(b-(k+1)*a)
      = k*(k-1)*a*b := by grind

-- Four weighted absolute-value inequalities imply the 3/4 contraction.
-- All units are arbitrary common integral scales; multiply to remove halves.
theorem contraction_step (Y Z Ynext Znext E : Int)
    (hY : 0 ≤ Y) (hZ : 0 ≤ Z) (hYn : 0 ≤ Ynext)
    (hZn : 0 ≤ Znext) (hE : 0 ≤ E)
    (h1 : 2*Ynext ≤ Y+3*Znext+2*E)
    (h2 : 22*Znext ≤ Y+4*Z) :
    4*(Ynext+4*Znext) ≤ 3*(Y+4*Z)+4*E := by omega

-- In the actual argument Znext <= 2 P Y + 2 a Z; P <= 1/44,
-- a <= 1/13 imply the weaker bound used here: 22 Znext <= Y+4 Z.
theorem contraction_input (Y Z Znext : Int)
    (hY : 0 ≤ Y) (hZ : 0 ≤ Z)
    (h : 286*Znext ≤ 13*Y+44*Z) : 22*Znext ≤ Y+4*Z := by omega

-- Geometric iteration at block length four: (3/4)^4 < 1/2.
theorem decay_block : (2:Nat)*3^4 < 4^4 := by decide

#print axioms fact_split
#print axioms fall_add
#print axioms random_layer_denominator_ratio
#print axioms random_layer_numerator_ratio
#print axioms motif_layer_ratio
#print axioms interior_degree_difference
#print axioms bottom_degree_difference
#print axioms terminal_derivative_numerator
#print axioms contraction_step
#print axioms contraction_input
#print axioms decay_block
end LayeredVacancy106
