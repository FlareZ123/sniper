import Std

namespace AwanHull90

/-- The sublist enumeration represents independent inclusion/exclusion of every
nonvertex point; a nodup input gives each subset exactly once. -/
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (List.cons x)

def alt : Nat → Int
  | 0 => 1
  | n+1 => -alt n

private theorem sum_map_neg {α : Type} (f : α → Int) (l : List α) :
    (l.map (fun x => -f x)).sum = -(l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih]; omega

/-- For a fixed hull vertex set of size m, summing over all subsets of
nonvertex lattice points cancels unless there are no such points. -/
theorem hull_coefficient {α : Type} (m : Nat) (l : List α) :
    ((subsets l).map (fun s => alt (m + s.length))).sum =
      if l = [] then alt m else 0 := by
  cases l with
  | nil => simp [subsets]
  | cons a l =>
    simp only [subsets,List.map_append,List.map_map,List.sum_append,
      List.cons_ne_nil,ite_false]
    change ((subsets l).map (fun s => alt (m+s.length))).sum +
      ((subsets l).map (fun s => alt (m+(s.length+1)))).sum = 0
    have heq : (fun s : List α => alt (m + (s.length+1))) =
        fun s => -alt (m+s.length) := by
      funext s
      rw [← Nat.add_assoc]
      rfl
    rw [heq,sum_map_neg]
    omega

/-- Same-parity distinct integer vertices have an integer midpoint. -/
theorem integral_midpoint (a b : Int) (hp : a % 2 = b % 2) :
    ∃ c : Int, 2*c=a+b := by
  refine ⟨(a+b)/2, ?_⟩
  omega

def parityCode (v : Int × Int) : Fin 4 :=
  ⟨(v.1 % 2).toNat + 2*(v.2 % 2).toNat, by
    have h1 := Int.emod_nonneg v.1 (by decide : (2:Int) ≠ 0)
    have h2 := Int.emod_nonneg v.2 (by decide : (2:Int) ≠ 0)
    have h3 := Int.emod_lt_of_pos v.1 (by decide : (0:Int)<2)
    have h4 := Int.emod_lt_of_pos v.2 (by decide : (0:Int)<2)
    omega⟩

theorem parityCode_eq (a b : Int × Int) (h : parityCode a = parityCode b) :
    a.1 % 2 = b.1 % 2 ∧ a.2 % 2 = b.2 % 2 := by
  have h0 := congrArg Fin.val h
  simp only [parityCode] at h0
  have h1 := Int.emod_nonneg a.1 (by decide : (2:Int) ≠ 0)
  have h2 := Int.emod_nonneg a.2 (by decide : (2:Int) ≠ 0)
  have h3 := Int.emod_nonneg b.1 (by decide : (2:Int) ≠ 0)
  have h4 := Int.emod_nonneg b.2 (by decide : (2:Int) ≠ 0)
  have h5 := Int.emod_lt_of_pos a.1 (by decide : (0:Int)<2)
  have h6 := Int.emod_lt_of_pos a.2 (by decide : (0:Int)<2)
  have h7 := Int.emod_lt_of_pos b.1 (by decide : (0:Int)<2)
  have h8 := Int.emod_lt_of_pos b.2 (by decide : (0:Int)<2)
  omega

/-- Pigeonhole in the four parity classes, kernel finite decision. -/
theorem five_codes : ∀ a b c d e : Fin 4,
    a=b ∨ a=c ∨ a=d ∨ a=e ∨ b=c ∨ b=d ∨ b=e ∨ c=d ∨ c=e ∨ d=e := by decide

def Mid (a b : Int × Int) : Prop :=
  ∃ c : Int × Int, 2*c.1=a.1+b.1 ∧ 2*c.2=a.2+b.2

theorem parity_mid (a b : Int × Int) (h : parityCode a = parityCode b) : Mid a b := by
  obtain ⟨h1,h2⟩ := parityCode_eq a b h
  obtain ⟨c1,hc1⟩ := integral_midpoint a.1 b.1 h1
  obtain ⟨c2,hc2⟩ := integral_midpoint a.2 b.2 h2
  exact ⟨(c1,c2),hc1,hc2⟩

/-- Any five lattice points include two with an integral midpoint. For five
distinct vertices of a convex hull that midpoint is a nonvertex lattice point. -/
theorem five_points_midpoint (a b c d e : Int × Int) :
    Mid a b ∨ Mid a c ∨ Mid a d ∨ Mid a e ∨ Mid b c ∨ Mid b d ∨ Mid b e ∨
    Mid c d ∨ Mid c e ∨ Mid d e := by
  rcases five_codes (parityCode a) (parityCode b) (parityCode c) (parityCode d)
    (parityCode e) with h|h|h|h|h|h|h|h|h|h
  · exact Or.inl (parity_mid a b h)
  · exact Or.inr (Or.inl (parity_mid a c h))
  · exact Or.inr (Or.inr (Or.inl (parity_mid a d h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl (parity_mid a e h))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (parity_mid b c h)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (parity_mid b d h))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (parity_mid b e h)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (parity_mid c d h))))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (parity_mid c e h)))))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (parity_mid d e h)))))))))

#print axioms hull_coefficient
#print axioms integral_midpoint
#print axioms parityCode_eq
#print axioms five_codes
#print axioms five_points_midpoint
end AwanHull90
