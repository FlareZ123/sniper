import Std

namespace AffineNine31

-- A regular component has M >= 81 - 8*w from a fixed line of
-- weight w. These are the exact numerical cases used by the geometry.
theorem minWeightCases (M w : Nat) (hw : 1 <= w) (hM : M <= 78)
    (hfix : 81 <= M + 8*w) (hwsmall : w <= 3) :
    (w = 1 ∧ 73 <= M ∧ M - 73 <= 5) ∨
    (w = 2 ∧ 65 <= M ∧ M - 65 <= 13) ∨
    (w = 3 ∧ 57 <= M ∧ M - 57 <= 21) := by omega

-- The mass of a plane group containing a neighbor of weight v is
-- >= 72 - 7*v - S, where S is the total mass not meeting the fixed line.
-- A low neighbor forces every outside group to have only high neighbors.
theorem outside1 (S v B C : Nat) (hs : S <= 5) (hv : v <= 4)
    (hB : 72 <= B + 7*v + S) (hC : B + C <= 72) :
    C <= 33 := by omega

theorem outside1_high (S C v : Nat) (hs : S <= 5) (hc : C <= 33)
    (h : 72 <= C + 7*v + S) : 5 <= v := by omega

theorem outside2 (S v B C : Nat) (hs : S <= 13) (hv : v <= 3)
    (hB : 72 <= B + 7*v + S) (hC : B + C <= 63) :
    C <= 25 := by omega

theorem outside2_high (S C v : Nat) (hs : S <= 13) (hc : C <= 25)
    (h : 72 <= C + 7*v + S) : 5 <= v := by omega

theorem outside3 (S B C : Nat) (hs : S <= 21)
    (hB : 51 <= B + S) (hC : B + C <= 54) : C <= 24 := by omega

theorem outside3_high (S C v : Nat) (hs : S <= 21) (hc : C <= 24)
    (h : 72 <= C + 7*v + S) (hv : v = 3 ∨ v = 6) : v = 6 := by omega

-- If the outside neighbors all have weight > 9/2, they cannot meet
-- each other away from the original line. The outside mass S is too small.
theorem outside_deficit (w S v : Nat) (hw : 1 <= w ∧ w <= 3)
    (hv : v + w <= 9)
    (hs : (w = 1 ∧ S <= 5) ∨ (w = 2 ∧ S <= 13) ∨ (w = 3 ∧ S <= 21)) :
    S < 8*(9-v) := by omega

-- Every possible direction at M=65,...,69: the intersection size h
-- divides S=81-M, there are at most nine nonempty parallel lines,
-- and a full support line of weight h cannot have weight 8 when min>=2.
def hOK (M h : Nat) : Bool :=
  1 <= h && h <= 7 && (81-M) % h == 0 && (81-M)/h <= 9

theorem h65 (h : Fin 9) : hOK 65 h.val = true → h.val = 2 ∨ h.val = 4 := by decide +revert
theorem h66 (h : Fin 9) : hOK 66 h.val = true → h.val = 3 ∨ h.val = 5 := by decide +revert
theorem h67 (h : Fin 9) : hOK 67 h.val = true → h.val = 2 ∨ h.val = 7 := by decide +revert
theorem h68 (h : Fin 9) : hOK 68 h.val = false := by decide +revert
theorem h69 (h : Fin 9) : hOK 69 h.val = true → h.val = 2 ∨ h.val = 3 ∨ h.val = 4 ∨ h.val = 6 := by decide +revert

theorem profile65 (a b : Nat) (h1 : a+b=10) (h2 : 2*a+4*b=25) : False := by omega
theorem profile66 (a b : Nat) (h1 : a+b=10) (h2 : 3*a+5*b=24) : False := by omega
theorem profile67 (a b : Nat) (h1 : a+b=10) (h2 : 2*a+7*b=23) : False := by omega
theorem profile69 (a b c d : Nat) (h1 : a+b+c+d=10) (h2 : 2*a+3*b+4*c+6*d=21) :
    a=9 ∧ b=1 ∧ c=0 ∧ d=0 := by omega

theorem only69Weight3 (a b : Nat) (h : 2*a+3*b=9) (hb : b<=1) : b=1 := by omega

-- At M=57,63 the selected weights are 3,6. The unused direction
-- h=2 at M=63 has all nine rows occupied by the complement.
def h36OK (M h : Nat) : Bool :=
  1 <= h && h <= 8 && (81-M) % h == 0 && (81-M)/h <= 9 &&
  ((81-M)/h == 9 || h == 3 || h == 6)

theorem h57 (h : Fin 9) : h36OK 57 h.val = true → h.val = 3 ∨ h.val = 6 := by decide +revert
theorem h60 (h : Fin 9) : h36OK 60 h.val = true → h.val = 3 := by decide +revert
theorem h63 (h : Fin 9) : h36OK 63 h.val = true → h.val = 2 ∨ h.val = 3 ∨ h.val = 6 := by decide +revert

theorem profile57 (a b : Nat) (h1 : a+b=10) (h2 : 3*a+6*b=33) : a=9 ∧ b=1 := by omega
theorem profile63 (a b c : Nat) (h1 : a+b+c=10) (h2 : 2*a+3*b+6*c=27) :
    (a=3 ∧ b=7 ∧ c=0) ∨ (a=6 ∧ b=3 ∧ c=1) := by omega

-- Nonparallel pencil. A support of size b has (81-b)/h rows of
-- size 9-h, all others size 9; the distinguished row is one of
-- the former because the two supports are disjoint on the common line.
def rows (a b h : Nat) : List Nat :=
  let k := (81-b)/h
  [a+9-h] ++ List.replicate (k-1) (9-h) ++ List.replicate (9-k) 9

def need (xs : List Nat) (r : Nat) : Nat :=
  (xs.map (fun x => (r+9-x%9)%9)).foldl (·+·) 0

def minNeed (a b h : Nat) : Nat :=
  ((List.range 9).map (need (rows a b h))).foldl min 1000

theorem pencil_costs :
    minNeed 57 57 3 = 12 ∧ minNeed 57 57 6 = 21 ∧
    minNeed 57 63 2 = 6 ∧ minNeed 57 63 3 = 15 ∧ minNeed 57 63 6 = 15 ∧
    minNeed 63 57 3 = 6 ∧ minNeed 63 57 6 = 15 ∧
    minNeed 63 63 2 = 0 ∧ minNeed 63 63 3 = 18 ∧ minNeed 63 63 6 = 18 := by decide

def smallM (m : Nat) : Bool := m == 57 || m == 63

def hPoss (m h : Nat) : Bool := if m == 57 then h == 3 || h == 6 else h == 2 || h == 3 || h == 6

def viable (a b h1 h2 : Nat) : Bool :=
  smallM a && smallM b && a+b <= 126 && hPoss a h1 && hPoss b h2 &&
  h1+h2 >= 9 && minNeed a b h2 <= 126-a-b && minNeed b a h1 <= 126-a-b

theorem no_nonparallel (a b : Fin 2) (h1 h2 : Fin 9) :
    viable (57+6*a.val) (57+6*b.val) h1.val h2.val = false := by decide +revert

-- Parallel pencils: finite residual budget for ell=14. The only
-- possible residue is zero, and all extras must lie in the two marked slices.
def parRows (a b : Nat) : List Nat := [a,b] ++ List.replicate 7 0

theorem parallel14 (a b : Fin 2) (r : Fin 9) :
    need (parRows (57+6*a.val) (57+6*b.val)) r.val <= 126-(57+6*a.val)-(57+6*b.val) →
    r.val=0 ∧ need (parRows (57+6*a.val) (57+6*b.val)) r.val = 126-(57+6*a.val)-(57+6*b.val) := by decide +revert

-- All-field tail proof uses q*ell >= q*(q-T)+1+B. For q=9,
-- B>=57 and T<=8, this forces ell+T>=16.
theorem q9Tail (ell T B : Nat) (hT : T<=8) (hB : 57<=B)
    (h : 9*(9-T)+1+B <= 9*ell) : 16 <= ell+T := by omega

theorem q9Count (ell T s R : Nat) (h : R=81+8*(ell+T+s))
    (hbound : 15<=ell+T) : 201<=R := by omega

#print axioms minWeightCases
#print axioms outside1
#print axioms outside1_high
#print axioms outside2
#print axioms outside2_high
#print axioms outside3
#print axioms outside3_high
#print axioms outside_deficit
#print axioms h65
#print axioms h66
#print axioms h67
#print axioms h68
#print axioms h69
#print axioms profile65
#print axioms profile66
#print axioms profile67
#print axioms profile69
#print axioms only69Weight3
#print axioms h57
#print axioms h60
#print axioms h63
#print axioms profile57
#print axioms profile63
#print axioms pencil_costs
#print axioms no_nonparallel
#print axioms parallel14
#print axioms q9Tail
#print axioms q9Count
end AffineNine31
