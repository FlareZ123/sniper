import Std

namespace RomanReview24
variable {V : Type u}

-- A literal closed ball of radius r in an arbitrary symmetric relation.
def Ball (A : V → V → Prop) : Nat → V → V → Prop
  | 0, x, y => x = y
  | r+1, x, y => Ball A r x y ∨ ∃ z, Ball A r x z ∧ A z y

theorem ball_self (A : V → V → Prop) (r : Nat) (x : V) : Ball A r x x := by
  induction r with
  | zero => rfl
  | succ r ih => exact Or.inl ih

theorem ball_mono {A : V → V → Prop} {r s : Nat} {x y : V}
    (h : r ≤ s) (hxy : Ball A r x y) : Ball A s x y := by
  induction s with
  | zero =>
    have hr : r = 0 := by omega
    simpa [hr] using hxy
  | succ s ih =>
    by_cases hrs : r ≤ s
    · exact Or.inl (ih hrs)
    · have heq : r = s+1 := by omega
      simpa [heq] using hxy

theorem ball_extend {A : V → V → Prop} {r : Nat} {x y z : V}
    (h : Ball A r x y) (e : A y z) : Ball A (r+1) x z := Or.inr ⟨y,h,e⟩

theorem ball_edge {A : V → V → Prop} {x y : V} (h : A x y) : Ball A 1 x y :=
  ball_extend (ball_self A 0 x) h

theorem ball_concat {A : V → V → Prop} {r s : Nat} {x y z : V}
    (hxy : Ball A r x y) (hyz : Ball A s y z) : Ball A (r+s) x z := by
  induction s generalizing z with
  | zero => cases hyz; simpa using hxy
  | succ s ih =>
    rcases hyz with h | ⟨w,hw,he⟩
    · exact ball_mono (by omega) (ih h)
    · exact ball_extend (ih hw) he

theorem ball_one {A : V → V → Prop} {x y : V} : Ball A 1 x y ↔ x = y ∨ A x y := by
  constructor
  · intro h; rcases h with h | ⟨z,hz,he⟩
    · exact Or.inl h
    · change x = z at hz; cases hz; exact Or.inr he
  · rintro (rfl | h); exact ball_self A 1 _; exact ball_edge h

theorem ball_symm {A : V → V → Prop} (symm : ∀ {x y}, A x y → A y x)
    {r : Nat} {x y : V} (h : Ball A r x y) : Ball A r y x := by
  induction r generalizing y with
  | zero => exact Eq.symm h
  | succ r ih =>
    rcases h with h | ⟨z,hz,he⟩
    · exact Or.inl (ih h)
    · have hh := ball_concat (ball_edge (symm he)) (ih hz)
      exact ball_mono (by omega) hh

-- A list assigns exactly one vertex to each radius 0,...,length-1.
def Covers (A : V → V → Prop) (xs : List V) : Prop :=
  ∀ y, ∃ i : Fin xs.length, Ball A i.val (xs.get i) y

def BurnCover (A : V → V → Prop) (k : Nat) : Prop :=
  ∃ xs : List V, xs.length = k ∧ Covers A xs

theorem cover_of_mem_suffix {A : V → V → Prop} {xs ys : List V}
    {x y : V} {r : Nat} (h : x ∈ ys) (hr : r ≤ xs.length) (hxy : Ball A r x y) :
    ∃ i : Fin (xs++ys).length, Ball A i.val ((xs++ys).get i) y := by
  obtain ⟨j,hj,hget⟩ := List.mem_iff_getElem.mp h
  let i : Fin (xs++ys).length := ⟨xs.length+j, by simp <;> omega⟩
  refine ⟨i, ?_⟩
  have he : (xs++ys).get i = x := by
    rw [List.get_eq_getElem, List.getElem_append_right (by dsimp [i]; omega)]
    simpa [i] using hget
  rw [he]
  exact ball_mono (by dsimp [i]; omega) hxy

theorem cover_of_mem_prefix {A : V → V → Prop} {xs ys : List V}
    {y : V} (h : ∃ i : Fin xs.length, Ball A i.val (xs.get i) y) :
    ∃ i : Fin (xs++ys).length, Ball A i.val ((xs++ys).get i) y := by
  obtain ⟨j,hj⟩ := h
  let i : Fin (xs++ys).length := ⟨j.val, by simp <;> omega⟩
  refine ⟨i, ?_⟩
  have he : (xs++ys).get i = xs.get j := by
    rw [List.get_eq_getElem, List.get_eq_getElem, List.getElem_append_left (by exact j.isLt)]
  rw [he]; exact hj

theorem cover_extend {A : V → V → Prop} (d : V) {k l : Nat}
    (h : k ≤ l) (hc : BurnCover A k) : BurnCover A l := by
  obtain ⟨xs,hx,hs⟩ := hc
  refine ⟨xs++List.replicate (l-k) d, by simp [hx]; omega, ?_⟩
  intro y; exact cover_of_mem_prefix (hs y)

theorem cover_three {A : V → V → Prop} (x y z : V)
    (h : ∀ v, v = z ∨ Ball A 1 y v ∨ Ball A 2 x v) : BurnCover A 3 := by
  refine ⟨[z,y,x],rfl,?_⟩
  intro v
  rcases h v with h | h | h
  · exact ⟨⟨0,by simp⟩,h.symm⟩
  · exact ⟨⟨1,by simp⟩,h⟩
  · exact ⟨⟨2,by simp⟩,h⟩

theorem two_hubs_near {A : V → V → Prop} {a b c x : V}
    (ha : Ball A 1 x a) (hb : Ball A 1 x b)
    (dom : ∀ v, Ball A 1 a v ∨ Ball A 1 b v ∨ Ball A 1 c v) : BurnCover A 3 := by
  apply cover_three x c x
  intro v
  rcases dom v with h | h | h
  · exact Or.inr (Or.inr (ball_concat ha h))
  · exact Or.inr (Or.inr (ball_concat hb h))
  · exact Or.inr (Or.inl h)

-- Cross-edge joins the first two closed neighborhoods. The second consists
-- of its hub and precisely two named possible neighbors (possibly fewer).
-- Radius 2 from the first endpoint covers the entire first cell, the
-- second hub and the cross-edge endpoint. Radius 1 at the third hub and
-- one singleton cover everything else.
theorem small_dominating_cell {A : V → V → Prop}
    (symm : ∀ {x y}, A x y → A y x) {a b c x y z : V}
    (ha : Ball A 1 a x) (hb : A b y) (cross : A x y)
    (small : ∀ v, Ball A 1 b v → v = b ∨ v = y ∨ v = z)
    (dom : ∀ v, Ball A 1 a v ∨ Ball A 1 b v ∨ Ball A 1 c v) : BurnCover A 3 := by
  apply cover_three x c z
  intro v
  rcases dom v with h | h | h
  · exact Or.inr (Or.inr (ball_concat (ball_symm symm ha) h))
  · rcases small v h with rfl | rfl | rfl
    · exact Or.inr (Or.inr (ball_extend (ball_edge cross) (symm hb)))
    · exact Or.inr (Or.inr (ball_mono (by decide : 1 ≤ 2) (ball_edge cross)))
    · exact Or.inl rfl
  · exact Or.inr (Or.inl h)

-- Normal Roman labels. A minimum-weight label can be normalized to this
-- situation by the local replacements proved below.
structure RomanNormal (A : V → V → Prop) (D S : List V) : Prop where
  zeroDom : ∀ v, v ∉ S → ∃ d ∈ D, Ball A 1 d v
  oneNear : ∀ v, v ∈ S → ∃ d ∈ D, Ball A 2 d v

theorem normal_roman_cover {A : V → V → Prop} (d : V) {D S : List V}
    (R : RomanNormal A D S) : BurnCover A (D.length + S.length/2 + 1) := by
  by_cases ht : 2 ≤ S.length
  · let pre := List.replicate (S.length/2+1) d
    refine ⟨pre++D,by simp [pre] <;> omega,?_⟩
    intro v
    by_cases hv : v ∈ S
    · obtain ⟨x,hx,hb⟩ := R.oneNear v hv
      exact cover_of_mem_suffix hx (by simp [pre] <;> omega) hb
    · obtain ⟨x,hx,hb⟩ := R.zeroDom v hv
      exact cover_of_mem_suffix hx (by simp [pre] <;> omega) hb
  · have hs : S.length = 0 ∨ S.length = 1 := by omega
    rcases hs with hs | hs
    · have hnil := List.length_eq_zero_iff.mp hs
      refine ⟨d::D,by simp [hs],?_⟩
      intro v
      obtain ⟨x,hx,hb⟩ := R.zeroDom v (by simp [hnil])
      exact cover_of_mem_suffix (xs:=[d]) hx (by simp) hb
    · obtain ⟨s,rfl⟩ := List.length_eq_one_iff.mp hs
      refine ⟨s::D,by simp,?_⟩
      intro v
      by_cases hv : v = s
      · exact ⟨⟨0,by simp⟩,hv.symm⟩
      · obtain ⟨x,hx,hb⟩ := R.zeroDom v (by simpa using hv)
        exact cover_of_mem_suffix (xs:=[s]) hx (by simp) hb

-- Independent Roman normalization over literal finite label functions.
def Roman (A : V → V → Prop) (f : V → Nat) : Prop :=
  (∀ v, f v ≤ 2) ∧ (∀ v, f v = 0 → ∃ x, A v x ∧ f x = 2)

def DoubleRoman (A : V → V → Prop) (f : V → Nat) : Prop :=
  (∀ v, f v ≤ 3) ∧
  (∀ v, f v = 0 → (∃ x, A v x ∧ f x = 3) ∨ ∃ x y, x ≠ y ∧ A v x ∧ A v y ∧ f x = 2 ∧ f y = 2) ∧
  (∀ v, f v = 1 → ∃ x, A v x ∧ (f x = 2 ∨ f x = 3))

def mass (vs : List V) (f : V → Nat) : Nat := (vs.map f).sum

def ones (vs : List V) (f : V → Nat) : Nat := (vs.map (fun v => if f v = 1 then 1 else 0)).sum

def changeAt [DecidableEq V] (f : V → Nat) (x : V) (k : Nat) : V → Nat := fun v => if v = x then k else f v

theorem mass_change [DecidableEq V] (vs : List V) (hn : vs.Nodup) {x : V} (hx : x ∈ vs)
    (f : V → Nat) (k : Nat) : mass vs (changeAt f x k) + f x = mass vs f + k := by
  induction vs with
  | nil => simp at hx
  | cons v vs ih =>
    obtain ⟨hv,hn⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hx with rfl | hmem
    · have he : List.map (changeAt f x k) vs = List.map f vs := by
        apply List.map_congr_left; intro a ha
        have han : a ≠ x := fun e => hv (e ▸ ha)
        simp [changeAt,han]
      simp [mass,changeAt,he]
      omega
    · have hne : v ≠ x := fun e => hv (e ▸ hmem)
      have h := ih hn hmem
      simp [mass,changeAt,hne] at h ⊢
      omega

theorem ones_change [DecidableEq V] (vs : List V) (hn : vs.Nodup) {x : V} (hx : x ∈ vs)
    (f : V → Nat) (k : Nat) :
    ones vs (changeAt f x k) + (if f x=1 then 1 else 0) = ones vs f + (if k=1 then 1 else 0) := by
  let g : V → Nat := fun v => if f v=1 then 1 else 0
  let l : Nat := if k=1 then 1 else 0
  have he : (fun v => if changeAt f x k v=1 then 1 else 0) = changeAt g x l := by
    funext v; by_cases h : v=x <;> simp [changeAt,g,l,h]
  simpa [ones,mass,g,l,he] using mass_change vs hn hx g l

theorem roman_adjacent_ones [DecidableEq V] {A : V → V → Prop} {f : V → Nat}
    (R : Roman A f) (symm : ∀ {x y}, A x y → A y x) {x y : V}
    (hxy : x ≠ y) (edge : A x y) (hx : f x = 1) (hy : f y = 1) :
    Roman A (changeAt (changeAt f x 2) y 0) := by
  constructor
  · intro v; by_cases hv : v=y <;> by_cases hw : v=x <;> simp [changeAt,hv,hw,hxy,R.1 v]
  · intro v hv
    by_cases h : v=y
    · subst v; exact ⟨x,symm edge,by simp [changeAt,hxy]⟩
    · by_cases h' : v=x
      · simp [changeAt,h',hxy] at hv
      · have hz : f v=0 := by simpa [changeAt,h,h'] using hv
        obtain ⟨u,hu,hu2⟩ := R.2 v hz
        have hux : u ≠ x := by intro e; subst u; omega
        have huy : u ≠ y := by intro e; subst u; omega
        exact ⟨u,hu,by simp [changeAt,hux,huy,hu2]⟩

theorem roman_minimal_independent [DecidableEq V] {A : V → V → Prop} {f : V → Nat}
    (vs : List V) (hn : vs.Nodup) (all : ∀ x, x ∈ vs)
    (R : Roman A f) (symm : ∀ {x y}, A x y → A y x) (loopfree : ∀ x, ¬ A x x)
    (minOne : ∀ g, Roman A g → mass vs g = mass vs f → ones vs f ≤ ones vs g) :
    ∀ x y, f x=1 → f y=1 → ¬ A x y := by
  intro x y hx hy he
  have hnxy : x ≠ y := fun h => loopfree y (h ▸ he)
  let g := changeAt f x 2
  let g' := changeAt g y 0
  have hgy : g y = 1 := by simp [g,changeAt,Ne.symm hnxy,hy]
  have hw1 := mass_change vs hn (all x) f 2
  have hw2 := mass_change vs hn (all y) g 0
  have ho1 := ones_change vs hn (all x) f 2
  have ho2 := ones_change vs hn (all y) g 0
  change mass vs g + f x = mass vs f + 2 at hw1
  change mass vs g' + g y = mass vs g + 0 at hw2
  change ones vs g + (if f x=1 then 1 else 0) = ones vs f + (if (2:Nat)=1 then 1 else 0) at ho1
  change ones vs g' + (if g y=1 then 1 else 0) = ones vs g + (if (0:Nat)=1 then 1 else 0) at ho2
  have hw : mass vs g' = mass vs f := by omega
  have hmin := minOne g' (roman_adjacent_ones R symm hnxy he hx hy) hw
  simp [hx] at ho1; simp [hgy] at ho2
  omega

theorem roman_normal_from_labels {A : V → V → Prop} {f : V → Nat}
    (vs : List V) (all : ∀ x, x ∈ vs) (R : Roman A f)
    (symm : ∀ {x y}, A x y → A y x) (noIso : ∀ x, ∃ y, A x y)
    (indep : ∀ x y, f x=1 → f y=1 → ¬ A x y) :
    RomanNormal A (vs.filter (fun v => f v == 2)) (vs.filter (fun v => f v == 1)) := by
  have hm (x : V) (k : Nat) : x ∈ vs.filter (fun v => f v == k) ↔ f x = k := by simp [all x]
  constructor
  · intro v hv
    have hne : f v ≠ 1 := fun e => hv ((hm v 1).mpr e)
    have hb := R.1 v
    have hc : f v=0 ∨ f v=2 := by omega
    rcases hc with h | h
    · obtain ⟨x,hx,hf⟩ := R.2 v h
      exact ⟨x,(hm x 2).mpr hf,ball_edge (symm hx)⟩
    · exact ⟨v,(hm v 2).mpr h,ball_self A 1 v⟩
  · intro v hv
    have hv1 := (hm v 1).mp hv
    obtain ⟨y,hy⟩ := noIso v
    have hy1 : f y ≠ 1 := fun h => indep v y hv1 h hy
    have hb := R.1 y
    have hc : f y=0 ∨ f y=2 := by omega
    rcases hc with h | h
    · obtain ⟨x,hx,hf⟩ := R.2 y h
      exact ⟨x,(hm x 2).mpr hf,ball_extend (ball_edge (symm hx)) (symm hy)⟩
    · exact ⟨y,(hm y 2).mpr h,ball_mono (by decide : 1 ≤ 2) (ball_edge (symm hy))⟩

theorem roman_mass_counts (vs : List V) (f : V → Nat) (h : ∀ v ∈ vs, f v ≤ 2) :
    mass vs f = 2*(vs.filter (fun v => f v == 2)).length + (vs.filter (fun v => f v == 1)).length := by
  induction vs with
  | nil => simp [mass]
  | cons v vs ih =>
    have hb := h v (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    have hc : f v=0 ∨ f v=1 ∨ f v=2 := by omega
    rcases hc with he | he | he <;> simp [mass,he] at ht ⊢ <;> omega

theorem roman_burning_minimal [DecidableEq V] {A : V → V → Prop} {f : V → Nat}
    (d : V) (vs : List V) (hn : vs.Nodup) (all : ∀ x, x ∈ vs)
    (R : Roman A f) (symm : ∀ {x y}, A x y → A y x) (loopfree : ∀ x, ¬ A x x)
    (noIso : ∀ x, ∃ y, A x y)
    (minOne : ∀ g, Roman A g → mass vs g = mass vs f → ones vs f ≤ ones vs g) :
    BurnCover A (mass vs f / 2 + 1) := by
  have h := roman_normal_from_labels vs all R symm noIso
    (roman_minimal_independent vs hn all R symm loopfree minOne)
  have hc := normal_roman_cover d h
  have hm := roman_mass_counts vs f (fun v _ => R.1 v)
  have he : mass vs f / 2 + 1 = (vs.filter (fun v => f v == 2)).length + (vs.filter (fun v => f v == 1)).length/2 + 1 := by omega
  rw [he]
  exact hc

-- General normal-DR covering schedule. The last two tiny pair-only cases
-- are isolated below, so all large budgets are one uniform lemma.
theorem double_roman_schedule {A : V → V → Prop} (d : V) (D M U : List V)
    (out : ∀ v, v ∉ U → (∃ x ∈ D, Ball A 1 x v) ∨ ∃ x ∈ M, Ball A 2 x v)
    (all : ∀ v, ∃ x ∈ D++M, Ball A 3 x v)
    (nonexceptional : D ≠ [] ∨ U ≠ [] ∨ M.length ≥ 3 ∨ M = []) :
    BurnCover A (D.length+M.length+(M.length+2*U.length)/3+1) := by
  by_cases hbig : 6 ≤ M.length + 2*U.length
  · let pre := List.replicate ((M.length+2*U.length)/3+1) d
    refine ⟨pre++(D++M),by simp [pre] <;> omega,?_⟩
    intro v
    obtain ⟨x,hx,hb⟩ := all v
    exact cover_of_mem_suffix hx (by simp [pre] <;> omega) hb
  · by_cases hmid : 3 ≤ M.length+2*U.length
    · let pre := U++List.replicate (2-U.length) d
      have hp : pre.length=2 := by simp [pre] <;> omega
      refine ⟨pre++(D++M),by simp [hp] <;> omega,?_⟩
      intro v
      by_cases hv : v∈U
      · apply cover_of_mem_prefix
        apply cover_of_mem_prefix (ys:=List.replicate (2-U.length) d)
        obtain ⟨i,hi⟩ := List.mem_iff_get.mp hv
        exact ⟨i,by rw [hi]; exact ball_self A i.val v⟩
      · rcases out v hv with ⟨x,hx,hb⟩ | ⟨x,hx,hb⟩
        · exact cover_of_mem_suffix (by simp [hx]) (by omega : 1 ≤ pre.length) hb
        · exact cover_of_mem_suffix (by simp [hx]) (by omega : 2 ≤ pre.length) hb
    · have hbudget : (M.length+2*U.length)/3=0 := by omega
      by_cases hM : M=[]
      · subst M
        simp at hmid
        have hgoal : (2*U.length)/3=0 := by omega
        simp [hgoal]
        have hU : U.length=0 ∨ U.length=1 := by omega
        rcases hU with hU | hU
        · have hu := List.length_eq_zero_iff.mp hU
          refine ⟨d::D,by simp,?_⟩
          intro v
          rcases out v (by simp [hu]) with ⟨x,hx,hb⟩ | ⟨x,hx,_⟩
          · exact cover_of_mem_suffix (xs:=[d]) hx (by simp) hb
          · simp at hx
        · obtain ⟨u,rfl⟩ := List.length_eq_one_iff.mp hU
          refine ⟨u::D,by simp,?_⟩
          intro v
          by_cases hv : v=u
          · exact ⟨⟨0,by simp⟩,hv.symm⟩
          · rcases out v (by simpa using hv) with ⟨x,hx,hb⟩ | ⟨x,hx,_⟩
            · exact cover_of_mem_suffix (xs:=[u]) hx (by simp) hb
            · simp at hx
      · have hm : 0 < M.length := List.length_pos_iff.mpr hM
        have hu : U=[] := List.length_eq_zero_iff.mp (by omega)
        have hd : D≠[] := by
          rcases nonexceptional with h | h | h | h
          · exact h
          · exact False.elim (h hu)
          · omega
          · exact False.elim (hM h)
        have hdlen := List.length_pos_iff.mpr hd
        refine ⟨([d]++D)++M,by simp [hbudget] <;> omega,?_⟩
        intro v
        rcases out v (by simp [hu]) with ⟨x,hx,hb⟩ | ⟨x,hx,hb⟩
        · apply cover_of_mem_prefix
          exact cover_of_mem_suffix (xs:=[d]) hx (by simp) hb
        · exact cover_of_mem_suffix hx (by simp <;> omega) hb

-- The tiny 2-vertex and 4-vertex support cases are handled directly.
theorem dr_pair_only {A : V → V → Prop} {a b : V}
    (h : ∀ v, v=b ∨ Ball A 1 a v) : BurnCover A 2 := by
  refine ⟨[b,a],rfl,?_⟩; intro v
  rcases h v with h | h
  · exact ⟨⟨0,by simp⟩,h.symm⟩
  · exact ⟨⟨1,by simp⟩,h⟩

theorem dr_two_pairs {A : V → V → Prop} {a b c d x : V}
    (ha : Ball A 1 x a) (hb : Ball A 1 x b)
    (h : ∀ v, Ball A 1 a v ∨ Ball A 1 b v ∨ Ball A 1 c v ∨ v=d) : BurnCover A 3 := by
  apply cover_three x c d
  intro v
  rcases h v with h | h | h | h
  · exact Or.inr (Or.inr (ball_concat ha h))
  · exact Or.inr (Or.inr (ball_concat hb h))
  · exact Or.inr (Or.inl h)
  · exact Or.inl h

#print axioms ball_concat
#print axioms cover_extend
#print axioms two_hubs_near
#print axioms small_dominating_cell
#print axioms normal_roman_cover
#print axioms roman_minimal_independent
#print axioms roman_burning_minimal
#print axioms double_roman_schedule
#print axioms dr_pair_only
#print axioms dr_two_pairs
end RomanReview24
