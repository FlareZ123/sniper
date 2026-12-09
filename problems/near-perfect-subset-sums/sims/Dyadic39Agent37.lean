import Std
namespace Dyadic39

def bxor (f g : β → Bool) : β → Bool := fun x => f x ^^ g x
def shift (act : α → β → β) (a : α) (f : β → Bool) : β → Bool := fun x => f (act a x)
def diff (act : α → β → β) (a : α) (f : β → Bool) : β → Bool := bxor (shift act a f) f

def parity (xs : List Bool) : Bool := xs.foldr Bool.xor false

def chooseRow : Nat → List Bool
  | 0 => [true]
  | n+1 => let r := chooseRow n; (List.range (n+2)).map (fun k => r.getD k false ^^ (if k = 0 then false else r.getD (k-1) false))

def chooseB (n k : Nat) : Bool := (chooseRow n).getD k false

@[simp] theorem row_length (n : Nat) : (chooseRow n).length = n+1 := by
  cases n <;> simp [chooseRow]

theorem chooseB_zero (n : Nat) : chooseB n 0 = true := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold chooseB at *
    simpa [chooseRow,List.getD_eq_getElem?_getD] using ih

theorem chooseB_large (n k : Nat) (h : n < k) : chooseB n k = false := by
  have hh : (chooseRow n).length ≤ k := by simp; omega
  simp [chooseB,List.getD_eq_getElem?_getD,List.getElem?_eq_none hh]

theorem chooseB_pascal (n k : Nat) : chooseB (n+1) (k+1) = (chooseB n (k+1) ^^ chooseB n k) := by
  by_cases hk : k ≤ n
  · unfold chooseB
    simp [chooseRow,List.getD_eq_getElem?_getD,show k+1<n+2 by omega]
  · rw [chooseB_large (n+1) (k+1) (by omega),chooseB_large n (k+1) (by omega),chooseB_large n k (by omega)]
    rfl

def weight : Nat → Nat → Nat → Bool
  | n,k,0 => chooseB n k
  | 0,_,_+1 => false
  | _+1,0,_+1 => false
  | n+1,k+1,j+1 => weight n k j

theorem weight_pascal (n k j : Nat) (h : j ≤ n) :
    weight (n+1) (k+1) j = (weight n (k+1) j ^^ weight n k j) := by
  induction j generalizing n k with
  | zero => simpa [weight] using chooseB_pascal n k
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      cases k with
      | zero =>
        simp only [weight]
        cases j with
        | zero => simp [weight,chooseB_zero]
        | succ j => cases n <;> simp [weight]
      | succ k => simp only [weight]; exact ih n k (by omega)

def ss (act : α → β → β) (z : β) : List α → Nat → (β → Bool) → Bool
  | _,0,f => f z
  | [],_+1,_ => false
  | a::xs,k+1,f => ss act z xs (k+1) f ^^ ss act z xs k (shift act a f)

def ex (act : α → β → β) (z : β) : List α → (Nat → Bool) → (β → Bool) → Bool
  | [],w,f => w 0 && f z
  | a::xs,w,f => ex act z xs w f ^^ ex act z xs (fun j => w (j+1)) (diff act a f)

theorem ex_w_congr (act : α → β → β) (z : β) (xs : List α) (w v : Nat → Bool) (f : β → Bool)
    (h : ∀ j ≤ xs.length, w j = v j) : ex act z xs w f = ex act z xs v f := by
  induction xs generalizing w v f with
  | nil => simp [ex,h 0 (by simp)]
  | cons a xs ih =>
    simp only [ex]
    rw [ih w v f (fun j hj => h j (by simp; omega))]
    rw [ih (fun j => w (j+1)) (fun j => v (j+1)) (diff act a f) (fun j hj => h (j+1) (by simp; omega))]

theorem ex_w_xor (act : α → β → β) (z : β) (xs : List α) (w v : Nat → Bool) (f : β → Bool) :
    ex act z xs (bxor w v) f = (ex act z xs w f ^^ ex act z xs v f) := by
  induction xs generalizing w v f with
  | nil => simp [ex,bxor]; cases w 0 <;> cases v 0 <;> cases f z <;> rfl
  | cons a xs ih =>
    simp only [ex]
    rw [ih]
    change ((ex act z xs w f ^^ ex act z xs v f) ^^ ex act z xs (bxor (fun j => w (j+1)) (fun j => v (j+1))) (diff act a f)) = _
    rw [ih]
    generalize ex act z xs w f = b
    generalize ex act z xs v f = c
    generalize ex act z xs (fun j => w (j+1)) (diff act a f) = d
    generalize ex act z xs (fun j => v (j+1)) (diff act a f) = e
    cases b <;> cases c <;> cases d <;> cases e <;> rfl

theorem diff_xor (act : α → β → β) (a : α) (f g : β → Bool) : diff act a (bxor f g) = bxor (diff act a f) (diff act a g) := by
  funext x
  simp only [diff,bxor,shift]
  cases f (act a x) <;> cases g (act a x) <;> cases f x <;> cases g x <;> rfl

theorem ex_f_xor (act : α → β → β) (z : β) (xs : List α) (w : Nat → Bool) (f g : β → Bool) :
    ex act z xs w (bxor f g) = (ex act z xs w f ^^ ex act z xs w g) := by
  induction xs generalizing w f g with
  | nil => simp [ex,bxor]; cases w 0 <;> cases f z <;> cases g z <;> rfl
  | cons a xs ih =>
    simp only [ex,diff_xor,ih]
    generalize ex act z xs w f = b
    generalize ex act z xs w g = c
    generalize ex act z xs (fun j => w (j+1)) (diff act a f) = d
    generalize ex act z xs (fun j => w (j+1)) (diff act a g) = e
    cases b <;> cases c <;> cases d <;> cases e <;> rfl

theorem ex_w_false (act : α → β → β) (z : β) (xs : List α) (f : β → Bool) : ex act z xs (fun _ => false) f = false := by
  induction xs generalizing f with
  | nil => rfl
  | cons a xs ih => simp [ex,ih]

theorem ex_w_zero (act : α → β → β) (z : β) (xs : List α) (f : β → Bool) : ex act z xs (fun j => j == 0) f = f z := by
  induction xs generalizing f with
  | nil => rfl
  | cons a xs ih => simp [ex,ih,ex_w_false]

theorem weight_zero (n j : Nat) : weight n 0 j = (j == 0) := by
  cases j <;> cases n <;> simp [weight,chooseB_zero]

theorem ss_expand (act : α → β → β) (z : β) (xs : List α) (k : Nat) (f : β → Bool) :
    ss act z xs k f = ex act z xs (weight xs.length k) f := by
  induction xs generalizing k f with
  | nil => cases k <;> simp [ss,ex,weight,chooseB,chooseRow]
  | cons a xs ih =>
    cases k with
    | zero =>
      rw [ss, ex_w_congr act z (a::xs) _ (fun j => j == 0) f (fun j _ => weight_zero _ j),ex_w_zero]
    | succ k =>
      simp only [ss,ex,List.length_cons,ih]
      have hw : ex act z xs (weight (xs.length+1) (k+1)) f = ex act z xs (bxor (weight xs.length (k+1)) (weight xs.length k)) f :=
        ex_w_congr act z xs _ _ f (fun j hj => weight_pascal xs.length k j hj)
      rw [hw,ex_w_xor]
      have hs : shift act a f = bxor f (diff act a f) := by
        funext x; simp [shift,bxor,diff]; cases f x <;> cases f (act a x) <;> rfl
      rw [hs,ex_f_xor]
      simp only [weight]
      generalize ex act z xs (weight xs.length (k+1)) f = b
      generalize ex act z xs (weight xs.length k) f = c
      generalize ex act z xs (weight xs.length k) (diff act a f) = d
      cases b <;> cases c <;> cases d <;> rfl


-- Selection by index, rather than by distinct projected values.
def choices : List α → Nat → List (List α)
  | _,0 => [[]]
  | [],_+1 => []
  | a::xs,k+1 => choices xs (k+1) ++ (choices xs k).map (a::·)

def allChoices : List α → List (List α)
  | [] => [[]]
  | a::xs => allChoices xs ++ (allChoices xs).map (a::·)

theorem parity_append (xs ys : List Bool) : parity (xs++ys) = (parity xs ^^ parity ys) := by
  induction xs with
  | nil => simp [parity]
  | cons a xs ih =>
    simp only [List.cons_append,parity,List.foldr_cons] at *
    rw [ih,Bool.xor_assoc]

theorem ss_choices (act : α → β → β) (z : β) (xs : List α) (k : Nat) (f : β → Bool) :
  ss act z xs k f = parity ((choices xs k).map (fun ys => f (ys.foldr act z))) := by
  induction xs generalizing k f with
  | nil => cases k <;> simp [ss,choices,parity]
  | cons a xs ih =>
    cases k with
    | zero => simp [ss,choices,parity]
    | succ k => simp [ss,choices,parity_append,List.map_map,Function.comp_def,ih,shift]

def iterDiff {β : Type} (act : α → β → β) (ys : List α) (f : β → Bool) : β → Bool :=
  ys.foldl (fun g a => diff act a g) f

theorem ex_choices {β : Type} (act : α → β → β) (z : β) (xs : List α) (w : Nat → Bool) (f : β → Bool) :
  ex act z xs w f = parity ((allChoices xs).map (fun ys => w ys.length && iterDiff act ys f z)) := by
  induction xs generalizing w f with
  | nil => simp [ex,allChoices,parity,iterDiff]
  | cons a xs ih => simp [ex,allChoices,parity_append,List.map_map,Function.comp_def,ih,iterDiff]

theorem allChoices_length_le (xs ys : List α) (h : ys ∈ allChoices xs) : ys.length ≤ xs.length := by
  induction xs generalizing ys with
  | nil => simp [allChoices] at h; simp [h]
  | cons a xs ih =>
    simp [allChoices] at h
    rcases h with h | ⟨zs,h,rfl⟩
    · have := ih ys h; simp; omega
    · simp [ih zs h]

theorem parity_congr_map (xs : List α) (f g : α → Bool) (h : ∀ a ∈ xs, f a = g a) :
    parity (xs.map f) = parity (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, parity,List.foldr_cons]
    rw [h a (by simp)]
    change (g a ^^ parity (xs.map f)) = (g a ^^ parity (xs.map g))
    rw [ih (fun b hb => h b (by simp [hb]))]

theorem parity_zero_map (xs : List α) : parity (xs.map (fun _ => false)) = false := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change (false ^^ parity (xs.map (fun _ => false))) = false
    simp [ih]

theorem parity_count (xs : List α) (f : α → Bool) : parity (xs.map f) = (xs.countP f % 2 == 1) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, parity, List.foldr_cons, List.countP_cons]
    change (f a ^^ parity (xs.map f)) = _
    rw [ih]
    cases h : f a
    · simp
    · simp only [Bool.true_xor, Nat.add_mod, Nat.mod_mod]
      generalize he : xs.countP f % 2 = b
      have hb : b < 2 := he ▸ Nat.mod_lt _ (by decide)
      have hcases : b = 0 ∨ b = 1 := by omega
      rcases hcases with rfl | rfl <;> decide

theorem weight39_lower : ∀ j : Fin 15, weight 78 39 j.val = false := by decide +kernel

theorem weight39_top : weight 78 39 15 = true := by decide +kernel


-- Canonical packed coordinates, in order C16, C8*C2, C4*C4,
-- C4*C2*C2, C2*C2*C2*C2. Low coordinate occupies low bits.
def add16 (s : Fin 5) (a x : Fin 16) : Fin 16 := Fin.ofNat 16 <|
  match s.val with
  | 0 => a.val+x.val
  | 1 => (a.val+x.val)%8 + 8*((a.val/8+x.val/8)%2)
  | 2 => (a.val+x.val)%4 + 4*((a.val/4+x.val/4)%4)
  | 3 => (a.val+x.val)%4 + 4*((a.val/4+x.val/4)%2) + 8*((a.val/8+x.val/8)%2)
  | _ => a.val ^^^ x.val

def deg (s : Fin 5) (j : Fin 16) : Nat :=
  match s.val with
  | 0 => j.val
  | 1 => j.val%8+j.val/8
  | 2 => j.val%4+j.val/4
  | 3 => j.val%4+(j.val/4)%2+j.val/8
  | _ => j.val%2+(j.val/2)%2+(j.val/4)%2+j.val/8

def leCoords (s : Fin 5) (i j : Fin 16) : Bool :=
  match s.val with
  | 0 => decide (i.val ≤ j.val)
  | 1 => decide (i.val%8 ≤ j.val%8 ∧ i.val/8 ≤ j.val/8)
  | 2 => decide (i.val%4 ≤ j.val%4 ∧ i.val/4 ≤ j.val/4)
  | 3 => decide (i.val%4 ≤ j.val%4 ∧ (i.val/4)%2 ≤ (j.val/4)%2 ∧ i.val/8 ≤ j.val/8)
  | _ => (i.val &&& j.val) == i.val

def mono (j x : Fin 16) : Bool := (j.val &&& x.val) == j.val

def diffTerms (s : Fin 5) (a j : Fin 16) : List (Fin 16) :=
  (List.finRange 16).filter (fun i => (i != j) && leCoords s i j && mono (Fin.ofNat 16 (j.val-i.val)) a)

def polyEval (ts : List (Fin 16)) (x : Fin 16) : Bool := parity (ts.map (fun j => mono j x))

-- Product Vandermonde modulo two, with the highest term removed.
-- Finite checks are for all coordinate values, not sampled functions.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem diff_table (s : Fin 5) (a j x : Fin 16) :
  diff (add16 s) a (mono j) x = polyEval (diffTerms s a j) x := by
  have h : ∀ (s : Fin 5) (a j x : Fin 16), diff (add16 s) a (mono j) x = polyEval (diffTerms s a j) x := by decide +kernel
  exact h s a j x

set_option maxHeartbeats 0 in
theorem terms_drop (s : Fin 5) (a i j : Fin 16) (h : i ∈ diffTerms s a j) : deg s i < deg s j := by
  have hs : ∀ (s : Fin 5) (a i j : Fin 16), i ∈ diffTerms s a j → deg s i < deg s j := by decide +kernel
  exact hs s a i j h

set_option maxHeartbeats 0 in
theorem terms_lead (a j : Fin 16) (hj : 0 < j.val) :
    (diffTerms 0 a j).countP (fun i => i.val+1 == j.val) = (if a.val % 2 == 1 then 1 else 0) := by
  have hs : ∀ (a j : Fin 16), 0 < j.val → (diffTerms 0 a j).countP (fun i => i.val+1 == j.val) = (if a.val % 2 == 1 then 1 else 0) := by decide +kernel
  exact hs a j hj


theorem iter_xor (act : α → β → β) (ys : List α) (f g : β → Bool) :
  iterDiff act ys (bxor f g) = bxor (iterDiff act ys f) (iterDiff act ys g) := by
  induction ys generalizing f g with
  | nil => rfl
  | cons a ys ih => simp only [iterDiff,List.foldl_cons] at *; rw [diff_xor,ih]

theorem iter_false (act : α → β → β) (ys : List α) : iterDiff act ys (fun _ => false) = (fun _ => false) := by
  induction ys with
  | nil => rfl
  | cons a ys ih =>
    change iterDiff act ys (diff act a (fun _ => false)) = _
    rw [show diff act a (fun _ => false) = (fun _ => false) from rfl,ih]

theorem poly_cons (t : Fin 16) (ts : List (Fin 16)) : polyEval (t::ts) = bxor (mono t) (polyEval ts) := rfl

theorem iter_poly (s : Fin 5) (ys ts : List (Fin 16)) (x : Fin 16) :
    iterDiff (add16 s) ys (polyEval ts) x = parity (ts.map (fun j => iterDiff (add16 s) ys (mono j) x)) := by
  induction ts with
  | nil =>
    rw [show polyEval [] = (fun _ => false) from rfl,iter_false]
    rfl
  | cons t ts ih =>
    rw [poly_cons,iter_xor]
    change (iterDiff (add16 s) ys (mono t) x ^^ iterDiff (add16 s) ys (polyEval ts) x) = _
    rw [ih]
    rfl

theorem iter_vanish (s : Fin 5) (ys : List (Fin 16)) (j x : Fin 16) (h : deg s j < ys.length) :
    iterDiff (add16 s) ys (mono j) x = false := by
  induction ys generalizing j x with
  | nil => simp at h
  | cons a ys ih =>
    change iterDiff (add16 s) ys (diff (add16 s) a (mono j)) x = false
    rw [show diff (add16 s) a (mono j) = polyEval (diffTerms s a j) from funext (diff_table s a j),iter_poly]
    rw [parity_congr_map _ _ (fun _ => false) (fun i hi => ih i x (by have := terms_drop s a i j hi; simp at h; omega)),parity_zero_map]

def odd (a : Fin 16) : Bool := a.val%2 == 1

theorem iter_cyclic_top (ys : List (Fin 16)) (j x : Fin 16) (h : ys.length = j.val) :
    iterDiff (add16 0) ys (mono j) x = ys.all odd := by
  induction ys generalizing j x with
  | nil =>
    have hj : j.val = 0 := by simpa using h.symm
    simp [iterDiff,mono,hj]
  | cons a ys ih =>
    change iterDiff (add16 0) ys (diff (add16 0) a (mono j)) x = (odd a && ys.all odd)
    rw [show diff (add16 0) a (mono j) = polyEval (diffTerms 0 a j) from funext (diff_table 0 a j),iter_poly]
    rw [parity_congr_map _ _ (fun i => (i.val+1 == j.val) && ys.all odd)]
    · cases hall : ys.all odd
      · simp [parity_zero_map]
      · simp only [Bool.and_true]
        rw [parity_count,terms_lead a j (by simp at h; omega)]
        simp [odd]
        split <;> simp_all
    · intro i hi
      have hd := terms_drop 0 a i j hi
      change i.val < j.val at hd
      simp only [List.length_cons] at h
      by_cases he : i.val+1 = j.val
      · have hy : ys.length = i.val := by omega
        rw [ih i x hy]
        simp [he]
      · have hy : deg 0 i < ys.length := by change i.val < ys.length; omega
        simp [he,iter_vanish 0 ys i x hy]

theorem max_degree_noncyclic (s : Fin 5) (h : s ≠ 0) (j : Fin 16) : deg s j ≤ 8 := by
  have h' : ∀ (s : Fin 5) (j : Fin 16), s ≠ 0 → deg s j ≤ 8 := by decide +kernel
  exact h' s j h

theorem mono15_target (x : Fin 16) : mono 15 x = (x == 15) := by
  have h : ∀ x : Fin 16, mono 15 x = (x == 15) := by decide +kernel
  exact h x

theorem noncyclic39 (s : Fin 5) (hs : s ≠ 0) (xs : List (Fin 16)) (h : xs.length = 78) :
    (choices xs 39).countP (fun ys => ys.foldr (add16 s) 0 == 15) % 2 = 0 := by
  have hss : ss (add16 s) 0 xs 39 (mono 15) = false := by
    rw [ss_expand,h,ex_choices,parity_congr_map _ _ (fun _ => false),parity_zero_map]
    intro ys hy
    by_cases hlt : ys.length < 15
    · have h' := weight39_lower ⟨ys.length,hlt⟩
      simp [h']
    · have hd : deg s 15 < ys.length := by have := max_degree_noncyclic s hs 15; omega
      simp [iter_vanish s ys 15 0 hd]
  rw [ss_choices,parity_congr_map _ _ (fun ys => ys.foldr (add16 s) 0 == 15) (by intro ys _; exact mono15_target _),parity_count] at hss
  simp at hss
  omega

theorem allChoices_odd_count (xs : List (Fin 16)) (k : Nat) :
    parity ((allChoices xs).map (fun ys => (ys.length == k) && ys.all odd)) = chooseB (xs.countP odd) k := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons a xs ih =>
    simp only [allChoices,List.map_append,parity_append,List.map_map,Function.comp_def,List.length_cons,List.all_cons,List.countP_cons]
    cases k with
    | zero =>
      rw [ih]
      simp only [chooseB_zero]
      rw [parity_congr_map _ _ (fun _ => false) (by intro y hy; simp),parity_zero_map]
      simp
    | succ k =>
      rw [ih]
      cases ha : odd a
      · simp only [Bool.false_and,Bool.and_false]
        rw [parity_zero_map]
        simp
      · simp only [Bool.true_and,ite_true]
        rw [parity_congr_map _ _ (fun ys => (ys.length == k) && ys.all odd) (by intro ys hy; simp),ih]
        rw [chooseB_pascal]

theorem cyclic39_parity (xs : List (Fin 16)) (h : xs.length = 78) :
    ((choices xs 39).countP (fun ys => ys.foldr (add16 0) 0 == 15) % 2 == 1) = chooseB (xs.countP odd) 15 := by
  have hss : ss (add16 0) 0 xs 39 (mono 15) = chooseB (xs.countP odd) 15 := by
    rw [ss_expand,h,ex_choices,parity_congr_map _ _ (fun ys => (ys.length == 15) && ys.all odd),allChoices_odd_count]
    intro ys hy
    rcases Nat.lt_trichotomy ys.length 15 with hlt | heq | hgt
    · have hw := weight39_lower ⟨ys.length,hlt⟩
      simp [hw,show ys.length ≠ 15 by omega]
    · rw [heq,weight39_top,iter_cyclic_top ys 15 0 (by exact heq)]
      simp
    · have hd : deg 0 15 < ys.length := hgt
      simp [iter_vanish 0 ys 15 0 hd,show ys.length ≠ 15 by omega]
  rw [ss_choices,parity_congr_map _ _ (fun ys => ys.foldr (add16 0) 0 == 15) (by intro ys _; exact mono15_target _),parity_count] at hss
  exact hss

theorem chooseB_15_mod16 : ∀ b : Fin 79, chooseB b.val 15 = (b.val%16 == 15) := by decide +kernel

theorem cyclic39_odd_counts (xs : List (Fin 16)) (h : xs.length = 78)
    (hp : (choices xs 39).countP (fun ys => ys.foldr (add16 0) 0 == 15) % 2 = 1) :
    xs.countP odd = 15 ∨ xs.countP odd = 31 ∨ xs.countP odd = 47 ∨ xs.countP odd = 63 := by
  have hb : xs.countP odd ≤ 78 := h ▸ List.countP_le_length
  have hs := cyclic39_parity xs h
  rw [hp,show (1 == 1) = true from rfl,chooseB_15_mod16 ⟨xs.countP odd,by omega⟩] at hs
  simp at hs
  omega


-- Derive the odd fibre count from uniformity rather than assume it.
def natRow : Nat → List Nat
  | 0 => [1]
  | n+1 => let r := natRow n; (List.range (n+2)).map (fun k => r.getD k 0 + (if k = 0 then 0 else r.getD (k-1) 0))

def chooseN (n k : Nat) : Nat := (natRow n).getD k 0

@[simp] theorem natRow_length (n : Nat) : (natRow n).length = n+1 := by cases n <;> simp [natRow]

theorem chooseN_zero (n : Nat) : chooseN n 0 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => unfold chooseN at *; simpa [natRow,List.getD_eq_getElem?_getD] using ih

theorem chooseN_large (n k : Nat) (h : n < k) : chooseN n k = 0 := by
  have hh : (natRow n).length ≤ k := by simp; omega
  simp [chooseN,List.getD_eq_getElem?_getD,List.getElem?_eq_none hh]

theorem chooseN_pascal (n k : Nat) : chooseN (n+1) (k+1) = chooseN n (k+1) + chooseN n k := by
  by_cases hk : k ≤ n
  · unfold chooseN
    simp [natRow,List.getD_eq_getElem?_getD,show k+1<n+2 by omega]
  · rw [chooseN_large (n+1) (k+1) (by omega),chooseN_large n (k+1) (by omega),chooseN_large n k (by omega)]

theorem choices_length (xs : List α) (k : Nat) : (choices xs k).length = chooseN xs.length k := by
  induction xs generalizing k with
  | nil => cases k with | zero => rfl | succ k => simp [choices,chooseN_large]
  | cons a xs ih =>
    cases k with
    | zero => simp [choices,chooseN_zero]
    | succ k => simp [choices,ih,chooseN_pascal]

theorem sum_map_add (xs : List α) (f g : α → Nat) :
  (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_const (xs : List α) (c : Nat) : (xs.map (fun _ => c)).sum = xs.length*c := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih,Nat.add_mul,Nat.add_comm]

theorem one_target (x : Fin 16) : ((List.finRange 16).map (fun y => if (x == y) = true then (1:Nat) else 0)).sum = 1 := by
  have h : ∀ x : Fin 16, ((List.finRange 16).map (fun y => if (x == y) = true then (1:Nat) else 0)).sum = 1 := by decide +kernel
  exact h x

theorem count_partition16 (xs : List α) (f : α → Fin 16) :
  ((List.finRange 16).map (fun y => xs.countP (fun x => f x == y))).sum = xs.length := by
  induction xs with
  | nil => simp [sum_map_const]
  | cons a xs ih =>
    simp only [List.countP_cons]
    rw [sum_map_add,ih,one_target]
    rfl

theorem chooseN78 : chooseN 78 39 = 27217014869199032015600 := by decide +kernel

def fibreCount (s : Fin 5) (xs : List (Fin 16)) (y : Fin 16) : Nat :=
  (choices xs 39).countP (fun zs => zs.foldr (add16 s) 0 == y)

def Uniform (s : Fin 5) (xs : List (Fin 16)) : Prop := ∀ y : Fin 16, fibreCount s xs y = fibreCount s xs 15

theorem uniform_odd (s : Fin 5) (xs : List (Fin 16)) (h : xs.length = 78) (hu : Uniform s xs) : fibreCount s xs 15 % 2 = 1 := by
  have hp := count_partition16 (choices xs 39) (fun zs => zs.foldr (add16 s) 0)
  change ((List.finRange 16).map (fun y => fibreCount s xs y)).sum = (choices xs 39).length at hp
  rw [List.map_congr_left (fun y _ => hu y),sum_map_const,List.length_finRange,choices_length,h,chooseN78] at hp
  omega

-- Main statement: literal uniform indexed 39-sums in any order-16 abelian
-- packed group force the cyclic type and precisely four possible odd counts.
theorem uniform39_dyadic (s : Fin 5) (xs : List (Fin 16)) (h : xs.length = 78) (hu : Uniform s xs) :
    s = 0 ∧ (xs.countP odd = 15 ∨ xs.countP odd = 31 ∨ xs.countP odd = 47 ∨ xs.countP odd = 63) := by
  have hp := uniform_odd s xs h hu
  by_cases hs : s = 0
  · subst s
    exact ⟨rfl,cyclic39_odd_counts xs h hp⟩
  · have hn := noncyclic39 s hs xs h
    exact False.elim (by unfold fibreCount at hp; omega)

-- Projection bridge for an actual perfect indexed-sum enumeration of G.
-- `targets` may be any list of elements of G with equal-sized fibres under q.
theorem choices_map (xs : List α) (k : Nat) (q : α → β) :
    choices (xs.map q) k = (choices xs k).map (fun ys => ys.map q) := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons a xs ih => cases k <;> simp [choices,ih,List.map_map,Function.comp_def]

theorem fold_projection (op : α → α → α) (z : α) (s : Fin 5) (q : α → Fin 16)
    (hz : q z = 0) (hq : ∀ a b, q (op a b) = add16 s (q a) (q b)) (xs : List α) :
    (xs.map q).foldr (add16 s) 0 = q (xs.foldr op z) := by
  induction xs with
  | nil => simpa using hz.symm
  | cons a xs ih => simp [ih,hq]

theorem perfect_projection39 (op : α → α → α) (z : α) (s : Fin 5) (q : α → Fin 16)
    (xs targets : List α) (hlen : xs.length = 78)
    (hz : q z = 0) (hq : ∀ a b, q (op a b) = add16 s (q a) (q b))
    (hp : ((choices xs 39).map (fun ys => ys.foldr op z)).Perm targets)
    (hu : ∀ y : Fin 16, targets.countP (fun a => q a == y) = targets.countP (fun a => q a == 15)) :
    s = 0 ∧ ((xs.map q).countP odd = 15 ∨ (xs.map q).countP odd = 31 ∨ (xs.map q).countP odd = 47 ∨ (xs.map q).countP odd = 63) := by
  apply uniform39_dyadic s (xs.map q) (by simpa using hlen)
  have he (y : Fin 16) : fibreCount s (xs.map q) y = targets.countP (fun a => q a == y) := by
    unfold fibreCount
    rw [choices_map,List.countP_map]
    have hmap := hp.countP_eq (fun a => q a == y)
    rw [List.countP_map] at hmap
    simpa [Function.comp_def,fold_projection op z s q hz hq] using hmap
  intro y
  rw [he y,he 15,hu y]

#print axioms ss_expand
#print axioms diff_table
#print axioms terms_drop
#print axioms terms_lead
#print axioms iter_vanish
#print axioms iter_cyclic_top
#print axioms noncyclic39
#print axioms cyclic39_odd_counts
#print axioms uniform39_dyadic
#print axioms perfect_projection39
end Dyadic39
