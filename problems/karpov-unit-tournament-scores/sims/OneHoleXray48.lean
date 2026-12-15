import Std

namespace OneHoleXray48
set_option maxHeartbeats 600000

-- g=2(d+t)+1; d=(g-2t-1)/2, m=2g.  All computations are in Int.
def G (d t : Int) : Int := 2*d+2*t+1

def X (d t i : Int) : Int :=
  let g := G d t
  if i < g-d-1 then i+d+1
  else if i < g+d then i-(g-d-1)+2*g+2*t
  else if i < 2*g-d-1 then i-d
  else if i < 2*g-1 then i-(2*g-d-1)
  else d

def C (d t i b : Int) : Int :=
  if i = 2*G d t-1 ∧ b = 1 then 0 else i+b

def S (d t i b : Int) : Int := X d t i + C d t i b

theorem row_range (d t i : Int) (hd : 0 ≤ d) (ht : 0 ≤ t)
    (hi : 0 ≤ i ∧ i < 2*G d t) :
    (0 ≤ X d t i ∧ X d t i < G d t+2*t) ∨
    (2*G d t+2*t ≤ X d t i ∧ X d t i < 3*G d t) := by
  simp only [X,G] at *
  repeat' first | split | omega

theorem row_injective (d t i j : Int) (hd : 0 ≤ d) (ht : 0 ≤ t)
    (hi : 0 ≤ i ∧ i < 2*G d t) (hj : 0 ≤ j ∧ j < 2*G d t)
    (h : X d t i = X d t j) : i=j := by
  simp only [X,G] at *
  repeat' first | split at h | omega

theorem row_surjective (d t x : Int) (hd : 0 ≤ d) (ht : 0 ≤ t)
    (hx : (0 ≤ x ∧ x < G d t+2*t) ∨
          (2*G d t+2*t ≤ x ∧ x < 3*G d t)) :
    ∃ i : Int, 0 ≤ i ∧ i < 2*G d t ∧ X d t i = x := by
  by_cases h0 : x < d
  · refine ⟨2*G d t-d-1+x, ?_⟩
    simp only [X,G] at *
    repeat' first | split | omega
  by_cases h1 : x = d
  · refine ⟨2*G d t-1, ?_⟩
    simp only [X,G] at *
    repeat' first | split | omega
  by_cases h2 : x < G d t
  · refine ⟨x-d-1, ?_⟩
    simp only [X,G] at *
    repeat' first | split | omega
  by_cases h3 : x < G d t+2*t
  · refine ⟨x+d, ?_⟩
    simp only [X,G] at *
    repeat' first | split | omega
  · refine ⟨x-(2*G d t+2*t)+(G d t-d-1), ?_⟩
    simp only [X,G] at *
    repeat' first | split | omega

theorem sum_range (d t i b : Int) (hd : 0 ≤ d) (ht : 0 ≤ t)
    (hi : 0 ≤ i ∧ i < 2*G d t) (hb : b=0 ∨ b=1) :
    d ≤ S d t i b ∧ S d t i b < d+4*G d t := by
  simp only [S,X,C,G] at *
  repeat' first | split | omega

theorem sum_surjective (d t s : Int) (hd : 0 ≤ d) (ht : 0 ≤ t)
    (hs : d ≤ s ∧ s < d+4*G d t) :
    ∃ i b : Int, 0 ≤ i ∧ i < 2*G d t ∧ (b=0 ∨ b=1) ∧ S d t i b = s := by
  by_cases h0 : s = d
  · refine ⟨2*G d t-1, 1, ?_⟩
    simp only [S,X,C,G] at *
    simp only [true_and, ite_true, Int.reduceEq, and_true, or_true]
    repeat' first | split | omega
  by_cases h1 : s < 2*G d t-d-1
  · refine ⟨(s-d-1)/2, (s-d-1)%2, ?_⟩
    simp only [S,X,C,G] at *
    repeat' first | split | omega
  by_cases h2 : s < 2*G d t+d-1
  · refine ⟨2*G d t-d-1+(s-(2*G d t-d-1))/2, (s-(2*G d t-d-1))%2, ?_⟩
    simp only [S,X,C,G] at *
    repeat' first | split | omega
  by_cases h3 : s = 2*G d t+d-1
  · refine ⟨2*G d t-1, 0, ?_⟩
    simp only [S,X,C,G] at *
    simp only [true_and, ite_false, Int.reduceEq, true_or]
    repeat' first | split | omega
  by_cases h4 : s < 2*G d t+d+4*t
  · refine ⟨G d t+d+(s-(2*G d t+d))/2, (s-(2*G d t+d))%2, ?_⟩
    simp only [S,X,C,G] at *
    repeat' first | split | omega
  · refine ⟨G d t-d-1+(s-(2*G d t+d+4*t))/2, (s-(2*G d t+d+4*t))%2, ?_⟩
    simp only [S,X,C,G] at *
    repeat' first | split | omega

def shift (h i : Int) : Int := if i ≤ h then i+h else i-h-1

theorem high_range (h i : Int) (_hh : 0 ≤ h) (hi : 0 ≤ i ∧ i < 2*h+1) :
    0 ≤ shift h i ∧ shift h i < 2*h+1 ∧ h ≤ i+shift h i ∧ i+shift h i ≤ 3*h := by
  unfold shift
  split <;> omega

theorem high_injective (h i j : Int) (_hh : 0 ≤ h) (hi : 0 ≤ i ∧ i < 2*h+1)
    (hj : 0 ≤ j ∧ j < 2*h+1) :
    (shift h i = shift h j → i=j) ∧ (i+shift h i = j+shift h j → i=j) := by
  constructor <;> intro H <;> unfold shift at H <;> repeat' first | split at H | omega

theorem high_sum_surjective (h s : Int) (_hh : 0 ≤ h) (hs : h ≤ s ∧ s ≤ 3*h) :
    ∃ i : Int, 0 ≤ i ∧ i < 2*h+1 ∧ i+shift h i = s := by
  by_cases h0 : (s-h)%2 = 0
  · refine ⟨(s-h)/2, ?_⟩
    unfold shift
    split <;> omega
  · refine ⟨(s+h+1)/2, ?_⟩
    unfold shift
    split <;> omega

theorem parameters (g a b : Int) (_hg : 0 < g) (hab : a ≤ b)
    (hs : 2*(4*a+b) = 5*(5*g-1)) (hL : 4*g-1 ≤ 2*a) :
    g%2=1 ∧ (b-a)%5=0 ∧ 0≤(b-a)/5 ∧ 2*((b-a)/5)<g ∧
    2*a=5*g-1-2*((b-a)/5) ∧ 2*b=5*g-1+8*((b-a)/5) := by omega

#print axioms row_range
#print axioms row_injective
#print axioms row_surjective
#print axioms sum_range
#print axioms sum_surjective
#print axioms high_range
#print axioms high_injective
#print axioms high_sum_surjective
#print axioms parameters
end OneHoleXray48
