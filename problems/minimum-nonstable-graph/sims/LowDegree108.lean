import Std
set_option warningAsError true
namespace LowDegree108

-- All numbers are mathematical integers; no machine arithmetic.
theorem moment_relax (A B N p c q P C : Int)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hn : 0 ≤ N)
    (hp : 0 ≤ p) (hP : p ≤ P) (hq : 0 ≤ q)
    (hC : 0 ≤ C) (hc : C ≤ c)
    (h : A*c*c ≤ p*(B*q+N*c)) :
    A*C*C ≤ P*(B*q+N*C) := by
  have hP0 : 0 ≤ P := by omega
  have hc0 : 0 ≤ c := by omega
  have hbq := Int.mul_nonneg hb hq
  have hnc := Int.mul_nonneg hn hc0
  have hnc' := Int.mul_nonneg hn hC
  have hrel := Int.mul_le_mul_of_nonneg_right hP (show 0 ≤ B*q+N*c by omega)
  have h1 : A*c*c ≤ P*(B*q+N*c) := by omega
  by_cases hsmall : A*C ≤ N*P
  · have hh := Int.mul_le_mul_of_nonneg_right hsmall hC
    have hpp := Int.mul_nonneg hP0 hbq
    have ht : N*P*C = P*(N*C) := by ac_rfl
    rw [Int.mul_add]
    omega
  · have hnA := Int.mul_nonneg ha hc0
    have hmul := Int.mul_nonneg (show 0 ≤ c-C by omega)
      (show 0 ≤ A*c + A*C - N*P by omega)
    have heq : (c-C)*(A*c + A*C - N*P) =
        A*c*c - A*C*C - P*(N*c) + P*(N*C) := by
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_add]
      have e1 : c*(A*c) = A*c*c := by ac_rfl
      have e2 : c*(A*C) = C*(A*c) := by ac_rfl
      have e3 : C*(A*C) = A*C*C := by ac_rfl
      have e4 : c*(N*P) = P*(N*c) := by ac_rfl
      have e5 : C*(N*P) = P*(N*C) := by ac_rfl
      omega
    rw [heq] at hmul
    simp only [Int.mul_add] at h1 ⊢
    omega

theorem moment_lower {A B N p c q P C L : Int}
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hn : 0 ≤ N)
    (hp : 0 ≤ p) (hP : p ≤ P) (hq : 0 ≤ q)
    (hC : 0 ≤ C) (hc : C ≤ c)
    (h : A*c*c ≤ p*(B*q+N*c))
    (cert : P*(B*(L-1)+N*C) < A*C*C) : L ≤ q := by
  have hrel := moment_relax A B N p c q P C ha hb hn hp hP hq hC hc h
  apply Int.le_of_not_gt
  intro hnq
  have hq' : q ≤ L-1 := by omega
  have hbq := Int.mul_le_mul_of_nonneg_left hq' hb
  have hterm : B*q+N*C ≤ B*(L-1)+N*C := by omega
  have hh := Int.mul_le_mul_of_nonneg_left hterm (show 0 ≤ P by omega)
  omega

theorem moment_upper {A B N p c q P Q U : Int}
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hn : 0 ≤ N)
    (hp : 0 ≤ p) (hP : p ≤ P) (hq : 0 ≤ q)
    (hQ : q ≤ Q) (hU : 0 ≤ U+1)
    (h : A*c*c ≤ p*(B*q+N*c))
    (cert : P*(B*Q+N*(U+1)) < A*(U+1)*(U+1)) : c ≤ U := by
  apply Int.le_of_not_gt
  intro hnc
  have hc : U+1 ≤ c := by omega
  have hrel := moment_relax A B N p c q P (U+1) ha hb hn hp hP hq hU hc h
  have hbq := Int.mul_le_mul_of_nonneg_left hQ hb
  have hterm : B*q+N*(U+1) ≤ B*Q+N*(U+1) := by omega
  have hh := Int.mul_le_mul_of_nonneg_left hterm (show 0 ≤ P by omega)
  omega

theorem pow_mono_nonneg {a b : Int} (ha : 0 ≤ a) (hab : a ≤ b) (k : Nat) : a^k ≤ b^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ, Int.pow_succ]
    exact Int.mul_le_mul ih hab ha (Int.pow_nonneg (Int.le_trans ha hab))

theorem power_upper {A B x y H U : Int} {k l : Nat}
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hx : 0 ≤ x) (hH : x ≤ H)
    (hU : 0 ≤ U+1)
    (h : A*y^k ≤ B*x^l)
    (cert : B*H^l < A*(U+1)^k) : y ≤ U := by
  apply Int.le_of_not_gt
  intro hny
  have h1 := Int.mul_le_mul_of_nonneg_left (pow_mono_nonneg hU (show U+1 ≤ y by omega) k) ha
  have h2 := Int.mul_le_mul_of_nonneg_left (pow_mono_nonneg hx hH l) hb
  omega

theorem power_lower {A B x y L C : Int} {k l : Nat}
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hx : 0 ≤ x) (hC : 0 ≤ C) (hy : C ≤ y)
    (h : A*y^k ≤ B*x^l)
    (cert : B*(L-1)^l < A*C^k) : L ≤ x := by
  apply Int.le_of_not_gt
  intro hnx
  have h1 := Int.mul_le_mul_of_nonneg_left (pow_mono_nonneg hC hy k) ha
  have h2 := Int.mul_le_mul_of_nonneg_left (pow_mono_nonneg hx (show x ≤ L-1 by omega) l) hb
  omega


-- A box records every integer coefficient interval, with c_0=1,c_1=n.
-- d=0 for quartics; r=4 or r=5.
structure Box where
  n : Int
  r : Nat
  aLo : Int
  aHi : Int
  bLo : Int
  bHi : Int
  cLo : Int
  cHi : Int
  dLo : Int
  dHi : Int
  deriving DecidableEq, Repr

def Contains (B : Box) (n : Int) (r : Nat) (a b c d : Int) : Prop :=
  B.n = n ∧ B.r = r ∧ B.aLo ≤ a ∧ a ≤ B.aHi ∧
  B.bLo ≤ b ∧ b ≤ B.bHi ∧ B.cLo ≤ c ∧ c ≤ B.cHi ∧
  B.dLo ≤ d ∧ d ≤ B.dHi

-- Exact Routh signs for descending degree four and five polynomials.
-- For degree five, S4's numerator is tested before division by positive c.
def Routh4 (n a b c : Int) : Bool :=
  let u := b*a-c*n
  decide (0 < n ∧ 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < u ∧ 0 < u*n-b*b)

def Routh5 (n a b c d : Int) : Bool :=
  let u := c*b-d*a
  let v := c*n-d
  let w := u*a-c*v
  decide (0 < n ∧ 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧
    0 < u ∧ 0 < w ∧ 0 < w*v-u*u)

-- Four Kharitonov corners: independent even/odd endpoint choices.
-- Real part at iy is 1-a*y^2+c*y^4; imaginary is n*y-b*y^3+d*y^5.
def cornerOK (B : Box) (even odd : Bool) : Bool :=
  let a := if even then B.aLo else B.aHi
  let c := if even then B.cHi else B.cLo
  let b := if odd then B.bLo else B.bHi
  let d := if odd then B.dHi else B.dLo
  if B.r = 4 then Routh4 B.n a b c else Routh5 B.n a b c d

def CornersOK (B : Box) : Bool :=
  [false, true].all fun even => [false, true].all fun odd => cornerOK B even odd

def B0 : Box := ⟨13, 4, 58, 63, 94, 136, 6, 110, 0, 0⟩
def B1 : Box := ⟨13, 5, 58, 59, 94, 103, 16, 35, 1, 11⟩
def B2 : Box := ⟨13, 5, 58, 60, 94, 113, 36, 58, 1, 21⟩
def B3 : Box := ⟨13, 5, 58, 63, 94, 136, 59, 110, 1, 47⟩
def B4 : Box := ⟨13, 5, 58, 66, 103, 169, 111, 216, 1, 110⟩
def B5 : Box := ⟨14, 4, 71, 73, 149, 169, 82, 147, 0, 0⟩
def B6 : Box := ⟨14, 5, 71, 74, 149, 180, 77, 181, 1, 88⟩
def B7 : Box := ⟨14, 5, 71, 78, 149, 217, 182, 302, 1, 168⟩
def B8 : Box := ⟨15, 5, 85, 90, 218, 270, 186, 405, 1, 243⟩
def B9 : Box := ⟨16, 5, 100, 102, 300, 325, 393, 518, 88, 330⟩

def boxes : List Box := [B0, B1, B2, B3, B4, B5, B6, B7, B8, B9]

-- Kernel reduction (decide, not native_decide) checks every exact corner.
theorem all_corners : boxes.all CornersOK = true := by decide

theorem box_corner_pass {B : Box} (h : B ∈ boxes) : CornersOK B = true :=
  List.all_eq_true.mp all_corners B h

theorem cover0 (a b c d : Int)
    (ha : 58 ≤ a ∧ a ≤ 63)
    (hb : 4 ≤ b ∧ b ≤ 137)
    (hc : 1 ≤ c ∧ c ≤ 111)
    (hm2 : 4*a*a ≤ 13*(3*b+13*a))
    (hp2 : 216*b^2 ≤ 16*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+13*b))
    (hp3 : 256*c^3 ≤ 1*b^4)
    (hd : d=0)
    : Contains B0 13 4 a b c d := by
  have h0 : 94 ≤ b := moment_lower (A:=4) (B:=3) (N:=13) (P:=13) (C:=58) (L:=94) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 136 := power_upper (A:=216) (B:=16) (H:=63) (U:=136) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : 6 ≤ c := moment_lower (A:=9) (B:=8) (N:=13) (P:=63) (C:=94) (L:=6) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h3 : c ≤ 110 := power_upper (A:=256) (B:=1) (H:=136) (U:=110) (k:=3) (l:=4) (by decide) (by decide) (by omega) (by omega) (by decide) hp3 (by decide)
  simp [Contains, B0]
  omega

theorem cover1 (a b c d : Int)
    (ha : 58 ≤ a ∧ a ≤ 66)
    (hb : 10 ≤ b ∧ b ≤ 175)
    (hc : 5 ≤ c ∧ c ≤ 35)
    (hd : 1 ≤ d ∧ d ≤ 118)
    (hm2 : 4*a*a ≤ 13*(3*b+13*a))
    (hp2 : 1000*b^2 ≤ 100*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+13*b))
    (_hp3 : 10000*c^3 ≤ 125*b^4)
    (_hm4 : 16*c*c ≤ b*(15*d+13*c))
    (hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B1 13 5 a b c d := by
  have h0 : 94 ≤ b := moment_lower (A:=4) (B:=3) (N:=13) (P:=13) (C:=58) (L:=94) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 169 := power_upper (A:=1000) (B:=100) (H:=66) (U:=169) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : b ≤ 113 := moment_upper (A:=9) (B:=8) (N:=13) (P:=66) (Q:=35) (U:=113) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  have h3 : d ≤ 11 := power_upper (A:=3125) (B:=1) (H:=35) (U:=11) (k:=4) (l:=5) (by decide) (by decide) (by omega) (by omega) (by decide) hp4 (by decide)
  have h4 : a ≤ 60 := moment_upper (A:=4) (B:=3) (N:=13) (P:=13) (Q:=113) (U:=60) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm2 (by decide)
  have h5 : 13 ≤ c := moment_lower (A:=9) (B:=8) (N:=13) (P:=60) (C:=94) (L:=13) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h6 : b ≤ 104 := moment_upper (A:=9) (B:=8) (N:=13) (P:=60) (Q:=35) (U:=104) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  have h7 : a ≤ 59 := moment_upper (A:=4) (B:=3) (N:=13) (P:=13) (Q:=104) (U:=59) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm2 (by decide)
  have h8 : 16 ≤ c := moment_lower (A:=9) (B:=8) (N:=13) (P:=59) (C:=94) (L:=16) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h9 : b ≤ 103 := moment_upper (A:=9) (B:=8) (N:=13) (P:=59) (Q:=35) (U:=103) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  simp [Contains, B1]
  omega

theorem cover2 (a b c d : Int)
    (ha : 58 ≤ a ∧ a ≤ 66)
    (hb : 10 ≤ b ∧ b ≤ 175)
    (hc : 36 ≤ c ∧ c ≤ 58)
    (hd : 1 ≤ d ∧ d ≤ 118)
    (hm2 : 4*a*a ≤ 13*(3*b+13*a))
    (hp2 : 1000*b^2 ≤ 100*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+13*b))
    (_hp3 : 10000*c^3 ≤ 125*b^4)
    (_hm4 : 16*c*c ≤ b*(15*d+13*c))
    (hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B2 13 5 a b c d := by
  have h0 : 94 ≤ b := moment_lower (A:=4) (B:=3) (N:=13) (P:=13) (C:=58) (L:=94) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 169 := power_upper (A:=1000) (B:=100) (H:=66) (U:=169) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : b ≤ 122 := moment_upper (A:=9) (B:=8) (N:=13) (P:=66) (Q:=58) (U:=122) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  have h3 : d ≤ 21 := power_upper (A:=3125) (B:=1) (H:=58) (U:=21) (k:=4) (l:=5) (by decide) (by decide) (by omega) (by omega) (by decide) hp4 (by decide)
  have h4 : a ≤ 61 := moment_upper (A:=4) (B:=3) (N:=13) (P:=13) (Q:=122) (U:=61) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm2 (by decide)
  have h5 : b ≤ 115 := moment_upper (A:=9) (B:=8) (N:=13) (P:=61) (Q:=58) (U:=115) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  have h6 : a ≤ 60 := moment_upper (A:=4) (B:=3) (N:=13) (P:=13) (Q:=115) (U:=60) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm2 (by decide)
  have h7 : b ≤ 113 := moment_upper (A:=9) (B:=8) (N:=13) (P:=60) (Q:=58) (U:=113) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  simp [Contains, B2]
  omega

theorem cover3 (a b c d : Int)
    (ha : 58 ≤ a ∧ a ≤ 66)
    (hb : 10 ≤ b ∧ b ≤ 175)
    (hc : 59 ≤ c ∧ c ≤ 110)
    (hd : 1 ≤ d ∧ d ≤ 118)
    (hm2 : 4*a*a ≤ 13*(3*b+13*a))
    (hp2 : 1000*b^2 ≤ 100*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+13*b))
    (_hp3 : 10000*c^3 ≤ 125*b^4)
    (_hm4 : 16*c*c ≤ b*(15*d+13*c))
    (hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B3 13 5 a b c d := by
  have h0 : 94 ≤ b := moment_lower (A:=4) (B:=3) (N:=13) (P:=13) (C:=58) (L:=94) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 169 := power_upper (A:=1000) (B:=100) (H:=66) (U:=169) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : b ≤ 141 := moment_upper (A:=9) (B:=8) (N:=13) (P:=66) (Q:=110) (U:=141) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  have h3 : d ≤ 47 := power_upper (A:=3125) (B:=1) (H:=110) (U:=47) (k:=4) (l:=5) (by decide) (by decide) (by omega) (by omega) (by decide) hp4 (by decide)
  have h4 : a ≤ 63 := moment_upper (A:=4) (B:=3) (N:=13) (P:=13) (Q:=141) (U:=63) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm2 (by decide)
  have h5 : b ≤ 136 := moment_upper (A:=9) (B:=8) (N:=13) (P:=63) (Q:=110) (U:=136) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  simp [Contains, B3]
  omega

theorem cover4 (a b c d : Int)
    (ha : 58 ≤ a ∧ a ≤ 66)
    (hb : 10 ≤ b ∧ b ≤ 175)
    (hc : 111 ≤ c ∧ c ≤ 228)
    (hd : 1 ≤ d ∧ d ≤ 118)
    (hm2 : 4*a*a ≤ 13*(3*b+13*a))
    (hp2 : 1000*b^2 ≤ 100*a^3)
    (_hm3 : 9*b*b ≤ a*(8*c+13*b))
    (hp3 : 10000*c^3 ≤ 125*b^4)
    (_hm4 : 16*c*c ≤ b*(15*d+13*c))
    (hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B4 13 5 a b c d := by
  have h0 : 94 ≤ b := moment_lower (A:=4) (B:=3) (N:=13) (P:=13) (C:=58) (L:=94) (p:=13) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 169 := power_upper (A:=1000) (B:=100) (H:=66) (U:=169) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : c ≤ 216 := power_upper (A:=10000) (B:=125) (H:=169) (U:=216) (k:=3) (l:=4) (by decide) (by decide) (by omega) (by omega) (by decide) hp3 (by decide)
  have h3 : 103 ≤ b := power_lower (A:=10000) (B:=125) (L:=103) (C:=111) (k:=3) (l:=4) (by decide) (by decide) (by omega) (by decide) (by omega) hp3 (by decide)
  have h4 : d ≤ 110 := power_upper (A:=3125) (B:=1) (H:=216) (U:=110) (k:=4) (l:=5) (by decide) (by decide) (by omega) (by omega) (by decide) hp4 (by decide)
  simp [Contains, B4]
  omega

theorem cover5 (a b c d : Int)
    (ha : 71 ≤ a ∧ a ≤ 73)
    (hb : 4 ≤ b ∧ b ≤ 171)
    (hc : 1 ≤ c ∧ c ≤ 150)
    (hm2 : 4*a*a ≤ 14*(3*b+14*a))
    (hp2 : 216*b^2 ≤ 16*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+14*b))
    (hp3 : 256*c^3 ≤ 1*b^4)
    (hd : d=0)
    : Contains B5 14 4 a b c d := by
  have h0 : 149 ≤ b := moment_lower (A:=4) (B:=3) (N:=14) (P:=14) (C:=71) (L:=149) (p:=14) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 169 := power_upper (A:=216) (B:=16) (H:=73) (U:=169) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : 82 ≤ c := moment_lower (A:=9) (B:=8) (N:=14) (P:=73) (C:=149) (L:=82) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h3 : c ≤ 147 := power_upper (A:=256) (B:=1) (H:=169) (U:=147) (k:=3) (l:=4) (by decide) (by decide) (by omega) (by omega) (by decide) hp3 (by decide)
  simp [Contains, B5]
  omega

theorem cover6 (a b c d : Int)
    (ha : 71 ≤ a ∧ a ≤ 78)
    (hb : 10 ≤ b ∧ b ≤ 219)
    (hc : 5 ≤ c ∧ c ≤ 181)
    (hd : 1 ≤ d ∧ d ≤ 172)
    (hm2 : 4*a*a ≤ 14*(3*b+14*a))
    (hp2 : 1000*b^2 ≤ 100*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+14*b))
    (_hp3 : 10000*c^3 ≤ 125*b^4)
    (_hm4 : 16*c*c ≤ b*(15*d+14*c))
    (hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B6 14 5 a b c d := by
  have h0 : 149 ≤ b := moment_lower (A:=4) (B:=3) (N:=14) (P:=14) (C:=71) (L:=149) (p:=14) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 217 := power_upper (A:=1000) (B:=100) (H:=78) (U:=217) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : 60 ≤ c := moment_lower (A:=9) (B:=8) (N:=14) (P:=78) (C:=149) (L:=60) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h3 : b ≤ 188 := moment_upper (A:=9) (B:=8) (N:=14) (P:=78) (Q:=181) (U:=188) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  have h4 : d ≤ 88 := power_upper (A:=3125) (B:=1) (H:=181) (U:=88) (k:=4) (l:=5) (by decide) (by decide) (by omega) (by omega) (by decide) hp4 (by decide)
  have h5 : a ≤ 75 := moment_upper (A:=4) (B:=3) (N:=14) (P:=14) (Q:=188) (U:=75) (p:=14) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm2 (by decide)
  have h6 : 73 ≤ c := moment_lower (A:=9) (B:=8) (N:=14) (P:=75) (C:=149) (L:=73) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h7 : b ≤ 182 := moment_upper (A:=9) (B:=8) (N:=14) (P:=75) (Q:=181) (U:=182) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  have h8 : a ≤ 74 := moment_upper (A:=4) (B:=3) (N:=14) (P:=14) (Q:=182) (U:=74) (p:=14) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm2 (by decide)
  have h9 : 77 ≤ c := moment_lower (A:=9) (B:=8) (N:=14) (P:=74) (C:=149) (L:=77) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h10 : b ≤ 180 := moment_upper (A:=9) (B:=8) (N:=14) (P:=74) (Q:=181) (U:=180) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by omega) (by decide) hm3 (by decide)
  simp [Contains, B6]
  omega

theorem cover7 (a b c d : Int)
    (ha : 71 ≤ a ∧ a ≤ 78)
    (hb : 10 ≤ b ∧ b ≤ 219)
    (hc : 182 ≤ c ∧ c ≤ 307)
    (hd : 1 ≤ d ∧ d ≤ 172)
    (hm2 : 4*a*a ≤ 14*(3*b+14*a))
    (hp2 : 1000*b^2 ≤ 100*a^3)
    (_hm3 : 9*b*b ≤ a*(8*c+14*b))
    (hp3 : 10000*c^3 ≤ 125*b^4)
    (_hm4 : 16*c*c ≤ b*(15*d+14*c))
    (hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B7 14 5 a b c d := by
  have h0 : 149 ≤ b := moment_lower (A:=4) (B:=3) (N:=14) (P:=14) (C:=71) (L:=149) (p:=14) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 217 := power_upper (A:=1000) (B:=100) (H:=78) (U:=217) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : c ≤ 302 := power_upper (A:=10000) (B:=125) (H:=217) (U:=302) (k:=3) (l:=4) (by decide) (by decide) (by omega) (by omega) (by decide) hp3 (by decide)
  have h3 : d ≤ 168 := power_upper (A:=3125) (B:=1) (H:=302) (U:=168) (k:=4) (l:=5) (by decide) (by decide) (by omega) (by omega) (by decide) hp4 (by decide)
  simp [Contains, B7]
  omega

theorem cover8 (a b c d : Int)
    (ha : 85 ≤ a ∧ a ≤ 90)
    (hb : 10 ≤ b ∧ b ≤ 270)
    (hc : 5 ≤ c ∧ c ≤ 405)
    (hd : 1 ≤ d ∧ d ≤ 243)
    (hm2 : 4*a*a ≤ 15*(3*b+15*a))
    (_hp2 : 1000*b^2 ≤ 100*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+15*b))
    (_hp3 : 10000*c^3 ≤ 125*b^4)
    (_hm4 : 16*c*c ≤ b*(15*d+15*c))
    (_hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B8 15 5 a b c d := by
  have h0 : 218 ≤ b := moment_lower (A:=4) (B:=3) (N:=15) (P:=15) (C:=85) (L:=218) (p:=15) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : 186 ≤ c := moment_lower (A:=9) (B:=8) (N:=15) (P:=90) (C:=218) (L:=186) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  simp [Contains, B8]
  omega

theorem cover9 (a b c d : Int)
    (ha : 100 ≤ a ∧ a ≤ 102)
    (hb : 10 ≤ b ∧ b ≤ 327)
    (hc : 5 ≤ c ∧ c ≤ 524)
    (hd : 1 ≤ d ∧ d ≤ 335)
    (hm2 : 4*a*a ≤ 16*(3*b+16*a))
    (hp2 : 1000*b^2 ≤ 100*a^3)
    (hm3 : 9*b*b ≤ a*(8*c+16*b))
    (hp3 : 10000*c^3 ≤ 125*b^4)
    (hm4 : 16*c*c ≤ b*(15*d+16*c))
    (hp4 : 3125*d^4 ≤ 1*c^5)
    : Contains B9 16 5 a b c d := by
  have h0 : 300 ≤ b := moment_lower (A:=4) (B:=3) (N:=16) (P:=16) (C:=100) (L:=300) (p:=16) (c:=a) (q:=b) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm2 (by decide)
  have h1 : b ≤ 325 := power_upper (A:=1000) (B:=100) (H:=102) (U:=325) (k:=2) (l:=3) (by decide) (by decide) (by omega) (by omega) (by decide) hp2 (by decide)
  have h2 : 393 ≤ c := moment_lower (A:=9) (B:=8) (N:=16) (P:=102) (C:=300) (L:=393) (p:=a) (c:=b) (q:=c) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm3 (by decide)
  have h3 : c ≤ 518 := power_upper (A:=10000) (B:=125) (H:=325) (U:=518) (k:=3) (l:=4) (by decide) (by decide) (by omega) (by omega) (by decide) hp3 (by decide)
  have h4 : 88 ≤ d := moment_lower (A:=16) (B:=15) (N:=16) (P:=325) (C:=393) (L:=88) (p:=b) (c:=c) (q:=d) (by decide) (by decide) (by decide) (by omega) (by omega) (by omega) (by decide) (by omega) hm4 (by decide)
  have h5 : d ≤ 330 := power_upper (A:=3125) (B:=1) (H:=518) (U:=330) (k:=4) (l:=5) (by decide) (by decide) (by omega) (by omega) (by decide) hp4 (by decide)
  simp [Contains, B9]
  omega

-- Algebraic order reduction: n>=13 and m<=20 imply
-- n(n-1)-40 <= 2c2; the normalized clique bound gives
-- 2r*c2 <= (r-1)n^2. No graph enumeration is needed for r<=3.
theorem low_degree_order (n r a : Int)
    (hn : 13 ≤ n) (hr : 1 ≤ r) (hr' : r ≤ 5)
    (hlo : n*(n-1)-40 ≤ 2*a) (hclique : 2*r*a ≤ (r-1)*n*n) :
    (r=4 ∧ n≤14) ∨ (r=5 ∧ n≤16) := by
  have h := Int.mul_le_mul_of_nonneg_left hlo (show 0 ≤ r by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at h hclique
  have h1 : r*(2*a)=2*r*a := by ac_rfl
  have h2 : r*(n*n)=r*n*n := by ac_rfl
  rw [h1,h2] at h
  have hN : n*n ≤ r*n+40*r := by
    have he : r*40=40*r := by ac_rfl
    omega
  have hn0 : 0 ≤ n := by omega
  have hrmin : 4 ≤ r := by
    apply Int.le_of_not_gt
    intro hbad
    have h3 : r*n ≤ 3*n := Int.mul_le_mul_of_nonneg_right (by omega) hn0
    have h13 : 13*n ≤ n*n := Int.mul_le_mul_of_nonneg_right hn hn0
    omega
  by_cases h4 : r=4
  · left
    refine ⟨h4,?_⟩
    rw [h4] at hN
    apply Int.le_of_not_gt
    intro hbad
    have h15 : 15*n ≤ n*n := Int.mul_le_mul_of_nonneg_right (by omega) hn0
    omega
  · have h5 : r=5 := by omega
    right
    refine ⟨h5,?_⟩
    rw [h5] at hN
    apply Int.le_of_not_gt
    intro hbad
    have h17 : 17*n ≤ n*n := Int.mul_le_mul_of_nonneg_right (by omega) hn0
    omega

-- The hypotheses below are exactly necessary graph-coefficient inequalities:
-- edge-count bounds, maximum independent set lower bounds, continuous
-- normalized clique upper bounds, adjacent moment and Maclaurin bounds.
-- No FFK theorem, exact graph generator, or large prior census is assumed.
def Hyp4 (n a b c : Int) : Prop :=
  13 ≤ n ∧ n*(n-1)-40 ≤ 2*a ∧ 2*a ≤ (n-1)*(n-2) ∧
  6 ≤ a ∧ 4 ≤ b ∧ 1 ≤ c ∧
  16*a ≤ 6*n^2 ∧ 64*b ≤ 4*n^3 ∧ 256*c ≤ n^4 ∧
  4*a*a ≤ n*(3*b+n*a) ∧ 9*b*b ≤ a*(8*c+n*b) ∧
  216*b^2 ≤ 16*a^3 ∧ 256*c^3 ≤ b^4

def Hyp5 (n a b c d : Int) : Prop :=
  13 ≤ n ∧ n*(n-1)-40 ≤ 2*a ∧ 2*a ≤ (n-1)*(n-2) ∧
  10 ≤ a ∧ 10 ≤ b ∧ 5 ≤ c ∧ 1 ≤ d ∧
  25*a ≤ 10*n^2 ∧ 125*b ≤ 10*n^3 ∧ 625*c ≤ 5*n^4 ∧ 3125*d ≤ n^5 ∧
  4*a*a ≤ n*(3*b+n*a) ∧ 9*b*b ≤ a*(8*c+n*b) ∧
  16*c*c ≤ b*(15*d+n*c) ∧
  1000*b^2 ≤ 100*a^3 ∧ 10000*c^3 ≤ 125*b^4 ∧ 3125*d^4 ≤ c^5

theorem quartic_covered (n a b c : Int) (h : Hyp4 n a b c) :
    ∃ B ∈ boxes, Contains B n 4 a b c 0 ∧ CornersOK B = true := by
  rcases h with ⟨hn,hlo,hhi,ha,hb,hc,hna,hnb,hnc,hm2,hm3,hp2,hp3⟩
  have he : 2*4*a ≤ (4-1)*n*n := by
    rw [Int.pow_succ, Int.pow_one] at hna
    change _ ≤ 3*n*n
    have heq : 6*(n*n)=2*(3*n*n) := by rw [Int.mul_assoc 3 n n, ← Int.mul_assoc 2 3 (n*n)]; rfl
    rw [heq] at hna
    omega
  have hord := low_degree_order n 4 a hn (by decide) (by decide) hlo he
  have hn' : n=13 ∨ n=14 := by omega
  rcases hn' with h13|h14
  · subst n
    simp [Int.pow_succ] at hlo hhi hna hnb hnc
    have hh := cover0 a b c 0 (by omega) (by omega) (by omega) hm2 hp2 hm3 (by simpa using hp3) rfl
    exact ⟨B0,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
  · subst n
    simp [Int.pow_succ] at hlo hhi hna hnb hnc
    have hh := cover5 a b c 0 (by omega) (by omega) (by omega) hm2 hp2 hm3 (by simpa using hp3) rfl
    exact ⟨B5,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩

theorem quintic_covered (n a b c d : Int) (h : Hyp5 n a b c d) :
    ∃ B ∈ boxes, Contains B n 5 a b c d ∧ CornersOK B = true := by
  rcases h with ⟨hn,hlo,hhi,ha,hb,hc,hd,hna,hnb,hnc,hnd,hm2,hm3,hm4,hp2,hp3,hp4⟩
  have he : 2*5*a ≤ (5-1)*n*n := by
    rw [Int.pow_succ, Int.pow_one] at hna
    change _ ≤ 4*n*n
    have heq : 10*(n*n)=5*(2*n*n) := by rw [Int.mul_assoc 2 n n, ← Int.mul_assoc 5 2 (n*n)]; rfl
    rw [heq] at hna
    have hh : 4*n*n = 2*(2*n*n) := by rw [Int.mul_assoc 4 n n, Int.mul_assoc 2 n n, ← Int.mul_assoc 2 2 (n*n)]; rfl
    rw [hh]
    omega
  have hord := low_degree_order n 5 a hn (by decide) (by decide) hlo he
  have hn' : n=13 ∨ n=14 ∨ n=15 ∨ n=16 := by omega
  rcases hn' with h13|h14|h15|h16
  · subst n
    simp [Int.pow_succ] at hlo hhi hna hnb hnc hnd
    by_cases h35 : c≤35
    · have hh := cover1 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
      exact ⟨B1,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
    · by_cases h58 : c≤58
      · have hh := cover2 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
        exact ⟨B2,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
      · by_cases h110 : c≤110
        · have hh := cover3 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
          exact ⟨B3,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
        · have hh := cover4 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
          exact ⟨B4,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
  · subst n
    simp [Int.pow_succ] at hlo hhi hna hnb hnc hnd
    by_cases h181 : c≤181
    · have hh := cover6 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
      exact ⟨B6,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
    · have hh := cover7 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
      exact ⟨B7,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
  · subst n
    simp [Int.pow_succ] at hlo hhi hna hnb hnc hnd
    have hh := cover8 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
    exact ⟨B8,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩
  · subst n
    simp [Int.pow_succ] at hlo hhi hna hnb hnc hnd
    have hh := cover9 a b c d (by omega) (by omega) (by omega) (by omega) hm2 hp2 hm3 hp3 hm4 (by simpa using hp4)
    exact ⟨B9,by simp [boxes],hh,box_corner_pass (by simp [boxes])⟩

#print axioms low_degree_order
#print axioms all_corners
#print axioms quartic_covered
#print axioms quintic_covered

end LowDegree108
