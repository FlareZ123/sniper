import Std

namespace RankNineSidon100

abbrev Sample := Int × Bool

def total (xs : List Sample) (f : Sample → Int) : Int := (xs.map f).sum

def chosen (z : Sample) : Int := if z.2 then 1 else 0
def chosenValue (z : Sample) : Int := if z.2 then z.1 else 0
def chosenSquare (z : Sample) : Int := if z.2 then z.1*z.1 else 0

def moment (j : Nat) (z : Sample) : Int := z.1 ^ j

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun a i => a*(n-i)) 1) /
      ((List.range k).foldl (fun a i => a*(i+1)) 1)

def kraw (N j : Nat) (z : Sample) : Int :=
  let w := (((N : Int)-z.1)/2).toNat
  ((List.range (j+1)).map fun i => (-1:Int)^i * Int.ofNat (choose w i) *
    Int.ofNat (choose (N-1-w) (j-i))).sum

def admissible (N : Nat) (z : Sample) : Prop :=
  (N : Int)-36 ≤ z.1 ∧ z.1 ≤ 36-(N : Int) ∧
  (z.1-(N : Int))%2=0 ∧ (z.2=true → z.1≤(N : Int)-18)

structure Cert where
  N : Nat
  den : Int
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  c4 : Int
  sel : Int
  psd : Int
  kr : List (Nat × Int)

def c21 : Cert := ⟨21,192,-15,132,14,-12,1,1920,192,[(20,120)]⟩
def c22 : Cert := ⟨22,135168,-58752,87848,19600,-8468,581,1806336,0,[(16,168),(17,1824),(20,31512),(21,15744)]⟩
def c23 : Cert := ⟨23,384,-531,260,170,-20,1,3456,0,[(20,120),(21,480),(22,1440)]⟩
def c24 : Cert := ⟨24,1792,2200,3120,532,-120,7,22528,0,[(21,520),(22,1720),(23,9640)]⟩

abbrev Term := Int × (Sample → Int)
def terms (c : Cert) : List Term :=
  [(c.c0,moment 0),(c.c1,moment 1),(c.c2,moment 2),(c.c3,moment 3),(c.c4,moment 4),
   (c.sel,chosen),(-c.psd,chosenValue)] ++ c.kr.map (fun p => (-p.2,kraw c.N p.1))
def combo (ts : List Term) (z : Sample) : Int := (ts.map (fun p => p.1*p.2 z)).sum

def samples (N : Nat) : List Sample :=
  ((List.range (37-N)).flatMap fun (i : Nat) =>
    [((N : Int)-36+2*(i : Int),false),((N : Int)-36+2*(i : Int),true)]).filter
    (fun z => !z.2 || decide (z.1≤(N : Int)-18))

theorem sample_complete (N : Nat) (hN : 21≤N ∧ N≤24) (z : Sample) (hz : admissible N z) : z ∈ samples N := by
  rcases z with ⟨v,b⟩
  rcases hz with ⟨hl,hu,hp,hb⟩
  change (N : Int)-36 ≤ v at hl
  change v ≤ 36-(N : Int) at hu
  change (v-(N : Int))%2=0 at hp
  let i : Nat := ((v-(N : Int)+36)/2).toNat
  have hi0 : 0 ≤ (v-(N : Int)+36)/2 := by omega
  have hi1 : (i : Int) = (v-(N : Int)+36)/2 := Int.toNat_of_nonneg hi0
  have hi2a : i + N ≤ 36 := by omega
  have hi2 : i < 37-N := by omega
  have he : v = (N : Int)-36+2*(i : Int) := by omega
  apply List.mem_filter.mpr
  constructor
  · apply List.mem_flatMap.mpr
    refine ⟨i,List.mem_range.mpr hi2,?_⟩
    rw [←he]
    cases b <;> simp
  · cases b with
    | false => rfl
    | true =>
      simp only [Bool.not_true,Bool.false_or,decide_eq_true_eq]
      exact hb rfl

def check (c : Cert) : Bool := (samples c.N).all (fun z => decide (c.den*chosenSquare z ≤ combo (terms c) z))

theorem check21 : check c21 = true := by decide
theorem check22 : check c22 = true := by decide
theorem check23 : check c23 = true := by decide
theorem check24 : check c24 = true := by decide

theorem total_le (xs : List Sample) (f g : Sample → Int)
    (h : ∀ z ∈ xs, f z ≤ g z) : total xs f ≤ total xs g := by
  induction xs with
  | nil => simp [total]
  | cons z zs ih =>
    simp only [total,List.map_cons,List.sum_cons]
    have h1 := h z List.mem_cons_self
    have h2 := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [total] at h2
    omega

theorem total_add (xs : List Sample) (f g : Sample → Int) :
    total xs (fun z => f z+g z) = total xs f + total xs g := by
  induction xs with
  | nil => simp [total]
  | cons z zs ih => simp only [total,List.map_cons,List.sum_cons] at *; omega

theorem total_mul (xs : List Sample) (a : Int) (f : Sample → Int) :
    total xs (fun z => a*f z) = a * total xs f := by
  induction xs with
  | nil => simp [total]
  | cons z zs ih => simp only [total,List.map_cons,List.sum_cons,Int.mul_add] at *; rw [ih]

theorem total_combo (xs : List Sample) (ts : List Term) :
    total xs (combo ts) = (ts.map (fun p => p.1*total xs p.2)).sum := by
  induction ts with
  | nil => induction xs with
    | nil => rfl
    | cons z zs ih => simp [total,combo] at *; exact ih
  | cons t ts ih =>
    have he : combo (t::ts) = fun z => t.1*t.2 z+combo ts z := by funext z; rfl
    rw [he,total_add,total_mul,ih]
    rfl

theorem certificate (c : Cert) (xs : List Sample) (hN : 21≤c.N ∧ c.N≤24)
    (hc : check c = true) (h : ∀ z ∈ xs, admissible c.N z) :
    c.den * total xs chosenSquare ≤ ((terms c).map (fun p => p.1*total xs p.2)).sum := by
  rw [←total_mul,←total_combo]
  apply total_le
  intro z hz
  exact of_decide_eq_true ((List.all_eq_true.mp hc) z (sample_complete c.N hN z (h z hz)))

-- Exact arithmetic input for a size-N Sidon set in F2^9 containing zero.
-- The five moment identities are over all 511 nonzero characters.
structure Hyp (N M : Nat) (xs : List Sample) : Prop where
  adm : ∀ z ∈ xs, admissible N z
  h0 : total xs (moment 0) = 511
  h1 : total xs (moment 1) = 512-(N : Int)
  h2 : total xs (moment 2) = 512*(N : Int)-((N : Int))^2
  h3 : total xs (moment 3) = 512*(3*(N : Int)-2)-((N : Int))^3
  h4 : total xs (moment 4) = 512*((N : Int)+3*(N : Int)*((N : Int)-1))-((N : Int))^4
  selected : 2*total xs chosen = (M : Int)*((M : Int)-1)
  psd : -((N : Int)*(M : Int)) ≤ 2*total xs chosenValue
  krawNonneg : ∀ j : Nat, -Int.ofNat (choose (N-1) j) ≤ total xs (kraw N j)
  gram : ((N : Int))^2*(M : Int)*((M : Int)-10) ≤ 20*total xs chosenSquare

-- Each of the four certificate inequalities is an exact integer consequence
-- of the pointwise table and the moment/PSD/Krawtchouk/Gram hypotheses.
-- The finite range of M is only 21..24, from the published Sidon size bound.
theorem exclude21 (M : Nat) (hM : 21≤M ∧ M≤24) (xs : List Sample) (h : Hyp 21 M xs) : False := by
  have hcert := certificate c21 xs (by decide) check21 h.adm
  have hk := h.krawNonneg 20
  rw [show choose 20 20=1 from by decide] at hk
  have h0 := h.h0; have h1 := h.h1; have h2 := h.h2; have h3 := h.h3; have h4 := h.h4
  have hs := h.selected; have hp := h.psd; have hg := h.gram
  have hm : M=21 ∨ M=22 ∨ M=23 ∨ M=24 := by omega
  rcases hm with he|he|he|he <;> subst M <;>
    simp [c21,terms] at hcert hk h0 h1 h2 h3 h4 hs hp hg <;> omega

theorem exclude22 (M : Nat) (hM : 22≤M ∧ M≤24) (xs : List Sample) (h : Hyp 22 M xs) : False := by
  have hcert := certificate c22 xs (by decide) check22 h.adm
  have hk16 := h.krawNonneg 16; have hk17 := h.krawNonneg 17
  have hk20 := h.krawNonneg 20; have hk21 := h.krawNonneg 21
  rw [show choose 21 16=20349 from by decide] at hk16
  rw [show choose 21 17=5985 from by decide] at hk17
  rw [show choose 21 20=21 from by decide] at hk20
  rw [show choose 21 21=1 from by decide] at hk21
  have h0 := h.h0; have h1 := h.h1; have h2 := h.h2; have h3 := h.h3; have h4 := h.h4
  have hs := h.selected; have hg := h.gram
  have hm : M=22 ∨ M=23 ∨ M=24 := by omega
  rcases hm with he|he|he <;> subst M <;>
    simp [c22,terms] at hcert hk16 hk17 hk20 hk21 h0 h1 h2 h3 h4 hs hg <;> omega

theorem exclude23 (M : Nat) (hM : 23≤M ∧ M≤24) (xs : List Sample) (h : Hyp 23 M xs) : False := by
  have hcert := certificate c23 xs (by decide) check23 h.adm
  have hk20 := h.krawNonneg 20; have hk21 := h.krawNonneg 21; have hk22 := h.krawNonneg 22
  rw [show choose 22 20=231 from by decide] at hk20
  rw [show choose 22 21=22 from by decide] at hk21
  rw [show choose 22 22=1 from by decide] at hk22
  have h0 := h.h0; have h1 := h.h1; have h2 := h.h2; have h3 := h.h3; have h4 := h.h4
  have hs := h.selected; have hg := h.gram
  have hm : M=23 ∨ M=24 := by omega
  rcases hm with he|he <;> subst M <;>
    simp [c23,terms] at hcert hk20 hk21 hk22 h0 h1 h2 h3 h4 hs hg <;> omega

theorem exclude24 (M : Nat) (hM : 24≤M ∧ M≤24) (xs : List Sample) (h : Hyp 24 M xs) : False := by
  have hcert := certificate c24 xs (by decide) check24 h.adm
  have hk21 := h.krawNonneg 21; have hk22 := h.krawNonneg 22; have hk23 := h.krawNonneg 23
  rw [show choose 23 21=253 from by decide] at hk21
  rw [show choose 23 22=23 from by decide] at hk22
  rw [show choose 23 23=1 from by decide] at hk23
  have h0 := h.h0; have h1 := h.h1; have h2 := h.h2; have h3 := h.h3; have h4 := h.h4
  have hs := h.selected; have hg := h.gram
  have hm : M=24 := by omega
  subst M
  simp [c24,terms] at hcert hk21 hk22 hk23 h0 h1 h2 h3 h4 hs hg
  omega

theorem rankNineExclusion (N M : Nat) (hN : 21≤N) (hNM : N≤M) (hM : M≤24)
    (xs : List Sample) (h : Hyp N M xs) : False := by
  have hn : N=21 ∨ N=22 ∨ N=23 ∨ N=24 := by omega
  rcases hn with he|he|he|he <;> subst N
  · exact exclude21 M ⟨hNM,hM⟩ xs h
  · exact exclude22 M ⟨hNM,hM⟩ xs h
  · exact exclude23 M ⟨hNM,hM⟩ xs h
  · exact exclude24 M ⟨hNM,hM⟩ xs h

#print axioms sample_complete
#print axioms check21
#print axioms check22
#print axioms check23
#print axioms check24
#print axioms total_le
#print axioms total_add
#print axioms total_mul
#print axioms total_combo
#print axioms certificate
#print axioms exclude21
#print axioms exclude22
#print axioms exclude23
#print axioms exclude24
#print axioms rankNineExclusion
end RankNineSidon100
