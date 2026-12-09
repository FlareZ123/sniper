import Std
namespace Q12Incidence

-- All sums are over indexed occurrences. The list of indices is arbitrary
-- but contains no repetitions; distinct quotient labels need not be distinct.
def lsum {α : Type} (xs : List α) (f : α → Int) : Int :=
  match xs with
  | [] => 0
  | x::xs => f x + lsum xs f

@[simp] theorem lsum_nil {α : Type} (f : α → Int) : lsum [] f = 0 := rfl
@[simp] theorem lsum_cons {α : Type} (x : α) (xs : List α) (f : α → Int) :
  lsum (x::xs) f = f x + lsum xs f := rfl

theorem lsum_congr {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ i ∈ xs, f i = g i) : lsum xs f = lsum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [lsum_cons, lsum_cons, h x (by simp), ih (fun i hi => h i (by simp [hi]))]

theorem lsum_add {α : Type} (xs : List α) (f g : α → Int) :
    lsum xs (fun x => f x+g x) = lsum xs f + lsum xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [lsum_cons,ih]; omega

theorem lsum_sub {α : Type} (xs : List α) (f g : α → Int) :
    lsum xs (fun x => f x-g x) = lsum xs f - lsum xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [lsum_cons,ih]; omega

theorem lsum_mul {α : Type} (xs : List α) (f : α → Int) (a : Int) :
    lsum xs (fun x => f x*a) = lsum xs f*a := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [lsum_cons,ih,Int.add_mul]

theorem lsum_mul_left {α : Type} (xs : List α) (f : α → Int) (a : Int) :
    lsum xs (fun x => a*f x) = a*lsum xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [lsum_cons,ih,Int.mul_add]

theorem lsum_zero {α : Type} (xs : List α) : lsum xs (fun _ => 0) = 0 := by
  induction xs <;> simp [*]

theorem lsum_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Int) :
    lsum xs (fun x => lsum ys (f x)) = lsum ys (fun y => lsum xs (fun x => f x y)) := by
  induction xs with
  | nil => simp only [lsum_nil,lsum_zero]
  | cons x xs ih =>
    simp only [lsum_cons,ih]
    rw [lsum_add]

theorem lsum_dvd {α : Type} (xs : List α) (f : α → Int) (c : Int)
    (h : ∀ i ∈ xs, c ∣ f i) : c ∣ lsum xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [lsum_cons]
    exact Int.dvd_add (h x (by simp)) (ih (fun i hi => h i (by simp [hi])))

theorem lsum_mod_diff {α : Type} (xs : List α) (f g : α → Int) (c : Int)
    (h : ∀ i ∈ xs, c ∣ (f i-g i)) : c ∣ (lsum xs f-lsum xs g) := by
  rw [← lsum_sub]
  exact lsum_dvd xs _ c h

theorem lsum_map {α β : Type} (xs : List α) (f : α → β) (g : β → Int) :
    lsum (xs.map f) g = lsum xs (fun x => g (f x)) := by
  induction xs <;> simp [*]

theorem lsum_perm {α : Type} {xs ys : List α} (h : xs.Perm ys) (f : α → Int) :
    lsum xs f = lsum ys f := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y xs => simp only [lsum_cons]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sublist_indicator (xs s : List Nat) (f : Nat → Int)
    (h : s.Sublist xs) (hn : xs.Nodup) :
    lsum s f = lsum xs (fun i => if i ∈ s then f i else 0) := by
  induction h with
  | slnil => rfl
  | cons a h ih =>
    obtain ⟨ha,hn'⟩ := List.nodup_cons.mp hn
    have hna : a ∉ _ := fun ha' => ha (h.subset ha')
    rw [lsum_cons,if_neg hna,Int.zero_add]
    exact ih hn'
  | cons_cons a h ih =>
    obtain ⟨ha,hn'⟩ := List.nodup_cons.mp hn
    rw [lsum_cons,lsum_cons,if_pos (by simp)]
    congr 1
    rw [ih hn']
    apply lsum_congr
    intro i hi
    have hne : i ≠ a := fun e => ha (e ▸ hi)
    simp [hne]

-- The exact number of subsets in a family containing an index.
def through (F : List (List Nat)) (i : Nat) : Int :=
  lsum F (fun s => if i ∈ s then 1 else 0)

-- A formal double-counting identity; no assumption that the coordinate
-- labels of different indices are distinct.
theorem incidence (xs : List Nat) (F : List (List Nat)) (a : Nat → Int)
    (hn : xs.Nodup) (hs : ∀ s ∈ F, s.Sublist xs) :
    lsum F (fun s => lsum s a) = lsum xs (fun i => through F i*a i) := by
  calc
    _ = lsum F (fun s => lsum xs (fun i => if i ∈ s then a i else 0)) :=
      lsum_congr F _ _ (fun s h => sublist_indicator xs s a (hs s h) hn)
    _ = lsum xs (fun i => lsum F (fun s => if i ∈ s then a i else 0)) :=
      lsum_swap F xs _
    _ = _ := by
      apply lsum_congr
      intro i _
      rw [through,← lsum_mul]
      apply lsum_congr
      intro s _
      by_cases h : i ∈ s <;> simp [h]

-- The projected coordinate multiset is identical between two quotient
-- fibres whenever their full group sums enumerate the same complement.
theorem uniform_total (F H : List (List Nat)) (a : Nat → Int) (c : Int)
    (h : (F.map (fun s => lsum s a % c)).Perm (H.map (fun s => lsum s a % c))) :
    c ∣ (lsum F (fun s => lsum s a)-lsum H (fun s => lsum s a)) := by
  have hsum := lsum_perm h id
  rw [lsum_map,lsum_map] at hsum
  have hF : c ∣ (lsum F (fun s => lsum s a)-lsum F (fun s => lsum s a % c)) := by
    apply lsum_mod_diff
    intro s _
    rw [Int.dvd_iff_emod_eq_zero,← Int.emod_eq_emod_iff_emod_sub_eq_zero,Int.emod_emod]
  have hH : c ∣ (lsum H (fun s => lsum s a)-lsum H (fun s => lsum s a % c)) := by
    apply lsum_mod_diff
    intro s _
    rw [Int.dvd_iff_emod_eq_zero,← Int.emod_eq_emod_iff_emod_sub_eq_zero,Int.emod_emod]
  have h' := Int.dvd_sub hF hH
  have he : lsum F (fun s => lsum s a % c) = lsum H (fun s => lsum s a % c) := hsum
  rw [he] at h'
  have he' : (lsum F (fun s => lsum s a)-lsum H (fun s => lsum s a)) =
      ((lsum F (fun s => lsum s a)-lsum H (fun s => lsum s a % c)) -
       (lsum H (fun s => lsum s a)-lsum H (fun s => lsum s a % c))) := by omega
  rw [he']
  exact h'

-- Soundness of a modular row certificate for ANY cyclic coordinate of
-- the complementary finite abelian group (whose order divides K).
-- F y is the indexed r-subset family of quotient sum y.
theorem row_transport (xs ys : List Nat) (F : Nat → List (List Nat))
    (a w lam : Nat → Int) (c K : Int) (hc : c ∣ K)
    (hn : xs.Nodup) (hs : ∀ y s, s ∈ F y → s.Sublist xs)
    (hu : ∀ y ∈ ys,
      ((F y).map (fun s => lsum s a % c)).Perm ((F 0).map (fun s => lsum s a % c)))
    (hr : ∀ i ∈ xs, K ∣ (lsum ys (fun y => lam y*(through (F y) i-through (F 0) i))-w i)) :
    c ∣ lsum xs (fun i => w i*a i) := by
  let E := fun y i => through (F y) i-through (F 0) i
  have hu' : ∀ y ∈ ys, c ∣ lsum xs (fun i => E y i*a i) := by
    intro y hy
    have h := uniform_total (F y) (F 0) a c (hu y hy)
    rw [incidence xs (F y) a hn (hs y), incidence xs (F 0) a hn (hs 0)] at h
    rw [← lsum_sub] at h
    have he : lsum xs (fun i => E y i*a i) =
        lsum xs (fun i => through (F y) i*a i - through (F 0) i*a i) := by
      apply lsum_congr
      intro i _
      exact Int.sub_mul _ _ _
    rw [he]
    exact h
  have h1 : c ∣ lsum ys (fun y => lam y*lsum xs (fun i => E y i*a i)) :=
    lsum_dvd ys _ c (fun y hy => Int.dvd_mul_of_dvd_right (hu' y hy))
  have he1 : lsum ys (fun y => lam y*lsum xs (fun i => E y i*a i)) =
      lsum xs (fun i => lsum ys (fun y => lam y*E y i)*a i) := by
    calc
      _ = lsum ys (fun y => lsum xs (fun i => lam y*(E y i*a i))) :=
        lsum_congr ys _ _ (fun y _ => (lsum_mul_left xs _ (lam y)).symm)
      _ = lsum xs (fun i => lsum ys (fun y => (lam y*E y i)*a i)) := by
        rw [lsum_swap]
        apply lsum_congr
        intro i _
        apply lsum_congr
        intro y _
        exact (Int.mul_assoc _ _ _).symm
      _ = _ := lsum_congr xs _ _ (fun i _ => lsum_mul ys _ (a i))
  rw [he1] at h1
  have h2 : c ∣ (lsum xs (fun i => lsum ys (fun y => lam y*E y i)*a i) -
                     lsum xs (fun i => w i*a i)) := by
    apply lsum_mod_diff
    intro i hi
    rw [← Int.sub_mul]
    exact Int.dvd_mul_of_dvd_left (Int.dvd_trans hc (hr i hi))
  have h3 := Int.dvd_sub h1 h2
  have he : lsum xs (fun i => w i*a i) =
      lsum xs (fun i => lsum ys (fun y => lam y*E y i)*a i) -
      (lsum xs (fun i => lsum ys (fun y => lam y*E y i)*a i) - lsum xs (fun i => w i*a i)) := by omega
  rw [he]
  exact h3

-- All r-subsets of an indexed list, preserving the original index order.
def choices (xs : List Nat) (r : Nat) : List (List Nat) :=
  match xs,r with
  | _,0 => [[]]
  | [],_+1 => []
  | x::xs,r+1 => choices xs (r+1) ++ (choices xs r).map (x::·)

theorem choices_sublist (xs : List Nat) (r : Nat) (s : List Nat)
    (h : s ∈ choices xs r) : s.Sublist xs := by
  induction xs generalizing r s with
  | nil => cases r <;> simp [choices] at h <;> simp [h]
  | cons x xs ih =>
    cases r with
    | zero => simp [choices] at h; simp [h]
    | succ r =>
      simp only [choices,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨t,ht,rfl⟩
      · exact (ih _ _ h).cons x
      · exact (ih _ _ ht).cons_cons x

def qsum (d : Nat) (q : Nat → Int) (s : List Nat) : Nat :=
  (lsum s q % (d:Int)).toNat

def fibre (xs : List Nat) (r d : Nat) (q : Nat → Int) (y : Nat) : List (List Nat) :=
  (choices xs r).filter (fun s => qsum d q s == y)

def pairTarget (ys : List Nat) (cs : List Int) : List (Nat × Int) :=
  ys.flatMap (fun y => cs.map (fun c => (y,c)))

-- A genuine perfect exact-r basis in C_d x K projects to this condition
-- on every cyclic direct factor of K: cs is the same coordinate multiset
-- over each quotient residue. We do not assume that any indexed labels
-- in the quotient are distinct.
def UniformPair (xs : List Nat) (r d : Nat) (q a : Nat → Int) (c : Int)
    (cs : List Int) : Prop :=
  ((choices xs r).map (fun s => (qsum d q s,lsum s a % c))).Perm
    (pairTarget (List.range d) cs)

theorem map_fibre (F : List (List Nat)) (q : List Nat → Nat) (a : List Nat → Int) (y : Nat) :
    (F.filter (fun s => q s == y)).map a =
      (((F.map (fun s => (q s,a s))).filter (fun p => p.1 == y)).map Prod.snd) := by
  induction F with
  | nil => rfl
  | cons s F ih =>
    by_cases h : q s = y <;> simp [h,ih]

theorem constant_pair_fibre (cs : List Int) (x y : Nat) :
    (((cs.map (fun c => (x,c))).filter (fun p => p.1 == y)).map Prod.snd) =
      if x=y then cs else [] := by
  induction cs with
  | nil => by_cases h : x=y <;> simp [h]
  | cons c cs ih =>
    by_cases h : x=y
    · subst x; simp at ih; simp [ih]
    · simp [h,ih]

theorem pairTarget_fibre (ys : List Nat) (cs : List Int) (y : Nat) (hn : ys.Nodup) :
    (((pairTarget ys cs).filter (fun p => p.1 == y)).map Prod.snd) =
      if y ∈ ys then cs else [] := by
  induction ys with
  | nil => simp [pairTarget]
  | cons x xs ih =>
    have hx := List.nodup_cons.mp hn
    have ht := constant_pair_fibre cs x y
    simp only [pairTarget,List.flatMap_cons,List.filter_append,List.map_append,ht]
    change (if x=y then cs else []) ++ (((pairTarget xs cs).filter (fun p => p.1 == y)).map Prod.snd) = _
    rw [ih hx.2]
    by_cases h : x=y
    · subst x; simp [hx.1]
    · have h' : y ≠ x := Ne.symm h
      simp [h,h']

theorem uniformPair_fibre (xs : List Nat) (r d : Nat) (q a : Nat → Int) (c : Int)
    (cs : List Int) (h : UniformPair xs r d q a c cs) (y : Nat) (hy : y<d) :
    ((fibre xs r d q y).map (fun s => lsum s a % c)).Perm cs := by
  unfold UniformPair at h
  have hp := (h.filter (fun p => p.1 == y)).map Prod.snd
  rw [← map_fibre (choices xs r) (qsum d q) (fun s => lsum s a % c) y] at hp
  rw [pairTarget_fibre _ _ _ List.nodup_range] at hp
  simpa [fibre,hy] using hp

-- A generic collision transport for arbitrary cyclic-factor presentation of
-- the complementary abelian group. The row relation is stated against actual
-- indexed through-counts, not an asserted DP array. Thus repeated projected
-- labels and arbitrary element ordering are allowed.
theorem noPerfectLift {J : Type} (xs : List Nat) (r d : Nat) (K : Int)
    (q : Nat → Int) (ord : J → Int) (a : J → Nat → Int) (cs : J → List Int)
    (s t : List Nat) (lam : Nat → Int) (hn : xs.Nodup) (hd : 0<d)
    (hs : s ∈ choices xs r) (ht : t ∈ choices xs r) (hne : s ≠ t)
    (hq : qsum d q s = qsum d q t) (hord : ∀ j, ord j ∣ K)
    (hu : ∀ j, UniformPair xs r d q (a j) (ord j) (cs j))
    (hr : ∀ i ∈ xs, K ∣ (lsum (List.range d) (fun y => lam y *
      (through (fibre xs r d q y) i-through (fibre xs r d q 0) i)) -
      ((if i ∈ s then 1 else 0)-(if i ∈ t then 1 else 0)))) :
    ¬ (∀ u v, u ∈ choices xs r → v ∈ choices xs r →
      qsum d q u = qsum d q v →
      (∀ j, lsum u (a j) % ord j = lsum v (a j) % ord j) → u=v) := by
  intro hinj
  apply hne
  apply hinj s t hs ht hq
  intro j
  let w : Nat → Int := fun i => (if i ∈ s then 1 else 0)-(if i ∈ t then 1 else 0)
  have hh := row_transport xs (List.range d) (fibre xs r d q) (a j) w lam (ord j) K (hord j) hn
    (fun y u h => choices_sublist xs r u (List.mem_filter.mp h).1)
    (fun y hy => (uniformPair_fibre xs r d q (a j) (ord j) (cs j) (hu j) y (List.mem_range.mp hy)).trans
       (uniformPair_fibre xs r d q (a j) (ord j) (cs j) (hu j) 0 hd).symm)
    hr
  have he : lsum xs (fun i => w i*a j i) = lsum s (a j) - lsum t (a j) := by
    rw [sublist_indicator xs s (a j) (choices_sublist xs r s hs) hn,
        sublist_indicator xs t (a j) (choices_sublist xs r t ht) hn,← lsum_sub]
    apply lsum_congr
    intro i _
    by_cases h1 : i ∈ s <;> by_cases h2 : i ∈ t <;> simp [w,h1,h2]
  rw [he,Int.dvd_iff_emod_eq_zero,← Int.emod_eq_emod_iff_emod_sub_eq_zero] at hh
  exact hh

-- Exact subset semantics, not an ordered-tuple representation.
theorem choices_length (xs : List Nat) (r : Nat) (s : List Nat)
    (h : s ∈ choices xs r) : s.length = r := by
  induction xs generalizing r s with
  | nil => cases r <;> simp [choices] at h <;> simp [h]
  | cons x xs ih =>
    cases r with
    | zero => simp [choices] at h; simp [h]
    | succ r =>
      simp only [choices,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨t,ht,rfl⟩
      · exact ih _ _ h
      · simp [ih _ _ ht]

theorem choices_complete {xs s : List Nat} (h : s.Sublist xs) : s ∈ choices xs s.length := by
  induction h with
  | slnil => simp [choices]
  | cons a h ih =>
    cases hlen : List.length _ with
    | zero =>
      rename_i s xs
      have hs : s=[] := List.length_eq_zero_iff.mp hlen
      subst s
      simp [choices]
    | succ k =>
      rw [hlen] at ih
      simp only [choices,List.mem_append]
      exact Or.inl ih
  | cons_cons a h ih =>
    simp only [List.length_cons,choices,List.mem_append,List.mem_map]
    exact Or.inr ⟨_,ih,rfl⟩

theorem choices_nodup (xs : List Nat) (r : Nat) (hn : xs.Nodup) :
    (choices xs r).Nodup := by
  induction xs generalizing r with
  | nil => cases r <;> simp [choices]
  | cons x xs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    cases r with
    | zero => simp [choices]
    | succ r =>
      simp only [choices,List.nodup_append]
      refine ⟨ih _ hn',?_,?_⟩
      · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
        exact List.Pairwise.imp (fun h h' => h (List.cons.inj h').2) (ih _ hn')
      · intro s hs t ht he
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ht
        have hs' := choices_sublist xs _ _ hs
        have hm : x ∈ s := by rw [he]; simp
        exact hx (hs'.subset hm)

-- A finite abelian group presentation with the universe enumerated once.
structure FiniteAbelian (G : Type) where
  zero : G
  add : G → G → G
  neg : G → G
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero
  elems : List G
  elems_nodup : elems.Nodup
  elems_complete : ∀ g, g ∈ elems

def gsum {G : Type} (g : FiniteAbelian G) (a : Nat → G) (s : List Nat) : G :=
  match s with
  | [] => g.zero
  | i::s => g.add (a i) (gsum g a s)

def label {G : Type} (g : FiniteAbelian G) (a : List G) (i : Nat) : G := a.getD i g.zero

-- Faithful original exact-s subset statement: A is a set (Nodup list),
-- choices are the unordered subsets of its distinct index positions, and
-- their sums list is a permutation of the whole finite group. This implies
-- existence AND uniqueness for every group element.
def PerfectExact {G : Type} (g : FiniteAbelian G) (a : List G) (r : Nat) : Prop :=
  0<r ∧ r<=a.length ∧ a.Nodup ∧
  ((choices (List.range a.length) r).map (gsum g (label g a))).Perm g.elems

-- Modular-coordinate homomorphism, represented by any integer lifts.
structure ModHom {G : Type} (g : FiniteAbelian G) (c : Int) where
  f : G → Int
  zero_mod : f g.zero % c = 0
  add_mod : ∀ x y, f (g.add x y) % c = (f x + f y) % c

theorem hom_sum {G : Type} (g : FiniteAbelian G) (c : Int) (h : ModHom g c)
    (a : Nat → G) (s : List Nat) : h.f (gsum g a s) % c = lsum s (fun i => h.f (a i)) % c := by
  induction s with
  | nil => simp [gsum,h.zero_mod]
  | cons i s ih =>
    simp only [gsum,lsum_cons,h.add_mod]
    rw [Int.add_emod (h.f (a i)) (h.f (gsum g a s)),ih,← Int.add_emod]

theorem nodup_map_inj {α β : Type} (xs : List α) (f : α → β)
    (hn : (xs.map f).Nodup) (x y : α) (hx : x∈xs) (hy : y∈xs) (h : f x=f y) : x=y := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    have hp := List.nodup_cons.mp (show (f a::xs.map f).Nodup from hn)
    simp only [List.mem_cons] at hx hy
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · rfl
    · exact False.elim (hp.1 (List.mem_map.mpr ⟨y,hy,h.symm⟩))
    · exact False.elim (hp.1 (List.mem_map.mpr ⟨x,hx,h⟩))
    · exact ih hp.2 hx hy

theorem perfect_inj {G : Type} (g : FiniteAbelian G) (a : List G) (r : Nat)
    (h : PerfectExact g a r) (s t : List Nat)
    (hs : s ∈ choices (List.range a.length) r) (ht : t ∈ choices (List.range a.length) r)
    (he : gsum g (label g a) s = gsum g (label g a) t) : s=t :=
  nodup_map_inj _ _ (h.2.2.2.symm.nodup g.elems_nodup) _ _ hs ht he

-- Projection of a perfect exact basis into two cyclic coordinates is the
-- pushforward of the group universe, not an extra assumption on the basis.
theorem perfect_pair_uniform {G : Type} (g : FiniteAbelian G) (a : List G) (r d : Nat)
    (c : Int) (q : ModHom g (d:Int)) (b : ModHom g c) (cs : List Int)
    (hp : PerfectExact g a r)
    (hg : (g.elems.map (fun x => ((q.f x%(d:Int)).toNat,b.f x%c))).Perm (pairTarget (List.range d) cs)) :
    UniformPair (List.range a.length) r d (fun i => q.f (label g a i))
      (fun i => b.f (label g a i)) c cs := by
  unfold UniformPair
  have h := (hp.2.2.2.map (fun x => ((q.f x%(d:Int)).toNat,b.f x%c))).trans hg
  rw [List.map_map] at h
  have he : (choices (List.range a.length) r).map
      (fun s => (qsum d (fun i => q.f (label g a i)) s, lsum s (fun i => b.f (label g a i)) % c)) =
      (choices (List.range a.length) r).map
      ((fun x => ((q.f x%(d:Int)).toNat,b.f x%c)) ∘ gsum g (label g a)) := by
    apply List.map_congr_left
    intro s _
    simp only [Function.comp_def,qsum,hom_sum]
  rw [he]
  exact h

-- Actual original-set model: cyclic-coordinate homomorphisms separating G
-- and a row witness on the indexed quotient suffice to refute perfectness.
-- The complement need NOT be cyclic; all of its coordinate orders divide K.
theorem perfect_row_impossible {G J : Type} (g : FiniteAbelian G) (a : List G)
    (r d : Nat) (K : Int) (q : ModHom g (d:Int)) (ord : J → Int)
    (b : ∀ j, ModHom g (ord j)) (cs : J → List Int) (s t : List Nat) (lam : Nat → Int)
    (hd : 0<d)
    (hs : s ∈ choices (List.range a.length) r) (ht : t ∈ choices (List.range a.length) r)
    (hne : s ≠ t)
    (hq : qsum d (fun i => q.f (label g a i)) s = qsum d (fun i => q.f (label g a i)) t)
    (hord : ∀ j, ord j ∣ K)
    (hsep : ∀ x y : G, (q.f x%(d:Int)).toNat=(q.f y%(d:Int)).toNat →
      (∀ j, (b j).f x%ord j=(b j).f y%ord j) → x=y)
    (hg : ∀ j, (g.elems.map (fun x => ((q.f x%(d:Int)).toNat,(b j).f x%ord j))).Perm
      (pairTarget (List.range d) (cs j)))
    (hr : ∀ i ∈ List.range a.length, K ∣ (lsum (List.range d) (fun y => lam y *
      (through (fibre (List.range a.length) r d (fun i => q.f (label g a i)) y) i-
       through (fibre (List.range a.length) r d (fun i => q.f (label g a i)) 0) i)) -
      ((if i ∈ s then 1 else 0)-(if i ∈ t then 1 else 0)))) :
    ¬ PerfectExact g a r := by
  intro hp
  apply noPerfectLift (List.range a.length) r d K (fun i => q.f (label g a i)) ord
      (fun j i => (b j).f (label g a i)) cs s t lam List.nodup_range hd hs ht hne hq hord
      (fun j => perfect_pair_uniform g a r d (ord j) q (b j) (cs j) hp (hg j)) hr
  intro u v hu hv hq' hb
  apply perfect_inj g a r hp u v hu hv
  apply hsep
  · rw [hom_sum,hom_sum]
    exact hq'
  · intro j
    rw [hom_sum,hom_sum]
    exact hb j

-- Exact coefficient semantics and deletion identity (no reliance on
-- a numerical program's assertion that its table counts subsets).
theorem lsum_append {α : Type} (xs ys : List α) (f : α → Int) :
    lsum (xs++ys) f = lsum xs f + lsum ys f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.cons_append,lsum_cons,ih]; omega

theorem lsum_filter {α : Type} (xs : List α) (p : α → Bool) (f : α → Int) :
    lsum (xs.filter p) f = lsum xs (fun x => if p x then f x else 0) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : p x <;> simp [h,ih]

theorem shift_eq (a b y d : Int) :
    (a+b)%d=y%d ↔ b%d=(y-a)%d := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,Int.emod_eq_emod_iff_emod_sub_eq_zero]
  have he : a+b-y=b-(y-a) := by omega
  rw [he]

def countAt (d : Int) (q : Nat → Int) (xs : List Nat) (k : Nat) (y : Int) : Int :=
  lsum (choices xs k) (fun s => if lsum s q % d = y % d then 1 else 0)

def coefficient (d : Int) (xs : List Int) (k : Nat) (y : Int) : Int :=
  match xs,k with
  | _,0 => if 0=y%d then 1 else 0
  | [],_+1 => 0
  | x::xs,k+1 => coefficient d xs (k+1) y + coefficient d xs k (y-x)

theorem countAt_eq (d : Int) (q : Nat → Int) (xs : List Nat) (k : Nat) (y : Int) :
    countAt d q xs k y = coefficient d (xs.map q) k y := by
  induction xs generalizing k y with
  | nil => cases k <;> by_cases h : 0=y%d <;> simp [countAt,choices,coefficient,h] <;> omega
  | cons x xs ih =>
    cases k with
    | zero => by_cases h : 0=y%d <;> simp [countAt,choices,coefficient,h] <;> omega
    | succ k =>
      simp only [countAt,choices,coefficient,List.map_cons,lsum_append,lsum_map,lsum_cons]
      rw [← ih (k+1) y,← ih k (y-q x)]
      unfold countAt
      congr 1
      apply lsum_congr
      intro s _
      simp only [shift_eq]

theorem coefficient_congr (d : Int) (xs : List Int) (k : Nat) (y z : Int) (h : y%d=z%d) :
    coefficient d xs k y = coefficient d xs k z := by
  induction xs generalizing k y z with
  | nil => cases k <;> simp [coefficient,h]
  | cons x xs ih =>
    cases k with
    | zero => simp [coefficient,h]
    | succ k =>
      simp only [coefficient]
      rw [ih (k+1) y z h]
      have hh : (y-x)%d=(z-x)%d := by rw [Int.sub_emod,Int.sub_emod z,h]
      rw [ih k _ _ hh]

theorem coefficient_perm (d : Int) {xs ys : List Int} (h : xs.Perm ys) (k : Nat) (y : Int) :
    coefficient d xs k y=coefficient d ys k y := by
  induction h generalizing k y with
  | nil => rfl
  | cons x h ih =>
    cases k <;> simp [coefficient,ih]
  | swap x z xs =>
    cases k with
    | zero => rfl
    | succ k =>
      cases k with
      | zero => simp only [coefficient]; omega
      | succ k =>
        simp only [coefficient]
        have he : y-x-z=y-z-x := by omega
        rw [he]
        omega
  | trans h₁ h₂ ih₁ ih₂ => exact (ih₁ k y).trans (ih₂ k y)

def throughAt (d : Int) (q : Nat → Int) (xs : List Nat) (k i : Nat) (y : Int) : Int :=
  lsum (choices xs k) (fun s => if i∈s ∧ lsum s q%d=y%d then 1 else 0)

theorem throughAt_zero (d : Int) (q : Nat → Int) (xs : List Nat) (i : Nat) (y : Int) :
    throughAt d q xs 0 i y = 0 := by simp [throughAt,choices]

theorem throughAt_absent (d : Int) (q : Nat → Int) (xs : List Nat) (k i : Nat) (y : Int) (h : i∉xs) :
    throughAt d q xs k i y=0 := by
  unfold throughAt
  calc
    _ = lsum (choices xs k) (fun _ => 0) := by
      apply lsum_congr
      intro s hs
      have hn : i∉s := fun hi => h ((choices_sublist xs k s hs).subset hi)
      simp [hn]
    _ = 0 := lsum_zero _

theorem throughAt_erase (d : Int) (q : Nat → Int) (xs : List Nat) (k i : Nat) (y : Int)
    (hn : xs.Nodup) (hi : i∈xs) :
    throughAt d q xs (k+1) i y = countAt d q (xs.erase i) k (y-q i) := by
  induction xs generalizing k y with
  | nil => simp at hi
  | cons x xs ih =>
    obtain ⟨hx,hn'⟩ := List.nodup_cons.mp hn
    by_cases h : i=x
    · subst x
      simp only [throughAt,choices,lsum_append,lsum_map]
      have h0 : lsum (choices xs (k+1)) (fun s => if i ∈ s ∧ lsum s q % d = y % d then 1 else 0)=0 :=
        throughAt_absent d q xs (k+1) i y hx
      rw [h0,Int.zero_add]
      simp only [List.erase_cons_head,countAt,lsum_cons,List.mem_cons, true_or, true_and]
      apply lsum_congr
      intro s _
      simp only [shift_eq]
    · have hix : i∈xs := by simpa [List.mem_cons,h] using hi
      have hx' : x ≠ i := Ne.symm h
      simp only [throughAt,choices,lsum_append,lsum_map,List.mem_cons,h,false_or,lsum_cons]
      have he : lsum (choices xs k) (fun s => if i ∈ s ∧ (q x + lsum s q) % d = y % d then 1 else 0) =
          throughAt d q xs k i (y-q x) := by
        unfold throughAt
        apply lsum_congr
        intro s _
        simp only [shift_eq]
      rw [he]
      change throughAt d q xs (k+1) i y + throughAt d q xs k i (y-q x) = _
      rw [ih k y hn' hix]
      simp only [List.erase_cons,beq_iff_eq,hx',Bool.false_eq_true,if_false]
      cases k with
      | zero =>
        rw [throughAt_zero,Int.add_zero]
        simp [countAt,choices]
      | succ k =>
        rw [ih k (y-q x) hn' hix]
        rw [countAt_eq,countAt_eq,countAt_eq]
        simp only [List.map_cons,coefficient]
        have he' : y-q x-q i=y-q i-q x := by omega
        rw [he']

theorem through_fibre_semantics (xs : List Nat) (r d : Nat) (q : Nat → Int) (i y : Nat)
    (hd : 0<d) (hy : y<d) :
    through (fibre xs r d q y) i = throughAt (d:Int) q xs r i (y:Int) := by
  unfold through fibre throughAt
  rw [lsum_filter]
  apply lsum_congr
  intro s _
  have hz : ((lsum s q % (d:Int)).toNat:Int) = lsum s q % (d:Int) :=
    Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
  have hy' : (y:Int)%(d:Int)=(y:Int) := Int.emod_eq_of_lt (by omega) (by omega)
  have he : qsum d q s = y ↔ lsum s q % (d:Int) = (y:Int)%(d:Int) := by
    rw [hy']
    constructor
    · intro h
      unfold qsum at h
      rw [← hz,h]
    · intro h
      unfold qsum
      rw [h]
      simp
  by_cases hq : qsum d q s=y <;> by_cases hi : i∈s <;> simp [hq,hi,← he]

theorem through_erase_coefficient (xs : List Nat) (k d : Nat) (q : Nat → Int) (i y : Nat)
    (hd : 0<d) (hy : y<d) (hn : xs.Nodup) (hi : i∈xs) :
    through (fibre xs (k+1) d q y) i =
      coefficient (d:Int) ((xs.erase i).map q) k ((y:Int)-q i) := by
  rw [through_fibre_semantics _ _ _ _ _ _ hd hy,throughAt_erase _ _ _ _ _ _ hn hi,countAt_eq]

-- Given the actual full generating-product coefficient function, deleting
-- one indexed factor by exact subtraction gives the remaining coefficients.
def deleteCoeff (d : Int) (full : Nat → Int → Int) (x : Int) (k : Nat) (y : Int) : Int :=
  match k with
  | 0 => full 0 y
  | k+1 => full (k+1) y - deleteCoeff d full x k (y-x)

theorem deleteCoeff_correct (d : Int) (full : List Int) (rest : List Int) (x : Int)
    (h : full.Perm (x::rest)) (k : Nat) (y : Int) :
    deleteCoeff d (coefficient d full) x k y = coefficient d rest k y := by
  induction k generalizing y with
  | zero =>
    simp only [deleteCoeff,coefficient_perm d h,coefficient]
  | succ k ih =>
    simp only [deleteCoeff,coefficient_perm d h,coefficient,ih]
    omega

theorem through_delete_full (xs : List Nat) (k d : Nat) (q : Nat → Int) (i y : Nat)
    (hd : 0<d) (hy : y<d) (hn : xs.Nodup) (hi : i∈xs) :
    through (fibre xs (k+1) d q y) i =
      deleteCoeff (d:Int) (coefficient (d:Int) (xs.map q)) (q i) k ((y:Int)-q i) := by
  rw [through_erase_coefficient xs k d q i y hd hy hn hi]
  symm
  exact deleteCoeff_correct _ _ _ _ ((List.perm_cons_erase hi).map q) _ _

#print axioms through_delete_full
#print axioms countAt_eq
#print axioms coefficient_perm
#print axioms through_erase_coefficient
#print axioms deleteCoeff_correct

#print axioms choices_complete
#print axioms choices_nodup
#print axioms perfect_pair_uniform
#print axioms perfect_row_impossible
#print axioms choices_sublist
#print axioms uniformPair_fibre
#print axioms noPerfectLift
#print axioms incidence
#print axioms uniform_total
#print axioms row_transport
end Q12Incidence
