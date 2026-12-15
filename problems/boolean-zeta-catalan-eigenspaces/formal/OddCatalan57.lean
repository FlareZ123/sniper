import Lean
import Std

/-! Independent all-degree algebraic core of the Racah/Legendre argument.
    Only Lean + Std; no mathlib or additional axioms. -/
namespace OddCatalan57

set_option maxHeartbeats 1000000

private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have h : 0 ≤ -x := by grind
    have h' := Rat.mul_nonneg h h
    grind

-- F_a(x) = product of (x-b)(x+b+1), b<a.
def falling : Nat → Rat → Rat
  | 0, _ => 1
  | a+1, x => falling a x * (x-(a:Rat))*(x+(a:Rat)+1)

theorem falling_up (a : Nat) (x : Rat) :
    falling (a+1) (x+1)-falling (a+1) x =
      2*((a:Rat)+1)*(x+(a:Rat)+1)*falling a x := by
  induction a with
  | zero => simp [falling]; grind
  | succ a ih =>
    have h : falling (a+1) (x+1) = falling (a+1) x +
        2*((a:Rat)+1)*(x+(a:Rat)+1)*falling a x := by grind
    simp only [falling, Rat.natCast_add] at h ⊢
    grind

theorem falling_down (a : Nat) (x : Rat) :
    falling (a+1) (x-1)-falling (a+1) x =
      -2*((a:Rat)+1)*(x-(a:Rat))*falling a x := by
  induction a with
  | zero => simp [falling]; grind
  | succ a ih =>
    have h : falling (a+1) (x-1) = falling (a+1) x -
        2*((a:Rat)+1)*(x-(a:Rat))*falling a x := by grind
    simp only [falling, Rat.natCast_add] at h ⊢
    grind

-- Numerators of the two birth/death coefficients (with n+1 written N).
def birth (N x : Rat) := (x+1)*(N^2-(x+1)^2)
def death (N x : Rat) := x*(N^2-x^2)

theorem birth_death_collect (N x a : Rat) :
    birth N x * (x+a) - death N x * (x-a+1) =
      (2*x+1)*(a*N^2-a-(a+1)*x*(x+1)) := by
  unfold birth death
  grind

theorem racah_difference (N x : Rat) (a : Nat) :
    birth N x * (falling (a+1) (x+1)-falling (a+1) x) +
    death N x * (falling (a+1) (x-1)-falling (a+1) x) =
    2*(2*x+1)*(-((a:Rat)+1)*((a:Rat)+2)*falling (a+1) x +
      ((a:Rat)+1)^2*(N^2-((a:Rat)+1)^2)*falling a x) := by
  rw [falling_up, falling_down]
  have h := birth_death_collect N x ((a:Rat)+1)
  simp only [falling]
  calc
    _ = 2*((a:Rat)+1)*falling a x *
        (birth N x*(x+(a:Rat)+1)-death N x*(x-(a:Rat))) := by grind
    _ = _ := by grind

-- Exact finite sum over 0 <= i < n.
def rsum : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => rsum n f + f n

theorem rsum_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i<n → f i=g i) : rsum n f=rsum n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [rsum]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem rsum_add (n : Nat) (f g : Nat → Rat) :
    rsum n (fun i => f i+g i)=rsum n f+rsum n g := by
  induction n with
  | zero => simp [rsum] <;> grind
  | succ n ih => simp only [rsum]; rw [ih]; grind

theorem rsum_sub (n : Nat) (f g : Nat → Rat) :
    rsum n (fun i => f i-g i)=rsum n f-rsum n g := by
  induction n with
  | zero => simp [rsum] <;> grind
  | succ n ih => simp only [rsum]; rw [ih]; grind

theorem rsum_mul_left (n : Nat) (f : Nat → Rat) (c : Rat) :
    rsum n (fun i => c*f i)=c*rsum n f := by
  induction n with
  | zero => simp [rsum] <;> grind
  | succ n ih => simp only [rsum]; rw [ih]; grind

theorem rsum_mul_right (n : Nat) (f : Nat → Rat) (c : Rat) :
    rsum n (fun i => f i*c)=rsum n f*c := by
  induction n with
  | zero => simp [rsum] <;> grind
  | succ n ih => simp only [rsum]; rw [ih]; grind

theorem rsum_zero (n : Nat) : rsum n (fun _ => 0)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [rsum, ih] <;> grind

theorem rsum_nonneg (n : Nat) (f : Nat → Rat) (h : ∀ i, i<n → 0≤f i) :
    0≤rsum n f := by
  induction n with
  | zero => simp [rsum] <;> grind
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hq := h n (by omega)
    simp only [rsum]
    grind

theorem rsum_single (n j : Nat) (f : Nat → Rat) (hj : j<n) :
    rsum n (fun i => if i=j then f i else 0)=f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n=j
    · have h0 : rsum n (fun i => if i=j then f i else 0)=0 := by
        calc
          _ = rsum n (fun _ => 0) := by
            apply rsum_congr
            intro i hi
            have : i≠j := by omega
            simp [this]
          _ = 0 := rsum_zero n
      simp [rsum, h] <;> grind
    · have hh : j<n := by omega
      simp [rsum, h, ih hh] <;> grind

theorem rsum_swap (n m : Nat) (f : Nat → Nat → Rat) :
    rsum n (fun i => rsum m (fun j => f i j)) =
    rsum m (fun j => rsum n (fun i => f i j)) := by
  induction n with
  | zero => simp [rsum, rsum_zero]
  | succ n ih =>
    simp only [rsum, ih]
    rw [rsum_add]

-- Summation by parts for an arbitrary finite weighted path.
def divergence (h : Nat → Rat) (i : Nat) := h i - (if i=0 then 0 else h (i-1))

theorem discrete_green (n : Nat) (f h : Nat → Rat) :
    rsum (n+1) (fun i => f i * divergence h i) =
      f n*h n - rsum n (fun i => (f (i+1)-f i)*h i) := by
  induction n with
  | zero => simp [rsum, divergence] <;> grind
  | succ n ih =>
    simp only [rsum, divergence, Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel]
    simp only [rsum, divergence] at ih
    grind

-- Weighted eigenvectors of a symmetric path operator are orthogonal.
def flux (e f : Nat → Rat) (i : Nat) := e i*(f (i+1)-f i)

theorem flux_self_adjoint (n : Nat) (e f g : Nat → Rat) (he : e n=0) :
    rsum (n+1) (fun i => f i*divergence (flux e g) i) =
    rsum (n+1) (fun i => g i*divergence (flux e f) i) := by
  rw [discrete_green, discrete_green]
  have hf : flux e f n=0 := by unfold flux; rw [he]; grind
  have hg : flux e g n=0 := by unfold flux; rw [he]; grind
  rw [hf,hg]
  have hs : rsum n (fun i => (f (i+1)-f i)*flux e g i) =
      rsum n (fun i => (g (i+1)-g i)*flux e f i) := by
    apply rsum_congr
    intro i hi
    unfold flux
    grind
  rw [hs]
  grind

theorem eigen_orthogonal (n : Nat) (e w f g : Nat → Rat) (a b : Rat)
    (he : e n=0) (hne : a≠b)
    (hf : ∀ i, i≤n → divergence (flux e f) i=a*w i*f i)
    (hg : ∀ i, i≤n → divergence (flux e g) i=b*w i*g i) :
    rsum (n+1) (fun i => w i*f i*g i)=0 := by
  let d := rsum (n+1) (fun i => w i*f i*g i)
  have h1 : rsum (n+1) (fun i => f i*divergence (flux e g) i)=b*d := by
    rw [← rsum_mul_left]
    apply rsum_congr
    intro i hi
    rw [hg i (by omega)]
    grind
  have h2 : rsum (n+1) (fun i => g i*divergence (flux e f) i)=a*d := by
    rw [← rsum_mul_left]
    apply rsum_congr
    intro i hi
    rw [hf i (by omega)]
    grind
  have hs := flux_self_adjoint n e f g he
  rw [h1,h2] at hs
  have hh : (b-a)*d=0 := by grind
  have hba : b-a≠0 := by grind
  have hd := Rat.mul_eq_zero.mp hh
  exact hd.resolve_left hba

-- Matrix multiplication, with finite index set [0,n).
def matMul (n : Nat) (A B : Nat → Nat → Rat) (i j : Nat) :=
  rsum n (fun h => A i h*B h j)

theorem matMul_assoc (n : Nat) (A B C : Nat → Nat → Rat) (i j : Nat) :
    matMul n (matMul n A B) C i j = matMul n A (matMul n B C) i j := by
  unfold matMul
  calc
    _ = rsum n (fun h => rsum n (fun k => A i k*B k h*C h j)) := by
      apply rsum_congr
      intro h hh
      rw [rsum_mul_right]
    _ = rsum n (fun k => rsum n (fun h => A i k*B k h*C h j)) := rsum_swap ..
    _ = _ := by
      apply rsum_congr
      intro k hk
      rw [← rsum_mul_left]
      apply rsum_congr
      intro h hh
      grind

-- Orthogonal rows of a symmetric kernel with a nonzero constant first
-- column all have the same normalized squared norm (the first one).
def weighted (w : Nat → Rat) (C : Nat → Nat → Rat) (i j : Nat) := C i j*w j

def rowNorm (n : Nat) (w : Nat → Rat) (C : Nat → Nat → Rat) (i : Nat) :=
  rsum n (fun j => w j*C i j*C i j)*w i

theorem weighted_square_diagonal (n : Nat) (w : Nat → Rat) (C : Nat → Nat → Rat)
    (hs : ∀ i j, i<n → j<n → C i j=C j i)
    (ho : ∀ i j, i<n → j<n → i≠j → rsum n (fun k => w k*C i k*C j k)=0)
    (i j : Nat) (hi : i<n) (hj : j<n) :
    matMul n (weighted w C) (weighted w C) i j =
      if i=j then rowNorm n w C i else 0 := by
  have h : matMul n (weighted w C) (weighted w C) i j =
      rsum n (fun k => w k*C i k*C j k)*w j := by
    unfold matMul
    rw [← rsum_mul_right]
    apply rsum_congr
    intro k hk
    unfold weighted
    rw [hs k j hk hj]
    grind
  rw [h]
  by_cases he : i=j
  · subst j
    simp [rowNorm]
  · rw [ho i j hi hj he]
    simp [he]

theorem weighted_isometry (n : Nat) (w : Nat → Rat) (C : Nat → Nat → Rat)
    (hn : 0<n) (hs : ∀ i j, i<n → j<n → C i j=C j i)
    (ho : ∀ i j, i<n → j<n → i≠j → rsum n (fun k => w k*C i k*C j k)=0)
    (hcol : ∀ i, i<n → C i 0*w 0 ≠ 0)
    (hfirst : rowNorm n w C 0=1)
    (i j : Nat) (hi : i<n) (hj : j<n) :
    matMul n (weighted w C) (weighted w C) i j = if i=j then 1 else 0 := by
  let M := weighted w C
  let MM := matMul n M M
  have hd : ∀ a b, a<n → b<n → MM a b=if a=b then rowNorm n w C a else 0 := by
    intro a b ha hb
    exact weighted_square_diagonal n w C hs ho a b ha hb
  have hleft : matMul n MM M i 0 = rowNorm n w C i*M i 0 := by
    unfold matMul
    calc
      _ = rsum n (fun k => if k=i then rowNorm n w C k*M k 0 else 0) := by
        apply rsum_congr
        intro k hk
        rw [hd i k hi hk]
        by_cases h : k=i
        · subst k; simp
        · have h' : i≠k := Ne.symm h
          simp [h,h']
      _ = _ := rsum_single n i _ hi
  have hright : matMul n M MM i 0 = M i 0*rowNorm n w C 0 := by
    unfold matMul
    calc
      _ = rsum n (fun k => if k=0 then M i k*rowNorm n w C k else 0) := by
        apply rsum_congr
        intro k hk
        rw [hd k 0 hk hn]
        by_cases h : k=0 <;> simp [h]
      _ = _ := rsum_single n 0 _ hn
  have ha : matMul n MM M i 0=matMul n M MM i 0 := matMul_assoc n M M M i 0
  rw [hleft,hright,hfirst] at ha
  have hp : (rowNorm n w C i-1)*M i 0=0 := by grind
  have hM : M i 0≠0 := hcol i hi
  have hD : rowNorm n w C i-1=0 := (Rat.mul_eq_zero.mp hp).resolve_right hM
  have hDi : rowNorm n w C i=1 := by grind
  exact (hd i j hi hj).trans (by rw [hDi])

-- All-degree rational quadratic-form inequality in the same normalization.
def dot (n : Nat) (a b : Nat → Rat) := rsum n (fun i => a i*b i)
def mv (n : Nat) (C : Nat → Nat → Rat) (a : Nat → Rat) (i : Nat) :=
  rsum n (fun j => C i j*a j)

theorem norm_isometry (n : Nat) (w : Nat → Rat) (C : Nat → Nat → Rat)
    (hs : ∀ i j, i<n → j<n → C i j=C j i)
    (hiso : ∀ i j, i<n → j<n →
      matMul n (weighted w C) (weighted w C) i j = if i=j then 1 else 0)
    (hw : ∀ i, i<n → w i≠0) (a : Nat → Rat) :
    rsum n (fun i => w i*mv n C a i*mv n C a i) =
      rsum n (fun i => a i*a i/w i) := by
  have hinner : ∀ i j, i<n → j<n →
      rsum n (fun k => w k*C k i*C k j) = if i=j then 1/w i else 0 := by
    intro i j hi hj
    have he : rsum n (fun k => w k*C k i*C k j)*w j =
        matMul n (weighted w C) (weighted w C) i j := by
      unfold matMul
      rw [← rsum_mul_right]
      apply rsum_congr
      intro k hk
      unfold weighted
      rw [hs k i hk hi]
      grind
    rw [hiso i j hi hj] at he
    by_cases h : i=j
    · subst j
      simp only [ite_true] at he ⊢
      have hn := hw i hi
      grind
    · simp [h] at he ⊢
      exact (Rat.mul_eq_zero.mp he).resolve_right (hw j hj)
  unfold mv
  calc
    _ = rsum n (fun k => rsum n (fun i => rsum n (fun j =>
        a i*a j*(w k*C k i*C k j)))) := by
      apply rsum_congr
      intro k hk
      calc
        _ = rsum n (fun i => (w k*(C k i*a i))*rsum n (fun j => C k j*a j)) := by
          rw [rsum_mul_right, rsum_mul_left]
        _ = _ := by
          apply rsum_congr
          intro i hi
          rw [← rsum_mul_left]
          apply rsum_congr
          intro j hj
          grind
    _ = rsum n (fun i => rsum n (fun k => rsum n (fun j =>
        a i*a j*(w k*C k i*C k j)))) := rsum_swap ..
    _ = rsum n (fun i => rsum n (fun j => rsum n (fun k =>
        a i*a j*(w k*C k i*C k j)))) := by
      apply rsum_congr
      intro i hi
      exact rsum_swap ..
    _ = rsum n (fun i => rsum n (fun j =>
        a i*a j*(if i=j then 1/w i else 0))) := by
      apply rsum_congr
      intro i hi
      apply rsum_congr
      intro j hj
      rw [rsum_mul_left,hinner i j hi hj]
    _ = _ := by
      apply rsum_congr
      intro i hi
      calc
        _ = rsum n (fun j => if j=i then a j*a j/w j else 0) := by
          apply rsum_congr
          intro j hj
          by_cases h : i=j
          · subst j; simp; grind
          · simp [h, Ne.symm h]
        _ = _ := rsum_single n i _ hi

theorem quadratic_bound (n : Nat) (w : Nat → Rat) (a b : Nat → Rat)
    (hw : ∀ i, i<n → 0<w i)
    (hb : rsum n (fun i => w i*b i*b i)=rsum n (fun i => a i*a i/w i)) :
    -(rsum n (fun i => a i*a i/w i)) ≤ dot n a b ∧
      dot n a b ≤ rsum n (fun i => a i*a i/w i) := by
  let Q := rsum n (fun i => a i*a i/w i)
  have hs : ∀ (e : Rat), e=1 ∨ e= -1 → 0≤2*Q+2*e*dot n a b := by
    intro e he
    have hpos : 0≤rsum n (fun i => w i*(a i/w i+e*b i)*(a i/w i+e*b i)) := by
      apply rsum_nonneg
      intro i hi
      have hh := Rat.mul_nonneg (Rat.le_of_lt (hw i hi)) (sq_nonneg (a i/w i+e*b i))
      grind
    have heq : rsum n (fun i => w i*(a i/w i+e*b i)*(a i/w i+e*b i)) =
        2*Q+2*e*dot n a b := by
      have h := rsum_congr n (fun i => w i*(a i/w i+e*b i)*(a i/w i+e*b i))
        (fun i => a i*a i/w i + w i*b i*b i + (2*e)*(a i*b i)) (by
          intro i hi
          have hp := hw i hi
          rcases he with h|h <;> rw [h] <;> grind)
      rw [h, rsum_add, rsum_add, rsum_mul_left, hb]
      unfold Q dot
      grind
    rwa [heq] at hpos
  have hp := hs 1 (Or.inl rfl)
  have hm := hs (-1) (Or.inr rfl)
  change -Q≤dot n a b ∧ dot n a b≤Q
  constructor <;> grind

-- Instantiate the abstract isometry with the exact Racah kernel.
def deg (i : Nat) : Rat := (i:Rat)*((i:Rat)+1)
def wt (i : Nat) : Rat := 2*(i:Rat)+1
def Nrat (n : Nat) : Rat := (n:Rat)+1
def beta (n a : Nat) : Rat := (a:Rat)^2*((Nrat n)^2-(a:Rat)^2)
def edge (n i : Nat) : Rat := birth (Nrat n) (i:Rat)/2

theorem falling_nat_vanish (a i : Nat) (h : i<a) : falling a (i:Rat)=0 := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h' : i<a
    · simp only [falling, ih h']; grind
    · have hia : i=a := by omega
      subst i
      simp only [falling]
      grind

theorem weight_sum (n : Nat) : rsum n wt=(n:Rat)^2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [rsum, ih, wt, Rat.natCast_add]
    grind

theorem edge_end (n : Nat) : edge n n=0 := by
  unfold edge birth Nrat
  grind

theorem flux_linearity (e f g : Nat → Rat) (c : Rat) (i : Nat) :
    divergence (flux e (fun x => f x+c*g x)) i =
      divergence (flux e f) i+c*divergence (flux e g) i := by
  unfold divergence flux
  by_cases h : i=0 <;> simp only [h, ite_true, ite_false] <;> grind

theorem falling_flux (n a i : Nat) :
    divergence (flux (edge n) (fun x => falling (a+1) (x:Rat))) i =
      wt i * (-deg (a+1)*falling (a+1) (i:Rat) +
        beta n (a+1)*falling a (i:Rat)) := by
  have h := racah_difference (Nrat n) (i:Rat) a
  unfold edge divergence flux
  by_cases hi : i=0
  · subst i
    simp only [ite_true, wt, deg, beta, Rat.natCast_add] at *
    have hz : death (Nrat n) ((0:Nat):Rat)=0 := by unfold death; grind
    rw [hz] at h
    grind
  · have hip : i-1+1=i := by omega
    have hc : ((i-1:Nat):Rat)=(i:Rat)-1 := by
      have hh := congrArg (fun x : Nat => (x:Rat)) hip
      simp only [Rat.natCast_add] at hh
      grind
    have hbd : birth (Nrat n) (((i-1:Nat):Rat))=death (Nrat n) (i:Rat) := by
      rw [hc]
      unfold birth death
      grind
    simp only [hi, ite_false, hip, Rat.natCast_add]
    rw [hbd,hc]
    unfold wt deg beta
    simp only [Rat.natCast_add]
    grind

def polyRow (a : Nat) (u : Nat → Rat) (x : Nat) : Rat :=
  rsum (a+1) (fun b => u b*falling b (x:Rat))

theorem polyRow_flux (n a i : Nat) (u : Nat → Rat) (lambda : Rat)
    (hu : ∀ b, b<a → beta n (b+1)*u (b+1)= (deg b-lambda)*u b) :
    divergence (flux (edge n) (polyRow a u)) i =
      wt i*(-lambda*polyRow a u i + (lambda-deg a)*u a*falling a (i:Rat)) := by
  induction a with
  | zero =>
    unfold polyRow
    simp only [rsum, falling, deg, flux, divergence]
    by_cases hi : i=0 <;> simp only [hi, ite_true, ite_false] <;> grind
  | succ a ih =>
    have hprev := ih (fun b hb => hu b (by omega))
    have hrec := hu a (by omega)
    have hr : polyRow (a+1) u = (fun x => polyRow a u x+u (a+1)*falling (a+1) (x:Rat)) := by
      funext x
      rfl
    rw [hr, flux_linearity, hprev, falling_flux]
    grind

-- The denominator of the recurrence is nonzero at every used index.
theorem beta_ne_zero (n a : Nat) (ha : 0<a) (han : a≤n) : beta n a≠0 := by
  have h1 : (0:Rat)<(a:Rat) := Rat.natCast_lt_natCast.mpr ha
  have h2 : (a:Rat) < Nrat n := by
    have h := Rat.natCast_lt_natCast.mpr (show a<n+1 by omega)
    simp only [Rat.natCast_add] at h
    exact h
  have hn : (0:Rat) < Nrat n := by grind
  have hsum : (a:Rat)+Nrat n ≠ 0 := by grind
  have hdif : Nrat n-(a:Rat)≠0 := by grind
  have hf : (Nrat n-(a:Rat))*(Nrat n+(a:Rat)) ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h|h <;> grind
  unfold beta
  intro h
  rcases Rat.mul_eq_zero.mp h with h|h
  · have hh : (a:Rat)*(a:Rat)=0 := by grind
    rcases Rat.mul_eq_zero.mp hh with h'|h' <;> grind
  · apply hf
    grind

def coeff (n : Nat) : Nat → Rat
  | 0 => 1/Nrat n
  | a+1 => -coeff n a / beta n (a+1)

def rrow (n j a : Nat) : Rat := coeff n a*falling a (j:Rat)

theorem rrow_recurrence (n j a : Nat) (ha : a<n) :
    beta n (a+1)*rrow n j (a+1) = (deg a-deg j)*rrow n j a := by
  have h := beta_ne_zero n (a+1) (by omega) (by omega)
  unfold rrow
  simp only [coeff, falling, deg]
  grind

def racah (n i j : Nat) : Rat := polyRow n (rrow n i) j

theorem racah_symm (n i j : Nat) : racah n i j=racah n j i := by
  unfold racah polyRow rrow
  apply rsum_congr
  intro a ha
  grind

theorem racah_eigen (n j i : Nat) (hj : j≤n) :
    divergence (flux (edge n) (racah n j)) i =
      -deg j*wt i*racah n j i := by
  have h := polyRow_flux n n i (rrow n j) (deg j) (fun a ha => rrow_recurrence n j a ha)
  change divergence (flux (edge n) (racah n j)) i = _ at h
  change _ = wt i*(-deg j*racah n j i + (deg j-deg n)*rrow n j n*falling n (i:Rat)) at h
  have hz : (deg j-deg n)*rrow n j n=0 := by
    by_cases he : j=n
    · rw [he]; grind
    · have hv := falling_nat_vanish n j (by omega)
      unfold rrow
      rw [hv]
      grind
  rw [h]
  grind

theorem deg_injective (i j : Nat) (h : i≠j) : deg i≠deg j := by
  have he : (i:Rat) ≠ (j:Rat) := by simpa using h
  have hi := Rat.natCast_nonneg (a:=i)
  have hj := Rat.natCast_nonneg (a:=j)
  intro hh
  unfold deg at hh
  have hz : ((i:Rat)-(j:Rat))*((i:Rat)+(j:Rat)+1)=0 := by grind
  rcases Rat.mul_eq_zero.mp hz with h'|h' <;> grind

theorem racah_orthog (n i j : Nat) (hi : i≤n) (hj : j≤n) (hne : i≠j) :
    rsum (n+1) (fun k => wt k*racah n i k*racah n j k)=0 := by
  exact eigen_orthogonal n (edge n) wt (racah n i) (racah n j) (-deg i) (-deg j)
    (edge_end n) (by have h := deg_injective i j hne; grind)
    (fun k _ => racah_eigen n i k hi) (fun k _ => racah_eigen n j k hj)

theorem racah_first_col (n i : Nat) : racah n i 0=1/Nrat n := by
  unfold racah polyRow rrow
  calc
    _ = rsum (n+1) (fun a => if a=0 then (fun _ => 1/Nrat n) a else 0) := by
      apply rsum_congr
      intro a ha
      by_cases h : a=0
      · subst a; simp [coeff,falling]
      · have hv := falling_nat_vanish a 0 (by omega)
        have hv' : falling a (0:Rat)=0 := hv
        simp [h,hv']
    _ = _ := rsum_single (n+1) 0 _ (by omega)

theorem racah_first_norm (n : Nat) : rowNorm (n+1) wt (racah n) 0=1 := by
  have hN : Nrat n ≠ 0 := by unfold Nrat; have h := Rat.natCast_nonneg (a:=n); grind
  have hr : ∀ j, racah n 0 j=1/Nrat n := by
    intro j
    rw [racah_symm, racah_first_col]
  unfold rowNorm
  have h : rsum (n+1) (fun j => wt j*racah n 0 j*racah n 0 j) =
      rsum (n+1) wt*((1/Nrat n)^2) := by
    rw [← rsum_mul_right]
    apply rsum_congr
    intro j hj
    rw [hr]
    grind
  rw [h,weight_sum]
  unfold wt Nrat at *
  simp only [Rat.natCast_add]
  grind

theorem racah_involution (n i j : Nat) (hi : i≤n) (hj : j≤n) :
    matMul (n+1) (weighted wt (racah n)) (weighted wt (racah n)) i j =
      if i=j then 1 else 0 := by
  apply weighted_isometry (n+1) wt (racah n) (by omega)
  · intro a b ha hb; exact racah_symm n a b
  · intro a b ha hb hab; exact racah_orthog n a b (by omega) (by omega) hab
  · intro a ha
    rw [racah_first_col]
    unfold wt Nrat
    have hn := Rat.natCast_nonneg (a:=n)
    grind
  · exact racah_first_norm n
  · omega
  · omega

theorem racah_quadratic_bound (n : Nat) (a : Nat → Rat) :
    -(rsum (n+1) (fun i => a i*a i/wt i)) ≤ dot (n+1) a (mv (n+1) (racah n) a) ∧
      dot (n+1) a (mv (n+1) (racah n) a) ≤ rsum (n+1) (fun i => a i*a i/wt i) := by
  have hw : ∀ i, i<n+1 → 0<wt i := by
    intro i hi
    unfold wt
    have h := Rat.natCast_nonneg (a:=i)
    grind
  exact quadratic_bound (n+1) wt a (mv (n+1) (racah n) a) hw
    (norm_isometry (n+1) wt (racah n) (fun i j _ _ => racah_symm n i j)
      (fun i j hi hj => racah_involution n i j (by omega) (by omega))
      (fun i hi => by have h := hw i hi; grind) a)

-- Closed coefficient formula used in the original manuscript.
def factR : Nat → Rat
  | 0 => 1
  | a+1 => ((a:Rat)+1)*factR a

theorem factR_pos (a : Nat) : 0<factR a := by
  induction a with
  | zero => decide
  | succ a ih =>
    simp only [factR]
    have hp : (0:Rat)<(a:Rat)+1 := by have h := Rat.natCast_nonneg (a:=a); grind
    exact Rat.mul_pos hp ih

def coeffClosed (n a : Nat) : Rat := (-1:Rat)^a*factR (n-a)/(factR (n+a+1)*(factR a)^2)

private theorem scalar_cancel (S X Y Z A B C : Rat) (hC : C≠0) :
    -(S*(C*X)/(Y*Z^2))/(A^2*C*B)=(-S)*X/((B*Y)*(A*Z)^2) := by
  rw [show (A*Z)^2=(A*A)*(Z*Z) by grind]
  rw [show Z^2=Z*Z by grind, show A^2=A*A by grind]
  simp only [Rat.div_def, Rat.inv_mul_rev]
  have h := Rat.mul_inv_cancel C hC
  grind

theorem coeff_closed (n a : Nat) (ha : a≤n) : coeff n a=coeffClosed n a := by
  induction a with
  | zero =>
    simp only [coeff,coeffClosed, Nat.sub_zero, factR, Nrat]
    have hn : factR n ≠ 0 := by have h := factR_pos n; grind
    have hc : (n:Rat)+1≠0 := by have h := Rat.natCast_nonneg (a:=n); grind
    grind
  | succ a ih =>
    rw [coeff, ih (by omega)]
    have hsub : n-a=(n-(a+1))+1 := by omega
    have hadd : n+(a+1)+1=(n+a+1)+1 := by omega
    have hf1 : factR (n-a)=((n:Rat)-(a:Rat))*factR (n-(a+1)) := by
      rw [hsub, factR]
      have hn : n-(a+1)+ (a+1)=n := by omega
      have hc := congrArg (fun x : Nat => (x:Rat)) hn
      simp only [Rat.natCast_add] at hc
      grind
    have hf2 : factR (n+(a+1)+1)=((n:Rat)+(a:Rat)+2)*factR (n+a+1) := by
      rw [hadd,factR]
      simp only [Rat.natCast_add]
      grind
    have hposC : (n:Rat)-(a:Rat)≠0 := by
      have h := Rat.natCast_lt_natCast.mpr (show a<n by omega)
      grind
    have hb : beta n (a+1) = ((a:Rat)+1)^2*((n:Rat)-(a:Rat))*((n:Rat)+(a:Rat)+2) := by
      unfold beta Nrat
      simp only [Rat.natCast_add]
      grind
    unfold coeffClosed
    rw [hf1,hf2,hb, show factR (a+1)=((a:Rat)+1)*factR a from rfl,
      Rat.pow_succ (-1:Rat) a]
    -- Explicit cancellation of n-a leaves precisely the factorial ratio.
    calc
      _ = (-((-1:Rat)^a))*factR (n-(a+1))/
          ((((n:Rat)+(a:Rat)+2)*factR (n+a+1))*(((a:Rat)+1)*factR a)^2) :=
        scalar_cancel _ _ _ _ _ _ _ hposC
      _ = _ := by
        rw [show (-1:Rat)^a*(-1)=-((-1:Rat)^a) by grind]

theorem racah_closed (n i j : Nat) : racah n i j=
    rsum (n+1) (fun a => coeffClosed n a*falling a (i:Rat)*falling a (j:Rat)) := by
  unfold racah polyRow rrow
  apply rsum_congr
  intro a ha
  rw [coeff_closed n a (by omega)]

-- A Gram identity turns the checked matrix form into the literal
-- finite derivative-coefficient sum (with the factorial normalization).
theorem gram_expansion (n m : Nat) (c : Nat → Rat) (F : Nat → Nat → Rat) (v : Nat → Rat) :
    dot n v (mv n (fun i j => rsum m (fun a => c a*F i a*F j a)) v) =
      rsum m (fun a => c a*(rsum n (fun i => v i*F i a))^2) := by
  unfold dot mv
  calc
    _ = rsum n (fun i => rsum n (fun j => rsum m (fun a =>
        c a*(v i*F i a)*(v j*F j a)))) := by
      apply rsum_congr
      intro i hi
      rw [← rsum_mul_left]
      apply rsum_congr
      intro j hj
      rw [← rsum_mul_right, ← rsum_mul_left]
      apply rsum_congr
      intro a ha
      grind
    _ = rsum n (fun i => rsum m (fun a => rsum n (fun j =>
        c a*(v i*F i a)*(v j*F j a)))) := by
      apply rsum_congr
      intro i hi
      exact rsum_swap ..
    _ = rsum m (fun a => rsum n (fun i => rsum n (fun j =>
        c a*(v i*F i a)*(v j*F j a)))) := rsum_swap ..
    _ = _ := by
      apply rsum_congr
      intro a ha
      have h : rsum n (fun i => rsum n (fun j => c a*(v i*F i a)*(v j*F j a))) =
          rsum n (fun i => c a*(v i*F i a)*rsum n (fun j => v j*F j a)) := by
        apply rsum_congr
        intro i hi
        rw [rsum_mul_left]
      rw [h, rsum_mul_right, rsum_mul_left]
      grind

def endpointSum (n : Nat) (v : Nat → Rat) : Rat :=
  rsum (n+1) (fun a => coeffClosed n a*(rsum (n+1) (fun i => v i*falling a (i:Rat)))^2)

theorem endpoint_bound (n : Nat) (v : Nat → Rat) :
    -(rsum (n+1) (fun i => v i*v i/wt i)) ≤ endpointSum n v ∧
      endpointSum n v ≤ rsum (n+1) (fun i => v i*v i/wt i) := by
  have h := racah_quadratic_bound n v
  have hc : (racah n) = fun (i j : Nat) => rsum (n+1) (fun a =>
      coeffClosed n a*falling a (i:Rat)*falling a (j:Rat)) := by
    funext i j
    exact racah_closed n i j
  rw [hc, gram_expansion] at h
  exact h

#print axioms falling_up
#print axioms falling_down
#print axioms birth_death_collect
#print axioms racah_difference
#print axioms discrete_green
#print axioms eigen_orthogonal
#print axioms weighted_isometry
#print axioms norm_isometry
#print axioms quadratic_bound
#print axioms racah_involution
#print axioms racah_quadratic_bound
#print axioms coeff_closed
#print axioms endpoint_bound
end OddCatalan57
