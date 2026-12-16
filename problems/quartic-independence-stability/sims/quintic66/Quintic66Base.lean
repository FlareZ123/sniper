import Std

namespace Quintic66

def F (n a b c d : Int) : Int :=
  let A := n*a-b
  let B := n*c-d
  B*(b*A-n*B)-d*A*A

theorem interpolate (f : Int → Int) (k l x h : Int)
    (hk : 0 ≤ k) (hl : l ≤ x) (hh : x ≤ h)
    (fl : 0 < f l) (fh : 0 < f h)
    (id : (h-l)*f x = (h-x)*f l+(x-l)*f h+k*(h-l)*(x-l)*(h-x)) :
    0 < f x := by
  by_cases e : x = l
  · simpa [e] using fl
  by_cases e' : x = h
  · simpa [e'] using fh
  have p1 : 0 < h-x := by omega
  have p2 : 0 < x-l := by omega
  have p3 : 0 < h-l := by omega
  have t1 := Int.mul_pos p1 fl
  have t2 := Int.mul_pos p2 fh
  have t3 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg hk (Int.le_of_lt p3)) (Int.le_of_lt p2)) (Int.le_of_lt p1)
  by_cases hpos : 0 < f x
  · exact hpos
  have hnon : f x ≤ 0 := by omega
  have t4 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt p3) hnon
  omega

theorem F_a (n b c d l x h : Int) (hn : 0 ≤ n) (hd : 0 ≤ d)
    (hl : l ≤ x) (hh : x ≤ h) (fl : 0 < F n l b c d) (fh : 0 < F n h b c d) :
    0 < F n x b c d := by
  apply interpolate (fun y => F n y b c d) (d*n*n) l x h (Int.mul_nonneg (Int.mul_nonneg hd hn) hn) hl hh fl fh
  unfold F
  grind

theorem F_b (n a c d l x h : Int) (hn : 0 ≤ n) (hc : 0 ≤ c)
    (hl : l ≤ x) (hh : x ≤ h) (fl : 0 < F n a l c d) (fh : 0 < F n a h c d) :
    0 < F n a x c d := by
  apply interpolate (fun y => F n a y c d) (n*c) l x h (Int.mul_nonneg hn hc) hl hh fl fh
  unfold F
  grind

theorem F_c (n a b d l x h : Int) (hn : 0 ≤ n)
    (hl : l ≤ x) (hh : x ≤ h) (fl : 0 < F n a b l d) (fh : 0 < F n a b h d) :
    0 < F n a b x d := by
  apply interpolate (fun y => F n a b y d) (n*n*n) l x h (Int.mul_nonneg (Int.mul_nonneg hn hn) hn) hl hh fl fh
  unfold F
  grind

theorem F_d (n a b c l x h : Int) (hn : 0 ≤ n)
    (hl : l ≤ x) (hh : x ≤ h) (fl : 0 < F n a b c l) (fh : 0 < F n a b c h) :
    0 < F n a b c x := by
  apply interpolate (fun y => F n a b c y) n l x h hn hl hh fl fh
  unfold F
  grind

#print axioms F_a
#print axioms F_b
#print axioms F_c
#print axioms F_d

structure Coeff where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving Repr, DecidableEq

structure Box where
  lo : Coeff
  hi : Coeff
  deriving Repr, DecidableEq

def Inside (B : Box) (p : Coeff) : Prop :=
  B.lo.a ≤ p.a ∧ p.a ≤ B.hi.a ∧
  B.lo.b ≤ p.b ∧ p.b ≤ B.hi.b ∧
  B.lo.c ≤ p.c ∧ p.c ≤ B.hi.c ∧
  B.lo.d ≤ p.d ∧ p.d ≤ B.hi.d

def T (n : Nat) : Nat := (n-5)+(n-5)^2/4

def Allowed (n : Nat) (p : Coeff) : Prop :=
  10*p.b^2 ≤ p.a^3 ∧ 80*p.c^3 ≤ p.b^4 ∧ 3125*p.d^4 ≤ p.c^5 ∧
  p.a ≤ p.b+T n ∧ p.a*(4*p.a-n*n) ≤ 3*n*p.b

def Special (n : Nat) (p : Coeff) : Prop :=
  n = 15 ∧ 41 ≤ p.a ∧ p.a ≤ 45 ∧ p.b = 10 ∧ p.c = 5 ∧ p.d = 1

def impossible (n : Nat) (B : Box) : Bool :=
  decide (B.hi.a^3 < 10*B.lo.b^2) ||
  decide (B.hi.b^4 < 80*B.lo.c^3) ||
  decide (B.hi.c^5 < 3125*B.lo.d^4) ||
  decide (B.hi.b+T n < B.lo.a) ||
  decide (3*n*B.hi.b < B.lo.a*(4*B.lo.a-n*n))

theorem impossible_sound (n : Nat) (B : Box) (p : Coeff)
    (hin : Inside B p) (hallow : Allowed n p) (hbad : impossible n B = true) : False := by
  rcases hin with ⟨al,ah,bl,bh,cl,ch,dl,dh⟩
  rcases hallow with ⟨h1,h2,h3,h4,h5⟩
  simp only [impossible, Bool.or_eq_true, decide_eq_true_eq] at hbad
  rcases hbad with ((((h|h)|h)|h)|h)
  · have l1 := Nat.mul_le_mul_left 10 (Nat.pow_le_pow_left bl 2)
    have l2 := Nat.pow_le_pow_left ah 3
    omega
  · have l1 := Nat.mul_le_mul_left 80 (Nat.pow_le_pow_left cl 3)
    have l2 := Nat.pow_le_pow_left bh 4
    omega
  · have l1 := Nat.mul_le_mul_left 3125 (Nat.pow_le_pow_left dl 4)
    have l2 := Nat.pow_le_pow_left ch 5
    omega
  · omega
  · have hsub : 4*B.lo.a-n*n ≤ 4*p.a-n*n := Nat.sub_le_sub_right (Nat.mul_le_mul_left 4 al) _
    have l1 := Nat.mul_le_mul al hsub
    have l2 := Nat.mul_le_mul_left (3*n) bh
    omega

def specialBox (n : Nat) (B : Box) : Bool :=
  decide (n = 15 ∧ 41 ≤ B.lo.a ∧ B.hi.a ≤ 45 ∧
    B.lo.b = 10 ∧ B.hi.b = 10 ∧ B.lo.c = 5 ∧ B.hi.c = 5 ∧
    B.lo.d = 1 ∧ B.hi.d = 1)

theorem special_sound (n : Nat) (B : Box) (p : Coeff) (hin : Inside B p)
    (h : specialBox n B = true) : Special n p := by
  simp only [specialBox, decide_eq_true_eq] at h
  rcases h with ⟨hn,al,ah,bl,bh,cl,ch,dl,dh⟩
  rcases hin with ⟨a1,a2,b1,b2,c1,c2,d1,d2⟩
  unfold Special
  omega

def corners (n : Nat) (B : Box) : Bool :=
  [B.lo.a,B.hi.a].all fun a =>
  [B.lo.b,B.hi.b].all fun b =>
  [B.lo.c,B.hi.c].all fun c =>
  [B.lo.d,B.hi.d].all fun d => decide (0 < F n a b c d)

theorem corners_sound (n : Nat) (B : Box) (p : Coeff) (hin : Inside B p)
    (h : corners n B = true) : 0 < F n p.a p.b p.c p.d := by
  rcases hin with ⟨al,ah,bl,bh,cl,ch,dl,dh⟩
  simp only [corners, List.all_eq_true, decide_eq_true_eq] at h
  have nn : (0 : Int) ≤ n := Int.natCast_nonneg n
  have pd (a b c : Nat) (ha : a ∈ [B.lo.a,B.hi.a]) (hb : b ∈ [B.lo.b,B.hi.b])
      (hc : c ∈ [B.lo.c,B.hi.c]) : 0 < F n a b c p.d := by
    apply F_d n a b c B.lo.d p.d B.hi.d nn (Int.ofNat_le.mpr dl) (Int.ofNat_le.mpr dh)
    · exact h a ha b hb c hc B.lo.d (by simp)
    · exact h a ha b hb c hc B.hi.d (by simp)
  have pc (a b : Nat) (ha : a ∈ [B.lo.a,B.hi.a]) (hb : b ∈ [B.lo.b,B.hi.b]) :
      0 < F n a b p.c p.d := by
    apply F_c n a b p.d B.lo.c p.c B.hi.c nn (Int.ofNat_le.mpr cl) (Int.ofNat_le.mpr ch)
    · exact pd a b B.lo.c ha hb (by simp)
    · exact pd a b B.hi.c ha hb (by simp)
  have pb (a : Nat) (ha : a ∈ [B.lo.a,B.hi.a]) : 0 < F n a p.b p.c p.d := by
    apply F_b n a p.c p.d B.lo.b p.b B.hi.b nn (Int.natCast_nonneg _) (Int.ofNat_le.mpr bl) (Int.ofNat_le.mpr bh)
    · exact pc a B.lo.b ha (by simp)
    · exact pc a B.hi.b ha (by simp)
  apply F_a n p.b p.c p.d B.lo.a p.a B.hi.a nn (Int.natCast_nonneg _) (Int.ofNat_le.mpr al) (Int.ofNat_le.mpr ah)
  · exact pb B.lo.a (by simp)
  · exact pb B.hi.a (by simp)

inductive Axis where
  | a | b | c | d
  deriving DecidableEq, Repr

def get (p : Coeff) : Axis → Nat
  | .a => p.a | .b => p.b | .c => p.c | .d => p.d

def put (p : Coeff) (v : Nat) : Axis → Coeff
  | .a => {p with a := v} | .b => {p with b := v}
  | .c => {p with c := v} | .d => {p with d := v}

def middle (B : Box) (x : Axis) := (get B.lo x + get B.hi x)/2

def left (B : Box) (x : Axis) : Box := ⟨B.lo,put B.hi (middle B x) x⟩
def right (B : Box) (x : Axis) : Box := ⟨put B.lo (middle B x+1) x,B.hi⟩

theorem split_sound (B : Box) (p : Coeff) (x : Axis) (hin : Inside B p) :
    Inside (left B x) p ∨ Inside (right B x) p := by
  cases x <;> simp only [left,right,middle,get,put,Inside] at hin ⊢ <;> omega

-- Choose largest relative interval width, comparing fractions exactly.
def wider (B : Box) (x y : Axis) : Axis :=
  if (get B.hi x-get B.lo x)*(get B.lo y+1) ≥ (get B.hi y-get B.lo y)*(get B.lo x+1)
  then x else y

def chooseAxis (B : Box) : Axis := wider B (wider B (wider B .a .b) .c) .d

def leaf (n : Nat) (B : Box) : Bool := impossible n B || specialBox n B || corners n B

def check (n : Nat) : Nat → Box → Bool
  | 0, B => leaf n B
  | k+1, B => if leaf n B then true else
      check n k (left B (chooseAxis B)) && check n k (right B (chooseAxis B))

theorem leaf_sound (n : Nat) (B : Box) (p : Coeff) (hin : Inside B p)
    (hallow : Allowed n p) (h : leaf n B = true) : 0 < F n p.a p.b p.c p.d ∨ Special n p := by
  simp only [leaf, Bool.or_eq_true] at h
  rcases h with (h|h)|h
  · exact False.elim (impossible_sound n B p hin hallow h)
  · exact Or.inr (special_sound n B p hin h)
  · exact Or.inl (corners_sound n B p hin h)

theorem check_sound (n k : Nat) (B : Box) (p : Coeff) (hin : Inside B p)
    (hallow : Allowed n p) (h : check n k B = true) : 0 < F n p.a p.b p.c p.d ∨ Special n p := by
  induction k generalizing B with
  | zero => exact leaf_sound n B p hin hallow h
  | succ k ih =>
    by_cases hleaf : leaf n B = true
    · exact leaf_sound n B p hin hallow hleaf
    · simp [check, hleaf, Bool.and_eq_true] at h
      rcases split_sound B p (chooseAxis B) hin with hleft|hright
      · exact ih (left B (chooseAxis B)) hleft h.1
      · exact ih (right B (chooseAxis B)) hright h.2

def root (n : Nat) : Box :=
  ⟨⟨if n ≤ 15 then 10 else max 10 (n*(n-1)/2-60),10,5,1⟩,
   ⟨2*n^2/5,2*n^3/25,n^4/125,n^5/3125⟩⟩

end Quintic66
