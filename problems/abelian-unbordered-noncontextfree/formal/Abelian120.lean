import Std

namespace Abelian120

structure V where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  deriving DecidableEq, Repr

def plus (x y : V) : V := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d,x.e+y.e,x.f+y.f⟩
def zero : V := ⟨0,0,0,0,0,0⟩
def sum : List V → V
  | [] => zero
  | p :: ps => plus p (sum ps)

def ray (n : Nat) : V := ⟨2*n+1,4*n,4*n,2*n,2*n,2*n+1⟩

def length (x : V) : Nat := x.a+x.b+x.c+x.d+x.e+x.f

def prefixA (x : V) (k : Nat) : Nat :=
  min k x.a + min (k-(x.a+x.b)) x.c + min (k-(x.a+x.b+x.c+x.d)) x.e

def suffixA (x : V) (k : Nat) : Nat :=
  min (k-x.f) x.e + min (k-(x.f+x.e+x.d)) x.c + min (k-(x.f+x.e+x.d+x.c+x.b)) x.a

def good (x : V) : Prop := ∀ k, 0 < k → k < length x → suffixA x k < prefixA x k

-- All half-length cuts of the infinite ray have strictly positive discrepancy.
theorem ray_half_good (n k : Nat) (hn : 0 < n) (hk : 0 < k)
    (hhalf : k ≤ 8*n+1) : suffixA (ray n) k < prefixA (ray n) k := by
  simp [ray, prefixA, suffixA]
  omega

-- These formulas are symmetric under taking the complementary cut.
theorem cut_symmetry (x : V) (k : Nat) (hk : k ≤ length x) :
    prefixA x k + suffixA x (length x-k) = x.a+x.c+x.e ∧
    suffixA x k + prefixA x (length x-k) = x.a+x.c+x.e := by
  simp [prefixA, suffixA, length] at *
  constructor <;> omega

theorem ray_good (n : Nat) (hn : 0 < n) : good (ray n) := by
  intro k hk hkn
  by_cases hh : k ≤ 8*n+1
  · exact ray_half_good n k hn hk hh
  · have hpos : 0 < length (ray n)-k := by omega
    have hs : length (ray n)-k ≤ 8*n+1 := by
      simp [length,ray] at *
      omega
    have hr := ray_half_good n (length (ray n)-k) hn hpos hs
    obtain ⟨h1,h2⟩ := cut_symmetry (ray n) k (by omega)
    omega

def nonneg (p : V) : Prop := p.e ≤ p.a ∧ p.b ≤ p.d+p.f

-- Two test cuts for a shifted ray point force nonnegative slacks of the shift.
theorem shifted_period_nonneg (p : V) (n : Nat)
    (hn : p.a+p.b+p.c+p.d+p.e+p.f < n)
    (hg : good (plus (ray n) p)) : nonneg p := by
  have h1 := hg (5*n+1) (by omega) (by simp [length,plus,ray]; omega)
  have h2 := hg (7*n+1) (by omega) (by simp [length,plus,ray]; omega)
  simp [prefixA,suffixA,plus,ray] at h1 h2
  constructor <;> omega

def gap (x : V) : Nat := (x.a-x.e)+(x.d+x.f-x.b)

def rep (B : V) (P : List V) (x : V) : Prop :=
  ∃ ps : List V, (∀ p ∈ ps, p ∈ P) ∧ x = plus B (sum ps)

def noncrossing (P : List V) : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ¬(0 < p.a ∧ 0 < p.e ∧ 0 < q.b ∧ 0 < q.f)

def unbounded (B : V) (P : List V) : Prop :=
  ∀ M : Nat, ∃ n : Nat, M ≤ n ∧ rep B P (ray n)

theorem plus_reorder (x y z : V) : plus (plus x y) z = plus x (plus z y) := by
  cases x; cases y; cases z
  simp [plus, Nat.add_comm, Nat.add_left_comm]

theorem rep_shift (B : V) (P : List V) (x p : V)
    (hr : rep B P x) (hp : p ∈ P) : rep B P (plus x p) := by
  obtain ⟨ps, hmem, rfl⟩ := hr
  refine ⟨p :: ps, ?_, ?_⟩
  · intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with rfl | hq
    · exact hp
    · exact hmem q hq
  · simp only [sum]
    exact plus_reorder B (sum ps) p

theorem nonneg_sum (ps : List V) (h : ∀ p ∈ ps, nonneg p) : nonneg (sum ps) := by
  induction ps with
  | nil => simp [sum,zero,nonneg]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs := ih (fun q hq => h q (by simp [hq]))
    simp [sum,plus,nonneg] at *
    omega

theorem gap_sum (ps : List V) (h : ∀ p ∈ ps, nonneg p) :
    gap (sum ps) = (ps.map gap).sum := by
  induction ps with
  | nil => simp [sum,zero,gap]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs := nonneg_sum ps (fun q hq => h q (by simp [hq]))
    have hi := ih (fun q hq => h q (by simp [hq]))
    simp [sum,plus,gap,nonneg] at *
    omega

theorem coord_le_list_bound (p : V) (P : List V) (hp : p ∈ P) :
    p.a + p.f ≤ (P.map (fun q => q.a+q.f)).sum := by
  induction P with
  | nil => simp at hp
  | cons q qs ih =>
    simp only [List.mem_cons] at hp
    rcases hp with rfl | hp
    · simp
    · have h := ih hp
      simp
      omega

theorem sum_coord_bound_a (ps : List V) (K : Nat)
    (h : ∀ p ∈ ps, p.a ≤ K * gap p) : (sum ps).a ≤ K * (ps.map gap).sum := by
  induction ps with
  | nil => simp [sum,zero]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs := ih (fun q hq => h q (by simp [hq]))
    simp [sum,plus,Nat.mul_add]
    omega

theorem sum_coord_bound_f (ps : List V) (K : Nat)
    (h : ∀ p ∈ ps, p.f ≤ K * gap p) : (sum ps).f ≤ K * (ps.map gap).sum := by
  induction ps with
  | nil => simp [sum,zero]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hs := ih (fun q hq => h q (by simp [hq]))
    simp [sum,plus,Nat.mul_add]
    omega

-- A hypothetical component wholly in the accepted exponent set cannot
-- contain arbitrarily far points of the ray. No support-size hypothesis
-- is needed in addition to the noncrossing restriction.
theorem no_unbounded_component (B : V) (P : List V)
    (hc : noncrossing P) (hg : ∀ x, rep B P x → good x) : ¬ unbounded B P := by
  intro hu
  have hn : ∀ p ∈ P, nonneg p := by
    intro p hp
    obtain ⟨n, hlarge, hr⟩ := hu (p.a+p.b+p.c+p.d+p.e+p.f+1)
    exact shifted_period_nonneg p n (by omega) (hg _ (rep_shift B P _ p hr hp))
  let K := (P.map (fun p => p.a+p.f)).sum
  have hz : (∀ p ∈ P, gap p = 0 → p.a = 0) ∨ (∀ p ∈ P, gap p = 0 → p.f = 0) := by
    by_cases ha : ∃ p ∈ P, gap p = 0 ∧ 0 < p.a
    · right
      obtain ⟨p,hp,hgap,hpa⟩ := ha
      intro q hq hqgap
      by_cases hf : q.f = 0
      · exact hf
      · exfalso
        have hp' := hn p hp
        have hq' := hn q hq
        simp only [gap] at hgap hqgap
        simp only [nonneg] at hp' hq'
        exact hc p hp q hq (by omega)
    · left
      intro p hp hgap
      by_cases hpa : p.a = 0
      · exact hpa
      · exfalso
        exact ha ⟨p,hp,hgap,by omega⟩
  obtain ⟨n,hnlarge,ps,hmem,hr⟩ := hu (B.a+B.f+K*(2+B.e+B.b)+1)
  have hs := nonneg_sum ps (fun p hp => hn p (hmem p hp))
  have hgaps := gap_sum ps (fun p hp => hn p (hmem p hp))
  have hea : (ray n).a = B.a + (sum ps).a := congrArg V.a hr
  have heb : (ray n).b = B.b + (sum ps).b := congrArg V.b hr
  have hed : (ray n).d = B.d + (sum ps).d := congrArg V.d hr
  have hee : (ray n).e = B.e + (sum ps).e := congrArg V.e hr
  have hef : (ray n).f = B.f + (sum ps).f := congrArg V.f hr
  simp [ray] at hea heb hed hee hef
  have hgb : (ps.map gap).sum ≤ 2+B.e+B.b := by
    simp [gap,nonneg] at hgaps hs
    omega
  have hmul := Nat.mul_le_mul_left K hgb
  rcases hz with hza | hzf
  · have hbound := sum_coord_bound_a ps K (by
      intro p hp
      have hpk := coord_le_list_bound p P (hmem p hp)
      change p.a+p.f ≤ K at hpk
      by_cases h0 : gap p = 0
      · simp [h0,hza p (hmem p hp) h0]
      · have hm := Nat.mul_le_mul_left K (show 1 ≤ gap p by omega)
        simp at hm
        omega)
    omega
  · have hbound := sum_coord_bound_f ps K (by
      intro p hp
      have hpk := coord_le_list_bound p P (hmem p hp)
      change p.a+p.f ≤ K at hpk
      by_cases h0 : gap p = 0
      · simp [h0,hzf p (hmem p hp) h0]
      · have hm := Nat.mul_le_mul_left K (show 1 ≤ gap p by omega)
        simp at hm
        omega)
    omega

-- A finite family of bounded subsets of the ray cannot cover the ray.
theorem bounded_component (B : V) (P : List V) (h : ¬ unbounded B P) :
    ∃ M : Nat, ∀ n : Nat, M ≤ n → ¬ rep B P (ray n) := by
  classical
  apply Classical.byContradiction
  intro hb
  apply h
  intro M
  apply Classical.byContradiction
  intro hn
  apply hb
  exact ⟨M, fun n hn' hr => hn ⟨n,hn',hr⟩⟩

theorem finite_union_bound (L : List (V × List V))
    (h : ∀ c ∈ L, ¬ unbounded c.1 c.2) :
    ∃ M : Nat, ∀ n : Nat, M ≤ n → ∀ c ∈ L, ¬ rep c.1 c.2 (ray n) := by
  induction L with
  | nil => exact ⟨0, by simp⟩
  | cons c cs ih =>
    obtain ⟨M,hM⟩ := bounded_component c.1 c.2 (h c (by simp))
    obtain ⟨N,hN⟩ := ih (fun d hd => h d (by simp [hd]))
    refine ⟨max M N, ?_⟩
    intro n hn d hd
    simp only [List.mem_cons] at hd
    rcases hd with rfl | hd
    · exact hM n (by omega)
    · exact hN n (by omega) d hd

/-- The good six-run exponent set is not a finite union of linear sets
with the Ginsburg–Spanier noncrossing-period property. -/
theorem no_finite_noncrossing_cover :
    ¬ ∃ L : List (V × List V),
      (∀ c ∈ L, noncrossing c.2) ∧
      (∀ x : V, good x ↔ ∃ c ∈ L, rep c.1 c.2 x) := by
  intro h
  obtain ⟨L,hcross,hcover⟩ := h
  have hb : ∀ c ∈ L, ¬ unbounded c.1 c.2 := by
    intro c hc
    exact no_unbounded_component c.1 c.2 (hcross c hc)
      (fun x hx => (hcover x).mpr ⟨c,hc,hx⟩)
  obtain ⟨M,hM⟩ := finite_union_bound L hb
  have hg := ray_good (M+1) (by omega)
  obtain ⟨c,hc,hr⟩ := (hcover (ray (M+1))).mp hg
  exact hM (M+1) (by omega) c hc hr

-- Only the accepted positive exponent vectors are relevant to the regular slice.
def positive (x : V) : Prop := 0 < x.a ∧ 0 < x.b ∧ 0 < x.c ∧ 0 < x.d ∧ 0 < x.e ∧ 0 < x.f

theorem no_finite_noncrossing_cover_positive :
    ¬ ∃ L : List (V × List V),
      (∀ c ∈ L, noncrossing c.2) ∧
      (∀ x : V, positive x ∧ good x ↔ ∃ c ∈ L, rep c.1 c.2 x) := by
  intro h
  obtain ⟨L,hcross,hcover⟩ := h
  have hb : ∀ c ∈ L, ¬ unbounded c.1 c.2 := by
    intro c hc
    exact no_unbounded_component c.1 c.2 (hcross c hc)
      (fun x hx => ((hcover x).mpr ⟨c,hc,hx⟩).2)
  obtain ⟨M,hM⟩ := finite_union_bound L hb
  have hp : positive (ray (M+1)) := by simp [positive,ray] <;> omega
  obtain ⟨c,hc,hr⟩ := (hcover (ray (M+1))).mp ⟨hp,ray_good _ (by omega)⟩
  exact hM (M+1) (by omega) c hc hr

#print axioms ray_good
#print axioms shifted_period_nonneg
#print axioms no_unbounded_component
#print axioms no_finite_noncrossing_cover_positive

end Abelian120
