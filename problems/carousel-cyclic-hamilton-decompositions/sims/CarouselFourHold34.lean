import Std

namespace CarouselFourHold34

/-- Lower bound on suitable positive quarter lifts after removing a single
    nonunit, when the added prime is at least 11. -/
theorem quarter_prime (b : Nat) (hb : 11 ≤ b) :
    1 < 2*(2*(b/4)/3) := by omega

/-- For repeated r-powers, at least one quarter lift survives removing all
    b/r nonunits. -/
theorem quarter_repeated (b r : Nat) (hb : 25 ≤ b) (hr : 5 ≤ r) :
    b/r < 2*(2*(b/4)/3) := by
  have hd : b/r ≤ b/5 := Nat.div_le_div_left hr (by decide)
  omega

/-- Two choices of residue-zero lifts survive in the two signed progressions. -/
theorem zero_prime (b : Nat) (hb : 11 ≤ b) (ho : b%2=1) :
    3 ≤ ((b-1)/2)/3 + ((b+1)/2)/3 := by omega

theorem zero_repeated (b r : Nat) (hb : 25 ≤ b) (hr : 5 ≤ r) (ho : b%2=1) :
    b/r+2 ≤ ((b-1)/2)/3 + ((b+1)/2)/3 := by
  have hd : b/r ≤ b/5 := Nat.div_le_div_left hr (by decide)
  omega

/-- For a simple-five base, excluding eight forbidden lifts still leaves a
    second reserve pair with distinct unsigned columns. -/
theorem zero_five_prime (b : Nat) (hb : 41 ≤ b) (ho : b%2=1) :
    10 ≤ ((b-1)/2)/3 + ((b+1)/2)/3 := by omega

theorem zero_five_49 :
    49/7+9 ≤ ((49-1)/2)/3 + ((49+1)/2)/3 := by decide

theorem zero_five_repeated (b r : Nat) (hb : 121 ≤ b) (hr : 7 ≤ r) (ho : b%2=1) :
    b/r+9 ≤ ((b-1)/2)/3 + ((b+1)/2)/3 := by
  have hd : b/r ≤ b/7 := Nat.div_le_div_left hr (by decide)
  omega

/-- Unmarked last lift with at most two held entries per row. -/
theorem scale_capacity_repeated (h R d : Nat) (hR : 3≤R)
    (hh : 5*R≤h+3) (hd : d≤(R+1)/2) :
    R+2*d+2≤h ∧ 2*d≤h-R-2 ∧ d≤h-R-2-R ∧ 2*R+1≤h-R := by omega

theorem scale_capacity_simple (h : Nat) (hh : 5≤h) :
    1+2+2≤h ∧ 3≤h-1 := by omega

theorem heavy_row_prime (b : Nat) (hb : 13≤b) (ho : b%2=1) :
    (b+1)/4+3≤(b-1)/2 := by omega

theorem heavy_row_repeated (b R : Nat) (hR : 3≤R)
    (hh : 5*R≤(b-1)/2+3) (ho : b%2=1) :
    (b+1)/4+R+2≤(b-1)/2 := by omega

/-- Scaled linear inequalities establishing the final CRT column capacity
    for s >= 4, with two held entries per signed row and column. -/
theorem flow_capacity_large (a s R L M H : Int)
    (hs : 4≤s) (ha : 10*s-5≤a) (hR : 3*R≤4*s)
    (hH : 2*H≤s) (hL : 32*L≤a+1+16*R+96)
    (hM : 42*M≤43*R+84) :
    2*(M+L+H)≤a-1 := by omega

theorem flow_small (u K : Nat) (hu : 4≤u) (hK : 6*u≤K+8) :
    6*u+7≤2*K := by omega

/-- Five-starter capacity in a simple-five base. -/
theorem five_capacity_prime (b : Nat) (hb : 41≤b) (ho : b%2=1) :
    6≤(((b-1)/2)+1)/2-4 := by omega

theorem five_capacity_49 : 5*((4+3)/4)+1≤(((49-1)/2)+1)/2-4 := by decide

theorem five_capacity_repeated (b r : Nat) (hb : 121≤b) (hr : 7≤r) (ho : b%2=1) :
    5*((((b/r+1)/2)+3)/4)+1≤(((b-1)/2)+1)/2-4 := by
  have hd : b/r ≤ b/7 := Nat.div_le_div_left hr (by decide)
  omega

#print axioms quarter_prime
#print axioms quarter_repeated
#print axioms zero_prime
#print axioms zero_repeated
#print axioms zero_five_prime
#print axioms zero_five_49
#print axioms zero_five_repeated
#print axioms scale_capacity_repeated
#print axioms scale_capacity_simple
#print axioms heavy_row_prime
#print axioms heavy_row_repeated
#print axioms flow_capacity_large
#print axioms flow_small
#print axioms five_capacity_prime
#print axioms five_capacity_49
#print axioms five_capacity_repeated

end CarouselFourHold34
