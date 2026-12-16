import Std

/-! Rational finite polynomial and interpolation semantics for Martin--Stasinski
Q4. Coefficients in ascending order, no assumed normal form. This file
establishes exact interpolation, PGF semantics and exact paired fixed points.
The analytic quantitative degree and coefficient-norm bounds are in the review. -/
namespace MinimaxInterp45

abbrev Poly := List Rat

def ev : Poly → Rat → Rat
  | [], _ => 0
  | a::p,x => a+x*ev p x

def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::padd p q

def scale (c : Rat) (p : Poly) : Poly := p.map (fun x => c*x)

def lin (z : Rat) (p : Poly) : Poly := padd (scale (-z) p) (0::p)

def prodLin (zs : List Rat) : Poly := zs.foldr lin [1]

def basis (zs : List Rat) (z : Rat) : Poly :=
  let p := prodLin (zs.filter (· != z))
  scale ((ev p z)⁻¹) p

def interp (zs : List Rat) (v : Rat → Rat) : Poly :=
  zs.foldr (fun z p => padd (scale (v z) (basis zs z)) p) []

theorem ev_add (p q : Poly) (x : Rat) : ev (padd p q) x = ev p x+ev q x := by
  induction p generalizing q with
  | nil => simp [padd,ev,Rat.zero_add]
  | cons a p ih =>
    cases q with
    | nil => simp [padd,ev,Rat.add_zero]
    | cons b q =>
      simp only [padd,ev,ih]
      grind

theorem ev_scale (c : Rat) (p : Poly) (x : Rat) : ev (scale c p) x = c*ev p x := by
  induction p with
  | nil => simp [scale,ev]
  | cons a p ih =>
    simp only [scale,List.map_cons,ev] at ih ⊢
    grind

theorem ev_lin (z : Rat) (p : Poly) (x : Rat) : ev (lin z p) x = (x-z)*ev p x := by
  simp only [lin,ev_add,ev_scale,ev]
  grind

theorem ev_prodLin (zs : List Rat) (x : Rat) :
    ev (prodLin zs) x = (zs.map fun z => x-z).prod := by
  induction zs with
  | nil => simp [prodLin,ev,Rat.add_zero]
  | cons z zs ih =>
    simp only [prodLin,List.foldr_cons,List.map_cons,List.prod_cons] at ih ⊢
    rw [ev_lin,ih]

theorem prodLin_zero (zs : List Rat) (z : Rat) (h : z ∈ zs) : ev (prodLin zs) z = 0 := by
  induction zs with
  | nil => simp at h
  | cons a zs ih =>
    simp only [prodLin,List.foldr_cons] at ih ⊢
    rw [ev_lin]
    rcases List.mem_cons.mp h with e|e
    · subst a; simp [Rat.sub_self]
    · rw [ih e,Rat.mul_zero]

theorem prodLin_nonzero (zs : List Rat) (z : Rat) (h : z ∉ zs) : ev (prodLin zs) z ≠ 0 := by
  induction zs with
  | nil => simp [prodLin,ev,Rat.add_zero]
  | cons a zs ih =>
    simp only [prodLin,List.foldr_cons] at ih ⊢
    rw [ev_lin]
    intro H
    rw [Rat.mul_eq_zero] at H
    rcases H with h1|h2
    · have he : z=a := by grind
      exact h (List.mem_cons.mpr (Or.inl he))
    · exact ih (fun hz => h (List.mem_cons.mpr (Or.inr hz))) h2

theorem basis_self (zs : List Rat) (z : Rat) : ev (basis zs z) z = 1 := by
  have hn : z ∉ zs.filter (· != z) := by simp
  have H := prodLin_nonzero _ z hn
  unfold basis
  rw [ev_scale]
  exact Rat.inv_mul_cancel _ H

theorem basis_other (zs : List Rat) (z w : Rat) (hw : w ∈ zs) (hn : w ≠ z) :
    ev (basis zs z) w = 0 := by
  have H : w ∈ zs.filter (· != z) := by simp [hw,hn]
  unfold basis
  rw [ev_scale,prodLin_zero _ _ H,Rat.mul_zero]

-- The fixed basis depends on the full node set, not just the current tail.
theorem interp_fold_eval (all zs : List Rat) (v : Rat → Rat) (z : Rat)
    (nd : zs.Nodup) (hzAll : z ∈ all) :
    ev (zs.foldr (fun w p => padd (scale (v w) (basis all w)) p) []) z =
      (if z ∈ zs then v z else 0) := by
  induction zs with
  | nil => simp [ev]
  | cons w zs ih =>
    have hnd := List.nodup_cons.mp nd
    simp only [List.foldr_cons,ev_add,ev_scale]
    rw [ih hnd.2]
    by_cases hz : z=w
    · subst w
      rw [basis_self]
      simp [hnd.1,Rat.mul_one,Rat.add_zero]
    · rw [basis_other _ _ _ hzAll hz,Rat.mul_zero,Rat.zero_add]
      simp [List.mem_cons,hz]

theorem interp_at (zs : List Rat) (v : Rat → Rat) (z : Rat)
    (nd : zs.Nodup) (hz : z ∈ zs) : ev (interp zs v) z = v z := by
  unfold interp
  rw [interp_fold_eval zs zs v z nd hz]
  simp [hz]

def coeff (p : Poly) (i : Nat) : Rat := (p[i]?).getD 0

theorem coeff_nil (i : Nat) : coeff [] i = 0 := by simp [coeff]

theorem coeff_cons_zero (a : Rat) (p : Poly) : coeff (a::p) 0 = a := rfl

theorem coeff_cons_succ (a : Rat) (p : Poly) (i : Nat) : coeff (a::p) (i+1) = coeff p i := rfl

theorem coeff_add (p q : Poly) (i : Nat) : coeff (padd p q) i = coeff p i+coeff q i := by
  induction p generalizing q i with
  | nil => simp [padd,coeff_nil,Rat.zero_add]
  | cons a p ih =>
    cases q with
    | nil => simp [padd,coeff_nil,Rat.add_zero]
    | cons b q =>
      cases i with
      | zero => rfl
      | succ i => simp only [padd,coeff_cons_succ]; exact ih q i

theorem coeff_scale (c : Rat) (p : Poly) (i : Nat) : coeff (scale c p) i = c*coeff p i := by
  induction p generalizing i with
  | nil => simp [scale,coeff_nil]
  | cons a p ih =>
    cases i with
    | zero => rfl
    | succ i => simp only [scale,List.map_cons,coeff_cons_succ]; exact ih i

theorem coeff_zero_of_len (p : Poly) (i : Nat) (h : p.length ≤ i) : coeff p i = 0 := by
  simp [coeff,List.getElem?_eq_none_iff.mpr h]

theorem ev_zero (p : Poly) : ev p 0 = coeff p 0 := by
  cases p <;> simp [ev,coeff,Rat.zero_mul,Rat.add_zero]

theorem ev_one (p : Poly) : ev p 1 = p.sum := by
  induction p with
  | nil => simp [ev]
  | cons a p ih => simp [ev,ih,Rat.one_mul]

theorem padd_len (p q : Poly) : (padd p q).length = max p.length q.length := by
  induction p generalizing q with
  | nil => simp [padd]
  | cons a p ih =>
    cases q with
    | nil => simp [padd]
    | cons b q => simp [padd,ih,Nat.succ_max_succ]

theorem scale_len (c : Rat) (p : Poly) : (scale c p).length = p.length := by simp [scale]

theorem lin_len (z : Rat) (p : Poly) : (lin z p).length = p.length+1 := by
  simp [lin,padd_len,scale_len]

theorem prodLin_len (zs : List Rat) : (prodLin zs).length = zs.length+1 := by
  induction zs with
  | nil => simp [prodLin]
  | cons a zs ih => simp only [prodLin,List.foldr_cons,List.length_cons] at ih ⊢; rw [lin_len,ih]

theorem basis_len (zs : List Rat) (z : Rat) : (basis zs z).length ≤ zs.length+1 := by
  unfold basis
  rw [scale_len,prodLin_len]
  have := List.length_filter_le (· != z) zs
  omega

theorem interp_fold_len (all zs : List Rat) (v : Rat → Rat) :
    (zs.foldr (fun z p => padd (scale (v z) (basis all z)) p) []).length ≤ all.length+1 := by
  induction zs with
  | nil => simp
  | cons a zs ih =>
    simp only [List.foldr_cons,padd_len,scale_len,Nat.max_le]
    exact ⟨basis_len all a,ih⟩

theorem interp_len (zs : List Rat) (v : Rat → Rat) : (interp zs v).length ≤ zs.length+1 :=
  interp_fold_len zs zs v

-- All coefficient bounds are over exact rationals.
def norm (p : Poly) : Rat := (p.map Rat.abs).sum

theorem abs_triangle (a b : Rat) : (a+b).abs ≤ a.abs+b.abs := by
  unfold Rat.abs
  split <;> split <;> split <;> grind

theorem abs_mul (a b : Rat) : (a*b).abs = a.abs*b.abs := by
  rcases Rat.le_total (a:=0) (b:=a) with ha|ha <;> rcases Rat.le_total (a:=0) (b:=b) with hb|hb
  · rw [Rat.abs_of_nonneg ha,Rat.abs_of_nonneg hb,Rat.abs_of_nonneg (Rat.mul_nonneg ha hb)]
  · have H : a*b ≤ 0 := by
      have := Rat.mul_le_mul_of_nonneg_left hb ha
      grind
    rw [Rat.abs_of_nonneg ha,Rat.abs_of_nonpos hb,Rat.abs_of_nonpos H]
    grind
  · have H : a*b ≤ 0 := by
      have := Rat.mul_le_mul_of_nonneg_right ha hb
      grind
    rw [Rat.abs_of_nonpos ha,Rat.abs_of_nonneg hb,Rat.abs_of_nonpos H]
    grind
  · have H : 0 ≤ a*b := by
      have H' := Rat.mul_nonneg (show 0 ≤ -a by grind) (show 0 ≤ -b by grind)
      grind
    rw [Rat.abs_of_nonpos ha,Rat.abs_of_nonpos hb,Rat.abs_of_nonneg H]
    grind

theorem norm_nonneg (p : Poly) : 0 ≤ norm p := by
  induction p with
  | nil => simp [norm]
  | cons a p ih => simp only [norm,List.map_cons,List.sum_cons] at ih ⊢; exact Rat.add_nonneg Rat.abs_nonneg ih

theorem coeff_norm (p : Poly) (i : Nat) : (coeff p i).abs ≤ norm p := by
  induction p generalizing i with
  | nil => simp [coeff_nil,norm]
  | cons a p ih =>
    have hp := norm_nonneg p
    cases i with
    | zero => simp only [coeff_cons_zero,norm,List.map_cons,List.sum_cons] at *; grind
    | succ i =>
      have H := ih i
      have Ha : 0 ≤ a.abs := Rat.abs_nonneg
      simp only [coeff_cons_succ,norm,List.map_cons,List.sum_cons] at *
      grind

def basisMass (all zs : List Rat) : Rat := (zs.map fun z => norm (basis all z)).sum

theorem basisMass_nonneg (all zs : List Rat) : 0 ≤ basisMass all zs := by
  induction zs with
  | nil => simp [basisMass]
  | cons a zs ih => simp only [basisMass,List.map_cons,List.sum_cons] at ih ⊢; exact Rat.add_nonneg (norm_nonneg _) ih

theorem interp_fold_bound (all zs : List Rat) (v : Rat → Rat) (delta : Rat) (i : Nat)
    (_hd : 0 ≤ delta) (hv : ∀ z ∈ zs, (v z).abs ≤ delta) :
    (coeff (zs.foldr (fun z p => padd (scale (v z) (basis all z)) p) []) i).abs ≤
      delta*basisMass all zs := by
  induction zs with
  | nil => simp [coeff_nil,basisMass]
  | cons a zs ih =>
    have htail := ih (fun z hz => hv z (List.mem_cons.mpr (Or.inr hz)))
    have ha := hv a (List.mem_cons.mpr (Or.inl rfl))
    have hb := coeff_norm (basis all a) i
    have hb0 := norm_nonneg (basis all a)
    have hab := Rat.mul_le_mul_of_nonneg_right ha hb0
    have hab' := Rat.mul_le_mul_of_nonneg_left hb (show 0 ≤ (v a).abs from Rat.abs_nonneg)
    have hs : ((v a)*coeff (basis all a) i).abs ≤ delta*norm (basis all a) := by
      rw [abs_mul]
      exact Rat.le_trans hab' hab
    simp only [List.foldr_cons,coeff_add,coeff_scale,basisMass,List.map_cons,List.sum_cons] at *
    exact Rat.le_trans (abs_triangle _ _) (by grind)

theorem interp_bound (zs : List Rat) (v : Rat → Rat) (delta : Rat) (i : Nat)
    (hd : 0 ≤ delta) (hv : ∀ z ∈ zs, (v z).abs ≤ delta) :
    (coeff (interp zs v) i).abs ≤ delta*basisMass zs zs :=
  interp_fold_bound zs zs v delta i hd hv

-- Geometric involution and the finite distribution obtained by putting the
-- entire geometric tail at the last allowed support point.
def geom (x : Rat) : Rat := x/(2-x)
def refl (x : Rat) : Rat := 1-geom x

def tailPoly : Nat → Poly
  | 0 => [1]
  | n+1 => (1/2)::scale (1/2) (tailPoly n)

def trunc (n : Nat) : Poly := 0::tailPoly n

theorem tail_len (n : Nat) : (tailPoly n).length = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [tailPoly,scale_len,ih]

theorem trunc_len (n : Nat) : (trunc n).length = n+2 := by simp [trunc,tail_len]

theorem trunc_one (n : Nat) : ev (trunc n) 1 = 1 := by
  have H : ev (tailPoly n) 1 = 1 := by
    induction n with
    | zero => simp [tailPoly,ev,Rat.add_zero]
    | succ n ih => simp only [tailPoly,ev,ev_scale,ih]; grind
  simp [trunc,ev,H,Rat.zero_add]

theorem tail_coeff_lower (n i : Nat) (hi : i ≤ n) :
    (1/2 : Rat)^(i+1) ≤ coeff (tailPoly n) i := by
  induction n generalizing i with
  | zero =>
    have he : i=0 := by omega
    subst i
    simp [tailPoly,coeff,Rat.pow_one]
    grind
  | succ n ih =>
    cases i with
    | zero => simp [tailPoly,coeff,Rat.pow_one]
    | succ i =>
      simp only [tailPoly,coeff_cons_succ,coeff_scale]
      have H := ih i (by omega)
      have H' := Rat.mul_le_mul_of_nonneg_left H (show (0:Rat)≤1/2 by grind)
      rw [Rat.pow_succ (1/2 : Rat) (i+1),Rat.mul_comm] 
      exact H'

theorem trunc_coeff_lower (n i : Nat) (hi : 1 ≤ i) (h : i ≤ n+1) :
    (1/2 : Rat)^i ≤ coeff (trunc n) i := by
  cases i with
  | zero => omega
  | succ i => exact tail_coeff_lower n i (by omega)

theorem geom_rec (x : Rat) (hx : x ≤ 1) :
    (1/(2-x) : Rat) = 1/2 + x*(1/2)*(1/(2-x)) := by
  have hd : (2-x : Rat) ≠ 0 := by grind
  have H := Rat.div_mul_cancel (a := (1:Rat)) hd
  grind

theorem tail_error (n : Nat) (x : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    0 ≤ ev (tailPoly n) x - 1/(2-x) ∧
      ev (tailPoly n) x - 1/(2-x) ≤ (1/2:Rat)^n := by
  have hd : 0 < (2-x : Rat) := by grind
  have hdne := Rat.ne_of_gt hd
  have hinv := (Rat.inv_pos (a := 2-x)).mpr hd
  have Heq := Rat.div_mul_cancel (a := (1:Rat)) hdne
  have hg0 : 0 ≤ (1/(2-x) : Rat) := by
    rw [Rat.div_def,Rat.one_mul]
    exact Rat.le_of_lt hinv
  have hg1 : (1/(2-x) : Rat) ≤ 1 := by
    have H : (1/(2-x):Rat)*(2-x) ≤ 1*(2-x) := by rw [Heq,Rat.one_mul]; grind
    exact Rat.le_of_mul_le_mul_right H hd
  induction n with
  | zero => simp only [tailPoly,ev,Rat.mul_zero,Rat.add_zero,Rat.pow_zero]; grind
  | succ n ih =>
    have Hrec := geom_rec x hx1
    have He : ev (tailPoly (n+1)) x - 1/(2-x) = x*(1/2)*(ev (tailPoly n) x - 1/(2-x)) := by
      simp only [tailPoly,ev,ev_scale]
      grind
    rw [He,Rat.pow_succ]
    have hc : 0 ≤ x*(1/2) := Rat.mul_nonneg hx (by grind)
    have hc1 : x*(1/2) ≤ 1/2 := by
      have H := Rat.mul_le_mul_of_nonneg_right hx1 (show (0:Rat)≤1/2 by grind)
      simpa [Rat.one_mul] using H
    constructor
    · exact Rat.mul_nonneg hc ih.1
    · have h1 := Rat.mul_le_mul_of_nonneg_left ih.2 hc
      have h2 := Rat.mul_le_mul_of_nonneg_right hc1 (Rat.pow_nonneg (n:=n) (show (0:Rat)≤1/2 by grind))
      grind

theorem trunc_error (n : Nat) (x : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    (ev (trunc n) x-geom x).abs ≤ (1/2:Rat)^n := by
  have he := tail_error n x hx hx1
  have H : ev (trunc n) x-geom x = x*(ev (tailPoly n) x-1/(2-x)) := by
    simp only [trunc,ev,geom,Rat.div_def]
    grind
  rw [H,Rat.abs_of_nonneg (Rat.mul_nonneg hx he.1)]
  have h1 := Rat.mul_le_mul_of_nonneg_left he.2 hx
  have h2 := Rat.mul_le_mul_of_nonneg_right hx1 (Rat.pow_nonneg (n:=n) (show (0:Rat)≤1/2 by grind))
  grind

theorem refl_range (x : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1) : 0 ≤ refl x ∧ refl x ≤ 1 := by
  have hd : 0 < (2-x : Rat) := by grind
  have hinv := (Rat.inv_pos (a := 2-x)).mpr hd
  have hg0 : 0 ≤ geom x := by unfold geom; rw [Rat.div_def]; exact Rat.mul_nonneg hx (Rat.le_of_lt hinv)
  have H := Rat.div_mul_cancel (a := x) (Rat.ne_of_gt hd)
  have hg1 : geom x ≤ 1 := by
    have h : geom x*(2-x) ≤ 1*(2-x) := by unfold geom; rw [H,Rat.one_mul]; grind
    exact Rat.le_of_mul_le_mul_right h hd
  unfold refl
  grind

theorem refl_invol (x : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1) : refl (refl x) = x := by
  have hr := refl_range x hx hx1
  have hd : (2-x : Rat) ≠ 0 := by grind
  have hd2 : (2-refl x : Rat) ≠ 0 := by grind
  have H := Rat.div_mul_cancel (a := x) hd
  have H' := Rat.div_mul_cancel (a := refl x) hd2
  unfold refl geom at *
  grind


theorem half_pow_positive (n : Nat) : 0 < (1/2 : Rat)^n := Rat.pow_pos (by grind)

theorem half_pow_antitone (i j : Nat) (h : i ≤ j) : (1/2:Rat)^j ≤ (1/2:Rat)^i := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i
    exact Rat.le_refl
  | succ j ih =>
    by_cases h' : i≤j
    · have hstep := Rat.mul_le_mul_of_nonneg_left (show (1/2:Rat) ≤ 1 by grind) (Rat.le_of_lt (half_pow_positive j))
      rw [Rat.pow_succ]
      exact Rat.le_trans (by simpa using hstep) (ih h')
    · have he : i=j+1 := by omega
      rw [he]
      exact Rat.le_refl

theorem half_pow_times_succ (n : Nat) : ((n:Rat)+1)*(1/2:Rat)^n ≤ 1 := by
  induction n with
  | zero => simp [Rat.pow_zero,Rat.zero_add]
  | succ n ih =>
    have he : ((n+1:Nat):Rat) = (n:Rat)+1 := by grind
    change (((n+1:Nat):Rat)+1)*(1/2:Rat)^(n+1) ≤ 1
    rw [he,Rat.pow_succ]
    have hn0 : 0 ≤ (n:Rat) := Rat.natCast_nonneg
    have H := Rat.mul_le_mul_of_nonneg_right (show ((n:Rat)+2)*(1/2) ≤ (n:Rat)+1 by grind)
      (Rat.le_of_lt (half_pow_positive n))
    grind

theorem nat_above (x : Rat) (k : Nat) : ∃ n : Nat, k ≤ n ∧ x < (n:Rat)+1 := by
  let n := x.ceil.toNat+k
  have hi : x.ceil ≤ (x.ceil.toNat:Int) := by omega
  have hr := Rat.intCast_le_intCast.mpr hi
  rw [Rat.intCast_natCast] at hr
  have hc := Rat.le_ceil (x:=x)
  have hn : (x.ceil.toNat:Rat) ≤ (n:Rat) := Rat.natCast_le_natCast.mpr (by dsimp [n]; omega)
  have h := Rat.le_trans hc (Rat.le_trans hr hn)
  exact ⟨n,by dsimp [n]; omega,by grind⟩

-- A tail parameter whose approximation error times a finite interpolation
-- basis mass is smaller than the minimum of the low-degree coefficients.
theorem small_tail (M : Rat) (K : Nat) : ∃ n : Nat, K ≤ n ∧
    (1/2:Rat)^n*M < (1/2:Rat)^K := by
  let h := (1/2:Rat)^K
  have hh : 0 < h := half_pow_positive K
  obtain ⟨n,hn,hn'⟩ := nat_above (M/h) K
  have H := Rat.mul_lt_mul_of_pos_right hn' hh
  rw [Rat.div_mul_cancel (a:=M) (Rat.ne_of_gt hh)] at H
  have H1 := Rat.mul_lt_mul_of_pos_left H (half_pow_positive n)
  have H2 := Rat.mul_le_mul_of_nonneg_right (half_pow_times_succ n) (Rat.le_of_lt hh)
  exact ⟨n,hn,by grind⟩

-- Literal finite PGF: coefficient zero at degree zero, positive on every
-- supported degree, total mass one. No real-root-count assumption.
def PositivePGF (p : Poly) : Prop :=
  3 ≤ p.length ∧ coeff p 0 = 0 ∧
  (∀ i, 1 ≤ i → i < p.length → 0 < coeff p i) ∧ ev p 1 = 1

def R (p : Poly) (x : Rat) : Rat := 1-ev p x
def F (p : Poly) (x : Rat) : Rat := R p (R p x)

-- Exact interpolation of the geometric PGF at ANY finite set of rational
-- nodes in [0,1] containing both endpoints. All coefficients are strictly
-- positive on 1..degree; no unproved interpolation existence assumption.
theorem positive_interpolating_pgf_perturbed (zs : List Rat) (nd : zs.Nodup)
    (h0 : 0 ∈ zs) (h1 : 1 ∈ zs) (hr : ∀ z ∈ zs, 0 ≤ z ∧ z ≤ 1)
    (w : Rat → Rat) (hw0 : w 0 = 0) (hw1 : w 1 = 0)
    (hw : ∀ z ∈ zs, (w z).abs ≤ 1) :
    ∃ p : Poly, ∃ eps : Rat, PositivePGF p ∧ 0 < eps ∧
      ∀ z ∈ zs, ev p z = geom z+eps*w z := by
  let K := zs.length+1
  let M := basisMass zs zs
  obtain ⟨n,hn,hs⟩ := small_tail (2*M) K
  let eps := (1/2:Rat)^n
  have heps : 0 < eps := half_pow_positive n
  let v : Rat → Rat := fun z => geom z+eps*w z-ev (trunc n) z
  let q := interp zs v
  let p := padd (trunc n) q
  have hq : q.length ≤ K := interp_len zs v
  have hp : p.length = n+2 := by
    dsimp [p]
    rw [padd_len,trunc_len]
    omega
  have hnode : ∀ z ∈ zs, ev p z = geom z+eps*w z := by
    intro z hz
    have H := interp_at zs v z nd hz
    dsimp [p,q,v] at *
    rw [ev_add,H]
    grind
  have hnode0 := hnode 0 h0
  have hnode1 := hnode 1 h1
  have H0 : geom 0 = 0 := by simp [geom,Rat.div_def]
  have H1 : geom 1 = 1 := by
    unfold geom
    have he : (2-1:Rat)=1 := by grind
    rw [he,Rat.div_def]
    grind
  have hv : ∀ z ∈ zs, (v z).abs ≤ 2*eps := by
    intro z hz
    have H := trunc_error n z (hr z hz).1 (hr z hz).2
    rw [Rat.abs_sub_comm] at H
    change (geom z-ev (trunc n) z).abs ≤ eps at H
    have hW := Rat.mul_le_mul_of_nonneg_left (hw z hz) (Rat.le_of_lt heps)
    have he : v z = (geom z-ev (trunc n) z)+eps*w z := by dsimp [v]; grind
    rw [he]
    apply Rat.le_trans (abs_triangle _ _)
    rw [abs_mul,Rat.abs_of_nonneg (Rat.le_of_lt heps)]
    grind
  have hp0 : ev p 0 = 0 := by rw [hnode0,H0,hw0]; grind
  have hp1 : ev p 1 = 1 := by rw [hnode1,H1,hw1]; grind
  refine ⟨p,eps,⟨by dsimp [K] at hn; omega,?_,?_,hp1⟩,heps,hnode⟩
  · rw [← ev_zero,hp0]
  · intro i hi hip
    have hin : i≤n+1 := by omega
    have hl := trunc_coeff_lower n i hi hin
    have hpos := half_pow_positive i
    have hc : coeff p i = coeff (trunc n) i + coeff q i := coeff_add _ _ _
    rw [hc]
    by_cases h : K ≤ i
    · have hz := coeff_zero_of_len q i (by omega)
      rw [hz,Rat.add_zero]
      grind
    · have hab := interp_bound zs v (2*eps) i (Rat.mul_nonneg (by grind) (Rat.le_of_lt heps)) hv
      change (coeff q i).abs ≤ 2*eps*M at hab
      have hm := half_pow_antitone i K (by omega)
      have ha : -(coeff q i) ≤ (coeff q i).abs := by
        unfold Rat.abs
        split <;> grind
      change eps*(2*M) < (1/2:Rat)^K at hs
      grind

theorem positive_interpolating_pgf (zs : List Rat) (nd : zs.Nodup)
    (h0 : 0 ∈ zs) (h1 : 1 ∈ zs) (hr : ∀ z ∈ zs, 0 ≤ z ∧ z ≤ 1) :
    ∃ p : Poly, PositivePGF p ∧ ∀ z ∈ zs, ev p z = geom z := by
  obtain ⟨p,e,hp,_,hv⟩ := positive_interpolating_pgf_perturbed zs nd h0 h1 hr
    (fun _ => 0) rfl rfl (by intro z hz; simp; grind)
  exact ⟨p,hp,by intro z hz; simpa [Rat.add_zero] using hv z hz⟩

-- A general exact rational pair theorem, avoiding any approximation of
-- fixed points. With a geometric partner at each node, F fixes the node.
theorem paired_nodes_fixed (zs : List Rat) (nd : zs.Nodup)
    (h0 : 0 ∈ zs) (h1 : 1 ∈ zs) (hr : ∀ z ∈ zs, 0 ≤ z ∧ z ≤ 1)
    (hs : ∀ z ∈ zs, refl z ∈ zs) :
    ∃ p : Poly, PositivePGF p ∧ ∀ z ∈ zs, F p z = z := by
  obtain ⟨p,hp,hnode⟩ := positive_interpolating_pgf zs nd h0 h1 hr
  have H : ∀ z ∈ zs, R p z = refl z := by intro z hz; unfold R refl; rw [hnode z hz]
  refine ⟨p,hp,?_⟩
  intro z hz
  unfold F
  rw [H z hz,H (refl z) (hs z hz),refl_invol z (hr z hz).1 (hr z hz).2]


theorem pgf_nonneg_coeff (p : Poly) (h : PositivePGF p) : ∀ a ∈ p, 0 ≤ a := by
  intro a ha
  obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp ha
  have H : coeff p i = a := by simp [coeff,List.getElem?_eq_getElem hi,he]
  by_cases hz : i=0
  · subst i; rw [h.2.1] at H; grind
  · have hh := h.2.2.1 i (by omega) hi
    rw [H] at hh
    exact Rat.le_of_lt hh

theorem ev_nonneg (p : Poly) (x : Rat) (hx : 0 ≤ x) (h : ∀ a ∈ p, 0 ≤ a) : 0 ≤ ev p x := by
  induction p with
  | nil => simp [ev]
  | cons a p ih =>
    simp only [ev]
    exact Rat.add_nonneg (h a (by simp)) (Rat.mul_nonneg hx (ih (fun a ha => h a (by simp [ha]))))

theorem ev_mono (p : Poly) (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y)
    (h : ∀ a ∈ p, 0 ≤ a) : ev p x ≤ ev p y := by
  induction p with
  | nil => simp [ev]
  | cons a p ih =>
    have hp := fun b hb => h b (List.mem_cons.mpr (Or.inr hb))
    have hpy := ev_nonneg p y (Rat.le_trans hx hxy) hp
    have H := Rat.mul_le_mul_of_nonneg_left (ih hp) hx
    have H' := Rat.mul_le_mul_of_nonneg_right hxy hpy
    simp only [ev]
    grind

theorem pgf_strict (p : Poly) (h : PositivePGF p) (x y : Rat) (hx : 0 ≤ x) (hxy : x < y) :
    ev p x < ev p y := by
  cases p with
  | nil => have hp := h.1; simp at hp
  | cons a p =>
    have H := pgf_nonneg_coeff (a::p) h
    have hp : ∀ b ∈ p, 0 ≤ b := fun b hb => H b (by simp [hb])
    have hcoeff := h.2.2.1 1 (by omega) (by have hh:=h.1; simp only [List.length_cons] at hh ⊢; omega)
    change 0 < coeff p 0 at hcoeff
    have h0 : ev p 0 < ev p y ∨ ev p 0 = ev p y := by
      have H' := ev_mono p 0 y (by grind) (by grind) hp
      exact Rat.le_iff_lt_or_eq.mp H'
    have hpy : 0 < ev p y := by
      rw [← ev_zero] at hcoeff
      grind
    have H1 := Rat.mul_le_mul_of_nonneg_left (ev_mono p x y hx (Rat.le_of_lt hxy) hp) hx
    have H2 := Rat.mul_lt_mul_of_pos_right hxy hpy
    simp only [ev]
    grind

theorem pgf_range (p : Poly) (h : PositivePGF p) (x : Rat) (hx : 0 ≤ x) (hx1 : x ≤ 1) :
    0 ≤ ev p x ∧ ev p x ≤ 1 := by
  have H := pgf_nonneg_coeff p h
  have Hu := ev_mono p x 1 hx hx1 H
  rw [h.2.2.2] at Hu
  exact ⟨ev_nonneg p x hx H,Hu⟩

-- If a marked node is perturbed upward but its geometric partner is not,
-- it is an explicit NONfixed point. Thus nonidentity is not inferred just
-- from numerical approximation or from the number of selected roots.
theorem perturb_nonfixed (p : Poly) (hp : PositivePGF p) (x eps : Rat)
    (hx : 0 ≤ x) (hx1 : x ≤ 1) (heps : 0 < eps)
    (h1 : ev p x = geom x+eps) (h2 : ev p (refl x) = geom (refl x)) : x < F p x := by
  have HR : R p x = refl x-eps := by unfold R refl; grind
  have HR0 : 0 ≤ R p x := by have H := pgf_range p hp x hx hx1; unfold R; grind
  have Hlt : R p x < refl x := by grind
  have H := pgf_strict p hp (R p x) (refl x) HR0 Hlt
  have Hre : R p (refl x) = x := by unfold R; rw [h2]; exact refl_invol x hx hx1
  unfold F R at *
  grind

-- Explicit rational nodes in the low interval, and their disjoint high
-- partners. Using i=0 as the marked test point leaves m other pairs fixed.
def low (m i : Nat) : Rat := ((i:Rat)+1)/(4*((m:Rat)+2))

theorem low_range (m i : Nat) (hi : i < m+1) : 0 < low m i ∧ low m i < 1/4 := by
  have hm0 : 0 ≤ (m:Rat) := Rat.natCast_nonneg
  have hi0 : 0 ≤ (i:Rat) := Rat.natCast_nonneg
  have hi' : (i:Rat) < ((m+1:Nat):Rat) := Rat.natCast_lt_natCast.mpr hi
  have he : ((m+1:Nat):Rat) = (m:Rat)+1 := by grind
  have hd : 0 < 4*((m:Rat)+2) := by grind
  unfold low
  rw [Rat.lt_div_iff hd,Rat.div_lt_iff hd]
  grind

theorem low_inj (m i j : Nat) (h : low m i = low m j) : i=j := by
  have hm0 : 0 ≤ (m:Rat) := Rat.natCast_nonneg
  have hd : (4*((m:Rat)+2):Rat) ≠ 0 := by grind
  have hi := Rat.div_mul_cancel (a := (i:Rat)+1) hd
  have hj := Rat.div_mul_cancel (a := (j:Rat)+1) hd
  unfold low at h
  rw [h,hj] at hi
  have H : (i:Rat)=(j:Rat) := by grind
  exact Rat.natCast_inj.mp H

theorem refl_low_high (x : Rat) (hx : 0 < x) (hx1 : x < 1/4) :
    3/4 < refl x ∧ refl x < 1 := by
  have hd : 0 < (2-x : Rat) := by grind
  have H0 : 0 < geom x := by unfold geom; rw [Rat.lt_div_iff hd]; grind
  have H1 : geom x < 1/4 := by unfold geom; rw [Rat.div_lt_iff hd]; grind
  unfold refl
  grind

def lows (m : Nat) : List Rat := (List.range (m+1)).map (low m)
def highs (m : Nat) : List Rat := (lows m).map refl
def nodes (m : Nat) : List Rat := 0::1::(lows m++highs m)

theorem mem_lows (m : Nat) (x : Rat) : x ∈ lows m ↔ ∃ i < m+1, low m i=x := by
  simp [lows,List.mem_map,List.mem_range]

theorem mem_highs (m : Nat) (y : Rat) : y ∈ highs m ↔ ∃ x ∈ lows m, refl x=y := by
  simp [highs,List.mem_map]

theorem lows_range (m : Nat) (x : Rat) (h : x ∈ lows m) : 0 < x ∧ x < 1/4 := by
  obtain ⟨i,hi,he⟩ := (mem_lows m x).mp h
  rw [← he]
  exact low_range m i hi

theorem highs_range (m : Nat) (y : Rat) (h : y ∈ highs m) : 3/4 < y ∧ y < 1 := by
  obtain ⟨x,hx,he⟩ := (mem_highs m y).mp h
  rw [← he]
  exact refl_low_high x (lows_range m x hx).1 (lows_range m x hx).2

theorem lows_nodup (m : Nat) : (lows m).Nodup := by
  unfold lows
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply List.Pairwise.imp _ List.nodup_range
  intro a b hab he
  exact hab (low_inj m a b he)

theorem highs_nodup (m : Nat) : (highs m).Nodup := by
  unfold highs
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  -- Reflection is globally injective on the low interval. The following
  -- simple rational cancellation proves injectivity away from the pole.
  have H : ∀ a b : Rat, a≠2 → b≠2 → refl a = refl b → a=b := by
    intro a b ha hb he
    have ha' : 2-a≠0 := by grind
    have hb' : 2-b≠0 := by grind
    have H1 := Rat.div_mul_cancel (a:=a) ha'
    have H2 := Rat.div_mul_cancel (a:=b) hb'
    unfold refl geom at he
    grind
  rw [List.pairwise_iff_getElem]
  intro i j hi hj hij he
  have hm1 : (lows m)[i] ∈ lows m := List.getElem_mem hi
  have hm2 : (lows m)[j] ∈ lows m := List.getElem_mem hj
  have hr1 := lows_range m _ hm1
  have hr2 := lows_range m _ hm2
  have H' := H _ _ (by grind) (by grind) he
  have hnd := List.pairwise_iff_getElem.mp (List.nodup_iff_pairwise_ne.mp (lows_nodup m)) i j hi hj hij
  exact hnd H'

theorem nodes_nodup (m : Nat) : (nodes m).Nodup := by
  unfold nodes
  rw [List.nodup_cons,List.nodup_cons,List.nodup_append]
  refine ⟨?_,?_,lows_nodup m,highs_nodup m,?_⟩
  · intro hm
    rcases List.mem_cons.mp hm with he|hm
    · grind
    · rcases List.mem_append.mp hm with h|h
      · have := lows_range m 0 h; grind
      · have := highs_range m 0 h; grind
  · intro hm
    rcases List.mem_append.mp hm with h|h
    · have := lows_range m 1 h; grind
    · have := highs_range m 1 h; grind
  · intro a ha b hb he
    have H1 := lows_range m a ha
    have H2 := highs_range m b hb
    grind

theorem nodes_range (m : Nat) (z : Rat) (h : z ∈ nodes m) : 0 ≤ z ∧ z ≤ 1 := by
  unfold nodes at h
  rcases List.mem_cons.mp h with e|h
  · subst z; grind
  · rcases List.mem_cons.mp h with e|h
    · subst z; grind
    · rcases List.mem_append.mp h with h|h
      · have := lows_range m z h; grind
      · have := highs_range m z h; grind

theorem nodes_refl (m : Nat) (z : Rat) (h : z ∈ nodes m) : refl z ∈ nodes m := by
  have r0 : refl 0 = 1 := by simp [refl,geom,Rat.div_def]; grind
  have r1 : refl 1 = 0 := by
    unfold refl geom
    have he : (2-1:Rat)=1 := by grind
    rw [he,Rat.div_def]
    grind
  unfold nodes at h ⊢
  rcases List.mem_cons.mp h with e|h
  · subst z; simp [r0]
  · rcases List.mem_cons.mp h with e|h
    · subst z; simp [r1]
    · rcases List.mem_append.mp h with h|h
      · simp only [List.mem_cons,List.mem_append]
        exact Or.inr (Or.inr (Or.inr ((mem_highs m _).mpr ⟨z,h,rfl⟩)))
      · obtain ⟨x,hx,he⟩ := (mem_highs m z).mp h
        have hr := lows_range m x hx
        rw [← he,refl_invol x (Rat.le_of_lt hr.1) (by grind)]
        simp [hx]

theorem nodes_len (m : Nat) : (nodes m).length = 2*m+4 := by
  simp [nodes,lows,highs]
  omega

theorem test_mem (m : Nat) : low m 0 ∈ nodes m := by
  have H : low m 0 ∈ lows m := (mem_lows m _).mpr ⟨0,by omega,rfl⟩
  simp [nodes,H]

-- Remove only the marked low node and its reflected partner. The remaining
-- 2m+2 nodes (including endpoints) are exact fixed points, and the marked
-- test point explicitly disproves identity on [0,1].
def fixedNodes (m : Nat) : List Rat :=
  (nodes m).filter (fun z => z != low m 0 && z != refl (low m 0))

theorem many_nonidentity_fixed (m : Nat) :
    ∃ p : Poly, PositivePGF p ∧ ∃ zs : List Rat, zs.Nodup ∧
      2*m+2 ≤ zs.length ∧ (∀ z ∈ zs, 0 ≤ z ∧ z ≤ 1 ∧ F p z=z) ∧
      ∃ x : Rat, 0 < x ∧ x < 1 ∧ F p x ≠ x := by
  let x := low m 0
  have hx := low_range m 0 (by omega)
  have hy := refl_low_high x hx.1 hx.2
  have x0 : x≠0 := by grind
  have x1 : x≠1 := by grind
  have yx : refl x≠x := by grind
  let w : Rat → Rat := fun z => if z=x then 1 else 0
  have hw : ∀ z ∈ nodes m, (w z).abs ≤ 1 := by intro z hz; dsimp [w]; split <;> grind [Rat.abs_of_nonneg]
  obtain ⟨p,eps,hp,heps,hv⟩ := positive_interpolating_pgf_perturbed (nodes m) (nodes_nodup m) (by simp [nodes]) (by simp [nodes]) (nodes_range m) w (by simp [w,x0.symm]) (by simp [w,x1.symm]) hw
  have ht := test_mem m
  have hr := nodes_refl m x ht
  have Hx : ev p x = geom x+eps := by have H := hv x ht; simpa [w] using H
  have Hy : ev p (refl x) = geom (refl x) := by have H := hv (refl x) hr; simpa [w,yx,Rat.add_zero] using H
  have Hnon := perturb_nonfixed p hp x eps (Rat.le_of_lt hx.1) (by grind) heps Hx Hy
  let zs := fixedNodes m
  have hsub : zs.Sublist (nodes m) := List.filter_sublist
  have hnd := List.Nodup.sublist hsub (nodes_nodup m)
  have hlen : 2*m+2 ≤ zs.length := by
    -- Deleting at most two values from a duplicate-free list removes at
    -- most two entries. Use a cover by zs ++ [x,refl x].
    have hcover : nodes m ⊆ zs++[x,refl x] := by
      intro z hz
      by_cases h : z=x
      · simp [h]
      · by_cases h' : z=refl x
        · simp [h']
        · have hz' : z ∈ zs := by simp [zs,fixedNodes,x,hz,h,h']
          exact List.mem_append.mpr (Or.inl hz')
    have H := (nodes_nodup m).length_le_of_subset hcover
    rw [nodes_len,List.length_append] at H
    simp at H
    omega
  refine ⟨p,hp,zs,hnd,hlen,?_,x,hx.1,by grind,by grind⟩
  intro z hz
  have hZ := List.mem_filter.mp hz
  have hzn : z ∈ nodes m := hZ.1
  have hne : z≠x ∧ z≠refl x := by simpa [x] using hZ.2
  have hzRange := nodes_range m z hzn
  have hRmem := nodes_refl m z hzn
  have hRne : refl z≠x := by
    intro he
    have hr' := refl_invol z hzRange.1 hzRange.2
    rw [he] at hr'
    exact hne.2 hr'.symm
  have H1 : R p z=refl z := by unfold R refl; rw [hv z hzn]; simp [w,hne.1,Rat.add_zero]
  have H2 : R p (refl z)=refl (refl z) := by
    change 1-ev p (refl z)=1-geom (refl z)
    rw [hv (refl z) hRmem]
    simp [w,hRne,Rat.add_zero]
  refine ⟨hzRange.1,hzRange.2,?_⟩
  unfold F
  rw [H1,H2,refl_invol z hzRange.1 hzRange.2]

#print axioms ev_add
#print axioms ev_scale
#print axioms interp_at
#print axioms interp_len
#print axioms interp_bound
#print axioms trunc_coeff_lower
#print axioms trunc_error
#print axioms refl_invol
#print axioms small_tail
#print axioms positive_interpolating_pgf_perturbed
#print axioms paired_nodes_fixed
#print axioms perturb_nonfixed
#print axioms nodes_nodup
#print axioms many_nonidentity_fixed
end MinimaxInterp45
