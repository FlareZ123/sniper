
import Std
open Lean.Grind Std
namespace ForestShortForkBinary74

-- Projection of a finite integral polynomial into the coefficient of X^r
-- after reduction by X^g = 2. A monomial (e,c) contributes c*2^(e/g)
-- in the residue class r=e%g.
def project (g r : Nat) : List (Nat × Int) → Int
  | [] => 0
  | (e,c)::ts => (if e % g = r then c * 2^(e/g) else 0) + project g r ts

theorem pow_dvd_of_le (a b : Nat) (hab : a ≤ b) :
    (2:Int)^a ∣ (2:Int)^b := by
  refine ⟨(2:Int)^(b-a), ?_⟩
  rw [← Int.pow_add]
  congr 1
  omega

theorem quotient_lt_of_same_residue (g a b : Nat) (hg : 0 < g)
    (hab : a < b) (hmod : a % g = b % g) : a/g < b/g := by
  have ha := Nat.div_add_mod a g
  have hb := Nat.div_add_mod b g
  apply Nat.lt_of_not_ge
  intro hn
  have hm := Nat.mul_le_mul_left g hn
  omega

theorem project_dvd (g r k : Nat) (ts : List (Nat × Int))
    (h : ∀ t ∈ ts, t.1 % g = r → k ≤ t.1/g) :
    (2:Int)^k ∣ project g r ts := by
  induction ts with
  | nil => simp [project]
  | cons t ts ih =>
      have ht := ih (fun z hz => h z (List.mem_cons_of_mem _ hz))
      rcases t with ⟨e,c⟩
      simp only [project]
      split
      · rename_i he
        have hp := pow_dvd_of_le k (e/g) (h (e,c) (by simp) he)
        have hd := Int.dvd_trans hp (Int.dvd_mul_left c ((2:Int)^(e/g)))
        exact Int.dvd_add hd ht
      · simpa using ht

theorem unit_pow_not_dvd (k : Nat) (c : Int) (hc : c = 1 ∨ c = -1) :
    ¬ (2:Int)^(k+1) ∣ c * 2^k := by
  have hp : (0:Int) < 2^k := Int.pow_pos (by decide)
  have hn : ¬ (2:Int)^(k+1) ∣ (2:Int)^k := by
    intro hd
    have hl := Int.le_of_dvd hp hd
    rw [Int.pow_succ] at hl
    omega
  rcases hc with h|h
  · subst c; simpa using hn
  · subst c
    simpa [Int.dvd_neg] using hn

-- A unique lowest unit in a residue class cannot disappear, regardless
-- of the number or coefficients of higher terms in that class.
theorem unique_residue_lead (g e : Nat) (c : Int) (ts : List (Nat × Int))
    (hg : 0 < g) (hc : c=1 ∨ c= -1)
    (h : ∀ t ∈ ts, t.1 % g = e % g → e < t.1) :
    ¬ (2:Int)^(e/g+1) ∣ project g (e%g) ((e,c)::ts) := by
  have ht : (2:Int)^(e/g+1) ∣ project g (e%g) ts := by
    apply project_dvd
    intro t ht hm
    have hl := quotient_lt_of_same_residue g e t.1 hg (h t ht hm) hm.symm
    omega
  intro hd
  simp [project] at hd
  have hsub := Int.dvd_sub hd ht
  have he : c * (2:Int)^(e/g) + project g (e%g) ts - project g (e%g) ts = c * 2^(e/g) := by omega
  rw [he] at hsub
  exact unit_pow_not_dvd (e/g) c hc hsub

-- The truncated series of an algebraic zero, in each residue, is
-- divisible by a sufficiently large 2-power. After identical low
-- exponents have been collected, any low nonmultiple with coefficient
-- +/-1 violates that divisibility. The high polynomial may be arbitrary.
theorem alignment_of_projection (g K : Nat) (lo hi : List (Nat × Int))
    (hg : 0<g)
    (hs : lo.Pairwise (fun a b => a.1 < b.1))
    (hunit : ∀ t ∈ lo, t.1 % g ≠ 0 → t.2=1 ∨ t.2= -1)
    (hhigh : ∀ t ∈ lo, ∀ v ∈ hi, t.1 < v.1)
    (hk : ∀ t ∈ lo, t.1/g < K)
    (hzero : ∀ r, 0<r → (2:Int)^K ∣ project g r (lo++hi)) :
    ∀ t ∈ lo, t.1 % g = 0 := by
  induction lo with
  | nil => simp
  | cons t ts ih =>
    have hsort := List.pairwise_cons.mp hs
    have ht : t.1 % g = 0 := by
      by_cases hne : t.1 % g = 0
      · exact hne
      exfalso
      rcases t with ⟨e,c⟩
      change e%g ≠ 0 at hne
      have hnd := unique_residue_lead g e c (ts++hi) hg
        (hunit (e,c) (by simp) hne) (by
          intro v hv _
          rw [List.mem_append] at hv
          rcases hv with hv|hv
          · exact hsort.1 v hv
          · exact hhigh (e,c) (by simp) v hv)
      have hd := hzero (e%g) (by omega)
      have hpow : (2:Int)^(e/g+1) ∣ (2:Int)^K := by
        apply pow_dvd_of_le
        have hh : e/g < K := hk (e,c) (by simp)
        omega
      exact hnd (Int.dvd_trans hpow hd)
    have htail := ih hsort.2
      (fun z hz => hunit z (List.mem_cons_of_mem _ hz))
      (fun z hz => hhigh z (List.mem_cons_of_mem _ hz))
      (fun z hz => hk z (List.mem_cons_of_mem _ hz))
      (by
        intro r hr
        have hd := hzero r hr
        rcases t with ⟨e,c⟩
        change e%g = 0 at ht
        have hne : e%g ≠ r := by omega
        simpa [project,hne] using hd)
    intro z hz
    rcases List.mem_cons.mp hz with he|hm
    · simpa [he] using ht
    · exact htail z hm

-- Length of a strictly increasing list in a half-open interval.
theorem interval_count (l : List Nat) (a b : Nat) (hab : a≤b)
    (hs : l.Pairwise (· < ·))
    (hb : ∀ t ∈ l, a≤t ∧ t<b) :
    l.length+a≤b := by
  induction l generalizing a with
  | nil => simpa
  | cons t ts ih =>
    have hsort := List.pairwise_cons.mp hs
    have ht := hb t (by simp)
    have htail := ih (t+1) (by omega) hsort.2 (by
      intro z hz
      have htz := hsort.1 z hz
      have hh := hb z (List.mem_cons_of_mem _ hz)
      omega)
    simp only [List.length_cons]
    omega

-- Distinct positive g-multiples bounded by B occupy at most B/g slots.
theorem multiple_count (g B : Nat) (l : List Nat) (hg : 0<g)
    (hs : l.Pairwise (· < ·))
    (hm : ∀ t ∈ l, 0<t ∧ t≤B ∧ t%g=0) :
    l.length*g≤B := by
  let qs := l.map (fun t => t/g)
  have hsort : qs.Pairwise (· < ·) := by
    dsimp [qs]
    apply List.pairwise_map.mpr
    induction l with
    | nil => simp
    | cons t ts ih =>
      have hpair := List.pairwise_cons.mp hs
      have ht := hm t (by simp)
      apply List.Pairwise.cons
      · intro z hz
        have hz' := hm z (List.mem_cons_of_mem _ hz)
        exact quotient_lt_of_same_residue g t z hg (hpair.1 z hz) (by omega)
      · exact ih hpair.2 (fun z hz => hm z (List.mem_cons_of_mem _ hz))
  have hq : ∀ z ∈ qs, 1≤z ∧ z<B/g+1 := by
    intro z hz
    rcases List.mem_map.mp hz with ⟨t,ht,he⟩
    have h := hm t ht
    have heq := Nat.div_add_mod t g
    have hp : 0<t/g := by
      by_cases hn : t/g=0
      · simp [hn, h.2.2] at heq
        omega
      · omega
    have hb := Nat.div_le_div_right (c:=g) h.2.1
    omega
  have hlen := interval_count qs 1 (B/g+1) (Nat.succ_le_succ (Nat.zero_le _)) hsort hq
  have hl : l.length≤B/g := by simpa [qs] using (show qs.length≤B/g by omega)
  exact Nat.le_trans (Nat.mul_le_mul_right g hl) (Nat.div_mul_le_self B g)

-- The heavy-source low polynomial can delete at most the single
-- exponent matching its positive source term. No other gap is exempt.
theorem one_exception_count (g B delta : Nat) (l : List Nat) (hg : 0<g)
    (hs : l.Pairwise (· < ·))
    (hm : ∀ t ∈ l, 0<t ∧ t≤B)
    (ha : ∀ t ∈ l, t%g=0 ∨ t=delta) :
    (l.length-1)*g≤B := by
  have hn : l.Nodup := hs.imp (fun h => Nat.ne_of_lt h)
  let l' := l.erase delta
  have hbound := multiple_count g B l' hg (hs.erase delta) (by
    intro t ht
    have hh := hn.mem_erase_iff.mp ht
    have hb := hm t hh.2
    exact ⟨hb.1,hb.2,(ha t hh.2).resolve_right hh.1⟩)
  have hlen : l.length-1≤l'.length := by
    dsimp [l']
    rw [List.length_erase]
    split <;> omega
  exact Nat.le_trans (Nat.mul_le_mul_right g hlen) hbound

-- Lower bound for a sum of P positive cut masses, all above B.
theorem sum_cut_bound (l : List Nat) (B : Nat)
    (h : ∀ t ∈ l, B<t) :
    l.length*(B+1)≤l.sum := by
  induction l with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs := ih (fun z hz => h z (List.mem_cons_of_mem _ hz))
    simp only [List.length_cons,List.sum_cons,Nat.add_mul]
    omega

-- The equal-source tie has S=a2+b. This is the only new exponent
-- truncation beyond the previous short-fork extension.
theorem equal_source_high (a a2 b c S A1 Amax aL aj Ak : Nat)
    (ha : a<a2) (ha2 : a2≤aj) (haj : aj≤aL)
    (hA : aL<A1) (hAk : A1≤Ak) (hmax : Ak≤Amax)
    (hc : Amax<c) (hS : S=a2+b) (hSum : A1+Amax≤S) :
    let M:=c+a+b
    let B:=aL-a2
    B<a+b ∧ B<M-b ∧ B<M-a ∧ B<M+a ∧
    B<M-aj ∧ B<aj+b ∧ B<M+aj ∧ B<M+aj-Ak ∧ B<2*M ∧ B<Ak := by
  dsimp; omega

-- Heavy/equal-source alignment implies M>(P+1)(L-2)g.
-- This statement takes the two strict mass inequalities directly.
theorem total_mass_bound (P N g B S rest M : Nat)
    (hP : 0<P) (hN : N*g≤B) (hS : P*(B+1)≤S)
    (hrest : B<rest) (hM : M=S+rest) :
    (P+1)*N*g<M := by
  have h1 := Nat.mul_le_mul_left P hN
  have h2 : P*B≤S := by
    rw [Nat.mul_add] at hS
    omega
  have h3 : P*(N*g)≤S := Nat.le_trans h1 h2
  rw [Nat.mul_assoc (P+1) N g, Nat.add_mul, Nat.one_mul]
  omega

-- If f is the critical binary extension degree, f>(P+1)N with
-- N=L-2>=1 and P>=2. The internal-vertex count I=N+P+3
-- is then <=f+2, and the rank-two cyclotomic threshold I<=4f
-- applies; f>=4 excludes the binary Zsigmondy exception f=3.
theorem cyclotomic_contradiction (P N f I : Nat)
    (hP : 2≤P) (hN : 1≤N) (hf : (P+1)*N<f)
    (hI : I=N+P+3) : 4≤f ∧ I≤f+2 ∧ I≤4*f := by
  have hmul : P≤P*N := by
    have := Nat.mul_le_mul_left P hN
    simpa using this
  rw [Nat.add_mul] at hf
  omega

theorem critical_degree (P N f g M : Nat)
    (hg : 0<g) (hM : M=f*g) (h : (P+1)*N*g<M) :
    (P+1)*N<f := by
  rw [hM] at h
  apply Nat.lt_of_not_ge
  intro hn
  have := Nat.mul_le_mul_right g hn
  omega

#print axioms pow_dvd_of_le
#print axioms quotient_lt_of_same_residue
#print axioms project_dvd
#print axioms unit_pow_not_dvd
#print axioms unique_residue_lead
#print axioms alignment_of_projection
#print axioms interval_count
#print axioms multiple_count
#print axioms one_exception_count
#print axioms sum_cut_bound
#print axioms equal_source_high
#print axioms total_mass_bound
#print axioms cyclotomic_contradiction
#print axioms critical_degree
end ForestShortForkBinary74
