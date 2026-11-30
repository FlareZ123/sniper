import Std

namespace MatchingPacking

universe v
variable {α : Type v}

abbrev Pair (α : Type v) := α × α

-- All lists are lists of labels; equal underlying vertices are allowed.
def row (q : α → α → Nat) (a : α) : List α → Nat
  | [] => 0
  | b :: bs => q a b + row q a bs

def total (q : α → α → Nat) : List α → Nat
  | [] => 0
  | a :: as => row q a as + total q as

theorem row_perm (q : α → α → Nat) (a : α) {xs ys : List α}
    (h : xs.Perm ys) : row q a xs = row q a ys := by
  induction h with
  | nil => rfl
  | cons b _ ih => simp [row, ih]
  | swap b c bs => simp only [row]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem total_perm (q : α → α → Nat) (sym : ∀ a b, q a b = q b a)
    {xs ys : List α} (h : xs.Perm ys) : total q xs = total q ys := by
  induction h with
  | nil => rfl
  | cons a hp ih => simp [total, row_perm q a hp, ih]
  | swap a b bs =>
    simp only [total, row]
    have he := sym a b
    omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

def flatPairs : List (Pair α) → List α
  | [] => []
  | (a,b) :: ps => a :: b :: flatPairs ps

def single : Option α → List α
  | none => []
  | some a => [a]

def flat (ps : List (Pair α)) (u : Option α) : List α := flatPairs ps ++ single u

def weight (q : α → α → Nat) : List (Pair α) → Nat
  | [] => 0
  | (a,b) :: ps => q a b + weight q ps

def form : List α → List (Pair α) × Option α
  | [] => ([], none)
  | [a] => ([], some a)
  | a :: b :: xs => ((a,b) :: (form xs).1, (form xs).2)

theorem form_flat (xs : List α) : flat (form xs).1 (form xs).2 = xs := by
  match xs with
  | [] => rfl
  | [a] => rfl
  | a :: b :: ys =>
    simp [form, flat, flatPairs]
    exact form_flat ys

theorem flatPairs_len (ps : List (Pair α)) : (flatPairs ps).length = 2 * ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp [flatPairs, ih]
    omega

theorem flat_len (ps : List (Pair α)) (u : Option α) :
    (flat ps u).length = 2 * ps.length + (single u).length := by
  simp [flat, flatPairs_len]

theorem weight_le (q : α → α → Nat) (M : Nat) (hb : ∀ a b, q a b ≤ M)
    (ps : List (Pair α)) : weight q ps ≤ M * ps.length := by
  induction ps with
  | nil => simp [weight]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp [weight, Nat.mul_succ]
    have h := hb a b
    omega

theorem bounded_max (P : Nat → Prop) (N : Nat) (nonempty : ∃ n, P n)
    (bound : ∀ n, P n → n ≤ N) : ∃ n, P n ∧ ∀ m, P m → m ≤ n := by
  induction N with
  | zero =>
    obtain ⟨n, hn⟩ := nonempty
    exact ⟨n, hn, fun m hm => by have h := bound m hm; omega⟩
  | succ N ih =>
    classical
    by_cases h : P (N+1)
    · exact ⟨N+1, h, bound⟩
    · apply ih
      intro n hn
      have hh := bound n hn
      by_cases ht : n ≤ N
      · exact ht
      · have he : n = N+1 := by omega
        exact False.elim (h (he ▸ hn))

def Optimal (q : α → α → Nat) (ps : List (Pair α)) (u : Option α) : Prop :=
  ∀ qs v, (flat qs v).Perm (flat ps u) → weight q qs ≤ weight q ps

theorem exists_optimal (q : α → α → Nat) (M : Nat) (hb : ∀ a b, q a b ≤ M)
    (xs : List α) : ∃ ps u, (flat ps u).Perm xs ∧ Optimal q ps u := by
  let P := fun n => ∃ ps u, (flat ps u).Perm xs ∧ weight q ps = n
  have hn : ∃ n, P n := ⟨weight q (form xs).1, (form xs).1, (form xs).2,
    List.Perm.of_eq (form_flat xs), rfl⟩
  have hb' : ∀ n, P n → n ≤ M * xs.length := by
    intro n h
    obtain ⟨ps,u,hp,he⟩ := h
    have hl := hp.length_eq
    rw [flat_len] at hl
    have hlen : ps.length ≤ xs.length := by omega
    rw [← he]
    exact Nat.le_trans (weight_le q M hb ps) (Nat.mul_le_mul_left M hlen)
  obtain ⟨n, hP, hmax⟩ := bounded_max P (M*xs.length) hn hb'
  obtain ⟨ps,u,hp,he⟩ := hP
  refine ⟨ps,u,hp,?_⟩
  intro qs v hq
  rw [he]
  exact hmax (weight q qs) ⟨qs,v,hq.trans hp,rfl⟩

theorem flatPairs_perm {ps qs : List (Pair α)} (h : ps.Perm qs) :
    (flatPairs ps).Perm (flatPairs qs) := by
  induction h with
  | nil => rfl
  | cons p h ih =>
    rcases p with ⟨a,b⟩
    exact (ih.cons b).cons a
  | swap p p' rs =>
    rcases p with ⟨a,b⟩
    rcases p' with ⟨c,d⟩
    simp only [flatPairs]
    exact (List.perm_append_comm (l₁ := [c,d]) (l₂ := [a,b])).append_right (flatPairs rs)
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem weight_perm (q : α → α → Nat) {ps qs : List (Pair α)} (h : ps.Perm qs) :
    weight q ps = weight q qs := by
  induction h with
  | nil => rfl
  | cons p _ ih =>
    rcases p with ⟨a,b⟩
    simp [weight, ih]
  | swap p p' rs =>
    rcases p with ⟨a,b⟩
    rcases p' with ⟨c,d⟩
    simp only [weight]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem optimal_perm (q : α → α → Nat) {ps qs : List (Pair α)} (u : Option α)
    (hp : ps.Perm qs) (ho : Optimal q ps u) : Optimal q qs u := by
  intro rs v h
  rw [← weight_perm q hp]
  apply ho rs v
  exact h.trans ((flatPairs_perm hp).append_right (single u)).symm

theorem optimal_tail (q : α → α → Nat) (p : Pair α) (ps : List (Pair α))
    (u : Option α) (ho : Optimal q (p::ps) u) : Optimal q ps u := by
  intro qs v h
  rcases p with ⟨a,b⟩
  have hh : (flat ((a,b)::qs) v).Perm (flat ((a,b)::ps) u) :=
    (h.cons b).cons a
  have hb := ho ((a,b)::qs) v hh
  simp only [weight] at hb
  omega

def exchange (q : α → α → Nat) (p p' : Pair α) : Prop :=
  q p.1 p'.1 + q p.2 p'.2 ≤ q p.1 p.2 + q p'.1 p'.2 ∧
  q p.1 p'.2 + q p.2 p'.1 ≤ q p.1 p.2 + q p'.1 p'.2

theorem exchange_head (q : α → α → Nat) (a b c d : α) (ps : List (Pair α))
    (u : Option α) (ho : Optimal q ((a,b)::(c,d)::ps) u) :
    exchange q (a,b) (c,d) := by
  have h1 : (flat ((a,c)::(b,d)::ps) u).Perm (flat ((a,b)::(c,d)::ps) u) := by
    exact (List.Perm.swap b c (d :: flatPairs ps ++ single u)).cons a
  have h2 : (flat ((a,d)::(b,c)::ps) u).Perm (flat ((a,b)::(c,d)::ps) u) := by
    exact ((List.Perm.swap b d (c :: flatPairs ps ++ single u)).trans
      ((List.Perm.swap c d (flatPairs ps ++ single u)).cons b)).cons a
  have he1 := ho ((a,c)::(b,d)::ps) u h1
  have he2 := ho ((a,d)::(b,c)::ps) u h2
  simp only [weight] at he1 he2
  simp only [exchange]
  exact ⟨by omega, by omega⟩

theorem optimal_exchanges (q : α → α → Nat) (ps : List (Pair α)) (u : Option α)
    (ho : Optimal q ps u) : ps.Pairwise (exchange q) := by
  induction ps with
  | nil => exact List.Pairwise.nil
  | cons p ps ih =>
    apply List.pairwise_cons.mpr
    refine ⟨?_, ih (optimal_tail q p ps u ho)⟩
    intro p' hp
    obtain ⟨xs,ys,hy⟩ := List.eq_append_cons_of_mem hp
    have hmove : ps.Perm (p' :: (xs ++ ys)) := by
      rw [hy.1]
      exact List.perm_middle
    have hop := optimal_perm q u (hmove.cons p) ho
    rcases p with ⟨a,b⟩
    rcases p' with ⟨c,d⟩
    exact exchange_head q a b c d (xs ++ ys) u hop

-- Rooted count on four labels implies at least one four-cycle is small.
theorem four_cycle_cross (A B C M : Nat) (hAB : B ≤ A) (hAC : C ≤ A)
    (h : A+B ≤ 2*M ∨ A+C ≤ 2*M ∨ B+C ≤ 2*M) : B+C ≤ 2*M := by
  omega

def cross (q : α → α → Nat) (p p' : Pair α) : Nat :=
  q p.1 p'.1 + q p.2 p'.2 + q p.1 p'.2 + q p.2 p'.1

def fourBound (q : α → α → Nat) (M : Nat) : Prop :=
  ∀ a b c d,
    (q a b + q c d) + (q a c + q b d) ≤ 2*M ∨
    (q a b + q c d) + (q a d + q b c) ≤ 2*M ∨
    (q a c + q b d) + (q a d + q b c) ≤ 2*M

theorem exchange_cross (q : α → α → Nat) (M : Nat) (h4 : fourBound q M)
    (p p' : Pair α) (h : exchange q p p') : cross q p p' ≤ 2*M := by
  rcases p with ⟨a,b⟩
  rcases p' with ⟨c,d⟩
  rcases h with ⟨h1,h2⟩
  change q a c + q b d + q a d + q b c ≤ 2*M
  have he := four_cycle_cross (q a b + q c d) (q a c + q b d)
    (q a d + q b c) M h1 h2 (h4 a b c d)
  omega

def crossRow (q : α → α → Nat) (p : Pair α) : List (Pair α) → Nat
  | [] => 0
  | p' :: ps => cross q p p' + crossRow q p ps

def unitTerm (q : α → α → Nat) (u : Option α) (p : Pair α) : Nat :=
  match u with
  | none => q p.1 p.2
  | some v => q p.1 p.2 + q p.1 v + q p.2 v

def grouped (q : α → α → Nat) (u : Option α) : List (Pair α) → Nat
  | [] => 0
  | p :: ps => unitTerm q u p + crossRow q p ps + grouped q u ps

theorem row_append (q : α → α → Nat) (a : α) (xs ys : List α) :
    row q a (xs++ys) = row q a xs + row q a ys := by
  induction xs with
  | nil => simp [row]
  | cons x xs ih => simp [row, ih, Nat.add_assoc]

theorem crossRow_eq (q : α → α → Nat) (a b : α) (ps : List (Pair α)) :
    crossRow q (a,b) ps = row q a (flatPairs ps) + row q b (flatPairs ps) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨c,d⟩
    simp [crossRow, cross, flatPairs, row, ih]
    omega

theorem total_grouped (q : α → α → Nat) (ps : List (Pair α)) (u : Option α) :
    total q (flat ps u) = grouped q u ps := by
  induction ps with
  | nil => cases u <;> rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [flat, flatPairs, List.cons_append, total, row, grouped]
    change q a b + row q a (flat ps u) + (row q b (flat ps u) + total q (flat ps u)) = _
    rw [ih, crossRow_eq]
    simp only [flat, row_append]
    cases u <;> simp [single, unitTerm, row] <;> omega

theorem crossRow_bound (q : α → α → Nat) (M : Nat) (p : Pair α) (ps : List (Pair α))
    (hb : ∀ p' ∈ ps, cross q p p' ≤ 2*M) : crossRow q p ps ≤ 2*M*ps.length := by
  induction ps with
  | nil => simp [crossRow]
  | cons p' ps ih =>
    have h := hb p' (by simp)
    have hi := ih (fun x hx => hb x (by simp [hx]))
    simp [crossRow, Nat.mul_succ]
    omega

def odd (u : Option α) : Nat := (single u).length

theorem unitTerm_bound (q : α → α → Nat) (M : Nat)
    (hb : ∀ a b, q a b ≤ M) (h3 : ∀ a b c, q a b + q a c + q b c ≤ 2*M)
    (u : Option α) (p : Pair α) : unitTerm q u p ≤ (1+odd u)*M := by
  rcases p with ⟨a,b⟩
  cases u with
  | none => simpa [unitTerm, odd, single] using hb a b
  | some c => simpa [unitTerm, odd, single] using h3 a b c

theorem grouped_bound (q : α → α → Nat) (M : Nat)
    (hb : ∀ a b, q a b ≤ M) (h3 : ∀ a b c, q a b + q a c + q b c ≤ 2*M)
    (u : Option α) (ps : List (Pair α))
    (hp : ps.Pairwise (fun p p' => cross q p p' ≤ 2*M)) :
    grouped q u ps ≤ M*ps.length*(ps.length+odd u) := by
  induction ps with
  | nil => simp [grouped]
  | cons p ps ih =>
    obtain ⟨hrow,htail⟩ := List.pairwise_cons.mp hp
    have h1 := unitTerm_bound q M hb h3 u p
    have h2 := crossRow_bound q M p ps hrow
    have h3' := ih htail
    have hcalc : M*(ps.length+1)*(ps.length+1+odd u) =
        M*ps.length*(ps.length+odd u) + 2*M*ps.length + (1+odd u)*M := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
      rw [show 2 * M * ps.length = 2 * (M * ps.length) by ac_rfl, Nat.mul_comm (odd u) M]
      omega
    simp only [grouped, List.length_cons]
    rw [hcalc]
    omega

theorem floor_identity (n : Nat) (u : Option α) :
    (2*n+odd u)*(2*n+odd u)/4 = n*(n+odd u) := by
  cases u with
  | none =>
    simp only [odd, single, List.length_nil, Nat.add_zero]
    have h : (2*n)*(2*n) = 4*(n*n) := by
      calc
        (2*n)*(2*n) = (2*2)*(n*n) := by ac_rfl
        _ = 4*(n*n) := rfl
    rw [h]
    omega
  | some c =>
    simp only [odd, single, List.length_cons, List.length_nil, Nat.zero_add]
    have h0 : (2*n)*(2*n) = 4*(n*n) := by
      calc
        (2*n)*(2*n) = (2*2)*(n*n) := by ac_rfl
        _ = 4*(n*n) := rfl
    have h : (2*n+1)*(2*n+1) = 4*(n*(n+1))+1 := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul, h0]
      omega
    rw [h]
    omega

-- The full abstract matching summation, including existence and exchange
-- optimality of the matching. Geometric sampling is a separate paper lemma.
theorem floor_sum_bound (q : α → α → Nat) (M : Nat)
    (sym : ∀ a b, q a b = q b a) (hb : ∀ a b, q a b ≤ M)
    (h3 : ∀ a b c, q a b + q a c + q b c ≤ 2*M)
    (h4 : fourBound q M) (xs : List α) :
    total q xs ≤ M*(xs.length*xs.length/4) := by
  obtain ⟨ps,u,hp,ho⟩ := exists_optimal q M hb xs
  have hex := optimal_exchanges q ps u ho
  have hcross := hex.imp (fun h => exchange_cross q M h4 _ _ h)
  have hbound := grouped_bound q M hb h3 u ps hcross
  rw [← total_perm q sym hp, total_grouped]
  have hl := hp.length_eq
  rw [flat_len] at hl
  rw [← hl]
  change grouped q u ps ≤ M*((2*ps.length+odd u)*(2*ps.length+odd u)/4)
  rw [floor_identity, ← Nat.mul_assoc]
  exact hbound

#print axioms floor_sum_bound

end MatchingPacking
