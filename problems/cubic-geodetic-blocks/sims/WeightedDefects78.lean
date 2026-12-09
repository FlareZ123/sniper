import Std

namespace WeightedDefects78

-- A true colour denotes a contracted triangle, false an ordinary vertex.
def oo (a b : Bool) : Nat := if !a && !b then 1 else 0
def wt (a b : Bool) : Nat := if !a && !b then 2 else 3

def countOO (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => oo a b + countOO b bs

def weight (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => wt a b + weight b bs

def lastColor (a : Bool) : List Bool → Bool
  | [] => a
  | b :: bs => lastColor b bs

def noTT (a : Bool) : List Bool → Prop
  | [] => True
  | b :: bs => (¬ (a = true ∧ b = true)) ∧ noTT b bs

def aligned (a : Bool) (p : Nat) : List Bool → Prop
  | [] => a = true → p % 6 = 0
  | b :: bs => (a = true → p % 6 = 0) ∧ aligned b (p + wt a b) bs

def consecutiveOO (a : Bool) : List Bool → Prop
  | [] => False
  | [_] => False
  | b :: c :: cs => (a = false ∧ b = false ∧ c = false) ∨ consecutiveOO b (c :: cs)

def flips (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => (if a = b then 0 else 1) + flips b bs

theorem weight_count (a : Bool) (xs : List Bool) :
    weight a xs + countOO a xs = 3 * xs.length := by
  induction xs generalizing a with
  | nil => simp [weight, countOO]
  | cons b bs ih =>
    have h := ih b
    cases a <;> cases b <;> simp [weight, countOO, wt, oo] at * <;> omega

theorem weight_flips (a : Bool) (xs : List Bool) (h : noTT a xs) :
    weight a xs = 3 * flips a xs + 2 * countOO a xs := by
  induction xs generalizing a with
  | nil => simp [weight, flips, countOO]
  | cons b bs ih =>
    have h' := (show (¬ (a = true ∧ b = true)) ∧ noTT b bs from h)
    have hrec := ih b h'.2
    cases a <;> cases b <;> simp [weight, flips, countOO, wt, oo] at * <;> omega

theorem flip_parity (a : Bool) (xs : List Bool) :
    flips a xs % 2 = if a = lastColor a xs then 0 else 1 := by
  induction xs generalizing a with
  | nil => simp [flips, lastColor]
  | cons b bs ih =>
    cases a <;> cases b
    · simpa [flips, lastColor] using ih false
    · have h := ih true
      cases he : lastColor true bs <;> simp [flips,lastColor,he] at h ⊢ <;> omega
    · have h := ih false
      cases he : lastColor false bs <;> simp [flips,lastColor,he] at h ⊢ <;> omega
    · simpa [flips, lastColor] using ih true

theorem triangle_prefix_count (xs : List Bool) (h : noTT true xs)
    (hend : lastColor true xs = true) (halign : weight true xs % 6 = 0) :
    countOO true xs % 3 = 0 := by
  have hw := weight_flips true xs h
  have hf := flip_parity true xs
  have he : true = lastColor true xs := hend.symm
  rw [ite_eq_left he] at hf
  omega

theorem arm_residue (a : Bool) (xs : List Bool) :
    (weight a xs + countOO a xs) % 3 = 0 := by
  rw [weight_count]
  omega

theorem aligned_head (a : Bool) (p : Nat) (xs : List Bool)
    (h : aligned a p xs) (ha : a = true) : p % 6 = 0 := by
  cases xs with
  | nil => exact h ha
  | cons _ _ => exact h.1 ha

-- The first OO edge of an aligned path must be followed by another OO
-- edge, unless it is the very last edge. In particular three OO edges
-- force a shared ordinary vertex. This is proved for every list length.
theorem aligned_two_defects (a : Bool) (p : Nat) (xs : List Bool)
    (ha : noTT a xs) (hb : aligned a p xs)
    (hstart : if a then p % 6 = 0 else p % 6 = 3)
    (hc : 2 ≤ countOO a xs) : consecutiveOO a xs := by
  induction xs generalizing a p with
  | nil => simp [countOO] at hc
  | cons b bs ih =>
    have ha' := (show (¬ (a = true ∧ b = true)) ∧ noTT b bs from ha)
    have hb' := (show (a = true → p % 6 = 0) ∧ aligned b (p + wt a b) bs from hb)
    cases a <;> cases b
    · -- We just traversed an OO edge: p+2 has residue 5. A following
      -- triangle would be at residue 2, forbidden by alignment.
      cases bs with
      | nil => simp [countOO, oo] at hc
      | cons c cs =>
        cases c
        · exact Or.inl ⟨rfl,rfl,rfl⟩
        · have hz := aligned_head true (p + wt false false + wt false true) cs
            hb'.2.2 rfl
          simp [wt] at hz hstart
          omega
    · -- O -> T, no defect, clean alternating phase.
      have hc' : 2 ≤ countOO true bs := by simpa [countOO, oo] using hc
      have hp' : (p + wt false true) % 6 = 0 := by simp [wt] at *; omega
      have h := ih true (p + wt false true) ha'.2 hb'.2 (by simpa using hp') hc'
      cases bs with
      | nil => simp [consecutiveOO] at h
      | cons c cs => exact Or.inr h
    · -- T -> O, no defect, clean alternating phase.
      have hc' : 2 ≤ countOO false bs := by simpa [countOO, oo] using hc
      have hp' : (p + wt true false) % 6 = 3 := by simp [wt] at *; omega
      have h := ih false (p + wt true false) ha'.2 hb'.2 (by simpa using hp') hc'
      cases bs with
      | nil => simp [consecutiveOO] at h
      | cons c cs => exact Or.inr h
    · exact False.elim (ha'.1 ⟨rfl,rfl⟩)

-- If a three-arm theta is isometric, no interior point on its unused arm
-- can lie on a shortest path between internal antipodal points on the
-- other two arms. The four possible choices of endpoint route are checked
-- universally, not by a finite graph census.
theorem third_arm_exclusion (L s t : Nat)
    (hs : 0 < s) (hs' : s < L) (ht : 0 < t) (ht' : t < L) :
    L < min (s + t) ((L-s) + (L-t)) +
      min ((L-s) + t) (s + (L-t)) := by
  simp only [Nat.min_def]
  split <;> split <;> omega

-- Three edge-disjoint equal-weight arms can use at most three OO edges.
-- Their defect counts have a common residue mod 3.
theorem three_arm_residue (L a b c : Nat)
    (ha : (L+a)%3=0) (hb : (L+b)%3=0) (hc : (L+c)%3=0)
    (hcap : a+b+c ≤ 3) :
    L%3 = 0 ∧ ((a=0 ∧ b=0 ∧ c=0) ∨
      (a=3 ∧ b=0 ∧ c=0) ∨ (a=0 ∧ b=3 ∧ c=0) ∨ (a=0 ∧ b=0 ∧ c=3)) ∨
    L%3 = 2 ∧ a=1 ∧ b=1 ∧ c=1 := by omega

theorem residue_two_impossible (L a b c d : Nat)
    (ha : (L+a)%3=0) (hb : (L+b)%3=0) (hc : (L+c)%3=0)
    (hd : (L+d)%3=0) (hcap : a+b+c+d ≤ 3) : L%3=0 := by omega

-- An arm of residue 2 uses one defect when the total cap is three.
-- Unless L=5, it must have an internal contracted triangle.
def anyTri : List Bool → Prop
  | [] => False
  | b::bs => b=true ∨ anyTri bs

theorem ordinary_tail (xs : List Bool) (h : ¬ anyTri xs) :
    weight false xs = 2 * xs.length ∧ countOO false xs = xs.length := by
  induction xs with
  | nil => simp [weight,countOO]
  | cons b bs ih =>
    simp [anyTri] at h
    have hb : b = false := by cases b <;> simp_all
    subst b
    have hrec := ih h.2
    simp [weight,countOO,wt,oo] at *
    omega

theorem triangle_free_arm (xs : List Bool) (h : ¬ anyTri xs)
    (hne : xs ≠ []) (hc : countOO true xs = 1) : weight true xs = 5 := by
  cases xs with
  | nil => contradiction
  | cons b bs =>
    simp [anyTri] at h
    have hb : b=false := by cases b <;> simp_all
    subst b
    have hw := ordinary_tail bs h.2
    simp [weight,countOO,wt,oo] at *
    omega

-- Pure alternating arms started at a triangle have triangle coordinates
-- congruent to 0 and ordinary coordinates congruent to 3 modulo six.
theorem pure_phase (a : Bool) (xs : List Bool) (h : noTT a xs)
    (ho : countOO a xs = 0) :
    weight a xs % 6 = if a = lastColor a xs then 0 else 3 := by
  have hw := weight_flips a xs h
  have hf := flip_parity a xs
  by_cases he : a = lastColor a xs
  · rw [ite_eq_left he] at hf ⊢
    omega
  · rw [ite_eq_right he] at hf ⊢
    omega

-- General reachability closure used in the pure-cycle propagation step.
inductive Reach {V : Type} (adj : V → V → Prop) : V → V → Prop
  | refl (v) : Reach adj v v
  | step {u v w} : Reach adj u v → adj v w → Reach adj u w

theorem closed_reach {V : Type} {adj : V → V → Prop} (S : V → Prop)
    (hclosed : ∀ u v, S u → adj u v → S v)
    {u v} (hu : S u) (hr : Reach adj u v) : S v := by
  induction hr with
  | refl => exact hu
  | step _ he ih => exact hclosed _ _ ih he

-- Literal undirected edge occurrence in a vertex list; no graph-library
-- abstraction is needed for the final simple-path contradiction.
def Uses {V : Type} (x y : V) : List V → Prop
  | [] => False
  | [_] => False
  | a::b::bs => ((a=x ∧ b=y) ∨ (a=y ∧ b=x)) ∨ Uses x y (b::bs)

theorem uses_mem {V : Type} {x y : V} {xs : List V} (h : Uses x y xs) :
    x ∈ xs ∧ y ∈ xs := by
  induction xs with
  | nil => contradiction
  | cons a as ih =>
    cases as with
    | nil => contradiction
    | cons b bs =>
      rcases h with (h|h)|h
      · obtain ⟨rfl,rfl⟩ := h; simp
      · obtain ⟨rfl,rfl⟩ := h; simp
      · obtain ⟨hx,hy⟩ := ih h
        exact ⟨List.mem_cons_of_mem _ hx,List.mem_cons_of_mem _ hy⟩

theorem uses_after_entry {V : Type} {a u v : V} {xs : List V}
    (hn : (a::u::xs).Nodup) (hva : v ≠ a) (huv : u ≠ v)
    (h : Uses u v (a::u::xs)) : ∃ rest, xs = v::rest := by
  have hnu : (u::xs).Nodup := (List.nodup_cons.mp hn).2
  have hnot : u ∉ xs := (List.nodup_cons.mp hnu).1
  have hau : a ≠ u := by
    intro he; subst a
    exact (List.nodup_cons.mp hn).1 (by simp)
  rcases h with (h|h)|h
  · exact False.elim (hau h.1)
  · exact False.elim (hva h.1.symm)
  · cases xs with
    | nil => contradiction
    | cons b bs =>
      rcases h with (h|h)|h
      · exact ⟨bs,by rw [h.2]⟩
      · exact False.elim (huv h.1)
      · exact False.elim (hnot (uses_mem h).1)

theorem no_two_after_entry {V : Type} {a u v w : V} {xs : List V}
    (hn : (a::u::xs).Nodup) (hva : v ≠ a) (hwa : w ≠ a)
    (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    (hv : Uses u v (a::u::xs)) (hw : Uses u w (a::u::xs)) : False := by
  obtain ⟨r,hr⟩ := uses_after_entry hn hva huv hv
  obtain ⟨s,hs⟩ := uses_after_entry hn hwa huw hw
  rw [hr] at hs
  exact hvw (List.cons.inj hs).1

-- A path with a known internal triple cannot also use a third incident
-- edge there. The prefix argument checks arbitrary positions.
theorem only_two_at_internal {V : Type} {a u b v : V}
    (pre post : List V) (hn : (pre ++ a::u::b::post).Nodup)
    (hva : v ≠ a) (hvb : v ≠ b) (huv : u ≠ v)
    (h : Uses u v (pre ++ a::u::b::post)) : False := by
  induction pre with
  | nil =>
    obtain ⟨rest,he⟩ := uses_after_entry hn hva huv h
    exact hvb (List.cons.inj he).1.symm
  | cons c cs ih =>
    have ht : (cs ++ a::u::b::post).Nodup := (List.nodup_cons.mp hn).2
    have hnc : c ≠ u := by
      intro he; subst c
      exact (List.nodup_cons.mp hn).1 (by simp)
    cases cs with
    | nil =>
      rcases h with (h|h)|h
      · exact hnc h.1
      · have hau : a ≠ u := by
          intro he; subst a
          exact (List.nodup_cons.mp ht).1 (by simp)
        exact hau h.2
      · exact ih ht h
    | cons d ds =>
      rcases h with (h|h)|h
      · exact hnc h.1
      · have hd : d ≠ u := by
          intro he; subst d
          exact (List.nodup_cons.mp ht).1 (by simp)
        exact hd h.2
      · exact ih ht h

#print axioms weight_count
#print axioms weight_flips
#print axioms flip_parity
#print axioms triangle_prefix_count
#print axioms aligned_two_defects
#print axioms third_arm_exclusion
#print axioms three_arm_residue
#print axioms residue_two_impossible
#print axioms triangle_free_arm
#print axioms pure_phase
#print axioms closed_reach
#print axioms uses_mem
#print axioms no_two_after_entry
#print axioms only_two_at_internal
end WeightedDefects78
