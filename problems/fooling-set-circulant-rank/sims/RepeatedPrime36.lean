import Lean

namespace RepeatedPrime36

-- The cost of the best coprime two-factor split at E*q*r, q<r.
def target (E q r : Int) : Int := min (E+q*r-1) (E*q+r-1)

theorem common_block (D phi q r : Int) (hp : 1 ≤ phi)
    (hd : D+1 ≤ 2*phi) (hq : 0 ≤ q) (hr : q+2 ≤ r) :
    q*D+r-1 ≤ phi*(q+r-2)+1 := by
  have h1 := Int.mul_nonneg hq (show 0 ≤ 2*phi-D-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ phi-1 by omega) (show 0 ≤ r-q-2 by omega)
  have he : phi*(q+r-2)+1-(q*D+r-1) = q*(2*phi-D-1)+(phi-1)*(r-q-2) := by grind
  omega

theorem middle_extra (H D phi q r : Int) (hD : 0 ≤ D)
    (hphi : 0 ≤ phi) (hH : H ≤ 2*phi) (hr : q+2 ≤ r) :
    H-D ≤ (r-q)*phi := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) hphi
  omega

theorem high_extra (E H D q r : Int) (hD : 0 ≤ D) (hH : 0 ≤ H)
    (hE : 3*H ≤ E) (hr : q+2 ≤ r) : H-D ≤ (r-q)*(E-H) := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ r-q by omega) (show 0 ≤ E-H by omega)
  omega

-- Above the greatest common conductor, one must cover every level. The
-- extra cost of the larger q/r sector pays for all missing pure x modes.
-- `hi` includes all high pure modes, `mid` includes only the sector modes.
theorem no_qr_budget (E H D phi q r hi mid pure : Int)
    (hphi : 1 ≤ phi) (hd : D+1 ≤ 2*phi) (hq : 0 ≤ q) (hr : q+2 ≤ r)
    (hhi : q*(E-H) ≤ hi) (hm : (q-1)*(H-D) ≤ mid)
    (hex : H-D ≤ hi-q*(E-H) ∨ H-D ≤ mid-(q-1)*(H-D))
    (hpure : 1 ≤ pure) :
    E*q+r-1 ≤ hi+mid+phi*(q+r-2)+pure := by
  have hc := common_block D phi q r hphi hd hq hr
  have he : q*(E-H)+(q-1)*(H-D)+(H-D) = q*(E-D) := by grind
  have he' : q*(E-D)+q*D=E*q := by grind
  rcases hex with hh | hh <;> omega

theorem top_qr_dominates (phi q r : Int) (hp : 2 ≤ phi) (hq : 1 ≤ q) (hr : 3 ≤ r) :
    (q-1)*(phi+r-1) ≤ phi*(q-1)*(r-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ phi-2 by omega) (show 0 ≤ r-2 by omega)
  have he : phi*(r-1)-(phi+r-1) = (phi-2)*(r-2)+(r-3) := by grind
  have hd : phi+r-1 ≤ phi*(r-1) := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hd (show 0 ≤ q-1 by omega)
  have he' : (q-1)*(phi*(r-1))=phi*(q-1)*(r-1) := by grind
  omega

theorem large_q_mixed (E phi q r : Int) (hE : 9 ≤ E) (hp : 2*E ≤ 3*phi)
    (hq : 5 ≤ q) : target E q r ≤ (q-1)*(phi+r-1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ q-1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hE (show 0 ≤ 2*q-8 by omega)
  have he : (2*q-8)*9-3*q+6=15*q-66 := by grind
  have hbase : 0 ≤ (2*q-8)*E-3*q+6 := by omega
  by_cases hh : E ≤ r
  · have hm := Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ q-2 by omega)
    have he' : 3*((q-1)*(phi+r-1)-(E*q+r-1)) =
        (q-1)*(3*phi-2*E)+(2*q-8)*E-3*q+6+3*(q-2)*(r-E) := by grind
    have hpos := Int.mul_nonneg (show 0 ≤ q-1 by omega) (show 0 ≤ 3*phi-2*E by omega)
    have hpos' := Int.mul_nonneg (show 0 ≤ 3*(q-2) by omega) (show 0 ≤ r-E by omega)
    exact Int.le_trans (Int.min_le_right _ _) (by omega)
  · have he' : 3*((q-1)*(phi+r-1)-(E+q*r-1)) =
        (q-1)*(3*phi-2*E)+(2*q-8)*E-3*q+6+3*(E-r) := by grind
    have hpos := Int.mul_nonneg (show 0 ≤ q-1 by omega) (show 0 ≤ 3*phi-2*E by omega)
    exact Int.le_trans (Int.min_le_left _ _) (by omega)

theorem q3_top_r (E phi r : Int) (hE : 25 ≤ E) (hp : 4*E ≤ 5*phi) (hr : 5 ≤ r) :
    target E 3 r ≤ (phi+2)*(r-1) := by
  have hm := Int.mul_le_mul_of_nonneg_left (show 4 ≤ r-1 by omega) (show 0 ≤ phi+1 by omega)
  have hn := Int.mul_le_mul_of_nonneg_left (show 4 ≤ r-1 by omega) (show 0 ≤ phi-1 by omega)
  have he : (phi+2)*(r-1)-(E*3+r-1)=(phi+1)*(r-1)-3*E := by grind
  have he' : (phi+2)*(r-1)-(E+3*r-1)=(phi-1)*(r-1)-E-2 := by grind
  have hb : E*3+r-1 ≤ (phi+2)*(r-1) := by omega
  exact Int.le_trans (Int.min_le_right _ _) hb

theorem q3_extra_r (E phi r : Int) (hphi : E+2 ≤ 2*phi) :
    target E 3 r ≤ 2*phi+3*(r-1) := by
  have he : 2*phi+3*(r-1)-(E+3*r-1)=2*phi-E-2 := by grind
  exact Int.le_trans (Int.min_le_left _ _) (by omega)

theorem q3_final (E r : Int) (hE : E % 2 = 1) (hr : r % 2 = 1) (hne : E ≠ r) :
    target E 3 r ≤ 2*E+2*r-3 := by
  by_cases h : E ≤ r
  · have hh : E+2 ≤ r := by omega
    exact Int.le_trans (Int.min_le_right _ _) (by omega)
  · have hh : r+2 ≤ E := by omega
    exact Int.le_trans (Int.min_le_left _ _) (by omega)

-- The real/rational cross-additive identity: taking a mixed discrete
-- difference of a product that vanishes everywhere removes all same-axis
-- terms. No Fourier assertion is assumed in this algebraic lemma.
theorem cross_diff {X Z : Type} (a c : X → Rat) (b d : Z → Rat)
    (h : ∀ x z, (a x+b z)*(c x+d z)=0) (x x' : X) (z z' : Z) :
    (a x-a x')*(d z-d z')+(c x-c x')*(b z-b z')=0 := by
  have h1 := h x z
  have h2 := h x' z
  have h3 := h x z'
  have h4 := h x' z'
  grind

theorem cross_affine {X Z : Type} (a c : X → Rat) (b d : Z → Rat)
    (x0 : X) (z0 : Z)
    (ha : ∃ x x', a x ≠ a x') (hc : ∃ x x', c x ≠ c x')
    (hb : ∃ z z', b z ≠ b z')
    (h : ∀ x z, (a x+b z)*(c x+d z)=0) :
    ∃ k A B : Rat, k ≠ 0 ∧ (∀ x, c x = k*a x+A) ∧ (∀ z, d z = -k*b z+B) := by
  obtain ⟨z1,z2,hb12⟩ := hb
  obtain ⟨x1,x2,ha12⟩ := ha
  let k := -(d z1-d z2)/(b z1-b z2)
  have hbne : b z1-b z2 ≠ 0 := by grind
  have hratio : ∀ x x', c x-c x'=k*(a x-a x') := by
    intro x x'
    have hh := cross_diff a c b d h x x' z1 z2
    dsimp [k]
    grind
  have hk : k ≠ 0 := by
    obtain ⟨u,v,hh⟩ := hc
    intro hn
    have he := hratio u v
    rw [hn] at he
    grind
  let A := c x0-k*a x0
  let B := d z0+k*b z0
  have hC : ∀ x, c x=k*a x+A := by
    intro x
    have hh := hratio x x0
    dsimp [A]
    grind
  have hD : ∀ z, d z = -k*b z+B := by
    intro z
    have hh := cross_diff a c b d h x1 x2 z z0
    have he := hratio x1 x2
    have hane : a x1-a x2 ≠ 0 := by grind
    dsimp [B]
    grind
  exact ⟨k,A,B,hk,hC,hD⟩

-- Abstract exact conductor functional L (kills constants, inversion
-- invariant), and ordinary z-average M (preserves constants). The finite
-- averages used below instantiate these hypotheses, not a Fourier oracle.
theorem forced_three_sector {X Z : Type}
    (x0 : X) (z0 : Z) (nx : X → X) (nz : Z → Z)
    (hnx : ∀ x, nx (nx x)=x) (hnz : ∀ z, nz (nz z)=z) (hz0 : nz z0=z0)
    (a0 a1 a2 : X → Rat) (b0 b1 b2 : Z → Rat)
    (L : (X → Rat) → Rat) (M : (Z → Rat) → Rat)
    (hLa : ∀ f k c, L (fun x => k*f x+c)=k*L f)
    (hLr : ∀ f, L (fun x => f (nx x))=L f)
    (hMa : ∀ f k c, M (fun z => k*f z+c)=k*M f+c)
    (hMr : ∀ f, M (fun z => f (nz z))=M f)
    (hb1 : M b1=0) (hb2 : M b2=0)
    (hbs : ∀ z, b0 z+b1 z+b2 z=0)
    (hb0nc : ∃ z z', b0 z ≠ b0 z') (hb0 : b0 z0 ≠ 0)
    (hcross : ∀ x z, (a1 x+b1 z)*(a2 (nx x)+b2 (nz z))=0)
    (hL0 : L a0 ≠ 0) : ¬ (L a1=L a0 ∧ L a2=L a0) := by
  intro hEq
  have hL1 : L a1 ≠ 0 := by rw [hEq.1]; exact hL0
  have hL2 : L a2 ≠ 0 := by rw [hEq.2]; exact hL0
  have nonconst : ∀ f : X → Rat, L f ≠ 0 → ∃ x x', f x ≠ f x' := by
    intro f hf
    apply Classical.byContradiction
    intro hn
    have hconst : ∀ x, f x=f x0 := by
      intro x
      apply Classical.byContradiction
      intro hh
      exact hn ⟨x,x0,hh⟩
    have he : (fun x => (0 : Rat)*f x+f x0)=f := by
      funext x
      rw [hconst x]
      grind
    have hh := hLa f 0 (f x0)
    rw [he] at hh
    grind
  have ha := nonconst a1 hL1
  have hc0 := nonconst a2 hL2
  have hc : ∃ x x', a2 (nx x) ≠ a2 (nx x') := by
    obtain ⟨u,v,h⟩ := hc0
    exact ⟨nx u,nx v,by simpa only [hnx] using h⟩
  have hb : ∃ z z', b1 z ≠ b1 z' := by
    apply Classical.byContradiction
    intro hn
    have hb1c : ∀ z, b1 z=b1 z0 := by
      intro z
      apply Classical.byContradiction
      intro hh
      exact hn ⟨z,z0,hh⟩
    obtain ⟨u,v,hauv⟩ := ha
    have hx : ∃ x, a1 x+b1 z0 ≠ 0 := by
      by_cases h : a1 u+b1 z0=0
      · exact ⟨v,by grind⟩
      · exact ⟨u,h⟩
    obtain ⟨x,hx⟩ := hx
    have hb2c : ∀ z, b2 z= -a2 (nx x) := by
      intro z
      have hh := hcross x (nz z)
      rw [hb1c (nz z),hnz z] at hh
      grind
    obtain ⟨z,z',hneq⟩ := hb0nc
    have hh := hbs z
    have hh' := hbs z'
    rw [hb1c z,hb2c z] at hh
    rw [hb1c z',hb2c z'] at hh'
    grind
  obtain ⟨k,A,B,hk,hC,hD⟩ := cross_affine a1 (fun x => a2 (nx x)) b1
    (fun z => b2 (nz z)) x0 z0 ha hc hb hcross
  have eC : (fun x => a2 (nx x))=(fun x => k*a1 x+A) := funext hC
  have eD : (fun z => b2 (nz z))=(fun z => -k*b1 z+B) := funext hD
  have hC' := hLr a2
  rw [eC,hLa] at hC'
  rw [hEq.1,hEq.2] at hC'
  have hk1 : k=1 := by grind
  have hD' := hMr b2
  rw [eD,hMa,hb1,hb2] at hD'
  have hB : B=0 := by grind
  have hf := hD z0
  change b2 (nz z0)=-k*b1 z0+B at hf
  rw [hz0,hk1,hB] at hf
  have hh := hbs z0
  grind

-- Finite rational averages realizing the abstract functionals exactly.
def sumF (xs : List α) (f : α → Rat) : Rat := (xs.map f).sum

@[simp] theorem sumF_nil (f : α → Rat) : sumF [] f=0 := rfl
@[simp] theorem sumF_cons (x : α) (xs : List α) (f : α → Rat) :
    sumF (x::xs) f=f x+sumF xs f := rfl

theorem sumF_affine (xs : List α) (f : α → Rat) (k c : Rat) :
    sumF xs (fun x => k*f x+c)=k*sumF xs f+c*(xs.length : Rat) := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    simp only [sumF_cons,ih,List.length_cons,Rat.natCast_add,Rat.natCast_ofNat]
    grind

theorem sumF_add (xs : List α) (f g : α → Rat) :
    sumF xs (fun x => f x+g x)=sumF xs f+sumF xs g := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih => simp only [sumF_cons,ih]; grind

theorem sumF_perm {xs ys : List α} (hp : xs.Perm ys) (f : α → Rat) :
    sumF xs f=sumF ys f := by
  induction hp with
  | nil => rfl
  | cons x _ ih => simp only [sumF_cons,ih]
  | swap x y l => simp only [sumF_cons]; grind
  | trans _ _ ih ih' => exact ih.trans ih'

def avg (xs : List α) (f : α → Rat) : Rat := sumF xs f/(xs.length : Rat)

theorem avg_affine (xs : List α) (hx : 0 < xs.length) (f : α → Rat) (k c : Rat) :
    avg xs (fun x => k*f x+c)=k*avg xs f+c := by
  unfold avg
  rw [sumF_affine]
  have hn := Rat.natCast_pos.mpr hx
  grind

theorem avg_add (xs : List α) (f g : α → Rat) :
    avg xs (fun x => f x+g x)=avg xs f+avg xs g := by
  unfold avg
  rw [sumF_add]
  grind

theorem avg_rev (xs : List α) (nx : α → α) (hp : (xs.map nx).Perm xs) (f : α → Rat) :
    avg xs (fun x => f (nx x))=avg xs f := by
  have he := sumF_perm hp f
  unfold sumF at he
  rw [List.map_map] at he
  exact congrArg (fun z : Rat => z/(xs.length : Rat)) he

def conductor (us vs : List α) (f : α → Rat) : Rat := avg us f-avg vs f

theorem conductor_affine (us vs : List α) (hu : 0 < us.length) (hv : 0 < vs.length)
    (f : α → Rat) (k c : Rat) :
    conductor us vs (fun x => k*f x+c)=k*conductor us vs f := by
  unfold conductor
  rw [avg_affine _ hu,avg_affine _ hv]
  grind

theorem conductor_add (us vs : List α) (f g : α → Rat) :
    conductor us vs (fun x => f x+g x)=conductor us vs f+conductor us vs g := by
  unfold conductor
  rw [avg_add,avg_add]
  grind

theorem conductor_rev (us vs : List α) (nx : α → α)
    (hu : (us.map nx).Perm us) (hv : (vs.map nx).Perm vs) (f : α → Rat) :
    conductor us vs (fun x => f (nx x))=conductor us vs f := by
  unfold conductor
  rw [avg_rev _ _ hu,avg_rev _ _ hv]

def delta [DecidableEq α] (x0 x : α) : Rat := if x=x0 then 1 else 0

theorem sumF_delta [DecidableEq α] (xs : List α) (x0 : α) :
    sumF xs (delta x0)=(xs.count x0 : Rat) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [sumF_cons,ih,List.count_cons,beq_iff_eq,delta]
    split <;> simp [Rat.natCast_add] <;> grind

-- A proper smaller subgroup and the next larger one each contain the origin
-- once and are inversion-invariant. Their average difference is nonzero on
-- delta, and on every skew selector whose sum with its reverse is 1-delta.
theorem conductor_delta_nonzero [DecidableEq α] (us vs : List α) (x0 : α)
    (hu : 0 < us.length) (huv : us.length < vs.length)
    (hcu : us.count x0=1) (hcv : vs.count x0=1) :
    conductor us vs (delta x0) ≠ 0 := by
  unfold conductor avg
  rw [sumF_delta,sumF_delta,hcu,hcv]
  have hu' := Rat.natCast_pos.mpr hu
  have huv' : (us.length : Rat)<(vs.length : Rat) := by exact_mod_cast huv
  grind

theorem conductor_skew_nonzero [DecidableEq α] (us vs : List α) (x0 : α) (nx : α → α)
    (hu : 0 < us.length) (huv : us.length < vs.length)
    (hcu : us.count x0=1) (hcv : vs.count x0=1)
    (hpu : (us.map nx).Perm us) (hpv : (vs.map nx).Perm vs)
    (f : α → Rat) (hskew : ∀ x, f x+f (nx x)=1-delta x0 x) :
    conductor us vs f ≠ 0 := by
  have hv : 0 < vs.length := by omega
  have he : (fun x => f x+f (nx x))=(fun x => (-1 : Rat)*delta x0 x+1) := by
    funext x
    have hh := hskew x
    grind
  have h := conductor_add us vs f (fun x => f (nx x))
  rw [he,conductor_rev _ _ _ hpu hpv,conductor_affine _ _ hu hv] at h
  have hn := conductor_delta_nonzero us vs x0 hu huv hcu hcv
  grind

-- Concrete finite averaging instance of the exceptional factor-three gate.
theorem finite_forced_sector {X Z : Type}
    (x0 : X) (z0 : Z) (nx : X → X) (nz : Z → Z)
    (hnx : ∀ x, nx (nx x)=x) (hnz : ∀ z, nz (nz z)=z) (hz0 : nz z0=z0)
    (us vs : List X) (zs : List Z)
    (hu : 0 < us.length) (hv : 0 < vs.length) (hz : 0 < zs.length)
    (hpu : (us.map nx).Perm us) (hpv : (vs.map nx).Perm vs) (hpz : (zs.map nz).Perm zs)
    (a0 a1 a2 : X → Rat) (b0 b1 b2 : Z → Rat)
    (hb1 : avg zs b1=0) (hb2 : avg zs b2=0)
    (hbs : ∀ z, b0 z+b1 z+b2 z=0)
    (hb0nc : ∃ z z', b0 z ≠ b0 z') (hb0 : b0 z0 ≠ 0)
    (hcross : ∀ x z, (a1 x+b1 z)*(a2 (nx x)+b2 (nz z))=0)
    (hL0 : conductor us vs a0 ≠ 0) :
    ¬ (conductor us vs a1=conductor us vs a0 ∧ conductor us vs a2=conductor us vs a0) := by
  exact forced_three_sector x0 z0 nx nz hnx hnz hz0 a0 a1 a2 b0 b1 b2
    (conductor us vs) (avg zs) (conductor_affine us vs hu hv)
    (conductor_rev us vs nx hpu hpv) (avg_affine zs hz) (avg_rev zs nz hpz)
    hb1 hb2 hbs hb0nc hb0 hcross hL0

#print axioms common_block
#print axioms middle_extra
#print axioms high_extra
#print axioms no_qr_budget
#print axioms top_qr_dominates
#print axioms large_q_mixed
#print axioms q3_top_r
#print axioms q3_extra_r
#print axioms q3_final
#print axioms cross_diff
#print axioms cross_affine
#print axioms forced_three_sector
#print axioms conductor_delta_nonzero
#print axioms conductor_skew_nonzero
#print axioms finite_forced_sector

end RepeatedPrime36
