import Std
namespace Q8Tight74

-- A projected component has q selected words on the chosen parity, r on
-- the opposite parity, h halved-graph vertices of degree >=2, and d=1 if
-- it contains the one exceptional triangle. Geometric justification in prose.
structure Part where
  q : Nat
  r : Nat
  h : Nat
  d : Nat

def Good (b : Part) : Prop :=
  1 ≤ b.q ∧ 1 ≤ b.r ∧ 3 ≤ b.q+b.r ∧ b.d ≤ 1 ∧
  (b.q = 1 → 2 ≤ b.r ∧ b.h=0 ∧ b.d=0) ∧
  (2 ≤ b.q → b.q ≤ b.r+1+b.d) ∧
  (b.d=0 → 2 ≤ b.q → b.h+2 ≤ b.q) ∧
  (b.d=1 → 3 ≤ b.q ∧ b.h ≤ b.q)

def sing (b : Part) : Nat := if b.q=1 then 1 else 0

theorem part_connector (b : Part) (g : Good b) :
    b.q + 2*sing b ≤ b.r+1+b.d := by
  rcases g with ⟨hq,hr,hs,hd,h1,h2,h3,h4⟩
  by_cases he : b.q=1
  · have hh := h1 he
    simp [sing,he]
    omega
  · have hh := h2 (by omega)
    simp [sing,he]
    omega

theorem part_high (b : Part) (g : Good b) :
    2*b.h+3 ≤ b.q+b.r+5*b.d := by
  rcases g with ⟨hq,hr,hs,hd,h1,h2,h3,h4⟩
  by_cases he : b.q=1
  · have hh := h1 he
    omega
  · have hh := h2 (by omega)
    by_cases hz : b.d=0
    · have hhh := h3 hz (by omega)
      omega
    · have hhh := h4 (by omega)
      omega

theorem part_size (b : Part) (g : Good b) (l : Nat)
    (hl : b.q+b.r ≤ l+3) : 2*b.q ≤ l+4+b.d := by
  rcases g with ⟨hq,hr,hs,hd,h1,h2,h3,h4⟩
  by_cases he : b.q=1
  · omega
  · have hh := h2 (by omega)
    omega

def totalQ (l : List Part) : Nat := (l.map Part.q).sum
def totalR (l : List Part) : Nat := (l.map Part.r).sum
def totalD (l : List Part) : Nat := (l.map Part.d).sum
def totalH (l : List Part) : Nat := (l.map Part.h).sum
def totalS (l : List Part) : Nat := (l.map sing).sum

theorem connector_sum (l : List Part) (g : ∀ b ∈ l, Good b) :
    totalQ l + 2*totalS l ≤ totalR l+l.length+totalD l := by
  induction l with
  | nil => simp [totalQ,totalS,totalR,totalD]
  | cons b l ih =>
    have hb := part_connector b (g b (by simp))
    have ht := ih (by intro a ha; exact g a (by simp [ha]))
    simp only [totalQ,totalS,totalR,totalD,List.map_cons,List.sum_cons,List.length_cons] at *
    omega

theorem high_sum (l : List Part) (g : ∀ b ∈ l, Good b) :
    2*totalH l+3*l.length ≤ totalQ l+totalR l+5*totalD l := by
  induction l with
  | nil => simp [totalH,totalQ,totalR,totalD]
  | cons b l ih =>
    have hb := part_high b (g b (by simp))
    have ht := ih (by intro a ha; exact g a (by simp [ha]))
    simp only [totalH,totalQ,totalR,totalD,List.map_cons,List.sum_cons,List.length_cons] at *
    omega

-- Integer residual identity: L = D + O_B + hits. This form avoids
-- subtraction saturation in the proof of the small-budget case splits.
theorem slack_cases (L d o h : Nat) (he : L=d+o+h)
    (hc : o=0 ∨ 2≤o) (hs : L≤1) :
    o=0 ∧ ((L=0 ∧ d=0 ∧ h=0) ∨ (L=1 ∧ d=0 ∧ h=1) ∨ (L=1 ∧ d=1 ∧ h=0)) := by omega

theorem p3_slack_two (d o h : Nat) (he : 2=d+o+h) (hd : d=0)
    (hc : o=0 ∨ 2≤o) : (o=0 ∧ h=2) ∨ (o=2 ∧ h=0) := by omega

-- The smaller parity of the 21+18, 5+1 isolate, t=11 profile has p=17,
-- one isolate, no internal deficit (all P3), no double isolate neighbors.
-- Its residual is one, which cannot be paid by cross-component overlap.
theorem five_plus_one (d o h : Nat) (he : 1=d+o+h) (hd : d=0) (hh : h=0)
    (hc : o=0 ∨ 2≤o) : False := by omega

-- Exact profile arithmetic for the checked branches: a,b,s,i,t,M,slack,l.
def valid (a b s i t M L ell : Nat) : Bool :=
  (a+b==39) && (6*(a-s)+2*t+i+M==128+L) && (s+i+3*t+ell==39)
theorem checked_profiles :
  valid 20 19 4 2 11 8 0 0 = true ∧
  valid 19 20 2 0 12 2 0 1 = true ∧
  valid 21 18 4 0 9 8 0 8 = true ∧
  valid 20 19 3 0 12 2 0 0 = true ∧
  valid 20 19 3 0 12 4 2 0 = true ∧
  valid 19 20 2 3 11 2 1 1 = true ∧
  valid 20 19 3 1 11 4 1 2 = true ∧
  valid 20 19 3 0 11 4 0 3 = true ∧
  valid 18 21 1 5 11 0 1 0 = true := by decide

-- Pairwise shared-neighbor sets: two different unordered pairs of centers
-- cannot use the same two common neighbors. The combinatorial cube identity
-- is a finite direct XOR check, for all pairs at Hamming distance two.
def nbr (x y : Nat) : Bool := (List.range 8).any fun i => x ^^^ (1 <<< i) == y
def parity (x : Nat) : Nat := ((List.range 8).filter (fun i => x.testBit i)).length % 2
def mult (s : List Nat) (y : Nat) : Nat := (s.filter fun x => nbr x y).length
def doubleCount (s : List Nat) : Nat := ((List.range 256).filter fun y => 2 ≤ mult s y).length

theorem shape_counts :
    doubleCount [0,3] = 2 ∧
    doubleCount [0,3,5] = 4 ∧
    doubleCount [0,3,12] = 4 ∧
    doubleCount [0,3,60] = 2 ∧
    doubleCount [0,3,252] = 2 ∧
    doubleCount [0,3,29] = 2 ∧
    doubleCount [0,3,125] = 2 ∧
    doubleCount [0,3,12,15] = 8 := by decide

#print axioms part_connector
#print axioms part_high
#print axioms part_size
#print axioms connector_sum
#print axioms high_sum
#print axioms slack_cases
#print axioms p3_slack_two
#print axioms five_plus_one
#print axioms checked_profiles
#print axioms shape_counts
end Q8Tight74
