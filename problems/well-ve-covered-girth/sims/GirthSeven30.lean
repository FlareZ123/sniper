import Std

namespace GirthSeven30

private theorem sq_nonneg (t : Int) : 0 <= t*t := by
  by_cases h : 0 <= t
  · exact Int.mul_nonneg h h
  · have hn : t <= 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos hn hn

-- The numerical inequality used to bound the number of cubic centers.
theorem row_square_bound (x y z : Int) :
    (x+y+z)*(x+y+z) <= 3*(x*x+y*y+z*z) := by
  have hxy := sq_nonneg (x-y)
  have hxz := sq_nonneg (x-z)
  have hyz := sq_nonneg (y-z)
  grind

-- For at most nine other cubic centers, the upper bound on witness
-- incidences at a blocker is strictly below twice the demand at a center.
theorem small_row : forall (x y z : Fin 10),
    x.val + y.val + z.val <= 9 ->
    0 < x.val*y.val+x.val*z.val+y.val*z.val ->
    x.val*y.val*z.val + min (x.val*y.val*z.val) (x.val+y.val+z.val)
      < 2*(x.val*y.val+x.val*z.val+y.val*z.val) := by
  decide

theorem strict_row (x y z : Nat) (hs : x+y+z <= 9)
    (hp : 0 < x*y+x*z+y*z) :
    x*y*z + min (x*y*z) (x+y+z) < 2*(x*y+x*z+y*z) := by
  exact small_row ⟨x, by omega⟩ ⟨y, by omega⟩ ⟨z, by omega⟩ hs hp

-- A list of triples with a witness multiplicity in {0,1,2}, where the
-- number of multiplicity-two triples is bounded by the number of partners.
def doubleCount : List Nat -> Nat
  | [] => 0
  | a::as => (if a = 2 then 1 else 0) + doubleCount as

theorem doubleCount_le_length (xs : List Nat) : doubleCount xs <= xs.length := by
  induction xs with
  | nil => simp [doubleCount]
  | cons a as ih =>
    simp only [doubleCount, List.length_cons]
    split <;> omega

theorem multiplicity_bound (xs : List Nat) (h : forall a, a ∈ xs -> a <= 2) :
    xs.sum <= xs.length + doubleCount xs := by
  induction xs with
  | nil => simp [doubleCount]
  | cons a as ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons, List.length_cons, doubleCount]
    split <;> omega

theorem witness_bound (xs : List Nat) (P s : Nat)
    (h : forall a, a ∈ xs -> a <= 2) (hl : xs.length <= P)
    (hd : doubleCount xs <= s) : xs.sum <= P + min P s := by
  have hsum := multiplicity_bound xs h
  have hlen := doubleCount_le_length xs
  omega

structure Row where
  x : Nat
  y : Nat
  z : Nat
  witnesses : List Nat

def demand (r : Row) : Nat := r.x*r.y + r.x*r.z + r.y*r.z
def supply (r : Row) : Nat := r.witnesses.sum
def prod (r : Row) : Nat := r.x*r.y*r.z

def goodRow (r : Row) : Prop :=
  r.x + r.y + r.z <= 9 /\ 0 < demand r /\
  (forall a, a ∈ r.witnesses -> a <= 2) /\
  r.witnesses.length <= prod r /\
  doubleCount r.witnesses <= r.x+r.y+r.z

theorem row_supply_lt (r : Row) (h : goodRow r) :
    supply r < 2*demand r := by
  obtain ⟨hs,hp,hm,hl,hd⟩ := h
  have h1 := witness_bound r.witnesses (prod r) (r.x+r.y+r.z) hm hl hd
  have h2 := strict_row r.x r.y r.z hs hp
  exact Nat.lt_of_le_of_lt h1 h2

-- Abstract obstruction: the incidence count cannot simultaneously meet
-- all center demands and the per-blocker bounds.  The manuscript proves
-- that a dominating independent isolating set produces these rows.
theorem port_count_obstruction (rs : List Row) (hne : rs ≠ [])
    (h : forall r, r ∈ rs -> goodRow r) :
    (rs.map supply).sum < 2*(rs.map demand).sum := by
  induction rs with
  | nil => contradiction
  | cons r rs ih =>
    have hr := row_supply_lt r (h r (by simp))
    cases rs with
    | nil => simpa using hr
    | cons t ts =>
      have ht := ih (by simp) (fun u hu => h u (by simp [hu]))
      simp only [List.map_cons, List.sum_cons] at ht ⊢
      omega

#print axioms row_square_bound
#print axioms small_row
#print axioms strict_row
#print axioms doubleCount_le_length
#print axioms multiplicity_bound
#print axioms witness_bound
#print axioms row_supply_lt
#print axioms port_count_obstruction

end GirthSeven30
