import Std

namespace LowLuckUrn19

/-- Rising product a(a+2)...(a+2(r-1)). -/
def rise2 (a : Nat) : Nat → Nat
  | 0 => 1
  | r+1 => a * rise2 (a+2) r

theorem rise2_snoc (a r : Nat) : rise2 a (r+1) = rise2 a r * (a+2*r) := by
  induction r generalizing a with
  | zero => simp [rise2]
  | succ r ih =>
    simp only [rise2] at *
    rw [ih (a+2)]
    have he : a+2+2*r = a+2*(r+1) := by omega
    rw [he, Nat.mul_assoc]

/-- Every next choice: its old weight and the updated weight list. -/
def bumpChoices : List Nat → List (Nat × List Nat)
  | [] => []
  | a::as => (a,(a+2)::as) :: (bumpChoices as).map (fun (b,bs) => (b,a::bs))

theorem bump_sum_weights (xs : List Nat) :
    ((bumpChoices xs).map Prod.fst).sum = xs.sum := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    simp only [bumpChoices, List.map_cons, List.sum_cons, List.map_map]
    have he : (Prod.fst ∘ (fun (b,bs) => (b,a::bs))) = (Prod.fst : Nat × List Nat → Nat) := by
      funext x; cases x; rfl
    rw [he,ih]

theorem bump_sum_mass (xs : List Nat) (p : Nat × List Nat)
    (hp : p ∈ bumpChoices xs) : p.2.sum = xs.sum + 2 := by
  induction xs generalizing p with
  | nil => simp [bumpChoices] at hp
  | cons a as ih =>
    simp only [bumpChoices,List.mem_cons,List.mem_map] at hp
    rcases hp with he | ⟨x,hx,he⟩
    · subst p; simp; omega
    · subst p
      have := ih x hx
      cases x; simp_all; omega

theorem sum_mul_const (xs : List Nat) (c : Nat) :
    (xs.map (fun x => x*c)).sum = xs.sum*c := by
  induction xs with
  | nil => simp
  | cons a as ih => simp [ih,Nat.add_mul]

/-- Integer mass of all r ordered urn-draw histories. -/
def urnMass : Nat → List Nat → Nat
  | 0,_ => 1
  | r+1,xs => ((bumpChoices xs).map (fun (a,ys) => a*urnMass r ys)).sum

theorem urn_mass (r : Nat) (xs : List Nat) : urnMass r xs = rise2 xs.sum r := by
  induction r generalizing xs with
  | zero => rfl
  | succ r ih =>
    simp only [urnMass,rise2]
    have he : (bumpChoices xs).map (fun (a,ys) => a*urnMass r ys) =
        ((bumpChoices xs).map Prod.fst).map (fun a => a*rise2 (xs.sum+2) r) := by
      rw [List.map_map]
      apply List.map_congr_left
      intro p hp
      cases p with
      | mk a ys => simp only [Function.comp_apply,ih]; rw [bump_sum_mass xs (a,ys) hp]
    rw [he,sum_mul_const,bump_sum_weights]

/-- Pair of disjoint colors: arbitrary interleaving factors by draw count. -/
def countTrue : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + countTrue bs

def countFalse : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 0 else 1) + countFalse bs

def twoWeight (a b : Nat) : List Bool → Nat
  | [] => 1
  | true::bs => a * twoWeight (a+2) b bs
  | false::bs => b * twoWeight a (b+2) bs

theorem two_factor (a b : Nat) (bs : List Bool) :
    twoWeight a b bs = rise2 a (countTrue bs) * rise2 b (countFalse bs) := by
  induction bs generalizing a b with
  | nil => rfl
  | cons x xs ih =>
    cases x
    · simp [twoWeight,countTrue,countFalse,ih,Nat.add_comm,rise2,Nat.mul_left_comm]
    · simp [twoWeight,countTrue,countFalse,ih,Nat.add_comm,rise2,Nat.mul_assoc]

theorem count_partition (bs : List Bool) : countTrue bs+countFalse bs=bs.length := by
  induction bs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [countTrue,countFalse] <;> omega

/-- A gap before the active first high is A; within the active high run,
    after its first high, B has the same output as the boundary A. -/
def bits (ell h : Nat) (tail : List Bool) : List Bool :=
    List.replicate ell false ++ List.replicate h true ++ tail

def insertPair (g : Nat) (w : List Bool) : List Bool :=
    w.take g ++ [true,true] ++ w.drop g

def clearFirst : List Bool → List Bool
  | [] => []
  | true::xs => false::xs
  | false::xs => false::clearFirst xs

theorem clear_zeros (ell : Nat) (w : List Bool) :
    clearFirst (List.replicate ell false ++ w) = List.replicate ell false ++ clearFirst w := by
  induction ell with
  | zero => rfl
  | succ ell ih => simp [List.replicate_succ,clearFirst,ih]

theorem clear_ones (h : Nat) (tail : List Bool) :
    clearFirst (List.replicate (h+1) true ++ tail) = false :: (List.replicate h true ++ tail) := by
  simp [List.replicate_succ,clearFirst]

theorem reps_add {α : Type} (a : α) (m n : Nat) :
    List.replicate m a ++ List.replicate n a = List.replicate (m+n) a := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [List.replicate_succ,List.cons_append,ih]
    have he : m+1+n=m+n+1 := by omega
    rw [he,List.replicate_succ]

theorem reps_snoc {α : Type} (a : α) (m : Nat) (tail : List α) :
    List.replicate m a ++ a::tail = List.replicate (m+1) a ++ tail := by
  change List.replicate m a ++ ([a] ++ tail) = _
  rw [← List.append_assoc]
  change List.replicate m a ++ List.replicate 1 a ++ tail = _
  rw [reps_add]

/-- Literal A insertion splitting the leading zeros into two sections. -/
theorem splitA (g d h : Nat) (tail : List Bool) :
    clearFirst (insertPair g (bits (g+d) h tail)) =
      List.replicate (g+1) false ++ [true] ++ List.replicate d false ++
        List.replicate h true ++ tail := by
  unfold insertPair bits
  rw [← reps_add]
  simp [List.take_append,List.drop_append,List.take_replicate,List.drop_replicate,
    List.length_replicate,Nat.min_eq_left (show g≤g+d by omega),
    show g-(g+d)=0 by omega,show g+d-g=d by omega,clear_zeros,
    clearFirst,List.append_assoc]
  rw [reps_snoc]

/-- Literal B at any gap in the first high run, including its right end. -/
theorem frontB (ell t u : Nat) (tail : List Bool) :
    clearFirst (insertPair (ell+t+1) (bits ell (t+1+u) tail)) =
      bits (ell+1) (t+1+u+1) tail := by
  unfold insertPair bits
  rw [← reps_add true (t+1) u]
  simp [List.take_append,List.drop_append,List.take_replicate,List.drop_replicate,
    List.length_replicate,show ell+t+1-ell=t+1 by omega,
    show ell-(ell+t+1)=0 by omega,
    Nat.min_eq_right (show ell≤ell+t+1 by omega),
    List.append_assoc,clear_zeros]
  rw [reps_snoc true (t+1),reps_snoc true (t+1+1)]
  rw [← List.append_assoc (List.replicate (t+1+1+1) true),reps_add]
  rw [show t+1+1+1+u=(t+1+u+1)+1 by omega,clear_ones,reps_snoc]

/-- Counts of zeros and highs determine the active prefix from the tail. -/
theorem active_determined (m z p ell h : Nat) (hz : ell+z=m) (hp : h+p=m) :
    ell=m-z ∧ h=m-p := by omega

/-- If a group has z bins and r drawn pairs, total next insertion weight. -/
theorem unit_bin_mass (rs : List Nat) :
    (rs.map (fun r => 1+2*r)).sum = rs.length + 2*rs.sum := by
  induction rs with
  | nil => rfl
  | cons a as ih => simp [ih,Nat.mul_add]; omega

/-- Adding a pair to one bin changes its contribution by exactly 2. -/
theorem reinforcement (r : Nat) : 1+2*(r+1)=(1+2*r)+2 := by omega

#print axioms rise2_snoc
#print axioms bump_sum_weights
#print axioms bump_sum_mass
#print axioms urn_mass
#print axioms two_factor
#print axioms count_partition
#print axioms clear_zeros
#print axioms clear_ones
#print axioms splitA
#print axioms frontB
#print axioms active_determined
#print axioms unit_bin_mass
#print axioms reinforcement

end LowLuckUrn19
