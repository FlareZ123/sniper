import Std

namespace ClusteredPell113

-- Exact square-root padding: all three extra variables have order sqrt(y).
def SquarePad (y h r s : Nat) : Prop := y=h*h+r ∧ r+s=2*h

theorem squarePad_interval (y h r s : Nat) (hp : SquarePad y h r s) :
    h*h <= y ∧ y < (h+1)*(h+1) := by
  obtain ⟨he,hs⟩ := hp
  constructor
  · omega
  · have hh : (h+1)*(h+1)=h*h+2*h+1 := by grind
    omega

theorem squarePad_bound (y h r s : Nat) (hp : SquarePad y h r s) :
    h*h <= y ∧ r<=2*h ∧ s<=2*h ∧ h+r+s=3*h := by
  obtain ⟨he,hs⟩ := hp
  omega

theorem squarePad_unique (y h r s h' r' s' : Nat)
    (hp : SquarePad y h r s) (hp' : SquarePad y h' r' s') :
    h=h' ∧ r=r' ∧ s=s' := by
  have h1 := squarePad_interval y h r s hp
  have h2 := squarePad_interval y h' r' s' hp'
  have he : h=h' := by
    rcases Nat.lt_trichotomy h h' with hh | hh | hh
    · have hm : (h+1)*(h+1) <= h'*h' := Nat.mul_le_mul (by omega) (by omega)
      omega
    · exact hh
    · have hm : (h'+1)*(h'+1) <= h*h := Nat.mul_le_mul (by omega) (by omega)
      omega
  subst h'
  obtain ⟨hy,hrs⟩ := hp
  obtain ⟨hy',hrs'⟩ := hp'
  omega

theorem squarePad_exists (y : Nat) : ∃ h r s : Nat, SquarePad y h r s := by
  let h := Nat.sqrt y
  have hlo : h*h <= y := Nat.sqrt_le y
  have hhi : y < (h+1)*(h+1) := Nat.lt_succ_sqrt y
  have hh : (h+1)*(h+1)=h*h+2*h+1 := by grind
  refine ⟨h,y-h*h,2*h-(y-h*h),?_⟩
  unfold SquarePad
  omega

theorem slack_unique_bounds (h z w : Nat) (hs : z+w=h) :
    z<=h ∧ w<=h ∧ w=h-z := by omega

theorem weighted_pair_bound (b c z w h M : Nat) (hs : z+w=h)
    (hb : b<=M) (hc : c<=M) : b*z+c*w<=M*h := by
  have h1 := Nat.mul_le_mul_right z hb
  have h2 := Nat.mul_le_mul_right w hc
  have he : M*z+M*w=M*h := by rw [← Nat.mul_add, hs]
  omega

def PairDatum := Nat × Nat × Nat × Nat

def pairDegree (v : PairDatum) : Nat := v.1*v.2.2.1+v.2.1*v.2.2.2

def goodPair (v : PairDatum) (h M : Nat) : Prop :=
    v.2.2.1+v.2.2.2=h ∧ v.1<=M ∧ v.2.1<=M

theorem all_pair_degree_bound (vs : List PairDatum) (h M : Nat)
    (hv : ∀ v, v ∈ vs → goodPair v h M) :
    (vs.map pairDegree).sum <= vs.length*M*h := by
  induction vs with
  | nil => simp
  | cons v vs ih =>
    have hp := hv v (by simp)
    have hrest : ∀ x, x ∈ vs → goodPair x h M := by
      intro x hx
      exact hv x (by simp [hx])
    obtain ⟨hs,hb,hc⟩ := hp
    have h1 := weighted_pair_bound v.1 v.2.1 v.2.2.1 v.2.2.2 h M hs hb hc
    have h2 := ih hrest
    have h1' : pairDegree v <= M*h := h1
    change pairDegree v+(vs.map pairDegree).sum <= (vs.length+1)*M*h
    calc
      _ <= M*h+vs.length*M*h := Nat.add_le_add h1' h2
      _ = (vs.length+1)*M*h := by grind

theorem weighted_padding_bound (y h r s b c d M : Nat)
    (hp : SquarePad y h r s) (hb : b<=M) (hc : c<=M) (hd : d<=M) :
    b*h+c*r+d*s<=3*M*h := by
  have hp' := squarePad_bound y h r s hp
  have h1 := Nat.mul_le_mul_right h hb
  have h2 := Nat.mul_le_mul_right r hc
  have h3 := Nat.mul_le_mul_right s hd
  have he : M*h+M*r+M*s=3*M*h := by grind
  omega

theorem relative_square_error (e M h y : Nat) (he : e<=M*h)
    (hh : h*h<=y) : e*e<=M*M*y := by
  calc
    e*e <= (M*h)*(M*h) := Nat.mul_le_mul he he
    _ = (M*M)*(h*h) := by grind
    _ <= (M*M)*y := Nat.mul_le_mul_left (M*M) hh

-- Integer coordinates of (3+2 sqrt(2))^j.
def pell : Nat → Nat × Nat
  | 0 => (1,0)
  | j+1 => let p := pell j; (3*p.1+4*p.2,2*p.1+3*p.2)

theorem pell_x_positive (j : Nat) : 0 < (pell j).1 := by
  induction j with
  | zero => decide
  | succ j ih =>
    change 0 < 3*(pell j).1+4*(pell j).2
    omega

theorem pell_y_positive (j : Nat) (hj : 0<j) : 0 < (pell j).2 := by
  cases j with
  | zero => omega
  | succ j =>
    have hp := pell_x_positive j
    change 0 < 2*(pell j).1+3*(pell j).2
    omega

theorem pell_norm (j : Nat) : (pell j).1^2=2*(pell j).2^2+1 := by
  induction j with
  | zero => decide
  | succ j ih =>
    change (3*(pell j).1+4*(pell j).2)^2=2*(2*(pell j).1+3*(pell j).2)^2+1
    grind

-- The inverse powers have second coordinate -y_j. Verify that the
-- literal multiplication in Z[sqrt(2)] has these coordinates.
def quadraticMul (p q : Int × Int) : Int × Int :=
  (p.1*q.1+2*p.2*q.2,p.1*q.2+p.2*q.1)

def inversePell : Nat → Int × Int
  | 0 => (1,0)
  | j+1 => quadraticMul (inversePell j) (3,-2)

theorem inversePell_coordinates (j : Nat) :
    inversePell j = (Int.ofNat (pell j).1,-Int.ofNat (pell j).2) := by
  induction j with
  | zero => decide
  | succ j ih =>
    change quadraticMul (inversePell j) (3,-2) =
      (Int.ofNat (3*(pell j).1+4*(pell j).2),
      -Int.ofNat (2*(pell j).1+3*(pell j).2))
    rw [ih]
    simp [quadraticMul]
    constructor <;> grind

theorem nonempty_gap_second_positive (gs : List Nat)
    (hg : ∀ g, g ∈ gs → 0<g) (hne : gs ≠ []) :
    0 < (gs.map (fun j => (pell j).2)).sum := by
  cases gs with
  | nil => contradiction
  | cons g gs =>
    have hp := pell_y_positive g (hg g (by simp))
    simp only [List.map_cons,List.sum_cons]
    omega

def sumInverse (gs : List Nat) : Int × Int :=
  ((gs.map (fun j => (inversePell j).1)).sum,
    (gs.map (fun j => (inversePell j).2)).sum)

theorem inverse_second_sum (gs : List Nat) :
    (sumInverse gs).2 = -Int.ofNat ((gs.map (fun j => (pell j).2)).sum) := by
  induction gs with
  | nil => decide
  | cons g gs ih =>
    change (inversePell g).2+(sumInverse gs).2 =
      -Int.ofNat ((pell g).2+(gs.map (fun j => (pell j).2)).sum)
    rw [ih,inversePell_coordinates]
    simp
    omega

theorem no_positive_inverse_sum_one (gs : List Nat)
    (hg : ∀ g, g ∈ gs → 0<g) : sumInverse gs ≠ (1,0) := by
  cases gs with
  | nil => decide
  | cons g gs =>
    intro he
    have hpos := nonempty_gap_second_positive (g::gs) hg (by simp)
    have hn := inverse_second_sum (g::gs)
    have he' : (sumInverse (g::gs)).2 = 0 := congrArg Prod.snd he
    rw [hn] at he'
    simp only [List.map_cons,List.sum_cons] at he' hpos
    have he'' : -(Int.ofNat ((pell g).2+(gs.map (fun j => (pell j).2)).sum)) = 0 := he'
    simp at he''
    omega

-- At the coefficient e+L, two factors from the current or a later
-- cluster cannot contribute once e>L. The remaining partial-derivative
-- cancellation and asymptotic separation are proved in prose.
theorem two_large_factors_impossible (e L a b rest : Nat)
    (hL : L<e) (ha : e<=a) (hb : e<=b) : e+L<a+b+rest := by omega

#print axioms squarePad_interval
#print axioms squarePad_bound
#print axioms squarePad_unique
#print axioms squarePad_exists
#print axioms slack_unique_bounds
#print axioms weighted_pair_bound
#print axioms all_pair_degree_bound
#print axioms weighted_padding_bound
#print axioms relative_square_error
#print axioms pell_x_positive
#print axioms pell_y_positive
#print axioms pell_norm
#print axioms inversePell_coordinates
#print axioms nonempty_gap_second_positive
#print axioms inverse_second_sum
#print axioms no_positive_inverse_sum_one
#print axioms two_large_factors_impossible

end ClusteredPell113
