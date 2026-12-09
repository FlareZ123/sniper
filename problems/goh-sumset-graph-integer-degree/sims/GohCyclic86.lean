import Std
namespace GohCyclic86
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Profile := Nat × Nat × Nat × Nat

def profiles (N : Nat) : List Profile :=
  (List.range (N+1)).flatMap fun m =>
    (List.range (N+1-m)).flatMap fun n =>
      (List.range n).flatMap fun d =>
        ((List.range' (m+n) (m*d-(m+n))).filter fun s => decide (s+d≤N)).map
          fun s => (m,n,s,d)

theorem profile_complete (N m n s d : Nat) (_hm : 0 < m) (_hn : 0 < n)
    (ha : m+n ≤ s) (ht : s+d ≤ N) (hd : d<n) (hbad : s<m*d) :
    (m,n,s,d) ∈ profiles N := by
  simp [profiles, List.mem_range']
  exact ⟨m, by omega, n, by omega, d, hd, s, ⟨⟨s-(m+n), by omega, by omega⟩, ht⟩, rfl,rfl,rfl,rfl⟩

-- Only the scalar filters are computed. No finite search over groups.
theorem profiles8 : profiles 8 = [] := by decide
theorem profiles9 : profiles 9 = [(4,3,7,2)] := by decide
theorem profiles10 : profiles 10 = [(3,4,7,3),(4,3,7,2),(5,3,8,2)] := by decide

def aperiodic (p : Profile) : Bool := decide (2*p.1+p.2.1-1 ≤ p.2.2.1)
theorem profiles14_aperiodic : (profiles 14).filter aperiodic =
    [(2,6,9,5),(3,5,10,4),(4,4,11,3)] := by decide

def smallA (a : Nat) : List Profile :=
  (List.range (a+1)).flatMap fun m =>
    let n := a-m
    (List.range n).flatMap fun d =>
      (List.range' a (m*d-a)).map fun s => (m,n,s,d)

theorem smallA_complete (a m n s d : Nat) (he : m+n=a) (ha : a≤s)
    (hd : d<n) (hbad : s<m*d) : (m,n,s,d) ∈ smallA a := by
  simp [smallA,List.mem_range']
  exact ⟨m, by omega, d, by omega, s, ⟨s-a,by omega,by omega⟩,rfl,by omega,rfl,rfl⟩

theorem profiles7 : smallA 7 = [(2,5,7,4),(3,4,7,3),(3,4,8,3),(4,3,7,2)] := by decide
theorem profiles8_aperiodic : (smallA 8).filter aperiodic =
    [(2,6,9,5),(3,5,10,4),(3,5,11,4),(4,4,11,3)] := by decide

def quotientProfiles : List Profile :=
  ((List.range 7).flatMap fun b =>
    (List.range 7).flatMap fun c =>
      (List.range 7).flatMap fun u =>
        (List.range 13).map fun d => (b,c,u,d)).filter fun (b,c,u,d) =>
    decide (0<b ∧ 0<c ∧ 2*b+c-1≤u ∧ d<2*c ∧ d≤2*(7-u) ∧ u<b*d)

theorem quotient7_profiles : quotientProfiles = [(1,3,4,5),(2,2,5,3)] := by decide

theorem quotient7_complete (b c u d : Nat) (hb : 0<b) (hc : 0<c) (hu : u<7)
    (hs : 2*b+c-1≤u) (hd : d<2*c) (ht : d≤2*(7-u)) (hbad : u<b*d) :
    (b,c,u,d) ∈ quotientProfiles := by
  simp [quotientProfiles]
  exact ⟨⟨b,by omega,c,by omega,u,hu,d,by omega,rfl,rfl,rfl,rfl⟩,hb,hc,by omega,hd,ht,hbad⟩

-- Parametric literal residue model: x is any nonnegative representative.
def sumMod (N x y : Nat) : Nat := (x+y)%N

theorem quotient_add (q h x y : Nat) : (sumMod (q*h) x y)%q =
    ((x%q)+(y%q))%q := by
  simp only [sumMod, Nat.mod_mod_of_dvd _ (Nat.dvd_mul_right q h)]
  exact Nat.add_mod x y q

-- Quotient-level sum avoidance; each full coset has h elements, not assumed here.
theorem avoid_quotient (q h x y : Nat) (T : Nat → Prop)
    (hxy : ¬ T (((x%q)+(y%q))%q)) : ¬ T ((sumMod (q*h) x y)%q) := by
  rwa [quotient_add]

def block (q h r : Nat) : List Nat := (List.range h).map fun k => r+q*k

theorem block_mem (q h r x : Nat) (hq : 0<q) (hr : r<q) :
    x ∈ block q h r ↔ x<q*h ∧ x%q=r := by
  simp [block]
  constructor
  · rintro ⟨k,hk,rfl⟩
    have he : q*k+q≤q*h := by
      rw [← Nat.mul_succ]
      exact Nat.mul_le_mul_left q (by omega)
    constructor
    · omega
    · rw [Nat.add_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hr]
  · rintro ⟨hx,hm⟩
    refine ⟨x/q, ?_, ?_⟩
    · exact (Nat.div_lt_iff_lt_mul hq).2 (by simpa [Nat.mul_comm] using hx)
    · rw [← hm]
      exact Nat.mod_add_div x q

theorem block_length (q h r : Nat) : (block q h r).length=h := by simp [block]

theorem block_nodup (q h r : Nat) (hq : 0<q) : (block q h r).Nodup := by
  unfold block
  change List.Pairwise (fun a b : Nat => a ≠ b) _
  rw [List.pairwise_map]
  apply List.Pairwise.imp (R := fun a b : Nat => a ≠ b)
  · intro a b hne hab
    apply hne
    exact Nat.eq_of_mul_eq_mul_left hq (by omega)
  · exact List.nodup_range

-- Quotient patterns for the three infinite coset constructions and the q=6 exception.
-- The forbidden classes are {0} union the listed C classes.
def avoidPattern (q : Nat) (R : List Nat) : Prop :=
  ∀ x ∈ R, ∀ y ∈ R, (x+y)%q ∉ (0::R)

theorem pattern_single (q : Nat) (hq : 3≤q) : avoidPattern q [1] := by
  intro x hx y hy
  simp at hx hy
  subst x; subst y
  simp [Nat.mod_eq_of_lt (by omega : 1+1<q)]

theorem pattern_two (q : Nat) (hq : 7≤q) : avoidPattern q [1,3] := by
  intro x hx y hy
  simp at hx hy
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;>
    simp [Nat.mod_eq_of_lt (by omega : 2<q), Nat.mod_eq_of_lt (by omega : 4<q), Nat.mod_eq_of_lt (by omega : 6<q)]

theorem pattern_three (q : Nat) (hq : 11≤q) : avoidPattern q [1,3,5] := by
  intro x hx y hy
  simp at hx hy
  rcases hx with rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl <;>
    simp [Nat.mod_eq_of_lt (by omega : 2<q), Nat.mod_eq_of_lt (by omega : 4<q), Nat.mod_eq_of_lt (by omega : 6<q), Nat.mod_eq_of_lt (by omega : 8<q), Nat.mod_eq_of_lt (by omega : 10<q)]

theorem pattern_six : avoidPattern 6 [1,4] := by
  intro x hx y hy
  simp at hx hy
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;> decide

-- Literal finite-set lists. S enumerates actual modular sums, not quotient guesses.
def rawSum (N : Nat) (B C : List Nat) : List Nat :=
  (B++C).flatMap fun a => B.map fun b => sumMod N a b

def literalS (N : Nat) (B C : List Nat) : List Nat :=
  (List.range N).filter fun z => decide (z ∈ rawSum N B C)

def neighbors (N : Nat) (B C : List Nat) (x : Nat) : List Nat :=
  C.filter fun y => decide (x≠y ∧ sumMod N x y ∉ literalS N B C)

def blocks (q h : Nat) (R : List Nat) : List Nat := R.flatMap (block q h)

theorem blocks_mem (q h x : Nat) (R : List Nat) (hq : 0<q)
    (hr : ∀ r ∈ R, r<q) : x ∈ blocks q h R ↔ x<q*h ∧ x%q ∈ R := by
  simp only [blocks,List.mem_flatMap]
  constructor
  · rintro ⟨r,hm,hx⟩
    rw [block_mem q h r x hq (hr r hm)] at hx
    exact ⟨hx.1,hx.2 ▸ hm⟩
  · rintro ⟨hx,hm⟩
    exact ⟨x%q,hm,(block_mem q h _ _ hq (hr _ hm)).2 ⟨hx,rfl⟩⟩

theorem blocks_length (q h : Nat) (R : List Nat) : (blocks q h R).length=h*R.length := by
  induction R with
  | nil => simp [blocks]
  | cons r R ih =>
    change (block q h r ++ blocks q h R).length = h*(R.length+1)
    rw [List.length_append,block_length,ih,Nat.mul_succ,Nat.add_comm]

theorem blocks_nodup (q h : Nat) (R : List Nat) (hq : 0<q)
    (hr : ∀ r ∈ R, r<q) (hd : R.Nodup) : (blocks q h R).Nodup := by
  change List.Pairwise (fun a b : Nat => a ≠ b) _
  rw [blocks,List.pairwise_flatMap]
  constructor
  · intro r _
    exact block_nodup q h r hq
  · apply List.Pairwise.imp_of_mem (R := fun a b : Nat => a ≠ b) (p := hd)
    intro a b ha hb hab x hx y hy he
    subst y
    have ex := ((block_mem q h a x hq (hr a ha)).1 hx).2
    have ey := ((block_mem q h b x hq (hr b hb)).1 hy).2
    exact hab (ex.symm.trans ey)

-- A literal complete-graph counterexample, including its finite-set semantics.
def Counterexample (N : Nat) (B C : List Nat) : Prop :=
  B.Nodup ∧ C.Nodup ∧ B≠[] ∧ C≠[] ∧
  (∀ b ∈ B, b<N ∧ b∉C) ∧ (∀ c ∈ C, c<N) ∧
  (∀ c ∈ C, (literalS N B C).length < B.length*(neighbors N B C c).length)

theorem coset_counterexample (q h : Nat) (B R : List Nat) (hq : 0<q) (hh : 0<h)
    (hB : B.Nodup) (hBn : B≠[]) (hR : R.Nodup) (hRn : R≠[])
    (hB0 : ∀ b ∈ B, b<q*h ∧ b%q=0) (hR0 : ∀ r ∈ R, 0<r ∧ r<q)
    (hav : avoidPattern q R)
    (hbad : h*(R.length+1) < B.length*(h*R.length-1)) :
    Counterexample (q*h) B (blocks q h R) := by
  let C := blocks q h R
  have hr : ∀ r ∈ R, r<q := fun r hm => (hR0 r hm).2
  have hc : ∀ c ∈ C, c<q*h ∧ c%q ∈ R := fun c hm => (blocks_mem q h c R hq hr).1 hm
  have hC : C.Nodup := blocks_nodup q h R hq hr hR
  have hCl : C.length=h*R.length := blocks_length q h R
  have hCn : C≠[] := by
    apply List.length_pos_iff.mp
    rw [hCl]
    exact Nat.mul_pos hh (List.length_pos_iff.mpr hRn)
  have hU : ∀ r ∈ (0::R), r<q := by
    intro r hm
    rcases List.mem_cons.mp hm with he|hm
    · simpa [he] using hq
    · exact hr r hm
  have hS : ∀ z ∈ literalS (q*h) B C, z%q ∈ (0::R) := by
    intro z hz
    simp only [literalS,List.mem_filter,decide_eq_true_eq,rawSum,List.mem_flatMap,List.mem_map] at hz
    obtain ⟨_,a,ha,b,hb,he⟩ := hz
    rw [← he,quotient_add,(hB0 b hb).2,Nat.add_zero,Nat.mod_mod]
    rcases List.mem_append.mp ha with ha|ha
    · rw [(hB0 a ha).2]
      simp
    · exact List.mem_cons_of_mem _ (hc a ha).2
  have hSsub : literalS (q*h) B C ⊆ blocks q h (0::R) := by
    intro z hz
    apply (blocks_mem q h z (0::R) hq hU).2
    exact ⟨List.mem_range.mp (List.mem_filter.mp hz).1,hS z hz⟩
  have hSn : (literalS (q*h) B C).Nodup := List.filter_sublist.nodup List.nodup_range
  have hSb := hSn.length_le_of_subset hSsub
  rw [blocks_length] at hSb
  have hclique : ∀ x ∈ C, ∀ y ∈ C, sumMod (q*h) x y ∉ literalS (q*h) B C := by
    intro x hx y hy hm
    apply hav _ (hc x hx).2 _ (hc y hy).2
    simpa only [quotient_add] using hS _ hm
  refine ⟨hB,hC,hBn,hCn,?_,fun c hm => (hc c hm).1,?_⟩
  · intro b hb
    refine ⟨(hB0 b hb).1,?_⟩
    intro hm
    exact (Nat.ne_of_gt (hR0 _ (hc b hm).2).1) (hB0 b hb).2
  · intro c hm
    have he : neighbors (q*h) B C c = C.erase c := by
      rw [hC.erase_eq_filter]
      apply List.filter_congr
      intro y hy
      by_cases h : c=y
      · subst y; simp
      · simp [h,Ne.symm h,hclique c hm y hy]
    rw [he,List.length_erase_of_mem hm,hCl]
    exact Nat.lt_of_le_of_lt hSb hbad

theorem initial_coset_counterexample (q h m : Nat) (R : List Nat)
    (hq : 0<q) (hm : 0<m) (hmh : m≤h)
    (hR : R.Nodup) (hRn : R≠[]) (hR0 : ∀ r ∈ R, 0<r ∧ r<q)
    (hav : avoidPattern q R)
    (hbad : h*(R.length+1) < m*(h*R.length-1)) :
    Counterexample (q*h) (block q m 0) (blocks q h R) := by
  have hh : 0<h := by omega
  apply coset_counterexample q h (block q m 0) R hq hh (block_nodup q m 0 hq)
  · apply List.length_pos_iff.mp
    simpa [block_length] using hm
  · exact hR
  · exact hRn
  · intro b hb
    have hb' := (block_mem q m 0 b hq hq).1 hb
    exact ⟨Nat.lt_of_lt_of_le hb'.1 (Nat.mul_le_mul_left q hmh),hb'.2⟩
  · exact hR0
  · exact hav
  · simpa [block_length] using hbad

theorem witness7 (q : Nat) (hq : 3≤q) :
    Counterexample (q*4) (block q 3 0) (blocks q 4 [1]) := by
  apply initial_coset_counterexample <;> try decide
  · omega
  · intro r hr
    simp at hr
    subst r
    omega
  · exact pattern_single q hq

theorem witness8_5 (q : Nat) (hq : 3≤q) :
    Counterexample (q*5) (block q 3 0) (blocks q 5 [1]) := by
  apply initial_coset_counterexample <;> try decide
  · omega
  · intro r hr
    simp at hr
    subst r
    omega
  · exact pattern_single q hq

theorem witness8_3 (q : Nat) (hq : 7≤q) :
    Counterexample (q*3) (block q 2 0) (blocks q 3 [1,3]) := by
  apply initial_coset_counterexample <;> try decide
  · omega
  · intro r hr
    simp at hr
    rcases hr with rfl|rfl <;> omega
  · exact pattern_two q hq

theorem witness18 : Counterexample (6*3) (block 6 2 0) (blocks 6 3 [1,4]) := by
  apply initial_coset_counterexample <;> try decide
  · intro r hr
    simp at hr
    rcases hr with rfl|rfl <;> decide

theorem witness8_2 (q : Nat) (hq : 11≤q) :
    Counterexample (q*2) (block q 2 0) (blocks q 2 [1,3,5]) := by
  apply initial_coset_counterexample <;> try decide
  · omega
  · intro r hr
    simp at hr
    rcases hr with rfl|rfl|rfl <;> omega
  · exact pattern_three q hq

theorem witness9 (N : Nat) (hN : 22≤N) : Counterexample N [0,1,2,3] [7,8,9,10,11] := by
  let B : List Nat := [0,1,2,3]
  let C : List Nat := [7,8,9,10,11]
  have hS : ∀ z ∈ literalS N B C, z<15 := by
    intro z hz
    simp only [literalS,List.mem_filter,decide_eq_true_eq,rawSum,List.mem_flatMap,List.mem_map] at hz
    obtain ⟨_,a,ha,b,hb,he⟩ := hz
    have ha' : a≤11 := by simp [B,C] at ha; omega
    have hb' : b≤3 := by simp [B] at hb; omega
    rw [← he,sumMod,Nat.mod_eq_of_lt (by omega : a+b<N)]
    omega
  have hSn : (literalS N B C).Nodup := List.filter_sublist.nodup List.nodup_range
  have hSb : (literalS N B C).length≤15 := by
    have hsub : literalS N B C ⊆ List.range 15 := fun z hz => List.mem_range.mpr (hS z hz)
    simpa using hSn.length_le_of_subset hsub
  have hC : C.Nodup := by decide
  have hclique : ∀ x ∈ C, ∀ y ∈ C, x≠y → sumMod N x y ∉ literalS N B C := by
    intro x hx y hy hne hs
    have hx' : 7≤x ∧ x≤11 := by simp [C] at hx; omega
    have hy' : 7≤y ∧ y≤11 := by simp [C] at hy; omega
    have hz := hS _ hs
    rw [sumMod,Nat.mod_eq_of_lt (by omega : x+y<N)] at hz
    omega
  refine ⟨by decide,hC,by decide,by decide,?_,?_,?_⟩
  · intro b hb
    simp at hb
    rcases hb with rfl|rfl|rfl|rfl <;> simp <;> omega
  · intro c hc
    simp at hc
    omega
  · intro c hm
    have he : neighbors N B C c = C.erase c := by
      rw [hC.erase_eq_filter]
      apply List.filter_congr
      intro y hy
      by_cases h : c=y
      · subst y; simp
      · simp [h,Ne.symm h,hclique c hm y hy h]
    change (literalS N B C).length < B.length*(neighbors N B C c).length
    rw [he,List.length_erase_of_mem hm]
    change (literalS N B C).length < 16
    omega

#print axioms profile_complete
#print axioms profiles8
#print axioms profiles9
#print axioms profiles10
#print axioms profiles14_aperiodic
#print axioms smallA_complete
#print axioms profiles7
#print axioms profiles8_aperiodic
#print axioms quotient7_profiles
#print axioms quotient7_complete
#print axioms quotient_add
#print axioms avoid_quotient
#print axioms block_mem
#print axioms block_length
#print axioms block_nodup
#print axioms pattern_single
#print axioms pattern_two
#print axioms pattern_three
#print axioms pattern_six
#print axioms blocks_mem
#print axioms blocks_length
#print axioms blocks_nodup
#print axioms coset_counterexample
#print axioms initial_coset_counterexample
#print axioms witness7
#print axioms witness8_5
#print axioms witness8_3
#print axioms witness18
#print axioms witness8_2
#print axioms witness9
end GohCyclic86
