import Std
/-! Scalar lemmas at the enlarged ordered-collision budget. Projective
incidence and the geometric zero-pencil assumptions remain separate. -/
namespace J14Scalar104
theorem exceptional_cap (F : Nat) (h : 324 * F <= 174 * (F+17)) : F <= 19 := by omega
theorem exceptional_mass (F J S U V : Int)
    (hF : 0 <= F) (hcap : F <= 19) (hJ : J <= 14) (hS : 0 <= S)
    (hJeven : J % 2 = 0) (hSeven : S % 2 = 0)
    (hE : -27*F <= 948 - 187*9 + 17*(J-S))
    (hV : V = S+9*8-J) (hU : F = 19 -> 171 <= U) :
    F = 19 ∧ J = 14 ∧ S = 0 ∧ V = 58 ∧ 171 <= U := by
  have h1 : F = 19 := by omega
  exact ⟨h1, by omega, by omega, by omega, hU h1⟩

def mass (xs : List Nat) : Nat := xs.sum
def collisions (xs : List Nat) : Nat := (xs.map fun x => x*(x-1)).sum
theorem collision_mass_bound (xs : List Nat) : collisions xs <= mass xs * (mass xs-1) := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [collisions, mass, List.map_cons, List.sum_cons] at *
    let s := xs.sum
    change x*(x-1)+(List.map (fun x => x*(x-1)) xs).sum <= (x+s)*(x+s-1)
    change (List.map (fun x => x*(x-1)) xs).sum <= s*(s-1) at ih
    by_cases hx : x = 0
    · simp [hx, ih]
    by_cases hs : s = 0
    · simp [hs] at ih ⊢
      omega
    have hx' : 1 <= x := by omega
    have hs' : 1 <= s := by omega
    have he : x+s-1 = (x-1)+s := by omega
    rw [he, Nat.mul_add, Nat.add_mul, Nat.add_mul]
    have hb : s*(s-1) <= s*s := Nat.mul_le_mul_left s (by omega)
    omega
theorem collision_small_mass (xs : List Nat) (h : mass xs <= 3) : collisions xs <= 6 := by
  have hb := collision_mass_bound xs
  have hm : mass xs * (mass xs-1) <= 3*2 := Nat.mul_le_mul h (by omega)
  omega
theorem exclude_nine_final (F J S U : Int) (xs : List Nat)
    (hF : 0 <= F) (hcap : F <= 19) (hJ : J <= 14) (hS : 0 <= S)
    (hJeven : J%2=0) (hSeven : S%2=0)
    (hE : -27*F <= 948 - 187*9 + 17*(J-S))
    (hU : F=19 -> 171<=U) (hT : U+mass xs=174)
    (hV : (collisions xs : Int) = S+9*8-J) : False := by
  obtain ⟨_,_,_,hv,hu⟩ := exceptional_mass F J S U (collisions xs) hF hcap hJ hS hJeven hSeven hE hV hU
  have hs : mass xs <= 3 := by omega
  have hc := collision_small_mass xs hs
  omega
theorem excess_at_most_five (e J S E I : Int) (hJ : J <= 14) (hS : 0 <= S)
    (hI : 18 <= I) (hE : 5*I <= E) (hid : E = 948-187*e+17*(J-S)) : e <= 5 := by omega
theorem exclude_five_marked (J S H6 E : Int) (hJ : J <= 14) (hS : 0 <= S)
    (hmark : 2*H6 <= S) (hE : 301-6*H6 <= E)
    (hid : E = 13+17*(J-S)) : False := by omega
theorem e2_direction_collision_cap (V I E : Int) (hI : 34 <= I)
    (hE : 5*I <= E) (hid : E=608-17*V) : V <= 25 := by omega
theorem e2_even_cap (V : Int) (h : V <= 25) (he : V%2=0) : V <= 24 := by omega
theorem e2_rechart_cap (J V D S : Int) (hJ : J<=14) (hV : V<=24)
    (hD : D=J+V) (hS : S=D-6) : D<=38 ∧ S<=32 := by omega
#print axioms exceptional_cap
#print axioms exclude_nine_final
#print axioms collision_mass_bound
#print axioms excess_at_most_five
#print axioms exclude_five_marked
#print axioms e2_rechart_cap
end J14Scalar104
