import Std

namespace BorrowedCore4
abbrev W := List Bool

def Incomp (u v : W) : Prop := ¬ u <+: v ∧ ¬ v <+: u

def tag (a : Bool) (u : W) (d : Nat) : W := u ++ List.replicate d a

-- A proper core extension begins with g copies of the exterior letter, then its complement.
theorem unary_stop (a : Bool) (g d : Nat) (t z : W) (h : g < d) :
    Incomp (List.replicate d a ++ z) (List.replicate g a ++ (!a) :: t) := by
  induction g generalizing d with
  | zero =>
    cases d with
    | zero => omega
    | succ d => cases a <;> simp [Incomp, List.replicate_succ]
  | succ g ih =>
    cases d with
    | zero => omega
    | succ d =>
      have h' : g < d := by omega
      simpa [Incomp, List.replicate_succ] using ih d h'

theorem stopped_extension (a : Bool) (u v t : W) (g d e : Nat)
    (hv : v = u ++ List.replicate g a ++ (!a) :: t) (h : g < d) :
    Incomp (tag a u d) (tag a v e) := by
  subst v
  have H := unary_stop a g d (t ++ List.replicate e a) [] h
  simpa [tag, Incomp, List.append_assoc] using H

theorem insufficient_delimiter (a : Bool) (u v t : W) (g d e : Nat)
    (hv : v = u ++ List.replicate g a ++ (!a) :: t) (h : d ≤ g) :
    tag a u d <+: tag a v e := by
  subst v
  have hg : g = d + (g-d) := by omega
  refine ⟨List.replicate (g-d) a ++ (!a) :: t ++ List.replicate e a, ?_⟩
  have hr : List.replicate d a ++ List.replicate (g-d) a = List.replicate g a := by
    rw [List.replicate_append_replicate]
    congr 1
    omega
  simp only [tag, List.append_assoc]
  rw [← List.append_assoc (List.replicate d a), hr]

-- All comparable distinct cores are stopped by the shorter core's budget.
theorem tags_incomp {I : Type} (a : Bool) (u : I → W) (d : I → Nat)
    (_inj : Function.Injective u)
    (stop : ∀ i j, i ≠ j → u i <+: u j →
       ∃ g t, u j = u i ++ List.replicate g a ++ (!a) :: t ∧ g < d i) :
    ∀ i j, i ≠ j → Incomp (tag a (u i) (d i)) (tag a (u j) (d j)) := by
  intro i j hij
  have hcase : (u i <+: u j) ∨ (u j <+: u i) ∨ Incomp (u i) (u j) := by
    classical
    by_cases h : u i <+: u j
    · exact Or.inl h
    · by_cases h' : u j <+: u i
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr ⟨h,h'⟩)
  rcases hcase with h | h | h
  · obtain ⟨g,t,hv,hd⟩ := stop i j hij h
    exact stopped_extension a (u i) (u j) t g (d i) (d j) hv hd
  · obtain ⟨g,t,hv,hd⟩ := stop j i (Ne.symm hij) h
    exact And.symm (stopped_extension a (u j) (u i) t g (d j) (d i) hv hd)
  · constructor
    · intro hp
      exact (List.prefix_or_prefix_of_prefix ((List.prefix_append _ _).trans hp)
        (List.prefix_append _ _)).elim h.1 h.2
    · intro hp
      exact (List.prefix_or_prefix_of_prefix (List.prefix_append _ _)
        ((List.prefix_append _ _).trans hp)).elim h.1 h.2

-- Literal first-complement insertion.  The tag begins with that complement.
def inflate (a : Bool) (v : W) (i : Nat) (z : W) : W :=
  List.replicate i a ++ v ++ z

theorem first_diff (a : Bool) (u v : W) (i j : Nat)
    (hu : ∃ t, u = (!a) :: t) (hv : ∃ t, v = (!a) :: t) (h : i ≠ j) :
    Incomp (List.replicate i a ++ u) (List.replicate j a ++ v) := by
  obtain ⟨s,rfl⟩ := hu
  obtain ⟨t,rfl⟩ := hv
  rcases Nat.lt_or_gt_of_ne h with h | h
  · exact And.symm (unary_stop a i j s ((!a) :: t) h)
  · simpa using unary_stop a j i t ((!a) :: s) h

theorem inflate_distinct_tags (a : Bool) (u v z w : W) (i j : Nat)
    (hu : ∃ t, u = (!a) :: t) (hv : ∃ t, v = (!a) :: t)
    (h : Incomp u v) : Incomp (inflate a u i z) (inflate a v j w) := by
  by_cases he : i = j
  · subst j
    simp only [inflate, Incomp, List.append_assoc, List.prefix_append_right_inj]
    constructor
    · intro hp
      exact (List.prefix_or_prefix_of_prefix ((List.prefix_append _ _).trans hp)
        (List.prefix_append _ _)).elim h.1 h.2
    · intro hp
      exact (List.prefix_or_prefix_of_prefix (List.prefix_append _ _)
        ((List.prefix_append _ _).trans hp)).elim h.1 h.2
  · have hu' : ∃ t, u ++ z = (!a) :: t := by obtain ⟨t,rfl⟩ := hu; exact ⟨t++z,rfl⟩
    have hv' : ∃ t, v ++ w = (!a) :: t := by obtain ⟨t,rfl⟩ := hv; exact ⟨t++w,rfl⟩
    simpa [inflate,List.append_assoc] using first_diff a (u++z) (v++w) i j hu' hv' he

theorem inflate_same_tag (a : Bool) (v z w : W) (i j : Nat)
    (hv : ∃ t, v = (!a) :: t)
    (h : Incomp (inflate a [!a] i z) (inflate a [!a] j w)) :
    Incomp (inflate a v i z) (inflate a v j w) := by
  by_cases he : i = j
  · subst j
    simp only [inflate,Incomp,List.append_assoc,List.prefix_append_right_inj] at h ⊢
    simpa using h
  · have hz : ∃ t, v ++ z = (!a) :: t := by obtain ⟨t,rfl⟩ := hv; exact ⟨t++z,rfl⟩
    have hw : ∃ t, v ++ w = (!a) :: t := by obtain ⟨t,rfl⟩ := hv; exact ⟨t++w,rfl⟩
    simpa [inflate,List.append_assoc] using first_diff a (v++z) (v++w) i j hz hw he

theorem inflate_marker (a : Bool) (v z : W) (i m : Nat)
    (hv : ∃ t, v = (!a) :: t) (h : i < m) :
    Incomp (List.replicate m a) (inflate a v i z) := by
  obtain ⟨t,rfl⟩ := hv
  simpa [inflate,List.append_assoc] using unary_stop a i m (t++z) [] h

-- Transfer UD through an arbitrary fixed substitution, requiring injectivity only on source factors.
def UD (C : W → Prop) : Prop := ∀ xs ys : List W,
    (∀ x ∈ xs, C x) → (∀ y ∈ ys, C y) → xs.flatten = ys.flatten → xs = ys

def morph (a : Bool) (v : W) (w : W) : W := w.flatMap (fun x => if x = a then [a] else v)

theorem morph_append (a : Bool) (v x y : W) : morph a v (x++y) = morph a v x ++ morph a v y := by
  simp [morph,List.flatMap_append]

theorem morph_flatten (a : Bool) (v : W) (xs : List W) :
    morph a v xs.flatten = (xs.map (morph a v)).flatten := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.flatten_cons,morph_append,ih]

theorem map_eq_of_inj_on {D : W → Prop} (f : W → W)
    (hinj : ∀ x y, D x → D y → f x = f y → x = y) (xs ys : List W)
    (hx : ∀ x ∈ xs, D x) (hy : ∀ y ∈ ys, D y) (h : xs.map f = ys.map f) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have hxy : f x = f y ∧ xs.map f = ys.map f := by simpa using h
      have he := hinj x y (hx x (by simp)) (hy y (by simp)) hxy.1
      subst y
      have ht := ih ys (fun z hz => hx z (by simp [hz])) (fun z hz => hy z (by simp [hz])) hxy.2
      simp [ht]

theorem slice_ud (a : Bool) (v : W) (C D : W → Prop) (hC : UD C)
    (hm : ∀ x, D x → C (morph a v x))
    (hinj : ∀ x y, D x → D y → morph a v x = morph a v y → x = y) : UD D := by
  intro xs ys hx hy he
  apply map_eq_of_inj_on (morph a v) hinj xs ys hx hy
  apply hC
  · intro x hx'; obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hx'; exact hm w (hx w hw)
  · intro y hy'; obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hy'; exact hm w (hy w hw)
  · rw [← morph_flatten, ← morph_flatten, he]

-- Exact length and heavy-letter multiplicative shift for first-complement insertion.
def weight (w : W) : Nat := 2 ^ w.count true

theorem inflate_length (a : Bool) (v z : W) (i : Nat) :
    (inflate a v i z).length + 1 = (inflate a [!a] i z).length + v.length := by
  simp [inflate]; omega

theorem inflate_count (a c : Bool) (v z : W) (i : Nat) :
    (inflate a v i z).count c + ([!a] : W).count c =
      (inflate a [!a] i z).count c + v.count c := by
  cases a <;> cases c <;> simp [inflate,List.count_append] <;> omega

theorem inflate_weight (a : Bool) (v z : W) (i : Nat) :
    weight (inflate a v i z) * weight [!a] = weight (inflate a [!a] i z) * weight v := by
  simp only [weight, ← Nat.pow_add]
  rw [inflate_count]

-- Absorbing fixed exteriors changes no source Parikh profile.
def row (a : Bool) (u : W) (i j : Nat) : W :=
  List.replicate i a ++ u ++ List.replicate j a

theorem absorb_count (a c : Bool) (u : W) (i j l r : Nat)
    (hl : l ≤ i) (hr : r ≤ j) :
    (row a u i j).count c = (row a (tag a u (l+r)) (i-l) (j-r)).count c := by
  cases a <;> cases c <;> simp [row,tag,List.count_append,List.count_replicate] <;> omega

theorem absorb_length (a : Bool) (u : W) (i j l r : Nat)
    (hl : l ≤ i) (hr : r ≤ j) :
    (row a u i j).length = (row a (tag a u (l+r)) (i-l) (j-r)).length := by
  simp [row,tag]; omega

theorem row_inj (a : Bool) (u : W) (hu : ∃ t, u = (!a) :: t)
    (i j k l : Nat) (he : row a u i j = row a u k l) : i = k ∧ j = l := by
  have hik : i = k := by
    by_cases h : i = k
    · exact h
    · exfalso
      have H := first_diff a (u ++ List.replicate j a) (u ++ List.replicate l a) i k
        (by obtain ⟨t,rfl⟩ := hu; exact ⟨t++List.replicate j a,rfl⟩)
        (by obtain ⟨t,rfl⟩ := hu; exact ⟨t++List.replicate l a,rfl⟩) h
      have he' : List.replicate i a ++ (u ++ List.replicate j a) =
          List.replicate k a ++ (u ++ List.replicate l a) := by simpa [row,List.append_assoc] using he
      rw [he'] at H
      exact H.1 (List.prefix_refl _)
  have hn := congrArg List.length he
  simp [row] at hn
  exact ⟨hik,by omega⟩

-- A positive-b source cannot coincide with the pure marker.  Here `a` is the exterior letter.
theorem row_not_marker (a : Bool) (u : W) (hu : ∃ t, u = (!a) :: t) (i j m : Nat) :
    row a u i j ≠ List.replicate m a := by
  intro he
  obtain ⟨t,rfl⟩ := hu
  have hc := congrArg (List.count (!a)) he
  cases a <;> simp [row,List.count_append,List.count_replicate] at hc <;> omega

#print axioms stopped_extension
#print axioms insufficient_delimiter
#print axioms tags_incomp
#print axioms inflate_distinct_tags
#print axioms inflate_same_tag
#print axioms inflate_marker
#print axioms slice_ud
#print axioms inflate_length
#print axioms inflate_count
#print axioms inflate_weight
#print axioms absorb_count
#print axioms absorb_length
#print axioms row_inj
#print axioms row_not_marker
end BorrowedCore4
