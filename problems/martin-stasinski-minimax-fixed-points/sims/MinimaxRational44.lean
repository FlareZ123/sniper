import Std

/- Exact rational finite-support minimax laws with prescribed cycles.
   All algebra below is kernel-checked using only Std. -/
namespace MinimaxRational44
set_option maxHeartbeats 1000000

abbrev Poly := List Rat

def ev : Poly → Rat → Rat
  | [], _ => 0
  | a::p,x => a+x*ev p x

def cf : Poly → Nat → Rat
  | [], _ => 0
  | a::_,0 => a
  | _::p,n+1 => cf p n

def pa : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::pa p q

def ps (c : Rat) (p : Poly) : Poly := p.map (fun x => c*x)

def pm : Poly → Poly → Poly
  | [],_ => []
  | a::p,q => pa (ps a q) (0::pm p q)

def nonneg (p : Poly) : Prop := ∀ n, 0 ≤ cf p n

@[simp] theorem ev_nil (x : Rat) : ev [] x=0 := rfl
@[simp] theorem ev_cons (a : Rat) (p : Poly) (x : Rat) : ev (a::p) x=a+x*ev p x := rfl
@[simp] theorem cf_nil (n : Nat) : cf [] n=0 := rfl
@[simp] theorem cf_cons_zero (a : Rat) (p : Poly) : cf (a::p) 0=a := rfl
@[simp] theorem cf_cons_succ (a : Rat) (p : Poly) (n : Nat) : cf (a::p) (n+1)=cf p n := rfl

theorem ev_pa (p q : Poly) (x : Rat) : ev (pa p q) x = ev p x+ev q x := by
  induction p generalizing q with
  | nil => simp [pa, Rat.zero_add]
  | cons a p ih =>
    cases q with
    | nil => simp [pa, Rat.add_zero]
    | cons b q => simp [pa, ih]; grind

theorem cf_pa (p q : Poly) (n : Nat) : cf (pa p q) n=cf p n+cf q n := by
  induction p generalizing q n with
  | nil => simp [pa, Rat.zero_add]
  | cons a p ih =>
    cases q with
    | nil => simp [pa, Rat.add_zero]
    | cons b q => cases n <;> simp [pa, ih]

theorem ev_ps (c : Rat) (p : Poly) (x : Rat) : ev (ps c p) x=c*ev p x := by
  induction p with
  | nil => simp [ps]
  | cons a p ih => simp [ps] at ih ⊢; grind

theorem cf_ps (c : Rat) (p : Poly) (n : Nat) : cf (ps c p) n=c*cf p n := by
  induction p generalizing n with
  | nil => simp [ps]
  | cons a p ih => cases n <;> simp [ps] at ih ⊢ <;> grind

theorem ev_pm (p q : Poly) (x : Rat) : ev (pm p q) x=ev p x*ev q x := by
  induction p with
  | nil => simp [pm]
  | cons a p ih => simp [pm,ev_pa,ev_ps,ih]; grind

theorem cf_pm_zero (p q : Poly) : cf (pm p q) 0=cf p 0*cf q 0 := by
  cases p <;> simp [pm,cf_pa,cf_ps,Rat.add_zero]

theorem cf_pm_cons_succ (a : Rat) (p q : Poly) (n : Nat) :
    cf (pm (a::p) q) (n+1)=a*cf q (n+1)+cf (pm p q) n := by
  simp [pm,cf_pa,cf_ps]

theorem nonneg_pa {p q : Poly} (hp : nonneg p) (hq : nonneg q) : nonneg (pa p q) := by
  intro n; rw [cf_pa]; exact Rat.add_nonneg (hp n) (hq n)

theorem nonneg_ps {c : Rat} {p : Poly} (hc : 0≤c) (hp : nonneg p) : nonneg (ps c p) := by
  intro n; rw [cf_ps]; exact Rat.mul_nonneg hc (hp n)

theorem nonneg_tail {a : Rat} {p : Poly} (h : nonneg (a::p)) : nonneg p := by
  intro n; exact h (n+1)

theorem nonneg_cons {a : Rat} {p : Poly} (ha : 0≤a) (hp : nonneg p) : nonneg (a::p) := by
  intro n; cases n with
  | zero => exact ha
  | succ n => exact hp n

theorem nonneg_pm {p q : Poly} (hp : nonneg p) (hq : nonneg q) : nonneg (pm p q) := by
  induction p with
  | nil => intro n; simp [pm]
  | cons a p ih =>
    exact nonneg_pa (nonneg_ps (hp 0) hq) (nonneg_cons (by decide) (ih (nonneg_tail hp)))

theorem cf_pm_lower {p q : Poly} (hp : nonneg p) (hq : nonneg q) (n : Nat) :
    cf p 0 * cf q n ≤ cf (pm p q) n := by
  cases p with
  | nil => simp [pm]
  | cons a p =>
    cases n with
    | zero => rw [cf_pm_zero]; exact Rat.le_refl
    | succ n =>
      rw [cf_pm_cons_succ,cf_cons_zero]
      have h := nonneg_pm (nonneg_tail hp) hq n
      grind

theorem cf_zero_of_length_le (p : Poly) (n : Nat) (h : p.length ≤ n) : cf p n=0 := by
  induction p generalizing n with
  | nil => rfl
  | cons a p ih => cases n with
    | zero => simp at h
    | succ n => exact ih n (by simp at h; omega)

theorem length_pa (p q : Poly) : (pa p q).length ≤ max p.length q.length := by
  induction p generalizing q with
  | nil => simp [pa]
  | cons a p ih => cases q with
    | nil => simp [pa]
    | cons b q => simp [pa]; have h := ih q; omega

theorem length_ps (c : Rat) (p : Poly) : (ps c p).length=p.length := by simp [ps]

theorem length_pm (p q : Poly) : (pm p q).length ≤ p.length+q.length := by
  induction p with
  | nil => simp [pm]
  | cons a p ih => simp [pm]; have h := length_pa (ps a q) (0::pm p q); simp [length_ps] at h; omega

theorem cf_bound_exists (p : Poly) : ∃ C : Rat, 0≤C ∧ ∀ n, -C≤cf p n ∧ cf p n≤C := by
  induction p with
  | nil => exact ⟨0,by decide,fun _ => by simp⟩
  | cons a p ih =>
    obtain ⟨C,hC,h⟩ := ih
    let D := C + a.abs
    have ha := Rat.abs_nonneg (x:=a)
    have hb : -a.abs ≤ a ∧ a ≤ a.abs := by
      by_cases h : 0≤a
      · rw [Rat.abs_of_nonneg h]; grind
      · rw [Rat.abs_of_nonpos (by grind : a≤0)]; grind
    refine ⟨D,by unfold D; grind,?_⟩
    intro n; cases n with
    | zero => simp; unfold D; grind
    | succ n => simp; have hn := h n; unfold D; grind


/- Lagrange basis, with the extra zero at 1 for preserving total mass. -/
def vanish : List Rat → Poly
  | [] => [1]
  | z::zs => pm [-z,1] (vanish zs)

def rawBasis (zs : List Rat) (z : Rat) : Poly := pm [1,-1] (vanish (zs.filter (· != z)))
def basis (zs : List Rat) (z : Rat) : Poly := ps (ev (rawBasis zs z) z)⁻¹ (rawBasis zs z)
def corr (zs : List Rat) (es : Rat → Rat) : List Rat → Poly
  | [] => []
  | z::ts => pa (ps (es z) (basis zs z)) (corr zs es ts)

theorem ev_vanish_cons (z : Rat) (zs : List Rat) (x : Rat) : ev (vanish (z::zs)) x=(x-z)*ev (vanish zs) x := by
  simp [vanish,ev_pm,Rat.add_zero,Rat.sub_eq_add_neg]; grind

theorem ev_vanish_zero {x : Rat} {zs : List Rat} (h : x ∈ zs) : ev (vanish zs) x=0 := by
  induction zs with
  | nil => simp at h
  | cons z zs ih =>
    rw [ev_vanish_cons]
    rcases List.mem_cons.mp h with h | h
    · subst z; simp [Rat.sub_self]
    · rw [ih h]; simp

theorem ev_vanish_nonzero {x : Rat} {zs : List Rat} (h : x ∉ zs) : ev (vanish zs) x≠0 := by
  induction zs with
  | nil => simp [vanish,Rat.add_zero]
  | cons z zs ih =>
    rw [ev_vanish_cons]
    have hx : x≠z := by intro hh; apply h; simp [hh]
    have ht : x∉zs := by intro hh; apply h; simp [hh]
    have hp := ih ht
    intro hz; rcases Rat.mul_eq_zero.mp hz with hz | hz
    · grind
    · exact hp hz

theorem ev_rawBasis (zs : List Rat) (z x : Rat) : ev (rawBasis zs z) x=(1-x)*ev (vanish (zs.filter (· != z))) x := by
  simp [rawBasis,ev_pm,Rat.add_zero]; grind

theorem basis_at_one (zs : List Rat) (z : Rat) : ev (basis zs z) 1=0 := by
  rw [basis,ev_ps,ev_rawBasis zs z 1]; simp [Rat.sub_self]

theorem basis_at_self (zs : List Rat) (z : Rat) (hz : z≠1) : ev (basis zs z) z=1 := by
  have hn : z∉zs.filter (· != z) := by simp
  have h := ev_vanish_nonzero hn
  have hh : ev (rawBasis zs z) z ≠ 0 := by
    rw [ev_rawBasis]; intro h0; rcases Rat.mul_eq_zero.mp h0 with h0 | h0
    · grind
    · exact h h0
  rw [basis,ev_ps,Rat.mul_comm]
  exact Rat.mul_inv_cancel _ hh

theorem basis_at_other {zs : List Rat} {z x : Rat} (hx : x∈zs) (hne : x≠z) : ev (basis zs z) x=0 := by
  have h : x ∈ zs.filter (· != z) := by simp [hx,hne]
  rw [basis,ev_ps,ev_rawBasis zs z x,ev_vanish_zero h]; simp

theorem corr_at_one (zs : List Rat) (es : Rat→Rat) (ts : List Rat) : ev (corr zs es ts) 1=0 := by
  induction ts with
  | nil => rfl
  | cons z ts ih => simp [corr,ev_pa,ev_ps,basis_at_one,ih,Rat.add_zero]

theorem corr_at_node (zs : List Rat) (es : Rat→Rat) (ts : List Rat) (ht : ts.Nodup)
    {x : Rat} (hx : x∈zs) (hx1 : x≠1) : ev (corr zs es ts) x=if x∈ts then es x else 0 := by
  induction ts with
  | nil => simp [corr]
  | cons z ts ih =>
    have hh := List.nodup_cons.mp ht
    rw [corr,ev_pa,ev_ps,ih hh.2]
    by_cases h : x=z
    · subst z; rw [basis_at_self _ _ hx1]; simp [hh.1,Rat.add_zero]
    · rw [basis_at_other hx h]; simp [h,Rat.zero_add]

theorem length_vanish (zs : List Rat) : (vanish zs).length≤2*zs.length+1 := by
  induction zs with
  | nil => decide
  | cons z zs ih =>
    have h := length_pm [-z,1] (vanish zs)
    simp [vanish] at ⊢; simp at h; omega

theorem length_basis (zs : List Rat) (z : Rat) : (basis zs z).length≤2*zs.length+3 := by
  unfold basis rawBasis; rw [length_ps]
  have h := length_pm [1,-1] (vanish (zs.filter (· != z)))
  have h2 := length_vanish (zs.filter (· != z))
  have h3 := List.length_filter_le (· != z) zs
  simp at h; omega

theorem length_corr (zs : List Rat) (es : Rat→Rat) (ts : List Rat) : (corr zs es ts).length≤2*zs.length+3 := by
  induction ts with
  | nil => simp [corr]
  | cons z ts ih =>
    have h := length_pa (ps (es z) (basis zs z)) (corr zs es ts)
    have h2 := length_basis zs z
    simp [length_ps] at h; simp only [corr]; omega

theorem mul_box_pos {x y d C : Rat} (hx0 : 0≤x) (hx : x≤d) (hC : 0≤C)
    (hy : -C≤y ∧ y≤C) : -d*C≤x*y ∧ x*y≤d*C := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hy.1 hx0
  have h2 := Rat.mul_le_mul_of_nonneg_left hy.2 hx0
  have h3 := Rat.mul_le_mul_of_nonneg_right hx hC
  grind

theorem mul_box {x y d C : Rat} (hx : -d≤x ∧ x≤d) (hC : 0≤C)
    (hy : -C≤y ∧ y≤C) : -d*C≤x*y ∧ x*y≤d*C := by
  by_cases h : 0≤x
  · exact mul_box_pos h hx.2 hC hy
  · have h1 : 0≤-x := by grind
    have h2 : -x≤d := by grind
    have hh := mul_box_pos h1 h2 hC hy
    grind

theorem corr_bound (zs ts : List Rat) : ∃ C : Rat, 0≤C ∧ ∀ (d : Rat) (es : Rat→Rat),
    (∀ z∈ts, -d≤es z ∧ es z≤d) → ∀ n, -d*C≤cf (corr zs es ts) n ∧ cf (corr zs es ts) n≤d*C := by
  induction ts with
  | nil => exact ⟨0,by decide,fun d es h n => by simp [corr]⟩
  | cons z ts ih =>
    obtain ⟨C,hC,h⟩ := ih
    obtain ⟨B,hB,hb⟩ := cf_bound_exists (basis zs z)
    refine ⟨B+C,by grind,?_⟩
    intro d es he n
    have h0 := mul_box (he z (by simp)) hB (hb n)
    have hh := h d es (fun w hw=>he w (by simp [hw])) n
    simp only [corr,cf_pa,cf_ps]; grind


/- Positive polynomial iterates of C = 1/2 + x C^2/2. Their square,
   with the missing mass added to the constant coefficient, approximates
   G_0(x)/x^2 while preserving a uniform low-degree positive reserve. -/
def iter : Nat → Poly
  | 0 => []
  | k+1 => (1/2)::ps (1/2) (pm (iter k) (iter k))

def cv (k : Nat) (x : Rat) : Rat := ev (iter k) x

def base (k : Nat) : Poly := pa (pm (iter k) (iter k)) [1-cv k 1*cv k 1]

def delta (k : Nat) : Rat := 1-cv k 1

theorem iter_nonneg (k : Nat) : nonneg (iter k) := by
  induction k with
  | zero => intro n; simp [iter]
  | succ k ih => exact nonneg_cons (by grind) (nonneg_ps (by grind) (nonneg_pm ih ih))

theorem cv_zero (x : Rat) : cv 0 x=0 := rfl

theorem cv_succ (k : Nat) (x : Rat) : cv (k+1) x=1/2+(x/2)*(cv k x*cv k x) := by
  simp [cv,iter,ev_ps,ev_pm]; grind

theorem iter_const (k : Nat) (h : 0<k) : cf (iter k) 0=1/2 := by
  cases k with
  | zero => omega
  | succ k => rfl

theorem ev_nonneg {p : Poly} (hp : nonneg p) {x : Rat} (hx : 0≤x) : 0≤ev p x := by
  induction p with
  | nil => simp
  | cons a p ih =>
    exact Rat.add_nonneg (hp 0) (Rat.mul_nonneg hx (ih (nonneg_tail hp)))

theorem ev_monotone {p : Poly} (hp : nonneg p) {x y : Rat} (hx : 0≤x) (hxy : x≤y) : ev p x≤ev p y := by
  induction p with
  | nil => simp
  | cons a p ih =>
    have hp' := nonneg_tail hp
    have h1 := Rat.mul_le_mul_of_nonneg_left (ih hp') hx
    have h2 := Rat.mul_le_mul_of_nonneg_right hxy (ev_nonneg hp' (by grind : 0≤y))
    simp; grind

theorem sq_mono {x y : Rat} (hx : 0≤x) (hxy : x≤y) : x*x≤y*y := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hxy hx
  have h2 := Rat.mul_le_mul_of_nonneg_right hxy (by grind : 0≤y)
  grind

theorem cv_bound {x u : Rat} (hx : 0≤x) (hu : 0≤u) (he : u=1/2+(x/2)*(u*u)) (k : Nat) : 0≤cv k x ∧ cv k x≤u := by
  induction k with
  | zero => rw [cv_zero]; grind
  | succ k ih =>
    rw [cv_succ]
    have h := sq_mono ih.1 ih.2
    have h2 := Rat.mul_le_mul_of_nonneg_left h (by grind : 0≤x/2)
    have h3 := Rat.mul_nonneg (by grind : 0≤x/2) (Rat.mul_nonneg ih.1 ih.1)
    grind

theorem cv_one_bound (k : Nat) : 0≤cv k 1 ∧ cv k 1≤1 := cv_bound (by decide) (by decide) (by grind) k

theorem delta_bound (k : Nat) : 0≤delta k ∧ delta k≤1 := by
  have h:=cv_one_bound k; unfold delta; grind

theorem cv_error {x u : Rat} (hx : 0≤x) (hx1 : x≤1) (hu : 0≤u) (hu1 : u≤1)
    (he : u=1/2+(x/2)*(u*u)) (k : Nat) : 0≤u-cv k x ∧ u-cv k x≤delta k := by
  induction k with
  | zero => simp [delta,cv_zero]; grind
  | succ k ih =>
    have ha := cv_bound hx hu he k
    have hb := cv_one_bound k
    have hmono : cv k x≤cv k 1 := ev_monotone (iter_nonneg k) hx hx1
    have hA : 0≤(x/2)*(u+cv k x) := Rat.mul_nonneg (by grind) (by grind)
    have hB : 0≤(1+cv k 1)/2 := by grind
    have hC := Rat.mul_le_mul_of_nonneg_left (show u+cv k x≤1+cv k 1 by grind) (show 0≤x/2 by grind)
    have hD := Rat.mul_le_mul_of_nonneg_right (show x/2≤1/2 by grind) (show 0≤1+cv k 1 by grind)
    have hE : (x/2)*(u+cv k x)≤(1+cv k 1)/2 := by grind
    have hF := Rat.mul_le_mul_of_nonneg_left ih.2 hA
    have hG := Rat.mul_le_mul_of_nonneg_right hE (delta_bound k).1
    have hH := Rat.mul_nonneg hA ih.1
    have eq1 : u-cv (k+1) x=(x/2)*(u+cv k x)*(u-cv k x) := by rw [cv_succ]; grind
    have eq2 : delta (k+1)=((1+cv k 1)/2)*delta k := by unfold delta; rw [cv_succ]; grind
    rw [eq1,eq2]; grind

theorem delta_step (k : Nat) : delta (k+1)=delta k-delta k*delta k/2 := by
  unfold delta; rw [cv_succ]; grind

theorem delta_small (eps : Rat) (he : 0<eps) (M : Nat) : ∃ k, M≤k ∧ delta k≤eps := by
  by_cases hh : ∃ k, M≤k ∧ delta k≤eps
  · exact hh
  exfalso
  have hn (k : Nat) (hk : M≤k) : eps<delta k := by
    by_cases h : delta k≤eps
    · exact False.elim (hh ⟨k,hk,h⟩)
    · grind
  have hpos : 0<eps*eps/2 := by
    have h := Rat.mul_pos he he; grind
  let d : Rat := eps*eps/2
  have hd : 0<d := hpos
  have hstep (k : Nat) (hk : M≤k) : delta (k+1)+d≤delta k := by
    have h := sq_mono (Rat.le_of_lt he) (Rat.le_of_lt (hn k hk))
    rw [delta_step]; unfold d; grind
  have hsum (j : Nat) : delta (M+j)+(j:Rat)*d≤delta M := by
    induction j with
    | zero => simp [Rat.add_zero]
    | succ j ih =>
      have h := hstep (M+j) (by omega)
      rw [show M+(j+1)=M+j+1 by omega, Rat.natCast_add]
      simp; grind
  have hfloor := Rat.lt_floor_add_one (1/d)
  have hinv := (Rat.div_lt_iff hd).mp hfloor
  have hnat : 0≤(1/d).floor+1 := by
    have h1 : 0<1/d := (Rat.lt_div_iff hd).mpr (by simp; decide)
    have h2 : (0:Int)≤(1/d).floor := (Rat.le_floor_iff).mpr (by exact Rat.le_of_lt h1)
    omega
  let j := ((1/d).floor+1).toNat
  have hj : (j:Rat)=((1/d).floor+1:Int) := by
    have hh := Int.toNat_of_nonneg hnat
    unfold j; rw [← Rat.intCast_natCast,hh]
  have hsumj := hsum j
  have hM := delta_bound M
  have hJ := delta_bound (M+j)
  rw [hj] at hsumj; grind

theorem base_at_one (k : Nat) : ev (base k) 1=1 := by
  simp [base,ev_pa,ev_pm,cv,Rat.add_zero]; grind

theorem base_nonneg (k : Nat) : nonneg (base k) := by
  have hh := cv_one_bound k
  have hsq := sq_mono hh.1 hh.2
  have h : 0≤1-cv k 1*cv k 1 := by grind
  exact nonneg_pa (nonneg_pm (iter_nonneg k) (iter_nonneg k)) (nonneg_cons h (by intro n; simp))

theorem base_approx {x u : Rat} (hx : 0≤x) (hx1 : x≤1) (hu : 0≤u) (hu1 : u≤1)
    (he : u=1/2+(x/2)*(u*u)) (k : Nat) :
    -(2*delta k)≤u*u-ev (base k) x ∧ u*u-ev (base k) x≤2*delta k := by
  have ha := cv_bound hx hu he k
  have hb := cv_one_bound k
  have hc := cv_error hx hx1 hu hu1 he k
  have hd := delta_bound k
  have hs : 0≤u*u-cv k x*cv k x := by have h := sq_mono ha.1 ha.2; grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hc.2 (show 0≤u+cv k x by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (show u+cv k x≤2 by grind) hd.1
  have h3 : u*u-cv k x*cv k x≤2*delta k := by grind
  have h4 := Rat.mul_nonneg hd.1 (show 0≤1+cv k 1 by grind)
  have h5 := Rat.mul_le_mul_of_nonneg_left (show 1+cv k 1≤2 by grind) hd.1
  unfold delta at h4 h5
  have h6 : 0≤1-cv k 1*cv k 1 := by grind
  have h7 : 1-cv k 1*cv k 1≤2*delta k := by unfold delta; grind
  simp [base,ev_pa,ev_pm,cv,Rat.add_zero] at ⊢
  unfold cv at h3 hs h6 h7
  grind

theorem iter_reserve (M : Nat) : ∃ r : Rat, 0<r ∧ r≤1 ∧ ∀ k n, M≤k → n<M → r≤cf (iter k) n := by
  induction M with
  | zero => exact ⟨1,by decide,by decide,fun _ _ _ h => by omega⟩
  | succ M ih =>
    obtain ⟨r,hr,hr1,h⟩ := ih
    refine ⟨r/4,by grind,by grind,?_⟩
    intro k n hk hn
    cases k with
    | zero => omega
    | succ k =>
      cases n with
      | zero => simp [iter]; grind
      | succ n =>
        have hkM : M≤k := by omega
        have hnM : n<M := by omega
        have hk0 : 0<k := by omega
        have hc := iter_const k hk0
        have hh := cf_pm_lower (iter_nonneg k) (iter_nonneg k) n
        have he := h k n hkM hnM
        rw [hc] at hh
        simp [iter,cf_ps]
        grind

theorem base_reserve (M : Nat) : ∃ r : Rat, 0<r ∧ ∀ k n, M+1≤k → n<M → r≤cf (base k) n := by
  obtain ⟨r,hr,hr1,h⟩ := iter_reserve M
  refine ⟨r/2,by grind,?_⟩
  intro k n hk hn
  have hh := cf_pm_lower (iter_nonneg k) (iter_nonneg k) n
  rw [iter_const k (by omega)] at hh
  have h1 := h k n (by omega) hn
  have hc := cv_one_bound k
  have hsq := sq_mono hc.1 hc.2
  have hn0 : nonneg [1-cv k 1*cv k 1] := nonneg_cons (by grind) (by intro n; simp)
  have h2 := hn0 n
  simp only [base,cf_pa]
  grind


/- Arbitrarily accurate positive approximants plus the bounded Lagrange
   correction prove exact finite rational interpolation. -/
theorem exact_interpolation (zs : List Rat) (hn : zs.Nodup) (u : Rat→Rat)
    (hu : ∀ z∈zs, 0≤z ∧ z<1 ∧ 0≤u z ∧ u z≤1 ∧ u z=1/2+(z/2)*(u z*u z)) :
    ∃ p : Poly, nonneg p ∧ ev p 1=1 ∧ ∀ z∈zs, ev p z=u z*u z := by
  let M := 2*zs.length+3
  obtain ⟨r,hr,hreserve⟩ := base_reserve M
  obtain ⟨C,hC,hbound⟩ := corr_bound zs zs
  let eps : Rat := r/(4*(C+1))
  have hd : 0<4*(C+1) := by grind
  have he : 0<eps := (Rat.lt_div_iff hd).mpr (by grind)
  have heq : eps*(4*(C+1))=r := Rat.div_mul_cancel (by grind : 4*(C+1)≠0)
  obtain ⟨k,hk,hdelta⟩ := delta_small eps he (M+1)
  have h0 := delta_bound k
  let es : Rat→Rat := fun z => u z*u z-ev (base k) z
  have heb : ∀ z∈zs, -(2*delta k)≤es z ∧ es z≤2*delta k := by
    intro z hz
    obtain ⟨h1,h2,h3,h4,h5⟩ := hu z hz
    exact base_approx h1 (Rat.le_of_lt h2) h3 h4 h5 k
  have hcb := hbound (2*delta k) es heb
  have hgap : (2*delta k)*C≤r/2 := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hdelta hC
    grind
  let q := corr zs es zs
  refine ⟨pa (base k) q,?_,?_,?_⟩
  · intro n; rw [cf_pa]
    by_cases h : n<M
    · have h1 := hreserve k n hk h
      have h2 := (hcb n).1
      change -(2*delta k)*C≤cf q n at h2
      grind
    · have hlen : q.length≤M := length_corr zs es zs
      rw [cf_zero_of_length_le q n (by omega),Rat.add_zero]
      exact base_nonneg k n
  · rw [ev_pa,base_at_one]; change 1+ev (corr zs es zs) 1=1
    rw [corr_at_one]; simp [Rat.add_zero]
  · intro z hz
    have h1 := hu z hz
    have h2 : z≠1 := by grind
    rw [ev_pa]; change ev (base k) z+ev (corr zs es zs) z=u z*u z
    rw [corr_at_node zs es zs hn hz h2]
    simp [hz,es]; grind

/- The coefficients of x^2 * ev p x are a finite-support positive-integer pgf. -/
def pgf (p : Poly) (x : Rat) : Rat := x*x*ev p x
def R (p : Poly) (x : Rat) : Rat := 1-pgf p x
def F (p : Poly) (x : Rat) : Rat := R p (R p x)
def node (t : Rat) : Rat := 1-t*t

theorem node_range {t : Rat} (h0 : 0<t) (h1 : t<1) : 0<node t ∧ node t<1 := by
  have hs := Rat.mul_pos h0 h0
  have h := Rat.mul_lt_mul_of_pos_left h1 h0
  unfold node; grind

theorem node_injective {s t : Rat} (hs : 0<s) (ht : 0<t) (h : node s=node t) : s=t := by
  have h1 : (s-t)*(s+t)=0 := by unfold node at h; grind
  rcases Rat.mul_eq_zero.mp h1 with h1 | h1 <;> grind

theorem root_value {t : Rat} (h0 : 0<t) (h1 : t<1) :
    let u : Rat := (1+t)⁻¹
    0≤u ∧ u≤1 ∧ u=1/2+(node t/2)*(u*u) ∧ node t*u=1-t := by
  dsimp
  let u := (1+t)⁻¹
  have hp : 0<1+t := by grind
  have hu : 0<u := Rat.inv_pos.mpr hp
  have he : (1+t)*u=1 := Rat.mul_inv_cancel _ (by grind)
  have hu1 : u≤1 := by
    have h := Rat.mul_nonneg (Rat.le_of_lt h0) (Rat.le_of_lt hu)
    grind
  have h1a : node t*u=1-t := by
    have h := congrArg (fun x : Rat => (1-t)*x) he
    unfold node; grind
  have h2 : u=1/2+(node t/2)*(u*u) := by
    have h := congrArg (fun x : Rat => x*u) h1a
    grind
  exact ⟨Rat.le_of_lt hu,hu1,h2,h1a⟩

theorem map_node_nodup (ts : List Rat) (hn : ts.Nodup) (hp : ∀ t∈ts, 0<t) : (ts.map node).Nodup := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    have h := List.nodup_cons.mp hn
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2 (fun z hz=>hp z (by simp [hz]))⟩
    intro hm
    obtain ⟨s,hs,he⟩ := List.mem_map.mp hm
    have hs0 := hp s (by simp [hs])
    have ht0 := hp t (by simp)
    have hst := node_injective hs0 ht0 he
    subst s; exact h.1 hs

theorem prescribed_values (ts : List Rat) (hn : ts.Nodup) (hr : ∀ t∈ts, 0<t ∧ t<1) :
    ∃ p : Poly, nonneg p ∧ ev p 1=1 ∧ ∀ t∈ts, pgf p (node t)=(1-t)*(1-t) := by
  classical
  let zs := ts.map node
  have hz : zs.Nodup := map_node_nodup ts hn (fun t ht=>(hr t ht).1)
  have hex (z : Rat) (h : z∈zs) : ∃ t, t∈ts ∧ node t=z := by exact List.mem_map.mp h
  let rt (z : Rat) : Rat := if h : z∈zs then Classical.choose (hex z h) else 0
  have hrt (z : Rat) (h : z∈zs) : rt z∈ts ∧ node (rt z)=z := by
    simp [rt,h,Classical.choose_spec (hex z h)]
  let u (z : Rat) : Rat := (1+rt z)⁻¹
  have hu : ∀ z∈zs, 0≤z ∧ z<1 ∧ 0≤u z ∧ u z≤1 ∧ u z=1/2+(z/2)*(u z*u z) := by
    intro z h
    have h1 := hrt z h
    have h2 := hr (rt z) h1.1
    have h3 := node_range h2.1 h2.2
    have h4 := root_value h2.1 h2.2
    dsimp at h4
    rw [h1.2] at h3 h4
    exact ⟨Rat.le_of_lt h3.1,h3.2,h4.1,h4.2.1,h4.2.2.1⟩
  obtain ⟨p,hp,hp1,hval⟩ := exact_interpolation zs hz u hu
  refine ⟨p,hp,hp1,?_⟩
  intro t ht
  have hmem : node t∈zs := List.mem_map.mpr ⟨t,ht,rfl⟩
  have hh := hrt (node t) hmem
  have ht0 := hr t ht
  have hrt0 := hr (rt (node t)) hh.1
  have he := node_injective hrt0.1 ht0.1 hh.2
  have hv := hval (node t) hmem
  unfold u at hv; rw [he] at hv
  have hroot := root_value ht0.1 ht0.2
  dsimp at hroot
  have hprod := congrArg (fun x : Rat => x*x) hroot.2.2.2
  unfold pgf; rw [hv]; grind

theorem prescribed_cycle {p : Poly} {t : Rat}
    (h1 : pgf p (node t)=(1-t)*(1-t)) (h2 : pgf p (node (1-t))=t*t) :
    R p (node t)=node (1-t) ∧ R p (node (1-t))=node t ∧ F p (node t)=node t ∧ F p (node (1-t))=node (1-t) := by
  have h3 : R p (node t)=node (1-t) := by unfold R node at *; grind
  have h4 : R p (node (1-t))=node t := by unfold R node at *; grind
  refine ⟨h3,h4,?_,?_⟩ <;> unfold F
  · rw [h3,h4]
  · rw [h4,h3]


/- Nonidentity is witnessed at a rational point; no formal real analysis needed. -/
theorem ev_deficit {p : Poly} (hp : nonneg p) : ∃ C : Rat, 0≤C ∧ ∀ x : Rat, 0≤x → x≤1 →
    ev p 1-ev p x≤C*(1-x) := by
  induction p with
  | nil => exact ⟨0,by decide,fun x h0 h1 => by simp [Rat.sub_self]⟩
  | cons a p ih =>
    have hp' := nonneg_tail hp
    obtain ⟨C,hC,h⟩ := ih hp'
    refine ⟨C+ev p 1,Rat.add_nonneg hC (ev_nonneg hp' (by decide)),?_⟩
    intro x h0 h1
    have h2 := h x h0 h1
    have h3 := ev_monotone hp' h0 h1
    have h4 := Rat.mul_le_mul_of_nonneg_left h3 (show 0≤1-x by grind)
    simp; grind

theorem pgf_range {p : Poly} (hp : nonneg p) (h1 : ev p 1=1) {x : Rat} (hx : 0≤x) (hx1 : x≤1) :
    0≤pgf p x ∧ pgf p x≤x*x ∧ pgf p x≤1 := by
  have h := ev_monotone hp hx hx1
  rw [h1] at h
  have hs := Rat.mul_nonneg hx hx
  have h2 := Rat.mul_le_mul_of_nonneg_left h hs
  have h3 := sq_mono hx hx1
  have h4 := Rat.mul_nonneg hs (ev_nonneg hp hx)
  unfold pgf; grind

theorem nonidentity {p : Poly} (hp : nonneg p) (h1 : ev p 1=1) : ∃ x : Rat, 0<x ∧ x<1 ∧ F p x<x := by
  obtain ⟨C,hC,hD⟩ := ev_deficit hp
  have hbound (y : Rat) (hy0 : 0≤y) (hy1 : y≤1) : 1-pgf p y≤(C+2)*(1-y) := by
    have h := hD y hy0 hy1
    rw [h1] at h
    have h2 := ev_monotone hp hy0 hy1
    rw [h1] at h2
    have hs := sq_mono hy0 hy1
    have h3 := Rat.mul_le_mul_of_nonneg_left h2 (show 0≤1-y*y by grind)
    have h4 := Rat.mul_nonneg (show 0≤1-y by grind) (show 0≤1-y by grind)
    unfold pgf; grind
  let x : Rat := 1/(2*(C+2))
  have hd : 0<2*(C+2) := by grind
  have hx : 0<x := (Rat.lt_div_iff hd).mpr (by grind)
  have hx1 : x<1 := (Rat.div_lt_iff hd).mpr (by grind)
  have hxx : x*(2*(C+2))=1 := Rat.div_mul_cancel (by grind : 2*(C+2)≠0)
  have hP := pgf_range hp h1 (Rat.le_of_lt hx) (Rat.le_of_lt hx1)
  have hF := hbound (1-pgf p x) (by grind) (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hP.2.1 (show 0≤C+2 by grind)
  have h3 := congrArg (fun z : Rat => z*x) hxx
  refine ⟨x,hx,hx1,?_⟩
  unfold F R; grind

def gridT (L i : Nat) : Rat := ((i+1:Nat):Rat)/((2*L+2:Nat):Rat)
def grid (L : Nat) : List Rat := (List.range (2*L+1)).map (gridT L)

theorem grid_den_pos (L : Nat) : 0<((2*L+2:Nat):Rat) := Rat.natCast_pos.mpr (by omega)

theorem gridT_mul (L i : Nat) : gridT L i * ((2*L+2:Nat):Rat)=((i+1:Nat):Rat) := by
  unfold gridT; exact Rat.div_mul_cancel (by have h:=grid_den_pos L; grind)

theorem gridT_inj (L i j : Nat) (h : gridT L i=gridT L j) : i=j := by
  have h1:=gridT_mul L i
  have h2:=gridT_mul L j
  rw [h] at h1
  have h3 : ((i+1:Nat):Rat)=((j+1:Nat):Rat) := by grind
  have h4 := Rat.natCast_inj.mp h3
  omega

theorem gridT_range (L i : Nat) (hi : i<2*L+1) : 0<gridT L i ∧ gridT L i<1 := by
  unfold gridT
  have hd:=grid_den_pos L
  have h0 : 0<((i+1:Nat):Rat) := Rat.natCast_pos.mpr (by omega)
  have h1 : ((i+1:Nat):Rat)<((2*L+2:Nat):Rat) := Rat.natCast_lt_natCast.mpr (by omega)
  exact ⟨(Rat.lt_div_iff hd).mpr (by grind),(Rat.div_lt_iff hd).mpr (by grind)⟩

theorem grid_nodup (L : Nat) : (grid L).Nodup := by
  unfold grid List.Nodup
  rw [List.pairwise_map]
  exact List.Pairwise.imp_of_mem (fun {a b} _ _ h h2=>h (gridT_inj L a b h2)) List.nodup_range

theorem grid_range (L : Nat) (t : Rat) (ht : t∈grid L) : 0<t ∧ t<1 := by
  obtain ⟨i,hi,he⟩ := List.mem_map.mp ht
  rw [← he]
  exact gridT_range L i (List.mem_range.mp hi)

theorem gridT_complement (L i : Nat) (hi : i<2*L+1) : gridT L (2*L-i)=1-gridT L i := by
  have h1:=gridT_mul L i
  have h2:=gridT_mul L (2*L-i)
  have hd:=grid_den_pos L
  have hN : (i+1)+(2*L-i+1)=2*L+2 := by omega
  have h3 : ((i+1:Nat):Rat)+((2*L-i+1:Nat):Rat)=((2*L+2:Nat):Rat) := by
    rw [← Rat.natCast_add,hN]
  have h4 : (gridT L (2*L-i)+gridT L i-1)*((2*L+2:Nat):Rat)=0 := by grind
  rcases Rat.mul_eq_zero.mp h4 with h | h <;> grind

theorem grid_complement (L : Nat) (t : Rat) (ht : t∈grid L) : 1-t∈grid L := by
  obtain ⟨i,hi,he⟩ := List.mem_map.mp ht
  have h:=List.mem_range.mp hi
  apply List.mem_map.mpr
  refine ⟨2*L-i,List.mem_range.mpr (by omega),?_⟩
  rw [gridT_complement L i h,he]

/- Final theorem: all 2L+1 distinct prescribed rational fixed points,
   finite probability coefficients, normalization, and strict nonidentity. -/
theorem arbitrarily_many_exact (L : Nat) : ∃ (p : Poly) (xs : List Rat),
    nonneg p ∧ ev p 1=1 ∧ xs.Nodup ∧ xs.length=2*L+1 ∧
    (∀ x∈xs, 0<x ∧ x<1 ∧ F p x=x) ∧ (∃ x : Rat, 0<x ∧ x<1 ∧ F p x<x) := by
  obtain ⟨p,hp,h1,hval⟩ := prescribed_values (grid L) (grid_nodup L) (grid_range L)
  let xs := (grid L).map node
  have hxs : xs.Nodup := map_node_nodup _ (grid_nodup L) (fun t ht=>(grid_range L t ht).1)
  have hlen : xs.length=2*L+1 := by simp [xs,grid]
  refine ⟨p,xs,hp,h1,hxs,hlen,?_,nonidentity hp h1⟩
  intro x hx
  obtain ⟨t,ht,he⟩ := List.mem_map.mp hx
  have htr := grid_range L t ht
  have hnr := node_range htr.1 htr.2
  have hv := hval t ht
  have hc := hval (1-t) (grid_complement L t ht)
  have hc' : pgf p (node (1-t))=t*t := by grind
  have hf := (prescribed_cycle hv hc').2.2.1
  rw [← he]
  exact ⟨hnr.1,hnr.2,hf⟩

#print axioms exact_interpolation
#print axioms prescribed_values
#print axioms nonidentity
#print axioms arbitrarily_many_exact
end MinimaxRational44
