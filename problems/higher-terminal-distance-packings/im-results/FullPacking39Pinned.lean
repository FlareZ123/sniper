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

namespace OrderedSampling

universe v
variable {α : Type v}

-- A connected graph's shortest-path distances satisfy this interface.
-- No finiteness of α is needed if the packing bound below is given.
structure DiscreteGeodesic (α : Type v) where
  d : α → α → Nat
  self : ∀ a, d a a = 0
  sym : ∀ a b, d a b = d b a
  tri : ∀ a b c, d a c ≤ d a b + d b c
  point : ∀ a b n, n ≤ d a b → ∃ z, d a z = n ∧ d z b = d a b - n

variable (D : DiscreteGeodesic α) (L : Nat)

def q (a b : α) : Nat := D.d a b / L
def res (a b : α) : Nat := D.d a b % L

theorem div_decomp (a b : α) : D.d a b = L*q D L a b + res D L a b := by
  unfold q res
  have h := Nat.mod_add_div (D.d a b) L
  omega

theorem qsym (a b : α) : q D L a b = q D L b a := by
  simp [q, D.sym a b]

theorem qtri (hL : 0 < L) (a b c : α) : q D L a c ≤ q D L a b + q D L b c + 1 := by
  have h := D.tri a b c
  have hab := div_decomp D L a b
  have hbc := div_decomp D L b c
  have rab : res D L a b < L := Nat.mod_lt _ hL
  have rbc : res D L b c < L := Nat.mod_lt _ hL
  have hh : D.d a c < L*(q D L a b + q D L b c + 2) := by
    simp only [Nat.mul_add]
    rw [show L*2 = L+L by omega]
    omega
  have hh' : D.d a c < (q D L a b + q D L b c + 2)*L := by
    simpa [Nat.mul_comm L] using hh
  have hq := (Nat.div_lt_iff_lt_mul hL).mpr hh'
  unfold q at *
  omega

-- Number of blocked levels: floor((h_b+h_c-q_bc)/2)+1.
-- The weak floor triangle makes the numerator nonnegative.
def block (a b c : α) : Nat := (q D L a b + q D L a c + 2 - q D L b c)/2

theorem block_sym (a b c : α) : block D L a b c = block D L a c b := by
  unfold block
  rw [qsym D L b c]
  omega

theorem block_le_left (hL : 0 < L) (a b c : α) : block D L a b c ≤ q D L a b + 1 := by
  have h := qtri D L hL a b c
  unfold block
  omega

theorem block_le_right (hL : 0 < L) (a b c : α) : block D L a b c ≤ q D L a c + 1 := by
  rw [block_sym D L a b c]
  exact block_le_left D L hL a c b

theorem block_double_le (hL : 0 < L) (a b c : α) :
    2*block D L a b c + q D L b c ≤ q D L a b + q D L a c + 2 := by
  have h := qtri D L hL b a c
  rw [qsym D L b a] at h
  unfold block
  omega

theorem block_strict (a b c : α) (u : Nat) (hu : block D L a b c ≤ u) :
    q D L a b + q D L a c + 1 ≤ q D L b c + 2*u := by
  unfold block at hu
  omega

def depth (a b : α) (t : Nat) : Nat := L*t + res D L a b

theorem depth_le (a b : α) (t : Nat) (ht : t ≤ q D L a b) : depth D L a b t ≤ D.d a b := by
  have h := Nat.mul_le_mul_left L ht
  have he := div_decomp D L a b
  unfold depth
  omega

noncomputable def sample (a b : α) (t : Nat) : α :=
  if h : t ≤ q D L a b then
    Classical.choose (D.point a b (depth D L a b t) (depth_le D L a b t h))
  else a

theorem sample_root (a b : α) (t : Nat) (ht : t ≤ q D L a b) :
    D.d a (sample D L a b t) = L*t + res D L a b := by
  unfold sample
  rw [dite_eq_left ht]
  exact (Classical.choose_spec (D.point a b (depth D L a b t) (depth_le D L a b t ht))).1

theorem sample_end (a b : α) (t : Nat) (ht : t ≤ q D L a b) :
    D.d (sample D L a b t) b + L*t = L*q D L a b := by
  have hr := depth_le D L a b t ht
  have he := div_decomp D L a b
  unfold sample
  rw [dite_eq_left ht, (Classical.choose_spec (D.point a b (depth D L a b t) (depth_le D L a b t ht))).2]
  unfold depth at *
  omega

-- Separation from the radial depth difference.
theorem sep_radial (a b c : α) (t u : Nat)
    (ht : t ≤ q D L a b) (hu : u ≤ q D L a c)
    (hs : res D L a b ≤ res D L a c) (htu : t < u) :
    L ≤ D.d (sample D L a b t) (sample D L a c u) := by
  have h := D.tri a (sample D L a b t) (sample D L a c u)
  rw [sample_root D L a b t ht, sample_root D L a c u hu] at h
  have hmul := Nat.mul_le_mul_left L (show t+1 ≤ u by omega)
  rw [Nat.mul_add, Nat.mul_one] at hmul
  omega

-- Separation when the later-residue arm's selected level is no deeper.
theorem sep_terminal (a b c : α) (t u : Nat)
    (ht : t ≤ q D L a b) (hu : u ≤ q D L a c)
    (hblock : block D L a b c ≤ u) (htu : u ≤ t) :
    L ≤ D.d (sample D L a b t) (sample D L a c u) := by
  have hstrict := block_strict D L a b c u hblock
  have hcount : q D L a b + q D L a c + 1 ≤ q D L b c + t + u := by omega
  have hm := Nat.mul_le_mul_left L hcount
  simp only [Nat.mul_add, Nat.mul_one] at hm
  have hb := sample_end D L a b t ht
  have hc := sample_end D L a c u hu
  have h1 := D.tri b (sample D L a b t) c
  have h2 := D.tri (sample D L a b t) (sample D L a c u) c
  rw [D.sym b (sample D L a b t)] at h1
  have hdecomp := div_decomp D L b c
  omega

theorem sep_ordered (a b c : α) (t u : Nat)
    (ht : t ≤ q D L a b) (hu : u ≤ q D L a c)
    (hs : res D L a b ≤ res D L a c) (hblock : block D L a b c ≤ u) :
    L ≤ D.d (sample D L a b t) (sample D L a c u) := by
  by_cases h : t < u
  · exact sep_radial D L a b c t u ht hu hs h
  · exact sep_terminal D L a b c t u ht hu hblock (by omega)

def levels (a b : α) (start : Nat) : List Nat :=
  List.range' start (q D L a b + 1 - start)

noncomputable def arm (a b : α) (start : Nat) : List α :=
  (levels D L a b start).map (sample D L a b)

theorem arm_length (a b : α) (start : Nat) :
    (arm D L a b start).length = q D L a b + 1 - start := by
  simp [arm, levels]

theorem level_bounds (a b : α) (start t : Nat) (ht : t ∈ levels D L a b start) :
    start ≤ t ∧ t ≤ q D L a b := by
  unfold levels at ht
  simp only [List.mem_range'_1] at ht
  omega

theorem arm_separated (a b : α) (start : Nat) :
    (arm D L a b start).Pairwise (fun x y => L ≤ D.d x y) := by
  unfold arm
  rw [List.pairwise_map]
  have h : (levels D L a b start).Pairwise (· < ·) := List.pairwise_lt_range'
  apply h.imp_of_mem
  intro t u ht hu htu
  exact sep_radial D L a b b t u (level_bounds D L a b start t ht).2
    (level_bounds D L a b start u hu).2 (Nat.le_refl _) htu

theorem arms_cross (a b c : α) (start finish : Nat)
    (hs : res D L a b ≤ res D L a c) (hb : block D L a b c ≤ finish) :
    ∀ x ∈ arm D L a b start, ∀ y ∈ arm D L a c finish, L ≤ D.d x y := by
  intro x hx y hy
  unfold arm at hx hy
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hx
  obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hy
  obtain ⟨_, ht'⟩ := level_bounds D L a b start t ht
  obtain ⟨hu', hu''⟩ := level_bounds D L a c finish u hu
  exact sep_ordered D L a b c t u ht' hu'' hs (Nat.le_trans hb hu')

-- A bound on the number of pairwise separated vertices. Since L>0 and
-- d(x,x)=0, every such list is repetition-free.
def PackingBound (ρ : Nat) : Prop :=
  ∀ xs : List α, xs.Pairwise (fun x y => L ≤ D.d x y) → xs.length ≤ ρ

theorem one_arm_bound (ρ : Nat) (hp : PackingBound D L ρ) (a b : α) :
    q D L a b + 1 ≤ ρ := by
  have h := hp (arm D L a b 0) (arm_separated D L a b 0)
  simpa [arm_length] using h

theorem two_arm_bound (ρ : Nat) (hp : PackingBound D L ρ) (a b c : α)
    (hs : res D L a b ≤ res D L a c) :
    q D L a b + 1 + (q D L a c + 1 - block D L a b c) ≤ ρ := by
  let B := arm D L a b 0
  let C := arm D L a c (block D L a b c)
  have hh : (B++C).Pairwise (fun x y => L ≤ D.d x y) := by
    rw [List.pairwise_append]
    exact ⟨arm_separated D L a b 0, arm_separated D L a c _,
      arms_cross D L a b c 0 _ hs (Nat.le_refl _)⟩
  have h := hp (B++C) hh
  simpa [B,C,arm_length] using h

theorem three_arm_bound (ρ : Nat) (hp : PackingBound D L ρ) (a b c e : α)
    (hs1 : res D L a b ≤ res D L a c) (hs2 : res D L a c ≤ res D L a e) :
    q D L a b + 1 + (q D L a c + 1 - block D L a b c) +
      (q D L a e + 1 - max (block D L a b e) (block D L a c e)) ≤ ρ := by
  let B := arm D L a b 0
  let C := arm D L a c (block D L a b c)
  let E := arm D L a e (max (block D L a b e) (block D L a c e))
  have hBC : (B++C).Pairwise (fun x y => L ≤ D.d x y) := by
    rw [List.pairwise_append]
    exact ⟨arm_separated D L a b 0, arm_separated D L a c _,
      arms_cross D L a b c 0 _ hs1 (Nat.le_refl _)⟩
  have hh : ((B++C)++E).Pairwise (fun x y => L ≤ D.d x y) := by
    rw [List.pairwise_append]
    refine ⟨hBC, arm_separated D L a e _, ?_⟩
    intro x hx y hy
    rcases List.mem_append.mp hx with hx | hx
    · exact arms_cross D L a b e 0 _ (Nat.le_trans hs1 hs2)
        (Nat.le_max_left _ _) x hx y hy
    · exact arms_cross D L a c e _ _ hs2 (Nat.le_max_right _ _) x hx y hy
  have h := hp ((B++C)++E) hh
  simpa [B,C,E,arm_length, ← Nat.add_assoc] using h

theorem pair_bound (ρ : Nat) (hp : PackingBound D L ρ) (a b : α) :
    q D L a b ≤ ρ-1 := by
  have h := one_arm_bound D L ρ hp a b
  omega

theorem ordered_triangle (hL : 0 < L) (ρ : Nat) (hp : PackingBound D L ρ)
    (a b c : α) (hs : res D L a b ≤ res D L a c) :
    q D L a b + q D L a c + q D L b c ≤ 2*(ρ-1) := by
  have h := two_arm_bound D L ρ hp a b c hs
  have h1 := block_le_right D L hL a b c
  have h2 := block_double_le D L hL a b c
  omega

theorem triangle_bound (hL : 0 < L) (ρ : Nat) (hp : PackingBound D L ρ)
    (a b c : α) : q D L a b + q D L a c + q D L b c ≤ 2*(ρ-1) := by
  by_cases hs : res D L a b ≤ res D L a c
  · exact ordered_triangle D L hL ρ hp a b c hs
  · have h := ordered_triangle D L hL ρ hp a c b (by omega)
    rw [qsym D L c b] at h
    omega

-- At least one of the two cycles that use edge bc is small in residue order.
theorem ordered_four (hL : 0 < L) (ρ : Nat) (hp : PackingBound D L ρ)
    (a b c e : α) (hs1 : res D L a b ≤ res D L a c)
    (hs2 : res D L a c ≤ res D L a e) :
    q D L a c + q D L a e + q D L b c + q D L b e ≤ 2*(ρ-1) ∨
    q D L a b + q D L a e + q D L b c + q D L c e ≤ 2*(ρ-1) := by
  have h := three_arm_bound D L ρ hp a b c e hs1 hs2
  have h1 := block_le_right D L hL a b c
  have h2 := block_double_le D L hL a b c
  by_cases hh : block D L a c e ≤ block D L a b e
  · rw [Nat.max_eq_left hh] at h
    have h3 := block_le_right D L hL a b e
    have h4 := block_double_le D L hL a b e
    left
    omega
  · have hh' : block D L a b e ≤ block D L a c e := by omega
    rw [Nat.max_eq_right hh'] at h
    have h3 := block_le_right D L hL a c e
    have h4 := block_double_le D L hL a c e
    right
    omega

-- Split into the six possible residue orderings. Symmetry identifies the
-- resulting cycle sums with two of the three Hamiltonian cycles.
theorem four_bound (hL : 0 < L) (ρ : Nat) (hp : PackingBound D L ρ)
    (a b c e : α) :
    (q D L a b + q D L c e) + (q D L a c + q D L b e) ≤ 2*(ρ-1) ∨
    (q D L a b + q D L c e) + (q D L a e + q D L b c) ≤ 2*(ρ-1) ∨
    (q D L a c + q D L b e) + (q D L a e + q D L b c) ≤ 2*(ρ-1) := by
  by_cases hbc : res D L a b ≤ res D L a c
  · by_cases hce : res D L a c ≤ res D L a e
    · have h := ordered_four D L hL ρ hp a b c e hbc hce
      omega
    · by_cases hbe : res D L a b ≤ res D L a e
      · have h := ordered_four D L hL ρ hp a b e c hbe (by omega)
        rw [qsym D L e c] at h
        omega
      · have h := ordered_four D L hL ρ hp a e b c (by omega) hbc
        rw [qsym D L e b, qsym D L e c] at h
        omega
  · by_cases hbe : res D L a b ≤ res D L a e
    · have h := ordered_four D L hL ρ hp a c b e (by omega) hbe
      rw [qsym D L c b] at h
      omega
    · by_cases hce : res D L a c ≤ res D L a e
      · have h := ordered_four D L hL ρ hp a c e b hce (by omega)
        rw [qsym D L c b, qsym D L e b] at h
        omega
      · have h := ordered_four D L hL ρ hp a e c b (by omega) (by omega)
        rw [qsym D L e c, qsym D L e b, qsym D L c b] at h
        omega

-- General ordered certificate, with no bound on the number of arms.
def cutoff (a c : α) : List α → Nat
  | [] => 0
  | b::bs => max (block D L a b c) (cutoff a c bs)

theorem cutoff_ge (a c : α) (bs : List α) (b : α) (hb : b ∈ bs) :
    block D L a b c ≤ cutoff D L a c bs := by
  induction bs with
  | nil => simp at hb
  | cons x xs ih =>
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hb) (Nat.le_max_right _ _)

theorem cutoff_le (hL : 0 < L) (a c : α) (bs : List α) :
    cutoff D L a c bs ≤ q D L a c + 1 := by
  induction bs with
  | nil => simp [cutoff]
  | cons b bs ih =>
    simp only [cutoff]
    exact Nat.max_le.mpr ⟨block_le_right D L hL a b c, ih⟩

def specs (a : α) (prev : List α) : List α → List (α × Nat)
  | [] => []
  | b::bs => (b, cutoff D L a b prev) :: specs a (b::prev) bs

theorem specs_mem (a : α) (prev xs : List α) (p : α × Nat)
    (hp : p ∈ specs D L a prev xs) :
    p.1 ∈ xs ∧ ∀ b ∈ prev, block D L a b p.1 ≤ p.2 := by
  induction xs generalizing prev with
  | nil => simp [specs] at hp
  | cons c cs ih =>
    simp only [specs, List.mem_cons] at hp
    rcases hp with rfl | hp
    · exact ⟨by simp, fun b hb => cutoff_ge D L a c prev b hb⟩
    · obtain ⟨hm,hcut⟩ := ih (c::prev) hp
      exact ⟨by simp [hm], fun b hb => hcut b (by simp [hb])⟩

def validPair (a : α) (p p' : α × Nat) : Prop :=
  res D L a p.1 ≤ res D L a p'.1 ∧ block D L a p.1 p'.1 ≤ p'.2

theorem specs_pairwise (a : α) (prev xs : List α)
    (hs : xs.Pairwise (fun b c => res D L a b ≤ res D L a c)) :
    (specs D L a prev xs).Pairwise (validPair D L a) := by
  induction xs generalizing prev with
  | nil => exact List.Pairwise.nil
  | cons b bs ih =>
    obtain ⟨hhead,htail⟩ := List.pairwise_cons.mp hs
    simp only [specs, List.pairwise_cons]
    refine ⟨?_, ih (b::prev) htail⟩
    intro p hp
    obtain ⟨hm,hcut⟩ := specs_mem D L a (b::prev) bs p hp
    exact ⟨hhead _ hm, hcut b (by simp)⟩

noncomputable def collect (a : α) (ps : List (α × Nat)) : List α :=
  ps.flatMap (fun p => arm D L a p.1 p.2)

theorem collect_separated (a : α) (ps : List (α × Nat))
    (hv : ps.Pairwise (validPair D L a)) :
    (collect D L a ps).Pairwise (fun x y => L ≤ D.d x y) := by
  unfold collect
  rw [List.pairwise_flatMap]
  refine ⟨fun p _ => arm_separated D L a p.1 p.2, ?_⟩
  exact hv.imp (fun h => arms_cross D L a _ _ _ _ h.1 h.2)

theorem collect_length (a : α) (ps : List (α × Nat)) :
    (collect D L a ps).length = (ps.map (fun p => q D L a p.1 + 1 - p.2)).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [collect, List.flatMap_cons, List.length_append, List.map_cons, List.sum_cons]
    rw [arm_length]
    exact congrArg (fun n => q D L a p.1 + 1 - p.2 + n) ih

theorem general_ordered_certificate (ρ : Nat) (hp : PackingBound D L ρ)
    (a : α) (xs : List α)
    (hs : xs.Pairwise (fun b c => res D L a b ≤ res D L a c)) :
    ((specs D L a [] xs).map (fun p => q D L a p.1 + 1 - p.2)).sum ≤ ρ := by
  have h := hp (collect D L a (specs D L a [] xs))
    (collect_separated D L a _ (specs_pairwise D L a [] xs hs))
  rw [collect_length] at h
  exact h

#print axioms four_bound
#print axioms general_ordered_certificate

end OrderedSampling

namespace DistancePacking

universe v
variable {α : Type v}
open OrderedSampling

-- This theorem includes all geometric local inequalities and the complete
-- arbitrary-list matching summation. The graph-to-interface translation is
-- immediate from shortest paths and the definition of the packing number.
theorem exact_floor_bound (D : DiscreteGeodesic α) (L ρ : Nat) (hL : 0 < L)
    (hp : PackingBound D L ρ) (xs : List α) :
    MatchingPacking.total (q D L) xs ≤ (ρ-1)*(xs.length*xs.length/4) := by
  exact MatchingPacking.floor_sum_bound (q D L) (ρ-1) (qsym D L)
    (pair_bound D L ρ hp) (triangle_bound D L hL ρ hp)
    (four_bound D L hL ρ hp) xs

theorem row_affine (d q : α → α → Nat) (L k : Nat)
    (hb : ∀ a b, d a b ≤ L*q a b+k) (a : α) (xs : List α) :
    MatchingPacking.row d a xs ≤ L*MatchingPacking.row q a xs+k*xs.length := by
  induction xs with
  | nil => simp [MatchingPacking.row]
  | cons b bs ih =>
    have h := hb a b
    simp only [MatchingPacking.row, List.length_cons, Nat.mul_add, Nat.mul_one]
    omega

def chooseTwo (n : Nat) : Nat := n*(n-1)/2

theorem chooseTwo_succ (n : Nat) : chooseTwo (n+1) = chooseTwo n+n := by
  cases n with
  | zero => rfl
  | succ n =>
    unfold chooseTwo
    have h : (n+1+1)*(n+1+1-1) = (n+1)*(n+1-1)+2*(n+1) := by
      simp only [Nat.add_sub_cancel]
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
      omega
    rw [h]
    omega

theorem total_affine (d q : α → α → Nat) (L k : Nat)
    (hb : ∀ a b, d a b ≤ L*q a b+k) (xs : List α) :
    MatchingPacking.total d xs ≤ L*MatchingPacking.total q xs+k*chooseTwo xs.length := by
  induction xs with
  | nil => simp [MatchingPacking.total, chooseTwo]
  | cons a as ih =>
    have h := row_affine d q L k hb a as
    simp only [MatchingPacking.total, List.length_cons, chooseTwo_succ, Nat.mul_add]
    omega

theorem exact_distance_bound (D : DiscreteGeodesic α) (L ρ : Nat) (hL : 0 < L)
    (hp : PackingBound D L ρ) (xs : List α) :
    MatchingPacking.total D.d xs ≤
      L*(ρ-1)*(xs.length*xs.length/4)+(L-1)*chooseTwo xs.length := by
  have h := exact_floor_bound D L ρ hL hp xs
  have ha : ∀ a b, D.d a b ≤ L*q D L a b+(L-1) := by
    intro a b
    have hd := div_decomp D L a b
    have hr : res D L a b < L := Nat.mod_lt _ hL
    omega
  have ht := total_affine D.d (q D L) L (L-1) ha xs
  have hm := Nat.mul_le_mul_left L h
  rw [← Nat.mul_assoc] at hm
  omega

#print axioms exact_floor_bound
#print axioms exact_distance_bound

end DistancePacking
