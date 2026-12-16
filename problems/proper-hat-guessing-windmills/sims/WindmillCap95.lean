import Std

namespace WindmillCap95
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A choice cannot be both fixed-point-free and uniform at each possible target.
theorem no_uniform_avoidance {B : Type} (g : B → B)
    (hne : ∀ y, g y ≠ y)
    (hthird : ∀ b c : B, ∃ d : B, d ≠ b ∧ d ≠ c)
    (huni : ∀ b y z : B, y ≠ b → z ≠ b → (g y = b ↔ g z = b))
    (y : B) : False := by
  let b := g y
  let c := g b
  have hy : y ≠ b := Ne.symm (hne y)
  have hbc : b ≠ c := Ne.symm (hne b)
  obtain ⟨d,hdb,hdc⟩ := hthird b c
  have hd1 : g d = b := (huni b y d hy hdb).mp rfl
  have hd2 : g d = c := (huni c b d hbc hdc).mp rfl
  exact hbc (hd1.symm.trans hd2)

-- If an outside path plus one cycle arc gives an odd cycle no shorter
-- than the original, the other arc has length at most that path.
theorem short_arc (L p u v : Nat) (hs : u + v = L)
    (hoddmin : L ≤ p + v) (hp : 2*p < L) :
    u ≤ p ∧ 2*u < L := by omega

-- Three consistent short signed displacements cannot wind around the cycle.
theorem no_winding (L s k : Int) (hL : 0 < L)
    (hs : s = L*k) (hlo : -L < s) (hhi : s < L) : s = 0 := by
  by_cases hk : k = 0
  · simp [hs,hk]
  · by_cases hp : 0 < k
    · have h1 : (1:Int) ≤ k := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hL)
      simp only [Int.mul_one] at hm
      omega
    · have h1 : k ≤ (-1:Int) := by omega
      have hm := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hL)
      simp at hm
      omega

-- Finite integer-valued metric extension: the minimum of the distance cones.
def lift {V : Type} (roots : List V) (h : V → Int) (d : V → V → Nat) (v : V) : Int :=
  ((roots.map fun a => h a + (d a v : Int)).min?).getD 0

theorem lift_spec {V : Type} (roots : List V) (h : V → Int) (d : V → V → Nat)
    (hn : roots ≠ []) (v : V) :
    (∃ a ∈ roots, lift roots h d v = h a + (d a v : Int)) ∧
    (∀ a ∈ roots, lift roots h d v ≤ h a + (d a v : Int)) := by
  let xs := roots.map fun a => h a + (d a v : Int)
  cases he : xs.min? with
  | none =>
    have he0 := List.min?_eq_none_iff.mp he
    exact False.elim (hn (List.map_eq_nil_iff.mp he0))
  | some z =>
    have hz := List.min?_eq_some_iff.mp he
    have hl : lift roots h d v = z := by
      unfold lift
      change xs.min?.getD 0 = z
      rw [he]
      rfl
    constructor
    · obtain ⟨a,ha,hae⟩ := List.mem_map.mp hz.1
      exact ⟨a,ha,hl.trans hae.symm⟩
    · intro a ha
      rw [hl]
      exact hz.2 _ (List.mem_map.mpr ⟨a,ha,rfl⟩)

theorem lift_extension {V : Type} (roots : List V) (h : V → Int) (d : V → V → Nat)
    (hn : roots ≠ []) (hself : ∀ a, d a a = 0)
    (hbound : ∀ a ∈ roots, ∀ b ∈ roots, h b ≤ h a + (d a b : Int))
    (b : V) (hb : b ∈ roots) : lift roots h d b = h b := by
  have hs := lift_spec roots h d hn b
  obtain ⟨a,ha,hae⟩ := hs.1
  have h1 := hbound a ha b hb
  have h2 := hs.2 b hb
  rw [hself b] at h2
  omega

theorem lift_adjacent {V : Type} (roots : List V) (h : V → Int) (d : V → V → Nat)
    (hn : roots ≠ []) (u v : V)
    (hstep : ∀ a ∈ roots, d a u ≤ d a v+1 ∧ d a v ≤ d a u+1)
    (hpar : ∀ a ∈ roots, ∀ b ∈ roots,
      (h a + (d a u : Int)) % 2 ≠ (h b + (d b v : Int)) % 2) :
    lift roots h d u - lift roots h d v = 1 ∨
    lift roots h d u - lift roots h d v = -1 := by
  have hu := lift_spec roots h d hn u
  have hv := lift_spec roots h d hn v
  obtain ⟨a,ha,hae⟩ := hu.1
  obtain ⟨b,hb,hbe⟩ := hv.1
  have h1 := hu.2 b hb
  have h2 := hv.2 a ha
  have h3 := hstep a ha
  have h4 := hstep b hb
  have h5 := hpar a ha b hb
  omega

-- The all-r rational estimate used in the vector-packing proof.
theorem growth (m : Nat) (hm : 5 ≤ m) : 90*m < 16*2^m := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases h : 5 ≤ m
    · have h0 := ih h
      rw [Nat.pow_succ]
      omega
    · have he : m = 4 := by omega
      subst m
      decide

theorem scalar_bound (r m : Nat) (hm : 0 < m) (hr : 2^m ≤ 3*r) :
    10*m*(2^m+1)+20 < 4*(2*r+3)*(2*r+3) := by
  by_cases h : 5 ≤ m
  · have hp := growth m h
    have hrp : 0 < r := by omega
    have hmr : 15*m < 8*r := by omega
    have h1 := Nat.mul_lt_mul_of_pos_right hmr (show 0 < 2*r by omega)
    have h2 := Nat.mul_le_mul (Nat.le_refl (10*m)) (show 2^m+1 ≤ 3*r+1 by omega)
    have e1 : 10*m*(3*r+1) = 30*(m*r)+10*m := by
      rw [Nat.mul_add]
      have e : 10*m*(3*r) = (10*3)*(m*r) := by ac_rfl
      simp only [e,Nat.mul_one]
    have e2 : (15*m)*(2*r) = 30*(m*r) := by
      calc
        _ = (15*2)*(m*r) := by ac_rfl
        _ = _ := rfl
    have e3 : (8*r)*(2*r) = 16*(r*r) := by
      calc
        _ = (8*2)*(r*r) := by ac_rfl
        _ = _ := rfl
    have e4 : (2*r)*(2*r) = 4*(r*r) := by
      calc
        _ = (2*2)*(r*r) := by ac_rfl
        _ = _ := rfl
    have e5 : 4*(2*r+3)*(2*r+3) = 16*(r*r)+48*r+36 := by
      rw [Nat.mul_assoc]
      simp only [Nat.add_mul,Nat.mul_add,e4]
      have h3 : 2*r*3 = 6*r := by
        calc
          _ = (2*3)*r := by ac_rfl
          _ = _ := rfl
      rw [h3]
      omega
    rw [e2,e3] at h1
    rw [e1] at h2
    rw [e5]
    omega
  · have hcases : m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 := by omega
    rw [Nat.mul_assoc 4]
    rcases hcases with h1|h2|h3|h4
    · subst m
      have hr1 : 1 ≤ r := by omega
      have hh := Nat.mul_self_le_mul_self (show 5 ≤ 2*r+3 by omega)
      omega
    · subst m
      have hr1 : 2 ≤ r := by omega
      have hh := Nat.mul_self_le_mul_self (show 7 ≤ 2*r+3 by omega)
      omega
    · subst m
      have hr1 : 3 ≤ r := by omega
      have hh := Nat.mul_self_le_mul_self (show 9 ≤ 2*r+3 by omega)
      omega
    · subst m
      have hr1 : 6 ≤ r := by omega
      have hh := Nat.mul_self_le_mul_self (show 15 ≤ 2*r+3 by omega)
      omega

-- Exact rank-four cyclic strategy on the thirteen-color palette.
def base : Array Nat := #[4, 9, 9, 11, 3, 4, 3, 7, 4, 3, 5, 2, 4, 4, 9, 5, 11, 4, 2, 9, 7, 5, 3, 7, 5, 9, 2, 7, 9, 9, 6, 3, 8, 2, 3, 9, 2, 11, 3, 2, 4, 3, 5, 9, 2, 4, 11, 2, 2, 4, 6, 2, 7, 2, 2, 11, 11, 9, 5, 7, 7, 11, 9, 6, 11, 8, 11, 11, 7, 11, 9, 9, 3, 6, 11, 7, 4, 7, 8, 3, 9, 5, 11, 3, 10, 11, 11, 5, 3, 6, 7, 7, 9, 7, 11, 6, 7, 8, 9, 3, 11, 11, 2, 11, 2, 6, 7, 2, 4, 4, 2, 8, 11, 9, 7, 9, 2, 5, 9, 7, 7, 9, 11, 11, 5, 9, 2, 2, 7, 2, 2, 6, 4, 8, 2, 6, 9, 9, 11, 3, 9, 9, 11, 2, 9, 2, 11, 8, 2, 11, 8, 2, 9, 6, 2, 5, 9, 2, 11, 6, 10, 5, 2, 10, 3, 3, 7, 3, 4, 2, 4, 8, 4, 6, 2, 4, 11, 7, 6, 11, 2, 2, 7, 4, 2, 5, 2, 11, 2, 9, 3, 4, 10, 2, 7, 7, 4, 3, 7, 2, 11, 5, 6, 5, 8, 10, 4, 2, 9, 6, 2, 5, 2, 4, 6, 5, 6, 11, 8, 2]
def choose2 (n : Nat) : Nat := n*(n-1)/2
def choose3 (n : Nat) : Nat := n*(n-1)*(n-2)/6
def index (a b c : Nat) : Nat :=
  choose3 12 - choose3 (13-a) + (choose2 (12-a) - choose2 (13-b)) + c-b-1

def guess0 (a b c : Nat) : Nat :=
  let u := min a (min b c)
  let w := max a (max b c)
  let v := a+b+c-u-w
  base[index u v w]?.getD 13

def guess (x a b c : Nat) : Nat :=
  (x+guess0 ((a+13-x)%13) ((b+13-x)%13) ((c+13-x)%13))%13

def hits (x a b c d : Nat) : Nat :=
  (if guess x b c d = a then 1 else 0)+
  (if guess x a c d = b then 1 else 0)+
  (if guess x a b d = c then 1 else 0)+
  (if guess x a b c = d then 1 else 0)

def valid : Bool :=
  (List.range 13).all fun a => (List.range 13).all fun b => (List.range 13).all fun c =>
    if 0 < a && a < b && b < c then
      let z := guess0 a b c
      z < 13 && z != 0 && z != a && z != b && z != c
    else true

def separates01 : Bool :=
  (List.range 13).all fun a => (List.range 13).all fun b => (List.range 13).all fun c => (List.range 13).all fun d =>
    if 1 < a && a < b && b < c && c < d then hits 0 a b c d + hits 1 a b c d == 1
    else true

theorem rank4_valid : valid = true := by decide
theorem rank4_separates : separates01 = true := by decide

theorem rank4_literal (a b c d : Nat) (ha : 1 < a) (hab : a < b)
    (hbc : b < c) (hcd : c < d) (hd : d < 13) :
    hits 0 a b c d + hits 1 a b c d = 1 := by
  have h1 := List.all_eq_true.mp rank4_separates a (List.mem_range.mpr (by omega))
  have h2 := List.all_eq_true.mp h1 b (List.mem_range.mpr (by omega))
  have h3 := List.all_eq_true.mp h2 c (List.mem_range.mpr (by omega))
  have h4 := List.all_eq_true.mp h3 d (List.mem_range.mpr hd)
  simpa [ha,hab,hbc,hcd] using h4

-- Multipliers 1,...,6 cover both signs of every nonzero residue mod 13.
def inv (d : Nat) : Nat := (#[0,1,7,9,10,8,11] : Array Nat)[d]?.getD 0

theorem inverse_table : ∀ d : Fin 7, d.val > 0 → (d.val * inv d.val)%13 = 1 := by decide

theorem signed_cover : ∀ x y : Fin 13, x ≠ y → ∃ d : Fin 7,
    d.val > 0 ∧ (((x.val+d.val)%13=y.val) ∨ ((y.val+d.val)%13=x.val)) := by decide

#print axioms no_uniform_avoidance
#print axioms short_arc
#print axioms no_winding
#print axioms lift_spec
#print axioms lift_extension
#print axioms lift_adjacent
#print axioms growth
#print axioms scalar_bound
#print axioms rank4_valid
#print axioms rank4_separates
#print axioms rank4_literal
#print axioms inverse_table
#print axioms signed_cover
end WindmillCap95
