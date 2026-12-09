import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace CubicWitness22

-- A clique is represented canonically as an increasing sublist of the vertex list.
def cliques (adj : Nat → Nat → Bool) : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => [[]]
  | f+1, x::xs => cliques adj f xs ++
      (cliques adj f (xs.filter (adj x))).map (x::·)

theorem mem_cliques (adj : Nat → Nat → Bool) (f : Nat) (vs s : List Nat)
    (hf : vs.length ≤ f) : s ∈ cliques adj f vs ↔
    s.Sublist vs ∧ s.Pairwise (fun a b => adj a b = true) := by
  induction f generalizing vs s with
  | zero =>
    have h : vs = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst vs
    cases s <;> simp [cliques]
  | succ f ih =>
    cases vs with
    | nil => cases s <;> simp [cliques]
    | cons x xs =>
      have hx : xs.length ≤ f := by simp at hf; omega
      have hy : (xs.filter (adj x)).length ≤ f :=
        Nat.le_trans (List.length_filter_le _ _) hx
      simp only [cliques, List.mem_append, List.mem_map, ih _ _ hx,
        List.sublist_cons_iff]
      constructor
      · intro h
        rcases h with ⟨hs,hp⟩ | ⟨t,ht,he⟩
        · exact ⟨Or.inl hs,hp⟩
        · have hh := (ih _ _ hy).mp ht
          subst s
          exact ⟨Or.inr ⟨t,rfl,hh.1.trans List.filter_sublist⟩,
            List.pairwise_cons.mpr ⟨fun y hy => (List.mem_filter.mp (hh.1.subset hy)).2,hh.2⟩⟩
      · intro h
        rcases h.1 with hsub | ⟨t,he,ht⟩
        · exact Or.inl ⟨hsub,h.2⟩
        · subst s
          have hp := List.pairwise_cons.mp h.2
          have htf : t.Sublist (xs.filter (adj x)) := by
            have hh := ht.filter (adj x)
            rwa [List.filter_eq_self.mpr hp.1] at hh
          exact Or.inr ⟨t,(ih _ _ hy).mpr ⟨htf,hp.2⟩,rfl⟩

-- The output lists are distinct on a vertex list without repetitions.
theorem nodup_map_cons (x : Nat) (ls : List (List Nat)) (h : ls.Nodup) :
    (ls.map (x::·)).Nodup := by
  induction ls with
  | nil => simp
  | cons a as ih =>
    have h' := List.nodup_cons.mp h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih h'.2⟩
    intro hm
    rcases List.mem_map.mp hm with ⟨b,hb,he⟩
    have he' : b = a := (List.cons.inj he).2
    exact h'.1 (he' ▸ hb)

theorem nodup_cliques (adj : Nat → Nat → Bool) (f : Nat) (vs : List Nat)
    (hf : vs.length ≤ f) (hn : vs.Nodup) : (cliques adj f vs).Nodup := by
  induction f generalizing vs with
  | zero => simp [cliques]
  | succ f ih =>
    cases vs with
    | nil => simp [cliques]
    | cons x xs =>
      have hx : xs.length ≤ f := by simp at hf; omega
      have hy : (xs.filter (adj x)).length ≤ f := Nat.le_trans (List.length_filter_le _ _) hx
      have hh := List.nodup_cons.mp hn
      simp only [cliques, List.nodup_append]
      refine ⟨ih _ hx hh.2, nodup_map_cons _ _ (ih _ hy (hh.2.filter _)), ?_⟩
      intro a ha b hb he
      rcases List.mem_map.mp hb with ⟨t,ht,het⟩
      have hh' := (mem_cliques adj f xs a hx).mp ha
      have hm : x ∈ a := by rw [he,←het]; simp
      exact hh.1 (hh'.1.subset hm)

-- The actual graph witnesses. Labels encode parts of multipartite components.
def part (sizes : List Nat) (v : Nat) : Nat :=
  match sizes with
  | [] => 0
  | a::as => if v < a then 0 else 1 + part as (v-a)

def edgeM2 (u v : Nat) : Bool :=
  if u < 14 && v < 14 then
    (part [2,2,3,3,4] u != part [2,2,3,3,4] v) &&
      !((u==4 && v==10)||(u==10 && v==4))
  else if 14 ≤ u && u < 32 && 14 ≤ v && v < 32 then
    let a := min u v; let b := max u v
    (a < 23 && 23 ≤ b) && !(a==14 && b<29)
  else false

def forbiddenM3 : List (Nat × Nat) := [(11,17),(0,2),(4,16),(1,6)]

def edgeM3 (u v : Nat) : Bool :=
  if u < 18 && v < 18 then
    (part [2,2,3,3,4,4] u != part [2,2,3,3,4,4] v) &&
      !forbiddenM3.contains (min u v,max u v)
  else if 18 ≤ u && u < 23 && 18 ≤ v && v < 23 then
    part [1,2,2] (u-18) != part [1,2,2] (v-18)
  else if 23 ≤ u && u < 39 && 23 ≤ v && v < 39 then
    (u<31) != (v<31)
  else false

def coefficients (adj : Nat → Nat → Bool) (n k : Nat) : List Nat :=
  let ls := cliques adj n (List.range n)
  (List.range (k+1)).map (fun i => (ls.filter (fun s => s.length==i)).length)

def maxSize (adj : Nat → Nat → Bool) (n : Nat) : Nat :=
  ((cliques adj n (List.range n)).map List.length).foldl max 0

def mulOne (c : List Int) : List Int := (c++[0]).zipWith (·+·) (0::c)

theorem m2_counts : coefficients edgeM2 79 5 = [1,79,151,201,260,132] := by decide
theorem m2_alpha : maxSize edgeM2 79 = 5 := by decide
theorem m2_poly : mulOne (mulOne [1,77,-4,132]) = [1,79,151,201,260,132] := by decide
theorem m3_counts : coefficients edgeM3 70 6 = [1,70,201,472,895,834,279] := by decide
theorem m3_alpha : maxSize edgeM3 70 = 6 := by decide
theorem m3_poly : mulOne (mulOne (mulOne [1,67,-3,279])) = [1,70,201,472,895,834,279] := by decide

#print axioms mem_cliques
#print axioms nodup_cliques
#print axioms m2_counts
#print axioms m2_alpha
#print axioms m2_poly
#print axioms m3_counts
#print axioms m3_alpha
#print axioms m3_poly
end CubicWitness22
