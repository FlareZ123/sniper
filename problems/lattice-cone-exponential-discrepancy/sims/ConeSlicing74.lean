import Std

/-! Integer and universal ring core of the rational polyhedral cone
slicing theorem.  The analytic estimates and lattice asymptotics are in
its companion manuscript; no real-analysis formalization is asserted. -/
namespace ConeSlicing74

abbrev Bounds := Int × Int
abbrev Constraint := Int × Int -- a*x+b >= 0

def inside (b : Bounds) (x : Int) : Prop := b.1 ≤ x ∧ x ≤ b.2

def satisfies (c : Constraint) (x : Int) : Prop := 0 ≤ c.1*x+c.2

theorem lower_constraint (a b x : Int) (ha : 0 < a) :
    0 ≤ a*x+b ↔ -(b/a) ≤ x := by
  have h := Int.le_ediv_iff_mul_le (a := -x) (b := b) ha
  rw [Int.neg_mul, Int.mul_comm x a] at h
  omega

theorem upper_constraint (a b x : Int) (ha : 0 < a) :
    0 ≤ -a*x+b ↔ x ≤ b/a := by
  have h := Int.le_ediv_iff_mul_le (a := x) (b := b) ha
  rw [Int.neg_mul, Int.mul_comm a x]
  omega

def cut (b : Bounds) (c : Constraint) : Bounds :=
  if 0 < c.1 then (max b.1 (-(c.2/c.1)), b.2)
  else if c.1 < 0 then (b.1, min b.2 (c.2/(-c.1)))
  else if 0 ≤ c.2 then b else (1, 0)

theorem inside_cut (b : Bounds) (c : Constraint) (x : Int) :
    inside (cut b c) x ↔ inside b x ∧ satisfies c x := by
  rcases c with ⟨a,z⟩
  by_cases hp : 0 < a
  · simp only [cut, hp, ite_true, inside, satisfies, Int.max_le]
    rw [lower_constraint a z x hp]
    grind
  · by_cases hn : a < 0
    · simp only [cut, hp, hn, ite_false, ite_true, inside, satisfies, Int.le_min]
      have h := upper_constraint (-a) z x (by omega)
      simp only [Int.neg_neg] at h
      rw [h]
      grind
    · have ha : a = 0 := by omega
      subst a
      by_cases hz : 0 ≤ z
      · simp [cut, inside, satisfies, hz]
      · simp only [cut, inside, satisfies, Int.lt_irrefl, ite_false, hz,
          Int.zero_mul, Int.zero_add, and_false, iff_false]
        omega

def rowBounds (b : Bounds) (cs : List Constraint) : Bounds := cs.foldl cut b

theorem inside_rowBounds (b : Bounds) (cs : List Constraint) (x : Int) :
    inside (rowBounds b cs) x ↔ inside b x ∧ ∀ c ∈ cs, satisfies c x := by
  induction cs generalizing b with
  | nil => simp [rowBounds]
  | cons c cs ih =>
    change inside (rowBounds (cut b c) cs) x ↔ _
    rw [ih, inside_cut]
    simp only [List.mem_cons, forall_eq_or_imp]
    grind

theorem sqrt_bound_iff (n k : Nat) : k*k ≤ n ↔ k ≤ n.sqrt := by
  constructor
  · intro h
    by_cases hn : k ≤ n.sqrt
    · exact hn
    · have hk : n.sqrt.succ ≤ k := by omega
      have hm := Nat.mul_le_mul hk hk
      have hs := Nat.lt_succ_sqrt n
      omega
  · intro h
    exact Nat.le_trans (Nat.mul_le_mul h h) (Nat.sqrt_le n)

theorem abs_bound_iff (x : Int) (h : Nat) :
    x.natAbs ≤ h ↔ -(h : Int) ≤ x ∧ x ≤ (h : Int) := by
  cases x <;> simp <;> omega

theorem literal_ball_row (N s : Nat) (x : Int) :
    s+x.natAbs*x.natAbs ≤ N ↔
    s ≤ N ∧ inside (-(Nat.sqrt (N-s) : Int), (Nat.sqrt (N-s) : Int)) x := by
  constructor
  · intro h
    have hs : s ≤ N := by omega
    have hk : x.natAbs*x.natAbs ≤ N-s := by omega
    exact ⟨hs, (abs_bound_iff _ _).mp ((sqrt_bound_iff _ _).mp hk)⟩
  · rintro ⟨hs,h⟩
    have hk := (sqrt_bound_iff (N-s) x.natAbs).mpr ((abs_bound_iff _ _).mpr h)
    omega

theorem literal_cone_ball_row (N s : Nat) (cs : List Constraint) (x : Int) :
    (s+x.natAbs*x.natAbs ≤ N ∧ ∀ c ∈ cs, satisfies c x) ↔
    s ≤ N ∧ inside (rowBounds (-(Nat.sqrt (N-s) : Int), (Nat.sqrt (N-s) : Int)) cs) x := by
  rw [literal_ball_row, inside_rowBounds]
  grind

theorem layer_lower (b m : Int) : b + m*(-(b/m)) = b%m := by
  have h := Int.mul_ediv_add_emod b m
  rw [Int.mul_neg]
  omega

theorem layer_upper (b m : Int) : b - m*(b/m) = b%m := by
  have h := Int.mul_ediv_add_emod b m
  omega

theorem layer_range (b m : Int) (hm : 0 < m) : 0 ≤ b%m ∧ b%m < m :=
  ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ hm⟩

theorem row_index_iff (l u x : Int) : l ≤ x ∧ x ≤ u ↔
    ∃ k : Nat, k < (u+1-l).toNat ∧ x = l+(k : Int) := by
  constructor
  · intro h
    exact ⟨(x-l).toNat, by omega, by omega⟩
  · rintro ⟨k,hk,hx⟩
    omega

section Ring
variable {R : Type} [Lean.Grind.CommRing R]

def rowSum (chi : Int → R) (l : Int) : Nat → R
  | 0 => 0
  | n+1 => rowSum chi l n + chi (l+(n : Int))

theorem row_telescope (chi : Int → R) (t : R)
    (step : ∀ x, chi (x+1) = t*chi x) (l : Int) (n : Nat) :
    (1-t)*rowSum chi l n = chi l-chi (l+(n : Int)) := by
  induction n with
  | zero => simp [rowSum]; grind
  | succ n ih =>
    rw [rowSum]
    have hs := step (l+(n : Int))
    have he : l+((n+1 : Nat) : Int) = l+(n : Int)+1 := by omega
    change (1-t)*(rowSum chi l n+chi (l+(n : Int))) = chi l-chi (l+((n+1 : Nat) : Int))
    rw [he,hs]
    grind

theorem inclusive_row_telescope (chi : Int → R) (t : R)
    (step : ∀ x, chi (x+1) = t*chi x) (l u : Int) (h : l ≤ u+1) :
    (1-t)*rowSum chi l (u+1-l).toNat = chi l-chi (u+1) := by
  rw [row_telescope chi t step]
  have he : l+((u+1-l).toNat : Int) = u+1 := by omega
  rw [he]

def geom (t : R) : Nat → R
  | 0 => 0
  | n+1 => geom t n + t^n

theorem geom_telescope (t : R) (m : Nat) : (1-t)*geom t m = 1-t^m := by
  induction m with
  | zero => simp [geom, Lean.Grind.Semiring.pow_zero]; grind
  | succ m ih =>
    rw [geom, Lean.Grind.Semiring.pow_succ]
    grind

theorem lower_facet_cancellation (t q it iq : R) (m : Nat)
    (ht : t^m=q) (hit : (1-t)*it=1) (hiq : (1-q)*iq=1) :
    iq*geom t m=it := by
  have hg := geom_telescope t m
  rw [ht] at hg
  calc
    iq*geom t m = iq*geom t m*((1-t)*it) := by rw [hit]; grind
    _ = iq*((1-t)*geom t m)*it := by grind
    _ = iq*(1-q)*it := by rw [hg]
    _ = it := by grind

theorem upper_facet_cancellation (t q it iq : R) (m : Nat)
    (ht : q*t^m=1) (hit : (1-t)*it=1) (hiq : (1-q)*iq=1) :
    -(q*iq*geom t m)=it := by
  have hg := geom_telescope t m
  calc
    -(q*iq*geom t m) = -(q*iq*geom t m)*((1-t)*it) := by rw [hit]; grind
    _ = -(q*iq*((1-t)*geom t m))*it := by grind
    _ = -(q*iq*(1-t^m))*it := by rw [hg]
    _ = iq*(1-q)*it := by grind
    _ = it := by grind

theorem unit_inverse_half (x y u v w : R) (hc : x*x+y*y=1)
    (hr : (1-x)*u+y*v=1) (hi : (1-x)*v-y*u=0) (hw : (1-x)*w=1) :
    2*u=1 := by
  have ha : ((1-x)*(1-x)+y*y)*u=1-x := by
    calc
      ((1-x)*(1-x)+y*y)*u = (1-x)*((1-x)*u+y*v)-y*((1-x)*v-y*u) := by grind
      _ = 1-x := by rw [hr,hi]; grind
  have hb : (1-x)*(1-x)+y*y=2*(1-x) := by grind
  rw [hb] at ha
  calc
    2*u = (2*u)*((1-x)*w) := by rw [hw]; grind
    _ = (2*(1-x)*u)*w := by grind
    _ = 1 := by rw [ha,hw]
end Ring

def parityChar (x : Int) : Int := if x%2=0 then 1 else -1

theorem parity_step (x : Int) : parityChar (x+1) = -1 * parityChar x := by
  unfold parityChar
  by_cases h : x%2=0
  · have hh : (x+1)%2≠0 := by omega
    simp [h,hh]
  · have hh : (x+1)%2=0 := by omega
    simp [h,hh]

theorem literal_original_sector (N : Nat) (x y : Int) :
    (0 ≤ x ∧ -x ≤ y ∧ y ≤ 0 ∧ x.natAbs*x.natAbs+y.natAbs*y.natAbs ≤ N) ↔
    (0 ≤ -y ∧ -y ≤ x ∧ y.natAbs*y.natAbs ≤ N ∧
       inside (-(Nat.sqrt (N-y.natAbs*y.natAbs) : Int),
              (Nat.sqrt (N-y.natAbs*y.natAbs) : Int)) x) := by
  have h := literal_ball_row N (y.natAbs*y.natAbs) x
  constructor
  · rintro ⟨hx,hy,hz,hb⟩
    have hb' : y.natAbs*y.natAbs+x.natAbs*x.natAbs ≤ N := by omega
    exact ⟨by omega,by omega,(h.mp hb').1,(h.mp hb').2⟩
  · rintro ⟨hy,hx,hs,hb⟩
    have hb' := h.mpr ⟨hs,hb⟩
    exact ⟨by omega,by omega,by omega,by omega⟩

#print axioms lower_constraint
#print axioms upper_constraint
#print axioms inside_cut
#print axioms inside_rowBounds
#print axioms sqrt_bound_iff
#print axioms literal_ball_row
#print axioms literal_cone_ball_row
#print axioms layer_lower
#print axioms layer_upper
#print axioms layer_range
#print axioms row_index_iff
#print axioms row_telescope
#print axioms inclusive_row_telescope
#print axioms geom_telescope
#print axioms lower_facet_cancellation
#print axioms upper_facet_cancellation
#print axioms unit_inverse_half
#print axioms parity_step
#print axioms literal_original_sector
-- A second, all-squared-radii reconstruction of the original parity bound.
def height (R k : Nat) : Nat := Nat.sqrt (R-k*k)
def diagonalLimit (R : Nat) : Nat := Nat.sqrt (R/2)
def deficit (R k : Nat) : Int := (height R k : Int)-(k : Int)

theorem diagonal_iff (R k : Nat) : k ≤ diagonalLimit R ↔ 2*(k*k) ≤ R := by
  unfold diagonalLimit
  rw [← sqrt_bound_iff, Nat.le_div_iff_mul_le (by decide : 0 < 2)]
  rw [Nat.mul_comm (k*k) 2]

theorem height_nonnegative (R k : Nat) (h : 2*(k*k) ≤ R) : k ≤ height R k := by
  unfold height
  apply (sqrt_bound_iff _ _).mp
  omega

theorem height_adjacent (R k : Nat) (h : 2*((k+1)*(k+1)) ≤ R) :
    height R (k+1) ≤ height R k ∧ height R k ≤ height R (k+1)+1 := by
  let a := height R k
  let b := height R (k+1)
  have he : (k+1)*(k+1)=k*k+2*k+1 := by grind
  have ha : a*a ≤ R-k*k := Nat.sqrt_le _
  have hb : b*b ≤ R-(k+1)*(k+1) := Nat.sqrt_le _
  have hlt : R-(k+1)*(k+1) < (b+1)*(b+1) := Nat.lt_succ_sqrt _
  have hkb : k+1 ≤ b := height_nonnegative R (k+1) h
  have hmono : b ≤ a := by
    apply (sqrt_bound_iff _ _).mp
    omega
  refine ⟨hmono, ?_⟩
  change a ≤ b+1
  by_cases hh : a ≤ b+1
  · exact hh
  · have hs : b+2 ≤ a := by omega
    have hsq := Nat.mul_le_mul hs hs
    have hf : (b+2)*(b+2)=(b+1)*(b+1)+2*b+3 := by grind
    omega

theorem deficit_step (R k : Nat) (h : 2*((k+1)*(k+1)) ≤ R) :
    deficit R k-deficit R (k+1)=1 ∨ deficit R k-deficit R (k+1)=2 := by
  have hs := height_adjacent R k h
  unfold deficit
  omega

def evenWeight (x : Int) : Int := if x%2=0 then 1 else 0

theorem evenWeight_nonneg (x : Int) : 0 ≤ evenWeight x := by
  unfold evenWeight
  split <;> omega

theorem edge_inequality (x y : Int) (h : x-y=1 ∨ x-y=2) :
    2-(x-y) ≤ evenWeight x+evenWeight y := by
  unfold evenWeight
  by_cases hx : x%2=0 <;> by_cases hy : y%2=0 <;> simp [hx,hy] <;> omega

def sumThrough (g : Nat → Int) : Nat → Int
  | 0 => g 0
  | n+1 => sumThrough g n + g (n+1)

theorem sumThrough_congr (f g : Nat → Int) (n : Nat)
    (h : ∀ k, k ≤ n → f k = g k) : sumThrough f n = sumThrough g n := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumThrough,sumThrough,ih (by intro k hk; exact h k (by omega)), h (n+1) (by omega)]

theorem parity_telescope (f : Nat → Int) (n : Nat)
    (h : ∀ k, k < n → f k-f (k+1)=1 ∨ f k-f (k+1)=2) :
    2*(n : Int)-f 0+f n ≤
      2*sumThrough (fun k => evenWeight (f k)) n-evenWeight (f 0)-evenWeight (f n) := by
  induction n with
  | zero => simp [sumThrough]; omega
  | succ n ih =>
    have hp := ih (by intro k hk; exact h k (by omega))
    have he := edge_inequality (f n) (f (n+1)) (h n (by omega))
    rw [sumThrough]
    omega

theorem count_lower_bound (R N : Nat) (h : 2*(N*N) ≤ R) :
    2*(N : Int)-(Nat.sqrt R : Int) ≤
      2*sumThrough (fun k => evenWeight (deficit R k)) N := by
  have hp := parity_telescope (deficit R) N (by
    intro k hk
    apply deficit_step
    exact Nat.le_trans (Nat.mul_le_mul_left 2 (Nat.mul_le_mul (by omega : k+1 ≤ N) (by omega : k+1 ≤ N))) h)
  have h0 : deficit R 0 = (Nat.sqrt R : Int) := by simp [deficit,height]
  have hn := height_nonnegative R N h
  have he0 := evenWeight_nonneg (deficit R 0)
  have heN := evenWeight_nonneg (deficit R N)
  have hd : 0 ≤ deficit R N := by unfold deficit; omega
  omega

theorem alternating_from_zero (n : Nat) :
    rowSum parityChar 0 (n+1)=evenWeight (n : Int) := by
  have ht := row_telescope parityChar (-1 : Int) parity_step 0 (n+1)
  have h0 : parityChar 0 = 1 := by decide
  have he : (0 : Int)+((n+1 : Nat) : Int) = (n : Int)+1 := by omega
  rw [h0,he] at ht
  have hn := parity_step (n : Int)
  rw [hn] at ht
  by_cases h : (n : Int)%2=0
  · have hc : parityChar (n : Int) = 1 := by simp [parityChar,h]
    rw [hc] at ht
    simp [evenWeight,h]
    omega
  · have hc : parityChar (n : Int) = -1 := by simp [parityChar,h]
    rw [hc] at ht
    simp [evenWeight,h]
    omega

theorem sector_nat_membership (R x k : Nat) :
    (k ≤ x ∧ x*x+k*k ≤ R) ↔
    k ≤ diagonalLimit R ∧ k ≤ x ∧ x ≤ height R k := by
  constructor
  · rintro ⟨hk,hr⟩
    have hsq := Nat.mul_le_mul hk hk
    have hdiag : 2*(k*k) ≤ R := by omega
    have hx : x*x ≤ R-k*k := by omega
    exact ⟨(diagonal_iff _ _).mpr hdiag,hk,(sqrt_bound_iff _ _).mp hx⟩
  · rintro ⟨hk,hx,hh⟩
    have hd := (diagonal_iff _ _).mp hk
    have hr := (sqrt_bound_iff (R-k*k) x).mpr hh
    exact ⟨hx,by omega⟩

def literalSectorSum (R : Nat) : Int :=
  sumThrough (fun k => rowSum parityChar 0 (height R k+1-k)) (diagonalLimit R)

theorem sector_sum_bridge (R : Nat) :
    literalSectorSum R = sumThrough (fun k => evenWeight (deficit R k)) (diagonalLimit R) := by
  unfold literalSectorSum
  apply sumThrough_congr
  intro k hk
  have hd := height_nonnegative R k ((diagonal_iff _ _).mp hk)
  have hlen : height R k+1-k = (height R k-k)+1 := by omega
  rw [hlen,alternating_from_zero]
  unfold deficit
  rw [Int.ofNat_sub hd]

theorem sector_sum_bound (R : Nat) :
    2*(diagonalLimit R : Int)-(Nat.sqrt R : Int) ≤ 2*literalSectorSum R := by
  rw [sector_sum_bridge]
  exact count_lower_bound R (diagonalLimit R) ((diagonal_iff _ _).mp (by omega))

theorem sqrt_square (r : Nat) : Nat.sqrt (r*r)=r := by
  have ha := (sqrt_bound_iff (r*r) r).mp (by omega)
  have hb := Nat.lt_succ_sqrt (r*r)
  by_cases h : (r*r).sqrt ≤ r
  · omega
  · have h' : r+1 ≤ (r*r).sqrt := by omega
    have hmul := Nat.mul_le_mul h' h'
    have hsq := Nat.sqrt_le (r*r)
    have he : (r+1)*(r+1)=r*r+2*r+1 := by grind
    omega

theorem discrete_linear_growth (m : Nat) :
    (m : Int) ≤ 2*literalSectorSum ((3*m)*(3*m)) := by
  let R := (3*m)*(3*m)
  have h : 2*((2*m)*(2*m)) ≤ R := by dsimp [R]; grind
  have hd := (diagonal_iff R (2*m)).mpr h
  have hb := sector_sum_bound R
  have hs : Nat.sqrt R=3*m := sqrt_square (3*m)
  change (m : Int) ≤ 2*literalSectorSum R
  omega

#print axioms diagonal_iff
#print axioms height_nonnegative
#print axioms height_adjacent
#print axioms deficit_step
#print axioms edge_inequality
#print axioms sumThrough_congr
#print axioms parity_telescope
#print axioms count_lower_bound
#print axioms alternating_from_zero
#print axioms sector_nat_membership
#print axioms sector_sum_bridge
#print axioms sector_sum_bound
#print axioms sqrt_square
#print axioms discrete_linear_growth

end ConeSlicing74
