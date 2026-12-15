import Std

/-! Finite exact matrix products with blow-up first factor. -/
namespace RankProfiles10

variable {V T : Type}

def ssum {A : Type} (l : List A) (f : A → Nat) : Nat := (l.map f).sum

@[simp] theorem ssum_nil {A : Type} (f : A → Nat) : ssum [] f = 0 := rfl
@[simp] theorem ssum_cons {A : Type} (x : A) (l : List A) (f : A → Nat) :
    ssum (x::l) f = f x + ssum l f := rfl

theorem ssum_congr {A : Type} (l : List A) (f g : A → Nat)
    (h : ∀ a, a ∈ l → f a = g a) : ssum l f = ssum l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [ssum_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem ssum_add {A : Type} (l : List A) (f g : A → Nat) :
    ssum l (fun x => f x + g x) = ssum l f + ssum l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [ssum_cons, ih]; omega

theorem ssum_mul {A : Type} (l : List A) (f : A → Nat) (k : Nat) :
    ssum l (fun x => k * f x) = k * ssum l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_add]

theorem ssum_swap {A B : Type} (xs : List A) (ys : List B) (f : A → B → Nat) :
    ssum xs (fun x => ssum ys (f x)) = ssum ys (fun y => ssum xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    symm; induction ys with
    | nil => rfl
    | cons y ys ih =>
      change 0 + ssum ys (fun _ => 0) = 0
      simpa using ih
  | cons x xs ih =>
    simp only [ssum_cons]
    rw [ssum_add, ih]

theorem ssum_single {A : Type} [DecidableEq A] (l : List A) (nd : l.Nodup)
    (a : A) (f : A → Nat) : ssum l (fun w => if w = a then f w else 0) =
      if a ∈ l then f a else 0 := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have h := List.nodup_cons.mp nd
    simp only [ssum_cons, List.mem_cons]
    rw [ih h.2]
    by_cases he : x = a
    · subst x; simp [h.1]
    · simp [he, Ne.symm he]

theorem ssum_mem_le {A : Type} (l : List A) (f : A → Nat) (a : A) (ha : a ∈ l) :
    f a ≤ ssum l f := by
  induction l with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [ssum_cons]
    rcases List.mem_cons.mp ha with h | h
    · subst x; omega
    · have h' := ih h; omega

def count [DecidableEq T] (vs : List V) (typ : V → T) (C : V → V → Nat) (j : T) (v : V) : Nat :=
  ssum vs (fun w => if typ w = j then C w v else 0)

def prodEntry (vs : List V) (typ : V → T) (Q : T → T → Nat) (C : V → V → Nat) (u v : V) : Nat :=
  ssum vs (fun w => Q (typ u) (typ w) * C w v)

-- Group the actual ordinary product by first-factor vertex types.
theorem group_product [DecidableEq T] (vs : List V) (ts : List T) (nd : ts.Nodup)
    (typ : V → T) (cover : ∀ w, typ w ∈ ts) (Q : T → T → Nat)
    (C : V → V → Nat) (u v : V) :
    prodEntry vs typ Q C u v = ssum ts (fun j => Q (typ u) j * count vs typ C j v) := by
  unfold prodEntry count
  have h (w : V) : Q (typ u) (typ w) * C w v =
      ssum ts (fun j => Q (typ u) j * (if typ w = j then C w v else 0)) := by
    symm
    calc
      _ = ssum ts (fun j => if j = typ w then Q (typ u) j * C w v else 0) := by
        apply ssum_congr; intro j _
        by_cases he : j = typ w
        · subst j; simp
        · simp [he, Ne.symm he]
      _ = _ := by rw [ssum_single ts nd (typ w)]; simp [cover w]
  calc
    _ = ssum vs (fun w => ssum ts (fun j => Q (typ u) j * (if typ w = j then C w v else 0))) :=
      ssum_congr _ _ _ (fun w _ => h w)
    _ = ssum ts (fun j => ssum vs (fun w => Q (typ u) j * (if typ w = j then C w v else 0))) := ssum_swap _ _ _
    _ = _ := by apply ssum_congr; intro j _; exact ssum_mul _ _ _

-- A nonzero quotient column has a row witnessing every multiplicity.
-- Thus a binary product forces at most one C-neighbor of each type.
theorem count_le_one [DecidableEq T] (vs : List V) (ts : List T) (nd : ts.Nodup)
    (typ : V → T) (cover : ∀ w, typ w ∈ ts) (Q : T → T → Nat)
    (C : V → V → Nat) (binary : ∀ u v, prodEntry vs typ Q C u v ≤ 1)
    (j : T) (hj : j ∈ ts) (nonzero : ∃ u, Q (typ u) j = 1) (v : V) :
    count vs typ C j v ≤ 1 := by
  obtain ⟨u,hu⟩ := nonzero
  have h := binary u v
  rw [group_product vs ts nd typ cover] at h
  have hle := ssum_mem_le ts (fun k => Q (typ u) k * count vs typ C k v) j hj
  rw [hu, Nat.one_mul] at hle
  exact Nat.le_trans hle h

def profile [DecidableEq T] (vs : List V) (typ : V → T) (C : V → V → Nat) (v : V) (j : T) : Bool :=
  decide (count vs typ C j v = 1)

theorem profile_count [DecidableEq T] (vs : List V) (typ : V → T)
    (C : V → V → Nat) (v : V) (j : T) (h : count vs typ C j v ≤ 1) :
    count vs typ C j v = (if profile vs typ C v j then 1 else 0) := by
  unfold profile; by_cases he : count vs typ C j v = 1 <;> simp [he] <;> omega

-- Total directed incidence between two types; symmetry gives balance.
def total [DecidableEq T] (vs : List V) (typ : V → T) (C : V → V → Nat) (j k : T) : Nat :=
  ssum vs (fun v => if typ v = j then count vs typ C k v else 0)

theorem total_swap [DecidableEq T] (vs : List V) (typ : V → T) (C : V → V → Nat)
    (symm : ∀ u v, C u v = C v u) (j k : T) :
    total vs typ C j k = total vs typ C k j := by
  unfold total count
  have distribute (a : V) (j k : T) :
      (if typ a = j then ssum vs (fun w => if typ w = k then C w a else 0) else 0) =
      ssum vs (fun w => if typ a = j ∧ typ w = k then C w a else 0) := by
    by_cases h : typ a = j
    · simp [h]
    · simp only [h, false_and, ite_false]
      symm; induction vs with
      | nil => rfl
      | cons x xs ih => simp [ih]
  simp only [distribute]
  rw [ssum_swap]
  apply ssum_congr; intro v _
  apply ssum_congr; intro w _
  simp [and_comm, symm w v]

-- For a loopless symmetric matrix the directed internal count is even.
theorem internal_even (vs : List V) (C : V → V → Nat)
    (symm : ∀ u v, C u v = C v u) (diag : ∀ v, C v v = 0) :
    ∃ k, ssum vs (fun u => ssum vs (fun v => C u v)) = 2*k := by
  induction vs with
  | nil => exact ⟨0,rfl⟩
  | cons x xs ih =>
    obtain ⟨k,hk⟩ := ih
    refine ⟨k + ssum xs (C x), ?_⟩
    simp only [ssum_cons, diag x, Nat.zero_add]
    rw [ssum_add, hk]
    have he : ssum xs (fun u => C u x) = ssum xs (C x) := by
      apply ssum_congr; intro u _; exact symm u x
    rw [he]
    change ssum xs (C x) + (ssum xs (C x) + 2*k) = 2*(k + ssum xs (C x))
    omega

#print axioms group_product
#print axioms count_le_one
#print axioms profile_count
#print axioms total_swap
#print axioms internal_even
end RankProfiles10

namespace RankMatching10
open RankProfiles10
variable {V T : Type} [DecidableEq V] [DecidableEq T]

def selected (vs : List V) (typ : V → T) (P : V → T → Bool) (j k : T) : List V :=
  vs.filter (fun v => decide (typ v = j) && P v k)

omit [DecidableEq V] in
theorem selected_mem (vs : List V) (typ : V → T) (P : V → T → Bool) (j k : T) (v : V) :
    v ∈ selected vs typ P j k ↔ v ∈ vs ∧ typ v = j ∧ P v k = true := by
  simp [selected, List.mem_filter, Bool.and_eq_true]

omit [DecidableEq V] in
theorem selected_nodup (vs : List V) (nd : vs.Nodup) (typ : V → T) (P : V → T → Bool) (j k : T) :
    (selected vs typ P j k).Nodup := by
  exact List.Pairwise.filter _ nd

def flipIndex (i : Nat) : Nat := if i % 2 = 0 then i+1 else i-1

theorem flip_ne (i : Nat) : flipIndex i ≠ i := by
  unfold flipIndex; split <;> omega

theorem flip_flip (i : Nat) : flipIndex (flipIndex i) = i := by
  unfold flipIndex; split <;> rename_i h <;> split <;> omega

theorem flip_lt (i n : Nat) (hi : i<n) (he : ∃ k, n=2*k) : flipIndex i < n := by
  obtain ⟨k,hk⟩ := he
  unfold flipIndex; split <;> omega

-- The actual deterministic matching relation: selected lists in opposite
-- types are matched by equal index, and internally by adjacent index pairs.
def Linked (vs : List V) (typ : V → T) (P : V → T → Bool) (u v : V) : Prop :=
  u ∈ selected vs typ P (typ u) (typ v) ∧
  v ∈ selected vs typ P (typ v) (typ u) ∧
  (if typ u = typ v then
      (selected vs typ P (typ v) (typ u)).idxOf v = flipIndex ((selected vs typ P (typ u) (typ v)).idxOf u)
   else
      (selected vs typ P (typ v) (typ u)).idxOf v = (selected vs typ P (typ u) (typ v)).idxOf u)

theorem linked_symm (vs : List V) (typ : V → T) (P : V → T → Bool) (u v : V) :
    Linked vs typ P u v ↔ Linked vs typ P v u := by
  unfold Linked
  constructor <;> rintro ⟨hu,hv,he⟩ <;> refine ⟨hv,hu,?_⟩
  · by_cases h : typ u = typ v
    · simp only [h, ite_true] at he ⊢
      rw [he, flip_flip]
    · simp [h, Ne.symm h] at he ⊢; exact he.symm
  · by_cases h : typ v = typ u
    · simp only [h, ite_true] at he ⊢
      rw [he, flip_flip]
    · simp [h, Ne.symm h] at he ⊢; exact he.symm

theorem linked_irrefl (vs : List V) (typ : V → T) (P : V → T → Bool) (v : V) :
    ¬ Linked vs typ P v v := by
  rintro ⟨_,_,h⟩
  simp only [ite_true] at h
  exact flip_ne _ h.symm

theorem linked_profile (vs : List V) (typ : V → T) (P : V → T → Bool) (v w : V) (j : T)
    (hj : typ w = j) (h : Linked vs typ P v w) : P v j = true := by
  have hm := (selected_mem vs typ P _ _ v).1 h.1
  simpa only [hj] using hm.2.2

-- Unique partner in a given type, constructed from balanced list lengths.
theorem unique_partner (vs : List V) (nd : vs.Nodup) (cover : ∀ v, v ∈ vs)
    (typ : V → T) (P : V → T → Bool)
    (balance : ∀ j k, (selected vs typ P j k).length = (selected vs typ P k j).length)
    (even : ∀ j, ∃ k, (selected vs typ P j j).length = 2*k)
    (v : V) (j : T) (hp : P v j = true) :
    ∃ w, typ w = j ∧ Linked vs typ P v w ∧
      ∀ z, typ z = j → Linked vs typ P v z → z = w := by
  let xs := selected vs typ P (typ v) j
  let ys := selected vs typ P j (typ v)
  have hv : v ∈ xs := (selected_mem vs typ P _ _ v).2 ⟨cover v,rfl,hp⟩
  let i := xs.idxOf v
  have hi : i < xs.length := List.idxOf_lt_length_iff.mpr hv
  let k := if typ v = j then flipIndex i else i
  have hk : k < ys.length := by
    unfold k
    by_cases h : typ v = j
    · simp only [h, ite_true]
      have hlen : xs.length = ys.length := balance _ _
      have he : ∃ a, ys.length = 2*a := by
        unfold ys; simpa only [h] using even j
      exact flip_lt i ys.length (by omega) he
    · simp only [h, ite_false]
      have hlen : xs.length = ys.length := balance _ _
      omega
  let w := ys[k]
  have hw : w ∈ ys := List.getElem_mem hk
  have hwt : typ w = j := ((selected_mem vs typ P _ _ w).1 hw).2.1
  have ndys : ys.Nodup := selected_nodup vs nd typ P _ _
  have hwidx : ys.idxOf w = k := ndys.idxOf_getElem k hk
  refine ⟨w,hwt,?_,?_⟩
  · unfold Linked
    simp only [hwt]
    refine ⟨hv,hw,?_⟩
    by_cases h : typ v = j <;> simpa [k, i, xs, ys, h] using hwidx
  · intro z hz hlink
    unfold Linked at hlink
    simp only [hz] at hlink
    have hzmem : z ∈ ys := hlink.2.1
    have hzidx : ys.idxOf z = k := by
      by_cases h : typ v = j <;> simpa [k, i, xs, ys, h] using hlink.2.2
    have hzlt : ys.idxOf z < ys.length := List.idxOf_lt_length_iff.mpr hzmem
    have hget := List.getElem_idxOf hzlt
    calc
      z = ys[ys.idxOf z] := hget.symm
      _ = ys[k] := (ndys.getElem_inj).2 hzidx
      _ = w := rfl

noncomputable def adjacency (vs : List V) (typ : V → T) (P : V → T → Bool) (u v : V) : Nat := by
  classical
  exact if Linked vs typ P u v then 1 else 0

def Adj (C : V → V → Nat) : Prop :=
  (∀ u v, C u v ≤ 1) ∧ (∀ u v, C u v = C v u) ∧ ∀ v, C v v = 0

theorem adjacency_valid (vs : List V) (typ : V → T) (P : V → T → Bool) :
    Adj (adjacency vs typ P) := by
  classical
  refine ⟨?_,?_,?_⟩
  · intro u v; unfold adjacency; split <;> omega
  · intro u v; simp only [adjacency, linked_symm vs typ P u v]
  · intro v; simp [adjacency, linked_irrefl]

theorem ssum_zero {A : Type} (l : List A) : ssum l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

-- Given exact balance and parity, all prescribed counts are realized by a
-- single loopless symmetric binary matrix (not just independently by columns).
theorem realize_profiles (vs : List V) (nd : vs.Nodup) (cover : ∀ v, v ∈ vs)
    (typ : V → T) (P : V → T → Bool)
    (balance : ∀ j k, (selected vs typ P j k).length = (selected vs typ P k j).length)
    (even : ∀ j, ∃ k, (selected vs typ P j j).length = 2*k) :
    ∃ C, Adj C ∧ ∀ v j, count vs typ C j v = (if P v j then 1 else 0) := by
  classical
  refine ⟨adjacency vs typ P, adjacency_valid vs typ P, ?_⟩
  intro v j
  by_cases hp : P v j = true
  · obtain ⟨w,hwt,hw,hunique⟩ := unique_partner vs nd cover typ P balance even v j hp
    unfold count
    have hpoint (z : V) : (if typ z = j then adjacency vs typ P z v else 0) = (if z = w then 1 else 0) := by
      by_cases hz : z = w
      · subst z
        have hs := (linked_symm vs typ P v w).1 hw
        simp [hwt, adjacency, hs]
      · by_cases ht : typ z = j
        · have hn : ¬ Linked vs typ P z v := by
            intro hzlink
            exact hz (hunique z ht ((linked_symm vs typ P z v).1 hzlink))
          simp [ht,hz,adjacency,hn]
        · simp [ht,hz]
    rw [ssum_congr vs _ _ (fun z _ => hpoint z)]
    rw [ssum_single vs nd w (fun _ => 1)]
    simp [cover w, hp]
  · unfold count
    have hpoint (z : V) : (if typ z = j then adjacency vs typ P z v else 0) = 0 := by
      by_cases ht : typ z = j
      · have hn : ¬ Linked vs typ P z v := by
          intro hzlink
          exact hp (linked_profile vs typ P v z j ht ((linked_symm vs typ P z v).1 hzlink))
        simp [ht,adjacency,hn]
      · simp [ht]
    rw [ssum_congr vs _ _ (fun z _ => hpoint z),ssum_zero]
    simp [hp]

#print axioms flip_lt
#print axioms linked_symm
#print axioms unique_partner
#print axioms adjacency_valid
#print axioms realize_profiles
end RankMatching10

namespace RankProfileEquivalence10
open RankProfiles10 RankMatching10
variable {V T : Type} [DecidableEq V] [DecidableEq T]

theorem ssum_filter {A : Type} (l : List A) (p : A → Bool) (f : A → Nat) :
    ssum (l.filter p) f = ssum l (fun x => if p x then f x else 0) := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : p x = true <;> simp [h, ih]

omit [DecidableEq V] in
theorem selected_length (vs : List V) (typ : V → T) (P : V → T → Bool) (j k : T) :
    (selected vs typ P j k).length = ssum vs (fun v => if typ v = j then if P v k then 1 else 0 else 0) := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    by_cases ht : typ v = j <;> cases hp : P v k <;>
      simp [selected, ht, hp, Nat.add_comm] at ih ⊢ <;> exact ih

omit [DecidableEq V] in
theorem total_profile_length (vs : List V) (typ : V → T) (C : V → V → Nat)
    (h : ∀ v j, count vs typ C j v ≤ 1) (j k : T) :
    total vs typ C j k = (selected vs typ (profile vs typ C) j k).length := by
  rw [selected_length]
  unfold total
  apply ssum_congr; intro v _
  rw [profile_count vs typ C v k (h v k)]

omit [DecidableEq V] in
theorem total_internal_even (vs : List V) (typ : V → T) (C : V → V → Nat)
    (symm : ∀ u v, C u v = C v u) (diag : ∀ v, C v v = 0) (j : T) :
    ∃ k, total vs typ C j j = 2*k := by
  let xs := vs.filter (fun v => decide (typ v = j))
  have he : total vs typ C j j = ssum xs (fun u => ssum xs (C u)) := by
    unfold xs total count
    rw [ssum_filter]
    apply ssum_congr; intro v _
    by_cases h : typ v = j
    · simp only [h, decide_true, ite_true]
      rw [ssum_filter]
      apply ssum_congr; intro w _
      by_cases hw : typ w = j <;> simp [hw, symm w v]
    · simp [h]
  rw [he]
  exact internal_even xs C symm diag

-- The literal matrix problem is equivalent to balanced, parity-correct
-- binary profiles, including realizability of all columns by ONE matrix.
def Completion (vs : List V) (typ : V → T) (Q A : T → T → Nat) : Prop :=
  ∃ C, Adj C ∧ ∀ u v, prodEntry vs typ Q C u v = A (typ u) (typ v)

def Feasible (vs : List V) (ts : List T) (typ : V → T) (Q A : T → T → Nat) : Prop :=
  ∃ P : V → T → Bool,
    (∀ u v, ssum ts (fun j => Q (typ u) j * (if P v j then 1 else 0)) = A (typ u) (typ v)) ∧
    (∀ j k, (selected vs typ P j k).length = (selected vs typ P k j).length) ∧
    (∀ j, ∃ k, (selected vs typ P j j).length = 2*k)

theorem profile_iff (vs : List V) (ts : List T) (vnd : vs.Nodup) (tnd : ts.Nodup)
    (vcover : ∀ v, v ∈ vs) (tcover : ∀ j, j ∈ ts)
    (typ : V → T) (Q A : T → T → Nat) (hA : ∀ i j, A i j ≤ 1)
    (nonzero : ∀ j, ∃ u, Q (typ u) j = 1) :
    Completion vs typ Q A ↔ Feasible vs ts typ Q A := by
  constructor
  · rintro ⟨C,hC,hprod⟩
    have hb (u v : V) : prodEntry vs typ Q C u v ≤ 1 := by
      rw [hprod]; exact hA _ _
    have hc (v : V) (j : T) : count vs typ C j v ≤ 1 :=
      count_le_one vs ts tnd typ (fun w => tcover (typ w)) Q C hb j (tcover j) (nonzero j) v
    refine ⟨profile vs typ C,?_,?_,?_⟩
    · intro u v
      have he := hprod u v
      rw [group_product vs ts tnd typ (fun w => tcover (typ w))] at he
      calc
        _ = ssum ts (fun j => Q (typ u) j * count vs typ C j v) := by
          apply ssum_congr; intro j _
          rw [profile_count vs typ C v j (hc v j)]
        _ = _ := he
    · intro j k
      rw [← total_profile_length vs typ C hc, ← total_profile_length vs typ C hc]
      exact total_swap vs typ C hC.2.1 j k
    · intro j
      rw [← total_profile_length vs typ C hc]
      exact total_internal_even vs typ C hC.2.1 hC.2.2 j
  · rintro ⟨P,hP,hbal,heven⟩
    obtain ⟨C,hC,hcount⟩ := realize_profiles vs vnd vcover typ P hbal heven
    refine ⟨C,hC,?_⟩
    intro u v
    rw [group_product vs ts tnd typ (fun w => tcover (typ w))]
    calc
      _ = ssum ts (fun j => Q (typ u) j * (if P v j then 1 else 0)) := by
        apply ssum_congr; intro j _; rw [hcount]
      _ = _ := hP u v

#print axioms selected_length
#print axioms total_internal_even
#print axioms profile_iff
end RankProfileEquivalence10
