import Lean

namespace Q9ResidueOne9

def compat (h a b : Nat) : Prop := h <= a+b+1 ∧ a+b <= h

theorem diff (h a b c : Nat)
    (ha : compat h a c) (hb : compat h b c) : a <= b+1 ∧ b <= a+1 := by
  unfold compat at *
  omega

-- The two inherited first slots after pre-recentering are 0, a+a'.
theorem pre_first (a a' : Nat) (ha : 0 < a) (h : a+a' <= 1) :
    a=1 ∧ a'=0 := by omega

theorem pre_second (a b b' c : Nat) (ha : a=1) (hc : c+a=b)
    (hd : a+b' <= c+1) (hnear : b <= b'+1) : b=b'+1 := by omega

-- Post-recentering bounds each last slot below by h-1.
theorem post_last (h a a' b c d : Nat) (hc : c+a=b)
    (hd : d+b+a'+1=2*h) (hnear : a'<=a+1) (hnew : d<=c+1) :
    h<=b+1 := by omega

theorem two_zero (a b c : Nat) (hab : a+b<=1)
    (hac : a+c<=1) (hbc : b+c<=1) :
    (a=0 ∧ b=0) ∨ (a=0 ∧ c=0) ∨ (b=0 ∧ c=0) := by omega

theorem h2_positive_first (b b' : Nat) (hb : b<=2) (hb' : 1<=b')
    (h : b=b'+1) : b=2 ∧ b'=1 := by omega

theorem h2_middle_conflict (r b b' d : Nat)
    (hr : r=1) (hb : b=2) (hb' : b'=2)
    (hd : d+r+b'=4) (hnew : d=2) : False := by omega

-- Literal edge-word recentering: inherited arcs through root and end.
def recenter (p q : List Nat) (i j : Nat) : List Nat × List Nat :=
  ((p.take i).reverse ++ q.take j, p.drop i ++ (q.drop j).reverse)

def A : List Nat := [3,2,3,3,2,3,3]
def B : List Nat := [3,2,3,3,3,3,2]
def C : List Nat := [3,3,3,2,3,3,2]

theorem A_Y_A_c : recenter A A 3 4 = (A,B) := by decide
theorem A_Z_A_a : recenter A A 6 1 = (A,C) := by decide
theorem C_Y_A_d : recenter C A 2 5 = (C,A) := by decide
theorem C_Z_A_b : recenter C A 5 2 = (B,A) := by decide
theorem B_Y_A_c : recenter B A 3 4 = (A,C) := by decide
theorem B_Z_A_b : recenter B A 5 2 = (C,A) := by decide

-- q=9: residue-one minimum arms use two defects each, leaving three.
theorem residual_budget (a b c : Nat) (ha : a%3=2) (hb : b%3=2)
    (hc : c%3=2) (h : a+b+c+2<=9) : a=2 ∧ b=2 ∧ c=2 := by omega

theorem short_OO (m k : Nat) (hm : m%2=0) (hpos : 0 < 3*m+2*k)
    (h : 3*m+2*k<6) : m=0 ∧ (k=1 ∨ k=2) := by omega

theorem short_TO (m k : Nat) (hm : m%2=1) (h : 3*m+2*k<11) :
    (m=1 ∧ k<=3) ∨ (m=3 ∧ k=0) := by omega

theorem P_root_dist (a b : Nat) (ha : a=6 ∨ a=8 ∨ a=10)
    (hb : b=6 ∨ b=8 ∨ b=10) :
    min (a+b) (26-(a+b)) = 6 ↔ a=10 ∧ b=10 := by omega

#print axioms diff
#print axioms pre_first
#print axioms pre_second
#print axioms post_last
#print axioms two_zero
#print axioms h2_positive_first
#print axioms h2_middle_conflict
#print axioms A_Y_A_c
#print axioms A_Z_A_a
#print axioms C_Y_A_d
#print axioms C_Z_A_b
#print axioms B_Y_A_c
#print axioms B_Z_A_b
#print axioms residual_budget
#print axioms short_OO
#print axioms short_TO
#print axioms P_root_dist
end Q9ResidueOne9
