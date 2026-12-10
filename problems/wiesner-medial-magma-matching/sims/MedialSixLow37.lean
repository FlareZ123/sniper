import Std
namespace MedialSixLow37

def choose2 (n : Nat) := n * (n - 1) / 2

theorem doubled_rank_convex (e : Fin 10) :
    2 * choose2 (13-e.val) + 25*e.val = 156 + e.val*e.val := by
  decide +kernel +revert

theorem square_ge_self (e : Fin 10) : e.val ≤ e.val*e.val := by
  decide +kernel +revert

theorem e11_budget (M S : Nat) (h : 661 + S ≤ 2*M) (hm : M ≤ 350) : S ≤ 39 := by omega

theorem e11_each_cap (e : Fin 10) (h : e.val*e.val + 11-e.val ≤ 39) : e.val ≤ 5 := by
  decide +kernel +revert

theorem e11_at_most_one_five (S : Nat) (h : 25+25 ≤ S) (hs : S ≤ 39) : False := by omega

theorem exceptional_star_cap (e : Fin 10) (h : e.val*e.val + 25 ≤ 39) : e.val ≤ 3 := by
  decide +kernel +revert

-- At a positive-star row, any nonstar heavy entry strictly above 9-min(6,s)
-- forces the row coordinate to be at most that number.
theorem heavy_row_cap (s h x : Nat) (hp : 0 < s) (hs : s ≤ 9)
    (hh : 9-min 6 s < h) (ho : min 6 s + min h x ≤ 9) :
    x ≤ 9-min 6 s := by omega

theorem ordinary_domain (s h x : Nat) (hp : 0 < s) (hs : s ≤ 9)
    (hh : 9 ≤ h) (ho : min 6 s + min h x ≤ 9) :
    x ≤ 9-min 6 s := by omega

theorem exceptional_domain (s h x : Nat) (hp : 0 < s) (hs : s ≤ 9)
    (hh : 8 ≤ h) (ho : min 6 s + min h x ≤ 9) :
    s = 1 ∨ x ≤ 9-min 6 s := by omega

-- For any chosen k mixed columns, the number of cells of a fixed color
-- in each A row is bounded both by k and by that row's full count.
inductive Capped (k : Nat) : List Nat → List Nat → Prop
  | nil : Capped k [] []
  | cons {x y u h} : (x ≤ k ∧ x ≤ y) → Capped k u h → Capped k (x::u) (y::h)

theorem capped_column_bound (k : Nat) (u h : List Nat)
    (hb : Capped k u h) :
    u.sum ≤ (h.map (min k)).sum := by
  induction hb with
  | nil => simp
  | cons hx _ ih =>
    simp only [List.sum_cons, List.map_cons]
    omega

#print axioms doubled_rank_convex
#print axioms square_ge_self
#print axioms e11_budget
#print axioms e11_each_cap
#print axioms e11_at_most_one_five
#print axioms exceptional_star_cap
#print axioms heavy_row_cap
#print axioms ordinary_domain
#print axioms exceptional_domain
#print axioms capped_column_bound
end MedialSixLow37
