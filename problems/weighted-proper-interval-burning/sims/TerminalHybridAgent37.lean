import Std

namespace TerminalHybridAgent37

-- All numbers are cleared to a common denominator; s is the count,
-- ell the chosen threshold load, and a,b nonnegative scalar prices.
-- The high-priced coordinate is recovered from one scalar supporting bound.
theorem hybrid_first (s ell S L a b : Int)
    (ha : 0 < a) (hb : 0 <= b) (hba : b <= a)
    (hL : L <= ell) (h : a*s+b*ell <= a*S+b*L+a+b) :
    s <= S+2 := by
  have h1 := Int.mul_nonneg hb (show 0 <= ell-L by omega)
  have he : a*(s-S-2) + b*(ell-L) = a*s+b*ell-a*S-b*L-2*a := by grind
  have h2 : a*(s-S-2) <= 0 := by omega
  by_cases hs : s <= S+2
  · exact hs
  · have hp := Int.mul_pos ha (show 0 < s-S-2 by omega)
    omega

theorem hybrid_second (s ell S L a b : Int)
    (hb : 0 < b) (ha : 0 <= a) (hab : a <= b)
    (hS : S <= s) (h : a*s+b*ell <= a*S+b*L+a+b) :
    ell <= L+2 := by
  exact hybrid_first ell s L S b a hb ha hab hS (by omega)

-- If K disjoint intervals cover at most F vertices and K>F/4,
-- they cannot all have length >=4.  Shortest deletion costs at most 2.
theorem short_interval_exists_arithmetic (F K : Nat) (h : F < 4*K) :
    ¬ 4*K <= F := by omega

theorem two_deletions (F count mean K target : Int)
    (hF : 24 <= F) (hCount : 4*count <= 4*mean+8)
    (hK : K <= target+2) :
    4*(count+4) <= 4*mean+F ∧ K-2 <= target := by omega

-- Tail for a=161/40: (m-1)/40 >= 1/m+161/80 for m>=82.
theorem large_credit (m : Int) (hm : 82 <= m) :
    80+161*m <= 2*m*(m-1) := by
  let n := m-82
  have hn : 0 <= n := by omega
  have hsq := Int.mul_nonneg hn hn
  have he : 2*m*(m-1)-161*m-80 = 2*(n*n)+165*n+2 := by dsimp [n]; grind
  omega

theorem contraction (m : Int) (hm : 2 <= m) :
    m*(m+1) < (2*m-1)^2 := by
  let n := m-2
  have hn : 0 <= n := by omega
  have hsq := Int.mul_nonneg hn hn
  have he : (2*m-1)^2-m*(m+1) = 3*(n*n)+7*n+3 := by dsimp [n]; grind
  omega

-- Affine rational cost (p*F+q)/d, and m=0 for terminal rows.
structure Row where
  lo : Nat
  hi : Nat
  p : Nat
  q : Nat
  d : Nat
  m : Nat
  c : Nat
  deriving Repr

def credits : List Nat := [6,10,15,20,24,28,33,37,42,46,50,54,58,62,67,71,75,79,84,88,92,96,100,104,108,112,116,120,124,128,133,137,141,145,149,153,157,161,166,170,174,178,182,186,190,194,198,202,206,210,214,218,222,226,230,234,238,242,246,250,254,258,263,267,271,275,279,283,287,291,295,299,303,307,311,315,319,323,328]

def phaseRows : List Row := (credits.zipIdx).map fun (c,i) =>
  let m := i+3
  ⟨max 73 (2*(2*m-1)^2),2*(2*m+1)^2-1,1,2*m*c,2*m,m,c⟩

def rows : List Row := [⟨0,18,1,0,3,0,0⟩,⟨19,24,0,6,1,0,0⟩,⟨25,72,1,0,4,0,0⟩] ++ phaseRows

def costPair (r : Row) (F : Nat) : Nat × Nat := (r.p*F+r.q,r.d)

def finiteCost (F : Nat) : Nat × Nat :=
  match rows.find? (fun r => r.lo <= F && F <= r.hi) with
  | some r => costPair r F
  | none => (0,1)

def endpointOK (r : Row) (F : Nat) : Bool :=
  let (a,b) := costPair r F
  decide (3200*a*a <= 25921*F*b*b)

def rowOK (r : Row) : Bool :=
  let H := 2*r.m*(r.m+1)
  let (u,v) := finiteCost H
  decide (r.lo <= r.hi ∧ 0 < r.d) && endpointOK r r.lo && endpointOK r r.hi &&
    (r.m == 0 || (H < r.lo && u <= r.c*v))

def junctions : List Row → Bool
  | r :: s :: tail =>
    let (a,b) := costPair r r.hi
    let (c,d) := costPair s s.lo
    (r.hi+1 == s.lo) && (a*d <= c*b) && junctions (s::tail)
  | _ => true

set_option maxRecDepth 20000 in
set_option maxHeartbeats 10000000 in
theorem finite_rows : rows.all rowOK = true := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 10000000 in
theorem finite_junctions : junctions rows = true := by decide

theorem endpoints : (rows.head?.map (·.lo), rows.getLast?.map (·.hi)) = (some 0,some 53137) := by decide

-- Weighted convexity after clearing denominators.
theorem convex_endpoint (a b C K l x h : Int) (hK : 0 <= K) (hl : l <= x)
    (hh : x <= h) (hle : K*(a*l+b)^2 <= C*l) (hhe : K*(a*h+b)^2 <= C*h) :
    K*(a*x+b)^2 <= C*x := by
  by_cases heq : l = h
  · have hx : x = l := by omega
    simpa [hx] using hle
  · have hpos : 0 < h-l := by omega
    have h1 := Int.mul_nonneg (show 0 <= h-x by omega) (show 0 <= C*l-K*(a*l+b)^2 by omega)
    have h2 := Int.mul_nonneg (show 0 <= x-l by omega) (show 0 <= C*h-K*(a*h+b)^2 by omega)
    have ha : 0 <= a*a := by
      by_cases h : 0 <= a
      · exact Int.mul_nonneg h h
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    have h3 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show 0 <= h-l by omega) (Int.mul_nonneg (show 0 <= h-x by omega) (show 0 <= x-l by omega))) ha) hK
    have hid : (h-l)*(C*x-K*(a*x+b)^2) =
      (h-x)*(C*l-K*(a*l+b)^2)+(x-l)*(C*h-K*(a*h+b)^2)+(h-l)*((h-x)*(x-l))*(a*a)*K := by grind
    have hp : 0 <= (h-l)*(C*x-K*(a*x+b)^2) := by rw [hid]; exact Int.add_nonneg (Int.add_nonneg h1 h2) h3
    by_cases hn : K*(a*x+b)^2 <= C*x
    · exact hn
    · have hneg : (h-l)*(C*x-K*(a*x+b)^2) < 0 := Int.mul_neg_of_pos_of_neg hpos (by omega)
      omega

-- Exact bin capacity: if integer load is strictly below C+m+d,
-- its integer upper bound is C+m+d-1.
theorem strict_bin (load cap m d : Int) (h : load < cap+m+d) :
    load <= cap+m+d-1 := by omega

#print axioms hybrid_first
#print axioms hybrid_second
#print axioms short_interval_exists_arithmetic
#print axioms two_deletions
#print axioms large_credit
#print axioms contraction
#print axioms finite_rows
#print axioms finite_junctions
#print axioms endpoints
#print axioms convex_endpoint
#print axioms strict_bin
end TerminalHybridAgent37
