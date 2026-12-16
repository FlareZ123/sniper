import Std

/- The four cases of the early-window loss injection.  Coordinates are
   (boundary label, other high label, outside label), in that order.
   The independent positive marker is unchanged and need not be encoded. -/
namespace ThreeCategoryEarlyInjection12

inductive Kind where
  | outsideMarker | insideMax | outsideMax
  deriving DecidableEq, Repr

structure Profile where
  kind : Kind
  e : Nat
  f : Nat
  g : Nat
  z : Nat
  u : Nat
  deriving DecidableEq, Repr

structure Image where
  xf : Nat
  xl : Nat
  yh : Nat
  yo : Nat
  yl : Nat
  marker : Nat
  deriving DecidableEq, Repr

def Good (R T : Nat) (p : Profile) : Prop :=
  2*R+p.e+p.f+p.g = T ∧ 2*p.z+1+p.u = T ∧
  p.z+1 < R ∧ p.u ≤ p.z ∧ T < 3*R

def image (p : Profile) : Image :=
  match p.kind with
  | .outsideMarker => ⟨p.f,p.g+p.e,p.z+1+p.e,p.u,p.z-p.e,2⟩
  | .insideMax => ⟨p.f,p.g+p.e,p.z+1+p.e,p.z,p.u-p.e,1⟩
  | .outsideMax => if p.e = 0 then ⟨p.f,p.g,p.z,p.u,p.z+1,0⟩
                   else ⟨p.f,p.g+p.e,p.z+p.e+1,p.u-1,p.z+1-p.e,1⟩

def sourceY (p : Profile) : Nat × Nat × Nat :=
  match p.kind with
  | .outsideMarker => (p.z+1,p.u,p.z)
  | .insideMax => (p.z+1,p.z,p.u)
  | .outsideMax => (p.z,p.u,p.z+1)

def sourceMarker (p : Profile) : Nat :=
  match p.kind with
  | .outsideMarker => 2
  | .insideMax => 1
  | .outsideMax => 0

def Valid (R T : Nat) (q : Image) : Prop :=
  2*R+q.xf+q.xl = T ∧ q.xl < R ∧ q.yh+q.yo+q.yl = T ∧
  ((q.marker=0 ∧ q.yh+1<R ∧ (q.yh<q.yo ∨ q.yh<q.yl) ∧ (q.yo<R ∨ q.yl<R)) ∨
   (q.marker=1 ∧ q.yo+1<R ∧ (q.yo<q.yh ∨ q.yo<q.yl) ∧ (q.yh<R ∨ q.yl<R)) ∨
   (q.marker=2 ∧ q.yl+1<R ∧ (q.yl<q.yh ∨ q.yl<q.yo) ∧ (q.yh<R ∨ q.yo<R)))

theorem valid_image (R T : Nat) (p : Profile) (hp : Good R T p) : Valid R T (image p) := by
  rcases p with ⟨k,e,f,g,z,u⟩
  cases k <;> by_cases he : e = 0 <;> simp [Good, image, Valid, he] at * <;> omega

theorem preserves_exponents (R T : Nat) (p : Profile) (hp : Good R T p) :
  let q := image p
  let (h,o,l) := sourceY p
  R+p.e+h+(if sourceMarker p=0 then 1 else 0) = R+q.yh+(if q.marker=0 then 1 else 0) ∧
  R+p.f+o+(if sourceMarker p=1 then 1 else 0) = R+q.xf+q.yo+(if q.marker=1 then 1 else 0) ∧
  p.g+l+(if sourceMarker p=2 then 1 else 0) = q.xl+q.yl+(if q.marker=2 then 1 else 0) := by
  rcases p with ⟨k,e,f,g,z,u⟩
  cases k <;> by_cases he : e = 0 <;> simp [Good, image, sourceY, sourceMarker, he] at * <;> omega

theorem image_injective (R T : Nat) (p q : Profile) (hp : Good R T p) (hq : Good R T q)
    (he : image p = image q) : p=q := by
  rcases p with ⟨k,e,f,g,z,u⟩
  rcases q with ⟨k',e',f',g',z',u'⟩
  cases k <;> cases k' <;> by_cases he0 : e = 0 <;> by_cases he0' : e' = 0 <;> (try subst e) <;> (try subst e') <;> simp [Good, image, *] at * <;> omega

-- Elementary product comparison for the exceptional marker change.
def rise (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rise a n * (a+n+1)

theorem rise_mono (a b n : Nat) (h : a ≤ b) : rise a n ≤ rise b n := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    simp only [rise]
    exact Nat.mul_le_mul ih (by omega)

theorem product_comparison (a b c d n : Nat)
    (h : ∀ i, 1 ≤ i → i ≤ n → c*(a+i) ≤ d*(b+i)) :
    c^n*rise a n ≤ d^n*rise b n := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    have h' : ∀ i, 1 ≤ i → i ≤ n → c*(a+i) ≤ d*(b+i) := by
      intro i h1 h2; exact h i h1 (by omega)
    have he := Nat.mul_le_mul (ih h') (h (n+1) (by omega) (by omega))
    simpa [rise, Nat.pow_succ, Nat.add_assoc, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using he

theorem cross_term (D Z k : Nat) (hDZ : D ≤ Z) (hk : k ≤ D) :
    Z*(D-k) ≤ D*(Z-k) := by
  have h1 : Z*(D-k)+Z*k = Z*D := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hk]
  have h2 : D*(Z-k)+D*k = Z*D := by
    rw [← Nat.mul_add, Nat.sub_add_cancel (Nat.le_trans hk hDZ), Nat.mul_comm]
  have h3 := Nat.mul_le_mul_right k hDZ
  omega

theorem exceptional_product (D Z e g : Nat) (hDZ : D ≤ Z) (hg : g+e ≤ D) :
    Z^e*rise g e ≤ D^e*rise (Z-e) e := by
  apply product_comparison
  intro i hi hin
  have h1 : g+i ≤ D-(e-i) := by omega
  have h2 := Nat.mul_le_mul_left Z h1
  have h3 := cross_term D Z (e-i) hDZ (by omega)
  have h4 : Z-(e-i) = Z-e+i := by omega
  rw [h4] at h3
  exact Nat.le_trans h2 h3

theorem step_power (D Z n : Nat) (h : D+1 ≤ Z) : (Z+n+1)*D ≤ (Z+n)*Z := by
  have h1 := Nat.mul_le_mul_left (Z+n) h
  have h2 : D ≤ Z+n := by omega
  rw [Nat.mul_add] at h1
  rw [Nat.add_mul]
  omega

theorem power_bound (D Z u e : Nat) (he : 1 ≤ e) (hu : D+1 ≤ u)
    (hZ : D+1 ≤ Z) : (Z+e)*D^e ≤ u*Z^e := by
  induction e with
  | zero => omega
  | succ e ih =>
    cases e with
    | zero =>
      simp only [Nat.zero_add, Nat.pow_one]
      have h := Nat.mul_le_mul_right Z hu
      rw [Nat.add_mul] at h
      rw [Nat.add_mul]
      have hz : D ≤ Z := by omega
      rw [Nat.mul_comm Z D]
      omega
    | succ e =>
      have old := ih (by omega)
      have s := step_power D Z (e+1) hZ
      have a := Nat.mul_le_mul_right (D^(e+1)) s
      have b := Nat.mul_le_mul_right Z old
      simp only [Nat.pow_succ]
      exact Nat.le_trans (by simpa [Nat.pow_succ, Nat.add_assoc, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using a) (by simpa [Nat.pow_succ, Nat.add_assoc, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using b)

theorem normal_weight (R h l e g : Nat) (hh : h ≤ R) (hl : g+e ≤ l) :
    rise h e * rise g e ≤ rise R e * rise (l-e) e := by
  exact Nat.mul_le_mul (rise_mono h R e hh) (rise_mono g (l-e) e (by omega))

theorem exceptional_weight (R z u D e g : Nat) (he : 1 ≤ e)
    (hR : z ≤ R) (hu : D+1 ≤ u) (hZ : D+1 ≤ z+1) (hg : g+e ≤ D) :
    (z+e+1)*rise z e*rise g e ≤ u*rise R e*rise (z+1-e) e := by
  let Z := z+1
  have h1 := exceptional_product D Z e g (by omega) hg
  have h2 := power_bound D Z u e he hu hZ
  have hp := Nat.mul_le_mul_left (Z+e) h1
  have hq := Nat.mul_le_mul_right (rise (Z-e) e) h2
  have hc : (Z+e)*rise g e*Z^e ≤ u*rise (Z-e) e*Z^e := by
    exact Nat.le_trans (by simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hp) (by simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hq)
  have hd := Nat.le_of_mul_le_mul_right hc (Nat.pow_pos (by dsimp [Z]; omega))
  have hf := Nat.mul_le_mul hd (rise_mono z R e hR)
  simpa [Z, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hf

-- These products are exactly factorial ratios (no division needed).
def fact : Nat → Nat
  | 0 => 1
  | n+1 => fact n * (n+1)

theorem fact_rise (a n : Nat) : fact (a+n) = fact a * rise a n := by
  induction n with
  | zero => simp [rise]
  | succ n ih => simp [fact, rise, ih, Nat.add_assoc, Nat.mul_assoc]

#print axioms valid_image
#print axioms preserves_exponents
#print axioms image_injective
#print axioms rise_mono
#print axioms product_comparison
#print axioms exceptional_product
#print axioms power_bound
#print axioms normal_weight
#print axioms exceptional_weight
#print axioms fact_rise
end ThreeCategoryEarlyInjection12
