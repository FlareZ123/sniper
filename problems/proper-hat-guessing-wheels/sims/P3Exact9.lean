import Std

/-! Exact proper hat guessing on the three-vertex path, heterogeneous budgets.
All lists are actual local guesses; arbitrary strategies may repeat guesses.
Only standard axioms are permitted. -/
namespace P3Exact9
abbrev End (q : Nat) := Fin q → List (Fin q)
abbrev Mid (q : Nat) := Fin q → Fin q → List (Fin q)

def Wins (q a b c : Nat) : Prop :=
  ∃ L R : End q, ∃ M : Mid q,
    (∀ y, (L y).length ≤ a) ∧ (∀ y, (R y).length ≤ b) ∧
    (∀ x z, (M x z).length ≤ c) ∧
    ∀ x y z, x ≠ y → z ≠ y → x ∈ L y ∨ z ∈ R y ∨ y ∈ M x z

-- A double count of all proper triples in which both endpoints miss.
def tagged {A B : Type} (xs : List A) (f : A → List B) : List (A × B) :=
  xs.flatMap (fun a => (f a).map (fun b => (a,b)))

theorem tagged_nodup {A B : Type} (xs : List A) (f : A → List B)
    (hx : xs.Nodup) (hf : ∀ a, (f a).Nodup) : (tagged xs f).Nodup := by
  induction xs with
  | nil => simp [tagged]
  | cons a xs ih =>
    obtain ⟨ha,hxs⟩ := List.nodup_cons.mp hx
    have H : ((f a).map (fun b => (a,b))).Nodup := by
      rw [List.Nodup,List.pairwise_map]
      exact List.Pairwise.imp (fun hn he => hn (congrArg Prod.snd he)) (hf a)
    rw [tagged,List.flatMap_cons,List.nodup_append]
    refine ⟨H,ih hxs,?_⟩
    intro u hu v hv he
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hu
    obtain ⟨a',ha',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨b',hb',rfl⟩ := List.mem_map.mp hv
    have he' : a = a' := congrArg Prod.fst he
    exact ha (he'.symm ▸ ha')

theorem flat_lower {A B : Type} (xs : List A) (f : A → List B) (k : Nat)
    (h : ∀ a ∈ xs, k ≤ (f a).length) : k * xs.length ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons,List.length_append,List.length_cons,Nat.mul_succ]
    omega

theorem flat_upper {A B : Type} (xs : List A) (f : A → List B) (k : Nat)
    (h : ∀ a ∈ xs, (f a).length ≤ k) : (xs.flatMap f).length ≤ k * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons,List.length_append,List.length_cons,Nat.mul_succ]
    omega

def cart {A B : Type} (xs : List A) (ys : List B) : List (A × B) :=
  tagged xs (fun _ => ys)

theorem cart_length {A B : Type} (xs : List A) (ys : List B) :
    (cart xs ys).length = ys.length * xs.length := by
  apply Nat.le_antisymm
  · exact flat_upper xs (fun a => ys.map (fun b => (a,b))) ys.length (by simp)
  · exact flat_lower xs (fun a => ys.map (fun b => (a,b))) ys.length (by simp)

theorem cart_mem {A B : Type} (xs : List A) (ys : List B) (a : A) (b : B) :
    (a,b) ∈ cart xs ys ↔ a ∈ xs ∧ b ∈ ys := by
  simp [cart,tagged,List.mem_flatMap,List.mem_map]

def miss {q : Nat} (G : End q) (y : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun x => decide (x ≠ y ∧ x ∉ G y))

theorem miss_mem {q : Nat} (G : End q) (x y : Fin q) :
    x ∈ miss G y ↔ x ≠ y ∧ x ∉ G y := by
  simp [miss,List.mem_finRange]

theorem miss_nd {q : Nat} (G : End q) (y : Fin q) : (miss G y).Nodup :=
  List.filter_sublist.nodup (List.nodup_finRange _)

theorem miss_lower {q a : Nat} (G : End q) (cap : ∀ y, (G y).length ≤ a)
    (y : Fin q) : q-1-a ≤ (miss G y).length := by
  have sub : List.finRange q ⊆ [y] ++ G y ++ miss G y := by
    intro x hx
    by_cases h : x=y
    · simp [h]
    by_cases hm : x ∈ G y
    · simp [hm]
    simp [miss_mem,h,hm]
  have h := (List.nodup_finRange q).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  have hc := cap y
  omega

theorem necessary {q a b c : Nat} (hq : 0<q) (h : Wins q a b c) :
    (q-1-a)*(q-1-b) ≤ q*c := by
  obtain ⟨L,R,M,hl,hr,hm,hw⟩ := h
  let r := q-1-a
  let t := q-1-b
  let A := tagged (List.finRange q) (fun y => cart (miss L y) (miss R y))
  let C := (cart (List.finRange q) (List.finRange q)).flatMap
    (fun p => (M p.1 p.2).map (fun y => (y,p)))
  have hnd : A.Nodup := tagged_nodup _ _ (List.nodup_finRange _) (fun y =>
    tagged_nodup _ _ (miss_nd L y) (fun _ => miss_nd R y))
  have hlow : (r*t)*q ≤ A.length := by
    have hh := flat_lower (List.finRange q) (fun y =>
      (cart (miss L y) (miss R y)).map (fun p => (y,p))) (r*t) (by
        intro y hy
        rw [List.length_map,cart_length,Nat.mul_comm (miss R y).length (miss L y).length]
        exact Nat.mul_le_mul (miss_lower L hl y) (miss_lower R hr y))
    simpa [A,tagged] using hh
  have hup : C.length ≤ c*(q*q) := by
    have hh := flat_upper (cart (List.finRange q) (List.finRange q))
      (fun p => (M p.1 p.2).map (fun y => (y,p))) c (by intro p hp; simpa using hm p.1 p.2)
    simpa [C,cart_length] using hh
  have sub : A ⊆ C := by
    intro v hv
    obtain ⟨y,hy,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hv
    obtain ⟨x,z⟩ := p
    obtain ⟨hx,hz⟩ := (cart_mem _ _ x z).mp hp
    obtain ⟨hxy,hxl⟩ := (miss_mem L x y).mp hx
    obtain ⟨hzy,hzr⟩ := (miss_mem R z y).mp hz
    have hit := (hw x y z hxy hzy).resolve_left hxl |>.resolve_left hzr
    exact List.mem_flatMap.mpr ⟨(x,z),(cart_mem _ _ x z).mpr
      ⟨List.mem_finRange _,List.mem_finRange _⟩,List.mem_map.mpr ⟨y,hit,rfl⟩⟩
  have hbound := Nat.le_trans hlow (Nat.le_trans (hnd.length_le_of_subset sub) hup)
  have hh : q*(r*t) ≤ q*(q*c) := by
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hbound
  exact Nat.le_of_mul_le_mul_left hh hq

-- Mechanical word arithmetic, including arbitrary shifted windows.
def bit (q t j : Nat) : Nat := (j+1)*t/q-j*t/q

theorem window_upper (q t d l c : Nat) (hq : 0<q) (h : l*t≤q*c) :
    (d+l)*t/q ≤ d*t/q+c := by
  have hh : (d+l)*t ≤ d*t+q*c := by rw [Nat.add_mul]; omega
  have H := Nat.div_le_div_right (c := q) hh
  rw [Nat.add_mul_div_left _ _ hq] at H
  exact H

theorem bit_cap (q t j : Nat) (hq : 0<q) (ht : t≤q) : bit q t j ≤ 1 := by
  have h := window_upper q t j 1 1 hq (by simpa using ht)
  unfold bit
  omega

theorem bit_period (q t j : Nat) (hq : 0<q) : bit q t (j+q) = bit q t j := by
  have H : (j+q+1)*t = (j+1)*t+q*t := by grind
  have H' : (j+q)*t = j*t+q*t := Nat.add_mul _ _ _
  unfold bit
  rw [H,H',Nat.add_mul_div_left _ _ hq,Nat.add_mul_div_left _ _ hq]
  omega

theorem shifted_count (q t j d n : Nat) (hq : 0<q) (ht : t≤q) :
    ((List.range' j n).filter (fun i => bit q t (d+i) == 1)).length =
      (d+j+n)*t/q-(d+j)*t/q := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range'_1_concat,List.filter_append,List.length_append,ih]
    have he : d+j+(n+1)=d+(j+n)+1 := by omega
    have h1 : (d+j)*t/q ≤ (d+j+n)*t/q := Nat.div_le_div_right (Nat.mul_le_mul_right t (by omega))
    have h2 : (d+j+n)*t/q ≤ (d+j+n+1)*t/q := Nat.div_le_div_right (Nat.mul_le_mul_right t (by omega))
    have hb := bit_cap q t (d+(j+n)) hq ht
    rw [he]
    by_cases H : bit q t (d+(j+n)) = 1
    · simp [H]
      unfold bit at H
      rw [show d+(j+n)=d+j+n by omega] at H ⊢
      omega
    · simp [H]
      have H' : bit q t (d+(j+n)) = 0 := by omega
      unfold bit at H'
      rw [show d+(j+n)=d+j+n by omega] at H' ⊢
      omega

theorem filter_partition {A : Type} (xs : List A) (p : A → Bool) :
    (xs.filter p).length+(xs.filter (fun x => !(p x))).length=xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases H : p x <;> simp [H] <;> omega

-- The cyclic palette is represented explicitly, avoiding unproved group axioms.
def gap {q : Nat} (x y : Fin q) : Nat :=
  if y.val≤x.val then x.val-y.val else q+x.val-y.val

def shift {q : Nat} (hq : 0<q) (y : Fin q) (i : Nat) : Fin q :=
  ⟨(y.val+i)%q,Nat.mod_lt _ hq⟩

def back {q : Nat} (hq : 0<q) (x : Fin q) (i : Nat) : Fin q :=
  ⟨(q+x.val-i)%q,Nat.mod_lt _ hq⟩

theorem gap_lt {q : Nat} (x y : Fin q) : gap x y<q := by
  have hx := x.isLt
  have hy := y.isLt
  unfold gap
  split <;> omega

theorem gap_pos {q : Nat} (x y : Fin q) (h : x≠y) : 0<gap x y := by
  have hx := x.isLt
  have hy := y.isLt
  have hne : x.val≠y.val := fun e => h (Fin.ext e)
  unfold gap
  split <;> omega

theorem shift_gap {q : Nat} (hq : 0<q) (x y : Fin q) : shift hq y (gap x y)=x := by
  apply Fin.ext
  change (y.val+gap x y)%q=x.val
  unfold gap
  split
  · rw [show y.val+(x.val-y.val)=x.val by omega,Nat.mod_eq_of_lt x.isLt]
  · rw [show y.val+(q+x.val-y.val)=q+x.val by have := y.isLt; omega]
    simp [Nat.add_mod_left,Nat.mod_eq_of_lt x.isLt]

theorem back_gap {q : Nat} (hq : 0<q) (x y : Fin q) : back hq x (gap x y)=y := by
  apply Fin.ext
  change (q+x.val-gap x y)%q=y.val
  unfold gap
  split
  · rw [show q+x.val-(x.val-y.val)=q+y.val by omega]
    simp [Nat.add_mod_left,Nat.mod_eq_of_lt y.isLt]
  · rw [show q+x.val-(q+x.val-y.val)=y.val by have := y.isLt; omega,
      Nat.mod_eq_of_lt y.isLt]

theorem gap_cycle {q : Nat} (x y z : Fin q) :
    gap z x+gap x y=gap z y ∨ gap z x+gap x y=gap z y+q := by
  have hx := x.isLt
  have hy := y.isLt
  have hz := z.isLt
  unfold gap
  split <;> split <;> split <;> omega

theorem bit_gap_cycle {q : Nat} (hq : 0<q) (t : Nat) (x y z : Fin q) :
    bit q t (gap z x+gap x y)=bit q t (gap z y) := by
  rcases gap_cycle x y z with h|h <;> rw [h]
  exact bit_period q t _ hq

-- Explicit local rules for arbitrary budgets.
def left {q : Nat} (hq : 0<q) (r : Nat) (y : Fin q) : List (Fin q) :=
  (List.range' (r+1) (q-1-r)).map (shift hq y)

def right {q : Nat} (hq : 0<q) (t : Nat) (y : Fin q) : List (Fin q) :=
  ((List.range' 1 (q-1)).filter (fun i => !(bit q t i == 1))).map (shift hq y)

def middle {q : Nat} (hq : 0<q) (r t : Nat) (x z : Fin q) : List (Fin q) :=
  ((List.range' 1 r).filter (fun i => bit q t (gap z x+i) == 1)).map (back hq x)

theorem left_cap {q a : Nat} (hq : 0<q) (y : Fin q) :
    (left hq (q-1-a) y).length ≤ a := by
  simp [left]
  omega

theorem right_cap {q b : Nat} (hq : 0<q) (y : Fin q) :
    (right hq (q-1-b) y).length ≤ b := by
  let t := q-1-b
  have ht : t<q := by omega
  have hcount := shifted_count q t 1 0 (q-1) hq (by omega)
  simp only [Nat.zero_add] at hcount
  have he : 1+(q-1)=q := by omega
  rw [he,Nat.mul_div_cancel_left _ hq,Nat.one_mul,Nat.div_eq_of_lt ht,Nat.sub_zero] at hcount
  have hpart := filter_partition (List.range' 1 (q-1)) (fun i => bit q t i == 1)
  rw [hcount,List.length_range'] at hpart
  simp only [right,List.length_map]
  change ((List.range' 1 (q-1)).filter (fun i => !(bit q t i == 1))).length ≤ b
  omega

theorem middle_cap {q r t c : Nat} (hq : 0<q) (ht : t≤q) (h : r*t≤q*c)
    (x z : Fin q) : (middle hq r t x z).length≤c := by
  rw [middle,List.length_map,shifted_count q t 1 (gap z x) r hq ht]
  have H := window_upper q t (gap z x+1) r c hq h
  omega

theorem left_miss {q r : Nat} (hq : 0<q) (x y : Fin q)
    (_hne : x≠y) (hm : x∉left hq r y) : gap x y≤r := by
  apply Classical.byContradiction
  intro h
  have hl := gap_lt x y
  apply hm
  apply List.mem_map.mpr
  refine ⟨gap x y,?_,shift_gap hq x y⟩
  apply List.mem_range'.mpr
  refine ⟨gap x y-(r+1),?_,?_⟩ <;> omega

theorem right_miss {q t : Nat} (hq : 0<q) (z y : Fin q)
    (hne : z≠y) (hm : z∉right hq t y) : bit q t (gap z y)=1 := by
  apply Classical.byContradiction
  intro h
  apply hm
  apply List.mem_map.mpr
  refine ⟨gap z y,?_,shift_gap hq z y⟩
  apply List.mem_filter.mpr
  constructor
  · have hl := gap_lt z y
    have hp := gap_pos z y hne
    apply List.mem_range'.mpr
    refine ⟨gap z y-1,?_,?_⟩ <;> omega
  · simp [h]

theorem explicit_win {q r t : Nat} (hq : 0<q) (x y z : Fin q)
    (hx : x≠y) (hz : z≠y) :
    x∈left hq r y ∨ z∈right hq t y ∨ y∈middle hq r t x z := by
  by_cases hl : x∈left hq r y
  · exact Or.inl hl
  by_cases hr : z∈right hq t y
  · exact Or.inr (Or.inl hr)
  refine Or.inr (Or.inr ?_)
  have hi := left_miss hq x y hx hl
  have hp := gap_pos x y hx
  have hb := right_miss hq z y hz hr
  apply List.mem_map.mpr
  refine ⟨gap x y,?_,back_gap hq x y⟩
  apply List.mem_filter.mpr
  constructor
  · apply List.mem_range'.mpr
    refine ⟨gap x y-1,?_,?_⟩ <;> omega
  · rw [bit_gap_cycle hq t x y z,hb]
    decide

theorem sufficient {q a b c : Nat} (hq : 0<q) (h : (q-1-a)*(q-1-b)≤q*c) :
    Wins q a b c := by
  refine ⟨left hq (q-1-a),right hq (q-1-b),middle hq (q-1-a) (q-1-b),
    left_cap hq,right_cap hq,?_,fun x y z hx hz => explicit_win hq x y z hx hz⟩
  exact middle_cap hq (by omega) h

-- Exact theorem with the literal proper-path game, not a certificate-only model.
theorem exact_heterogeneous (q a b c : Nat) (hq : 0<q) :
    Wins q a b c ↔ (q-1-a)*(q-1-b)≤q*c := ⟨necessary hq,sufficient hq⟩

#print axioms necessary
#print axioms shifted_count
#print axioms gap_cycle
#print axioms explicit_win
#print axioms exact_heterogeneous
end P3Exact9
