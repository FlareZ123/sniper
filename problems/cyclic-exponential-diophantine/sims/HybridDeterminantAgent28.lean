import Std

namespace HybridDeterminantAgent28

-- Literal ordered equations; minus denotes c^a - a^b = -b^c.
def Positive (a b c : Nat) : Prop := a^b + b^c = c^a
def Negative (a b c : Nat) : Prop := c^a + b^c = a^b
def OrderedPrimitive (a b c : Nat) : Prop :=
  1 < c ∧ c < b ∧ b < a ∧ a.Coprime b ∧ b.Coprime c ∧ a.Coprime c

def Q : Nat := 1000000000

def atanhLo (n d : Nat) : Nat :=
  2 * ((List.range 20).foldl (fun acc i =>
    acc + Q * n^(2*i+1) / ((2*i+1)*d^(2*i+1))) 0)

-- Enclosures are in units 1/Q. Analytic identity and tail proof in manuscript.
def lnLo (n d : Nat) : Nat :=
  let k := (n/d).log2
  k * atanhLo 1 3 + atanhLo (n-d*2^k) (n+d*2^k)

def lnHi (n d : Nat) : Nat := lnLo n d + ((n/d).log2+1)*41

theorem tail_check : 2*Q*9 < 41*8*3^41 := by decide

theorem one_floor_bound (x y : Nat) (h : 0 < y) :
    (x/y)*y ≤ x ∧ x < (x/y+1)*y := by
  constructor
  · exact Nat.div_mul_le_self x y
  · have hh := Nat.mod_lt x h
    have he := Nat.div_add_mod x y
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (x/y) y]
    omega

-- The zero-lemma coefficient grid is injective for coprime exponents when
-- its first coordinate is strictly below b1.
theorem grid_injective {b1 b2 r r' s s' : Nat}
    (hc : b1.Coprime b2) (hb : 0 < b1)
    (hr : r < b1) (hr' : r' < b1)
    (he : r*b2+s*b1 = r'*b2+s'*b1) : r = r' ∧ s = s' := by
  have hdiff : (r-r')*b2 = (s'-s)*b1 := by
    rw [Nat.sub_mul, Nat.sub_mul]
    omega
  have hdiff' : (r'-r)*b2 = (s-s')*b1 := by
    rw [Nat.sub_mul, Nat.sub_mul]
    omega
  have hdiv : b1 ∣ (r-r')*b2 := by rw [hdiff]; exact Nat.dvd_mul_left _ _
  have hdiv' : b1 ∣ (r'-r)*b2 := by rw [hdiff']; exact Nat.dvd_mul_left _ _
  have hz := Nat.eq_zero_of_dvd_of_lt (hc.dvd_of_dvd_mul_right hdiv) (show r-r' < b1 by omega)
  have hz' := Nat.eq_zero_of_dvd_of_lt (hc.dvd_of_dvd_mul_right hdiv') (show r'-r < b1 by omega)
  have hrr : r = r' := by omega
  subst r'
  have hss : s*b1 = s'*b1 := by omega
  exact ⟨rfl, Nat.mul_right_cancel hb hss⟩

structure Det where
  k : Nat
  l : Nat
  r1 : Nat
  s1 : Nat
  r2 : Nat
  s2 : Nat
  deriving Repr, DecidableEq

def Det.R (d : Det) := d.r1+d.r2-1
def Det.S (d : Det) := d.s1+d.s2-1
def Det.N (d : Det) := d.k*d.l

def gridOK (d : Det) : Bool := decide (
  3 ≤ d.k ∧ 2 ≤ d.l ∧ 0 < d.r1 ∧ 0 < d.s1 ∧ 0 < d.r2 ∧ 0 < d.s2 ∧
  d.l ≤ d.r1*d.s1 ∧ (d.k-1)*d.l < d.r2*d.s2 ∧ d.N ≤ d.R*d.S)

inductive Kind where | real | padic | hybrid
  deriving DecidableEq

-- Integer determinant inequality. Factorial estimate (manuscript) is
-- 2 sum log(k!)/(K(K-1)) >= (K-1)/K*(log(K-1)-3/2).
def detOK (d : Det) (A C B1 B2 scale j : Nat) (kind : Kind) : Bool := Id.run do
  let k := d.k; let l := d.l; let R := d.R; let S := d.S; let N := d.N
  let T := (R-1)*B2+(S-1)*B1
  let f := 12*R*S
  let den := 36*f*k
  let hn := R*scale*lnHi A 1 + S*lnHi C 1
  let gn := 3*R*S-N
  let v := (k-1)^2
  let lhs0 := match kind with
    | .real => (den/18)*k*(17*l-18)*lnLo 5 1
    | .padic => den*k*(l-1)*j*lnLo 2 1
    | .hybrid => den*k*(l-1)*(j+1)*lnLo 2 1
  let lhs := lhs0+(den/k)*v*lnLo (k-1) 1
  let cn := match kind with | .real => 2 | .padic => 3 | .hybrid => 4
  let hm := match kind with | .real => 6 | .padic => 2 | .hybrid => 3
  let eps := match kind with | .padic => 0 | _ => den*Q
  let rhs := den*cn*lnHi N 1 + den*(k-1)*lnHi T 2 +
    (den/(2*k))*v*3*Q + (den/f)*gn*l*hm*hn + eps
  return gridOK d && decide (1 ≤ A ∧ 1 ≤ C ∧ 2 ≤ T ∧ rhs < lhs)

def realOK (lo hi A C E : Nat) (d : Det) : Bool :=
  detOK d A C hi A 1 0 .real && decide (
    50 ≤ d.N ∧ d.l*d.R ≤ lo ∧ d.l*d.S ≤ lo ∧ d.r2 ≤ lo ∧ d.s2 ≤ lo ∧
    2*d.N*lnHi 5 1 + 3*lnHi 2 1 < 3*E*lnLo lo 1)

def ratioOK (lo hi E q : Nat) : Bool := decide (
  3 ≤ lo-E ∧ 1000 ≤ q ∧
  lo*(1000*lnHi (q*hi) 1000) + 1000*Q < lo*q*lnLo (lo-E) 1)

def absCap (hi q : Nat) := (q*hi+999)/1000

structure Band where
  lo : Nat
  hi : Nat
  realD : Det
  eCap : Nat
  hybD : Option Det
  deriving Repr, DecidableEq

structure Row where
  lo : Nat
  hi : Nat
  real0 : Det
  e0 : Nat
  real1 : Det
  e1 : Nat
  q1 : Nat
  real2 : Det
  e2 : Nat
  q2 : Nat
  padAC : Det
  padB : Det
  bands : List Band
  deriving Repr, DecidableEq

def Row.a1 (r : Row) := absCap r.hi r.q1
def Row.a2 (r : Row) := absCap r.hi r.q2
def Row.cut (r : Row) := r.lo - 3*r.padB.N + 1

def cover (lo hi : Nat) (xs : List (Nat × Nat)) : Bool :=
  match xs with
  | [] => decide (hi < lo)
  | (x,y)::ys => decide (x=lo ∧ x≤y ∧ y≤hi) && cover (y+1) hi ys

theorem covered {xs : List (Nat × Nat)} {lo hi x : Nat}
    (h : cover lo hi xs = true) (hlo : lo ≤ x) (hhi : x ≤ hi) :
    ∃ z ∈ xs, z.1 ≤ x ∧ x ≤ z.2 := by
  induction xs generalizing lo with
  | nil => simp [cover] at h; omega
  | cons z zs ih =>
    rcases z with ⟨u,v⟩
    simp [cover, Bool.and_eq_true] at h
    by_cases hx : x ≤ v
    · exact ⟨(u,v), List.mem_cons_self, by omega, hx⟩
    · have hh := ih h.2 (by omega)
      rcases hh with ⟨w, hw, h1, h2⟩
      exact ⟨w, List.mem_cons_of_mem _ hw, h1, h2⟩

def bandNumeric (r : Row) (b : Band) : Bool :=
  realOK r.lo r.hi r.a2 (r.hi-b.lo) b.eCap b.realD &&
  match b.hybD with
  | none => decide (b.eCap ≤ b.lo)
  | some d => detOK d r.a2 (r.hi-b.lo) ((r.hi+1)/2) r.a2 2 3 .hybrid &&
    decide (50 ≤ d.N ∧ 2*d.l*d.R ≤ r.lo ∧ 2*d.l*d.S ≤ r.lo ∧
      2*d.r2 ≤ r.lo ∧ d.s2 ≤ r.lo ∧
      (d.N+1)*lnHi 2 1 < b.lo*lnLo r.lo 1 ∧
      3*d.N + min b.hi (b.eCap-1) ≤ r.lo)

def rowNumeric (r : Row) : Bool :=
  decide (45000 ≤ r.lo ∧ r.lo≤r.hi ∧ r.hi<360000 ∧ 2*r.hi+1<1000^2) &&
  realOK r.lo r.hi (40*r.hi) 1000 r.e0 r.real0 &&
  decide (r.e0+1000 ≤ r.lo) &&
  realOK r.lo r.hi (2*r.hi) r.hi r.e1 r.real1 &&
  ratioOK r.lo r.hi r.e1 r.q1 &&
  realOK r.lo r.hi r.a1 r.hi r.e2 r.real2 &&
  ratioOK r.lo r.hi r.e2 r.q2 &&
  detOK r.padAC r.hi r.a2 ((r.a2+1)/2) r.hi 2 3 .padic &&
  detOK r.padB r.a2 r.hi ((r.hi+1)/2) r.a2 2 3 .padic &&
  decide (3*r.padAC.N ≤ r.lo ∧ 3*r.padB.N ≤ r.lo ∧
    2*r.padAC.r2 ≤ r.lo-r.e2 ∧ r.padAC.s2 ≤ r.lo-r.e2 ∧
    2*r.padB.r2 ≤ r.lo-r.e2 ∧ r.padB.s2 ≤ r.lo-r.e2) &&
  cover r.cut (r.e2-1) (r.bands.map fun b => (b.lo,b.hi)) &&
  r.bands.all (bandNumeric r)

-- Logic layer separated from transcendental estimates. Given the necessary
-- analytic consequences of the checked rows, kernel arithmetic closes the window.
def bandLogic (r : Row) (b : Band) : Bool :=
  match b.hybD with
  | none => decide (b.eCap ≤ b.lo)
  | some d => decide (3*d.N+min b.hi (b.eCap-1) ≤ r.lo)

def rowLogic (r : Row) : Bool :=
  decide (3*r.padAC.N ≤ r.lo ∧ 3*r.padB.N ≤ r.lo) &&
  cover r.cut (r.e2-1) (r.bands.map fun b => (b.lo,b.hi)) &&
  r.bands.all (bandLogic r)

-- The following table was selected numerically and is checked below with
-- no floating point, native_decide, or extra axioms.
def table : List Row := [
  ⟨45000, 45984, ⟨12638, 17, 3, 6, 317, 678⟩, 21516, ⟨12724, 14, 3, 5, 406, 439⟩, 17839, 1058, ⟨12149, 13, 3, 5, 393, 402⟩, 15817, 1049, ⟨1317, 10, 2, 5, 85, 155⟩, ⟨1316, 10, 2, 5, 77, 171⟩, [⟨5521, 14592, ⟨12016, 13, 3, 5, 388, 403⟩, 15643, some ⟨1267, 8, 2, 4, 68, 149⟩⟩, ⟨14593, 15264, ⟨11745, 13, 3, 5, 379, 403⟩, 15291, some ⟨1239, 8, 2, 4, 67, 148⟩⟩, ⟨15265, 15816, ⟨11718, 13, 3, 5, 379, 402⟩, 15256, none⟩]⟩,
  ⟨45985, 47996, ⟨12751, 17, 3, 6, 318, 682⟩, 21664, ⟨12905, 14, 3, 5, 408, 443⟩, 18057, 1059, ⟨12355, 13, 3, 5, 396, 406⟩, 16052, 1051, ⟨1214, 11, 3, 4, 85, 157⟩, ⟨1334, 10, 2, 5, 78, 171⟩, [⟨5966, 15169, ⟨12180, 13, 3, 5, 391, 405⟩, 15825, some ⟨1284, 8, 2, 4, 68, 151⟩⟩, ⟨15170, 16051, ⟨11929, 13, 3, 5, 382, 406⟩, 15499, some ⟨1257, 8, 2, 4, 67, 150⟩⟩]⟩,
  ⟨47997, 52196, ⟨12966, 17, 3, 6, 320, 689⟩, 21942, ⟨13272, 14, 3, 5, 414, 449⟩, 18496, 1062, ⟨12730, 13, 3, 5, 402, 412⟩, 16474, 1054, ⟨1250, 11, 3, 4, 87, 158⟩, ⟨1249, 11, 2, 6, 79, 174⟩, [⟨6781, 16473, ⟨12570, 13, 3, 5, 397, 412⟩, 16267, some ⟨1321, 8, 2, 4, 70, 151⟩⟩]⟩,
  ⟨52197, 61331, ⟨13394, 17, 3, 6, 323, 705⟩, 22491, ⟨14004, 14, 3, 5, 429, 457⟩, 19366, 1067, ⟨13514, 13, 3, 5, 414, 425⟩, 17353, 1060, ⟨1318, 11, 3, 4, 89, 163⟩, ⟨1317, 11, 2, 6, 81, 179⟩, [⟨8737, 17352, ⟨13323, 13, 3, 5, 409, 424⟩, 17108, some ⟨1400, 8, 2, 4, 71, 158⟩⟩]⟩,
  ⟨61332, 82798, ⟨14265, 17, 3, 6, 331, 733⟩, 23603, ⟨15484, 14, 3, 5, 448, 484⟩, 21099, 1075, ⟨13877, 14, 3, 5, 436, 446⟩, 18909, 1070, ⟨1448, 11, 3, 4, 91, 175⟩, ⟨1447, 11, 2, 6, 86, 185⟩, [⟨13582, 18908, ⟨13659, 14, 3, 5, 429, 446⟩, 18612, some ⟨1359, 9, 2, 5, 75, 163⟩⟩]⟩,
  ⟨82799, 111778, ⟨14280, 18, 3, 6, 337, 763⟩, 24355, ⟨15946, 15, 3, 5, 472, 507⟩, 22664, 1062, ⟨15300, 14, 3, 5, 458, 468⟩, 20296, 1058, ⟨1461, 12, 2, 6, 90, 195⟩, ⟨1456, 12, 2, 6, 91, 192⟩, []⟩,
  ⟨111779, 150901, ⟨15134, 18, 3, 6, 344, 792⟩, 25145, ⟨17517, 15, 3, 5, 495, 531⟩, 24254, 1053, ⟨15759, 15, 3, 5, 482, 491⟩, 21820, 1050, ⟨1596, 12, 3, 4, 102, 188⟩, ⟨1591, 12, 2, 6, 94, 203⟩, []⟩,
  ⟨150902, 203717, ⟨16055, 18, 3, 6, 352, 821⟩, 26004, ⟨19242, 15, 3, 5, 521, 554⟩, 25972, 1046, ⟨17288, 15, 3, 5, 505, 514⟩, 23334, 1044, ⟨1739, 12, 3, 4, 106, 197⟩, ⟨1745, 12, 2, 6, 99, 212⟩, []⟩,
  ⟨203718, 275019, ⟨16105, 19, 3, 7, 358, 855⟩, 26858, ⟨19753, 16, 4, 4, 544, 581⟩, 27740, 1041, ⟨18986, 15, 3, 5, 529, 539⟩, 24997, 1039, ⟨1903, 12, 2, 6, 103, 222⟩, ⟨1897, 12, 2, 6, 103, 221⟩, []⟩,
  ⟨275020, 359999, ⟨16930, 19, 3, 7, 364, 884⟩, 27557, ⟨21398, 16, 4, 4, 566, 605⟩, 29331, 1034, ⟨19302, 16, 4, 4, 551, 561⟩, 26458, 1033, ⟨2051, 12, 3, 4, 115, 214⟩, ⟨2051, 12, 2, 6, 107, 230⟩, []⟩
]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem numeric_certificate : table.all rowNumeric = true := by decide

theorem table_cover : cover 45000 359999 (table.map fun r => (r.lo,r.hi)) = true := by decide

theorem logic_certificate : table.all rowLogic = true := by decide

-- Necessary implications from the real, p-adic and joint determinant estimates.
-- These are explicitly hypotheses here; no claim that Lean formalizes the
-- published transcendence lemmas or the analytic log enclosures.
def AnalyticFor (r : Row) (b c : Nat) (middleEven : Bool) : Prop :=
  b-c < r.e2 ∧
  (if middleEven then c < 3*r.padB.N else b < 3*r.padAC.N) ∧
  ∀ band ∈ r.bands, band.lo ≤ b-c ∧ b-c ≤ band.hi →
    b-c < band.eCap ∧
    match band.hybD with | none => True | some d => c < 3*d.N

theorem row_excludes {r : Row} {b c : Nat} {middleEven : Bool}
    (hgood : rowLogic r = true) (hb : r.lo ≤ b) (hc : c ≤ b)
    (ha : AnalyticFor r b c middleEven) : False := by
  simp [rowLogic, Bool.and_eq_true] at hgood
  rcases hgood with ⟨⟨⟨hAC,hB⟩,hcover⟩,hbands⟩
  rcases ha with ⟨he,hp,hh⟩
  cases middleEven with
  | false => simp at hp; omega
  | true =>
    simp at hp
    have hcut : r.cut ≤ b-c := by simp [Row.cut]; omega
    have he2 : b-c ≤ r.e2-1 := by omega
    obtain ⟨z,hz,hlo,hhi⟩ := covered hcover hcut he2
    simp only [List.mem_map] at hz
    obtain ⟨band,hmem,hz⟩ := hz
    subst z
    have hbl := hbands band hmem
    have hdet := hh band hmem ⟨hlo,hhi⟩
    rcases hdet with ⟨hcap,hv⟩
    cases hopt : band.hybD with
    | none => simp [bandLogic,hopt] at hbl; omega
    | some d =>
      simp [bandLogic,hopt] at hbl
      simp [hopt] at hv
      have hm : b-c ≤ min band.hi (band.eCap-1) := by omega
      omega

theorem table_excludes {a b c : Nat} (hord : OrderedPrimitive a b c)
    (hb : 45000 ≤ b) (hb' : b < 360000)
    (ha : ∀ r ∈ table, r.lo ≤ b ∧ b ≤ r.hi →
      AnalyticFor r b c (b%2 == 0)) : False := by
  have hcb : c ≤ b := by unfold OrderedPrimitive at hord; omega
  obtain ⟨z,hz,hlo,hhi⟩ := covered table_cover hb (show b ≤ 359999 by omega)
  simp only [List.mem_map] at hz
  obtain ⟨r,hr,hz⟩ := hz
  subst z
  have hg := (List.all_eq_true.mp logic_certificate) r hr
  exact row_excludes hg hlo hcb (ha r hr ⟨hlo,hhi⟩)

#print axioms tail_check
#print axioms one_floor_bound
#print axioms grid_injective
#print axioms numeric_certificate
#print axioms table_cover
#print axioms logic_certificate
#print axioms row_excludes
#print axioms table_excludes
end HybridDeterminantAgent28
