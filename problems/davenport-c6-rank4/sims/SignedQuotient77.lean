import Std

namespace SignedQuotient77

-- All natural-number arithmetic in the quotient reduction. The original
-- pair sequence has 4p-7 ordinary pairs and 6 marked bridge pairs.
theorem ordinary_exceeds_rank_three (p : Nat) (hp : 5 ≤ p) :
    3 * (p - 1) < 4*p - 7 := by omega

theorem loss_bound (p e t q : Nat) (ht : t ≤ e) (hq : 0 < q)
    (hq' : q ≤ t) (hshort : q = 1 → t ≤ p) (he : e ≤ p+1) :
    t-q ≤ p-1 := by
  by_cases h : q = 1
  · have := hshort h
    omega
  · omega

theorem quotient_dimension (p e loss k d : Nat) (hp : 5 ≤ p)
    (hle : loss ≤ e) (hlp : loss ≤ p-1)
    (hk : k = 3+e-loss) (hd : d = p+1-loss) :
    2 ≤ d ∧ (k ≥ d+4 → e ≥ p+2) := by omega

theorem quotient_free_bits (p e loss k d : Nat) (hp : 5 ≤ p)
    (hle : loss ≤ e) (hlp : loss ≤ p-1)
    (hk : k = 3+e-loss) (hd : d = p+1-loss) (hkd : d+4 ≤ k) :
    k-(d-1)-1 = e-p+2 := by omega

theorem quotient_equality_large_prime (p e t q k d : Nat)
    (_hp : 11 ≤ p) (he : e = p+2) (ht : t ≤ e)
    (hq : 0 < q) (hqt : q ≤ t) (hshort : q = 1 → t ≤ p)
    (hk : k = 3+e-(t-q)) (hd : d = p+1-(t-q))
    (hbig : 2 ≤ d → d+5 ≤ k) :
    t=e ∧ q=2 ∧ t-q=p := by
  by_cases h : q = 1
  · have := hshort h
    have hb : 2 ≤ d := by omega
    have := hbig hb
    omega
  · by_cases h' : 2 ≤ d
    · have := hbig h'
      omega
    · omega

theorem full_rank_four (e k : Nat) (hk : k=e+1) (h : 5 ≤ k) : 4 ≤ e := by omega

theorem full_rank_four_large_prime (e k : Nat) (hk : k=e+1) (h : 6 ≤ k) : 5 ≤ e := by omega

-- General quotient codimension s=4-r. Write cap=s*(p-1).
-- h saved marked-group slots are optional. If d>=2, fix d-1
-- information coordinates and use the signed-cube theorem.
theorem general_quotient_low_loss (cap s e h loss k d b : Nat)
    (hcap : s ≤ cap) (hle : loss ≤ e) (hlo : loss ≤ cap)
    (hkh : h ≤ 2+s+e-loss)
    (hk : k = 2+s+e-loss-h) (hd : d=cap+2-loss)
    (hb : b+1 ≤ k-(d-1)) : e ≥ h+(cap-s)+b := by omega

theorem general_quotient_high_loss (cap e t q : Nat)
    (ht : t ≤ e) (hq : 0 < q) (hqt : q ≤ t)
    (hblock : q=1 → t ≤ cap+1) (hloss : cap+1 ≤ t-q) :
    cap+3 ≤ e := by
  by_cases h : q=1
  · have := hblock h
    omega
  · omega

theorem general_quotient_high_loss_equality (cap e t q : Nat)
    (he : e=cap+3) (ht : t≤e) (hq : 0<q) (hqt : q≤t)
    (hblock : q=1 → t≤cap+1) (hloss : cap+1≤t-q) :
    t=e ∧ q=2 ∧ t-q=cap+1 := by
  by_cases h : q=1
  · have := hblock h
    omega
  · omega

-- The six-mark deletion obstruction. Let a be the sum of singleton
-- signed state totals on any four of the marks, b the sum of triple
-- totals. Two disjoint two-mark equations give 2+a=0, four triple
-- equations give 4+3a+b=0, and the four-mark equation 1+a+b=0.
-- Their integral linear combination is exactly 1.
theorem six_mark_obstruction (p a b : Int) (hp : 1<p)
    (hpair : p ∣ 2+a) (htriple : p ∣ 4+3*a+b)
    (hfour : p ∣ 1+a+b) : False := by
  have h : p ∣ 2*(2+a)-(4+3*a+b)+(1+a+b) :=
    Int.dvd_add (Int.dvd_sub (Int.dvd_mul_of_dvd_right hpair) htriple) hfour
  have he : 2*(2+a)-(4+3*a+b)+(1+a+b)=1 := by omega
  rw [he] at h
  have hh := Int.eq_one_of_dvd_one (by omega : 0≤p) h
  omega

theorem six_mark_outside_count (cap t q d : Nat) (hq : 0<q)
    (hqt : q≤t) (hd : d=cap+2-(t-q)) (h : d≤3) : cap≤t := by omega

-- Signed five-cube, zero integer first moments: subtract one third of
-- each coordinate moment. The exact nonempty-cube absolute weight sum
-- is 27/3, hence |W|≤9.
def bits (n width : Nat) : Nat := (List.range width).countP (fun i => n.testBit i)

theorem cube_five_weight :
    ((List.range 31).map (fun i =>
      let w := bits (i+1) 5
      if w ≤ 3 then 3-w else w-3)).sum = 27 := by decide

theorem zero_integer_moments_11 (w : Int) (lo : -9 ≤ w) (hi : w ≤ 9)
    (even : w % 2 = 0) (res : (w+1) % 11 = 0) : False := by omega

theorem zero_integer_moments_13 (w : Int) (lo : -9 ≤ w) (hi : w ≤ 9)
    (even : w % 2 = 0) (res : (w+1) % 13 = 0) : False := by omega

-- Inside family has t≥p points, and its signed moment has absolute p.
-- This is exactly the possible cardinalities because t≤16.
theorem inside_cardinality_11 (n : Nat) (h1 : 11 ≤ n) (h2 : n ≤ 16)
    (h3 : n%2=1) : n=11 ∨ n=13 ∨ n=15 := by omega

theorem inside_cardinality_13 (n : Nat) (h1 : 13 ≤ n) (h2 : n ≤ 16)
    (h3 : n%2=1) : n=13 ∨ n=15 := by omega

-- The t=11 case. All eleven inside points have one common sign.
-- An extreme incidence (3 or 8) leaves a complete 3-cube on one face;
-- every admissible outside set then contains the coordinate. Its
-- signed incidence is therefore the outside total -1.
theorem t11_positive_coordinate (c o : Int) (hc1 : 3 ≤ c) (hc2 : c ≤ 8)
    (ho1 : -4 ≤ o) (ho2 : o ≤ 3) (edge : c=3 ∨ c=8 → o = -1)
    (hm : (c+o)%11=0) : c ≤ 4 ∧ o = -c := by
  by_cases h : c=8
  · have := edge (Or.inr h)
    omega
  · omega

theorem t11_negative_coordinate (c o : Int) (hc1 : 3 ≤ c) (hc2 : c ≤ 8)
    (ho1 : -4 ≤ o) (ho2 : o ≤ 3) (edge : c=3 ∨ c=8 → o = -1)
    (hm : (-c+o)%11=0) : c=7 ∧ o = -4 := by
  by_cases h : c=3
  · have := edge (Or.inl h)
    omega
  · by_cases h' : c=8
    · have := edge (Or.inr h')
      omega
    · omega

theorem t11_positive_sum (c0 c1 c2 c3 o0 o1 o2 o3 : Int)
    (h0 : c0≤4 ∧ o0 = -c0) (h1 : c1≤4 ∧ o1 = -c1)
    (h2 : c2≤4 ∧ o2 = -c2) (h3 : c3≤4 ∧ o3 = -c3)
    (hs : 16 ≤ c0+c1+c2+c3) :
    o0 = -4 ∧ o1 = -4 ∧ o2 = -4 ∧ o3 = -4 := by omega

-- The t=13 case at p=11 (one minority inside sign).
-- For either majority sign the absolute signed incidence lies in [3,8].
-- At most five outside sets occur, and their total is -1, so o∈[-3,2].
theorem t13_positive_coordinate (c o : Int) (hc1 : 3≤c) (hc2 : c≤8)
    (ho1 : -3≤o) (ho2 : o≤2) (hm : (c+o)%11=0) : o = -3 := by omega

theorem t13_negative_coordinate (c o : Int) (hc1 : 3≤c) (hc2 : c≤8)
    (ho1 : -3≤o) (ho2 : o≤2) (hm : (-c+o)%11=0) : o = -3 := by omega

-- At p=13, t=13 has a single inside sign, incidence 5..8.
theorem t13_p13 (c o : Int) (hc1 : 5≤c) (hc2 : c≤8)
    (ho1 : -3≤o) (ho2 : o≤2) :
    (c+o)%13 ≠ 0 ∧ (-c+o)%13 ≠ 0 := by omega

-- At t=15 only the full outside set can occur, of sign -1.
theorem t15_p11 (c : Int) (hc1 : 3≤c) (hc2 : c≤8) :
    (c-1)%11 ≠ 0 ∧ (-c-1)%11 ≠ 0 := by omega

theorem t15_p13 (c : Int) (hc1 : 5≤c) (hc2 : c≤8) :
    (c-1)%13 ≠ 0 ∧ (-c-1)%13 ≠ 0 := by omega

-- Finite kernel-checkable corroboration of the omitted-set graph lemma.
-- I is a 16-bit mask for the eleven inside points of a four-cube.
def allowed (I B : Nat) : Bool :=
  (List.range 16).all fun x =>
    !(x &&& B == 0 && I.testBit x && I.testBit (x ||| B))

def allowedPairs (I : Nat) : Nat :=
  [3,5,6,9,10,12].countP (fun B => allowed I B)

-- Enumerate the five omitted points, rather than all 2^16 masks.
def omittedMasks : List Nat :=
  (List.range 16).flatMap fun a =>
    (List.range' (a+1) (15-a)).flatMap fun b =>
      (List.range' (b+1) (15-b)).flatMap fun c =>
        (List.range' (c+1) (15-c)).flatMap fun d =>
          (List.range' (d+1) (15-d)).map fun e =>
            2^a+2^b+2^c+2^d+2^e

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allowed_pair_bound :
    omittedMasks.all (fun om => allowedPairs (65535-om) ≤ 3) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem omitted_masks_count : omittedMasks.length = 4368 := by decide

-- Elementary t=11 minimum incidence: the eleven lowest weights of
-- the four-cube are 0, four ones, six twos.
theorem minimum_eleven_incidence :
    ((List.range 16).countP (fun x => bits x 4 = 0)) = 1 ∧
    ((List.range 16).countP (fun x => bits x 4 = 1)) = 4 ∧
    ((List.range 16).countP (fun x => bits x 4 = 2)) = 6 := by decide

#print axioms ordinary_exceeds_rank_three
#print axioms loss_bound
#print axioms quotient_dimension
#print axioms quotient_free_bits
#print axioms quotient_equality_large_prime
#print axioms full_rank_four
#print axioms full_rank_four_large_prime
#print axioms general_quotient_low_loss
#print axioms general_quotient_high_loss
#print axioms general_quotient_high_loss_equality
#print axioms six_mark_obstruction
#print axioms six_mark_outside_count
#print axioms cube_five_weight
#print axioms zero_integer_moments_11
#print axioms zero_integer_moments_13
#print axioms inside_cardinality_11
#print axioms inside_cardinality_13
#print axioms t11_positive_coordinate
#print axioms t11_negative_coordinate
#print axioms t11_positive_sum
#print axioms t13_positive_coordinate
#print axioms t13_negative_coordinate
#print axioms t13_p13
#print axioms t15_p11
#print axioms t15_p13
#print axioms allowed_pair_bound
#print axioms omitted_masks_count
#print axioms minimum_eleven_incidence

end SignedQuotient77
