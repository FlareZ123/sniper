import Std
namespace RelativeRankTwo70

abbrev W (S T : Type) := List (Sum S T)

def UD {A : Type} (C : List A → Prop) : Prop :=
  ∀ xs ys : List (List A), (∀ w ∈ xs, C w) → (∀ w ∈ ys, C w) →
    xs.flatten = ys.flatten → xs = ys

def fw {S T : Type} (s : List S) : W S T := s.map Sum.inl

def freeF {S T : Type} (s : List S) : List (W S T) := s.map (fun x => [Sum.inl x])

def mon {S T : Type} (l : List S) (t : T) (r : List S) : W S T :=
  fw l ++ [Sum.inr t] ++ fw r

def dim {S T : Type} (l : List S) (t : T) (g : List S) (u : T) (r : List S) : W S T :=
  fw l ++ [Sum.inr t] ++ fw g ++ [Sum.inr u] ++ fw r

def rare {S T : Type} (w : W S T) : List T := w.filterMap (fun x => match x with | .inl _ => none | .inr t => some t)

def highFactors {S T : Type} (xs : List (W S T)) : List (W S T) := xs.filter (fun w => !(rare w).isEmpty)

def AllC {A : Type} (C : List A → Prop) (xs : List (List A)) : Prop := ∀ w ∈ xs, C w

@[simp] theorem fw_append {S T : Type} (u v : List S) : (fw (T := T) (u ++ v)) = fw u ++ fw v := by simp [fw]
@[simp] theorem freeF_flat {S T : Type} (u : List S) : (freeF (T := T) u).flatten = fw u := by
  induction u with
  | nil => rfl
  | cons a u ih =>
    change Sum.inl a :: (freeF u).flatten = Sum.inl a :: fw u
    rw [ih]
@[simp] theorem rare_append {S T : Type} (u v : W S T) : rare (u ++ v) = rare u ++ rare v := by simp [rare]
@[simp] theorem rare_fw {S T : Type} (u : List S) : rare (fw (T := T) u) = [] := by
  induction u with
  | nil => rfl
  | cons a u ih => simp [rare, fw]
@[simp] theorem rare_mon {S T : Type} (l r : List S) (t : T) : rare (mon l t r) = [t] := by
  simp only [mon, rare_append, rare_fw, List.nil_append, List.append_nil]
  rfl
@[simp] theorem rare_dim {S T : Type} (l g r : List S) (t u : T) : rare (dim l t g u r) = [t,u] := by
  simp only [dim, rare_append, rare_fw, List.nil_append, List.append_nil]
  rfl
@[simp] theorem high_append {S T : Type} (a b : List (W S T)) : highFactors (a ++ b) = highFactors a ++ highFactors b := by simp [highFactors]
@[simp] theorem high_free {S T : Type} (s : List S) : highFactors (freeF (T := T) s) = [] := by
  induction s with
  | nil => rfl
  | cons a s ih => simp [highFactors, freeF, rare]
@[simp] theorem high_mon {S T : Type} (l r : List S) (t : T) : highFactors [mon l t r] = [mon l t r] := by simp [highFactors]
@[simp] theorem high_dim {S T : Type} (l g r : List S) (t u : T) : highFactors [dim l t g u r] = [dim l t g u r] := by simp [highFactors]

@[simp] theorem high_mon_cons {S T : Type} (l r : List S) (t : T) (xs : List (W S T)) : highFactors (mon l t r :: xs) = mon l t r :: highFactors xs := by simp [highFactors]
@[simp] theorem high_dim_cons {S T : Type} (l g r : List S) (t u : T) (xs : List (W S T)) : highFactors (dim l t g u r :: xs) = dim l t g u r :: highFactors xs := by simp [highFactors]

theorem all_free {S T : Type} {C : W S T → Prop} (single : ∀ s, C [Sum.inl s]) (u : List S) : AllC C (freeF u) := by
  intro w hw
  obtain ⟨s, _, rfl⟩ := List.mem_map.mp hw
  exact single s

theorem all_one {A : Type} {C : List A → Prop} {w : List A} (h : C w) : AllC C [w] := by
  intro v hv
  simpa using (show v = w from by simpa using hv) ▸ h

theorem all_append {A : Type} {C : List A → Prop} {xs ys : List (List A)} (hx : AllC C xs) (hy : AllC C ys) : AllC C (xs ++ ys) := by
  intro w hw
  rcases List.mem_append.mp hw with h | h
  · exact hx w h
  · exact hy w h

-- A common diagonal free gap supplies a common padded literal word.
theorem mon_diagonal_unique {S T : Type} {C : W S T → Prop} (dec : UD C)
    (single : ∀ s, C [Sum.inl s]) (t : T) (l r l' r' g z z' : List S)
    (m : C (mon l t r)) (m' : C (mon l' t r'))
    (h : g = r ++ z ++ l) (h' : g = r' ++ z' ++ l') : mon l t r = mon l' t r' := by
  let x := freeF (T := T) (r ++ z) ++ [mon l t r] ++ freeF (z ++ l)
  let y := freeF (T := T) (r' ++ z') ++ [mon l' t r'] ++ freeF (z' ++ l')
  have hx : AllC C x := all_append (all_append (all_free single _) (all_one m)) (all_free single _)
  have hy : AllC C y := all_append (all_append (all_free single _) (all_one m')) (all_free single _)
  have ex : x.flatten = fw g ++ [Sum.inr t] ++ fw g := by
    simp [x, mon, h, List.append_assoc]
  have ey : y.flatten = fw g ++ [Sum.inr t] ++ fw g := by
    simp [y, mon, h', List.append_assoc]
  have e := dec x y hx hy (ex.trans ey.symm)
  have ef := congrArg highFactors e
  simpa [x,y] using ef

theorem dim_diagonal_unique {S T : Type} {C : W S T → Prop} (dec : UD C)
    (single : ∀ s, C [Sum.inl s]) (t u : T) (l r l' r' g h z z' : List S)
    (d : C (dim l t g u r)) (d' : C (dim l' t g u r'))
    (e : h = r ++ z ++ l) (e' : h = r' ++ z' ++ l') : dim l t g u r = dim l' t g u r' := by
  let x := freeF (T := T) (r ++ z) ++ [dim l t g u r] ++ freeF (z ++ l)
  let y := freeF (T := T) (r' ++ z') ++ [dim l' t g u r'] ++ freeF (z' ++ l')
  have hx : AllC C x := all_append (all_append (all_free single _) (all_one d)) (all_free single _)
  have hy : AllC C y := all_append (all_append (all_free single _) (all_one d')) (all_free single _)
  have ex : x.flatten = fw h ++ [Sum.inr t] ++ fw g ++ [Sum.inr u] ++ fw h := by
    simp [x, dim, e, List.append_assoc]
  have ey : y.flatten = fw h ++ [Sum.inr t] ++ fw g ++ [Sum.inr u] ++ fw h := by
    simp [y, dim, e', List.append_assoc]
  have ef := congrArg highFactors (dec x y hx hy (ex.trans ey.symm))
  simpa [x,y] using ef

-- Monomer products exclude a dimer with the separated internal gap,
-- when outer pads of the dimer are contained in those of the monomers.
theorem product_conflict {S T : Type} {C : W S T → Prop} (dec : UD C)
    (single : ∀ s, C [Sum.inl s]) (t u : T)
    (l r l' r' a b g p q z : List S)
    (m : C (mon l t r)) (n : C (mon l' u r')) (d : C (dim a t g u b))
    (hl : l = p ++ a) (hr : r' = b ++ q) (hg : g = r ++ z ++ l') : False := by
  let x := [mon l t r] ++ freeF z ++ [mon l' u r']
  let y := freeF (T := T) p ++ [dim a t g u b] ++ freeF q
  have hx : AllC C x := all_append (all_append (all_one m) (all_free single _)) (all_one n)
  have hy : AllC C y := all_append (all_append (all_free single _) (all_one d)) (all_free single _)
  have eq : x.flatten = y.flatten := by simp [x,y,mon,dim,hl,hr,hg,List.append_assoc]
  have h := congrArg (fun xs => (highFactors xs).length) (dec x y hx hy eq)
  simp [x,y] at h

-- More general repeated-rare/product exclusion, with arbitrary comparable
-- external contexts on each side (witnessed by common padded exteriors).
theorem product_conflict_padded {S T : Type} {C : W S T → Prop} (dec : UD C)
    (single : ∀ s, C [Sum.inl s]) (t u : T)
    (l r l' r' a b g p p' q q' z : List S)
    (m : C (mon l t r)) (n : C (mon l' u r')) (d : C (dim a t g u b))
    (hl : p ++ l = p' ++ a) (hr : r' ++ q = b ++ q') (hg : g = r ++ z ++ l') : False := by
  let x := freeF (T := T) p ++ [mon l t r] ++ freeF z ++ [mon l' u r'] ++ freeF q
  let y := freeF (T := T) p' ++ [dim a t g u b] ++ freeF q'
  have hx : AllC C x := all_append (all_append (all_append (all_append (all_free single _) (all_one m)) (all_free single _)) (all_one n)) (all_free single _)
  have hy : AllC C y := all_append (all_append (all_free single _) (all_one d)) (all_free single _)
  have eq : x.flatten = y.flatten := by
    have hl' := congrArg (fw (T := T)) hl
    have hr' := congrArg (fw (T := T)) hr
    simp only [fw_append] at hl' hr'
    simp [x,y,mon,dim,hg,List.append_assoc]
    rw [← List.append_assoc (fw p) (fw l), hl', List.append_assoc]
    rw [hr']
  have h := congrArg (fun xs => (highFactors xs).length) (dec x y hx hy eq)
  simp [x,y] at h

-- Two opposite dimers with a shared gap cannot coexist if the monomer
-- diagonal gap supports both cross concatenations.
theorem chain_conflict {S T : Type} {C : W S T → Prop} (dec : UD C)
    (single : ∀ s, C [Sum.inl s]) (t u : T)
    (l r a b c d g p q z z' : List S)
    (m : C (mon l t r)) (w : C (dim a t g u b)) (v : C (dim c u g t d))
    (hl : l = p ++ a) (hr : r = d ++ q)
    (h1 : g = b ++ z ++ l) (h2 : g = r ++ z' ++ c) : False := by
  let x := freeF (T := T) p ++ [dim a t g u b] ++ freeF z ++ [mon l t r]
  let y := [mon l t r] ++ freeF z' ++ [dim c u g t d] ++ freeF q
  have hx : AllC C x := all_append (all_append (all_append (all_free single _) (all_one w)) (all_free single _)) (all_one m)
  have hy : AllC C y := all_append (all_append (all_append (all_one m) (all_free single _)) (all_one v)) (all_free single _)
  have ex : x.flatten = fw l ++ [Sum.inr t] ++ fw g ++ [Sum.inr u] ++ fw g ++ [Sum.inr t] ++ fw r := by
    simp [x, dim, mon, hl, h1, List.append_assoc]
  have ey : y.flatten = fw l ++ [Sum.inr t] ++ fw g ++ [Sum.inr u] ++ fw g ++ [Sum.inr t] ++ fw r := by
    simp [y, dim, mon, hr, h2, List.append_assoc]
  have e := congrArg (fun xs => (highFactors xs).map (fun w => (rare w).length)) (dec x y hx hy (ex.trans ey.symm))
  simp [x,y] at e

-- Two opposite dimers with two specified gaps cannot coexist if the monomer
-- gaps support the two cross concatenations.
theorem chain_conflict_two_gaps {S T : Type} {C : W S T → Prop} (dec : UD C)
    (single : ∀ s, C [Sum.inl s]) (t u : T)
    (l r a b c d g h p q z z' : List S)
    (m : C (mon l t r)) (w : C (dim a t g u b)) (v : C (dim c u h t d))
    (hl : l = p ++ a) (hr : r = d ++ q)
    (h1 : h = b ++ z ++ l) (h2 : g = r ++ z' ++ c) : False := by
  let x := freeF (T := T) p ++ [dim a t g u b] ++ freeF z ++ [mon l t r]
  let y := [mon l t r] ++ freeF z' ++ [dim c u h t d] ++ freeF q
  have hx : AllC C x := all_append (all_append (all_append (all_free single _) (all_one w)) (all_free single _)) (all_one m)
  have hy : AllC C y := all_append (all_append (all_append (all_one m) (all_free single _)) (all_one v)) (all_free single _)
  have ex : x.flatten = fw l ++ [Sum.inr t] ++ fw g ++ [Sum.inr u] ++ fw h ++ [Sum.inr t] ++ fw r := by
    simp [x, dim, mon, hl, h1, List.append_assoc]
  have ey : y.flatten = fw l ++ [Sum.inr t] ++ fw g ++ [Sum.inr u] ++ fw h ++ [Sum.inr t] ++ fw r := by
    simp [y, dim, mon, hr, h2, List.append_assoc]
  have e := congrArg (fun xs => (highFactors xs).map (fun w => (rare w).length)) (dec x y hx hy (ex.trans ey.symm))
  simp [x,y] at e

-- A common envelope supplies the cross concatenations in chain_conflict.
theorem chain_from_envelope {S T : Type} {C : W S T → Prop} (dec : UD C)
    (single : ∀ s, C [Sum.inl s]) (t u : T)
    (l r a b c d g p q x y z : List S)
    (m : C (mon l t r)) (w : C (dim a t g u b)) (v : C (dim c u g t d))
    (hl : l = p ++ a) (hr : r = d ++ q)
    (hb : r = b ++ x) (hc : l = y ++ c) (hg : g = r ++ z ++ l) : False := by
  apply chain_conflict dec single t u l r a b c d g p q (x ++ z) (z ++ y) m w v hl hr
  · simp [hg, hb, List.append_assoc]
  · simp [hg, hc, List.append_assoc]

-- Boolean pointwise capacity: two monomer diagonal memberships and the two
-- dimer gap-presence indicators never sum to more than two.
theorem pointwise_capacity (m n k l : Bool)
    (h1 : m = true → ¬ (k = true ∧ l = true))
    (h2 : n = true → ¬ (k = true ∧ l = true))
    (h3 : m = true → n = true → k = false ∧ l = false) :
    m.toNat + n.toNat + k.toNat + l.toNat ≤ 2 := by
  cases m <;> cases n <;> cases k <;> cases l <;> simp_all

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos _) ih

theorem fac_mono {m n : Nat} (h : m ≤ n) : fac m ≤ fac n := by
  induction n with
  | zero =>
    have e : m = 0 := by omega
    simp [e]
  | succ n ih =>
    by_cases e : m = n+1
    · simp [e]
    · have h' : m ≤ n := by omega
      have a := ih h'
      have b : fac n ≤ fac (n+1) := by
        simp only [fac]
        simpa using Nat.mul_le_mul_right (fac n) (show 1 ≤ n+1 by omega)
      exact Nat.le_trans a b

-- At a squarefree free-letter target, consuming any additional nonempty
-- exterior costs at least a factor two in the two-gap stock.
theorem squarefree_halving (n a b : Nat) (hb : 0 < b) (h : a+b ≤ n) :
    2 * fac (n-(a+b)+1) ≤ fac (n-a+1) := by
  let k := n-(a+b)+1
  have hk : k+1 ≤ n-a+1 := by dsimp [k]; omega
  have h2 : 2 ≤ k+1 := by dsimp [k]; omega
  exact Nat.le_trans (Nat.mul_le_mul_right (fac k) h2) (fac_mono hk)

theorem two_halves (a b x y : Nat) (h1 : 2*x ≤ a) (h2 : 2*y ≤ b) : x+y ≤ max a b := by
  have p := Nat.le_max_left a b
  have q := Nat.le_max_right a b
  omega

#print axioms mon_diagonal_unique
#print axioms dim_diagonal_unique
#print axioms product_conflict
#print axioms product_conflict_padded
#print axioms chain_conflict
#print axioms chain_conflict_two_gaps
#print axioms chain_from_envelope
#print axioms pointwise_capacity
#print axioms squarefree_halving
#print axioms two_halves
end RelativeRankTwo70
