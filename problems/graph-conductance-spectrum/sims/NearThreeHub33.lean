import Std

set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option maxRecDepth 20000

namespace NearThreeHub33

-- All numbers are signed counts, so the defect score can be negative.
def cutVol (z d w q : Int) := z + d + w + 3*q
def cutEdges (z d w b q : Int) := z + d + w - 2*b + q
def denom (m v : Int) := if v <= m then v else 2*m-v
def defect (M d w b : Int) := M - 3*d - 3*w + 9*b

theorem denom_small (m v : Int) (h : v <= m) : denom m v = v := by
  simp [denom, h]

theorem denom_large (m v : Int) (h : ¬ v <= m) : denom m v = 2*m-v := by
  simp [denom, h]

theorem floor_feasible (z M d w : Int)
    (hz : 1 <= z) (hM : 0 <= M) (hZM : M <= z)
    (hd : 0 <= d) (hdM : d <= M) (hw : 0 <= w) (hwM : w <= 2*M) :
    let t := 2*z+M-d-w
    0 <= t/3 ∧ t/3 <= z ∧ 0 <= t%3 ∧ t%3 < 3 := by
  dsimp
  omega

theorem floor_cut_identity (z M d w b : Int) :
    let m := 3*z+M
    let t := 2*z+M-d-w
    let q := t/3
    let r := t%3
    cutVol z d w q = m-r ∧
    9*cutEdges z d w b q - 5*(m-r) = 2*(r-defect M d w b) := by
  simp only [cutVol, cutEdges, defect]
  omega

-- This is the exact threshold test for every feasible clean-tail count.
-- The floor is a feasible cut, and its strict test implies all other cuts.
theorem one_hub_threshold (z M d w b : Int)
    (hz : 1 <= z) (hM : 0 <= M) (hZM : M <= z)
    (hd : 0 <= d) (hdM : d <= M) (hw : 0 <= w) (hwM : w <= 2*M) :
    let m := 3*z+M
    let t := 2*z+M-d-w
    (∀ q : Int, 0 <= q → q <= z →
      9*cutEdges z d w b q > 5*denom m (cutVol z d w q)) ↔
    defect M d w b < t%3 := by
  dsimp
  constructor
  · intro h
    have hq := floor_feasible z M d w hz hM hZM hd hdM hw hwM
    dsimp at hq
    have hf := h ((2*z+M-d-w)/3) hq.1 hq.2.1
    have hm : cutVol z d w ((2*z+M-d-w)/3) <= 3*z+M := by
      unfold cutVol
      omega
    rw [denom_small _ _ hm] at hf
    unfold cutEdges cutVol at hf
    unfold defect
    omega
  · intro h q hq hqz
    unfold defect at h
    by_cases hside : cutVol z d w q <= 3*z+M
    · rw [denom_small _ _ hside]
      unfold cutEdges cutVol at *
      omega
    · rw [denom_large _ _ hside]
      unfold cutEdges cutVol at *
      omega

-- A no-hub cut has all its internal edges in the exceptional set.
theorem no_hub_threshold (z M w e : Int)
    (hz : 1 <= z) (hM : 0 <= M) (hZM : M <= z)
    (hw : 0 < w) (hwM : w <= 2*M) :
    (∀ q : Int, 0 <= q → q <= z →
      9*(w+3*q-2*e) > 5*denom (3*z+M) (w+3*q)) ↔ 9*(w-2*e)>5*w := by
  constructor
  · intro h
    have ht := h 0 (by omega) (by omega)
    simp [denom] at ht
    rw [if_pos (by omega)] at ht
    omega
  · intro h q hq hqz
    unfold denom
    by_cases hside : w+3*q <= 3*z+M
    · rw [if_pos (by omega)]
      omega
    · rw [if_neg (by omega)]
      omega

-- Summing the three whole-exception cuts gives the tail-edge bound.
theorem tail_edge_bound (E k A0 A1 A2 : Int)
    (hE : 0 <= E) (hk : k <= 3)
    (h0 : A0 <= 1) (h1 : A1 <= 1) (h2 : A2 <= 1)
    (hs : A0+A1+A2 = 12*E-3*k) : E <= 1 ∧ (E=1 → k=3) := by
  omega

-- Summing the cuts using degree-1/2 nonincident neighbors bounds the
-- number of exceptional vertices not on a tail edge.
theorem other_defect_bound (E k X Y A0 A1 A2 : Int)
    (hE : 0 <= E) (hX : 0 <= X) (hY : 0 <= Y)
    (hk : k <= 3) (h0 : A0 <= 1) (h1 : A1 <= 1) (h2 : A2 <= 1)
    (hs : A0+A1+A2 = 3*(2*X+2*Y+E-k)) :
    2*(X+Y)+E <= k+1 ∧ X+Y <= 2 ∧ (E=1 → X+Y<=1) := by
  omega

-- Explicit count identities used in the two sums.
theorem whole_defect_sum (E B k b0 b1 b2 d0 d1 d2 : Int)
    (hb : b0+b1+b2=B) (hd : d0+d1+d2=2*k) :
    (4*E-2*B+k+6*b0-3*d0) + (4*E-2*B+k+6*b1-3*d1) +
    (4*E-2*B+k+6*b2-3*d2) = 12*E-3*k := by omega

theorem low_neighbor_sum (E X Y B k a0 a1 a2 t0 t1 t2 d0 d1 d2 : Int)
    (ha : a0+a1+a2=X) (ht : t0+t1+t2=B) (hd : d0+d1+d2=2*k) :
    (X+2*Y+B+E+k+3*a0-3*t0-3*d0) +
    (X+2*Y+B+E+k+3*a1-3*t1-3*d1) +
    (X+2*Y+B+E+k+3*a2-3*t2-3*d2) = 3*(2*X+2*Y+E-k) := by omega

-- Cross multiplication for the exact minimum at the last cut on
-- the smaller-volume side; all denominators here are positive in a graph.
theorem lower_cross (a b q q0 : Int) (h : 3*b <= a) (hq : q<=q0) :
  (a-2*b+q0)*(a+3*q) <= (a-2*b+q)*(a+3*q0) := by
  have h0 := Int.mul_nonneg (show 0<=q0-q by omega) (show 0<=2*(a-3*b) by omega)
  grind

theorem upper_cross (c d s r : Int) (hc : 0<=c) (hcd : c<=d) (hs : 1<=s) (hr : r<=2) :
  c*(d+2*r-3*s) <= (c+s)*d := by
  have h0 := Int.mul_nonneg hc (show 0<=4*s-2*r by omega)
  have h1 := Int.mul_nonneg (show 0<=s by omega) (show 0<=d-c by omega)
  grind

theorem no_hub_cross (m w e q : Int) (he : 0<=e) (hq : 0<=q)
    (hc : 0<=w-2*e) :
    (w-2*e)*denom m (w+3*q) <= (w+3*q-2*e)*w := by
  have h0 := Int.mul_nonneg he hq
  have h1 : denom m (w+3*q) <= w+3*q := by
    unfold denom
    split <;> omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 hc
  grind

-- An affine comparison checked at the first size stays true at every
-- greater size because the opposing gap is at least the chosen gap.
theorem affine_extension (g h d e t : Int) (hs : g <= h) (ht : 0 <= t)
    (h0 : g*d <= h*e) : g*(d+t) <= h*(e+t) := by
  rw [Int.mul_add, Int.mul_add]
  exact Int.add_le_add h0 (Int.mul_le_mul_of_nonneg_right hs ht)

-- Labelled finite model. Hub edge bits 0,1,2 are 01,02,12.
structure Pat where
  hubs : Nat
  nbr : List Nat
  edge : Bool  -- unique tail edge, between exceptional indices 0 and 1
  deriving DecidableEq, Repr

def bit (x i : Nat) : Nat := (x / 2^i) % 2
def pop (x : Nat) : Nat := bit x 0 + bit x 1 + bit x 2
def hubDeg (p : Pat) (i : Nat) : Nat :=
  (if i=0 then bit p.hubs 0 + bit p.hubs 1 else
   if i=1 then bit p.hubs 0 + bit p.hubs 2 else bit p.hubs 1 + bit p.hubs 2) +
  (p.nbr.map (fun x => bit x i)).sum

def M (p : Pat) : Nat := pop p.hubs + (p.nbr.map pop).sum + p.edge.toNat

def idx (p : Pat) : List Nat := List.range p.nbr.length

def selected (p : Pat) (s : Nat) := (idx p).filter (fun j => bit s j == 1)
def weight (p : Pat) (s : Nat) : Nat :=
  ((selected p s).map (fun j => pop (p.nbr[j]!) + (if p.edge && j<2 then 1 else 0))).sum

def inside (p : Pat) (s : Nat) : Nat := if p.edge && bit s 0 == 1 && bit s 1 == 1 then 1 else 0

def withHub (p : Pat) (i s : Nat) : Nat := inside p s + ((selected p s).map (fun j => bit (p.nbr[j]!) i)).sum

def subsets (p : Pat) := List.range (2^p.nbr.length)

def aScore (p : Pat) (i s : Nat) : Int := defect (M p) (hubDeg p i) (weight p s) (withHub p i s)
def residue (p : Pat) (zres i s : Nat) : Int := ((2*(zres : Int)+M p-hubDeg p i-weight p s)%3)
def gaps (p : Pat) (zres : Nat) : List (Int × Int) :=
  (List.range 3).flatMap (fun i => (subsets p).map (fun s =>
    let r := residue p zres i s
    (r-aScore p i s,r)))

def noHubGood (p : Pat) : Bool := (subsets p).all (fun s =>
  let w := weight p s
  w == 0 || 9*((w : Int)-2*inside p s)>5*(w : Int))

def good (p : Pat) (r : Nat) : Bool := noHubGood p && (gaps p r).all (fun g => g.1>0)

-- All patterns allowed by the two proved bounds, without symmetry pruning.
def nonedgePats : List Pat := (List.range 8).flatMap (fun h =>
  let masks := List.range' 1 6
  let n := (pop h+1)/2
  [⟨h,[],false⟩] ++
  (if n>=1 then masks.map (fun a => ⟨h,[a],false⟩) else []) ++
  (if n>=2 then masks.flatMap (fun a => masks.map (fun b => ⟨h,[a,b],false⟩)) else []))

def edgePats : List Pat := (List.range 8).flatMap (fun a => (List.range 8).flatMap (fun b =>
  if a==0 && b==0 then [] else
    [⟨7,[a,b],true⟩] ++ (List.range' 1 6).map (fun c => ⟨7,[a,b,c],true⟩)))

def pats := nonedgePats ++ edgePats

-- Minimum clean-tail count in a residue class, with z>=max(1,M).
def zMin (p : Pat) (r : Nat) : Nat :=
  let base := max 1 (M p)
  base + (r+3-base%3)%3

def gapMin (p : Pat) (r : Nat) : Int × Int :=
  (gaps p r).foldl (fun acc g => if g.1<acc.1 || (g.1==acc.1 && g.2<acc.2) then g else acc) (1000,0)

-- Each output is (positive gap, denominator mod 9, first denominator).
def record (p : Pat) (r : Nat) : Int × Int × Int :=
  let (g,s) := gapMin p r
  let den := (3*(zMin p r : Int)+M p-s)
  (g,den%9,den)

def rows : List (Int × Int × Int) := (pats.flatMap (fun p =>
  (List.range 3).filterMap (fun r => if good p r then some (record p r) else none))).eraseDups

def expected : List (Int × Int × Int) :=
  [(1,5,5),(1,5,14),(1,5,23),(1,5,32),(1,5,41),
   (2,1,1),(2,1,10),(2,1,19),(3,6,6),(3,6,15),(3,6,24),
   (4,2,11),(5,7,16)]

-- For each accepted pattern, verify the chosen gap is realized; all other
-- affine cross-multiplied comparisons hold at zMin with nonnegative slope.
-- Also check against every nonempty no-hub cut at zMin, where the proposed
-- positive excess is largest. Integer products only, no floating point.
def certificate (p : Pat) (r : Nat) : Bool :=
  if !good p r then true else
    let (g,s) := gapMin p r
    let m : Int := 3*(zMin p r : Int)+M p
    let den := m-s
    let a := (5*den+2*g)
    (den>0) && (g>0) && (gaps p r).contains (g,s) &&
    (gaps p r).all (fun (u,v) => u>=g && m-v>0 && g*(m-v)<=u*den) &&
    (subsets p).all (fun t =>
      let w : Int := weight p t
      w==0 || a*w <= 9*den*(w-2*inside p t)) && a <= 9*den

-- Use kernel-reduced decidability, not native_decide.
theorem labelled_pattern_count : pats.length = 527 := by decide

theorem exact_spectrum_rows : rows.all (fun r => expected.contains r) && expected.all (fun r => rows.contains r) = true := by decide

theorem finite_comparison_certificate : pats.all (fun p => (List.range 3).all (certificate p)) = true := by decide

#print axioms floor_feasible
#print axioms floor_cut_identity
#print axioms one_hub_threshold
#print axioms no_hub_threshold
#print axioms tail_edge_bound
#print axioms other_defect_bound
#print axioms whole_defect_sum
#print axioms low_neighbor_sum
#print axioms lower_cross
#print axioms upper_cross
#print axioms no_hub_cross
#print axioms affine_extension
#print axioms labelled_pattern_count
#print axioms exact_spectrum_rows
#print axioms finite_comparison_certificate

end NearThreeHub33
