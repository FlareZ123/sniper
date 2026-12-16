import Std

namespace PSD8

/-! Exact scalar bridge for the all-odd-prime PSD5(3) count.
No finite-field or etale-cohomology library is assumed: those premises are stated
in the review. The final theorem excludes all rational polynomials from the
count once the Frobenius recurrence and its weight bound have been established. -/

def evalI : List Int → Int → Int
  | [], _ => 0
  | c::cs, x => c+x*evalI cs x

def evalR : List Rat → Rat → Rat
  | [], _ => 0
  | c::cs, x => c+x*evalR cs x

-- Ascending coefficient lists of the two integer polynomial parts.
def plusCoeffs : List Int := [15,-21,29,-80,147,37,1]
def minusCoeffs : List Int := [43,39,5,24,15,1,1]

theorem plus_expansion (q : Int) : evalI plusCoeffs q =
    32*(3*q-1)*(q^3+3*q^2-3*q+1)+24*(q-1)^2*(q^3+7*q^2-7*q+3)
      +(q-1)^3*(q^3+16*q^2-24*q+25) := by
  simp [plusCoeffs, evalI]
  grind

theorem minus_expansion (q : Int) : evalI minusCoeffs q =
    64*(3*q-1)+48*(q-1)^2*(q+3)+(q-1)^3*(q^3+4*q^2+24*q+37) := by
  simp [minusCoeffs, evalI]
  grind

-- Torus cardinality and character moments, with the two exact boundary weights.
theorem split_n3 (q u : Int) :
    2*((q+1)^3-(q-1)^3)+(q-1)^3+(3*q^2-7*q-2-4-u)+4*(q^2-5*q+7)
      = q^3+16*q^2-24*q+25-u := by grind

theorem nonsplit_n3 (q u : Int) :
    8*(3*q+4)+(q+1)^3+(-3*q^2+q-2-(-2+u))+4*(q^2-q+1)
      = q^3+4*q^2+24*q+37-u := by grind

theorem torus_zeros (n : Int) :
    4+8*(n-2)+4*(n-2)^2-4*(n-2)=4*(n^2-3*n+3) := by grind

theorem full_second_moment (q : Int) :
    (q-1)*(q-2)-(1-(q-2))-2-q*(q-2) = -3 := by grind

theorem complementary_moments (tp tm u : Int)
    (h : tp+tm = -6) (hp : tp = -4-u) : tm = -2+u := by omega

-- Each quadratic annihilator is a linear operator on integer sequences.
def op (a b : Int) (f : Nat → Int) (j : Nat) : Int := f (j+2)-a*f (j+1)+b*f j

def term (p : Int) (i : Nat) (u : Nat → Int) (j : Nat) : Int := (p^i)^j * u j

def qop (p a : Int) (i : Nat) (f : Nat → Int) := op (a*p^i) (p^3*(p^i)^2) f

def chain (p a : Int) (f : Nat → Int) :=
  qop p a 3 (qop p a 2 (qop p a 1 (qop p a 0 f)))

theorem op_comm (a b c d : Int) (f : Nat → Int) :
    op a b (op c d f) = op c d (op a b f) := by
  funext j
  simp only [op]
  grind

theorem op_zero (a b : Int) : op a b (fun _ => 0) = fun _ => 0 := by
  funext j; simp [op]

theorem op_lin (a b c d : Int) (f g : Nat → Int) :
    op a b (fun j => c*f j+d*g j) = fun j => c*op a b f j+d*op a b g j := by
  funext j; simp only [op]; grind

theorem qop_annihilates (p a : Int) (i : Nat) (u : Nat → Int)
    (hu : ∀ j, u (j+2) = a*u (j+1)-p^3*u j) :
    qop p a i (term p i u) = fun _ => 0 := by
  funext j
  simp only [qop, op, term, Int.pow_succ (n := j+1), Int.pow_succ (n := j)]
  rw [hu j]
  grind

theorem qop_comm (p a : Int) (i h : Nat) (f : Nat → Int) :
    qop p a i (qop p a h f) = qop p a h (qop p a i f) := by
  exact op_comm _ _ _ _ _

theorem qop_zero (p a : Int) (i : Nat) : qop p a i (fun _ => 0) = fun _ => 0 := by
  exact op_zero _ _

theorem chain_ann0 (p a : Int) (u : Nat → Int)
    (hu : ∀ j, u (j+2) = a*u (j+1)-p^3*u j) :
    chain p a (term p 0 u) = fun _ => 0 := by
  unfold chain
  rw [qop_annihilates _ _ _ _ hu]
  simp only [qop_zero]

theorem chain_ann1 (p a : Int) (u : Nat → Int)
    (hu : ∀ j, u (j+2) = a*u (j+1)-p^3*u j) :
    chain p a (term p 1 u) = fun _ => 0 := by
  unfold chain
  rw [qop_comm p a 1 0, qop_annihilates _ _ _ _ hu]
  simp only [qop_zero]

theorem chain_ann2 (p a : Int) (u : Nat → Int)
    (hu : ∀ j, u (j+2) = a*u (j+1)-p^3*u j) :
    chain p a (term p 2 u) = fun _ => 0 := by
  unfold chain
  rw [qop_comm p a 2 1, qop_comm p a 2 0, qop_annihilates _ _ _ _ hu]
  simp only [qop_zero]

theorem chain_ann3 (p a : Int) (u : Nat → Int)
    (hu : ∀ j, u (j+2) = a*u (j+1)-p^3*u j) :
    chain p a (term p 3 u) = fun _ => 0 := by
  unfold chain
  rw [qop_comm p a 3 2, qop_comm p a 3 1, qop_comm p a 3 0,
    qop_annihilates _ _ _ _ hu]
  simp only [qop_zero]

theorem chain_lin (p a c d : Int) (f g : Nat → Int) :
    chain p a (fun j => c*f j+d*g j) = fun j => c*chain p a f j+d*chain p a g j := by
  unfold chain qop
  simp only [op_lin]

theorem term_pow (p : Int) (i : Nat) (u : Nat → Int) (j : Nat) :
    term p i u j = (p^j)^i*u j := by
  unfold term
  rw [← Int.pow_mul, Nat.mul_comm, Int.pow_mul]

theorem chain_cubic (p a : Int) (u : Nat → Int)
    (hu : ∀ j, u (j+2) = a*u (j+1)-p^3*u j) :
    chain p a (fun j => (p^j-1)^3*u j) = fun _ => 0 := by
  have he : (fun j => (p^j-1)^3*u j) = fun j =>
      1*(1*term p 3 u j + (-3)*term p 2 u j) +
      1*(3*term p 1 u j + (-1)*term p 0 u j) := by
    funext j
    simp only [term_pow, Int.pow_zero, Int.pow_one]
    grind
  rw [he, chain_lin, chain_lin, chain_lin, chain_ann0 _ _ _ hu, chain_ann1 _ _ _ hu,
    chain_ann2 _ _ _ hu, chain_ann3 _ _ _ hu]
  funext j; simp

-- The action of an arbitrary quadratic on polynomial-in-p^j sequences.
def evalFrom (p : Int) (i : Nat) (cs : List Int) (j : Nat) : Int :=
  match cs with
  | [] => 0
  | c::cs => c*(p^i)^j+evalFrom p (i+1) cs j

def coeffOp (p a b : Int) (i : Nat) (cs : List Int) : List Int :=
  match cs with
  | [] => []
  | c::cs => c*((p^i)^2-a*p^i+b)::coeffOp p a b (i+1) cs

theorem evalFrom_eq (p : Int) (i : Nat) (cs : List Int) (j : Nat) :
    evalFrom p i cs j = (p^i)^j*evalI cs (p^j) := by
  induction cs generalizing i with
  | nil => simp [evalFrom, evalI]
  | cons c cs ih =>
    simp only [evalFrom, evalI, ih]
    rw [Int.pow_succ (n := i), Int.mul_pow]
    grind

theorem evalFrom_zero (p : Int) (cs : List Int) (j : Nat) :
    evalFrom p 0 cs j = evalI cs (p^j) := by simp [evalFrom_eq, Int.one_pow]

theorem op_evalFrom (p a b : Int) (cs : List Int) (i : Nat) :
    op a b (evalFrom p i cs) = evalFrom p i (coeffOp p a b i cs) := by
  induction cs generalizing i with
  | nil => exact op_zero _ _
  | cons c cs ih =>
    have he : evalFrom p i (c::cs) = fun j => c*(p^i)^j+1*evalFrom p (i+1) cs j := by
      funext j; simp [evalFrom]
    rw [he, op_lin, ih]
    funext j
    simp only [op, coeffOp, evalFrom, Int.pow_succ (n := j+1), Int.pow_succ (n := j)]
    grind

theorem op_evalI (p a b : Int) (cs : List Int) :
    op a b (fun j => evalI cs (p^j)) = fun j => evalI (coeffOp p a b 0 cs) (p^j) := by
  have h1 : (fun j => evalI cs (p^j)) = evalFrom p 0 cs := by funext j; exact (evalFrom_zero _ _ _).symm
  rw [h1, op_evalFrom]
  funext j; exact evalFrom_zero _ _ _

-- No integer monomial eigenvalue is a root of a weight-three quadratic,
-- including the repeated-root case. All factors are strictly positive.
theorem weight_factor_pos (p a : Int) (hp : 1 < p) (ha : a^2 ≤ 4*p^3) (i r : Nat) :
    0 < (p^i)^2 - (a*p^r)*p^i + p^3*(p^r)^2 := by
  let x := p^i
  let y := p^r
  have hx : 0 < x := Int.pow_pos (by omega)
  have hy : 0 < y := Int.pow_pos (by omega)
  have he : 4*(x^2-a*y*x+p^3*y^2) = (2*x-a*y)^2+(4*p^3-a^2)*y^2 := by grind
  have hs : 0 ≤ (2*x-a*y)^2 := Int.sq_nonneg _
  have hd : 0 ≤ (4*p^3-a^2)*y^2 := Int.mul_nonneg (by omega) (Int.sq_nonneg _)
  have hn : 0 ≤ x^2-a*y*x+p^3*y^2 := by omega
  change 0 < x^2-a*y*x+p^3*y^2
  by_cases hnpos : 0 < x^2-a*y*x+p^3*y^2
  · exact hnpos
  exfalso
  have hz : x^2-a*y*x+p^3*y^2 = 0 := by omega
  have hzero : (2*x-a*y)^2 = 0 := by omega
  have hxy : 2*x-a*y = 0 := by
    by_cases h : 2*x-a*y=0
    · exact h
    exact False.elim ((Int.pow_ne_zero (m:=2) h) hzero)
  have hpow : x^2 = p^3*y^2 := by grind
  dsimp [x,y] at hpow
  rw [← Int.pow_mul, ← Int.pow_mul, ← Int.pow_add] at hpow
  have hinj : i*2 = 3+r*2 := by
    by_cases h : i*2 = 3+r*2
    · exact h
    have hl : i*2 < 3+r*2 ∨ 3+r*2 < i*2 := by omega
    rcases hl with hlt | hlt
    · have hltp := Int.pow_lt_pow_of_lt hp hlt
      omega
    · have hltp := Int.pow_lt_pow_of_lt hp hlt
      omega
  omega

-- Zero on an unbounded geometric progression implies every coefficient is zero.
theorem power_gt_index (p : Int) (hp : 1 < p) (j : Nat) : (j : Int) < p^j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Int.pow_succ]
    have hj : 0 < p^j := Int.pow_pos (by omega)
    have hmul := Int.mul_nonneg (a:=p^j) (b:=p-2) (by omega) (by omega)
    have he : p^j*p ≥ 2*p^j := by grind
    omega

def allZero : List Int → Prop
  | [] => True
  | c::cs => c=0 ∧ allZero cs

theorem zero_coeff_of_eventual (p : Int) (hp : 1 < p) (cs : List Int) (J : Nat)
    (h : ∀ j : Nat, J ≤ j → evalI cs (p^j) = 0) : allZero cs := by
  induction cs with
  | nil => trivial
  | cons c cs ih =>
    let j := J+c.natAbs+1
    have hj : J ≤ j := by dsimp [j]; omega
    have he := h j hj
    simp only [evalI] at he
    have hd : p^j ∣ c := ⟨-evalI cs (p^j), by grind⟩
    have hc : c=0 := by
      by_cases hc : c=0
      · exact hc
      exfalso
      have hd' : p^j ∣ (c.natAbs : Int) := Int.dvd_natAbs.mpr hd
      have hpos : (0 : Int) < c.natAbs := by omega
      have hbound := Int.le_of_dvd hpos hd'
      have hpj := power_gt_index p hp j
      have hjbig : c.natAbs < j := by dsimp [j]; omega
      omega
    refine ⟨hc, ih ?_⟩
    intro k hk
    have hh := h k hk
    simp only [evalI, hc, Int.zero_add] at hh
    exact (Int.mul_eq_zero.mp hh).resolve_left (Int.pow_ne_zero (by omega))

theorem coeffOp_reflect_zero (p a b : Int) (cs : List Int) (i : Nat)
    (h : ∀ n : Nat, (p^n)^2-a*p^n+b ≠ 0)
    (hz : allZero (coeffOp p a b i cs)) : allZero cs := by
  induction cs generalizing i with
  | nil => trivial
  | cons c cs ih =>
    change c*((p^i)^2-a*p^i+b)=0 ∧ allZero (coeffOp p a b (i+1) cs) at hz
    exact ⟨(Int.mul_eq_zero.mp hz.1).resolve_right (h i), ih _ hz.2⟩

theorem allZero_eval (cs : List Int) (h : allZero cs) (x : Int) : evalI cs x=0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    change c=0 ∧ allZero cs at h
    simp [evalI, h.1, ih h.2]

theorem op_congr_eventual (a b : Int) (f g : Nat → Int) (J : Nat)
    (h : ∀ j : Nat, J ≤ j → f j=g j) :
    ∀ j : Nat, J ≤ j → op a b f j=op a b g j := by
  intro j hj
  unfold op
  rw [h j hj, h (j+1) (by omega), h (j+2) (by omega)]

def cq (p a : Int) (r : Nat) (cs : List Int) :=
  coeffOp p (a*p^r) (p^3*(p^r)^2) 0 cs

def cchain (p a : Int) (cs : List Int) := cq p a 3 (cq p a 2 (cq p a 1 (cq p a 0 cs)))

theorem chain_poly (p a : Int) (cs : List Int) :
    chain p a (fun j => evalI cs (p^j)) = fun j => evalI (cchain p a cs) (p^j) := by
  unfold chain qop cchain cq
  simp only [op_evalI]

theorem chain_congr_eventual (p a : Int) (f g : Nat → Int) (J : Nat)
    (h : ∀ j : Nat, J ≤ j → f j=g j) :
    ∀ j : Nat, J ≤ j → chain p a f j=chain p a g j := by
  unfold chain qop
  exact op_congr_eventual _ _ _ _ _ (op_congr_eventual _ _ _ _ _ (op_congr_eventual _ _ _ _ _ (op_congr_eventual _ _ _ _ _ h)))

theorem cq_reflect_zero (p a : Int) (hp : 1 < p) (ha : a^2 ≤ 4*p^3) (r : Nat) (cs : List Int)
    (hz : allZero (cq p a r cs)) : allZero cs := by
  apply coeffOp_reflect_zero p (a*p^r) (p^3*(p^r)^2) cs 0 _ hz
  intro i
  have hh := weight_factor_pos p a hp ha i r
  omega

theorem recurrence_no_eventual_zero (p a : Int) (hp : 1 < p) (u : Nat → Int)
    (hu : ∀ j, u (j+2)=a*u (j+1)-p^3*u j) (hu0 : u 0 ≠ 0) (J : Nat) :
    ¬ ∀ j : Nat, J ≤ j → u j=0 := by
  intro h
  have hp3 : p^3 ≠ 0 := Int.pow_ne_zero (by omega)
  have hz : ∀ j : Nat, u j=0 ∧ u (j+1)=0 := by
    intro j
    by_cases hj : J ≤ j
    · exact ⟨h _ hj, h _ (by omega)⟩
    · have hback : ∀ n : Nat, ∀ k : Nat, k+n=J → u k=0 ∧ u (k+1)=0 := by
        intro n
        induction n with
        | zero => intro k hk; exact ⟨h _ (by omega), h _ (by omega)⟩
        | succ n ih =>
          intro k hk
          obtain ⟨h1,h2⟩ := ih (k+1) (by omega)
          have he := hu k
          have he2 : p^3*u k=0 := by rw [h1, h2] at he; grind
          exact ⟨(Int.mul_eq_zero.mp he2).resolve_left hp3,h1⟩
      exact hback (J-j) j (by omega)
  exact hu0 (hz 0).1

-- Main algebraic theorem. The recurrence and weight bound are precisely the
-- hypotheses supplied by a two-dimensional pure weight-three Frobenius space.
theorem no_eventual_integer (p a : Int) (hp : 1 < p) (ha : a^2 ≤ 4*p^3)
    (u : Nat → Int) (hu : ∀ j, u (j+2)=a*u (j+1)-p^3*u j) (hu0 : u 0 ≠ 0)
    (cs : List Int) (J : Nat) :
    ¬ ∀ j : Nat, J ≤ j → (p^j-1)^3*u j = evalI cs (p^j) := by
  intro h
  have hchain := chain_congr_eventual p a (fun j => (p^j-1)^3*u j) (fun j => evalI cs (p^j)) J h
  rw [chain_cubic p a u hu, chain_poly] at hchain
  have hz : allZero (cchain p a cs) := zero_coeff_of_eventual p hp _ J (fun j hj => (hchain j hj).symm)
  unfold cchain at hz
  have hcs := cq_reflect_zero p a hp ha 0 cs (cq_reflect_zero p a hp ha 1 _ (cq_reflect_zero p a hp ha 2 _ (cq_reflect_zero p a hp ha 3 _ hz)))
  apply recurrence_no_eventual_zero p a hp u hu hu0 (J+1)
  intro j hj
  have he := h j (by omega)
  rw [allZero_eval cs hcs] at he
  have hpow := power_gt_index p hp j
  have hbase : p^j-1 ≠ 0 := by omega
  exact (Int.mul_eq_zero.mp he).resolve_left (Int.pow_ne_zero hbase)

end PSD8

namespace PSD8

def subCoeffs : List Int → List Int → List Int
  | [], ds => ds.map (fun d => -d)
  | cs, [] => cs
  | c::cs, d::ds => (c-d)::subCoeffs cs ds

theorem evalI_scale (cs : List Int) (d x : Int) :
    evalI (cs.map (fun c => d*c)) x = d*evalI cs x := by
  induction cs with
  | nil => simp [evalI]
  | cons c cs ih =>
    simp only [List.map_cons, evalI]
    rw [ih]
    grind

theorem evalI_sub (cs ds : List Int) (x : Int) :
    evalI (subCoeffs cs ds) x = evalI cs x-evalI ds x := by
  induction cs generalizing ds with
  | nil =>
    simp only [subCoeffs, evalI]
    have he : ds.map (fun d => -d) = ds.map (fun d => (-1)*d) := by simp
    rw [he, evalI_scale]
    grind
  | cons c cs ih =>
    cases ds with
    | nil => simp [subCoeffs, evalI]
    | cons d ds => simp only [subCoeffs, evalI, ih]; grind

theorem rat_den_mul (c : Rat) : ((c.den : Int) : Rat)*c = (c.num : Rat) := by
  have hd : ((c.den : Int) : Rat) ≠ 0 := by simp [c.den_nz]
  have he : c = (c.num : Rat) / ((c.den : Int) : Rat) := by
    simpa only [Rat.divInt_eq_div] using (Rat.num_divInt_den c).symm
  calc
    ((c.den : Int) : Rat)*c = c*((c.den : Int) : Rat) := Rat.mul_comm _ _
    _ = (c.num : Rat) / ((c.den : Int) : Rat) * ((c.den : Int) : Rat) := congrArg (fun z => z*((c.den : Int) : Rat)) he
    _ = (c.num : Rat) := Rat.div_mul_cancel hd

theorem clear_denominators (cs : List Rat) :
    ∃ D : Int, D ≠ 0 ∧ ∃ zs : List Int, ∀ x : Int,
      (D : Rat)*evalR cs (x : Rat) = (evalI zs x : Rat) := by
  induction cs with
  | nil => exact ⟨1, by decide, [], by simp [evalR, evalI]⟩
  | cons c cs ih =>
    obtain ⟨D,hD,zs,hzs⟩ := ih
    let d : Int := c.den
    have hd : d ≠ 0 := by simp [d, c.den_nz]
    refine ⟨D*d, Int.mul_ne_zero hD hd, D*c.num :: zs.map (fun z => d*z), ?_⟩
    intro x
    simp only [evalR, evalI, evalI_scale, Rat.intCast_mul, Rat.intCast_add]
    have hc : (d : Rat)*c = (c.num : Rat) := rat_den_mul c
    have hz := hzs x
    grind

-- The exact count formula has integer polynomial part B and a nonzero
-- cubic prefactor multiplying the weight-three recurrence. Both signs of
-- the finite-field square class are covered by arbitrary B.
theorem no_eventual_count (p a : Int) (hp : 1 < p) (ha : a^2 ≤ 4*p^3)
    (u : Nat → Int) (hu : ∀ j, u (j+2)=a*u (j+1)-p^3*u j) (hu0 : u 0 ≠ 0)
    (T : Nat → Nat) (B : List Int)
    (hT : ∀ j : Nat, j > 0 → 128*(T j : Int) = evalI B (p^j)-(p^j-1)^3*u j)
    (cs : List Rat) (J : Nat) :
    ¬ ∀ j : Nat, J ≤ j → (T j : Rat) = evalR cs ((p^j : Int) : Rat) := by
  intro h
  obtain ⟨D,hD,zs,hzs⟩ := clear_denominators cs
  let v : Nat → Int := fun j => D*u j
  have hv : ∀ j, v (j+2)=a*v (j+1)-p^3*v j := by
    intro j; dsimp [v]; rw [hu j]; grind
  have hv0 : v 0 ≠ 0 := Int.mul_ne_zero hD hu0
  let coeffs := subCoeffs (B.map (fun c => D*c)) (zs.map (fun z => 128*z))
  apply no_eventual_integer p a hp ha v hv hv0 coeffs (J+1)
  intro j hj
  have hRat := h j (by omega)
  have hZ := hzs (p^j)
  rw [← hRat] at hZ
  have hI : D*(T j : Int)=evalI zs (p^j) := by
    apply Rat.intCast_inj.mp
    simpa only [Rat.intCast_mul, Rat.intCast_natCast] using hZ
  have hC := hT j (by omega)
  dsimp [coeffs,v]
  rw [evalI_sub, evalI_scale, evalI_scale]
  grind

theorem power_gt_one (p : Int) (hp : 1 < p) (t : Nat) (ht : 0 < t) : 1 < p^t := by
  have ht' := Int.pow_lt_pow_of_lt hp ht
  simpa only [Int.pow_zero] using ht'

-- A literal period-indexed rational coefficient formulation of Conjecture 4.31.
-- It suffices that the even-exponent exact count formula and the Frobenius
-- weight/recurrence identities hold, since one can take even multiples of t.
theorem no_quasipolynomial (p : Int) (hp : 1 < p) (u : Nat → Int) (hu0 : u 0 ≠ 0)
    (T : Nat → Nat)
    (hT : ∀ k : Nat, k>0 → 2 ∣ k → 128*(T k : Int)=evalI plusCoeffs (p^k)-(p^k-1)^3*u k)
    (hWeight : ∀ t : Nat, t>0 → (u t)^2 ≤ 4*(p^t)^3)
    (hRec : ∀ t : Nat, t>0 → ∀ j : Nat,
      u ((j+2)*t)=u t*u ((j+1)*t)-(p^t)^3*u (j*t)) :
    ¬ ∃ t : Nat, t>0 ∧ ∃ g : Nat → List Rat, ∀ k : Nat, k>0 →
        (T k : Rat)=evalR (g (k%t)) ((p^k : Int) : Rat) := by
  intro h
  obtain ⟨t,ht,g,hg⟩ := h
  let step := 2*t
  let P := p^step
  let v : Nat → Int := fun j => u (j*step)
  let C : Nat → Nat := fun j => T (j*step)
  have hstep : step>0 := by dsimp [step]; omega
  have hP : 1 < P := power_gt_one p hp step hstep
  have hw : (u step)^2 ≤ 4*P^3 := hWeight step hstep
  have hv : ∀ j, v (j+2)=u step*v (j+1)-P^3*v j := hRec step hstep
  have hv0 : v 0 ≠ 0 := by simpa [v] using hu0
  have hPow (j : Nat) : p^(j*step)=P^j := by dsimp [P]; rw [← Int.pow_mul, Nat.mul_comm]
  have hC : ∀ j : Nat, j>0 → 128*(C j : Int)=evalI plusCoeffs (P^j)-(P^j-1)^3*v j := by
    intro j hj
    have hk : j*step>0 := Nat.mul_pos hj hstep
    have hd : 2 ∣ j*step := ⟨j*t, by dsimp [step]; grind⟩
    have he := hT (j*step) hk hd
    rw [hPow] at he
    exact he
  apply no_eventual_count P (u step) hP hw v hv hv0 C plusCoeffs hC (g 0) 1
  intro j hj
  have hk : j*step>0 := Nat.mul_pos (by omega) hstep
  have hd : t ∣ j*step := ⟨2*j, by dsimp [step]; grind⟩
  have he := hg (j*step) hk
  rw [Nat.mod_eq_zero_of_dvd hd, hPow] at he
  exact he

end PSD8

#print axioms PSD8.plus_expansion
#print axioms PSD8.minus_expansion
#print axioms PSD8.split_n3
#print axioms PSD8.nonsplit_n3
#print axioms PSD8.full_second_moment
#print axioms PSD8.weight_factor_pos
#print axioms PSD8.no_eventual_integer
#print axioms PSD8.no_eventual_count
#print axioms PSD8.no_quasipolynomial
#check PSD8.no_quasipolynomial
