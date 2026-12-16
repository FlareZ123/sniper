import Std

namespace CliqueComplement

/-- The selected side of a complementary pair. `anchor` records membership of one fixed index. -/
def wins (a b s t : Nat) (anchor : Bool) : Prop :=
  a > b ∨ (a = b ∧ (s > t ∨ (s = t ∧ anchor = true)))

theorem wins_complement (a b s t : Nat) (anchor : Bool) :
    wins a b s t anchor ↔ ¬ wins b a t s (!anchor) := by
  cases anchor <;> simp [wins] <;> omega

theorem wins_weight {a b s t : Nat} {anchor : Bool}
    (h : wins a b s t anchor) : b ≤ a := by
  unfold wins at h
  omega

theorem wins_size_if_equal {a b s t : Nat} {anchor : Bool}
    (h : wins a b s t anchor) (he : a = b) : t ≤ s := by
  unfold wins at h
  omega

/-- Abstract disjoint-side obstruction. A and B have disjoint support, C is the remainder.
    `s,t,u` are their sizes. Both sides cannot win unless the final anchor contradiction fails. -/
theorem disjoint_cannot_both_win (a b c s t u : Nat) (x y : Bool)
    (_ha : 0 < a) (_hb : 0 < b) (hc : 0 < c)
    (hanchor : ¬ (x = true ∧ y = true))
    (hA : wins a (b*c) s (t+u) x)
    (hB : wins b (a*c) t (s+u) y) : False := by
  have h1 := wins_weight hA
  have h2 := wins_weight hB
  have h3 : b ≤ b*c := by
    calc b = b*1 := by simp
         _ ≤ b*c := Nat.mul_le_mul_left b (by omega)
  have h4 : a ≤ a*c := by
    calc a = a*1 := by simp
         _ ≤ a*c := Nat.mul_le_mul_left a (by omega)
  have hab : a = b := by omega
  have heA : a = b*c := by omega
  have heB : b = a*c := by omega
  have h5 := wins_size_if_equal hA heA
  have h6 := wins_size_if_equal hB heB
  have hu : u = 0 := by omega
  have hst : s = t := by omega
  have hx : x = true := by simpa [wins, ← heA, hu, hst] using hA
  have hy : y = true := by simpa [wins, ← heB, hu, hst] using hB
  exact hanchor ⟨hx,hy⟩

/-- A mask contains one entry per coordinate, with its positive multiplicative factor. -/
def wt (l : List (Nat × Bool)) : Nat :=
  match l with
  | [] => 1
  | (a,b)::r => (if b then a else 1) * wt r

def sz (l : List (Nat × Bool)) : Nat :=
  match l with
  | [] => 0
  | (_,b)::r => (if b then 1 else 0) + sz r

def flip (l : List (Nat × Bool)) : List (Nat × Bool) :=
  l.map (fun (a,b) => (a,!b))

theorem flip_flip (l : List (Nat × Bool)) : flip (flip l) = l := by
  induction l with
  | nil => rfl
  | cons p r ih =>
    rcases p with ⟨a,b⟩
    cases b <;> simp [flip, List.map_map, Function.comp_def] at * <;> assumption

def maskA (l : List (Nat × Bool × Bool)) : List (Nat × Bool) :=
  l.map (fun (a,x,_) => (a,x))
def maskB (l : List (Nat × Bool × Bool)) : List (Nat × Bool) :=
  l.map (fun (a,_,y) => (a,y))
def maskC (l : List (Nat × Bool × Bool)) : List (Nat × Bool) :=
  l.map (fun (a,x,y) => (a,!(x || y)))

def disjoint (l : List (Nat × Bool × Bool)) : Prop :=
  ∀ p ∈ l, ¬ (p.2.1 = true ∧ p.2.2 = true)

def positive (l : List (Nat × Bool × Bool)) : Prop :=
  ∀ p ∈ l, 0 < p.1

theorem partition_weights (l : List (Nat × Bool × Bool)) (h : disjoint l) :
    wt (flip (maskA l)) = wt (maskB l) * wt (maskC l) ∧
    wt (flip (maskB l)) = wt (maskA l) * wt (maskC l) := by
  induction l with
  | nil => simp [wt, flip, maskA, maskB, maskC]
  | cons p r ih =>
    rcases p with ⟨a,x,y⟩
    have hp : ¬ (x = true ∧ y = true) := h (a,x,y) (by simp)
    have hr : disjoint r := by
      intro p hp
      exact h p (by simp [hp])
    rcases ih hr with ⟨h1,h2⟩
    cases x <;> cases y <;>
      simp [maskA,maskB,maskC,flip,wt] at hp ⊢ <;>
      simp_all [maskA,maskB,maskC,flip,Nat.mul_assoc,Nat.mul_left_comm]

theorem partition_sizes (l : List (Nat × Bool × Bool)) (h : disjoint l) :
    sz (flip (maskA l)) = sz (maskB l) + sz (maskC l) ∧
    sz (flip (maskB l)) = sz (maskA l) + sz (maskC l) := by
  induction l with
  | nil => simp [sz, flip, maskA, maskB, maskC]
  | cons p r ih =>
    rcases p with ⟨a,x,y⟩
    have hp : ¬ (x = true ∧ y = true) := h (a,x,y) (by simp)
    have hr : disjoint r := by
      intro p hp
      exact h p (by simp [hp])
    rcases ih hr with ⟨h1,h2⟩
    cases x <;> cases y <;> simp [maskA,maskB,maskC,flip,sz] at hp ⊢ <;>
      simp_all [maskA,maskB,maskC,flip] <;> omega

theorem wt_positive (l : List (Nat × Bool)) (h : ∀ p ∈ l, 0 < p.1) : 0 < wt l := by
  induction l with
  | nil => simp [wt]
  | cons p r ih =>
    rcases p with ⟨a,b⟩
    have ha : 0 < a := h (a,b) (by simp)
    have hr : ∀ p ∈ r, 0 < p.1 := by
      intro p hp
      exact h p (by simp [hp])
    cases b with
    | false => simpa [wt] using ih hr
    | true => simpa [wt] using Nat.mul_pos ha (ih hr)

theorem all_masks_positive (l : List (Nat × Bool × Bool)) (h : positive l) :
    0 < wt (maskA l) ∧ 0 < wt (maskB l) ∧ 0 < wt (maskC l) := by
  refine ⟨wt_positive _ ?_,wt_positive _ ?_,wt_positive _ ?_⟩
  all_goals
    intro p hp
    simp only [maskA,maskB,maskC,List.mem_map] at hp
    obtain ⟨z,hz,hp⟩ := hp
    subst p
    exact h z hz

def selected (m : List (Nat × Bool)) (anchor : Bool) : Prop :=
  wins (wt m) (wt (flip m)) (sz m) (sz (flip m)) anchor

theorem selected_complement (m : List (Nat × Bool)) (anchor : Bool) :
    selected m anchor ↔ ¬ selected (flip m) (!anchor) := by
  unfold selected
  rw [flip_flip]
  exact wins_complement _ _ _ _ _

/-- Main kernel-checked combinatorial lemma for arbitrary finite positive factors.
    The anchor is one chosen coordinate of the common list. -/
theorem selected_intersect (l : List (Nat × Bool × Bool)) (hpos : positive l)
    (p : Nat × Bool × Bool) (hp : p ∈ l)
    (hA : selected (maskA l) p.2.1) (hB : selected (maskB l) p.2.2) : ¬ disjoint l := by
  intro hd
  have hanchor := hd p hp
  obtain ⟨h1,h2⟩ := partition_weights l hd
  obtain ⟨h3,h4⟩ := partition_sizes l hd
  obtain ⟨ha,hb,hc⟩ := all_masks_positive l hpos
  unfold selected at hA hB
  rw [h1,h3] at hA
  rw [h2,h4] at hB
  exact disjoint_cannot_both_win _ _ _ _ _ _ _ _ ha hb hc hanchor hA hB

theorem selected_has_max_weight (m : List (Nat × Bool)) (anchor : Bool)
    (h : selected m anchor) : wt m = max (wt m) (wt (flip m)) := by
  exact (Nat.max_eq_left (wins_weight h)).symm

#print axioms wins_complement
#print axioms disjoint_cannot_both_win
#print axioms partition_weights
#print axioms partition_sizes
#print axioms all_masks_positive
#print axioms selected_complement
#print axioms selected_intersect
#print axioms selected_has_max_weight
end CliqueComplement
