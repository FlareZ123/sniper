import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace Late41_32

def coeff (f : List Int) (i : Nat) : Int := f.getD i 0

def mul (f g : List Int) : List Int :=
  (List.range (f.length+g.length-1)).map fun j =>
    ((List.range (j+1)).map fun i => coeff f i * coeff g (j-i)).sum

def addAt (d : Nat) (m : Int) (f g : List Int) : List Int :=
  (List.range d).map fun i => (coeff f i+coeff g i)%m

def subAt (d : Nat) (f g : List Int) : List Int :=
  (List.range d).map fun i => coeff f i-coeff g i

-- Multiplication by X modulo a monic polynomial.
def step (g : List Int) (m : Int) (f : List Int) : List Int :=
  let d := g.length-1
  let top := coeff f (d-1)
  (List.range d).map fun i => ((if i=0 then 0 else coeff f (i-1))-top*coeff g i)%m

def powerRem (g : List Int) (m : Int) : Nat → List Int
  | 0 => 1::List.replicate (g.length-2) 0
  | n+1 => step g m (powerRem g m n)

def remainder (g : List Int) (m : Int) (f : List Int) : List Int :=
  (List.range (g.length-1)).map fun i =>
    (((List.range f.length).map fun j => coeff f j * coeff (powerRem g m j) i).sum)%m

def R : List Int := [23,20,4,36,1]
def R2 : List Int := mul R R
def P : List Int := 1::List.replicate 39 0++[-1]
def N : List Int := (List.range 40).map fun i => if i=0 ∨ i=7 then 1 else if i=39 then 8 else 0
def Q4 : List Int := [1246,74,1537,160]
def H4 : List Int := [1398,1025,1042,907]
def rP : List Int := [14,24,17,22]
def rN : List Int := [14,32,0,10]
def E : List Nat := [0,7,39,40,46,47,54,78,79]

theorem exactP : remainder R2 1681 P = addAt 8 1681 (mul R Q4) (rP.map (41*·)) := by decide
theorem exactN : remainder R2 1681 N = addAt 8 1681 (mul R H4) (rN.map (41*·)) := by decide

def rhs : List Int := remainder R2 41 (mul R (subAt 7 (mul H4 rP) (mul Q4 rN)))
theorem exactRhs : rhs = [25,25,22,1,34,14,35,15] := by decide

def cols : List (List Int) := E.map (powerRem R2 41)
theorem exactCols : cols =
  [[1,0,0,0,0,0,0,0], [0,0,0,0,0,0,0,1],
   [37,10,15,39,1,38,40,21], [2,28,5,9,26,1,1,4],
   [29,5,14,12,7,17,12,27], [26,35,22,18,7,7,28,36],
   [17,39,14,1,24,10,38,40], [33,6,34,13,37,5,32,2],
   [8,38,27,10,2,37,21,11]] := by decide

def row (z : Nat → Int) (i : Nat) : Int :=
  ((List.range 9).map fun j => z j * coeff (cols.getD j []) i).sum

-- Quantifies over ALL nine correction coefficients, not a residue scan.
theorem arbitraryDigitImpossible (z : Nat → Int)
    (h : ∀ i : Fin 8, row z i.val % 41 = coeff rhs i.val) : False := by
  have h1 := h ⟨1,by decide⟩
  have h2 := h ⟨2,by decide⟩
  have h3 := h ⟨3,by decide⟩
  have h4 := h ⟨4,by decide⟩
  simp [row,exactCols,exactRhs,coeff,List.range_succ] at h1 h2 h3 h4
  omega

#print axioms exactP
#print axioms exactN
#print axioms exactRhs
#print axioms exactCols
#print axioms arbitraryDigitImpossible
end Late41_32
