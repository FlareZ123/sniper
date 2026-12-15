import Std

namespace RankTwo150

-- Indexed subset sums permit repeated values at distinct positions.
inductive Subsum {G : Type} (add : G → G → G) (zero : G) : List G → G → Prop where
  | nil : Subsum add zero [] zero
  | skip {a s l} : Subsum add zero l s → Subsum add zero (a :: l) s
  | take {a s l} : Subsum add zero l s → Subsum add zero (a :: l) (add a s)

def flattenPairs {G : Type} : List (G × G) → List G
  | [] => []
  | (a,b) :: l => a :: b :: flattenPairs l

theorem compressed_sound {G : Type} (add : G → G → G) (zero : G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (ps : List (G × G)) (s : G)
    (h : Subsum add zero (ps.map (fun p => add p.1 p.2)) s) :
    Subsum add zero (flattenPairs ps) s := by
  induction ps generalizing s with
  | nil => exact h
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [List.map_cons] at h
    cases h with
    | skip h => exact .skip (.skip (ih _ h))
    | take h =>
      rw [assoc]
      exact .take (.take (ih _ h))

theorem fiber_cancel {G Q : Type} (add : G → G → G) (zero : G) (neg : G → G)
    (inv : ∀ x, add x (neg x) = zero) (pi : G → Q)
    (B : List G) (v : Q) (x : G)
    (full : ∀ z, pi z = v → Subsum add zero B z)
    (h : pi (neg x) = v) : ∃ s, Subsum add zero B s ∧ add x s = zero :=
  ⟨neg x, full _ h, inv _⟩

theorem arc_preserves {A B : Type} (D : List A) (E : List B)
    (R : A → B → Bool) (x : A) (y : B)
    (hx : x ∈ D) (hy : y ∈ E) (hr : R x y = true) :
    x ∈ D.filter (fun a => E.any (R a)) := by
  apply List.mem_filter.mpr
  refine ⟨hx, ?_⟩
  exact List.any_eq_true.mpr ⟨y, hy, hr⟩

theorem disjoint_branch (x y : Fin 3) :
    x = 2 ∨ y = 2 ↔ x = 2 ∨ (x = 0 ∧ y = 2) ∨ (x = 1 ∧ y = 2) := by
  revert x y
  decide

theorem complement_residue (x : Fin 3) : x = 2 ↔ (1 - x) = 2 := by
  revert x
  decide

theorem split_quadratic_zero (x y : Fin 3) :
    (x - 2) * (y - 2) = 0 ↔ x = 2 ∨ y = 2 := by
  revert x y
  decide

theorem two_copy_line (t : Fin 3) : t = 0 ∨ t = 1 ∨ t = 1 + 1 := by
  revert t
  decide

theorem projection_data (k : Fin 3) :
    ((1 : Fin 3), (2 : Fin 3) * (1 + 1)) = (1,1) ∧
    (k - k : Fin 3) = 0 := by
  revert k
  decide

#print axioms compressed_sound
#print axioms fiber_cancel
#print axioms arc_preserves
#print axioms disjoint_branch
#print axioms complement_residue
#print axioms split_quadratic_zero
#print axioms two_copy_line
#print axioms projection_data
end RankTwo150
