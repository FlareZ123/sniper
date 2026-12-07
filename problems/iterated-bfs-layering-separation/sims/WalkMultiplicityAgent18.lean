import Std
namespace WalkMultiplicityAgent18
variable {V : Type}
def AdjList (adj : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => adj x y ∧ AdjList adj (y :: xs)
def NB : List V → Prop
  | [] => True
  | [_] => True
  | [_, _] => True
  | x :: y :: z :: xs => x ≠ z ∧ NB (y :: z :: xs)
def revExtended (x : V) (z : V → V) (tail : V → List V) (y : V) : List V :=
  x :: y :: z y :: tail y
theorem revExtended_injective (x : V) (z : V → V) (tail : V → List V)
    {u v : V} (h : revExtended x z tail u = revExtended x z tail v) : u = v := by
  exact (List.cons.inj (List.cons.inj h).2).1
private theorem nodup_map_inj {A B : Type} (f : A → B)
    (inj : ∀ {x y}, f x = f y → x = y) (l : List A) (hn : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hn.2⟩
    intro h
    obtain ⟨b, hb, he⟩ := List.mem_map.mp h
    exact hn.1 ((inj he) ▸ hb)
theorem horizontal_walk (adj : V → V → Prop) (dist : V → Nat)
    (x y z p : V) (tail : List V) (r : Nat)
    (he : adj x y) (hd : dist x = dist y)
    (hp : dist z + 1 = dist y)
    (ha : AdjList adj (y :: z :: tail))
    (hn : NB (y :: z :: tail))
    (hl : (y :: z :: tail).length = r)
    (hend : (y :: z :: tail).getLast? = some p) :
    AdjList adj (x :: y :: z :: tail) ∧ NB (x :: y :: z :: tail) ∧
      (x :: y :: z :: tail).length = r + 1 ∧
      (x :: y :: z :: tail).getLast? = some p := by
  refine ⟨⟨he, ha⟩, ⟨?_, hn⟩, ?_, ?_⟩
  · intro h
    subst z
    omega
  · simp only [List.length_cons] at hl ⊢
    omega
  · simpa only [List.getLast?_cons_cons] using hend
theorem horizontal_bound (adj : V → V → Prop) (dist : V → Nat)
    (x p : V) (r μ : Nat) (ys : List V) (z : V → V) (tail : V → List V)
    (walks : List (List V)) (hys : ys.Nodup) (hμ : walks.length ≤ μ)
    (hgeo : ∀ y, y ∈ ys →
      adj x y ∧ dist x = dist y ∧ dist (z y) + 1 = dist y ∧
      AdjList adj (y :: z y :: tail y) ∧ NB (y :: z y :: tail y) ∧
      (y :: z y :: tail y).length = r ∧
      (y :: z y :: tail y).getLast? = some p)
    (cover : ∀ w : List V, w.head? = some x → w.getLast? = some p →
      w.length = r + 1 → AdjList adj w → NB w → w ∈ walks) :
    ys.length ≤ μ := by
  let f := revExtended x z tail
  have hn : (ys.map f).Nodup := nodup_map_inj f (revExtended_injective x z tail) ys hys
  have hs : ys.map f ⊆ walks := by
    intro w hw
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hw
    obtain ⟨he, hd, hp, ha, hn', hl, hend⟩ := hgeo y hy
    obtain ⟨ha', hn'', hl', hend'⟩ := horizontal_walk adj dist x y (z y) p (tail y) r he hd hp ha hn' hl hend
    exact cover (f y) rfl hend' hl' ha' hn''
  have hlen := hn.length_le_of_subset hs
  rw [List.length_map] at hlen
  omega
theorem two_predecessors_outside (r duz dvz dup dvq dvp duq : Nat)
    (hu : duz = r) (hv : dvz = r)
    (hp : dup + 1 = duz) (hq : dvq + 1 = dvz) :
    min duz dvz = r ∧ min dup dvp < r ∧ min duq dvq < r := by
  omega
#print axioms revExtended_injective
#print axioms horizontal_walk
#print axioms horizontal_bound
#print axioms two_predecessors_outside
end WalkMultiplicityAgent18
