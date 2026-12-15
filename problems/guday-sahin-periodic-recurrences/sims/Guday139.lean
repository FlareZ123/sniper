import Std
namespace Guday139
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- Source (1) with r=4, m=5, q0=1 and other initial values 0.
-- Nonzero coefficients: a05=2, a15=a25=a35=1, a13=a31=1.
def q (n : Nat) : Int :=
  if _h : n < 5 then (if n=0 then 1 else 0)
  else if n%4=0 then 2*q (n-5)
  else if n%4=1 then q (n-3)+q (n-5)
  else if n%4=2 then q (n-5)
  else q (n-1)+q (n-5)
termination_by n
decreasing_by all_goals omega

theorem q_initial : q 0=1 ∧ q 1=0 ∧ q 2=0 ∧ q 3=0 ∧ q 4=0 := by simp [q]

theorem q_conditional (n : Nat) (hn : 5≤n) :
  q n = if n%4=0 then 2*q (n-5)
        else if n%4=1 then q (n-3)+q (n-5)
        else if n%4=2 then q (n-5)
        else q (n-1)+q (n-5) := by
  rw [q]; simp [show ¬ n<5 by omega]

-- The three actual recurrence equations suffice to force the coefficient
-- of q_(n-4) to vanish. Other four coefficients are completely arbitrary.
def Candidate (A4 A8 A12 A16 A20 : Int) : Prop :=
  ∀ n : Nat, 20≤n → q n = A4*q (n-4)+A8*q (n-8)+A12*q (n-12)+A16*q (n-16)+A20*q (n-20)

theorem unique_A4 (A4 A8 A12 A16 A20 : Int)
    (h : Candidate A4 A8 A12 A16 A20) : A4=0 := by
  have h22 := h 22 (by decide)
  have h23 := h 23 (by decide)
  have h24 := h 24 (by decide)
  change q 22 = A4*q 18+A8*q 14+A12*q 10+A16*q 6+A20*q 2 at h22
  change q 23 = A4*q 19+A8*q 15+A12*q 11+A16*q 7+A20*q 3 at h23
  change q 24 = A4*q 20+A8*q 16+A12*q 12+A16*q 8+A20*q 4 at h24
  have hq22 : q 22=0 := by simp [q]
  have hq18 : q 18=1 := by simp [q]
  have hq14 : q 14=0 := by simp [q]
  have hq10 : q 10=1 := by simp [q]
  have hq6 : q 6=0 := by simp [q]
  have hq2 : q 2=0 := by simp [q]
  have hq23 : q 23=1 := by simp [q]
  have hq19 : q 19=1 := by simp [q]
  have hq15 : q 15=1 := by simp [q]
  have hq11 : q 11=1 := by simp [q]
  have hq7 : q 7=0 := by simp [q]
  have hq3 : q 3=0 := by simp [q]
  have hq24 : q 24=2 := by simp [q]
  have hq20 : q 20=2 := by simp [q]
  have hq16 : q 16=2 := by simp [q]
  have hq12 : q 12=0 := by simp [q]
  have hq8 : q 8=0 := by simp [q]
  have hq4 : q 4=0 := by simp [q]
  simp [hq22,hq18,hq14,hq10,hq6,hq2] at h22
  simp [hq23,hq19,hq15,hq11,hq7,hq3] at h23
  simp [hq24,hq20,hq16,hq12,hq8,hq4] at h24
  omega

-- Include precisely the paper's admissibility conditions at degree 4.
def a (j k : Nat) : Int :=
  if k=0 then 1 else
  if j=0 ∧ k=5 then 2 else
  if k=5 ∧ j<4 then 1 else
  if (j=1 ∧ k=3) ∨ (j=3 ∧ k=1) then 1 else 0

def tuples4 : List (Nat × Nat × Nat × Nat) :=
  (List.range 6).flatMap fun i => (List.range 6).flatMap fun j =>
  (List.range 6).flatMap fun k => (List.range 6).map fun l => (i,j,k,l)

def allowed4 (v : Nat × Nat × Nat × Nat) : Bool :=
  let (i,j,k,l) := v
  decide (i+j+k+l=4 ∧ j%4≠(i+1)%4 ∧ k%4≠(i+2)%4 ∧ l%4≠(i+3)%4)

def monomial4 (v : Nat × Nat × Nat × Nat) : Int :=
  let (i,j,k,l) := v
  a 0 i*a 1 j*a 2 k*a 3 l

def nonzero_terms : List (Nat × Nat × Nat × Nat) :=
  tuples4.filter fun v => allowed4 v && decide (monomial4 v ≠ 0)

theorem sole_term : nonzero_terms=[(0,3,0,1)] := by decide

theorem sole_monomial : monomial4 (0,3,0,1)=1 := by decide

-- For any assignment of a sign to every eligible tuple, A4 is the single
-- nonzero term with a +/- sign. Formal finite sum is used rather than
-- taking A4=+/-1 as an unsupported assumption.
def signedA4 (sgn : Nat × Nat × Nat × Nat → Int) : Int :=
  ((tuples4.filter allowed4).map fun v => sgn v * monomial4 v).sum

theorem sum_filter_nonzero {α : Type} (l : List α) (f g : α → Int) :
    (l.map fun v => g v*f v).sum =
      ((l.filter fun v => decide (f v ≠ 0)).map fun v => g v*f v).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    by_cases h : f x = 0
    · simp [h,ih]
    · simp [h,ih]

theorem signedA4_eval (sgn : Nat × Nat × Nat × Nat → Int) :
    signedA4 sgn = sgn (0,3,0,1) := by
  unfold signedA4
  rw [sum_filter_nonzero _ monomial4 sgn]
  have he : (tuples4.filter allowed4).filter (fun v => decide (monomial4 v ≠ 0)) = nonzero_terms := by
    simp [nonzero_terms,List.filter_filter,Bool.and_comm]
  rw [he,sole_term]
  simp [sole_monomial]

theorem conjecture1_counterexample (sgn : Nat × Nat × Nat × Nat → Int)
    (hs : ∀ v, sgn v=1 ∨ sgn v= -1) (A8 A12 A16 A20 : Int) :
    ¬ Candidate (signedA4 sgn) A8 A12 A16 A20 := by
  intro h
  have hz := unique_A4 _ _ _ _ _ h
  rw [signedA4_eval] at hz
  rcases hs (0,3,0,1) with h|h <;> omega

-- Verify the conditional recurrence in exactly the published sum form.
theorem q_source (n : Nat) (hn : 5≤n) :
    q n = ((List.range 5).map fun k => a (n%4) (k+1)*q (n-(k+1))).sum := by
  rw [q_conditional n hn]
  rcases (show n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 by omega) with h|h|h|h <;>
    simp [h,a,List.range_succ] <;> omega

-- Conjecture 2: literal count of numerical ordered distinct triples.
def triples (m : Nat) : List (Nat × Nat × Nat) :=
  (List.range (m+1)).flatMap fun i => (List.range (m+1)).flatMap fun j =>
  (List.range (m+1)).map fun k => (i,j,k)

def w (m d : Nat) : Nat := ((triples m).filter fun (i,j,k) => i+j+k=d).length

def wDistinct (m d : Nat) : Nat := ((triples m).filter fun (i,j,k) => i+j+k=d && i≠j && i≠k && j≠k).length

def countAd (m d : Nat) : Nat := ((triples m).filter fun (i,j,k) =>
  decide (i+j+k=d ∧ j%3≠(i+1)%3 ∧ k%3≠(i+2)%3)).length

theorem conjecture2_counterexample : 2*countAd 6 9 + wDistinct 6 9 ≠ 2*w 6 9 := by decide

#print axioms q_initial
#print axioms q_conditional
#print axioms unique_A4
#print axioms sole_term
#print axioms sole_monomial
#print axioms signedA4_eval
#print axioms conjecture1_counterexample
#print axioms q_source
#print axioms conjecture2_counterexample

-- General residue dichotomy and involution for Conjecture 2.
def good3 (a b c : Nat) : Prop := b%3 ≠ (a+1)%3 ∧ c%3 ≠ (a+2)%3

theorem residue_pair (a b c : Nat) (h : (a+b+c)%3=0) :
  ((a%3=b%3 ∧ b%3=c%3) ∧ good3 a b c ∧ good3 a c b) ∨
  ((a%3≠b%3 ∧ a%3≠c%3 ∧ b%3≠c%3) ∧ (good3 a b c ↔ ¬good3 a c b)) := by
  unfold good3
  have ha : a%3=0 ∨ a%3=1 ∨ a%3=2 := by omega
  have hb : b%3=0 ∨ b%3=1 ∨ b%3=2 := by omega
  have hc : c%3=0 ∨ c%3=1 ∨ c%3=2 := by omega
  rcases ha with ha|ha|ha <;> rcases hb with hb|hb|hb <;> rcases hc with hc|hc|hc <;>
    simp [Nat.add_mod a 1 3, Nat.add_mod a 2 3,ha,hb,hc] <;> omega

theorem eligibility3 (a b c : Nat) (h : (a+b+c)%3=0) :
    good3 a b c ↔ ((0+3-a%3)%3 ≠ (1+3-b%3)%3 ∧
      (0+3-a%3)%3 ≠ (2+3-c%3)%3 ∧
      (1+3-b%3)%3 ≠ (2+3-c%3)%3) := by
  unfold good3
  omega

theorem distinct_congruent_min (a b c : Nat) (hab : a<b) (hbc : b<c)
    (hr : a%3=b%3 ∧ b%3=c%3) : 6≤c ∧ 9≤a+b+c := by omega

theorem exact_counts_6_9 : w 6 9=37 ∧ wDistinct 6 9=30 ∧ countAd 6 9=25 := by decide

#print axioms residue_pair
#print axioms eligibility3
#print axioms distinct_congruent_min
#print axioms exact_counts_6_9
end Guday139
