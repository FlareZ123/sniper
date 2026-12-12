import Std

namespace ParityCode36

-- All operations below are over the actual binary tournament adjacency matrix.
def xsum (l : List α) (f : α → Bool) : Bool :=
  match l with
  | [] => false
  | a :: as => f a ^^ xsum as f

@[simp] theorem xsum_nil (f : α → Bool) : xsum [] f = false := rfl
@[simp] theorem xsum_cons (a : α) (l : List α) (f : α → Bool) :
    xsum (a :: l) f = (f a ^^ xsum l f) := rfl

theorem xsum_congr (l : List α) (f g : α → Bool)
    (h : ∀ a ∈ l, f a = g a) : xsum l f = xsum l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [xsum_cons]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]

theorem xor_four (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem xsum_xor (l : List α) (f g : α → Bool) :
    xsum l (fun i => f i ^^ g i) = (xsum l f ^^ xsum l g) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [xsum_cons, ih]
    exact xor_four _ _ _ _

theorem xsum_and (l : List α) (c : Bool) (f : α → Bool) :
    xsum l (fun i => c && f i) = (c && xsum l f) := by
  induction l with
  | nil => cases c <;> rfl
  | cons a l ih =>
    simp only [xsum_cons, ih, Bool.and_xor_distrib_left]

theorem xsum_and_right (l : List α) (c : Bool) (f : α → Bool) :
    xsum l (fun i => f i && c) = (xsum l f && c) := by
  simp only [Bool.and_comm _ c, xsum_and]

@[simp] theorem xsum_false (l : List α) : xsum l (fun _ => false) = false := by
  induction l <;> simp_all

theorem xsum_swap (l : List α) (r : List β) (f : α → β → Bool) :
    xsum l (fun i => xsum r (f i)) = xsum r (fun j => xsum l (fun i => f i j)) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [xsum_cons, ih, xsum_xor]

def row (l : List α) (A : α → α → Bool) (x : α → Bool) (i : α) : Bool :=
  xsum l (fun j => A i j && x j)

def dot (l : List α) (x y : α → Bool) : Bool := xsum l (fun i => x i && y i)

def left (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) (i : α) : Bool :=
  row l A x i ^^ c

def right (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) (i : α) : Bool :=
  left l A x c i ^^ x i

theorem recover (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) (i : α) :
    (left l A x c i ^^ right l A x c i) = x i := by
  unfold right
  cases left l A x c i <;> cases x i <;> decide

theorem row_add (l : List α) (A : α → α → Bool) (x y : α → Bool) (i : α) :
    row l A (fun j => x j ^^ y j) i = (row l A x i ^^ row l A y i) := by
  simp only [row, Bool.and_xor_distrib_left, xsum_xor]

theorem affine_left_difference (l : List α) (A : α → α → Bool)
    (x y : α → Bool) (c : Bool) (i : α) :
    (left l A x c i ^^ left l A y c i) = left l A (fun j => x j ^^ y j) false i := by
  simp only [left, row_add, Bool.xor_false]
  cases row l A x i <;> cases row l A y i <;> cases c <;> decide

theorem affine_right_difference (l : List α) (A : α → α → Bool)
    (x y : α → Bool) (c : Bool) (i : α) :
    (right l A x c i ^^ right l A y c i) = right l A (fun j => x j ^^ y j) false i := by
  unfold right
  rw [xor_four (left l A x c i) (x i) (left l A y c i) (y i), affine_left_difference]

theorem same_parity_difference (l : List α) (x y : α → Bool)
    (h : xsum l x = xsum l y) : xsum l (fun i => x i ^^ y i) = false := by
  rw [xsum_xor, h]
  cases xsum l y <;> decide

theorem local_dot (a b x y : Bool) :
    ((a && b) ^^ ((a ^^ x) && (b ^^ y))) =
      (((a && y) ^^ (x && b)) ^^ (x && y)) := by
  cases a <;> cases b <;> cases x <;> cases y <;> decide

theorem row_dot_transpose (l : List α) (A : α → α → Bool) (x y : α → Bool) :
    dot l (row l A x) y = xsum l (fun i => xsum l (fun j => A j i && (x i && y j))) := by
  unfold dot row
  simp only [← xsum_and_right]
  rw [xsum_swap]
  apply xsum_congr
  intro i hi
  apply xsum_congr
  intro j hj
  simp [Bool.and_assoc]

theorem row_dot_direct (l : List α) (A : α → α → Bool) (x y : α → Bool) :
    dot l x (row l A y) = xsum l (fun i => xsum l (fun j => A i j && (x i && y j))) := by
  unfold dot row
  simp only [← xsum_and]
  apply xsum_congr
  intro i hi
  apply xsum_congr
  intro j hj
  cases A i j <;> cases x i <;> cases y j <;> decide

theorem xsum_delta [DecidableEq α] (l : List α) (i : α) (f : α → Bool)
    (hn : l.Nodup) : xsum l (fun j => decide (i = j) && f j) = (decide (i ∈ l) && f i) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    simp only [xsum_cons, ih hn.2]
    by_cases h : i = a
    · subst a
      simp [hn.1]
    · simp [h, List.mem_cons]

theorem dot_delta [DecidableEq α] (l : List α) (x y : α → Bool) (hn : l.Nodup) :
    dot l x y = xsum l (fun i => xsum l (fun j => decide (i = j) && (x i && y j))) := by
  unfold dot
  apply xsum_congr
  intro i hi
  rw [xsum_delta l i (fun j => x i && y j) hn]
  simp [hi]

-- The codeword is literally (A*x, (A+I)*x), not a surrogate model.
theorem code_dot [DecidableEq α] (l : List α) (A : α → α → Bool) (x y : α → Bool)
    (hn : l.Nodup)
    (hd : ∀ i ∈ l, A i i = false)
    (hs : ∀ i ∈ l, ∀ j ∈ l, i ≠ j → (A i j ^^ A j i) = true) :
    (dot l (left l A x false) (left l A y false) ^^
      dot l (right l A x false) (right l A y false)) =
      (xsum l x && xsum l y) := by
  have hLocal : (dot l (left l A x false) (left l A y false) ^^
      dot l (right l A x false) (right l A y false)) =
        ((dot l (row l A x) y ^^ dot l x (row l A y)) ^^ dot l x y) := by
    unfold dot
    rw [← xsum_xor, ← xsum_xor, ← xsum_xor]
    apply xsum_congr
    intro i hi
    simp only [left, right, Bool.xor_false]
    exact local_dot _ _ _ _
  rw [hLocal, row_dot_transpose, row_dot_direct, dot_delta l x y hn]
  rw [← xsum_xor, ← xsum_xor]
  have hDouble : xsum l (fun i =>
      ((xsum l (fun j => A j i && (x i && y j)) ^^
        xsum l (fun j => A i j && (x i && y j))) ^^
        xsum l (fun j => decide (i = j) && (x i && y j)))) =
        xsum l (fun i => xsum l (fun j => x i && y j)) := by
    apply xsum_congr
    intro i hi
    rw [← xsum_xor, ← xsum_xor]
    apply xsum_congr
    intro j hj
    by_cases hij : i = j
    · subst j
      simp [hd i hi]
    · have h := hs i hi j hj hij
      cases ha : A i j <;> cases hb : A j i <;> simp [ha, hb] at h <;>
        simp [ha, hb, hij]
  rw [hDouble]
  simp only [xsum_and, xsum_and_right]

theorem code_self_orthogonal [DecidableEq α] (l : List α) (A : α → α → Bool) (x y : α → Bool)
    (hn : l.Nodup) (hd : ∀ i ∈ l, A i i = false)
    (hs : ∀ i ∈ l, ∀ j ∈ l, i ≠ j → (A i j ^^ A j i) = true)
    (hx : xsum l x = false) (hy : xsum l y = false) :
    (dot l (left l A x false) (left l A y false) ^^
      dot l (right l A x false) (right l A y false)) = false := by
  rw [code_dot l A x y hn hd hs, hx, hy]
  rfl

def bit (b : Bool) : Nat := if b then 1 else 0

def weight (l : List α) (x : α → Bool) : Nat := (l.map (fun i => bit (x i))).sum

def mismatch (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) : α → Bool :=
  fun i => !x i && left l A x c i

def extOK (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) : Prop :=
  ∀ i ∈ l, x i = false → row l A x i = c

theorem local_weight (a x : Bool) :
    bit a + bit (a ^^ x) = bit x + 2 * bit (!x && a) := by
  cases a <;> cases x <;> decide

theorem weight_sum_identity (l : List α) (a x : α → Bool) :
    weight l a + weight l (fun i => a i ^^ x i) =
      weight l x + 2 * weight l (fun i => !x i && a i) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    have h := local_weight (a i) (x i)
    change bit (a i) + weight l a + (bit (a i ^^ x i) + weight l (fun i => a i ^^ x i)) =
      bit (x i) + weight l x + 2 * (bit (!x i && a i) + weight l (fun i => !x i && a i))
    omega

theorem code_weight (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) :
    weight l (left l A x c) + weight l (right l A x c) =
      weight l x + 2 * weight l (mismatch l A x c) := by
  exact weight_sum_identity l (left l A x c) x

theorem weight_zero_iff (l : List α) (f : α → Bool) :
    weight l f = 0 ↔ ∀ i ∈ l, f i = false := by
  induction l with
  | nil => simp [weight]
  | cons i l ih =>
    simp only [weight, List.map_cons, List.sum_cons] at *
    rw [Nat.add_eq_zero_iff, ih]
    have hb : bit (f i) = 0 ↔ f i = false := by cases f i <;> decide
    rw [hb]
    simp

theorem external_iff_weight (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) :
    extOK l A x c ↔ weight l (left l A x c) + weight l (right l A x c) = weight l x := by
  rw [code_weight]
  have hz : weight l x + 2 * weight l (mismatch l A x c) = weight l x ↔
      weight l (mismatch l A x c) = 0 := by omega
  rw [hz, weight_zero_iff]
  unfold extOK mismatch left
  constructor
  · intro h i hi
    cases hx : x i
    · simp [hx, h i hi hx]
    · simp [hx]
  · intro h i hi hx
    specialize h i hi
    simp [hx] at h
    exact h

#print axioms recover
#print axioms row_add
#print axioms affine_left_difference
#print axioms affine_right_difference
#print axioms same_parity_difference
#print axioms code_dot
#print axioms code_self_orthogonal
#print axioms code_weight
#print axioms external_iff_weight


-- A binary linear subspace, without using mathlib or an assumed rank oracle.
def Linear (C : (α → Bool) → Prop) : Prop :=
  C (fun _ => false) ∧ ∀ x y, C x → C y → C (fun i => x i ^^ y i)

def Onto (C : (α → Bool) → Prop) (I : List α) : Prop :=
  ∀ f : α → Bool, ∃ x, C x ∧ ∀ i ∈ I, x i = f i

def Detect (C : (α → Bool) → Prop) (I L : List α) : Prop :=
  ∀ x, C x → (∀ i ∈ I, x i = false) → ∀ i ∈ L, x i = false

-- Greedy coordinate elimination: projection to a maximal independent set
-- is onto, and its zero fibre is zero on all given coordinates.
theorem information_set (C : (α → Bool) → Prop) (hc : Linear C) (L : List α) :
    ∃ I : List α, I.Sublist L ∧ Onto C I ∧ Detect C I L := by
  classical
  induction L with
  | nil =>
    exact ⟨[], List.Sublist.refl [], fun f => ⟨fun _ => false, hc.1, by simp⟩, by simp [Detect]⟩
  | cons a L ih =>
    obtain ⟨I, sub, onto, det⟩ := ih
    by_cases h : ∃ z, C z ∧ (∀ i ∈ I, z i = false) ∧ z a = true
    · obtain ⟨z, hz, hzI, hza⟩ := h
      refine ⟨a :: I, sub.cons_cons a, ?_, ?_⟩
      · intro f
        obtain ⟨x, hx, hxI⟩ := onto f
        by_cases ha : x a = f a
        · refine ⟨x, hx, ?_⟩
          intro i hi
          rcases List.mem_cons.mp hi with hia | hi
          · simpa [hia] using ha
          · exact hxI i hi
        · refine ⟨fun i => x i ^^ z i, hc.2 x z hx hz, ?_⟩
          intro i hi
          rcases List.mem_cons.mp hi with rfl | hi
          · change (x i ^^ z i) = f i
            rw [hza]
            cases hx' : x i <;> cases hf' : f i <;> simp_all
          · simp [hxI i hi, hzI i hi]
      · intro x hx hx0 i hi
        rcases List.mem_cons.mp hi with rfl | hi
        · exact hx0 i (by simp)
        · exact det x hx (fun i hi => hx0 i (by simp [hi])) i hi
    · refine ⟨I, sub.cons a, onto, ?_⟩
      intro x hx hx0 i hi
      rcases List.mem_cons.mp hi with rfl | hi
      · cases ha : x i
        · rfl
        · exact False.elim (h ⟨x, hx, hx0, ha⟩)
      · exact det x hx hx0 i hi

-- Agreement on information coordinates detects equality on the whole list.
theorem detect_eq (C : (α → Bool) → Prop) (hc : Linear C) (I L : List α)
    (det : Detect C I L) (x y : α → Bool) (hx : C x) (hy : C y)
    (he : ∀ i ∈ I, x i = y i) : ∀ i ∈ L, x i = y i := by
  have hz : ∀ i ∈ I, (x i ^^ y i) = false := by
    intro i hi
    rw [he i hi]
    cases y i <;> rfl
  intro i hi
  have h := det (fun i => x i ^^ y i) (hc.2 x y hx hy) hz i hi
  cases hxi : x i <;> cases hyi : y i <;> simp_all

-- Self-orthogonality forces the complementary coordinate projection to be
-- injective: an isolated nonzero coordinate is detected using onto-ness.
theorem complement_detect [DecidableEq α] (C : (α → Bool) → Prop)
    (L I : List α) (nd : L.Nodup) (sub : I.Sublist L) (onto : Onto C I)
    (orth : ∀ x y, C x → C y → dot L x y = false) :
    Detect C (L.filter (fun i => !decide (i ∈ I))) L := by
  intro x hx hx0 i hi
  by_cases hI : i ∈ I
  · obtain ⟨y, hy, hyI⟩ := onto (fun j => decide (i = j))
    have hsum : dot L x y = x i := by
      unfold dot
      have he : xsum L (fun j => x j && y j) = xsum L (fun j => decide (i = j) && x i) := by
        apply xsum_congr
        intro j hj
        by_cases hjI : j ∈ I
        · rw [hyI j hjI]
          by_cases hji : i = j
          · subst j; simp
          · simp [hji]
        · have hz := hx0 j (List.mem_filter.mpr ⟨hj, by simp [hjI]⟩)
          have hji : i ≠ j := by intro h; exact hjI (h ▸ hI)
          simp [hz, hji]
      rw [he, xsum_delta L i (fun _ => x i) nd]
      simp [hi]
    exact hsum.symm.trans (orth x y hx hy)
  · exact hx0 i (List.mem_filter.mpr ⟨hi, by simp [hI]⟩)

theorem disjoint_information_sets [DecidableEq α] (C : (α → Bool) → Prop)
    (hc : Linear C) (L : List α) (nd : L.Nodup)
    (orth : ∀ x y, C x → C y → dot L x y = false) :
    ∃ I J : List α, I.Sublist L ∧ J.Sublist L ∧
      (∀ i ∈ I, i ∉ J) ∧ Onto C I ∧ Onto C J ∧ Detect C I L ∧ Detect C J L := by
  obtain ⟨I, hI, oI, dI⟩ := information_set C hc L
  let R := L.filter (fun i => !decide (i ∈ I))
  obtain ⟨J, hJ, oJ, dJ⟩ := information_set C hc R
  have dr : Detect C R L := complement_detect C L I nd hI oI orth
  refine ⟨I, J, hI, hJ.trans (List.filter_sublist), ?_, oI, oJ, dI, ?_⟩
  · intro i hi hj
    have hm := List.mem_filter.mp (hJ.subset hj)
    simp [R, hi] at hm
  · intro x hx hx0
    exact dr x hx (dJ x hx hx0)

#print axioms information_set
#print axioms detect_eq
#print axioms complement_detect
#print axioms disjoint_information_sets


-- Encode the two blocks as one actual coordinate list.
def coords (l : List α) : List (Bool × α) :=
  l.map (fun i => (false,i)) ++ l.map (fun i => (true,i))

def word (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) : Bool × α → Bool :=
  fun z => if z.1 then right l A x c z.2 else left l A x c z.2

def graphCode (l : List α) (A : α → α → Bool) : ((Bool × α) → Bool) → Prop :=
  fun z => ∃ x : α → Bool, xsum l x = false ∧ z = word l A x false

theorem xsum_append (l r : List α) (f : α → Bool) :
    xsum (l ++ r) f = (xsum l f ^^ xsum r f) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.cons_append, xsum_cons, ih]
    cases f a <;> cases xsum l f <;> cases xsum r f <;> decide

theorem xsum_map (l : List α) (g : α → β) (f : β → Bool) :
    xsum (l.map g) f = xsum l (fun i => f (g i)) := by
  induction l <;> simp_all

theorem coords_nodup (l : List α) (nd : l.Nodup) : (coords l).Nodup := by
  unfold coords
  rw [List.nodup_append]
  constructor
  · rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    apply nd.imp
    intro a b h he
    exact h (congrArg Prod.snd he)
  constructor
  · rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    apply nd.imp
    intro a b h he
    exact h (congrArg Prod.snd he)
  · intro a ha b hb h
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp ha
    obtain ⟨j, hj, hj'⟩ := List.mem_map.mp hb
    subst b
    cases hj'

theorem coords_mem (l : List α) (z : Bool × α) : z ∈ coords l ↔ z.2 ∈ l := by
  rcases z with ⟨b,i⟩
  cases b <;> simp [coords, List.mem_map]

theorem graph_linear (l : List α) (A : α → α → Bool) : Linear (graphCode l A) := by
  constructor
  · refine ⟨fun _ => false, by simp, ?_⟩
    funext z
    rcases z with ⟨b,i⟩
    cases b <;> simp [word, left, right, row]
  · intro z w hz hw
    obtain ⟨x, hx, rfl⟩ := hz
    obtain ⟨y, hy, rfl⟩ := hw
    refine ⟨fun i => x i ^^ y i, by simp [xsum_xor,hx,hy], ?_⟩
    funext q
    rcases q with ⟨b,i⟩
    cases b
    · exact affine_left_difference l A x y false i
    · exact affine_right_difference l A x y false i

theorem graph_orthogonal [DecidableEq α] (l : List α) (A : α → α → Bool)
    (nd : l.Nodup) (hd : ∀ i ∈ l, A i i = false)
    (hs : ∀ i ∈ l, ∀ j ∈ l, i ≠ j → (A i j ^^ A j i) = true) :
    ∀ z w, graphCode l A z → graphCode l A w → dot (coords l) z w = false := by
  intro z w hz hw
  obtain ⟨x,hx,rfl⟩ := hz
  obtain ⟨y,hy,rfl⟩ := hw
  unfold dot coords
  simp only [xsum_append, xsum_map, word, Bool.false_eq_true, if_false, if_true]
  exact code_self_orthogonal l A x y nd hd hs hx hy

theorem graph_detect [DecidableEq α] (l : List α) (A : α → α → Bool)
    (I : List (Bool × α)) (det : Detect (graphCode l A) I (coords l))
    (x y : α → Bool) (c : Bool) (hp : xsum l x = xsum l y)
    (he : ∀ i ∈ I, word l A x c i = word l A y c i) :
    ∀ i ∈ l, x i = y i := by
  let z := fun i => x i ^^ y i
  have hz : graphCode l A (word l A z false) := ⟨z, same_parity_difference l x y hp, rfl⟩
  have diff : ∀ i, (word l A x c i ^^ word l A y c i) = word l A z false i := by
    intro i
    rcases i with ⟨b,i⟩
    cases b
    · exact affine_left_difference l A x y c i
    · exact affine_right_difference l A x y c i
  have hzero : ∀ i ∈ I, word l A z false i = false := by
    intro i hi
    rw [← diff, he i hi]
    cases word l A y c i <;> rfl
  have d := det (word l A z false) hz hzero
  intro i hi
  have hl := d (false,i) ((coords_mem l (false,i)).2 hi)
  have hr := d (true,i) ((coords_mem l (true,i)).2 hi)
  have hrec := recover l A z false i
  change left l A z false i = false at hl
  change right l A z false i = false at hr
  rw [hl, hr] at hrec
  change false = (x i ^^ y i) at hrec
  cases hx : x i <;> cases hy : y i <;> simp [hx,hy] at hrec ⊢

theorem word_congr (l : List α) (A : α → α → Bool) (x y : α → Bool) (c : Bool)
    (he : ∀ i ∈ l, x i = y i) : ∀ z ∈ coords l, word l A x c z = word l A y c z := by
  intro z hz
  rcases z with ⟨b,i⟩
  have hi := (coords_mem l (b,i)).1 hz
  have hr : row l A x i = row l A y i := by
    apply xsum_congr
    intro j hj
    rw [he j hj]
  cases b <;> simp [word, left, right, hr, he i hi]

-- All binary words of a given length, as a canonical list.
def cube : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (cube n).map (fun w => false::w) ++ (cube n).map (fun w => true::w)

theorem mem_cube (n : Nat) (w : List Bool) : w ∈ cube n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [cube]
  | succ n ih =>
    cases w with
    | nil => simp [cube]
    | cons b w =>
      cases b <;> simp [cube, List.mem_map, ih]

theorem cube_length (n : Nat) : (cube n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cube, ih, Nat.pow_succ, Nat.mul_two]

theorem cube_nodup (n : Nat) : (cube n).Nodup := by
  induction n with
  | zero => simp [cube]
  | succ n ih =>
    rw [cube, List.nodup_append]
    constructor
    · rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
      apply ih.imp
      intro a b h he
      exact h (List.cons.inj he).2
    constructor
    · rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
      apply ih.imp
      intro a b h he
      exact h (List.cons.inj he).2
    · intro a ha b hb h
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
      obtain ⟨y,hy,hy'⟩ := List.mem_map.mp hb
      subst b
      cases hy'

-- Decode a binary word on a list of distinct coordinates, default false.
def decode [DecidableEq α] : List α → List Bool → α → Bool
  | a::as, b::bs, i => if i = a then b else decode as bs i
  | _, _, _ => false

theorem decode_map [DecidableEq α] (l : List α) (w : List Bool)
    (nd : l.Nodup) (len : w.length = l.length) : l.map (decode l w) = w := by
  induction l generalizing w with
  | nil => cases w <;> simp_all
  | cons a l ih =>
    cases w with
    | nil => simp at len
    | cons b w =>
      rw [List.nodup_cons] at nd
      simp only [List.length_cons, Nat.succ.injEq] at len
      simp only [List.map_cons, decode, if_pos rfl, List.cons.injEq, ite_true, true_and]
      calc
        l.map (fun x => if x = a then b else decode l w x) = l.map (decode l w) := by
          apply List.map_inj_left.mpr
          intro i hi
          have ne : i ≠ a := by intro h; exact nd.1 (h ▸ hi)
          simp [ne]
        _ = w := ih w nd.2 len

theorem decode_agree [DecidableEq α] (l : List α) (x : α → Bool) (nd : l.Nodup) :
    ∀ i ∈ l, decode l (l.map x) i = x i := by
  apply List.map_inj_left.mp
  exact decode_map l (l.map x) nd (List.length_map _)

-- Exactly one parity-correct root value for each assignment on the other vertices.
def parityDecode [DecidableEq α] (a : α) (l : List α) (b : Bool) (w : List Bool) : α → Bool :=
  fun i => if i = a then b ^^ xsum l (decode l w) else decode l w i

theorem parityDecode_agree [DecidableEq α] (a : α) (l : List α) (x : α → Bool)
    (nd : (a::l).Nodup) (b : Bool) (hp : xsum (a::l) x = b) :
    ∀ i ∈ a::l, parityDecode a l b (l.map x) i = x i := by
  rw [List.nodup_cons] at nd
  have he := decode_agree l x nd.2
  have hx : xsum l (decode l (l.map x)) = xsum l x := xsum_congr l _ _ he
  intro i hi
  rcases List.mem_cons.mp hi with rfl | hi
  · simp only [parityDecode, if_pos rfl, hx]
    simp only [xsum_cons] at hp
    cases hxi : x i <;> cases hsl : xsum l x <;> cases b <;> simp_all
  · have ne : i ≠ a := by intro h; exact nd.1 (h ▸ hi)
    simp [parityDecode, ne, he i hi]

-- Every information set for the even graph code has at most n-1 positions.
-- This is a finite cardinal argument, not an assumed rank statement.
theorem graph_onto_size [DecidableEq α] (a : α) (l : List α)
    (A : α → α → Bool) (nd : (a::l).Nodup) (I : List (Bool × α))
    (sub : I.Sublist (coords (a::l))) (onto : Onto (graphCode (a::l) A) I) :
    I.length ≤ l.length := by
  let f := fun w : List Bool => I.map (word (a::l) A (parityDecode a l false w) false)
  have cov : cube I.length ⊆ (cube l.length).map f := by
    intro w hw
    have hl := (mem_cube I.length w).mp hw
    have ndI := sub.nodup (coords_nodup (a::l) nd)
    obtain ⟨z,hz,hzI⟩ := onto (decode I w)
    obtain ⟨x,hx,rfl⟩ := hz
    refine List.mem_map.mpr ⟨l.map x, (mem_cube l.length (l.map x)).mpr (List.length_map _), ?_⟩
    unfold f
    have hd := parityDecode_agree a l x nd false hx
    have hc := word_congr (a::l) A (parityDecode a l false (l.map x)) x false hd
    calc
      I.map (word (a::l) A (parityDecode a l false (l.map x)) false) = I.map (word (a::l) A x false) :=
        List.map_inj_left.mpr (fun i hi => hc i (sub.subset hi))
      _ = I.map (decode I w) := List.map_inj_left.mpr hzI
      _ = w := decode_map I w ndI hl
  have hc := (cube_nodup I.length).length_le_of_subset cov
  rw [List.length_map, cube_length, cube_length] at hc
  by_cases h : I.length ≤ l.length
  · exact h
  · have hlt : l.length < I.length := by omega
    have hp := Nat.pow_lt_pow_right (a:=2) (by decide) hlt
    omega

theorem graph_information_sets [DecidableEq α] (a : α) (l : List α)
    (A : α → α → Bool) (nd : (a::l).Nodup)
    (hd : ∀ i ∈ a::l, A i i = false)
    (hs : ∀ i ∈ a::l, ∀ j ∈ a::l, i ≠ j → (A i j ^^ A j i) = true) :
    ∃ I J : List (Bool × α), I.Sublist (coords (a::l)) ∧ J.Sublist (coords (a::l)) ∧
      (∀ i ∈ I, i ∉ J) ∧ I.length ≤ l.length ∧ J.length ≤ l.length ∧
      (∀ x y : α → Bool, ∀ c : Bool, xsum (a::l) x = xsum (a::l) y →
        (∀ i ∈ I, word (a::l) A x c i = word (a::l) A y c i) → ∀ i ∈ a::l, x i = y i) ∧
      (∀ x y : α → Bool, ∀ c : Bool, xsum (a::l) x = xsum (a::l) y →
        (∀ i ∈ J, word (a::l) A x c i = word (a::l) A y c i) → ∀ i ∈ a::l, x i = y i) := by
  obtain ⟨I,J,sI,sJ,dis,oI,oJ,dI,dJ⟩ := disjoint_information_sets (graphCode (a::l) A)
    (graph_linear (a::l) A) (coords (a::l)) (coords_nodup (a::l) nd) (graph_orthogonal (a::l) A nd hd hs)
  exact ⟨I,J,sI,sJ,dis,graph_onto_size a l A nd I sI oI,graph_onto_size a l A nd J sJ oJ,
    fun x y c hp he => graph_detect (a::l) A I dI x y c hp he,
    fun x y c hp he => graph_detect (a::l) A J dJ x y c hp he⟩

#print axioms graph_linear
#print axioms graph_orthogonal
#print axioms graph_detect
#print axioms graph_onto_size
#print axioms graph_information_sets


-- Finite rational weights: the real statement follows by polynomial continuity.
def rsum (l : List α) (f : α → Rat) : Rat := (l.map f).sum

@[simp] theorem rsum_nil (f : α → Rat) : rsum [] f = 0 := rfl
@[simp] theorem rsum_cons (a : α) (l : List α) (f : α → Rat) :
    rsum (a::l) f = f a + rsum l f := rfl

theorem rsum_map (l : List α) (f : α → β) (g : β → Rat) :
    rsum (l.map f) g = rsum l (fun x => g (f x)) := by
  induction l <;> simp_all

theorem rsum_append (l r : List α) (f : α → Rat) :
    rsum (l++r) f = rsum l f + rsum r f := by
  induction l with
  | nil => simp [Rat.zero_add]
  | cons a l ih => simp only [List.cons_append, rsum_cons, ih, Rat.add_assoc]

theorem rsum_congr (l : List α) (f g : α → Rat) (h : ∀ i ∈ l, f i = g i) :
    rsum l f = rsum l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [rsum_cons]
    rw [h a (by simp), ih (fun i hi => h i (by simp [hi]))]

theorem rsum_add (l : List α) (f g : α → Rat) :
    rsum l (fun i => f i + g i) = rsum l f + rsum l g := by
  induction l with
  | nil => simp [Rat.zero_add]
  | cons a l ih => simp only [rsum_cons, ih]; grind

theorem rsum_mul (l : List α) (f : α → Rat) (c : Rat) :
    rsum l (fun i => c * f i) = c * rsum l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [rsum_cons, ih, Rat.mul_add]

theorem rsum_le (l : List α) (f g : α → Rat) (h : ∀ i ∈ l, f i ≤ g i) :
    rsum l f ≤ rsum l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [rsum_cons]
    have ha := h a (by simp)
    have hl := ih (fun i hi => h i (by simp [hi]))
    grind

theorem rsum_nonneg (l : List α) (f : α → Rat) (h : ∀ i ∈ l, 0 ≤ f i) :
    0 ≤ rsum l f := by
  induction l with
  | nil => simp
  | cons a l ih => exact Rat.add_nonneg (h a (by simp)) (ih (fun i hi => h i (by simp [hi])))

theorem rsum_perm (l r : List α) (p : l.Perm r) (f : α → Rat) : rsum l f = rsum r f := by
  induction p with
  | nil => rfl
  | cons a p ih => simp [ih]
  | swap a b l => simp only [rsum_cons]; grind
  | trans p q hp hq => exact hp.trans hq

theorem rsum_subset [DecidableEq α] (s t : List α) (f : α → Rat)
    (nd : s.Nodup) (sub : s ⊆ t) (hn : ∀ i ∈ t, 0 ≤ f i) : rsum s f ≤ rsum t f := by
  induction s generalizing t with
  | nil => exact rsum_nonneg t f hn
  | cons a s ih =>
    rw [List.nodup_cons] at nd
    have hat : a ∈ t := sub (by simp)
    have e := rsum_perm t (a::t.erase a) (List.perm_cons_erase hat) f
    have hsub : s ⊆ t.erase a := by
      intro i hi
      have ne : i ≠ a := by intro h; exact nd.1 (h ▸ hi)
      exact (List.mem_erase_of_ne ne).mpr (sub (by simp [hi]))
    have hle := ih (t.erase a) nd.2 hsub (fun i hi => hn i (List.mem_of_mem_erase hi))
    rw [e]
    simp only [rsum_cons]
    exact Rat.add_le_add_left.mpr hle

theorem rat_pow_add (u : Rat) (m n : Nat) : u^(m+n) = u^m * u^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih, Rat.mul_assoc]

theorem rat_pow_square (u : Rat) (n : Nat) : u^n * u^n = (u*u)^n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [Rat.pow_succ, ← ih]; grind

theorem rat_pow_antitone (u : Rat) (h0 : 0 ≤ u) (h1 : u ≤ 1) (m n : Nat) (hle : m ≤ n) :
    u^n ≤ u^m := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact Rat.le_refl
  | succ n ih =>
    by_cases h : m = n+1
    · rw [h]; exact Rat.le_refl
    · have hmn : m ≤ n := by omega
      have h := Rat.mul_le_mul_of_nonneg_left h1 (Rat.pow_nonneg (n:=n) h0)
      rw [Rat.mul_one] at h
      exact Rat.le_trans (by simpa [Rat.pow_succ] using h) (ih hmn)

theorem rat_pow_monotone (u : Rat) (h1 : 1 ≤ u) (m n : Nat) (hle : m ≤ n) : u^m ≤ u^n := by
  have h0 : 0 ≤ u := Rat.le_trans (by decide) h1
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact Rat.le_refl
  | succ n ih =>
    by_cases h : m = n+1
    · rw [h]; exact Rat.le_refl
    · have hmn : m ≤ n := by omega
      have h := Rat.mul_le_mul_of_nonneg_left h1 (Rat.pow_nonneg (n:=n) h0)
      rw [Rat.mul_one] at h
      exact Rat.le_trans (ih hmn) (by simpa [Rat.pow_succ] using h)

theorem amgm2 (x y : Rat) : x*y+x*y ≤ x*x+y*y := by
  have h : 0 ≤ (x-y)*(x-y) := by
    rcases Rat.nonneg_total (x-y) with h | h
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg h h
      rw [Rat.neg_mul,Rat.mul_neg,Rat.neg_neg] at h'
      exact h'
  have he : (x-y)*(x-y) = x*x+y*y-(x*y+x*y) := by grind
  rw [he] at h
  exact (Rat.le_iff_sub_nonneg _ _).mpr h

theorem weight_append (l r : List α) (f : α → Bool) :
    weight (l++r) f = weight l f + weight r f := by
  simp [weight, List.sum_append]

theorem weight_map (l : List α) (g : α → β) (f : β → Bool) :
    weight (l.map g) f = weight l (fun i => f (g i)) := by
  simp [weight, List.map_map, Function.comp_def]

theorem weight_filter (l : List α) (f : α → Bool) : weight l f = (l.filter f).length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : f a <;> simp [weight, bit, h, ← ih, Nat.add_comm]

theorem disjoint_weight_le (L I J : List α) (nd : L.Nodup)
    (si : I.Sublist L) (sj : J.Sublist L) (dis : ∀ i ∈ I, i ∉ J) (f : α → Bool) :
    weight I f + weight J f ≤ weight L f := by
  have ndIJ : (I++J).Nodup := by
    rw [List.nodup_append]
    exact ⟨si.nodup nd, sj.nodup nd, fun i hi j hj e => dis i hi (e ▸ hj)⟩
  have sub : (I++J).filter f ⊆ L.filter f := by
    intro i hi
    obtain ⟨h, hf⟩ := List.mem_filter.mp hi
    rcases List.mem_append.mp h with h | h
    · exact List.mem_filter.mpr ⟨si.subset h, hf⟩
    · exact List.mem_filter.mpr ⟨sj.subset h, hf⟩
  rw [← weight_append, weight_filter, weight_filter]
  exact (List.filter_sublist.nodup ndIJ).length_le_of_subset sub

theorem word_weight (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool)
    (h : extOK l A x c) : weight (coords l) (word l A x c) = weight l x := by
  unfold coords
  rw [weight_append, weight_map, weight_map]
  exact (external_iff_weight l A x c).mp h

theorem cube_weight (n : Nat) (u : Rat) :
    rsum (cube n) (fun w => u^(weight w id)) = (1+u)^n := by
  induction n with
  | zero => simp [cube, weight, Rat.add_zero]
  | succ n ih =>
    rw [cube, rsum_append, rsum_map, rsum_map]
    have hf : ∀ w : List Bool, weight (false::w) id = weight w id := by intro w; simp [weight,bit]
    have ht : ∀ w : List Bool, weight (true::w) id = weight w id + 1 := by intro w; simp [weight,bit,Nat.add_comm]
    simp only [hf,ht,Rat.pow_succ]
    have he : rsum (cube n) (fun w => u ^ weight w id * u) = u * rsum (cube n) (fun w => u ^ weight w id) := by
      rw [← rsum_mul]
      apply rsum_congr
      intro w hw
      exact Rat.mul_comm _ _
    rw [he, ih]
    grind

-- A family with distinct actual supports and common support parity projects
-- injectively on either information set (for either affine target).
theorem projection_nodup (l : List α) (A : α → α → Bool) (I : List (Bool × α))
    (det : ∀ x y : α → Bool, ∀ c : Bool, xsum l x = xsum l y →
        (∀ i ∈ I, word l A x c i = word l A y c i) → ∀ i ∈ l, x i = y i)
    (F : List (α → Bool)) (b c : Bool)
    (nd : (F.map (fun x => l.map x)).Nodup)
    (hp : ∀ x ∈ F, xsum l x = b) :
    (F.map (fun x => I.map (word l A x c))).Nodup := by
  induction F with
  | nil => simp
  | cons a F ih =>
    simp only [List.map_cons, List.nodup_cons] at nd ⊢
    constructor
    · intro h
      obtain ⟨x,hx,he⟩ := List.mem_map.mp h
      have ha := hp a (by simp)
      have hb := hp x (by simp [hx])
      have hEq := det x a c (hb.trans ha.symm) (List.map_inj_left.mp he)
      exact nd.1 (List.mem_map.mpr ⟨x,hx,List.map_inj_left.mpr hEq⟩)
    · exact ih nd.2 (fun x hx => hp x (by simp [hx]))

theorem projection_square_sum (l : List α) (A : α → α → Bool) (I : List (Bool × α))
    (F : List (α → Bool)) (c : Bool) (u : Rat) (h0 : 0 ≤ u)
    (nd : (F.map (fun x => I.map (word l A x c))).Nodup) :
    rsum F (fun x => u^(weight I (word l A x c)) * u^(weight I (word l A x c))) ≤ (1+u*u)^I.length := by
  let P := F.map (fun x => I.map (word l A x c))
  let f := fun w : List Bool => (u*u)^(weight w id)
  have sub : P ⊆ cube I.length := by
    intro w hw
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hw
    exact (mem_cube I.length _).mpr (List.length_map _)
  have hle := rsum_subset P (cube I.length) f nd sub (fun w hw => Rat.pow_nonneg (Rat.mul_nonneg h0 h0))
  have he : rsum F (fun x => u^(weight I (word l A x c)) * u^(weight I (word l A x c))) = rsum P f := by
    unfold P
    rw [rsum_map]
    apply rsum_congr
    intro x hx
    unfold f
    rw [weight_map]
    exact rat_pow_square u _
  rw [he]
  unfold f at hle
  rw [cube_weight] at hle
  exact hle

-- FULL finite weighted theorem for an arbitrary family of actual external-
-- parity supports; no rank, projection, or weighted bound is an assumption.
theorem weighted_external_family [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool)
    (nd : (a::l).Nodup)
    (hd : ∀ i ∈ a::l, A i i = false)
    (hs : ∀ i ∈ a::l, ∀ j ∈ a::l, i ≠ j → (A i j ^^ A j i) = true)
    (F : List (α → Bool)) (b c : Bool) (u : Rat) (h0 : 0 ≤ u) (h1 : u ≤ 1)
    (ndF : (F.map (fun x => (a::l).map x)).Nodup)
    (hp : ∀ x ∈ F, xsum (a::l) x = b)
    (he : ∀ x ∈ F, extOK (a::l) A x c) :
    rsum F (fun x => u^(weight (a::l) x)) ≤ (1+u*u)^l.length := by
  obtain ⟨I,J,si,sj,dis,li,lj,di,dj⟩ := graph_information_sets a l A nd hd hs
  let fi := fun x => u^(weight I (word (a::l) A x c))
  let fj := fun x => u^(weight J (word (a::l) A x c))
  have hpoint : ∀ x ∈ F, u^(weight (a::l) x)+u^(weight (a::l) x) ≤ fi x*fi x+fj x*fj x := by
    intro x hx
    have hwt := disjoint_weight_le (coords (a::l)) I J (coords_nodup (a::l) nd) si sj dis (word (a::l) A x c)
    rw [word_weight (a::l) A x c (he x hx)] at hwt
    have hle := rat_pow_antitone u h0 h1 _ _ hwt
    rw [rat_pow_add] at hle
    have hp : u^(weight (a::l) x) ≤ fi x*fj x := hle
    have ha := amgm2 (fi x) (fj x)
    exact Rat.le_trans (by grind) ha
  have hsum := rsum_le F _ _ hpoint
  rw [rsum_add, rsum_add] at hsum
  have ni := projection_nodup (a::l) A I di F b c ndF hp
  have nj := projection_nodup (a::l) A J dj F b c ndF hp
  have hi := projection_square_sum (a::l) A I F c u h0 ni
  have hj := projection_square_sum (a::l) A J F c u h0 nj
  have hb : (1:Rat) ≤ 1+u*u := by
    have hh := Rat.mul_nonneg h0 h0
    grind
  have hii := Rat.le_trans hi (rat_pow_monotone (1+u*u) hb _ _ li)
  have hjj := Rat.le_trans hj (rat_pow_monotone (1+u*u) hb _ _ lj)
  change rsum F (fun x => fi x*fi x) ≤ (1+u*u)^l.length at hii
  change rsum F (fun x => fj x*fj x) ≤ (1+u*u)^l.length at hjj
  grind

#print axioms rat_pow_antitone
#print axioms cube_weight
#print axioms disjoint_weight_le
#print axioms word_weight
#print axioms projection_nodup
#print axioms projection_square_sum
#print axioms weighted_external_family


theorem parityDecode_parity [DecidableEq α] (a : α) (l : List α) (b : Bool) (w : List Bool)
    (nd : (a::l).Nodup) : xsum (a::l) (parityDecode a l b w) = b := by
  rw [List.nodup_cons] at nd
  have he : xsum l (parityDecode a l b w) = xsum l (decode l w) := by
    apply xsum_congr
    intro i hi
    have ne : i ≠ a := by intro h; exact nd.1 (h ▸ hi)
    simp [parityDecode,ne]
  rw [xsum_cons, he]
  simp only [parityDecode, if_pos rfl, ite_true]
  cases b <;> cases xsum l (decode l w) <;> decide

theorem parityDecode_tail [DecidableEq α] (a : α) (l : List α) (b : Bool) (w : List Bool)
    (nd : (a::l).Nodup) (hl : w.length = l.length) : l.map (parityDecode a l b w) = w := by
  rw [List.nodup_cons] at nd
  calc
    l.map (parityDecode a l b w) = l.map (decode l w) := by
      apply List.map_inj_left.mpr
      intro i hi
      have ne : i ≠ a := by intro h; exact nd.1 (h ▸ hi)
      simp [parityDecode,ne]
    _ = w := decode_map l w nd.2 hl

theorem nodup_map_on (l : List α) (f : α → β) (nd : l.Nodup)
    (inj : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at nd
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      obtain ⟨b,hb,he⟩ := List.mem_map.mp h
      have eq := inj b (by simp [hb]) a (by simp) he
      exact nd.1 (eq ▸ hb)
    · exact ih nd.2 (fun x hx y hy => inj x (by simp [hx]) y (by simp [hy]))

def allSupports [DecidableEq α] (a : α) (l : List α) (b : Bool) : List (α → Bool) :=
  (cube l.length).map (parityDecode a l b)

def extOKBool (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) : Bool :=
  l.all (fun i => x i || (row l A x i == c))

theorem extOKBool_iff (l : List α) (A : α → α → Bool) (x : α → Bool) (c : Bool) :
    extOKBool l A x c = true ↔ extOK l A x c := by
  unfold extOKBool extOK
  rw [List.all_eq_true]
  constructor
  · intro h i hi hx
    simpa [hx] using h i hi
  · intro h i hi
    cases hx : x i
    · simp [hx, h i hi hx]
    · simp

def externalFamily [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool) (b c : Bool) : List (α → Bool) :=
  (allSupports a l b).filter (fun x => extOKBool (a::l) A x c)

theorem allSupports_distinct [DecidableEq α] (a : α) (l : List α) (b : Bool) (nd : (a::l).Nodup) :
    ((allSupports a l b).map (fun x => (a::l).map x)).Nodup := by
  unfold allSupports
  rw [List.map_map]
  apply nodup_map_on _ _ (cube_nodup l.length)
  intro x hx y hy h
  have hxt := parityDecode_tail a l b x nd ((mem_cube l.length x).mp hx)
  have hyt := parityDecode_tail a l b y nd ((mem_cube l.length y).mp hy)
  have ht := (List.cons.inj h).2
  rw [hxt,hyt] at ht
  exact ht

theorem sublist_map (s t : List α) (h : s.Sublist t) (f : α → β) : (s.map f).Sublist (t.map f) := by
  induction h with
  | slnil => exact List.Sublist.slnil
  | cons a h ih => exact ih.cons (f a)
  | cons_cons a h ih => exact ih.cons_cons (f a)

theorem externalFamily_distinct [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool) (b c : Bool)
    (nd : (a::l).Nodup) : ((externalFamily a l A b c).map (fun x => (a::l).map x)).Nodup := by
  exact (sublist_map _ _ List.filter_sublist _).nodup (allSupports_distinct a l b nd)

theorem externalFamily_parity [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool) (b c : Bool)
    (nd : (a::l).Nodup) : ∀ x ∈ externalFamily a l A b c, xsum (a::l) x = b := by
  intro x hx
  obtain ⟨w, hw, rfl⟩ := List.mem_map.mp (List.mem_filter.mp hx).1
  exact parityDecode_parity a l b w nd

theorem externalFamily_ok [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool) (b c : Bool) :
    ∀ x ∈ externalFamily a l A b c, extOK (a::l) A x c := by
  intro x hx
  exact (extOKBool_iff (a::l) A x c).mp (List.mem_filter.mp hx).2

theorem externalFamily_covers [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool) (b c : Bool)
    (nd : (a::l).Nodup) (x : α → Bool) (hp : xsum (a::l) x = b) (he : extOK (a::l) A x c) :
    ∃ y ∈ externalFamily a l A b c, ∀ i ∈ a::l, y i = x i := by
  let y := parityDecode a l b (l.map x)
  have eq : ∀ i ∈ a::l, y i = x i := parityDecode_agree a l x nd b hp
  refine ⟨y, ?_, eq⟩
  apply List.mem_filter.mpr
  constructor
  · exact List.mem_map.mpr ⟨l.map x,(mem_cube l.length _).mpr (List.length_map _),rfl⟩
  · apply (extOKBool_iff (a::l) A y c).mpr
    intro i hi h0
    have hx : x i = false := (eq i hi).symm.trans h0
    have hr : row (a::l) A y i = row (a::l) A x i := by
      apply xsum_congr
      intro j hj
      rw [eq j hj]
    exact hr.trans (he i hi hx)

-- Literal sum over every external-parity support exactly once (fixed b,c).
theorem weighted_external_all [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool)
    (nd : (a::l).Nodup)
    (hd : ∀ i ∈ a::l, A i i = false)
    (hs : ∀ i ∈ a::l, ∀ j ∈ a::l, i ≠ j → (A i j ^^ A j i) = true)
    (b c : Bool) (u : Rat) (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    rsum (externalFamily a l A b c) (fun x => u^(weight (a::l) x)) ≤ (1+u*u)^l.length := by
  exact weighted_external_family a l A nd hd hs _ b c u h0 h1
    (externalFamily_distinct a l A b c nd) (externalFamily_parity a l A b c nd) (externalFamily_ok a l A b c)

#print axioms parityDecode_parity
#print axioms allSupports_distinct
#print axioms externalFamily_distinct
#print axioms externalFamily_parity
#print axioms externalFamily_ok
#print axioms externalFamily_covers
#print axioms weighted_external_all


-- Fixed-layer improvement: at most one information projection has weight
-- above j if the full weight is 2j; otherwise the first equals j or is below j.
def layerCount (n j : Nat) : Nat := ((cube n).filter (fun w => decide (weight w id = j))).length

def lowCount (n j : Nat) : Nat := ((cube n).filter (fun w => decide (weight w id < j))).length

def choose36 : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => choose36 n j + choose36 n (j+1)

def sumChoose (n : Nat) : Nat → Nat
  | 0 => 0
  | j+1 => sumChoose n j + choose36 n j

@[simp] theorem weight_false (w : List Bool) : weight (false::w) id = weight w id := by simp [weight,bit]
@[simp] theorem weight_true (w : List Bool) : weight (true::w) id = weight w id + 1 := by simp [weight,bit,Nat.add_comm]

theorem layerCount_choose (n j : Nat) : layerCount n j = choose36 n j := by
  induction n generalizing j with
  | zero => cases j <;> simp [layerCount,cube,weight,choose36]
  | succ n ih =>
    unfold layerCount
    rw [cube, List.filter_append, List.filter_map, List.filter_map, List.length_append, List.length_map, List.length_map]
    cases j with
    | zero =>
      simp [Function.comp_def, weight_false, weight_true]
      have hzero : (List.filter (fun _ : List Bool => false) (cube n)).length = 0 := by
        generalize cube n = F
        induction F <;> simp_all
      rw [hzero, Nat.add_zero]
      change layerCount n 0 = choose36 (n+1) 0
      rw [ih]
      cases n <;> rfl
    | succ j =>
      simp only [Function.comp_def, weight_false, weight_true, Nat.succ.injEq]
      change layerCount n (j+1) + layerCount n j = choose36 (n+1) (j+1)
      rw [ih,ih,choose36,Nat.add_comm]

theorem lowCount_succ (n j : Nat) : lowCount n (j+1) = lowCount n j + layerCount n j := by
  unfold lowCount layerCount
  generalize cube n = F
  induction F with
  | nil => rfl
  | cons w F ih =>
    by_cases hlt : weight w id < j
    · have hlt' : weight w id < j+1 := by omega
      have hne : weight w id ≠ j := by omega
      simp [hlt,hlt',hne,ih,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    · by_cases he : weight w id = j
      · have hlt' : weight w id < j+1 := by omega
        simp [hlt,he,hlt',ih,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
      · have hlt' : ¬weight w id < j+1 := by omega
        simp [hlt,he,hlt',ih]

theorem lowCount_sum (n j : Nat) : lowCount n j = sumChoose n j := by
  induction j with
  | zero => simp [lowCount,sumChoose]
  | succ j ih => rw [lowCount_succ, ih, layerCount_choose, sumChoose]

theorem cube_filter_monotone (p : Nat → Bool) (n m : Nat) (hle : n ≤ m) :
    ((cube n).filter (fun w => p (weight w id))).length ≤ ((cube m).filter (fun w => p (weight w id))).length := by
  induction m with
  | zero =>
    have he : n=0 := by omega
    subst n
    exact Nat.le_refl _
  | succ m ih =>
    by_cases hn : n=m+1
    · rw [hn]
      exact Nat.le_refl _
    · have hnm : n ≤ m := by omega
      apply Nat.le_trans (ih hnm)
      rw [cube, List.filter_append, List.filter_map, List.filter_map, List.length_append, List.length_map, List.length_map]
      simp only [Function.comp_def,weight_false,weight_true]
      omega

theorem cover3_count (F : List α) (p q r : α → Bool)
    (h : ∀ x ∈ F, p x = true ∨ q x = true ∨ r x = true) :
    F.length ≤ (F.filter p).length + (F.filter q).length + (F.filter r).length := by
  induction F with
  | nil => simp
  | cons a F ih =>
    have ha := h a (by simp)
    have hF := ih (fun x hx => h x (by simp [hx]))
    cases hp : p a <;> cases hq : q a <;> cases hr : r a <;>
      simp [hp,hq,hr] at ha ⊢ <;> omega

theorem projected_filter_count (F : List α) (I : List β) (f : α → β → Bool)
    (nd : (F.map (fun x => I.map (f x))).Nodup) (p : Nat → Bool) :
    (F.filter (fun x => p (weight I (f x)))).length ≤
      ((cube I.length).filter (fun w => p (weight w id))).length := by
  let P := (F.filter (fun x => p (weight I (f x)))).map (fun x => I.map (f x))
  have ndP : P.Nodup := (sublist_map _ _ List.filter_sublist _).nodup nd
  have sub : P ⊆ (cube I.length).filter (fun w => p (weight w id)) := by
    intro w hw
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hw
    have hpx := (List.mem_filter.mp hx).2
    apply List.mem_filter.mpr
    constructor
    · exact (mem_cube I.length _).mpr (List.length_map _)
    · rw [weight_map]
      exact hpx
  have h := ndP.length_le_of_subset sub
  simpa [P] using h

theorem fixed_layer_external_family [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool)
    (nd : (a::l).Nodup)
    (hd : ∀ i ∈ a::l, A i i = false)
    (hs : ∀ i ∈ a::l, ∀ j ∈ a::l, i ≠ j → (A i j ^^ A j i) = true)
    (F : List (α → Bool)) (b c : Bool) (j : Nat)
    (ndF : (F.map (fun x => (a::l).map x)).Nodup)
    (hp : ∀ x ∈ F, xsum (a::l) x = b)
    (he : ∀ x ∈ F, extOK (a::l) A x c)
    (hw : ∀ x ∈ F, weight (a::l) x = 2*j) :
    F.length ≤ choose36 l.length j + 2 * sumChoose l.length j := by
  obtain ⟨I,J,si,sj,dis,li,lj,di,dj⟩ := graph_information_sets a l A nd hd hs
  let wi := fun x => weight I (word (a::l) A x c)
  let wj := fun x => weight J (word (a::l) A x c)
  have hc : ∀ x ∈ F, decide (wi x = j) = true ∨ decide (wi x < j) = true ∨ decide (wj x < j) = true := by
    intro x hx
    have h := disjoint_weight_le (coords (a::l)) I J (coords_nodup (a::l) nd) si sj dis (word (a::l) A x c)
    rw [word_weight (a::l) A x c (he x hx),hw x hx] at h
    change wi x + wj x ≤ 2*j at h
    simp only [decide_eq_true_eq]
    omega
  have hcount := cover3_count F _ _ _ hc
  have ni := projection_nodup (a::l) A I di F b c ndF hp
  have nj := projection_nodup (a::l) A J dj F b c ndF hp
  have hI := projected_filter_count F I (fun x => word (a::l) A x c) ni (fun k => decide (k = j))
  have hL := projected_filter_count F I (fun x => word (a::l) A x c) ni (fun k => decide (k < j))
  have hJ := projected_filter_count F J (fun x => word (a::l) A x c) nj (fun k => decide (k < j))
  have hI' := Nat.le_trans hI (cube_filter_monotone (fun k => decide (k=j)) I.length l.length li)
  have hL' := Nat.le_trans hL (cube_filter_monotone (fun k => decide (k<j)) I.length l.length li)
  have hJ' := Nat.le_trans hJ (cube_filter_monotone (fun k => decide (k<j)) J.length l.length lj)
  change (F.filter (fun x => decide (wi x=j))).length ≤ layerCount l.length j at hI'
  change (F.filter (fun x => decide (wi x<j))).length ≤ lowCount l.length j at hL'
  change (F.filter (fun x => decide (wj x<j))).length ≤ lowCount l.length j at hJ'
  rw [layerCount_choose] at hI'
  rw [lowCount_sum] at hL' hJ'
  omega

theorem fixed_layer_external_all [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool)
    (nd : (a::l).Nodup)
    (hd : ∀ i ∈ a::l, A i i = false)
    (hs : ∀ i ∈ a::l, ∀ j ∈ a::l, i ≠ j → (A i j ^^ A j i) = true)
    (b c : Bool) (j : Nat) :
    ((externalFamily a l A b c).filter (fun x => decide (weight (a::l) x = 2*j))).length ≤
      choose36 l.length j + 2 * sumChoose l.length j := by
  apply fixed_layer_external_family a l A nd hd hs _ b c j
  · exact (sublist_map _ _ List.filter_sublist _).nodup (externalFamily_distinct a l A b c nd)
  · intro x hx
    exact externalFamily_parity a l A b c nd x (List.mem_filter.mp hx).1
  · intro x hx
    exact externalFamily_ok a l A b c x (List.mem_filter.mp hx).1
  · intro x hx
    exact of_decide_eq_true (List.mem_filter.mp hx).2

#print axioms layerCount_choose
#print axioms lowCount_sum
#print axioms projected_filter_count
#print axioms fixed_layer_external_family
#print axioms fixed_layer_external_all

end ParityCode36
