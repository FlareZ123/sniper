import Std

namespace Necklace23
abbrev W := List Bool

def ab : W := [true,false]
def ba : W := [false,true]
def aba : W := [true,false,true]
def bba : W := [false,false,true]
def bbb : W := [false,false,false]

def powWord (w : W) : Nat → W
  | 0 => []
  | n+1 => w ++ powWord w n

-- The chosen rotations are (ab)^(i+1) a bbb (ab)^j.
def long (i j : Nat) : W := aba ++ powWord ba i ++ bbb ++ powWord ab j

def Code (m : Nat) (w : W) : Prop :=
  w = aba ∨ w = ba ∨ w = bba ∨ ∃ i j : Nat, i+j+2=m ∧ w=long i j

def Valid (C : W → Prop) (xs : List W) : Prop := ∀ x ∈ xs, C x

def UD (C : W → Prop) : Prop :=
  ∀ xs ys : List W, Valid C xs → Valid C ys → xs.flatten = ys.flatten → xs = ys

@[simp] theorem length_powWord (w : W) (n : Nat) : (powWord w n).length = n * w.length := by
  induction n with
  | zero => simp [powWord]
  | succ n ih => simp [powWord, ih, Nat.succ_mul, Nat.add_comm]

@[simp] theorem length_long (i j : Nat) : (long i j).length = 2*(i+j+2)+2 := by
  simp [long, aba, ba, bbb, ab]; omega

theorem powWord_tail (i : Nat) : powWord ab i ++ [true] = [true] ++ powWord ba i := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [powWord, powWord, List.append_assoc, ih]
    rfl

theorem long_literal (i j : Nat) : long i j = powWord ab (i+1) ++ [true,false,false,false] ++ powWord ab j := by
  unfold long
  rw [powWord]
  rw [show [true,false,false,false] = [true] ++ bbb by rfl]
  simp only [List.append_assoc]
  rw [← List.append_assoc (powWord ab i) [true] (bbb ++ powWord ab j), powWord_tail]
  simp only [List.append_assoc]
  rfl

theorem valid_cons {C : W → Prop} {x : W} {xs : List W} (h : Valid C (x::xs)) : C x ∧ Valid C xs := by
  exact ⟨h x (by simp), fun y hy => h y (by simp [hy])⟩

theorem word_nonempty {m : Nat} {w : W} (h : Code m w) : w ≠ [] := by
  rcases h with rfl | rfl | rfl | ⟨i,j,hm,rfl⟩ <;> simp [aba,ba,bba,long]

-- A residual with a sequence of ba pairs followed by bbb cannot be the
-- prefix of a concatenation of codewords. Arbitrary trailing letters are allowed.
theorem blocked (m i : Nat) (z : W) (xs : List W) (hv : Valid (Code m) xs) :
    xs.flatten ≠ powWord ba i ++ bbb ++ z := by
  induction i generalizing xs with
  | zero =>
    intro h
    cases xs with
    | nil => simp [powWord,bbb] at h
    | cons x xs =>
      have hx := (valid_cons hv).1
      simp only [List.flatten_cons,powWord,List.nil_append] at h
      rcases hx with rfl | rfl | rfl | ⟨i,j,hm,rfl⟩
      · simp [aba,bbb] at h
      · simp [ba,bbb] at h
      · simp [bba,bbb] at h
      · simp [long,aba,bbb] at h
  | succ i ih =>
    intro h
    cases xs with
    | nil => simp [powWord,ba] at h
    | cons x xs =>
      obtain ⟨hx,hrest⟩ := valid_cons hv
      simp only [List.flatten_cons,powWord,List.append_assoc] at h
      rcases hx with rfl | rfl | rfl | ⟨u,v,hm,rfl⟩
      · simp [aba,ba] at h
      · exact ih xs hrest (by simpa only [List.append_assoc] using List.append_cancel_left h)
      · simp [bba,ba] at h
      · simp [long,aba,ba] at h

-- Distinct first factors cannot yield equal concatenations.
theorem first_equal (m : Nat) (x y : W) (xs ys : List W)
    (hx : Code m x) (hy : Code m y)
    (hxs : Valid (Code m) xs) (hys : Valid (Code m) ys)
    (h : x ++ xs.flatten = y ++ ys.flatten) : x = y := by
  rcases hx with rfl | rfl | rfl | ⟨i,j,hm,rfl⟩ <;>
  rcases hy with rfl | rfl | rfl | ⟨u,v,hn,rfl⟩
  · rfl
  · simp [aba,ba] at h
  · simp [aba,bba] at h
  · exfalso
    simp only [long,List.append_assoc] at h
    exact blocked m u (powWord ab v ++ ys.flatten) xs hxs (by simpa only [List.append_assoc] using List.append_cancel_left h)
  · simp [ba,aba] at h
  · rfl
  · simp [ba,bba] at h
  · simp [ba,long,aba] at h
  · simp [bba,aba] at h
  · simp [bba,ba] at h
  · rfl
  · simp [bba,long,aba] at h
  · exfalso
    simp only [long,List.append_assoc] at h
    exact blocked m i (powWord ab j ++ xs.flatten) ys hys (by simpa only [List.append_assoc] using List.append_cancel_left h.symm)
  · simp [long,aba,ba] at h
  · simp [long,aba,bba] at h
  · apply List.append_inj_left h
    simp only [length_long]
    omega

theorem code_ud (m : Nat) : UD (Code m) := by
  intro xs
  induction xs with
  | nil =>
    intro ys hxs hys h
    cases ys with
    | nil => rfl
    | cons y ys =>
      have hy := (valid_cons hys).1
      simp only [List.flatten_nil,List.flatten_cons] at h
      exact False.elim (word_nonempty hy ((List.append_eq_nil_iff.mp h.symm).1))
  | cons x xs ih =>
    intro ys hxs hys h
    obtain ⟨hx,hrestx⟩ := valid_cons hxs
    cases ys with
    | nil =>
      simp only [List.flatten_nil,List.flatten_cons] at h
      exact False.elim (word_nonempty hx ((List.append_eq_nil_iff.mp h).1))
    | cons y ys =>
      obtain ⟨hy,hresty⟩ := valid_cons hys
      simp only [List.flatten_cons] at h
      have he := first_equal m x y xs ys hx hy hrestx hresty h
      subst y
      have ht := ih ys hrestx hresty (List.append_cancel_left h)
      simp [ht]

theorem pow_add (w : W) (i j : Nat) : powWord w (i+j) = powWord w i ++ powWord w j := by
  induction i with
  | zero => simp [powWord]
  | succ i ih => rw [Nat.succ_add,powWord,powWord,ih,List.append_assoc]

def defect : W := [true,false,false,false]
def base (t : Nat) : W := defect ++ powWord ab t

def Rot (w v : W) : Prop := ∃ x y : W, w=x++y ∧ v=y++x

def Free (w : W) : Prop := ¬ (aba <+: w) ∧ ¬ (ba <+: w) ∧ ¬ (bba <+: w)

theorem pow_split (t : Nat) (x y : W) (h : x++y=powWord ab t) :
  (∃ i j : Nat, i+j=t ∧ x=powWord ab i ∧ y=powWord ab j) ∨
  (∃ i j : Nat, i+j+1=t ∧ x=powWord ab i++[true] ∧ y=[false]++powWord ab j) := by
  induction t generalizing x y with
  | zero =>
    have he := List.append_eq_nil_iff.mp h
    left
    exact ⟨0,0,rfl,he.1,he.2⟩
  | succ t ih =>
    cases x with
    | nil =>
      left
      exact ⟨0,t+1,by omega,rfl,by simpa using h⟩
    | cons a xs =>
      simp only [powWord,ab,List.cons_append,List.nil_append,List.cons.injEq] at h
      obtain ⟨rfl,h⟩ := h
      cases xs with
      | nil =>
        right
        exact ⟨0,t,by omega,rfl,by simpa [ab] using h⟩
      | cons b xs =>
        simp only [List.cons_append,List.cons.injEq] at h
        obtain ⟨rfl,h⟩ := h
        rcases ih xs y h with ⟨i,j,hij,rfl,rfl⟩ | ⟨i,j,hij,rfl,rfl⟩
        · left
          exact ⟨i+1,j,by omega,rfl,rfl⟩
        · right
          exact ⟨i+1,j,by omega,by simp [powWord,ab],rfl⟩

theorem long_rotation (i j : Nat) : Rot (base (i+j+1)) (long i j) := by
  refine ⟨defect ++ powWord ab j,powWord ab (i+1),?_,?_⟩
  · unfold base
    rw [List.append_assoc,← pow_add]
    congr 2
    omega
  · rw [long_literal]
    simp [defect,List.append_assoc]

theorem residual_distinct (i u : Nat) (x y : W)
    (h : powWord ba i ++ bbb ++ x = powWord ba u ++ bbb ++ y) : i=u := by
  induction i generalizing u with
  | zero =>
    cases u with
    | zero => rfl
    | succ u => simp [powWord,ba,bbb] at h
  | succ i ih =>
    cases u with
    | zero => simp [powWord,ba,bbb] at h
    | succ u =>
      simp only [powWord,List.append_assoc] at h
      have he := List.append_cancel_left h
      have ht := ih u (by simpa only [List.append_assoc] using he)
      omega

theorem long_index_injective (i j u v : Nat) (h : long i j = long u v) : i=u := by
  simp only [long,List.append_assoc] at h
  exact residual_distinct i u (powWord ab j) (powWord ab v) (by simpa only [List.append_assoc] using List.append_cancel_left h)

def chosen (t : Nat) (i : Fin t) : W := long i.val (t-1-i.val)

theorem chosen_in_code (t : Nat) (i : Fin t) : Code (t+1) (chosen t i) := by
  right; right; right
  exact ⟨i.val,t-1-i.val,by have := i.isLt; omega,rfl⟩

theorem chosen_injective (t : Nat) (i j : Fin t) (h : chosen t i = chosen t j) : i=j := by
  apply Fin.ext
  exact long_index_injective _ _ _ _ h

theorem chosen_rotation (t : Nat) (i : Fin t) : Rot (base t) (chosen t i) := by
  have he : i.val+(t-1-i.val)+1=t := by have := i.isLt; omega
  simpa only [he, chosen] using long_rotation i.val (t-1-i.val)

theorem defect_split (x z : W) (h : x++z=defect) :
  (x=[] ∧ z=defect) ∨
  (x=[true] ∧ z=[false,false,false]) ∨
  (x=[true,false] ∧ z=[false,false]) ∨
  (x=[true,false,false] ∧ z=[false]) ∨
  (x=defect ∧ z=[]) := by
  have hl := congrArg List.length h
  simp [defect] at hl
  have casesL : x.length=0 ∨ x.length=1 ∨ x.length=2 ∨ x.length=3 ∨ x.length=4 := by omega
  rcases casesL with he | he | he | he | he
  · left
    exact List.append_inj (show x++z=[]++defect from h) (by simpa using he)
  · right; left
    exact List.append_inj (show x++z=[true]++[false,false,false] from h) (by simpa using he)
  · right; right; left
    exact List.append_inj (show x++z=[true,false]++[false,false] from h) (by simpa using he)
  · right; right; right; left
    exact List.append_inj (show x++z=[true,false,false]++[false] from h) (by simpa using he)
  · right; right; right; right
    exact List.append_inj (show x++z=defect++[] from by simpa using h) (by simpa [defect] using he)

theorem starts_a (n : Nat) (z : W) : ∃ tail : W, powWord ab n ++ (true::z) = true::tail := by
  cases n with
  | zero => exact ⟨z,rfl⟩
  | succ n => exact ⟨false::(powWord ab n ++ (true::z)),rfl⟩

theorem alternating_a_prefix (n : Nat) (z : W) : aba <+: powWord ab (n+1) ++ (true::z) := by
  obtain ⟨tail,ht⟩ := starts_a n z
  refine ⟨tail,?_⟩
  rw [powWord,List.append_assoc,ht]
  rfl

theorem alternating_b_prefix (n : Nat) (z : W) : ba <+: [false] ++ powWord ab n ++ (true::z) := by
  obtain ⟨tail,ht⟩ := starts_a n z
  refine ⟨tail,?_⟩
  rw [List.append_assoc,ht]
  rfl

theorem alternating_bb_prefix (n : Nat) (z : W) : bba <+: [false,false] ++ powWord ab n ++ (true::z) := by
  obtain ⟨tail,ht⟩ := starts_a n z
  refine ⟨tail,?_⟩
  rw [List.append_assoc,ht]
  rfl

-- All cyclic cuts are included, including cuts inside the alternating power.
theorem free_rotation_cases (t : Nat) (v : W) (hr : Rot (base t) v) (hf : Free v) :
  v=base t ∨ v=bbb ++ powWord ab t ++ [true] := by
  obtain ⟨x,y,hxy,rfl⟩ := hr
  unfold base at hxy
  rcases List.append_eq_append_iff.mp hxy.symm with ⟨z,hz,hy⟩ | ⟨z,hz,hy⟩
  · -- defect = x ++ z; y = z ++ powWord ab t
    rcases defect_split x z hz.symm with h|h|h|h|h
    · obtain ⟨rfl,rfl⟩ := h
      subst y
      left
      simp [base]
    · obtain ⟨rfl,rfl⟩ := h
      subst y
      right
      rfl
    · obtain ⟨rfl,rfl⟩ := h
      subst y
      exact False.elim (hf.2.2 (alternating_bb_prefix t [false]))
    · obtain ⟨rfl,rfl⟩ := h
      subst y
      exact False.elim (hf.2.1 (alternating_b_prefix t [false,false]))
    · obtain ⟨rfl,rfl⟩ := h
      subst y
      cases t with
      | zero => left; rfl
      | succ t => exact False.elim (hf.1 (alternating_a_prefix t [false,false,false]))
  · -- x = defect ++ z; powWord ab t = z ++ y
    subst x
    rcases pow_split t z y hy.symm with ⟨i,j,hij,rfl,rfl⟩ | ⟨i,j,hij,rfl,rfl⟩
    · cases j with
      | zero => left; simpa [powWord,base] using congrArg (fun n => base n) (show i=t by omega)
      | succ j =>
        exact False.elim (hf.1 (alternating_a_prefix j ([false,false,false] ++ powWord ab i)))
    · exact False.elim (hf.2.1 (by simpa only [List.append_assoc,defect,List.cons_append,List.nil_append] using alternating_b_prefix j ([false,false,false] ++ powWord ab i ++ [true])))

theorem base_free (t : Nat) : Free (base t) := by
  refine ⟨?_,?_,?_⟩ <;> intro h <;> obtain ⟨z,hz⟩ := h <;>
    simp [base,defect,aba,ba,bba] at hz

theorem other_free (t : Nat) : Free (bbb ++ powWord ab t ++ [true]) := by
  refine ⟨?_,?_,?_⟩ <;> intro h <;> obtain ⟨z,hz⟩ := h <;>
    simp [bbb,aba,ba,bba] at hz

theorem base_rotation (t : Nat) : Rot (base t) (base t) := by
  exact ⟨[],base t,rfl,by simp⟩

theorem other_rotation (t : Nat) : Rot (base t) (bbb ++ powWord ab t ++ [true]) := by
  exact ⟨[true],bbb ++ powWord ab t,rfl,rfl⟩

theorem exactly_two (t : Nat) (v : W) : Rot (base t) v ∧ Free v ↔
    v=base t ∨ v=bbb ++ powWord ab t ++ [true] := by
  constructor
  · intro h; exact free_rotation_cases t v h.1 h.2
  · intro h
    rcases h with rfl|rfl
    · exact ⟨base_rotation t,base_free t⟩
    · exact ⟨other_rotation t,other_free t⟩

theorem free_distinct (t : Nat) : base t ≠ bbb ++ powWord ab t ++ [true] := by
  simp [base,defect,bbb]

theorem no_assignment (t : Nat) (ht : 3≤t) (f : Fin t → W)
    (hinj : ∀ i j, f i = f j → i=j)
    (hr : ∀ i, Rot (base t) (f i)) (hf : ∀ i, Free (f i)) : False := by
  let x : Fin t := ⟨0,by omega⟩
  let y : Fin t := ⟨1,by omega⟩
  let z : Fin t := ⟨2,by omega⟩
  have hx := free_rotation_cases t (f x) (hr x) (hf x)
  have hy := free_rotation_cases t (f y) (hr y) (hf y)
  have hz := free_rotation_cases t (f z) (hr z) (hf z)
  have hxy : x≠y := by intro h; have hval := congrArg Fin.val h; simp [x,y,z] at hval
  have hxz : x≠z := by intro h; have hval := congrArg Fin.val h; simp [x,y,z] at hval
  have hyz : y≠z := by intro h; have hval := congrArg Fin.val h; simp [x,y,z] at hval
  rcases hx with hx|hx <;> rcases hy with hy|hy <;> rcases hz with hz|hz
  all_goals first
    | exact hxy (hinj x y (hx.trans hy.symm))
    | exact hxz (hinj x z (hx.trans hz.symm))
    | exact hyz (hinj y z (hy.trans hz.symm))

theorem mixed (m : Nat) (w : W) (hw : Code m w) : true∈w ∧ false∈w := by
  rcases hw with rfl|rfl|rfl|⟨i,j,h,rfl⟩ <;> simp [aba,ba,bba,long]

theorem short_prefix_free (x y : W) (hx : x=aba ∨ x=ba ∨ x=bba)
    (hy : y=aba ∨ y=ba ∨ y=bba) (hp : x <+: y) : x=y := by
  obtain ⟨z,hz⟩ := hp
  rcases hx with rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl <;>
    first | rfl | simp [aba,ba,bba] at hz

#print axioms code_ud
#print axioms long_literal
#print axioms long_rotation
#print axioms chosen_injective
#print axioms chosen_rotation
#print axioms exactly_two
#print axioms no_assignment
#print axioms mixed
#print axioms short_prefix_free
end Necklace23
