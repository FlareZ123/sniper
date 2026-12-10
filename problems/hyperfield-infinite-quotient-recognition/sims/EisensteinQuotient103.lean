import Std
namespace EisensteinQuotient103

-- R = (Z/4)[w]/(w^2+w+1), code a+4*b with a,b in [0,3].
abbrev R := Fin 16
def real (a : R) : Nat := a.val%4
def imag (a : R) : Nat := a.val/4
def enc (a b : Nat) : R := ⟨a%4+4*(b%4), by omega⟩
def plus (a b : R) : R := enc (real a+real b) (imag a+imag b)
def neg (a : R) : R := enc (4-real a) (4-imag a)
def prod (a b : R) : R :=
  enc (16+real a*real b-imag a*imag b)
      (16+real a*imag b+imag a*real b-imag a*imag b)
def unit (a : R) : Bool := real a%2 != 0 || imag a%2 != 0

def char0 (u : R) : Nat :=
  if [3,5,9,12,13,14].contains u.val then 3 else 0
def char1 (u : R) : Nat :=
  match u.val with
  | 1 | 11 => 0
  | 5 | 13 => 1
  | 4 | 6 => 2
  | 3 | 9 => 3
  | 7 | 15 => 4
  | 12 | 14 => 5
  | _ => 0
def theta (kind : Bool) (a : R) : Nat := if kind then char1 a else char0 a

theorem ring_units : ∀ a : R, unit a = true ↔ ∃ b : R, prod a b = 1 := by decide
theorem char_hom : ∀ (kind : Bool) (a b : R), unit a = true → unit b = true →
    unit (prod a b) = true ∧ theta kind (prod a b) = (theta kind a+theta kind b)%6 := by decide
theorem negative_one : ∀ kind : Bool, theta kind (neg 1) = 3 := by decide

def units : List R := (List.finRange 16).filter unit
def pairInv (a b : Nat) : Nat × Nat := ((6-a)%6,(6+b-a)%6)
-- v(x)>0: only v=1 is exceptional; for v>=2 every label occurs.
def pos (kind : Bool) : List (Nat × Nat) :=
  units.map (fun u => ((1+theta kind u)%6,theta kind (plus 1 (prod 2 u)))) ++
  (List.range 6).map (fun a => (a,0))
-- v(x)=v(1+x)=0: residue class of x determines both.
def bothUnits (kind : Bool) : List (Nat × Nat) :=
  (units.filter fun u => unit (plus u 1)).map fun u => (theta kind u,theta kind (plus u 1))
-- v(x)=0, v(1+x)>0: write 1+x=2^v*u. For v>=2 the x label is 3.
def cancel (kind : Bool) : List (Nat × Nat) :=
  units.map (fun u => (theta kind (plus (prod 2 u) (neg 1)),(1+theta kind u)%6)) ++
  (List.range 6).map (fun b => (3,b))
def pairs (kind : Bool) : List (Nat × Nat) :=
  pos kind ++ (pos kind).map (fun p => pairInv p.1 p.2) ++ bothUnits kind ++ cancel kind

def mask (kind : Bool) (a : Nat) : Nat :=
  ((pairs kind).filter (fun p => p.1 == a)).foldl (fun m p => m ||| (2^p.2)) (if a=3 then 64 else 0)
def row (kind : Bool) : List Nat := (List.range 6).map (mask kind)

theorem first_row : row false = [27,11,37,127,25,37] := by decide
theorem second_row : row true = [27,47,55,127,61,55] := by decide

#print axioms ring_units
#print axioms char_hom
#print axioms negative_one
#print axioms first_row
#print axioms second_row
end EisensteinQuotient103
