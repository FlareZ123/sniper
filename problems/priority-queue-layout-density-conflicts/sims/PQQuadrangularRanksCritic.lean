import Std

namespace PQQuadrangularRanksCritic

abbrev Point := Fin 4 → Nat
abbrev Rank := Fin 3

def rankSign (r : Rank) (k : Fin 4) : Bool :=
  if r.val = 0 then true else
  if r.val = 1 then k.val < 2 else
  k.val % 2 = 0

def sign (r : Rank) (o : Bool) (k : Fin 4) : Bool :=
  if o then rankSign r k else !rankSign r k

def signedLex (r : Rank) (o : Bool) (x y : Point) : Prop :=
  ∃ k : Fin 4, (∀ j : Fin 4, j < k → x j = y j) ∧
    (if sign r o k then x k < y k else y k < x k)

theorem common_first_difference (a b : Rank) (oa ob : Bool) (x y : Point)
    (ha : signedLex a oa x y) (hb : signedLex b ob x y) :
    ∃ k : Fin 4, x k ≠ y k ∧ sign a oa k = sign b ob k := by
  obtain ⟨i,hi,hx⟩ := ha
  obtain ⟨j,hj,hy⟩ := hb
  have ni : x i ≠ y i := by
    intro h; rw [h] at hx
    split at hx <;> omega
  have nj : x j ≠ y j := by
    intro h; rw [h] at hy
    split at hy <;> omega
  have he : i = j := by
    have hh : i < j ∨ i = j ∨ j < i := by omega
    rcases hh with h | h | h
    · exact False.elim (ni (hj i h))
    · exact h
    · exact False.elim (nj (hi j h))
  subst j
  refine ⟨i,ni,?_⟩
  cases h1 : sign a oa i <;> cases h2 : sign b ob i <;> simp [h1,h2] at hx hy ⊢ <;> omega

theorem common_three (oa ob oc : Bool) (x y : Point)
    (ha : signedLex 0 oa x y) (hb : signedLex 1 ob x y) (hc : signedLex 2 oc x y) :
    ∃ k : Fin 4, x k ≠ y k ∧ sign 0 oa k = sign 1 ob k ∧ sign 0 oa k = sign 2 oc k := by
  obtain ⟨i,hi,hx⟩ := ha
  obtain ⟨j,hj,hy⟩ := hb
  obtain ⟨k,hk,hz⟩ := hc
  have ni : x i ≠ y i := by intro h; rw [h] at hx; split at hx <;> omega
  have nj : x j ≠ y j := by intro h; rw [h] at hy; split at hy <;> omega
  have nk : x k ≠ y k := by intro h; rw [h] at hz; split at hz <;> omega
  have eij : i = j := by
    have hh : i < j ∨ i = j ∨ j < i := by omega
    rcases hh with h|h|h
    · exact False.elim (ni (hj i h))
    · exact h
    · exact False.elim (nj (hi j h))
  have eik : i = k := by
    have hh : i < k ∨ i = k ∨ k < i := by omega
    rcases hh with h|h|h
    · exact False.elim (ni (hk i h))
    · exact h
    · exact False.elim (nk (hi k h))
  subst j; subst k
  refine ⟨i,ni,?_⟩
  cases h1 : sign 0 oa i <;> cases h2 : sign 1 ob i <;> cases h3 : sign 2 oc i <;>
    simp [h1,h2,h3] at hx hy hz ⊢ <;> omega

-- All orientations of any two distinct signed ranks allow just two coordinates.
theorem pair_eligible : ∀ a b : Rank, a ≠ b → ∀ oa ob : Bool,
    ∃ i j : Fin 4, i ≠ j ∧ ∀ k : Fin 4, sign a oa k = sign b ob k → k = i ∨ k = j := by
  decide

-- All orientations of the three ranks allow just one coordinate.
theorem triple_eligible : ∀ oa ob oc : Bool,
    ∃ i : Fin 4, ∀ k : Fin 4, sign 0 oa k = sign 1 ob k → sign 0 oa k = sign 2 oc k → k = i := by
  decide

theorem pairwise_nodup_map {α β : Type} (f : α → β) (xs : List α) (R : α → α → Prop)
    (h : xs.Pairwise R) (hf : ∀ x y, R x y → f x ≠ f y) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.pairwise_cons] at h
    rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact (hf a b (h.1 b hb)) he.symm

theorem pairwise_bounded {α : Type} (R : α → α → Prop) (B : α → Prop) (xs : List α)
    (h : xs.Pairwise R) (hb : ∀ x ∈ xs, B x) :
    xs.Pairwise (fun x y => R x y ∧ B x ∧ B y) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.pairwise_cons] at h ⊢
    refine ⟨?_,ih h.2 (fun x hx => hb x (List.mem_cons_of_mem _ hx))⟩
    intro b hb'
    exact ⟨h.1 b hb',hb a (List.mem_cons_self ..),hb b (List.mem_cons_of_mem _ hb')⟩

theorem pair_code_injective (L a b c d : Nat) (hb : b < L) (hd : d < L)
    (h : a*L+b = c*L+d) : a=c ∧ b=d := by
  have hac : a = c := by
    by_cases hn : a = c
    · exact hn
    · exfalso
      have hor : a<c ∨ c<a := by omega
      rcases hor with hh|hh
      · have hm := Nat.mul_le_mul_right L (show a+1 ≤ c by omega)
        rw [Nat.add_mul,Nat.one_mul] at hm
        omega
      · have hm := Nat.mul_le_mul_right L (show c+1 ≤ a by omega)
        rw [Nat.add_mul,Nat.one_mul] at hm
        omega
  subst c
  exact ⟨rfl,by omega⟩

theorem pair_capacity (L : Nat) (a b : Rank) (hne : a ≠ b) (oa ob : Bool)
    (xs : List Point) (h : xs.Pairwise (fun x y => signedLex a oa x y ∧ signedLex b ob x y))
    (bound : ∀ x ∈ xs, ∀ k, x k < L) : xs.length ≤ L*L := by
  obtain ⟨i,j,_,elig⟩ := pair_eligible a b hne oa ob
  let f : Point → Nat := fun x => x i * L + x j
  have hh := pairwise_bounded _ (fun x : Point => ∀ k, x k < L) xs h bound
  have hd : (xs.map f).Nodup := by
    apply pairwise_nodup_map f xs _ hh
    intro x y hr he
    obtain ⟨k,hk,hs⟩ := common_first_difference a b oa ob x y hr.1.1 hr.1.2
    obtain ⟨hi,hj⟩ := pair_code_injective L (x i) (x j) (y i) (y j) (hr.2.1 j) (hr.2.2 j) he
    rcases elig k hs with rfl|rfl
    · exact hk hi
    · exact hk hj
  have hsub : xs.map f ⊆ List.range (L*L) := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    rw [List.mem_range]
    have hi := bound x hx i
    have hj := bound x hx j
    have hm := Nat.mul_le_mul_right L (show x i+1 ≤ L by omega)
    rw [Nat.add_mul,Nat.one_mul] at hm
    dsimp [f]
    omega
  simpa using hd.length_le_of_subset hsub

theorem triple_capacity (L : Nat) (oa ob oc : Bool) (xs : List Point)
    (h : xs.Pairwise (fun x y => signedLex 0 oa x y ∧ signedLex 1 ob x y ∧ signedLex 2 oc x y))
    (bound : ∀ x ∈ xs, ∀ k, x k < L) : xs.length ≤ L := by
  obtain ⟨i,elig⟩ := triple_eligible oa ob oc
  let f : Point → Nat := fun x => x i
  have hd : (xs.map f).Nodup := by
    apply pairwise_nodup_map f xs _ h
    intro x y hr he
    obtain ⟨k,hk,h1,h2⟩ := common_three oa ob oc x y hr.1 hr.2.1 hr.2.2
    rw [elig k h1 h2] at hk
    exact hk he
  have hsub : xs.map f ⊆ List.range L := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    exact List.mem_range.mpr (bound x hx i)
  simpa using hd.length_le_of_subset hsub

#print axioms pair_capacity
#print axioms triple_capacity

end PQQuadrangularRanksCritic
