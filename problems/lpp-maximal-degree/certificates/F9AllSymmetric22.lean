import Std

namespace F9AllSymmetric22
abbrev F := Fin 9
abbrev T := Fin 3
abbrev R := Fin 27

def pack (a b : Nat) : F := ⟨a%3+3*(b%3), by omega⟩
def re (x : F) : T := ⟨x.val%3, by omega⟩
def im (x : F) : T := ⟨x.val/3, by omega⟩
def add (x y : F) : F := pack ((re x).val+(re y).val) ((im x).val+(im y).val)
def mul (x y : F) : F := pack ((re x).val*(re y).val+2*(im x).val*(im y).val) ((re x).val*(im y).val+(im x).val*(re y).val)
def frob (x : F) : F := pack (re x).val (2*(im x).val)
def phi (x : F) : F := if re x = 2 then frob x else x

def enc (a b c : Nat) : R := ⟨a%3+3*(b%3)+9*(c%3), by omega⟩
def d0 (c : R) : Nat := c.val%3
def d1 (c : R) : Nat := c.val/3%3
def d2 (c : R) : Nat := c.val/9

def upd (c : R) (a v : T) : R :=
  enc (d0 c + if a=0 then v.val else 0)
      (d1 c + if a=1 then v.val else 0)
      (d2 c + if a=2 then v.val else 0)

def scale (c : R) (b : T) : R := enc (d0 c*b.val) (d1 c*b.val) (d2 c*b.val)
def countSum (c : R) : Nat := (d0 c+d1 c+d2 c)%3
def realSum (c : R) : Nat := (d1 c+2*d2 c)%3
def eps (c : R) (t : Nat) : Nat := if realSum c ≠ 0 ∧ t=realSum c then 2 else 1

def base (c b : R) : F := pack (realSum c)
  (eps c (d0 c)*d0 b + eps c (d1 c)*d1 b + eps c (d2 c)*d2 b)

def col (c b : R) (x : F) : F := base (upd c (re x) 1) (upd b (re x) (im x))
def V := List.finRange 9

def row (c b : R) (mode : T) : List F :=
  V.map (fun x => if mode=1 ∧ im x=1 then add (col c b x) 4
                    else if mode=2 ∧ im x=2 then add (col c b x) 7
                    else col c b x)

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem upd_commute : ∀ c : R, ∀ a b v w : T,
    upd (upd c a v) b w = upd (upd c b w) a v := by decide

theorem count_upd : ∀ c : R, ∀ a : T,
    countSum (upd c a 1) = (countSum c+1)%3 := by decide

theorem scale_upd : ∀ c : R, ∀ a v k : T,
    scale (upd c a v) k = upd (scale c k) a ⟨v.val*k.val%3, by omega⟩ := by decide

theorem scale_one : ∀ c : R, scale c 1 = c := by decide

theorem scale_zero : ∀ k : T, scale 0 k = 0 := by decide

theorem base_equiv : ∀ c b : R, base c (scale b 2) = frob (base c b) := by decide

theorem real_frob : ∀ x : F, re (frob x) = re x := by decide

theorem imag_frob : ∀ x : F, im (frob x) = ⟨(2*(im x).val)%3, by omega⟩ := by decide

theorem phi_involutive : ∀ x : F, phi (phi x) = x := by decide

theorem phi_equiv : ∀ x : F, phi (frob x) = frob (phi x) := by decide

theorem base_rows : ∀ c b : R, (row c b 0).Nodup := by decide

theorem high_rows : ∀ c : R, countSum c=2 → (row c c 1).Nodup := by decide

theorem low_rows : ∀ c : R, countSum c=2 → (row c (scale c 2) 2).Nodup := by decide

-- The literal function on arbitrary input lists. Counts and imaginary sums
-- are stored modulo 3, not bounded by the arity.
def counts : List F → R
| [] => 0
| x::xs => upd (counts xs) (re x) 1

def weights : List F → R
| [] => 0
| x::xs => upd (weights xs) (re x) (im x)

def high (xs : List F) := xs.all (fun x => im x == 1)
def low (xs : List F) := xs.all (fun x => im x == 2)
theorem add_zero : ∀ x : F, add x 0 = x := by decide
theorem zero_add : ∀ x : F, add 0 x = x := by decide
def H (xs : List F) : F :=
  add (add (base (counts xs) (weights xs)) (if high xs then 4 else 0))
    (if low xs then 7 else 0)

def Fsym (xs : List F) : F := H (xs.map phi)

theorem counts_perm {xs ys : List F} (h : xs.Perm ys) : counts xs = counts ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [counts, ih]
  | swap x y xs => simp only [counts]; exact upd_commute _ _ _ _ _
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem weights_perm {xs ys : List F} (h : xs.Perm ys) : weights xs = weights ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [weights, ih]
  | swap x y xs => simp only [weights]; exact upd_commute _ _ _ _ _
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem H_perm {xs ys : List F} (h : xs.Perm ys) : H xs = H ys := by
  unfold H high low
  rw [counts_perm h, weights_perm h, h.all_eq, h.all_eq]

theorem Fsym_perm {xs ys : List F} (h : xs.Perm ys) : Fsym xs = Fsym ys :=
  H_perm (h.map phi)

theorem count_length (xs : List F) : countSum (counts xs) = xs.length%3 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [counts,count_upd,ih,List.length_cons]; omega

theorem uniform_weights (k : T) (xs : List F) (h : xs.all (fun x => im x == k) = true) :
    weights xs = scale (counts xs) k := by
  induction xs with
  | nil => exact (scale_zero k).symm
  | cons x xs ih =>
    simp only [List.all_cons,Bool.and_eq_true,beq_iff_eq] at h
    simp only [weights,counts,ih h.2,scale_upd,h.1]
    congr 1
    apply Fin.ext
    simp [Nat.mod_eq_of_lt k.isLt]

theorem high_low_disjoint (xs : List F) (hn : xs ≠ []) (hh : high xs = true) : low xs = false := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    simp only [high,List.all_cons,Bool.and_eq_true,beq_iff_eq] at hh
    simp [low,hh.1]

theorem low_high_disjoint (xs : List F) (hn : xs ≠ []) (hl : low xs = true) : high xs = false := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    simp only [low,List.all_cons,Bool.and_eq_true,beq_iff_eq] at hl
    simp [high,hl.1]

theorem high_cons (x : F) (xs : List F) : high (x::xs) = ((im x == 1) && high xs) := rfl
theorem low_cons (x : F) (xs : List F) : low (x::xs) = ((im x == 2) && low xs) := rfl

def rowColor (c b : R) (mode : T) (x : F) : F :=
  if mode=1 ∧ im x=1 then add (col c b x) 4
  else if mode=2 ∧ im x=2 then add (col c b x) 7
  else col c b x

theorem row_inj (c b : R) (mode : T) (h : (row c b mode).Nodup) {x y : F}
    (he : rowColor c b mode x = rowColor c b mode y) : x=y := by
  have hx : x.val < (row c b mode).length := by simp [row,V]
  have hy : y.val < (row c b mode).length := by simp [row,V]
  have he' : (row c b mode)[x.val] = (row c b mode)[y.val] := by
    simpa [row,V,rowColor] using he
  exact Fin.ext ((h.getElem_inj).mp he')

theorem H_latin (xs : List F) (hn : xs ≠ []) (hm : xs.length%3=2) {x y : F}
    (h : H (x::xs) = H (y::xs)) : x=y := by
  have hc : countSum (counts xs)=2 := (count_length xs).trans hm
  cases hh : high xs with
  | true =>
    have hl := high_low_disjoint xs hn hh
    have hb : weights xs = counts xs := (uniform_weights 1 xs hh).trans (scale_one _)
    apply row_inj (counts xs) (counts xs) 1 (high_rows _ hc)
    simpa [H,high_cons,low_cons,counts,weights,col,rowColor,hh,hl,hb,add_zero,apply_ite] using h
  | false =>
    cases hl : low xs with
    | true =>
      have hb : weights xs = scale (counts xs) 2 := uniform_weights 2 xs hl
      apply row_inj (counts xs) (scale (counts xs) 2) 2 (low_rows _ hc)
      simpa [H,high_cons,low_cons,counts,weights,col,rowColor,hh,hl,hb,add_zero,apply_ite] using h
    | false =>
      apply row_inj (counts xs) (weights xs) 0 (base_rows _ _)
      simpa [H,high_cons,low_cons,counts,weights,col,rowColor,hh,hl,add_zero,apply_ite] using h

theorem Fsym_latin (xs : List F) (hm : xs.length%3=2) {x y : F}
    (h : Fsym (x::xs) = Fsym (y::xs)) : x=y := by
  have hn : xs.map phi ≠ [] := by
    intro he
    have hlen : xs.length = 0 := by simpa only [List.length_map,List.length_nil] using congrArg List.length he
    omega
  have hxy : phi x = phi y := H_latin (xs.map phi) hn (by simpa using hm) h
  rw [← phi_involutive x, ← phi_involutive y, hxy]

theorem add_assoc : ∀ a b c : F, add (add a b) c = add a (add b c) := by decide
theorem add_comm : ∀ a b : F, add a b = add b a := by decide
theorem mul_add : ∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c) := by decide
theorem mul_zero : ∀ a : F, mul a 0 = 0 := by decide
theorem frob_add : ∀ a b : F, frob (add a b) = add (frob a) (frob b) := by decide
theorem frob_high : ∀ x : F, (im (frob x) == 1) = (im x == 2) := by decide
theorem frob_low : ∀ x : F, (im (frob x) == 2) = (im x == 1) := by decide

theorem counts_frob (xs : List F) : counts (xs.map frob) = counts xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [counts,real_frob,ih]

theorem weights_frob (xs : List F) : weights (xs.map frob) = scale (weights xs) 2 := by
  induction xs with
  | nil => exact (scale_zero 2).symm
  | cons x xs ih => simp [weights,real_frob,imag_frob,ih,scale_upd,Nat.mul_comm]

theorem high_frob (xs : List F) : high (xs.map frob) = low xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,high_cons,low_cons,frob_high,ih]

theorem low_frob (xs : List F) : low (xs.map frob) = high xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,high_cons,low_cons,frob_low,ih]

theorem H_equiv (xs : List F) : H (xs.map frob) = frob (H xs) := by
  rw [H,H,counts_frob,weights_frob,base_equiv,high_frob,low_frob,frob_add,frob_add]
  have f0 : frob 0 = 0 := rfl
  have f4 : frob 4 = 7 := rfl
  have f7 : frob 7 = 4 := rfl
  cases high xs <;> cases low xs <;> simp [f0,f4,f7,add_zero]
  rw [add_assoc,add_comm 4 7,←add_assoc]

theorem Fsym_equiv (xs : List F) : Fsym (xs.map frob) = frob (Fsym xs) := by
  unfold Fsym
  rw [← H_equiv,List.map_map,List.map_map]
  have he : phi ∘ frob = frob ∘ phi := funext phi_equiv
  rw [he]

-- A literal nine-element field sum. The following moment recurrence visits
-- every input word once, multiplying by its symbols as it recurses.
def sum9 (f : F → F) : F := (V.map f).foldr add 0

theorem sum_list_add (xs : List F) (f g : F → F) :
    (xs.map (fun x => add (f x) (g x))).foldr add 0 =
      add ((xs.map f).foldr add 0) ((xs.map g).foldr add 0) := by
  induction xs with
  | nil => exact (zero_add 0).symm
  | cons x xs ih =>
    simp only [List.map_cons,List.foldr_cons,ih]
    rw [add_assoc,add_assoc,←add_assoc (g x),add_comm (g x),add_assoc]

theorem sum9_add (f g : F → F) :
    sum9 (fun x => add (f x) (g x)) = add (sum9 f) (sum9 g) :=
  sum_list_add V f g

theorem sum9_zero : sum9 (fun _ => 0) = 0 := by decide

def moment (f : List F → F) : Nat → List F → F
| 0, xs => f xs
| n+1, xs => sum9 (fun x => mul x (moment f n (x::xs)))

def baseSym (xs : List F) := base (counts (xs.map phi)) (weights (xs.map phi))
def tradeHigh (xs : List F) : F := if high (xs.map phi) then 4 else 0
def tradeLow (xs : List F) : F := if low (xs.map phi) then 7 else 0

theorem moment_add (f g : List F → F) (n : Nat) (xs : List F) :
    moment (fun ys => add (f ys) (g ys)) n xs = add (moment f n xs) (moment g n xs) := by
  induction n generalizing xs with
  | zero => rfl
  | succ n ih => simp only [moment,ih,mul_add,sum9_add]

-- For fixed real statistics, the imaginary coordinate is affine in weights.
def digit (c : R) (a : T) : Nat := if a=0 then d0 c else if a=1 then d1 c else d2 c
def imagTerm (c : R) (a v : T) : F := pack 0 (eps c (digit c a)*v.val)

theorem base_weight_add : ∀ c b : R, ∀ a v : T,
    base c (upd b a v) = add (base c b) (imagTerm c a v) := by decide

theorem re_phi : ∀ x : F, re (phi x) = re x := by decide

def choose3 (a : T) (z0 z1 z2 : F) : F := if a=0 then z0 else if a=1 then z1 else z2

theorem choose_id (g : T → F) (a : T) : choose3 a (g 0) (g 1) (g 2) = g a := by
  have ha : a=0 ∨ a=1 ∨ a=2 := by decide +revert
  rcases ha with rfl|rfl|rfl <;> simp [choose3]

theorem real_cancel3 : ∀ z0 z1 z2 : F,
    sum9 (fun x => mul x (choose3 (re x) z0 z1 z2)) = 0 := by decide

theorem real_only_cancel (g : T → F) : sum9 (fun x => mul x (g (re x))) = 0 := by
  simpa only [choose_id] using real_cancel3 (g 0) (g 1) (g 2)

def innerCore (c : R) : F := sum9 (fun y => mul y
    (imagTerm (upd c (re y) 1) (re y) (im (phi y))))

theorem inner_cancel (c b : R) : sum9 (fun y => mul y (col c b (phi y))) = innerCore c := by
  unfold col innerCore
  simp only [re_phi,base_weight_add,mul_add,sum9_add]
  rw [real_only_cancel (fun a => base (upd c a 1) b),zero_add]

theorem base_double (c b : R) :
    sum9 (fun x => mul x (sum9 (fun y => mul y
      (col (upd c (re (phi x)) 1) (upd b (re (phi x)) (im (phi x))) (phi y))))) = 0 := by
  simp only [inner_cancel,re_phi]
  exact real_only_cancel (fun a => innerCore (upd c a 1))

theorem base_moment_two (xs : List F) : moment baseSym 2 xs = 0 :=
  base_double (counts (xs.map phi)) (weights (xs.map phi))

theorem base_moment_many (n : Nat) (xs : List F) : moment baseSym (n+2) xs = 0 := by
  induction n generalizing xs with
  | zero => exact base_moment_two xs
  | succ n ih =>
    change sum9 (fun x => mul x (moment baseSym (n+2) (x::xs))) = 0
    simp only [ih,mul_zero,sum9_zero]

def hpow : Nat → F
| 0 => 4
| n+1 => mul 3 (hpow n)
def lpow : Nat → F
| 0 => 7
| n+1 => mul 6 (lpow n)

theorem sumHighStep : ∀ z : F, sum9 (fun x => mul x (if im (phi x)=1 then z else 0)) = mul 3 z := by decide
theorem sumLowStep : ∀ z : F, sum9 (fun x => mul x (if im (phi x)=2 then z else 0)) = mul 6 z := by decide

theorem moment_high (n : Nat) (xs : List F) :
    moment tradeHigh n xs = if high (xs.map phi) then hpow n else 0 := by
  induction n generalizing xs with
  | zero => rfl
  | succ n ih =>
    simp only [moment,ih,List.map_cons,high_cons,hpow]
    cases hh : high (xs.map phi) with
    | false => simp only [Bool.and_false,Bool.false_eq_true,ite_false,mul_zero,sum9_zero]
    | true => simpa only [Bool.and_true,ite_true,beq_iff_eq] using sumHighStep (hpow n)

theorem moment_low (n : Nat) (xs : List F) :
    moment tradeLow n xs = if low (xs.map phi) then lpow n else 0 := by
  induction n generalizing xs with
  | zero => rfl
  | succ n ih =>
    simp only [moment,ih,List.map_cons,low_cons,lpow]
    cases hl : low (xs.map phi) with
    | false => simp only [Bool.and_false,Bool.false_eq_true,ite_false,mul_zero,sum9_zero]
    | true => simpa only [Bool.and_true,ite_true,beq_iff_eq] using sumLowStep (lpow n)

def orbit (h l : F) : Prop :=
    (h=4 ∧ l=7) ∨ (h=5 ∧ l=8) ∨ (h=8 ∧ l=5) ∨ (h=7 ∧ l=4)
instance (h l : F) : Decidable (orbit h l) := by unfold orbit; infer_instance

theorem orbit_step : ∀ h l : F, orbit h l → orbit (mul 3 h) (mul 6 l) := by decide
theorem orbit_nonzero : ∀ h l : F, orbit h l → add h l ≠ 0 := by decide

theorem powers_orbit (n : Nat) : orbit (hpow n) (lpow n) := by
  induction n with
  | zero => exact Or.inl ⟨rfl,rfl⟩
  | succ n ih => exact orbit_step _ _ ih

theorem moment_nonzero (n : Nat) (hn : 2 ≤ n) : moment Fsym n [] ≠ 0 := by
  obtain ⟨k,rfl⟩ : ∃ k, n=k+2 := ⟨n-2, by omega⟩
  change moment (fun ys => add (add (baseSym ys) (tradeHigh ys)) (tradeLow ys)) (k+2) [] ≠ 0
  rw [moment_add,moment_add,base_moment_many,moment_high,moment_low]
  change add (add 0 (hpow (k+2))) (lpow (k+2)) ≠ 0
  rw [zero_add]
  exact orbit_nonzero _ _ (powers_orbit _)

#print axioms H_perm
#print axioms Fsym_perm
#print axioms H_latin
#print axioms Fsym_latin
#print axioms H_equiv
#print axioms Fsym_equiv
#print axioms base_double
#print axioms base_moment_many
#print axioms moment_high
#print axioms moment_low
#print axioms moment_nonzero
end F9AllSymmetric22
