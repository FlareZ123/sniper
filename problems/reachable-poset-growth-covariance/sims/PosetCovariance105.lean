import Std
open Lean.Grind
open Std
namespace PosetCovariance105
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

abbrev Rel := Nat → Nat → Bool
abbrev Weight (R : Type) := Rel → List Nat → R

def Valid (r : Rel) (xs : List Nat) : Prop :=
  xs.Nodup ∧ (∀ x ∈ xs, r x x = false) ∧
  (∀ x ∈ xs, ∀ y ∈ xs, ∀ z ∈ xs, r x y = true → r y z = true → r x z = true)

def Preserves (r s : Rel) (xs : List Nat) (f : Nat → Nat) : Prop :=
  (∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) ∧
  (∀ x ∈ xs, ∀ y ∈ xs, r x y = s (f x) (f y))

-- A weight on finite-poset isotypes, represented by any concrete list
-- and a Boolean strict order. The isotype condition is a hypothesis.
-- Outside valid representations the weight may be any nonnegative value.
def IsoWeight {R : Type} (a : Weight R) : Prop :=
  ∀ r s xs ys f, Preserves r s xs f → (xs.map f).Perm ys → a r xs = a s ys

def Antichain : Rel := fun _ _ => false

def Ideal (r : Rel) (ambient sub : List Nat) : Prop :=
  ∀ x ∈ ambient, ∀ y ∈ sub, r x y = true → x ∈ sub

-- Exactly the sum over all actual subsets, represented by sublists of
-- a nodup carrier. A repeated list is not used as a poset carrier.
def subsetSum {R : Type} [Add R] (f : List Nat → R) : List Nat → R
  | [] => f []
  | x::xs => subsetSum f xs + subsetSum (fun ys => f (x::ys)) xs

section Ring
variable {R : Type} [CommRing R]

theorem subsetSum_congr (f g : List Nat → R) (xs : List Nat)
    (h : ∀ ys, ys ⊆ xs → f ys = g ys) : subsetSum f xs = subsetSum g xs := by
  induction xs generalizing f g with
  | nil => exact h [] (by simp)
  | cons x xs ih =>
    simp only [subsetSum]
    rw [ih f g (by intro ys hy; apply h ys; intro y hm; exact List.mem_cons_of_mem x (hy hm))]
    congr 1
    apply ih
    intro ys hy
    apply h
    intro y hm
    rcases List.mem_cons.mp hm with he | hm
    · subst y; simp
    · exact List.mem_cons_of_mem x (hy hm)

theorem subsetSum_map (f : List Nat → R) (g : Nat → Nat) (xs : List Nat) :
    subsetSum f (xs.map g)=subsetSum (fun ys => f (ys.map g)) xs := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, subsetSum, ih]

theorem subsetSum_perm (f : List Nat → R) (xs ys : List Nat) (h : xs.Perm ys)
    (hf : ∀ a b, a.Perm b → f a = f b) : subsetSum f xs = subsetSum f ys := by
  induction h generalizing f with
  | nil => rfl
  | cons x h ih =>
    simp only [subsetSum]
    rw [ih f hf]
    congr 1
    apply ih
    intro a b hab
    exact hf _ _ (hab.cons x)
  | swap x y l =>
    simp only [subsetSum]
    have he : subsetSum (fun zs => f (y::x::zs)) l = subsetSum (fun zs => f (x::y::zs)) l := by
      apply subsetSum_congr
      intro zs _
      exact hf _ _ (List.Perm.swap x y zs)
    grind
  | trans h1 h2 ih1 ih2 => exact (ih1 f hf).trans (ih2 f hf)

noncomputable def idealWeight (a : Weight R) (r : Rel) (xs ys : List Nat) : R := by
  classical
  exact if Ideal r xs ys then a r ys else 0

noncomputable def Z (a : Weight R) (r : Rel) (xs : List Nat) : R :=
  subsetSum (idealWeight a r xs) xs

theorem ideal_perm (r : Rel) (xs xs' ys ys' : List Nat)
    (h1 : xs.Perm xs') (h2 : ys.Perm ys') : Ideal r xs ys ↔ Ideal r xs' ys' := by
  unfold Ideal
  constructor <;> intro h x hx y hy hr
  · exact h2.mem_iff.mp (h x (h1.mem_iff.mpr hx) y (h2.mem_iff.mpr hy) hr)
  · exact h2.mem_iff.mpr (h x (h1.mem_iff.mp hx) y (h2.mem_iff.mp hy) hr)

theorem weight_perm (a : Weight R) (ha : IsoWeight a) (r : Rel) (xs ys : List Nat)
    (h : xs.Perm ys) : a r xs = a r ys := by
  apply ha r r xs ys id
  · constructor <;> simp
  · simpa using h

theorem weight_same_rel (a : Weight R) (ha : IsoWeight a) (r s : Rel) (xs : List Nat)
    (h : ∀ x ∈ xs, ∀ y ∈ xs, r x y = s x y) : a r xs = a s xs := by
  apply ha r s xs xs id
  · constructor
    · simp
    · exact h
  · simp

theorem Z_perm (a : Weight R) (ha : IsoWeight a) (r : Rel) (xs ys : List Nat)
    (h : xs.Perm ys) : Z a r xs = Z a r ys := by
  unfold Z
  calc
    subsetSum (idealWeight a r xs) xs = subsetSum (idealWeight a r xs) ys := by
      apply subsetSum_perm _ _ _ h
      intro u v huv
      unfold idealWeight
      rw [propext (ideal_perm r xs xs u v (List.Perm.refl xs) huv), weight_perm a ha r u v huv]
    _ = subsetSum (idealWeight a r ys) ys := by
      apply subsetSum_congr
      intro u hu
      unfold idealWeight
      rw [propext (ideal_perm r xs ys u u h (List.Perm.refl u))]

theorem Z_same_rel (a : Weight R) (ha : IsoWeight a) (r s : Rel) (xs : List Nat)
    (h : ∀ x ∈ xs, ∀ y ∈ xs, r x y = s x y) : Z a r xs = Z a s xs := by
  unfold Z
  apply subsetSum_congr
  intro ys hy
  have hi : Ideal r xs ys ↔ Ideal s xs ys := by
    unfold Ideal
    constructor <;> intro hh x hx y hyy hr
    · exact hh x hx y hyy ((h x hx y (hy hyy)).trans hr)
    · exact hh x hx y hyy ((h x hx y (hy hyy)).symm.trans hr)
  unfold idealWeight
  rw [propext hi, weight_same_rel a ha r s ys (by intro x hx y hyy; exact h x (hy hx) y (hy hyy))]

theorem ideal_map (r s : Rel) (xs ys : List Nat) (f : Nat → Nat)
    (h : Preserves r s xs f) (hy : ys ⊆ xs) :
    Ideal r xs ys ↔ Ideal s (xs.map f) (ys.map f) := by
  unfold Ideal
  constructor
  · intro hi x hx y hyy hr
    obtain ⟨x',hx',rfl⟩ := List.mem_map.mp hx
    obtain ⟨y',hy',rfl⟩ := List.mem_map.mp hyy
    exact List.mem_map.mpr ⟨x',hi x' hx' y' hy' ((h.2 x' hx' y' (hy hy')).trans hr),rfl⟩
  · intro hi x hx y hyy hr
    have hm := hi (f x) (List.mem_map.mpr ⟨x,hx,rfl⟩) (f y)
      (List.mem_map.mpr ⟨y,hyy,rfl⟩) ((h.2 x hx y (hy hyy)).symm.trans hr)
    obtain ⟨z,hz,he⟩ := List.mem_map.mp hm
    have he' := h.1 z (hy hz) x hx he
    simpa [he'] using hz

theorem Z_map (a : Weight R) (ha : IsoWeight a) (r s : Rel) (xs : List Nat) (f : Nat → Nat)
    (h : Preserves r s xs f) : Z a r xs = Z a s (xs.map f) := by
  unfold Z
  rw [subsetSum_map]
  apply subsetSum_congr
  intro ys hy
  have hh : Preserves r s ys f := ⟨fun x hx y hyy => h.1 x (hy hx) y (hy hyy),
    fun x hx y hyy => h.2 x (hy hx) y (hy hyy)⟩
  unfold idealWeight
  rw [propext (ideal_map r s xs ys f h hy), ha r s ys (ys.map f) f hh (List.Perm.refl _)]

end Ring

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

theorem subsetSum_nonneg (f : List Nat → R) (xs : List Nat)
    (h : ∀ ys, ys ⊆ xs → 0≤f ys) : 0≤subsetSum f xs := by
  induction xs generalizing f with
  | nil => exact h [] (by simp)
  | cons x xs ih =>
    have h1 := ih f (by intro ys hy; apply h ys; intro y hm; exact List.mem_cons_of_mem x (hy hm))
    have h2 := ih (fun ys => f (x::ys)) (by
      intro ys hy; apply h; intro y hm
      rcases List.mem_cons.mp hm with he | hm
      · subst y; simp
      · exact List.mem_cons_of_mem x (hy hm))
    simp only [subsetSum]
    grind

theorem subsetSum_ge_empty (f : List Nat → R) (xs : List Nat)
    (h : ∀ ys, ys ⊆ xs → 0≤f ys) : f []≤subsetSum f xs := by
  induction xs generalizing f with
  | nil => simp [subsetSum]
  | cons x xs ih =>
    have h1 := ih f (by intro ys hy; apply h ys; intro y hm; exact List.mem_cons_of_mem x (hy hm))
    have h2 := subsetSum_nonneg (fun ys => f (x::ys)) xs (by
      intro ys hy; apply h; intro y hm
      rcases List.mem_cons.mp hm with he | hm
      · subst y; simp
      · exact List.mem_cons_of_mem x (hy hm))
    simp only [subsetSum]
    grind

theorem Z_pos (a : Weight R) (r : Rel) (xs : List Nat)
    (ha : ∀ r xs, 0≤a r xs) (h0 : ∀ r, a r []=1) : 0<Z a r xs := by
  have hn : ∀ ys, ys ⊆ xs → 0≤idealWeight a r xs ys := by
    intro ys hy; unfold idealWeight; split <;> grind
  have hb := subsetSum_ge_empty (idealWeight a r xs) xs hn
  have he : idealWeight a r xs []=1 := by
    unfold idealWeight; have hI : Ideal r xs [] := by simp [Ideal]
    rw [ite_eq_left hI,h0]
  unfold Z; grind
end Ordered

section Structure

theorem valid_perm (r : Rel) (xs ys : List Nat) (h : xs.Perm ys) (hv : Valid r xs) : Valid r ys := by
  refine ⟨h.nodup hv.1, ?_, ?_⟩
  · intro x hx; exact hv.2.1 x (h.mem_iff.mpr hx)
  · intro x hx y hy z hz; exact hv.2.2 x (h.mem_iff.mpr hx) y (h.mem_iff.mpr hy) z (h.mem_iff.mpr hz)

theorem valid_sublist (r : Rel) (xs ys : List Nat) (h : ys.Sublist xs) (hv : Valid r xs) : Valid r ys := by
  refine ⟨h.nodup hv.1, ?_, ?_⟩
  · intro x hx; exact hv.2.1 x (h.subset hx)
  · intro x hx y hy z hz; exact hv.2.2 x (h.subset hx) y (h.subset hy) z (h.subset hz)

theorem valid_tail (r : Rel) (x : Nat) (xs : List Nat) (hv : Valid r (x::xs)) : Valid r xs :=
  valid_sublist r (x::xs) xs (List.Sublist.cons x (List.Sublist.refl xs)) hv

-- A reverse chronological linear extension: no later-born vertex is a
-- predecessor of an earlier-born vertex. Valid supplies distinctness.
def History (r : Rel) (xs : List Nat) : Prop := xs.Pairwise (fun x y => r x y = false)

def past (r : Rel) (xs : List Nat) (x : Nat) : List Nat := xs.filter (fun y => r y x)

theorem past_cons_self (r : Rel) (x : Nat) (xs : List Nat) (h : r x x = false) :
    past r (x::xs) x = past r xs x := by simp [past,h]

theorem past_cons_old (r : Rel) (x y : Nat) (xs : List Nat) (h : r x y = false) :
    past r (x::xs) y = past r xs y := by simp [past,h]

theorem past_perm (r : Rel) (xs ys : List Nat) (x : Nat) (h : xs.Perm ys) :
    (past r xs x).Perm (past r ys x) := h.filter _

theorem past_subset (r : Rel) (xs : List Nat) (x : Nat) : past r xs x ⊆ xs := by intro y hy; exact (List.mem_filter.mp hy).1

theorem history_tail (r : Rel) (x : Nat) (xs : List Nat) (h : History r (x::xs)) : History r xs :=
  (List.pairwise_cons.mp h).2

theorem history_head (r : Rel) (x : Nat) (xs : List Nat) (h : History r (x::xs)) :
    ∀ y ∈ xs, r x y = false := (List.pairwise_cons.mp h).1

-- Any list of distinct natural labels is isomorphic to the antichain
-- on its rank many labels. Explicit relabeling by index.
theorem map_range_getD (xs : List Nat) :
    (List.range xs.length).map (fun i => xs[i]?.getD 0) = xs := by
  apply List.ext_getElem
  · simp
  · intro i hi hj
    rw [List.getElem_map, List.getElem_range]
    simp [List.getElem?_eq_getElem hj]

theorem antichain_preserves (xs : List Nat) (hn : xs.Nodup) :
    Preserves Antichain Antichain (List.range xs.length) (fun i => xs[i]?.getD 0) := by
  constructor
  · intro x hx y hy he
    have hx' := List.mem_range.mp hx
    have hy' := List.mem_range.mp hy
    change xs[x]?.getD 0 = xs[y]?.getD 0 at he
    simp only [List.getElem?_eq_getElem hx', List.getElem?_eq_getElem hy', Option.getD_some] at he
    exact hn.getElem_inj.mp he
  · simp [Antichain]

end Structure

section Product
variable {R : Type} [CommRing R]

def prodWith (f : Nat → R) : List Nat → R
  | [] => 1
  | x::xs => f x * prodWith f xs

theorem prodWith_congr (f g : Nat → R) (xs : List Nat) (h : ∀ x ∈ xs, f x = g x) :
    prodWith f xs = prodWith g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [prodWith]
    rw [h x (by simp), ih (by intro y hy; exact h y (by simp [hy]))]

theorem prodWith_perm (f : Nat → R) (xs ys : List Nat) (h : xs.Perm ys) :
    prodWith f xs = prodWith f ys := by
  induction h with
  | nil => rfl
  | cons x h ih => simp only [prodWith, ih]
  | swap x y l => simp only [prodWith]; grind
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

-- Product over the strict past of every vertex of the final poset.
-- N_cons below identifies it with the numerator of an actual history.
def N (a : Weight R) (r : Rel) (xs : List Nat) : R :=
  prodWith (fun x => a r (past r xs x)) xs

noncomputable def Den (a : Weight R) (r : Rel) : List Nat → R
  | [] => 1
  | _::xs => Z a r xs * Den a r xs

theorem N_perm (a : Weight R) (ha : IsoWeight a) (r : Rel) (xs ys : List Nat)
    (h : xs.Perm ys) : N a r xs = N a r ys := by
  unfold N
  rw [prodWith_perm _ xs ys h]
  apply prodWith_congr
  intro x hx
  exact weight_perm a ha r _ _ (past_perm r xs ys x h)

theorem N_cons (a : Weight R) (r : Rel) (x : Nat) (xs : List Nat)
    (hv : Valid r (x::xs)) (hh : History r (x::xs)) :
    N a r (x::xs)=a r (past r xs x)*N a r xs := by
  unfold N
  simp only [prodWith]
  rw [past_cons_self r x xs (hv.2.1 x (by simp))]
  congr 1
  apply prodWith_congr
  intro y hy
  rw [past_cons_old r x y xs (history_head r x xs hh y hy)]

theorem N_nil (a : Weight R) (r : Rel) : N a r []=1 := rfl

theorem N_same_rel (a : Weight R) (ha : IsoWeight a) (r s : Rel) (xs : List Nat)
    (h : ∀ x ∈ xs, ∀ y ∈ xs, r x y = s x y) : N a r xs = N a s xs := by
  unfold N
  apply prodWith_congr
  intro x hx
  have hp : past r xs x = past s xs x := by
    unfold past
    apply List.filter_congr
    intro y hy
    exact h y hy x hx
  rw [hp]
  apply weight_same_rel a ha
  intro y hy z hz
  exact h y (past_subset s xs x hy) z (past_subset s xs x hz)

theorem antichain_Z_rank (a : Weight R) (ha : IsoWeight a) (xs : List Nat) (hn : xs.Nodup) :
    Z a Antichain xs = Z a Antichain (List.range xs.length) := by
  have h := Z_map a ha Antichain Antichain (List.range xs.length) _ (antichain_preserves xs hn)
  rw [map_range_getD] at h
  exact h.symm

-- Denominator-cleared discrete general covariance. This equals equality
-- of actual history probabilities because Den>0, proved below.
def Covariant (a : Weight R) : Prop :=
  ∀ r xs ys, Valid r xs → History r xs → History r ys → xs.Perm ys →
    N a r xs * Den a r ys = N a r ys * Den a r xs

def Reachable (a : Weight R) [LT R] (r : Rel) (xs : List Nat) : Prop :=
  ∃ h : List Nat, h.Perm xs ∧ History r h ∧ 0<N a r h

noncomputable def Lambda (a : Weight R) (n : Nat) : R := Z a Antichain (List.range n)

def RankOnly (a : Weight R) [LT R] : Prop :=
  ∀ r xs, Valid r xs → Reachable a r xs → Z a r xs = Lambda a xs.length

noncomputable def rankDen (a : Weight R) : Nat → R
  | 0 => 1
  | n+1 => Lambda a n * rankDen a n
end Product

section Positive
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem prodWith_nonneg (f : Nat → R) (xs : List Nat) (h : ∀ x∈xs, 0≤f x) : 0≤prodWith f xs := by
  induction xs with
  | nil => simp [prodWith]; grind
  | cons x xs ih =>
    simp only [prodWith]
    exact OrderedRing.mul_nonneg (h x (by simp)) (ih (by intro y hy; exact h y (by simp [hy])))

theorem prodWith_pos (f : Nat → R) (xs : List Nat) (h : ∀ x∈xs, 0<f x) : 0<prodWith f xs := by
  induction xs with
  | nil => simp [prodWith]; grind
  | cons x xs ih =>
    simp only [prodWith]
    exact OrderedRing.mul_pos (h x (by simp)) (ih (by intro y hy; exact h y (by simp [hy])))

theorem mul_pos_factors (u v : R) (hu : 0≤u) (hv : 0≤v) (h : 0<u*v) : 0<u ∧ 0<v := by
  constructor
  · by_cases h' : u=0
    · grind
    · grind
  · by_cases h' : v=0
    · grind
    · grind

theorem prodWith_pos_iff (f : Nat → R) (xs : List Nat) (h : ∀ x∈xs, 0≤f x) :
    0<prodWith f xs ↔ ∀ x∈xs, 0<f x := by
  constructor
  · induction xs with
    | nil => simp
    | cons x xs ih =>
      intro hp
      have ht : ∀ y∈xs, 0≤f y := by intro y hy; exact h y (by simp [hy])
      have hp' := mul_pos_factors (f x) (prodWith f xs) (h x (by simp)) (prodWith_nonneg f xs ht) hp
      intro y hy
      rcases List.mem_cons.mp hy with he | hy
      · rw [he]; exact hp'.1
      · exact ih ht hp'.2 y hy
  · exact prodWith_pos f xs

theorem N_nonneg (a : Weight R) (r : Rel) (xs : List Nat) (ha : ∀ r xs, 0≤a r xs) : 0≤N a r xs :=
  prodWith_nonneg _ _ (by intro x hx; exact ha _ _)

theorem N_pos_iff (a : Weight R) (r : Rel) (xs : List Nat) (ha : ∀ r xs, 0≤a r xs) :
    0<N a r xs ↔ ∀ x∈xs, 0<a r (past r xs x) :=
  prodWith_pos_iff _ _ (by intro x hx; exact ha _ _)

theorem Den_pos (a : Weight R) (r : Rel) (xs : List Nat)
    (ha : ∀ r xs, 0≤a r xs) (h0 : ∀ r, a r []=1) : 0<Den a r xs := by
  induction xs with
  | nil => simp [Den]; grind
  | cons x xs ih => exact OrderedRing.mul_pos (Z_pos a r xs ha h0) ih

theorem rankDen_of_history (a : Weight R) (r : Rel) (xs : List Nat)
    (ha : ∀ r xs, 0≤a r xs) (hr : RankOnly a) (hv : Valid r xs) (hh : History r xs) (hp : 0<N a r xs) :
    Den a r xs = rankDen a xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [N_cons a r x xs hv hh] at hp
    have hp' := (mul_pos_factors _ _ (ha _ _) (N_nonneg a r xs ha) hp).2
    have hv' := valid_tail r x xs hv
    have hh' := history_tail r x xs hh
    have hz := hr r xs hv' ⟨xs,List.Perm.refl _,hh',hp'⟩
    simp only [Den,List.length_cons,rankDen,hz,ih hv' hh' hp']

theorem rankOnly_covariant (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs, 0≤a r xs)
    (hr : RankOnly a) : Covariant a := by
  intro r xs ys hv hx hy hperm
  have hn := N_perm a hi r xs ys hperm
  by_cases hp : 0<N a r xs
  · have hpy : 0<N a r ys := hn ▸ hp
    rw [rankDen_of_history a r xs ha hr hv hx hp,
      rankDen_of_history a r ys ha hr (valid_perm r xs ys hperm hv) hy hpy, hperm.length_eq, hn]
  · have hz : N a r xs=0 := by have := N_nonneg a r xs ha; grind
    rw [hz,←hn,hz]; grind
end Positive

section Isolation

def GlobIso (r : Rel) (pads : List Nat) : Prop :=
  ∀ p∈pads, ∀ z, r p z=false ∧ r z p=false

def cut (r : Rel) (y : Nat) : Rel := fun u v => if u=y ∨ v=y then false else r u v

def fresh : List Nat → Nat
  | [] => 0
  | x::xs => max (x+1) (fresh xs)

theorem lt_fresh (xs : List Nat) (x : Nat) (hx : x∈xs) : x < fresh xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with he | hm
    · subst y; simp [fresh]; omega
    · have h := ih hm; simp [fresh]; omega

theorem fresh_not_mem (xs : List Nat) : fresh xs ∉ xs := by
  intro h; have := lt_fresh xs _ h; omega

theorem cut_agrees (r : Rel) (xs : List Nat) (y : Nat) (hy : y∉xs) :
    ∀ x∈xs, ∀ z∈xs, r x z = cut r y x z := by
  intro x hx z hz
  have h1 : x≠y := by intro h; exact hy (h ▸ hx)
  have h2 : z≠y := by intro h; exact hy (h ▸ hz)
  simp [cut,h1,h2]

theorem cut_globIso (r : Rel) (pads : List Nat) (y : Nat) (h : GlobIso r pads) :
    GlobIso (cut r y) (y::pads) := by
  intro p hp z
  rcases List.mem_cons.mp hp with he | hm
  · subst p; simp [cut]
  · have hh := h p hm z; simp [cut,hh.1,hh.2]

theorem valid_same_rel (r s : Rel) (xs : List Nat) (hv : Valid r xs)
    (he : ∀ x∈xs, ∀ y∈xs, r x y=s x y) : Valid s xs := by
  refine ⟨hv.1,?_,?_⟩
  · intro x hx; exact (he x hx x hx).symm.trans (hv.2.1 x hx)
  · intro x hx y hy z hz hxy hyz
    exact (he x hx z hz).symm.trans (hv.2.2 x hx y hy z hz ((he x hx y hy).trans hxy) ((he y hy z hz).trans hyz))

theorem history_same_rel (r s : Rel) (xs : List Nat) (hh : History r xs)
    (he : ∀ x∈xs, ∀ y∈xs, r x y=s x y) : History s xs := by
  induction xs with
  | nil => simp [History]
  | cons x xs ih =>
    apply List.pairwise_cons.mpr
    refine ⟨?_,ih (history_tail r x xs hh) ?_⟩
    · intro y hy; exact (he x (by simp) y (by simp [hy])).symm.trans (history_head r x xs hh y hy)
    · intro y hy z hz; exact he y (by simp [hy]) z (by simp [hz])

theorem valid_cut_cons (r : Rel) (xs : List Nat) (y : Nat) (hy : y∉xs) (hv : Valid r xs) :
    Valid (cut r y) (y::xs) := by
  refine ⟨List.nodup_cons.mpr ⟨hy,hv.1⟩,?_,?_⟩
  · intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · subst x; simp [cut]
    · exact (cut_agrees r xs y hy x hm x hm).symm.trans (hv.2.1 x hm)
  · intro u hu v hvm w hw huv hvw
    have hne1 : u≠y := by intro h; subst u; simp [cut] at huv
    have hne2 : v≠y := by intro h; subst v; simp [cut] at huv
    have hne3 : w≠y := by intro h; subst w; simp [cut] at hvw
    have hu' : u∈xs := (List.mem_cons.mp hu).resolve_left hne1
    have hv' : v∈xs := (List.mem_cons.mp hvm).resolve_left hne2
    have hw' : w∈xs := (List.mem_cons.mp hw).resolve_left hne3
    have hh := cut_agrees r xs y hy
    exact (hh u hu' w hw').symm.trans (hv.2.2 u hu' v hv' w hw' ((hh u hu' v hv').trans huv) ((hh v hv' w hw').trans hvw))

theorem globIso_tail (r : Rel) (p : Nat) (pads : List Nat) (h : GlobIso r (p::pads)) : GlobIso r pads := by
  intro x hx z; exact h x (by simp [hx]) z

theorem isolated_append_history (r : Rel) (pads xs : List Nat) (hi : GlobIso r pads) (hh : History r xs) :
    History r (pads++xs) := by
  induction pads with
  | nil => exact hh
  | cons p pads ih =>
    apply List.pairwise_cons.mpr
    exact ⟨fun y _ => (hi p (by simp) y).1, ih (globIso_tail r p pads hi)⟩

theorem valid_suffix (r : Rel) (pads xs : List Nat) (hv : Valid r (pads++xs)) : Valid r xs := by
  induction pads with
  | nil => exact hv
  | cons p ps ih => exact ih (valid_tail r p (ps++xs) hv)

theorem move_to_head (x : Nat) (pads xs : List Nat) : (pads++x::xs).Perm (x::(pads++xs)) := by
  induction pads with
  | nil => exact List.Perm.refl _
  | cons p ps ih => exact (ih.cons p).trans (List.Perm.swap x p (ps++xs))

end Isolation

section Diamond
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem isolated_append_N (a : Weight R) (r : Rel) (pads xs : List Nat)
    (h0 : ∀ r,a r []=1) (hi : GlobIso r pads) (hv : Valid r (pads++xs)) (hh : History r xs) :
    N a r (pads++xs)=N a r xs := by
  induction pads with
  | nil => rfl
  | cons p ps ih =>
    have ht := globIso_tail r p ps hi
    have he : past r (ps++xs) p=[] := by
      unfold past; apply List.filter_eq_nil_iff.mpr
      intro y hy; simp [(hi p (by simp) y).2]
    change N a r (p::(ps++xs))=N a r xs
    rw [N_cons a r p (ps++xs) hv (isolated_append_history r (p::ps) xs hi hh),he,h0,
      ih ht (valid_tail r p (ps++xs) hv)]
    grind

theorem diamond (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1)
    (hc : Covariant a) (r : Rel) (x y : Nat) (xs : List Nat)
    (hv : Valid r (y::x::xs)) (h1 : History r (y::x::xs)) (h2 : History r (x::y::xs))
    (hp : 0<N a r (y::x::xs)) : Z a r (x::xs)=Z a r (y::xs) := by
  have hn := N_perm a hi r (y::x::xs) (x::y::xs) (List.Perm.swap x y xs)
  have h := hc r (y::x::xs) (x::y::xs) hv h1 h2 (List.Perm.swap x y xs)
  rw [←hn] at h
  simp only [Den] at h
  have hz := Z_pos a r xs ha h0
  have hd := Den_pos a r xs ha h0
  have hcommon : 0 < N a r (y::x::xs) * (Z a r xs * Den a r xs) := OrderedRing.mul_pos hp (OrderedRing.mul_pos hz hd)
  have he : Z a r (x::xs)*(N a r (y::x::xs)*(Z a r xs*Den a r xs)) = Z a r (y::xs)*(N a r (y::x::xs)*(Z a r xs*Den a r xs)) := by grind
  by_cases hlt : Z a r (x::xs)<Z a r (y::xs)
  · have := OrderedRing.mul_lt_mul_of_pos_right hlt hcommon; grind
  · by_cases hgt : Z a r (y::xs)<Z a r (x::xs)
    · have := OrderedRing.mul_lt_mul_of_pos_right hgt hcommon; grind
    · grind
end Diamond

section Necessity
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Keep all previous replacements as globally isolated labels; each
-- induction step swaps the newest real vertex with a fresh isolate.
theorem normalize_padded (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (h0 : ∀ r,a r []=1) (hc : Covariant a) (xs : List Nat) (r : Rel) (pads : List Nat)
    (hv : Valid r (pads++xs)) (hh : History r xs) (hp : 0<N a r xs) (hiso : GlobIso r pads) :
    Z a r (pads++xs)=Lambda a (pads.length+xs.length) := by
  induction xs generalizing r pads with
  | nil =>
    simp only [List.append_nil,List.length_nil,Nat.add_zero] at hv ⊢
    rw [Z_same_rel a hi r Antichain pads (by intro x hx y hy; exact (hiso x hx y).1)]
    exact antichain_Z_rank a hi pads hv.1
  | cons x xs ih =>
    let rest := pads++xs
    have hv' : Valid r (x::rest) := valid_perm r _ _ (move_to_head x pads xs) hv
    have hh' : History r (x::rest) := by
      apply List.pairwise_cons.mpr
      refine ⟨?_,isolated_append_history r pads xs hiso (history_tail r x xs hh)⟩
      intro z hz
      rcases List.mem_append.mp hz with hz | hz
      · exact (hiso z hz x).2
      · exact history_head r x xs hh z hz
    have hp' : 0<N a r (x::rest) := by
      rw [←N_perm a hi r _ _ (move_to_head x pads xs),isolated_append_N a r pads (x::xs) h0 hiso hv hh]
      exact hp
    let y := fresh (x::rest)
    let s := cut r y
    have hy : y∉x::rest := fresh_not_mem _
    have he := cut_agrees r (x::rest) y hy
    have hvs : Valid s (y::x::rest) := valid_cut_cons r _ y hy hv'
    have hhs : History s (x::rest) := history_same_rel r s _ hh' he
    have hsi : GlobIso s (y::pads) := cut_globIso r pads y hiso
    have hsy : ∀ z, s y z=false ∧ s z y=false := hsi y (by simp)
    have h1 : History s (y::x::rest) := List.pairwise_cons.mpr ⟨fun z _ => (hsy z).1,hhs⟩
    have h2 : History s (x::y::rest) := by
      apply List.pairwise_cons.mpr
      refine ⟨?_,List.pairwise_cons.mpr ⟨fun z _ => (hsy z).1,history_tail s x rest hhs⟩⟩
      intro z hz
      rcases List.mem_cons.mp hz with hzy | hz
      · subst z; exact (hsy x).2
      · exact history_head s x rest hhs z hz
    have hpos : 0<N a s (y::x::rest) := by
      have hs : GlobIso s [y] := by intro z hz; simp at hz; subst z; exact hsy
      have hN := isolated_append_N a s [y] (x::rest) h0 hs hvs hhs
      change N a s (y::x::rest)=N a s (x::rest) at hN
      rw [hN,←N_same_rel a hi r s (x::rest) he]
      exact hp'
    have hZ := diamond a hi ha h0 hc s x y rest hvs h1 h2 hpos
    have hvnext : Valid s ((y::pads)++xs) := by
      have hsub : (y::rest).Sublist (y::x::rest) := (List.Sublist.cons x (List.Sublist.refl rest)).cons_cons y
      exact valid_sublist s _ _ hsub hvs
    have hexs : ∀ u∈xs, ∀ v∈xs, r u v=s u v := by
      intro u hu v hvm
      exact he u (by simp [rest,hu]) v (by simp [rest,hvm])
    have hhxs := history_same_rel r s xs (history_tail r x xs hh) hexs
    have hpxs : 0<N a s xs := by
      rw [←N_same_rel a hi r s xs hexs]
      rw [N_cons a r x xs (valid_suffix r pads (x::xs) hv) hh] at hp
      exact (mul_pos_factors _ _ (ha _ _) (N_nonneg a r xs ha) hp).2
    have hI := ih s (y::pads) hvnext hhxs hpxs hsi
    rw [Z_perm a hi r _ _ (move_to_head x pads xs), Z_same_rel a hi r s (x::rest) he,hZ]
    change Z a s ((y::pads)++xs)=Lambda a (pads.length+(x::xs).length)
    rw [hI]
    simp only [List.length_cons]; congr 1; omega

theorem covariant_rankOnly (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (h0 : ∀ r,a r []=1) (hc : Covariant a) : RankOnly a := by
  intro r xs hv hr
  obtain ⟨h,hperm,hh,hp⟩ := hr
  have hvh := valid_perm r xs h hperm.symm hv
  have he := normalize_padded a hi ha h0 hc h r [] hvh hh hp (by simp [GlobIso])
  simp only [List.nil_append,List.length_nil,Nat.zero_add] at he
  rw [←Z_perm a hi r h xs hperm,he,hperm.length_eq]

theorem reachable_covariance_iff (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (h0 : ∀ r,a r []=1) : Covariant a ↔ RankOnly a :=
  ⟨covariant_rankOnly a hi ha h0,rankOnly_covariant a hi ha⟩
end Necessity

section HistoryExists

def Maximal (r : Rel) (xs : List Nat) (x : Nat) : Prop := x∈xs ∧ ∀ y∈xs,r x y=false

theorem maximal_exists (r : Rel) (xs : List Nat) (hv : Valid r xs) (hne : xs≠[]) : ∃ x, Maximal r xs x := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    by_cases he : xs=[]
    · subst xs; exact ⟨x,by simp [Maximal,hv.2.1 x (by simp)]⟩
    · obtain ⟨y,hy,hm⟩ := ih (valid_tail r x xs hv) he
      by_cases h : r y x=false
      · refine ⟨y,by simp [hy],?_⟩
        intro z hz
        rcases List.mem_cons.mp hz with he | hz
        · simpa [he] using h
        · exact hm z hz
      · refine ⟨x,by simp,?_⟩
        intro z hz
        rcases List.mem_cons.mp hz with he | hz
        · simpa [he] using hv.2.1 x (by simp)
        · by_cases hx : r x z=false
          · exact hx
          · have hyx : r y x=true := by cases h' : r y x <;> simp_all
            have hxz : r x z=true := by cases h' : r x z <;> simp_all
            have hcontra := hv.2.2 y (by simp [hy]) x (by simp) z (by simp [hz]) hyx hxz
            rw [hm z hz] at hcontra
            contradiction

theorem history_exists_aux (n : Nat) (r : Rel) (xs : List Nat) (hlen : xs.length=n) (hv : Valid r xs) :
    ∃ h, h.Perm xs ∧ History r h := by
  induction n generalizing xs with
  | zero =>
    have he : xs=[] := List.length_eq_zero_iff.mp hlen
    subst xs; exact ⟨[],List.Perm.refl _,by simp [History]⟩
  | succ n ih =>
    have hne : xs≠[] := by intro h; simp [h] at hlen
    obtain ⟨x,hx,hm⟩ := maximal_exists r xs hv hne
    have he := List.length_erase_of_mem hx
    rw [hlen] at he
    have he' : (xs.erase x).length=n := by omega
    obtain ⟨h,hperm,hh⟩ := ih (xs.erase x) he' (valid_sublist r _ _ List.erase_sublist hv)
    refine ⟨x::h,(hperm.cons x).trans (List.perm_cons_erase hx).symm,?_⟩
    apply List.pairwise_cons.mpr
    exact ⟨fun y hy => hm y (List.erase_sublist.subset (hperm.mem_iff.mp hy)),hh⟩

theorem history_exists (r : Rel) (xs : List Nat) (hv : Valid r xs) : ∃ h,h.Perm xs ∧ History r h :=
  history_exists_aux xs.length r xs rfl hv

-- The strict past of each vertex is a genuine ideal in any valid carrier.
theorem past_is_ideal (r : Rel) (xs : List Nat) (x : Nat) (hv : Valid r xs) (hx : x∈xs) :
    Ideal r xs (past r xs x) := by
  intro u hu v hvm huv
  have h := List.mem_filter.mp hvm
  exact List.mem_filter.mpr ⟨hu,hv.2.2 u hu v h.1 x hx huv h.2⟩

end HistoryExists

section Support
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem reachable_support_iff (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (r : Rel) (xs : List Nat) (hv : Valid r xs) :
    Reachable a r xs ↔ ∀ x∈xs,0<a r (past r xs x) := by
  constructor
  · intro ⟨h,hperm,hh,hp⟩
    rw [N_perm a hi r h xs hperm] at hp
    exact (N_pos_iff a r xs ha).mp hp
  · intro hp
    obtain ⟨h,hperm,hh⟩ := history_exists r xs hv
    refine ⟨h,hperm,hh,?_⟩
    rw [N_perm a hi r h xs hperm]
    exact (N_pos_iff a r xs ha).mpr hp

theorem reachable_ideal (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (r : Rel) (xs ys : List Nat) (hsub : ys.Sublist xs) (hv : Valid r xs) (hr : Reachable a r xs)
    (hI : Ideal r xs ys) : Reachable a r ys := by
  have hs := (reachable_support_iff a hi ha r xs hv).mp hr
  apply (reachable_support_iff a hi ha r ys (valid_sublist r xs ys hsub hv)).mpr
  intro x hx
  have hpers : (past r ys x).Perm (past r xs x) := by
    apply (List.perm_ext_iff_of_nodup ((hsub.nodup hv.1).filter _) (hv.1.filter _)).mpr
    intro y
    simp only [List.mem_filter]
    constructor
    · intro ⟨hy,h⟩; exact ⟨hsub.subset hy,h⟩
    · intro ⟨hy,h⟩; exact ⟨hI y hy x hx h,h⟩
  rw [weight_perm a hi r _ _ hpers]
  exact hs x (hsub.subset hx)
end Support

section Probability
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

noncomputable def Prob (a : Weight R) (r : Rel) (xs : List Nat) : R := N a r xs / Den a r xs

theorem Prob_cons (a : Weight R) (r : Rel) (x : Nat) (xs : List Nat)
    (hv : Valid r (x::xs)) (hh : History r (x::xs)) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1) :
    Prob a r (x::xs) = (a r (past r xs x)/Z a r xs)*Prob a r xs := by
  unfold Prob
  rw [N_cons a r x xs hv hh]
  simp only [Den]
  have hz : Z a r xs≠0 := by have := Z_pos a r xs ha h0; grind
  have hd : Den a r xs≠0 := by have := Den_pos a r xs ha h0; grind
  have hp : Z a r xs*Den a r xs≠0 := by
    have := OrderedRing.mul_pos (Z_pos a r xs ha h0) (Den_pos a r xs ha h0); grind
  have h1 := Field.div_mul_cancel (x:=a r (past r xs x)*N a r xs) hp
  have h2 := Field.div_mul_cancel (x:=a r (past r xs x)) hz
  have h3 := Field.div_mul_cancel (x:=N a r xs) hd
  grind

def ProbabilityCovariant (a : Weight R) : Prop :=
  ∀ r xs ys, Valid r xs → History r xs → History r ys → xs.Perm ys → Prob a r xs=Prob a r ys

theorem probabilityCovariant_iff (a : Weight R) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1) :
    ProbabilityCovariant a ↔ Covariant a := by
  constructor <;> intro hc r xs ys hv hx hy hp
  · have hh := hc r xs ys hv hx hy hp
    unfold Prob at hh
    have hx0 : Den a r xs≠0 := by have := Den_pos a r xs ha h0; grind
    have hy0 : Den a r ys≠0 := by have := Den_pos a r ys ha h0; grind
    have h1 := Field.div_mul_cancel (x:=N a r xs) hx0
    have h2 := Field.div_mul_cancel (x:=N a r ys) hy0
    grind
  · have hh := hc r xs ys hv hx hy hp
    unfold Prob
    have hx0 : Den a r xs≠0 := by have := Den_pos a r xs ha h0; grind
    have hy0 : Den a r ys≠0 := by have := Den_pos a r ys ha h0; grind
    have h1 := Field.div_mul_cancel (x:=N a r xs) hx0
    have h2 := Field.div_mul_cancel (x:=N a r ys) hy0
    grind

theorem literal_probability_covariance_iff (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1) :
    ProbabilityCovariant a ↔ RankOnly a :=
  (probabilityCovariant_iff a ha h0).trans (reachable_covariance_iff a hi ha h0)
end Probability

section Birth

def born (r : Rel) (y : Nat) (I : List Nat) : Rel :=
  fun u v => if u=y then false else if v=y then I.contains u else r u v

theorem born_agrees (r : Rel) (xs I : List Nat) (y : Nat) (hy : y∉xs) :
    ∀ x∈xs, ∀ z∈xs, r x z=born r y I x z := by
  intro x hx z hz
  have h1 : x≠y := by intro h; exact hy (h ▸ hx)
  have h2 : z≠y := by intro h; exact hy (h ▸ hz)
  simp [born,h1,h2]

theorem born_valid (r : Rel) (xs I : List Nat) (y : Nat) (hy : y∉xs) (hv : Valid r xs)
    (hI : Ideal r xs I) (hsub : I⊆xs) : Valid (born r y I) (y::xs) := by
  refine ⟨List.nodup_cons.mpr ⟨hy,hv.1⟩,?_,?_⟩
  · intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · subst x; simp [born]
    · exact (born_agrees r xs I y hy x hm x hm).symm.trans (hv.2.1 x hm)
  · intro u hu v hvm w hw huv hvw
    have hne1 : u≠y := by intro h; subst u; simp [born] at huv
    have hne2 : v≠y := by intro h; subst v; simp [born] at hvw
    have hu' := (List.mem_cons.mp hu).resolve_left hne1
    have hv' := (List.mem_cons.mp hvm).resolve_left hne2
    have he := born_agrees r xs I y hy
    by_cases hw' : w=y
    · subst w
      have hm : v∈I := by simpa [born,hne2] using hvw
      have huI := hI u hu' v hm ((he u hu' v hv').trans huv)
      simp [born,hne1,huI]
    · have hwm := (List.mem_cons.mp hw).resolve_left hw'
      exact (he u hu' w hwm).symm.trans (hv.2.2 u hu' v hv' w hwm ((he u hu' v hv').trans huv) ((he v hv' w hwm).trans hvw))

theorem born_new_max (r : Rel) (xs I : List Nat) (y : Nat) : Maximal (born r y I) (y::xs) y := by
  simp [Maximal,born]

theorem born_old_max (r : Rel) (xs I : List Nat) (y x : Nat) (hy : y∉xs) (hx : x∈xs) :
    Maximal (born r y I) (y::xs) x ↔ Maximal r xs x ∧ x∉I := by
  have hne : x≠y := by intro he; exact hy (he ▸ hx)
  have he := born_agrees r xs I y hy
  constructor
  · intro h
    refine ⟨⟨hx,fun z hz => (he x hx z hz).trans (h.2 z (by simp [hz]))⟩,?_⟩
    have h' := h.2 y (by simp)
    simpa [born,hne] using h'
  · intro ⟨hm,hni⟩
    refine ⟨by simp [hx],?_⟩
    intro z hz
    rcases List.mem_cons.mp hz with heq | hmz
    · subst z; simp [born,hne,hni]
    · exact (he x hx z hmz).symm.trans (hm.2 z hmz)

theorem ideal_erase_max (r : Rel) (xs I : List Nat) (x : Nat) (hm : Maximal r xs x)
    (hn : xs.Nodup) (hsub : I⊆xs) (hni : x∉I) : Ideal r xs I ↔ Ideal r (xs.erase x) I := by
  constructor
  · intro hi u hu v hv huv; exact hi u (List.erase_sublist.subset hu) v hv huv
  · intro hi u hu v hv huv
    by_cases he : u=x
    · subst u; rw [hm.2 v (hsub hv)] at huv; contradiction
    · exact hi u (hn.mem_erase_iff.mpr ⟨he,hu⟩) v hv huv

end Birth

section Sums
variable {R : Type} [CommRing R]

def sumWith (f : Nat → R) : List Nat → R
  | [] => 0
  | x::xs => f x + sumWith f xs

theorem sumWith_congr (f g : Nat → R) (xs : List Nat) (h : ∀ x∈xs,f x=g x) :
    sumWith f xs=sumWith g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sumWith,h x (by simp),ih (by intro y hy; exact h y (by simp [hy]))]

theorem subsetSum_add (f g : List Nat → R) (xs : List Nat) :
    subsetSum (fun ys=>f ys+g ys) xs=subsetSum f xs+subsetSum g xs := by
  induction xs generalizing f g with
  | nil => rfl
  | cons x xs ih => simp only [subsetSum,ih]; grind

theorem subsetSum_mul_left (f : List Nat → R) (c : R) (xs : List Nat) :
    subsetSum (fun ys=>c*f ys) xs=c*subsetSum f xs := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [subsetSum,ih]; grind

theorem subsetSum_mul_right (f : List Nat → R) (c : R) (xs : List Nat) :
    subsetSum (fun ys=>f ys*c) xs=subsetSum f xs*c := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [subsetSum,ih]; grind

theorem subsetSum_zero (xs : List Nat) : subsetSum (fun _ => (0:R)) xs=0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [subsetSum,ih]; grind

theorem sumWith_mul_left (f : Nat → R) (c : R) (xs : List Nat) :
    sumWith (fun x=>c*f x) xs=c*sumWith f xs := by
  induction xs with
  | nil => simp [sumWith]; grind
  | cons x xs ih => simp only [sumWith,ih]; grind

theorem subsetSum_swap_sum (f : List Nat → Nat → R) (xs zs : List Nat) :
    subsetSum (fun ys=>sumWith (f ys) zs) xs=sumWith (fun z=>subsetSum (fun ys=>f ys z) xs) zs := by
  induction zs with
  | nil => simp only [sumWith,subsetSum_zero]
  | cons z zs ih => simp only [sumWith,subsetSum_add,ih]

theorem subsetSum_exclude (f : List Nat → R) (xs : List Nat) (x : Nat) (hn : xs.Nodup) :
    subsetSum (fun ys=>if x∈ys then 0 else f ys) xs=subsetSum f (xs.erase x) := by
  induction xs generalizing f with
  | nil => simp [subsetSum]
  | cons z zs ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases he : x=z
    · subst z
      simp only [List.erase_cons_head,subsetSum,List.mem_cons_self,ite_true,subsetSum_zero]
      have hh : subsetSum (fun ys=>if x∈ys then 0 else f ys) zs=subsetSum f zs := by
        apply subsetSum_congr
        intro ys hy
        have hn' : x∉ys := fun h=>hnd.1 (hy h)
        simp [hn']
      rw [hh]; grind
    · have hn' : z≠x := Ne.symm he
      simp only [List.erase_cons,show (z==x)=false by simpa using hn',Bool.false_eq_true,ite_false,subsetSum]
      rw [ih f hnd.2]
      congr 1
      rw [←ih (fun ys=>f (z::ys)) hnd.2]
      apply subsetSum_congr
      intro ys hy
      simp [he]
end Sums

section Operators
noncomputable local instance maximalDec (r : Rel) (xs : List Nat) (x : Nat) : Decidable (Maximal r xs x) := Classical.propDecidable _
variable {R : Type} [CommRing R]

noncomputable def maxSum (r : Rel) (xs : List Nat) (f : Nat → R) : R := by
  classical
  exact sumWith (fun x=>if Maximal r xs x then f x else 0) xs

-- U and D act on a state functional by summing the weighted outputs.
-- Arbitrary isotype functionals separate the free vector-space basis,
-- so these definitions retain multiplicity, not just distinct outputs.
noncomputable def Ueval (a : Weight R) (F : Weight R) (r : Rel) (xs : List Nat) (y : Nat) : R :=
  subsetSum (fun I=>idealWeight a r xs I * F (born r y I) (y::xs)) xs

noncomputable def Deval (F : Weight R) (r : Rel) (xs : List Nat) : R :=
  maxSum r xs (fun x=>F r (xs.erase x))

-- Evaluation of D U(C) and U D(C) against a test functional F.
noncomputable def DUeval (a F : Weight R) (r : Rel) (xs : List Nat) (y : Nat) : R :=
  Ueval a (fun s zs=>Deval F s zs) r xs y
noncomputable def UDeval (a F : Weight R) (r : Rel) (xs : List Nat) (y : Nat) : R :=
  Deval (fun s zs=>Ueval a F s zs y) r xs

theorem Deval_born (F : Weight R) (hF : IsoWeight F) (r : Rel) (xs I : List Nat) (y : Nat) (hy : y∉xs) :
    Deval F (born r y I) (y::xs) = F r xs +
      maxSum r xs (fun x=>if x∈I then 0 else F (born r y I) (y::xs.erase x)) := by
  classical
  unfold Deval maxSum
  simp only [sumWith, born_new_max, ite_true, List.erase_cons_head]
  rw [←weight_same_rel F hF r (born r y I) xs (born_agrees r xs I y hy)]
  congr 1
  apply sumWith_congr
  intro x hx
  simp only [born_old_max r xs I y x hy hx]
  have hne : y≠x := by intro h; exact hy (h ▸ hx)
  by_cases hm : Maximal r xs x
  · by_cases hi : x∈I <;> simp [hm,hi,hne]
  · simp [hm]

theorem DUeval_expand (a F : Weight R) (hF : IsoWeight F) (r : Rel) (xs : List Nat) (y : Nat) (hy : y∉xs) :
    DUeval a F r xs y = Z a r xs * F r xs +
      subsetSum (fun I=>idealWeight a r xs I * maxSum r xs (fun x=>if x∈I then 0 else F (born r y I) (y::xs.erase x))) xs := by
  unfold DUeval Ueval
  have he : subsetSum (fun I=>idealWeight a r xs I * Deval F (born r y I) (y::xs)) xs =
      subsetSum (fun I=>idealWeight a r xs I * F r xs + idealWeight a r xs I * maxSum r xs (fun x=>if x∈I then 0 else F (born r y I) (y::xs.erase x))) xs := by
    apply subsetSum_congr
    intro I hI
    rw [Deval_born F hF r xs I y hy]
    grind
  rw [he,subsetSum_add,subsetSum_mul_right]
  rfl

theorem old_terms_swap (a F : Weight R) (r : Rel) (xs : List Nat) (y : Nat) :
    subsetSum (fun I=>idealWeight a r xs I * maxSum r xs (fun x=>if x∈I then 0 else F (born r y I) (y::xs.erase x))) xs =
    sumWith (fun x=>subsetSum (fun I=>if Maximal r xs x then (if x∈I then 0 else idealWeight a r xs I * F (born r y I) (y::xs.erase x)) else 0) xs) xs := by
  classical
  rw [←subsetSum_swap_sum]
  apply subsetSum_congr
  intro I hI
  unfold maxSum
  rw [←sumWith_mul_left]
  apply sumWith_congr
  intro x hx
  by_cases hm : Maximal r xs x
  · by_cases hi : x∈I <;> simp [hm,hi] <;> grind
  · simp [hm]; grind

theorem old_terms_eq_UD (a F : Weight R) (r : Rel) (xs : List Nat) (y : Nat) (hn : xs.Nodup) :
    sumWith (fun x=>subsetSum (fun I=>if Maximal r xs x then (if x∈I then 0 else idealWeight a r xs I * F (born r y I) (y::xs.erase x)) else 0) xs) xs =
    UDeval a F r xs y := by
  classical
  unfold UDeval Deval maxSum Ueval
  apply sumWith_congr
  intro x hx
  by_cases hm : Maximal r xs x
  · simp only [hm,ite_true,subsetSum_exclude _ _ _ hn]
    apply subsetSum_congr
    intro I hi
    have hni : x∉I := by intro h; exact hn.not_mem_erase (hi h)
    have he := ideal_erase_max r xs I x hm hn (fun z hz=>List.erase_sublist.subset (hi hz)) hni
    unfold idealWeight
    rw [propext he]
  · simp only [hm,ite_false,subsetSum_zero]

theorem literal_commutator (a F : Weight R) (hF : IsoWeight F) (r : Rel) (xs : List Nat) (y : Nat)
    (hy : y∉xs) (hv : Valid r xs) :
    DUeval a F r xs y - UDeval a F r xs y = Z a r xs * F r xs := by
  rw [DUeval_expand a F hF r xs y hy,old_terms_swap,old_terms_eq_UD a F r xs y hv.1]
  grind

-- Choose the same fresh label on both sides. Since arbitrary test
-- functionals are permitted, this is the operator identity [D,U]=Z.
-- Unlike the scalar covariance criterion it needs no nonnegativity.
theorem literal_commutator_fresh (a F : Weight R) (hF : IsoWeight F) (r : Rel) (xs : List Nat) (hv : Valid r xs) :
    DUeval a F r xs (fresh xs) - UDeval a F r xs (fresh xs) = Z a r xs * F r xs :=
  literal_commutator a F hF r xs (fresh xs) (fresh_not_mem xs) hv
end Operators

section Original
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- Restricted operator equality as equality against every isotype test.
def RankCommutator (a : Weight R) : Prop :=
  ∀ r xs, Valid r xs → Reachable a r xs → ∀ F, IsoWeight F →
    DUeval a F r xs (fresh xs)-UDeval a F r xs (fresh xs)=Lambda a xs.length*F r xs

theorem rank_commutator_iff (a : Weight R) : RankCommutator a ↔ RankOnly a := by
  constructor
  · intro h r xs hv hr
    let F : Weight R := fun _ _=>1
    have hi : IsoWeight F := by intro r s xs ys f hp hl; rfl
    have he := h r xs hv hr F hi
    rw [literal_commutator_fresh a F hi r xs hv] at he
    change Z a r xs*1=Lambda a xs.length*1 at he
    grind
  · intro h r xs hv hr F hi
    rw [literal_commutator_fresh a F hi r xs hv,h r xs hv hr]

-- Main statement: equality of individual labeled history probabilities
-- iff the raw birth-death commutator acts by rank on reachable isotypes.
theorem original_question2 (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (h0 : ∀ r,a r []=1) : ProbabilityCovariant a ↔ RankCommutator a :=
  (literal_probability_covariance_iff a hi ha h0).trans (rank_commutator_iff a).symm
end Original

section Scalar
variable {R : Type} [CommRing R]

noncomputable def maxCount (r : Rel) (xs : List Nat) : R := maxSum r xs (fun _=>1)

def oneWeight : Weight R := fun _ _=>1

theorem oneWeight_iso : IsoWeight (oneWeight : Weight R) := by intro r s xs ys f hp hl; rfl

theorem Ueval_one (a : Weight R) (r : Rel) (xs : List Nat) (y : Nat) :
    Ueval a oneWeight r xs y = Z a r xs := by
  unfold Ueval Z oneWeight
  apply subsetSum_congr; intro I hI; grind

theorem UDeval_one (a : Weight R) (r : Rel) (xs : List Nat) (y : Nat) :
    UDeval a oneWeight r xs y = maxSum r xs (fun x=>Z a r (xs.erase x)) := by
  unfold UDeval Deval maxSum
  apply sumWith_congr
  intro x hx
  simp only [Ueval_one]

theorem Deval_one (r : Rel) (xs : List Nat) : Deval (oneWeight : Weight R) r xs = maxCount r xs := rfl

-- The actual weighted sum of the maximal count after a birth.
theorem exact_maxima_numerator (a : Weight R) (r : Rel) (xs : List Nat) (y : Nat) (hy : y∉xs) (hv : Valid r xs) :
    Ueval a (fun s zs => maxCount s zs) r xs y = Z a r xs + maxSum r xs (fun x=>Z a r (xs.erase x)) := by
  have h := literal_commutator a oneWeight oneWeight_iso r xs y hy hv
  rw [UDeval_one] at h
  change Ueval a (fun s zs => maxCount s zs) r xs y - maxSum r xs (fun x=>Z a r (xs.erase x))=Z a r xs*1 at h
  grind

theorem maxSum_congr (r : Rel) (xs : List Nat) (f g : Nat→R) (h : ∀ x, Maximal r xs x → f x=g x) :
    maxSum r xs f=maxSum r xs g := by
  classical
  unfold maxSum; apply sumWith_congr
  intro x hx
  by_cases hm : Maximal r xs x
  · simp [hm,h x hm]
  · simp [hm]

theorem maxSum_const (r : Rel) (xs : List Nat) (c : R) :
    maxSum r xs (fun _=>c)=c*maxCount r xs := by
  classical
  unfold maxCount maxSum
  rw [←sumWith_mul_left]
  apply sumWith_congr
  intro x hx
  by_cases hm : Maximal r xs x <;> simp [hm] <;> grind

theorem max_delete_ideal (r : Rel) (xs : List Nat) (x : Nat) (hv : Valid r xs) (hm : Maximal r xs x) :
    Ideal r xs (xs.erase x) := by
  intro u hu v hvm huv
  by_cases he : u=x
  · subst u; rw [hm.2 v (List.erase_sublist.subset hvm)] at huv; contradiction
  · exact hv.1.mem_erase_iff.mpr ⟨he,hu⟩

end Scalar

section Drift
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem sumWith_nonneg (f : Nat→R) (xs : List Nat) (h : ∀ x∈xs,0≤f x) : 0≤sumWith f xs := by
  induction xs with
  | nil => simp [sumWith]
  | cons x xs ih =>
    have hp := h x (by simp)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    simp only [sumWith]; grind

theorem sumWith_ge_term (f : Nat→R) (xs : List Nat) (x : Nat) (hx : x∈xs) (h : ∀ y∈xs,0≤f y) :
    f x≤sumWith f xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    have ht : ∀ z∈ys,0≤f z := by intro z hz; exact h z (by simp [hz])
    simp only [sumWith]
    rcases List.mem_cons.mp hx with he | hm
    · subst y; have := sumWith_nonneg f ys ht; grind
    · have h1 := ih hm ht; have h2 := h y (by simp); grind

theorem maxCount_pos (r : Rel) (xs : List Nat) (hv : Valid r xs) (hne : xs≠[]) : 0<(maxCount r xs:R) := by
  classical
  obtain ⟨x,hx,hm⟩ := maximal_exists r xs hv hne
  unfold maxCount maxSum
  have h := sumWith_ge_term (fun y=>if Maximal r xs y then (1:R) else 0) xs x hx (by
    intro y hy; split <;> grind)
  simp only [show Maximal r xs x from ⟨hx,hm⟩,ite_true] at h
  grind

theorem valid_antichain (n : Nat) : Valid Antichain (List.range n) := by
  refine ⟨List.nodup_range,?_,?_⟩ <;> simp [Antichain]

theorem antichain_reachable (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (h0 : ∀ r,a r []=1) (n : Nat) : Reachable a Antichain (List.range n) := by
  apply (reachable_support_iff a hi ha Antichain _ (valid_antichain n)).mpr
  intro x hx
  have he : past Antichain (List.range n) x=[] := by
    unfold past; apply List.filter_eq_nil_iff.mpr; simp [Antichain]
  rw [he,h0]; grind

theorem rankOnly_maxSum (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (r : Rel) (xs : List Nat) (hv : Valid r xs) (hr : Reachable a r xs)
    (hRank : RankOnly a) : maxSum r xs (fun x=>Z a r (xs.erase x)) = Lambda a (xs.length-1)*maxCount r xs := by
  rw [←maxSum_const]
  apply maxSum_congr
  intro x hm
  have hd := valid_sublist r xs (xs.erase x) List.erase_sublist hv
  have hreach := reachable_ideal a hi ha r xs (xs.erase x) List.erase_sublist hv hr (max_delete_ideal r xs x hv hm)
  rw [hRank r _ hd hreach,List.length_erase_of_mem hm.1]

-- Expected number of maxima after one birth, with the exact ideal weights.
noncomputable def ExpectedMax (a : Weight R) (r : Rel) (xs : List Nat) : R :=
  Ueval a (fun s zs=>maxCount s zs) r xs (fresh xs)/Z a r xs

def RankDrift (a : Weight R) : Prop :=
  ∃ q : Nat→R, ∀ r xs, Valid r xs → Reachable a r xs → xs≠[] →
    ExpectedMax a r xs=1+q xs.length*maxCount r xs

theorem expectedMax_formula (a : Weight R) (r : Rel) (xs : List Nat) (hv : Valid r xs) :
    ExpectedMax a r xs=(Z a r xs+maxSum r xs (fun x=>Z a r (xs.erase x)))/Z a r xs := by
  unfold ExpectedMax
  rw [exact_maxima_numerator a r xs _ (fresh_not_mem xs) hv]

theorem rankOnly_drift (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs)
    (h0 : ∀ r,a r []=1) (hRank : RankOnly a) : RankDrift a := by
  refine ⟨fun n=>Lambda a (n-1)/Lambda a n,?_⟩
  intro r xs hv hr hne
  rw [expectedMax_formula a r xs hv,rankOnly_maxSum a hi ha r xs hv hr hRank,hRank r xs hv hr]
  have hz : Lambda a xs.length≠0 := by
    have := Z_pos a Antichain (List.range xs.length) ha h0
    change 0<Lambda a xs.length at this; grind
  have h1 := Field.div_mul_cancel (x:=Lambda a xs.length+Lambda a (xs.length-1)*maxCount r xs) hz
  have h2 := Field.div_mul_cancel (x:=Lambda a (xs.length-1)) hz
  grind

theorem Lambda_pos (a : Weight R) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1) (n : Nat) : 0<Lambda a n :=
  Z_pos a Antichain (List.range n) ha h0

theorem drift_q_forced (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1)
    (q : Nat→R) (hq : ∀ r xs,Valid r xs → Reachable a r xs → xs≠[] → ExpectedMax a r xs=1+q xs.length*maxCount r xs)
    (n : Nat) (hn : 0<n) : q n*Lambda a n=Lambda a (n-1) := by
  let xs := List.range n
  have hv : Valid Antichain xs := valid_antichain n
  have hr : Reachable a Antichain xs := antichain_reachable a hi ha h0 n
  have hne : xs≠[] := by simp [xs]; omega
  have hl : xs.length=n := List.length_range
  have hmax := maxCount_pos (R:=R) Antichain xs hv hne
  have hZ : Z a Antichain xs=Lambda a n := rfl
  have hs : maxSum Antichain xs (fun x=>Z a Antichain (xs.erase x)) = Lambda a (n-1)*maxCount Antichain xs := by
    rw [←maxSum_const]
    apply maxSum_congr
    intro x hm
    rw [antichain_Z_rank a hi (xs.erase x) (hv.1.erase x),List.length_erase_of_mem hm.1,hl]
    rfl
  have he := hq Antichain xs hv hr hne
  rw [expectedMax_formula a Antichain xs hv,hZ,hs,hl] at he
  have hz0 : Lambda a n≠0 := by have := Lambda_pos a ha h0 n; grind
  have hmul := Field.div_mul_cancel (x:=Lambda a n+Lambda a (n-1)*maxCount Antichain xs) hz0
  have hM0 : (maxCount Antichain xs:R)≠0 := by grind
  have hcancel := Field.mul_inv_cancel hM0
  grind

theorem drift_rankOnly (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1)
    (h : RankDrift a) : RankOnly a := by
  obtain ⟨q,hq⟩ := h
  have hqn := drift_q_forced a hi ha h0 q hq
  have aux : ∀ n r xs, xs.length=n → Valid r xs → Reachable a r xs → Z a r xs=Lambda a n := by
    intro n
    induction n with
    | zero =>
      intro r xs hl hv hr
      have he := List.length_eq_zero_iff.mp hl
      subst xs
      have hI : Ideal r [] [] := by simp [Ideal]
      have hA : Ideal Antichain [] [] := by simp [Ideal]
      unfold Lambda Z
      simp only [List.range_zero,subsetSum,idealWeight, hI, hA, ite_true,h0]
    | succ n ih =>
      intro r xs hl hv hr
      have hne : xs≠[] := by intro he; simp [he] at hl
      have hM := maxCount_pos (R:=R) r xs hv hne
      have hM0 : (maxCount r xs:R)≠0 := by grind
      have hMInv := Field.mul_inv_cancel hM0
      have hsum : maxSum r xs (fun x=>Z a r (xs.erase x))=Lambda a n*maxCount r xs := by
        rw [←maxSum_const]
        apply maxSum_congr
        intro x hm
        have hd := valid_sublist r xs (xs.erase x) List.erase_sublist hv
        have hre := reachable_ideal a hi ha r xs (xs.erase x) List.erase_sublist hv hr (max_delete_ideal r xs x hv hm)
        have hle := List.length_erase_of_mem hm.1
        rw [hl] at hle
        exact ih r _ (by omega) hd hre
      have he := hq r xs hv hr hne
      rw [expectedMax_formula a r xs hv,hsum,hl] at he
      have hZ0 : Z a r xs≠0 := by have := Z_pos a r xs ha h0; grind
      have hm := Field.div_mul_cancel (x:=Z a r xs+Lambda a n*maxCount r xs) hZ0
      have hqeq := hqn (n+1) (by omega)
      simp only [Nat.add_sub_cancel] at hqeq
      have hq0 : q (n+1)≠0 := by have := Lambda_pos a ha h0 n; grind
      have hqinv := Field.mul_inv_cancel hq0
      grind
  intro r xs hv hr
  exact aux xs.length r xs rfl hv hr

theorem literal_scalar_drift_iff (a : Weight R) (hi : IsoWeight a) (ha : ∀ r xs,0≤a r xs) (h0 : ∀ r,a r []=1) :
    ProbabilityCovariant a ↔ RankDrift a :=
  (literal_probability_covariance_iff a hi ha h0).trans ⟨rankOnly_drift a hi ha h0,drift_rankOnly a hi ha h0⟩
end Drift

#print axioms reachable_support_iff
#print axioms reachable_covariance_iff
#print axioms literal_probability_covariance_iff
#print axioms born_valid
#print axioms literal_commutator_fresh
#print axioms original_question2
#print axioms literal_scalar_drift_iff
end PosetCovariance105
