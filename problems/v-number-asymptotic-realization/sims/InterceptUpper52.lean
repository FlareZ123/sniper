import Std

namespace InterceptUpper52

theorem odd_loop_capacity (ell u h E U : Nat)
    (hdeg : 2*h + E + U = 2*u + ell)
    (hodd : ell ≤ 3*(E+U)) : h ≤ u+ell/3 := by omega

theorem loop_bound (ell d : Nat) (h : ell ≤ d+1+2*(ell/3)) :
    ell ≤ 3*(d+1) := by omega

theorem bucket_floor (p c : Int) :
    2*((p-c)/2) = p-c-(p-c)%2 := by omega

def alt : List Int → Int
  | [] => 0
  | a::as => a - alt as

def mass : List Int → Int
  | [] => 0
  | a::as => (if a < 0 then -a else a) + mass as

theorem alt_mass (xs : List Int) : -mass xs ≤ alt xs ∧ alt xs ≤ mass xs := by
  induction xs with
  | nil => simp [alt, mass]
  | cons a xs ih =>
    simp only [alt, mass]
    split <;> omega

theorem alt_shift (xs : List Int) (M : Int) :
    alt (xs.map (fun x => M+x)) = alt xs + (if xs.length%2=0 then 0 else M) := by
  induction xs with
  | nil => simp [alt]
  | cons a xs ih =>
    simp only [List.map_cons, alt, List.length_cons]
    rw [ih]
    split <;> split <;> omega

theorem alt_parity (xs : List Int) : alt xs % 2 = xs.sum % 2 := by
  induction xs with
  | nil => simp [alt]
  | cons a xs ih => simp only [alt, List.sum_cons]; omega

theorem alt_append_one (xs : List Int) (a : Int) :
    alt (xs ++ [a]) = alt xs + (if xs.length%2=0 then a else -a) := by
  induction xs with
  | nil => simp [alt]
  | cons b xs ih =>
    simp only [List.cons_append, alt, List.length_cons]
    rw [ih]
    split <;> split <;> omega

theorem adjacent_alt (a : Int) (xs : List Int) (hlen : xs.length%2=0) :
    alt (a::xs) + alt (xs++[a]) = 2*a := by
  rw [alt_append_one]; simp [alt, hlen]; omega

theorem odd_cycle_nonnegative (xs : List Int) (M : Int)
    (hodd : xs.length%2=1) (hm : mass xs ≤ M) :
    0 ≤ alt (xs.map (fun x => M+x)) := by
  have hh := alt_mass xs
  rw [alt_shift]; split <;> omega

theorem odd_cycle_edge_pair (a : Int) (xs : List Int)
    (hlen : xs.length%2=0) (hs : (a::xs).sum%2=0)
    (h1 : 0 ≤ alt (a::xs)) (h2 : 0 ≤ alt (xs++[a])) :
    0 ≤ alt (a::xs)/2 ∧ 0 ≤ alt (xs++[a])/2 ∧
      alt (a::xs)/2 + alt (xs++[a])/2 = a := by
  have hp := alt_parity (a::xs)
  have he := adjacent_alt a xs hlen
  omega

theorem max_deficit_neighbor (deg ord nextOrd : Int)
    (inc : nextOrd=ord ∨ nextOrd=ord+1)
    (hmax : deg+1-2*nextOrd ≤ deg-2*ord) :
    nextOrd=ord+1 ∧ deg+1-2*nextOrd=deg-2*ord-1 := by omega

theorem spare_unit (deg ord lowerOrd : Int)
    (h : deg-1-2*lowerOrd=deg-2*ord-1) : lowerOrd=ord := by omega

theorem global_budget (D c r w halfM b : Nat)
    (hD : 1 ≤ D) (hc : c ≤ 8*D) (hr : r+w ≤ 4*D)
    (hm : 2*halfM ≤ r+4)
    (hb : b+1 ≤ c*halfM+r*D+w) :
    b+1 ≤ 20*D*D+16*D := by
  have hh : halfM ≤ 2*D+2 := by omega
  have h1 := Nat.mul_le_mul hc hh
  have h2 : w ≤ w*D := by
    simpa using Nat.mul_le_mul_left w hD
  have h3 := Nat.mul_le_mul_right D hr
  rw [Nat.add_mul] at h3
  have h4 : r*D+w ≤ 4*D*D := by omega
  have h5 : 8*D*(2*D+2) = 16*D*D+16*D := by
    rw [Nat.mul_add]
    have he : 8*D*(2*D) = (8*2)*D*D := by ac_rfl
    have he2 : 8*D*2 = (8*2)*D := by ac_rfl
    rw [he, he2]
  have h6 : 16*D*D+4*D*D = 20*D*D := by
    rw [← Nat.add_mul, ← Nat.add_mul]
  omega

#print axioms odd_loop_capacity
#print axioms loop_bound
#print axioms bucket_floor
#print axioms alt_mass
#print axioms alt_shift
#print axioms alt_parity
#print axioms alt_append_one
#print axioms adjacent_alt
#print axioms odd_cycle_nonnegative
#print axioms odd_cycle_edge_pair
#print axioms max_deficit_neighbor
#print axioms spare_unit
#print axioms global_budget
end InterceptUpper52
