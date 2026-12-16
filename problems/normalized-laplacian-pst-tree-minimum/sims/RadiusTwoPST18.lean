import Std
open Lean.Grind Std
namespace RadiusTwoPST18
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A reduced odd-over-odd fraction is encoded by a=(v-u)/2, b=(v+u)/2.
structure Frac where
  a : Nat
  b : Nat
  deriving Repr, DecidableEq, BEq

def Frac.u (f : Frac) : Nat := f.b-f.a
def Frac.v (f : Frac) : Nat := f.b+f.a
def Frac.gap (f : Frac) : Nat := 4*f.a*f.b
def Frac.valid (f : Frac) : Bool :=
  decide (0 < f.a ∧ f.a < f.b ∧ (f.a+f.b)%2=1 ∧ Nat.gcd f.a f.b=1)
def Frac.lt (f g : Frac) : Bool := decide (f.u*g.v < g.u*f.v)
def Frac.high (f : Frac) : Bool := decide (f.v*f.v < 2*f.u*f.u)

def fracs (M : Nat) : List Frac :=
  (List.range' 1 (min 96 (M/4))).flatMap fun a =>
    ((List.range' (a+1) (M/(4*a)-a)).map fun b => Frac.mk a b).filter Frac.valid

def gapProd (fs : List Frac) : Nat := (fs.map Frac.gap).prod
def uProd (fs : List Frac) : Nat := (fs.map fun f => f.u*f.u).prod
def vProd (fs : List Frac) : Nat := (fs.map fun f => f.v*f.v).prod

-- Enumerate ordered spectra with remaining product budget, gap cap and
-- number of possible low roots still allowed. All factors are at least 8.
def spectra : Nat → Nat → Nat → Nat → Option Frac → List (List Frac)
  | 0, _, _, _, _ => [[]]
  | n+1, B, cap, low, prev =>
    (fracs (min cap (B/(8^n)))).flatMap fun f =>
      if (prev.map (fun p => p.lt f)).getD true && (low>0 || f.high) then
        (spectra n (B/f.gap) cap (low-1) (some f)).map (fun fs => f::fs)
      else []

def divs (B : Nat) : List Nat :=
  (List.range' 1 B).filter (fun a => B%a==0)

-- All possible pole degrees, with strict interlacing between consecutive
-- prescribed positive support roots. The last degree is forced by B.
def centerDegrees : List Frac → Nat → Nat → List (List Nat)
  | [], _, _ => []
  | [f], B, K =>
    let L := B+1
    if f.v*f.v < L*f.gap && K%L==0 then [[L]] else []
  | f::g::fs, B, K =>
    let lo := max 2 (f.v*f.v/f.gap+1)
    let hi := (g.v*g.v-1)/g.gap
    (List.range' lo (hi+1-lo)).flatMap fun L =>
      if B%(L-1)==0 && K%L==0 then
        (centerDegrees (g::fs) (B/(L-1)) (K/L)).map (fun ls => L::ls)
      else []

def residueNum (fs : List Frac) (l L : Nat) : Int :=
  2*(l:Int)*((fs.map fun f => (L:Int)*f.gap-(f.v:Int)*f.v).prod)
def diffProd (ls : List Nat) (L : Nat) : Int :=
  ((ls.filter (· != L)).map fun (J : Nat) => (L:Int)-(J:Int)).prod

def centerResidue (fs : List Frac) (l : Nat) (ls : List Nat) (L : Nat) : Bool :=
  let den : Int := (L:Int)*(L-1)*diffProd ls L
  let num := residueNum fs l L
  den != 0 && num%den==0 && decide (0 < num/den)

def centerOK (fs : List Frac) (l : Nat) (ls : List Nat) : Bool :=
  let K := 2*l*vProd fs
  let d := K/ls.prod
  decide (fs.length+2 ≤ d) && ls.all (centerResidue fs l ls)

def centerWitnesses (M : Nat) (fs : List Frac) : List (Nat × List Nat) :=
  (List.range' 1 (M/(4*gapProd fs))).flatMap fun h =>
    let l := 2*h
    let B := l*uProd fs
    let K := 2*l*vProd fs
    ((centerDegrees fs B K).filter (centerOK fs l)).map (fun ls => (l,ls))

-- For off-centre transfer at c of eccentricity three and diameter four,
-- c has degree 3, and its sole remaining branch consists of a root with
-- direct leaves and stars. Evaluating at X=2/3 gives this signed product.
def offH (fs : List Frac) (l : Nat) : Int :=
  (l:Int)*((fs.map fun f => 2*(f.v:Int)*f.v-3*(f.u:Int)*f.u).prod)

def offDegrees (t : Nat) (H : Int) : List (List Nat) :=
  if t==1 then
    let L : Int := 3-H
    if 2 ≤ L && L != 3 then [[L.toNat]] else []
  else if t==2 then
    if H<0 then [[2,(3-H).toNat]]
    else if H>0 then
      -- Search a= L1-3 < b= L2-3, a*b=H. Avoid opaque Nat.sqrt.
      ((List.range' 1 H.toNat).filter (fun a => H.toNat%a==0 && decide (a < H.toNat/a))).map
        (fun a => [3+a,3+H.toNat/a])
    else []
  else []

def offResidue (fs : List Frac) (l : Nat) (ls : List Nat) (L : Nat) : Bool :=
  let den : Int := (L:Int)*(L-3)*(L-1)*diffProd ls L
  let num := residueNum fs l L
  den != 0 && num%den==0 && decide (0 < num/den)

def offOK (fs : List Frac) (l : Nat) (ls : List Nat) : Bool :=
  let K := 2*l*vProd fs
  let B := l*uProd fs
  let T := 3*ls.prod
  let A := (ls.map (·-1)).prod
  K%T==0 && B%A==0 && decide (B/A+ls.length < K/T) && ls.all (offResidue fs l ls)

def offWitnesses (M : Nat) (fs : List Frac) : List (Nat × List Nat) :=
  (List.range' 1 (M/(2*gapProd fs))).flatMap fun l =>
    let H := offH fs l
    if H%3==0 then
      ((offDegrees (fs.length-1) (H/3)).filter (offOK fs l)).map (fun ls => (l,ls))
    else []

-- Exact results at the two asserted thresholds (encoded by half-difference,
-- half-sum). The off-centre witness fractions 17/21,9/11 are (2,19),(1,10).
def offTarget : List Frac := [⟨2,19⟩,⟨1,10⟩]
def centerTarget : List Frac := [⟨14,15⟩,⟨2,43⟩]

def checkOff (M s cap : Nat) : Bool :=
  (spectra s (M/2) cap 2 none).all fun fs =>
    if fs==offTarget then offWitnesses M fs==[(3,[18])]
    else (offWitnesses M fs).isEmpty

def checkCenter (M s cap : Nat) (target : Bool) : Bool :=
  (spectra s (M/4) cap 1 none).all fun fs =>
    if target && fs==centerTarget then centerWitnesses M fs==[(2,[3,1682])]
    else (centerWitnesses M fs).isEmpty

-- Kernel-checked arithmetic interface for the enumeration.
theorem range_mem (lo hi x : Nat) (hlo : lo ≤ x) (hhi : x ≤ hi) :
    x ∈ List.range' lo (hi+1-lo) := by
  rw [List.mem_range']
  exact ⟨x-lo, by omega, by omega⟩

theorem frac_gap_ge_eight (f : Frac) (hf : f.valid = true) : 8 ≤ f.gap := by
  have h : 0 < f.a ∧ f.a < f.b ∧ (f.a+f.b)%2=1 ∧ Nat.gcd f.a f.b=1 := of_decide_eq_true hf
  have ha : 1 ≤ f.a := by omega
  have hb : 2 ≤ f.b := by omega
  have hmul := Nat.mul_le_mul ha hb
  unfold Frac.gap
  simpa [Nat.mul_assoc] using (Nat.mul_le_mul_left 4 hmul)

theorem frac_mem (f : Frac) (M : Nat) (hM : M ≤ 36120)
    (hf : f.valid = true) (hg : f.gap ≤ M) : f ∈ fracs M := by
  have h : 0 < f.a ∧ f.a < f.b ∧ (f.a+f.b)%2=1 ∧ Nat.gcd f.a f.b=1 := of_decide_eq_true hf
  have ha : 1 ≤ f.a := by omega
  have hb : 1 ≤ f.b := by omega
  have ha96 : f.a ≤ 96 := by
    by_cases hn : f.a ≤ 96
    · exact hn
    · have h97 : 97 ≤ f.a := by omega
      have h98 : 98 ≤ f.b := by omega
      have hmul := Nat.mul_le_mul h97 h98
      have hm : 38024 ≤ f.gap := by
        unfold Frac.gap
        simpa [Nat.mul_assoc] using (Nat.mul_le_mul_left 4 hmul)
      omega
  have haM : f.a ≤ M/4 := by
    apply (Nat.le_div_iff_mul_le (by decide : 0<4)).2
    have hm : 4*f.a ≤ f.gap := by
      unfold Frac.gap
      simpa using (Nat.mul_le_mul_left (4*f.a) hb)
    simpa [Nat.mul_comm] using Nat.le_trans hm hg
  have haMin : f.a ≤ min 96 (M/4) := Nat.le_min.mpr ⟨ha96,haM⟩
  have hbM : f.b ≤ M/(4*f.a) := by
    apply (Nat.le_div_iff_mul_le (by omega : 0<4*f.a)).2
    unfold Frac.gap at hg
    rwa [Nat.mul_comm]
  unfold fracs
  apply List.mem_flatMap.mpr
  refine ⟨f.a, ?_, ?_⟩
  · apply List.mem_range'.2
    exact ⟨f.a-1, by omega, by omega⟩
  · apply List.mem_filter.mpr
    refine ⟨?_, hf⟩
    apply List.mem_map.mpr
    refine ⟨f.b, ?_, ?_⟩
    · apply List.mem_range'.2
      exact ⟨f.b-f.a-1, by omega, by omega⟩
    · cases f; rfl

-- Explicit hypotheses for the ordered, high-root-constrained spectra.
def SeqGood (low : Nat) (prev : Option Frac) : List Frac → Prop
  | [] => True
  | f::fs => f.valid=true ∧ (prev.map (fun p => p.lt f)).getD true=true ∧
      (low>0 ∨ f.high=true) ∧ SeqGood (low-1) (some f) fs

theorem gapProd_lower (fs : List Frac) (low : Nat) (prev : Option Frac)
    (h : SeqGood low prev fs) : 8^fs.length ≤ gapProd fs := by
  induction fs generalizing low prev with
  | nil => decide
  | cons f fs ih =>
    simp only [SeqGood] at h
    have h1 := frac_gap_ge_eight f h.1
    have h2 := ih (low-1) (some f) h.2.2.2
    unfold gapProd
    simp only [List.map_cons, List.prod_cons, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm (8^fs.length) 8]
    exact Nat.mul_le_mul h1 h2

-- The mathematical search constraints imply membership in the exact
-- recursive spectral generator. This is general, not a particular witness.
theorem spectra_complete (fs : List Frac) (B cap low : Nat) (prev : Option Frac)
    (hc : cap ≤ 36120) (h : SeqGood low prev fs)
    (hcap : ∀ f ∈ fs, f.gap ≤ cap) (hprod : gapProd fs ≤ B) :
    fs ∈ spectra fs.length B cap low prev := by
  induction fs generalizing B cap low prev with
  | nil => simp [spectra]
  | cons f fs ih =>
    simp only [SeqGood] at h
    have hf8 := frac_gap_ge_eight f h.1
    have hp : f.gap * gapProd fs ≤ B := by
      simpa [gapProd] using hprod
    have htail8 := gapProd_lower fs (low-1) (some f) h.2.2.2
    have hfBound : f.gap ≤ B/(8^fs.length) := by
      apply (Nat.le_div_iff_mul_le (Nat.pow_pos (by decide : 0<8))).2
      exact Nat.le_trans (Nat.mul_le_mul_left f.gap htail8) hp
    have hfCap : f.gap ≤ cap := hcap f (by simp)
    have hfMem : f ∈ fracs (min cap (B/(8^fs.length))) :=
      frac_mem f _ (Nat.le_trans (Nat.min_le_left _ _) hc) h.1 (Nat.le_min.mpr ⟨hfCap,hfBound⟩)
    have htProd : gapProd fs ≤ B/f.gap := by
      apply (Nat.le_div_iff_mul_le (by omega : 0<f.gap)).2
      rwa [Nat.mul_comm]
    have htCap : ∀ g ∈ fs, g.gap ≤ cap := by intro g hg; exact hcap g (by simp [hg])
    have htMem := ih (B/f.gap) cap (low-1) (some f) hc h.2.2.2 htCap htProd
    simp only [List.length_cons, spectra]
    apply List.mem_flatMap.mpr
    refine ⟨f,hfMem,?_⟩
    have hpass : ((prev.map (fun p => p.lt f)).getD true && (low>0 || f.high))=true := by
      rw [h.2.1]
      rcases h.2.2.1 with hlow | hhigh
      · simp [hlow]
      · simp [hhigh]
    simp only [hpass, ite_true]
    exact List.mem_map.mpr ⟨fs, htMem, rfl⟩

-- Necessary recursive divisibility and interlacing equations for pole degrees.
def CenterDegreeGood : List Frac → List Nat → Nat → Nat → Prop
  | [f], [L], B, K => L=B+1 ∧ f.v*f.v < L*f.gap ∧ K%L=0
  | f::g::fs, L::ls, B, K => 2≤L ∧ f.v*f.v < L*f.gap ∧
      L*g.gap < g.v*g.v ∧ B%(L-1)=0 ∧ K%L=0 ∧
      CenterDegreeGood (g::fs) ls (B/(L-1)) (K/L)
  | _, _, _, _ => False

theorem center_degrees_complete (fs : List Frac) (ls : List Nat) (B K : Nat)
    (hg : ∀ f ∈ fs, 0 < f.gap) (h : CenterDegreeGood fs ls B K) :
    ls ∈ centerDegrees fs B K := by
  induction fs generalizing ls B K with
  | nil => simp [CenterDegreeGood] at h
  | cons f fs ih =>
    cases fs with
    | nil =>
      cases ls with
      | nil => simp [CenterDegreeGood] at h
      | cons L ls =>
        cases ls with
        | nil =>
          simp only [CenterDegreeGood] at h
          simp [centerDegrees, ← h.1, h.2.1, h.2.2]
        | cons J ls => simp [CenterDegreeGood] at h
    | cons g fs =>
      cases ls with
      | nil => simp [CenterDegreeGood] at h
      | cons L ls =>
        simp only [CenterDegreeGood] at h
        have hf : 0 < f.gap := hg f (by simp)
        have hg0 : 0 < g.gap := hg g (by simp)
        have hlo : max 2 (f.v*f.v/f.gap+1) ≤ L := by
          apply Nat.max_le.mpr
          exact ⟨h.1, by have := (Nat.div_lt_iff_lt_mul hf).2 h.2.1; omega⟩
        have hhi : L ≤ (g.v*g.v-1)/g.gap := by
          apply (Nat.le_div_iff_mul_le hg0).2
          omega
        have hm := range_mem (max 2 (f.v*f.v/f.gap+1)) ((g.v*g.v-1)/g.gap) L hlo hhi
        have htail : ∀ a ∈ g::fs, 0 < a.gap := by intro a ha; exact hg a (by simp [ha])
        have hi := ih ls (B/(L-1)) (K/L) htail h.2.2.2.2.2
        simp only [centerDegrees]
        apply List.mem_flatMap.mpr
        refine ⟨L,hm,?_⟩
        simp only [h.2.2.2.1, h.2.2.2.2.1, beq_self_eq_true, Bool.true_and, ite_true]
        exact List.mem_map.mpr ⟨ls,hi,rfl⟩

def centerCandidates : List (List Frac × Nat × List Nat) := [
  ([⟨2, 3⟩, ⟨1, 118⟩], 38, [19, 28900]),
  ([⟨2, 3⟩, ⟨4, 31⟩], 6, [2, 4375]),
  ([⟨2, 3⟩, ⟨2, 113⟩], 14, [7, 28750]),
  ([⟨2, 3⟩, ⟨1, 244⟩], 2, [28, 4375]),
  ([⟨3, 4⟩, ⟨1, 6⟩], 96, [2, 2401]),
  ([⟨21, 22⟩, ⟨1, 6⟩], 12, [2, 301]),
  ([⟨25, 26⟩, ⟨1, 6⟩], 2, [2, 51]),
  ([⟨3, 8⟩, ⟨1, 8⟩], 8, [2, 9801]),
  ([⟨5, 6⟩, ⟨1, 8⟩], 2, [2, 99]),
  ([⟨14, 19⟩, ⟨1, 8⟩], 8, [2, 9801]),
  ([⟨16, 17⟩, ⟨1, 8⟩], 2, [2, 99]),
  ([⟨27, 28⟩, ⟨1, 8⟩], 2, [2, 99]),
  ([⟨38, 39⟩, ⟨1, 8⟩], 2, [2, 99]),
  ([⟨3, 4⟩, ⟨1, 12⟩], 6, [3, 364]),
  ([⟨3, 4⟩, ⟨2, 25⟩], 10, [3, 2646]),
  ([⟨3, 4⟩, ⟨2, 67⟩], 4, [6, 3381]),
  ([⟨10, 11⟩, ⟨1, 12⟩], 6, [3, 364]),
  ([⟨13, 14⟩, ⟨1, 12⟩], 2, [2, 243]),
  ([⟨13, 14⟩, ⟨1, 12⟩], 4, [3, 243]),
  ([⟨17, 18⟩, ⟨1, 12⟩], 6, [3, 364]),
  ([⟨8, 9⟩, ⟨1, 14⟩], 2, [3, 170]),
  ([⟨14, 23⟩, ⟨1, 14⟩], 2, [3, 13690]),
  ([⟨25, 26⟩, ⟨1, 14⟩], 2, [3, 170]),
  ([⟨6, 7⟩, ⟨1, 16⟩], 6, [3, 676]),
  ([⟨4, 5⟩, ⟨2, 13⟩], 2, [2, 243]),
  ([⟨13, 14⟩, ⟨2, 13⟩], 2, [2, 243]),
  ([⟨22, 23⟩, ⟨2, 13⟩], 2, [2, 243]),
  ([⟨5, 6⟩, ⟨3, 28⟩], 6, [2, 3751]),
  ([⟨6, 7⟩, ⟨1, 34⟩], 2, [7, 364]),
  ([⟨19, 20⟩, ⟨1, 34⟩], 2, [7, 364]),
  ([⟨18, 19⟩, ⟨1, 44⟩], 2, [3, 1850]),
  ([⟨7, 8⟩, ⟨4, 61⟩], 2, [3, 3250]),
  ([⟨7, 8⟩, ⟨1, 244⟩], 2, [28, 4375]),
  ([⟨14, 15⟩, ⟨1, 56⟩], 2, [12, 551]),
  ([⟨8, 9⟩, ⟨2, 31⟩], 2, [2, 1683]),
  ([⟨8, 9⟩, ⟨2, 31⟩], 6, [4, 1683]),
  ([⟨8, 9⟩, ⟨3, 22⟩], 4, [2, 1445]),
  ([⟨14, 15⟩, ⟨2, 43⟩], 2, [3, 1682]),
  ([⟨11, 12⟩, ⟨1, 134⟩], 2, [20, 1863])
]

-- This is the exact residue filter on the 39 integer degree tuples
-- independently enumerated by radius_two_pst18.py. The list generator above
-- is a separate executable cross-check; its full large reduction is not claimed.
theorem centered_residue_certificate :
    centerCandidates.filter (fun t => centerOK t.1 t.2.1 t.2.2) =
      [(centerTarget,2,[3,1682])] := by decide

theorem off_witness_check : offOK offTarget 3 [18] = true := by decide

theorem centered_witness_poly (X : Int) :
    (1350*X-2)*(3*X-2)*(1682*X-1681)-X*(662*(1682*X-1681)+686*(3*X-2)) =
      4*(X-1)*(841*X-1)*(2025*X-1681) := by grind

theorem off_witness_poly (X : Int) :
    (3*X-2)*((5929*X-4131)*(18*X-17)-1797*X)-X*(18*X-17) =
      6*(X-1)*(441*X-289)*(121*X-81) := by grind

theorem centered_cardinality : 2+662*3+686*1682 = (1155840:Nat) := by decide
theorem off_cardinality : 3+4131+1797*18 = (36480:Nat) := by decide

theorem support_count_bounds :
    1155840 < (4*8*24*32*40*48 : Nat) ∧ 36480 < (2*8*16*24*32 : Nat) := by decide

#print axioms frac_mem
#print axioms spectra_complete
#print axioms center_degrees_complete
#print axioms centered_residue_certificate
#print axioms off_witness_check
#print axioms centered_witness_poly
#print axioms off_witness_poly
#print axioms centered_cardinality
#print axioms off_cardinality
#print axioms support_count_bounds

-- Diagnostic cross-check, not an axiom-bearing theorem.
#eval checkCenter 1155840 2 36120 true
#eval checkCenter 1155840 3 1505 true
#eval checkCenter 1155840 4 62 true
#eval checkOff 36480 2 2280
#eval checkOff 36480 3 142
end RadiusTwoPST18
