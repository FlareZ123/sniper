import Std

namespace ParabolaSeries69

/-- Sparse integer polynomial monomial; the two coordinates are nonnegative exponents. -/
structure Term where
  x : Nat
  y : Nat
  c : Int
  deriving DecidableEq, Repr

/-- The coefficient of s^m t^n in c*s^x*t^y * sum s^k*t^(k*k). -/
def shifted (a : Term) (m n : Nat) : Int :=
  if a.x <= m ∧ n = a.y + (m-a.x)*(m-a.x) then a.c else 0

/-- Literal coefficient convolution of a finite polynomial and the parabola series. -/
def productCoeff (p : List Term) (m n : Nat) : Int :=
  (p.map (fun a => shifted a m n)).sum

/-- Choose minimal s-exponent and among those maximal t-exponent. -/
def preferred (a b : Term) : Prop := a.x < b.x ∨ (a.x = b.x ∧ b.y <= a.y)
instance (a b : Term) : Decidable (preferred a b) := inferInstanceAs (Decidable (_ ∨ (_ ∧ _)))

theorem preferred_total (a b : Term) : preferred a b ∨ preferred b a := by
  unfold preferred
  omega

theorem preferred_trans (a b c : Term) (hab : preferred a b) (hbc : preferred b c) : preferred a c := by
  unfold preferred at *
  omega

/-- Every nonempty list has the required extremal monomial. -/
theorem extremal (p : List Term) (hne : p ≠ []) :
    ∃ a ∈ p, ∀ b ∈ p, preferred a b := by
  induction p with
  | nil => contradiction
  | cons b bs ih =>
    by_cases h : bs = []
    · subst bs
      exact ⟨b, by simp, by intro c hc; simp at hc; subst c; simp [preferred]⟩
    · obtain ⟨a, ha, hab⟩ := ih h
      rcases preferred_total a b with h1 | h2
      · refine ⟨a, List.mem_cons_of_mem _ ha, ?_⟩
        intro c hc
        rcases List.mem_cons.mp hc with he | hc
        · simpa [he] using h1
        · exact hab c hc
      · refine ⟨b, by simp, ?_⟩
        intro c hc
        rcases List.mem_cons.mp hc with he | hc
        · subst c; simp [preferred]
        · exact preferred_trans b a c h2 (hab c hc)

/-- Explicit uniform bound on all exponents of a finite list. -/
theorem bounded (p : List Term) : ∃ K : Nat, ∀ a ∈ p, a.x <= K ∧ a.y <= K := by
  induction p with
  | nil => exact ⟨0, by simp⟩
  | cons b bs ih =>
    obtain ⟨K,hK⟩ := ih
    refine ⟨K+b.x+b.y, ?_⟩
    intro a ha
    rcases List.mem_cons.mp ha with he | ha
    · subst a; omega
    · obtain ⟨hx,hy⟩ := hK a ha
      omega

/-- Strict comparison of actual shifted powers, not just approximate degrees. -/
theorem shifted_degree_lt (a b : Term) (K m : Nat)
    (ha : a.x < b.x) (hb : b.x <= K) (hy : b.y <= K) (hm : 2*K+1 <= m) :
    b.y + (m-b.x)*(m-b.x) < a.y + (m-a.x)*(m-a.x) := by
  have hax : a.x <= m := by omega
  have hbx : b.x <= m := by omega
  have hd : m-a.x = (m-b.x)+(b.x-a.x) := by omega
  have hp : 1 <= b.x-a.x := by omega
  have hq : K+1 <= m-b.x := by omega
  have hmul := Nat.mul_le_mul_right (m-b.x) hp
  rw [Nat.one_mul] at hmul
  rw [hd, Nat.add_mul, Nat.mul_add, Nat.mul_add]
  omega

/-- A list with unique exponent pairs has no second occurrence of the extremal term. -/
def normalized (p : List Term) : Prop :=
  p.Pairwise (fun a b => (a.x,a.y) ≠ (b.x,b.y)) ∧ ∀ a ∈ p, a.c ≠ 0

/-- All other monomials miss the chosen coefficient. -/
theorem other_zero (a b : Term) (K m : Nat)
    (hprefer : preferred a b) (hdiff : (a.x,a.y) ≠ (b.x,b.y))
    (hb : b.x <= K ∧ b.y <= K) (hm : 2*K+1 <= m) :
    shifted b m (a.y + (m-a.x)*(m-a.x)) = 0 := by
  unfold shifted
  rcases hprefer with hx | ⟨hx,hy⟩
  · have hlt := shifted_degree_lt a b K m hx hb.1 hb.2 hm
    split <;> rename_i h
    · exfalso; omega
    · rfl
  · have hne : a.y ≠ b.y := by
      intro h; exact hdiff (by simp [hx,h])
    have hlt : b.y < a.y := by omega
    have he : m-a.x = m-b.x := by rw [hx]
    rw [he]
    split <;> rename_i h
    · exfalso; omega
    · rfl

theorem sum_all_zero (p : List Term) (f : Term → Int)
    (hz : ∀ a ∈ p, f a = 0) : (p.map f).sum = 0 := by
  induction p with
  | nil => rfl
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [hz a (by simp), Int.zero_add]
    exact ih (by intro b hb; exact hz b (List.mem_cons_of_mem _ hb))

/-- Sum over a list supported at a single distinguished term. -/
theorem single_sum (p : List Term) (a : Term) (f : Term → Int)
    (hpair : p.Pairwise (fun b c => (b.x,b.y) ≠ (c.x,c.y)))
    (ha : a ∈ p) (hz : ∀ b ∈ p, (b.x,b.y) ≠ (a.x,a.y) → f b = 0) :
    (p.map f).sum = f a := by
  induction p with
  | nil => simp at ha
  | cons b bs ih =>
    rw [List.pairwise_cons] at hpair
    rcases List.mem_cons.mp ha with he | ht
    · subst b
      have hzero : (bs.map f).sum = 0 := by
        apply sum_all_zero
        intro c hc
        exact hz c (List.mem_cons_of_mem _ hc) (Ne.symm (hpair.1 c hc))
      simp [hzero]
    · have hneq := hpair.1 a ht
      have hfb := hz b (by simp) hneq
      have hrest := ih hpair.2 ht (by intro c hc hn; exact hz c (List.mem_cons_of_mem _ hc) hn)
      simp [hfb,hrest]

/-- Nonzero polynomial convolution has a nonzero coefficient at arbitrarily large
    s-exponent. This is the formal-series nonrationality obstruction. -/
theorem no_polynomial_denominator (p : List Term) (hne : p ≠ [])
    (hn : normalized p) (bound : Nat) :
    ∃ m n : Nat, bound < m ∧ productCoeff p m n ≠ 0 := by
  obtain ⟨a,ha,hprefer⟩ := extremal p hne
  obtain ⟨K,hK⟩ := bounded p
  let m := 2*K+bound+1
  let n := a.y + (m-a.x)*(m-a.x)
  have hm : 2*K+1 <= m := by dsimp [m]; omega
  have hax : a.x <= m := by have := (hK a ha).1; dsimp [m]; omega
  have hsingle : productCoeff p m n = shifted a m n := by
    apply single_sum p a (fun b => shifted b m n) hn.1 ha
    intro b hb hd
    exact other_zero a b K m (hprefer b hb) (Ne.symm hd) (hK b hb) hm
  have hself : shifted a m n = a.c := by simp [shifted,hax,n]
  refine ⟨m,n,by dsimp [m]; omega,?_⟩
  rw [hsingle,hself]
  exact hn.2 a ha

/-- A polynomial has bounded s-support, hence cannot equal such a product. -/
theorem no_bounded_product (p : List Term) (hne : p ≠ []) (hn : normalized p)
    (q : Nat → Nat → Int) (bound : Nat)
    (hq : ∀ m n, bound < m → q m n = 0) :
    ¬ (∀ m n, productCoeff p m n = q m n) := by
  intro he
  obtain ⟨m,n,hm,hc⟩ := no_polynomial_denominator p hne hn bound
  exact hc ((he m n).trans (hq m n hm))

#print axioms extremal
#print axioms bounded
#print axioms shifted_degree_lt
#print axioms other_zero
#print axioms single_sum
#print axioms no_polynomial_denominator
#print axioms no_bounded_product
end ParabolaSeries69
