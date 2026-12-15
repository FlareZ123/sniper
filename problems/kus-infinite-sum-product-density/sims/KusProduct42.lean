import Std

/-! Independent review of the algebraic and finite counting core of Kuś Q1.4.
This file deliberately separates finite logical consequences from the analytic
existence of disjoint prime blocks, geometric moments, CRT and density limits.
-/
namespace Kus42

/-- A set of positive integers is unbounded, hence infinite. -/
def Unbounded (B : Nat → Prop) : Prop := ∀ n : Nat, ∃ b, B b ∧ n ≤ b

/-- Each activated band is defined by a coordinate statistic on an affine image. -/
structure Bands where
  cutoff : Nat → Nat
  lower : Nat → Nat
  upper : Nat → Nat
  transform : Nat → Nat → Int
  val : Nat → Int → Nat
  separated : ∀ j, upper j < 2 * lower j
  additive : ∀ j x y, x ≠ 0 → y ≠ 0 → val j (x*y) = val j x + val j y

/-- Membership in the final set, expressed independently of the finite activation implementation. -/
def Bands.good (S : Bands) (n : Nat) : Prop :=
  0 < n ∧ ∀ j, S.cutoff j ≤ n → S.lower j ≤ S.val j (S.transform j n) ∧
    S.val j (S.transform j n) ≤ S.upper j

/-- The three cross products alone are impossible within a single band when the
fixed anchors have zero statistic. No condition on the anchor product is needed. -/
theorem no_three_corners (S : Bands) (j : Nat) (u₀ v₀ u v : Int)
    (hu₀ : u₀ ≠ 0) (hv₀ : v₀ ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0)
    (huz : S.val j u₀ = 0) (hvz : S.val j v₀ = 0)
    (hleft : S.lower j ≤ S.val j (u*v₀))
    (hright : S.lower j ≤ S.val j (u₀*v))
    (hboth : S.val j (u*v) ≤ S.upper j) : False := by
  rw [S.additive j u v₀ hu hv₀, hvz, Nat.add_zero] at hleft
  rw [S.additive j u₀ v hu₀ hv, huz, Nat.zero_add] at hright
  rw [S.additive j u v hu hv] at hboth
  have hs := S.separated j
  omega

/-- For every pair of nonzero anchors there is a matching affine transform
whose block statistics vanish on both anchors. The factorization and eventual
growth hypotheses cover x*y, translated/dilated products, and polynomial
forms that become separable products after an affine transformation. -/
theorem no_separable_rectangle (S : Bands) (L : Nat → Int)
    (P : Nat → Nat → Nat) (f g : Nat → Int) (B C : Nat → Prop)
    (hB : Unbounded B) (hC : Unbounded C)
    (hfnz : ∀ b, B b → f b ≠ 0) (hgnz : ∀ c, C c → g c ≠ 0)
    (hfactors : ∀ b c, B b → C c → L (P b c) = f b * g c)
    (hfresh : ∀ u v : Int, u ≠ 0 → v ≠ 0 → ∃ j,
      S.transform j = L ∧ S.val j u = 0 ∧ S.val j v = 0)
    (hrow : ∀ b, B b → ∀ T, ∃ N, ∀ c, C c → N ≤ c → T ≤ P b c)
    (hcol : ∀ c, C c → ∀ T, ∃ N, ∀ b, B b → N ≤ b → T ≤ P b c)
    (hrect : ∀ b c, B b → C c → S.good (P b c)) : False := by
  obtain ⟨b₀,hb₀,_⟩ := hB 1
  obtain ⟨c₀,hc₀,_⟩ := hC 1
  obtain ⟨j,hL,hz₁,hz₂⟩ := hfresh (f b₀) (g c₀) (hfnz b₀ hb₀) (hgnz c₀ hc₀)
  obtain ⟨N₁,hN₁⟩ := hcol c₀ hc₀ (S.cutoff j)
  obtain ⟨b,hb,hbN⟩ := hB N₁
  obtain ⟨N₂,hN₂⟩ := hrow b₀ hb₀ (S.cutoff j)
  obtain ⟨N₃,hN₃⟩ := hrow b hb (S.cutoff j)
  obtain ⟨c,hc,hcN⟩ := hC (max N₂ N₃)
  have hx := (hrect b c₀ hb hc₀).2 j (hN₁ b hb hbN)
  have hy := (hrect b₀ c hb₀ hc).2 j (hN₂ c hc (Nat.le_trans (Nat.le_max_left ..) hcN))
  have hz := (hrect b c hb hc).2 j (hN₃ c hc (Nat.le_trans (Nat.le_max_right ..) hcN))
  rw [hL, hfactors b c₀ hb hc₀] at hx
  rw [hL, hfactors b₀ c hb₀ hc] at hy
  rw [hL, hfactors b c hb hc] at hz
  exact no_three_corners S j (f b₀) (g c₀) (f b) (g c)
    (hfnz b₀ hb₀) (hgnz c₀ hc₀) (hfnz b hb) (hgnz c hc) hz₁ hz₂ hx.1 hy.1 hz.2

/-- Literal full product rectangle: specialization to the original Q1.4 product condition.
The two sequences must be strictly increasing and positive in the source; using
unbounded positive sets is equivalent by enumeration. -/
theorem no_product_rectangle (S : Bands) (B C : Nat → Prop)
    (hB : Unbounded B) (hC : Unbounded C)
    (hBp : ∀ b, B b → 0 < b) (hCp : ∀ c, C c → 0 < c)
    (hfresh : ∀ u v : Int, u ≠ 0 → v ≠ 0 → ∃ j,
      S.transform j = (fun n : Nat => (n : Int)) ∧ S.val j u = 0 ∧ S.val j v = 0)
    (hrect : ∀ b c, B b → C c → S.good (b*c)) : False := by
  apply no_separable_rectangle S (fun n => (n : Int)) (· * ·)
    (fun n => (n : Int)) (fun n => (n : Int)) B C hB hC
  · intro b hb
    have := hBp b hb
    omega
  · intro c hc
    have := hCp c hc
    omega
  · intro b c _ _
    simp
  · exact hfresh
  · intro b hb T
    refine ⟨T, ?_⟩
    intro c _ hc
    exact Nat.le_trans hc (Nat.le_mul_of_pos_left c (hBp b hb))
  · intro c hc T
    refine ⟨T, ?_⟩
    intro b _ hb
    exact Nat.le_trans hb (Nat.le_mul_of_pos_right b (hCp c hc))
  · exact hrect

/-- Algebraic factorization for every bilinear integer polynomial. -/
theorem bilinear_factor (a b c d x y : Int) :
    a*(a*x*y+b*x+c*y+d)-(a*d-b*c) = (a*x+c)*(a*y+b) := by
  grind

/-- A finite counting function on arbitrary lists, so the union bound does not
need any probabilistic independence assumptions. -/
def count (p : α → Bool) : List α → Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + count p xs

/-- Pointwise implication gives a counting inequality. -/
theorem count_mono (p q : α → Bool) (xs : List α)
    (h : ∀ x ∈ xs, p x = true → q x = true) : count p xs ≤ count q xs := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hx := h x (by simp)
    cases hp : p x <;> cases hq : q x <;> simp [count, hp, hq] at * <;> omega

/-- Finite union bound in a form useful for activated bad sets. -/
theorem count_or_le (p q : α → Bool) (xs : List α) :
    count (fun x => p x || q x) xs ≤ count p xs + count q xs := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [count, hp, hq] <;> omega

/-- Union bound for a list of bad-set predicates. -/
theorem count_any_le (ps : List (α → Bool)) (xs : List α) :
    count (fun x => ps.any (fun p => p x)) xs ≤ (ps.map (fun p => count p xs)).sum := by
  induction ps with
  | nil =>
    simp [List.any]
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [count, ih]
  | cons p ps ih =>
    simp only [List.any_cons, List.map_cons, List.sum_cons]
    exact Nat.le_trans (count_or_le p (fun x => ps.any (fun q => q x)) xs)
      (Nat.add_le_add_left ih _)

/-- If membership in a finite prefixList approximation fails only on a union of
later activated bad sets, its count is at most the final count plus their
individual counts. This is the exact finite tail estimate in A4's proof. -/
theorem count_prefix_le_final_plus_tail (approx final : α → Bool)
    (bad : List (α → Bool)) (xs : List α)
    (h : ∀ x ∈ xs, approx x = true → final x = true ∨ bad.any (fun p => p x) = true) :
    count approx xs ≤ count final xs + (bad.map (fun p => count p xs)).sum := by
  have hm := count_mono approx (fun x => final x || bad.any (fun p => p x)) xs (by
    intro x hx ha
    rcases h x hx ha with hf | hb
    · simp [hf]
    · simp [hb])
  exact Nat.le_trans hm (Nat.le_trans (count_or_le final (fun x => bad.any (fun p => p x)) xs)
    (Nat.add_le_add_left (count_any_le bad xs) _))


/-- Positive prefixList [1,N]. -/
def prefixList (N : Nat) : List Nat := (List.range N).map Nat.succ

theorem mem_prefix {n N : Nat} : n ∈ prefixList N ↔ 0 < n ∧ n ≤ N := by
  simp only [prefixList, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i,hi,rfl⟩
    omega
  · rintro ⟨hpos,hN⟩
    exact ⟨n-1, by omega, by omega⟩

/-- The j-th activated failure predicate. -/
def fail (cut : Nat → Nat) (G : Nat → Nat → Bool) (j n : Nat) : Bool :=
  decide (cut j ≤ n) && !(G j n)

/-- Finite implementation of the set with all applicable bands. -/
def active (cut : Nat → Nat) (G : Nat → Nat → Bool) (n : Nat) : Bool :=
  !((List.range (n+1)).any fun j => fail cut G j n)

def approx (G : Nat → Nat → Bool) (k n : Nat) : Bool :=
  (List.range k).all fun j => G j n

/-- No activated index is missed by the finite implementation, as cut j ≥ j. -/
theorem active_iff (cut : Nat → Nat) (G : Nat → Nat → Bool)
    (hc : ∀ j, j ≤ cut j) (n : Nat) : active cut G n = true ↔
    ∀ j, cut j ≤ n → G j n = true := by
  constructor
  · intro ha j hj
    by_cases hn : G j n = true
    · exact hn
    · exfalso
      have hfalse : G j n = false := Bool.eq_false_iff.mpr hn
      have hmem : j ∈ List.range (n+1) := List.mem_range.mpr (by have := hc j; omega)
      have he : (List.range (n+1)).any (fun j => fail cut G j n) = true :=
        List.any_eq_true.mpr ⟨j,hmem,by simp [fail,hj,hfalse]⟩
      simp [active,he] at ha
  · intro h
    unfold active
    cases he : (List.range (n+1)).any (fun j => fail cut G j n) with
    | false => rfl
    | true =>
      obtain ⟨j,_,hj⟩ := List.any_eq_true.mp he
      simp [fail] at hj
      have := h j hj.1
      simp [this] at hj

/-- Explicit lower sandwich: failure of a finite prefixList approximation can only
come from the finite list of later *activated* constraints. -/
theorem activated_lower (cut : Nat → Nat) (G : Nat → Nat → Bool) (N k : Nat) :
    count (approx G k) (prefixList N) ≤ count (active cut G) (prefixList N) +
      (((List.range (N+1)).filter (fun j => decide (k ≤ j))).map
        (fun j => count (fail cut G j) (prefixList N))).sum := by
  let J := (List.range (N+1)).filter (fun j => decide (k ≤ j))
  let bad := J.map (fail cut G)
  have h := count_prefix_le_final_plus_tail (approx G k) (active cut G) bad (prefixList N) (by
    intro n hn ha
    by_cases hact : active cut G n = true
    · exact Or.inl hact
    · apply Or.inr
      have hbad : (List.range (n+1)).any (fun j => fail cut G j n) = true := by
        unfold active at hact
        cases h : (List.range (n+1)).any (fun j => fail cut G j n) <;> simp [h] at hact ⊢
      obtain ⟨j,hj,hf⟩ := List.any_eq_true.mp hbad
      have hN := (mem_prefix.mp hn).2
      have hjN := List.mem_range.mp hj
      have hkj : k ≤ j := by
        by_cases hh : k ≤ j
        · exact hh
        · exfalso
          have hg := List.all_eq_true.mp ha j (List.mem_range.mpr (by omega))
          simp [fail,hg] at hf
      exact List.any_eq_true.mpr ⟨fail cut G j,
        List.mem_map.mpr ⟨j,List.mem_filter.mpr ⟨List.mem_range.mpr (by omega),by simp [hkj]⟩,rfl⟩,hf⟩)
  simpa [bad,J,List.map_map,Function.comp_def] using h

/-- The upper sandwich is a finite exception estimate. The cutoff T need not
be minimal: every constraint in the first k must be active above T. -/
theorem activated_upper (cut : Nat → Nat) (G : Nat → Nat → Bool)
    (hc : ∀ j, j ≤ cut j) (N k T : Nat) (hT : ∀ j, j < k → cut j ≤ T) :
    count (active cut G) (prefixList N) ≤ count (approx G k) (prefixList N) +
      count (fun n => decide (n < T)) (prefixList N) := by
  have h := count_mono (active cut G) (fun n => approx G k n || decide (n < T)) (prefixList N) (by
    intro n _ ha
    by_cases he : n < T
    · simp [he]
    · have ha' := (active_iff cut G hc n).mp ha
      have hgood : approx G k n = true := List.all_eq_true.mpr (by
        intro j hj
        exact ha' j (Nat.le_trans (hT j (List.mem_range.mp hj)) (by omega)))
      simp [hgood])
  exact Nat.le_trans h (count_or_le _ _ _)

/-- Counting fewer than T positive integers gives at most T exceptions. -/
theorem count_early_le (N T : Nat) : count (fun n => decide (n < T)) (prefixList N) ≤ T := by
  have append_count (p : Nat → Bool) (a b : List Nat) : count p (a++b) = count p a + count p b := by
    induction a with
    | nil => simp [count]
    | cons x xs ih => simp [count, ih, Nat.add_assoc]
  have stronger : count (fun n => decide (n < T)) (prefixList N) ≤ min N T := by
    induction N with
    | zero => simp [prefixList,count]
    | succ N ih =>
      have eq : prefixList (N+1) = prefixList N ++ [N+1] := by simp [prefixList,List.range_succ]
      rw [eq,append_count]
      by_cases h : N+1 < T
      · simp [count,h]
        omega
      · simp [count,h]
        omega
  omega

/-- Exact literal prefixList count on [1,N] satisfies the one-step recursion. -/
def preCount (p : Nat → Bool) (N : Nat) : Nat := count p (prefixList N)

theorem preCount_succ (p : Nat → Bool) (N : Nat) :
    preCount p (N+1) = preCount p N + (if p (N+1) then 1 else 0) := by
  have append_count (a b : List Nat) : count p (a++b) = count p a + count p b := by
    induction a with
    | nil => simp [count]
    | cons x xs ih => simp [count, ih, Nat.add_assoc]
  simp [preCount,prefixList,List.range_succ,append_count,count]

/-- Exact harmonic weights and logarithmic prefixList counts. -/
def harmonic : Nat → Rat
  | 0 => 0
  | n+1 => harmonic n + 1/(n+1 : Nat)

def logCount (p : Nat → Bool) : Nat → Rat
  | 0 => 0
  | n+1 => logCount p n + (if p (n+1) then 1 else 0)/(n+1 : Nat)

/-- Division by a larger positive denominator decreases a nonnegative rational. -/
theorem rat_div_mono_den (x a b : Rat) (hx : 0 ≤ x) (ha : 0 < a) (hab : a ≤ b) : x/b ≤ x/a := by
  have hb : 0 < b := by grind
  have hq : 0 ≤ x/a := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hx (Rat.le_of_lt (Rat.inv_pos.mpr ha))
  apply Rat.le_of_mul_le_mul_right _ hb
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hb)]
  have hh := Rat.mul_le_mul_of_nonneg_left hab hq
  rw [Rat.div_mul_cancel (Rat.ne_of_gt ha)] at hh
  exact hh

/-- One step of the Abel-summation inequality, entirely over exact rationals. -/
theorem rat_abel_step (δ H c l i n : Rat)
    (hn : 0 < n+1)
    (hprev : δ*H+(c-δ*n)/(n+1) ≤ l)
    (hnext : δ*(n+1) ≤ c+i) :
    δ*(H+1/(n+1))+(c+i-δ*(n+1))/(n+2) ≤ l+i/(n+1) := by
  have hd := (Rat.le_iff_sub_nonneg _ _).mp hnext
  have hden : n+1 ≤ n+2 := by grind
  have hm := rat_div_mono_den (c+i-δ*(n+1)) (n+1) (n+2) hd hn hden
  have heq : δ*(H+1/(n+1))+(c+i-δ*(n+1))/(n+1) =
      δ*H+(c-δ*n)/(n+1)+i/(n+1) := by
    simp only [Rat.div_def]
    grind
  calc
    _ ≤ δ*(H+1/(n+1))+(c+i-δ*(n+1))/(n+1) := Rat.add_le_add_left.mpr hm
    _ = _ := heq
    _ ≤ _ := Rat.add_le_add_right.mpr hprev

/-- A positive uniform lower density implies the same lower bound for every
harmonic prefixList. The stronger invariant is discrete summation by parts. -/
theorem uniform_natural_to_log (p : Nat → Bool) (δ : Rat)
    (h : ∀ n : Nat, δ * (n : Rat) ≤ (preCount p n : Rat)) (N : Nat) :
    δ * harmonic N ≤ logCount p N := by
  have invariant : ∀ n : Nat,
      δ * harmonic n + ((preCount p n : Rat) - δ*(n : Rat))/(n+1 : Nat) ≤ logCount p n := by
    intro n
    induction n with
    | zero => simp [harmonic,logCount,preCount,prefixList,count] <;> grind
    | succ n ih =>
      have hn : 0 < (n : Rat)+1 := by grind
      have hp := h (n+1)
      rw [preCount_succ] at hp
      have hnext : δ*((n : Rat)+1) ≤ (preCount p n : Rat) + (if p (n+1) then 1 else 0 : Rat) := by
        cases hh : p (n+1) <;> simpa [hh,Rat.add_zero] using hp
      have hstep := rat_abel_step δ (harmonic n) (preCount p n) (logCount p n)
        (if p (n+1) then 1 else 0) n hn (by simpa using ih) hnext
      cases hh : p (n+1) <;> simpa [harmonic, logCount, preCount_succ, hh, Rat.add_zero, Rat.add_assoc, show (1:Rat)+1=2 by grind] using hstep
  have hd := (Rat.le_iff_sub_nonneg _ _).mp (h N)
  have hn : 0 < ((N+1 : Nat) : Rat) := by grind
  have hnon : 0 ≤ ((preCount p N : Rat) - δ*(N : Rat))/(N+1 : Nat) := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hd (Rat.le_of_lt (Rat.inv_pos.mpr hn))
  calc
    _ ≤ δ*harmonic N + ((preCount p N : Rat) - δ*(N : Rat))/(N+1 : Nat) := by
      simpa [Rat.add_zero] using (Rat.add_le_add_left (c := δ*harmonic N)).mpr hnon
    _ ≤ _ := invariant N

/-- Positive upper logarithmic density, in equivalent harmonic normalization:
there is a positive rational lower bound on arbitrarily long harmonic prefixes.
This does not assume existence of a natural or logarithmic density limit. -/
def PositiveUpperLogDensity (p : Nat → Bool) : Prop :=
  ∃ δ : Rat, 0 < δ ∧ ∀ N : Nat, ∃ M : Nat,
    N ≤ M ∧ 0 < M ∧ δ * harmonic M ≤ logCount p M

/-- The literal simultaneous shifted-sum/product assertion of Kuś Q1.4. -/
def Q14 : Prop := ∀ p : Nat → Bool, PositiveUpperLogDensity p →
  ∃ x y : Nat → Nat,
    (∀ i, 0 < x i ∧ x i < x (i+1)) ∧
    (∀ i, 0 < y i ∧ y i < y (i+1)) ∧
    (∀ i j, j < i → p (x i + y j - 1) = true) ∧
    (∀ i j, p (x i * y j) = true)

theorem seq_unbounded (x : Nat → Nat) (hx : ∀ i, x i < x (i+1)) :
    Unbounded (fun b => ∃ i, b = x i) := by
  have h : ∀ n : Nat, n ≤ x n := by
    intro n
    induction n with
    | zero => omega
    | succ n ih => have := hx n; omega
  intro n
  exact ⟨x n, ⟨n,rfl⟩, h n⟩

/-- The exact question is false given a band construction with the analytic
freshness and uniform prefix-count premises. No missing product indices. -/
theorem not_Q14_of_bands (S : Bands) (p : Nat → Bool) (δ : Rat)
    (hδ : 0 < δ) (hp : ∀ n, 0 < n → p n = true → S.good n)
    (hcount : ∀ n : Nat, δ*(n : Rat) ≤ (preCount p n : Rat))
    (hfresh : ∀ u v : Int, u ≠ 0 → v ≠ 0 → ∃ j,
      S.transform j = (fun n : Nat => (n : Int)) ∧ S.val j u = 0 ∧ S.val j v = 0) :
    ¬ Q14 := by
  intro hQ
  have hlog : PositiveUpperLogDensity p := ⟨δ,hδ,fun N =>
    ⟨N+1,by omega,by omega,uniform_natural_to_log p δ hcount (N+1)⟩⟩
  obtain ⟨x,y,hx,hy,_,hprod⟩ := hQ p hlog
  apply no_product_rectangle S (fun b => ∃ i, b = x i) (fun c => ∃ j, c = y j)
    (seq_unbounded x (fun i => (hx i).2)) (seq_unbounded y (fun i => (hy i).2))
  · rintro b ⟨i,rfl⟩
    exact (hx i).1
  · rintro c ⟨j,rfl⟩
    exact (hy j).1
  · exact hfresh
  · rintro b c ⟨i,rfl⟩ ⟨j,rfl⟩
    exact hp _ (Nat.mul_pos (hx i).1 (hy j).1) (hprod i j)

/-- The total number of entries in a finite prefix is its length. -/
theorem count_all_prefix (N : Nat) : count (fun _ => true) (prefixList N) = N := by
  have h (xs : List Nat) : count (fun _ => true) xs = xs.length := by
    induction xs with
    | nil => rfl
    | cons x xs ih => simp [count, ih, Nat.add_comm]
  simp [h,prefixList]

/-- A direct uniform lower bound from the finite activated failure budget. -/
theorem active_uniform_count (cut : Nat → Nat) (G : Nat → Nat → Bool) (δ : Rat)
    (hbudget : ∀ N : Nat,
      ((((List.range (N+1)).map (fun j => count (fail cut G j) (prefixList N))).sum : Nat) : Rat)
        ≤ (1-δ)*(N : Rat)) :
    ∀ N : Nat, δ*(N : Rat) ≤ (preCount (active cut G) N : Rat) := by
  intro N
  have h := activated_lower cut G N 0
  have hzero : approx G 0 = (fun _ => true) := by rfl
  have hfilter (xs : List Nat) : xs.filter (fun j => decide (0 ≤ j)) = xs := by
    induction xs with
    | nil => rfl
    | cons x xs ih => simp
  rw [hzero,count_all_prefix,hfilter] at h
  have hnat : N ≤ preCount (active cut G) N +
      ((List.range (N+1)).map (fun j => count (fail cut G j) (prefixList N))).sum := by
    simpa [preCount] using h
  have hrat : (N : Rat) ≤ (preCount (active cut G) N : Rat) +
      (((List.range (N+1)).map (fun j => count (fail cut G j) (prefixList N))).sum : Nat) := by
    exact_mod_cast hnat
  have hb := hbudget N
  grind

/-- Full logical reduction to the explicit prime-block construction obligations. -/
theorem not_Q14_of_active_bands (S : Bands) (G : Nat → Nat → Bool) (δ : Rat)
    (hδ : 0 < δ) (hc : ∀ j, j ≤ S.cutoff j)
    (hG : ∀ j n, G j n = true → S.lower j ≤ S.val j (S.transform j n) ∧
      S.val j (S.transform j n) ≤ S.upper j)
    (hbudget : ∀ N : Nat,
      ((((List.range (N+1)).map (fun j => count (fail S.cutoff G j) (prefixList N))).sum : Nat) : Rat)
        ≤ (1-δ)*(N : Rat))
    (hfresh : ∀ u v : Int, u ≠ 0 → v ≠ 0 → ∃ j,
      S.transform j = (fun n : Nat => (n : Int)) ∧ S.val j u = 0 ∧ S.val j v = 0) :
    ¬ Q14 := by
  apply not_Q14_of_bands S (active S.cutoff G) δ hδ _ (active_uniform_count _ _ _ hbudget) hfresh
  intro n hn ha
  exact ⟨hn, fun j hj => hG j n ((active_iff S.cutoff G hc n).mp ha j hj)⟩

#print axioms no_three_corners
#print axioms no_separable_rectangle
#print axioms no_product_rectangle
#print axioms bilinear_factor
#print axioms count_mono
#print axioms count_or_le
#print axioms count_any_le
#print axioms count_prefix_le_final_plus_tail
#print axioms active_iff
#print axioms activated_lower
#print axioms activated_upper
#print axioms count_early_le
#print axioms preCount_succ
#print axioms uniform_natural_to_log
#print axioms not_Q14_of_bands
#print axioms active_uniform_count
#print axioms not_Q14_of_active_bands
end Kus42
