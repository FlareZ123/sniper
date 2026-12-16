import Lean

/- Core finite corner-witness certificate for the parallel rank-one exclusion.
   The paper proves that Inside is contained in the candidate Apéry set, and
   that a balanced corner polynomial forces matching positive/negative terms.
   This file certifies every forbidden match by exhibiting two distinct points
   in Inside whose difference is the corner difference modulo the two-fiber
   relation d=(p,q,-r). All coordinate bounds are checked by omega. -/
namespace SemigroupCorners17

structure Params where
  A : Int
  B : Int
  x : Int
  y : Int
  p : Int
  q : Int
  L : Int
  Z : Int
  r : Int

abbrev Point := Int × Int × Int

def Good (t : Params) : Prop :=
  1 ≤ t.A ∧ 1 ≤ t.q ∧ t.q < t.B ∧ t.A < t.x ∧ t.B < t.y ∧
  t.x ≤ t.p ∧ 1 ≤ t.r ∧ t.r ≤ t.Z ∧ t.Z + 2 ≤ t.L

def Inside (t : Params) (v : Point) : Prop :=
  let (i,j,z) := v
  (z = 0 ∧ ((0 ≤ i ∧ i < t.p ∧ 0 ≤ j ∧ j < t.y+t.q) ∨
             (0 ≤ i ∧ i < t.x+t.p ∧ 0 ≤ j ∧ j < t.q))) ∨
  (z = t.Z-t.r+1 ∧ 0 ≤ i ∧ i < t.x ∧ 0 ≤ j ∧ j < t.y) ∨
  (z = t.Z+1 ∧ i=0 ∧ 0 ≤ j ∧ j < t.y+t.q-t.B) ∨
  (z = t.r ∧ i=0 ∧ j=0)

def shiftedDiff (t : Params) (pos neg : Point) (k : Int) : Point :=
  (neg.1-pos.1+k*t.p, neg.2.1-pos.2.1+k*t.q, neg.2.2-pos.2.2-k*t.r)

def diff (u v : Point) : Point := (u.1-v.1,u.2.1-v.2.1,u.2.2-v.2.2)

def Witness (t : Params) (pos neg : Point) : Prop :=
  ∃ (s e : Point) (k : Int), Inside t s ∧ Inside t e ∧ s ≠ e ∧
    shiftedDiff t pos neg k = diff e s

def BP (t : Params) : Point := (t.p,t.B,0)
def BUQ (t : Params) : Point := (t.x,t.B-t.q,0)

def negative (t : Params) (n : Nat) : Point :=
  match n with
  | 0 => (t.A,t.y,0) -- AV
  | 1 => (t.x,t.B,0) -- BU
  | 2 => (0,t.B-t.q,0) -- B/Q
  | 3 => (t.p,t.q,0) -- PQ
  | 4 => (t.p+t.x,0,0) -- PU
  | 5 => (0,t.y+t.q,0) -- QV
  | 6 => (t.x,t.y,t.Z+1) -- UVZ
  | 7 => (t.x,0,t.Z+1) -- UZ
  | 8 => (-t.p,t.y-t.q,t.Z+1) -- VZ/PQ
  | 9 => (0,t.y+t.q-t.B,t.Z+1) -- QVZ/B
  | 10 => (t.x-t.p,t.y-t.B,t.Z+1) -- UVZ/BP
  | _ => (t.x-t.A,-t.q,t.Z+1) -- UZ/AQ (n=11)

-- Exponents for positive BP, under p>x. These 12 witness pairs cover
-- every possible negative term, so a balanced sum is impossible.
theorem bp_witness (t : Params) (h : Good t) (hp : t.x < t.p)
    (n : Nat) (hn : n < 12) : Witness t (BP t) (negative t n) := by
  have hn' : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 := by omega
  rcases hn' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · refine ⟨(t.p-t.A,0,0), (0,t.y-t.B,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(t.p-t.x,0,0), (0,0,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(0,0,t.r), (0,0,0), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(0,t.B-t.q,0), (0,0,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(0,t.B,0), (t.x,0,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(t.p,0,0), (0,t.y+t.q-t.B,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(t.p-t.x,0,0), (0,t.y-t.B,t.Z+1), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(t.p-t.x,t.B,0), (0,0,t.Z+1), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(t.p,0,0), (0,t.y-t.B,t.Z-t.r+1), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(0,max 0 (2*t.B-t.y-2*t.q),0), (0,max 0 (t.y+2*t.q-2*t.B),t.Z-t.r+1), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(t.p-t.x,max 0 (2*t.B-t.y-t.q),0), (0,max 0 (t.y+t.q-2*t.B),t.Z-t.r+1), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega
  · refine ⟨(0,t.B,0), (t.x-t.A,0,t.Z-t.r+1), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BP, negative] at * <;> omega

-- Exponents for BU/Q after p=x and B>2q. All but UVZ are forbidden.
theorem buq_witness (t : Params) (h : Good t) (hp : t.p = t.x)
    (hb : 2*t.q < t.B) (n : Nat) (hn : n < 12) (hne : n ≠ 6) :
    Witness t (BUQ t) (negative t n) := by
  have hn' : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 := by omega
  rcases hn' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · refine ⟨(t.x-t.A,0,0), (0,t.y+t.q-t.B,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(0,0,0), (0,t.q,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(t.x,0,0), (0,0,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(0,t.B-2*t.q,0), (0,0,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(0,t.B,0), (0,0,t.r), -1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(t.x,0,0), (0,t.y+2*t.q-t.B,0), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · contradiction
  · refine ⟨(0,t.B-t.q,0), (0,0,t.Z+1), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(t.x,0,0), (0,t.y+t.q-t.B,t.Z-t.r+1), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(0,max 0 (2*t.B-t.y-3*t.q),0), (0,max 0 (t.y+3*t.q-2*t.B),t.Z-t.r+1), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(0,max 0 (2*t.B-t.y-2*t.q),0), (0,max 0 (t.y+2*t.q-2*t.B),t.Z-t.r+1), 1, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega
  · refine ⟨(t.A,t.B,0), (0,0,t.Z+1), 0, ?_, ?_, ?_, ?_⟩
    all_goals simp [Good, Inside, shiftedDiff, diff, BUQ, negative] at * <;> omega

#print axioms bp_witness
#print axioms buq_witness

def value (a b c : Int) (p : Point) : Int := a*p.1+b*p.2.1+c*p.2.2

def residue (m a b c : Int) (p : Point) : Int := value a b c p % m

theorem witness_forbids (t : Params) (m a b c : Int)
    (hm : t.p*a+t.q*b-t.r*c=m)
    (hi : ∀ s e, Inside t s → Inside t e → residue m a b c s = residue m a b c e → s=e)
    (pos neg : Point) (hw : Witness t pos neg) : residue m a b c pos ≠ residue m a b c neg := by
  intro heq
  rcases hw with ⟨s,e,k,hs,he,hne,hd⟩
  have hval : value a b c e - value a b c s = value a b c neg - value a b c pos + k*m := by
    have h1 := congrArg Prod.fst hd
    have h2 := congrArg (fun z : Point => z.2.1) hd
    have h3 := congrArg (fun z : Point => z.2.2) hd
    simp [shiftedDiff, diff] at h1 h2 h3
    have h4 : value a b c e-value a b c s =
        a*(neg.1-pos.1+k*t.p)+b*(neg.2.1-pos.2.1+k*t.q)+c*(neg.2.2-pos.2.2-k*t.r) := by
      simp [value]
      grind
    rw [h4]
    calc
      _ = value a b c neg - value a b c pos + k*(t.p*a+t.q*b-t.r*c) := by simp [value]; grind
      _ = _ := by rw [hm]
  have hdiv : m ∣ value a b c neg - value a b c pos := by
    apply Int.dvd_of_emod_eq_zero
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mp
    exact heq.symm
  have hdiv2 : m ∣ value a b c e - value a b c s := by
    rw [hval]
    exact Int.dvd_add hdiv (Int.dvd_mul_left k m)
  have hr : residue m a b c s = residue m a b c e := by
    symm
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    exact Int.emod_eq_zero_of_dvd hdiv2
  exact hne (hi s e hs he hr)

-- A balanced signed corner polynomial supplies both existential matches.
theorem forced_matches (t : Params) (m a b c : Int) (h : Good t)
    (hm : t.p*a+t.q*b-t.r*c=m)
    (hbeta : t.L*t.q < t.r*t.B)
    (hwrap : t.Z+t.r ≥ t.L → t.x+t.A ≤ t.p)
    (hi : ∀ s e, Inside t s → Inside t e → residue m a b c s = residue m a b c e → s=e)
    (hBP : ∃ n : Nat, n<12 ∧ residue m a b c (BP t) = residue m a b c (negative t n))
    (hBUQ : ∃ n : Nat, n<12 ∧ residue m a b c (BUQ t) = residue m a b c (negative t n)) :
    t.p=t.x ∧ t.Z+t.r<t.L ∧ m ∣ (t.y+t.q-t.B)*b+(t.Z+1)*c := by
  have hp : t.p=t.x := by
    by_cases hn : t.p=t.x
    · exact hn
    exfalso
    have hgt : t.x<t.p := by unfold Good at h; omega
    obtain ⟨n,hn',he⟩ := hBP
    exact (witness_forbids t m a b c hm hi _ _ (bp_witness t h hgt n hn')) he
  have hw : t.Z+t.r<t.L := by
    by_cases hn : t.Z+t.r<t.L
    · exact hn
    exfalso
    have hh := hwrap (by omega)
    unfold Good at h
    omega
  have hq : 0<t.q := by unfold Good at h; omega
  have hr : 0<t.r := by unfold Good at h; omega
  have hb : 2*t.q<t.B := by
    have hh : 2*t.r<t.L := by unfold Good at h; omega
    have hmul := Int.mul_lt_mul_of_pos_right hh hq
    by_cases hn : 2*t.q<t.B
    · exact hn
    exfalso
    have hm2 := Int.mul_le_mul_of_nonneg_right (show t.B≤2*t.q by omega) (show 0≤t.r by omega)
    grind
  obtain ⟨n,hn,he⟩ := hBUQ
  have hn6 : n=6 := by
    by_cases hne : n=6
    · exact hne
    exfalso
    exact (witness_forbids t m a b c hm hi _ _ (buq_witness t h hp hb n hn hne)) he
  subst n
  refine ⟨hp,hw,?_⟩
  have hv : m ∣ value a b c (negative t 6)-value a b c (BUQ t) := by
    apply Int.dvd_of_emod_eq_zero
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mp
    exact he.symm
  have heq : value a b c (negative t 6)-value a b c (BUQ t) = (t.y+t.q-t.B)*b+(t.Z+1)*c := by
    simp [value, negative, BUQ]; grind
  rw [← heq]
  exact hv

def area (t : Params) : Int :=
  (t.Z-t.r+1)*(t.x*t.q+t.y*t.p+t.p*t.q) +
  t.r*(t.x*(t.B-t.q)+(t.p-t.A)*(t.y+t.q-t.B)) +
  (t.L-t.Z-1)*((t.x-t.A)*t.q+(t.y-t.B)*t.p+t.p*t.q)

def determinant (t : Params) : Int :=
  (t.L*t.p-t.r*t.A)*(t.y+t.q-t.B)+(t.B*t.p-t.A*t.q)*(t.Z+1)

theorem determinant_identity (t : Params) (hp : t.p=t.x) :
    determinant t-area t = t.q*(t.A*(t.L-2*t.Z-2)-t.x*(t.L-2*t.r)) := by
  simp [determinant, area, hp]
  grind

theorem determinant_bound (t : Params) (h : Good t) (hp : t.p=t.x) (hw : t.Z+t.r<t.L) :
    0<determinant t ∧ determinant t<area t := by
  have ha : 0<t.A := by unfold Good at h; omega
  have hq : 0<t.q := by unfold Good at h; omega
  have hx : t.A<t.p := by unfold Good at h; omega
  have hb : t.q<t.B := by unfold Good at h; omega
  have hr : 0<t.r := by unfold Good at h; omega
  have hl : t.r<t.L := by unfold Good at h; omega
  have hc : 0<t.y+t.q-t.B := by unfold Good at h; omega
  have hz : 0<t.Z+1 := by unfold Good at h; omega
  have hL : 0<t.L := by omega
  have hB : 0<t.B := by omega
  have halpha : 0<t.L*t.p-t.r*t.A := by
    have h1 := Int.mul_lt_mul_of_pos_right hl ha
    have h2 := Int.mul_lt_mul_of_pos_left hx hL
    omega
  have hgamma : 0<t.B*t.p-t.A*t.q := by
    have h1 := Int.mul_lt_mul_of_pos_left hx hB
    have h2 := Int.mul_lt_mul_of_pos_left hb ha
    grind
  constructor
  · unfold determinant
    have h1 := Int.mul_pos halpha hc
    have h2 := Int.mul_pos hgamma hz
    omega
  · have hl2 : 0<t.L-2*t.r := by unfold Good at h; omega
    have hlt : t.L-2*t.Z-2<t.L-2*t.r := by unfold Good at h; omega
    have h1 := Int.mul_lt_mul_of_pos_left hlt ha
    have h2 := Int.mul_lt_mul_of_pos_right (show t.A<t.x by unfold Good at h; omega) hl2
    have hneg : t.A*(t.L-2*t.Z-2)-t.x*(t.L-2*t.r)<0 := by omega
    have h3 := Int.mul_neg_of_pos_of_neg hq hneg
    have h4 := determinant_identity t hp
    omega

#print axioms witness_forbids
#print axioms forced_matches
#print axioms determinant_identity
#print axioms determinant_bound

-- Divisibility of the determinant follows from the three lattice relations
-- and a Bezout witness, equivalently gcd(m,a,b,c)=1. No finiteness bound.
theorem determinant_divides (t : Params) (m a b c : Int)
    (h1 : t.A*a+t.B*b-t.L*c=0)
    (h2 : t.p*a+t.q*b-t.r*c=m)
    (h3 : m ∣ (t.y+t.q-t.B)*b+(t.Z+1)*c)
    (hcop : ∃ s u v w : Int, s*a+u*b+v*c+w*m=1) : m ∣ determinant t := by
  obtain ⟨k,hk⟩ := h3
  obtain ⟨s,u,v,w,hcop⟩ := hcop
  let h := t.y+t.q-t.B
  let j := t.Z+1
  let alpha := t.L*t.p-t.r*t.A
  let beta := t.r*t.B-t.L*t.q
  let gamma := t.B*t.p-t.A*t.q
  let D := determinant t
  have hD : D=alpha*h+gamma*j := rfl
  have h3' : h*b+j*c=m*k := hk
  have ha : D*a=m*(t.B*j+t.L*h+beta*k) := by
    calc
      D*a = (t.B*j+t.L*h)*(t.p*a+t.q*b-t.r*c) +
          beta*(h*b+j*c) - (t.q*j+t.r*h)*(t.A*a+t.B*b-t.L*c) := by
        simp [D, determinant, h, j, beta]; grind
      _ = _ := by rw [h1,h2,h3']; grind
  have hb : D*b=m*(alpha*k-t.A*j) := by
    calc
      D*b = alpha*(h*b+j*c)-t.A*j*(t.p*a+t.q*b-t.r*c)+t.p*j*(t.A*a+t.B*b-t.L*c) := by
        simp [D, determinant, alpha, h, j]; grind
      _ = _ := by rw [h1,h2,h3']; grind
  have hc : D*c=m*(gamma*k+t.A*h) := by
    calc
      D*c = gamma*(h*b+j*c)+t.A*h*(t.p*a+t.q*b-t.r*c)-t.p*h*(t.A*a+t.B*b-t.L*c) := by
        simp [D, determinant, gamma, h, j]; grind
      _ = _ := by rw [h1,h2,h3']; grind
  refine ⟨s*(t.B*j+t.L*h+beta*k)+u*(alpha*k-t.A*j)+v*(gamma*k+t.A*h)+w*D, ?_⟩
  change D = _
  calc
    D = D*(s*a+u*b+v*c+w*m) := by rw [hcop]; simp
    _ = s*(D*a)+u*(D*b)+v*(D*c)+w*(D*m) := by grind
    _ = _ := by rw [ha,hb,hc]; grind

-- With the two corner matches, the geometric injectivity and area identity
-- alone contradict the integer relations. This is the complete algebraic core.
theorem no_parallel_tiling (t : Params) (m a b c : Int) (h : Good t)
    (hm : t.p*a+t.q*b-t.r*c=m)
    (hrel : t.A*a+t.B*b-t.L*c=0)
    (hbeta : t.L*t.q < t.r*t.B)
    (hwrap : t.Z+t.r ≥ t.L → t.x+t.A ≤ t.p)
    (hi : ∀ s e, Inside t s → Inside t e → residue m a b c s = residue m a b c e → s=e)
    (hBP : ∃ n : Nat, n<12 ∧ residue m a b c (BP t) = residue m a b c (negative t n))
    (hBUQ : ∃ n : Nat, n<12 ∧ residue m a b c (BUQ t) = residue m a b c (negative t n))
    (hcop : ∃ s u v w : Int, s*a+u*b+v*c+w*m=1)
    (harea : m=area t) : False := by
  obtain ⟨hp,hw,hd⟩ := forced_matches t m a b c h hm hbeta hwrap hi hBP hBUQ
  obtain ⟨hpos,hlt⟩ := determinant_bound t h hp hw
  have hmpos : 0<m := by omega
  have hdiv := determinant_divides t m a b c hrel hm hd hcop
  have hle : m ≤ determinant t := Int.le_of_dvd hpos hdiv
  omega

#print axioms determinant_divides
#print axioms no_parallel_tiling
end SemigroupCorners17
