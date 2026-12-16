import Std

namespace SingletonF8Agent6

/- GF(8) = GF(2)[a]/(a^3+a+1), packed coordinates x+8y+64t. -/
def els := List.range 8
def pts := List.range 512
def add8 (a b : Nat) : Nat := a ^^^ b
def xtime (a : Nat) : Nat := (2*a)%8 ^^^ (if a >= 4 then 3 else 0)
def mul8 (a b : Nat) : Nat :=
  (if b%2 == 1 then a else 0) ^^^
  (if b/2%2 == 1 then xtime a else 0) ^^^
  (if b/4%2 == 1 then xtime (xtime a) else 0)
def smul (t v : Nat) : Nat := mul8 t (v%8) + 8*mul8 t (v/8%8) + 64*mul8 t (v/64%8)
def line (a v : Nat) : List Nat := els.map fun t => a ^^^ smul t v
def dot (v w : Nat) : Nat :=
  mul8 (v%8) (w%8) ^^^ mul8 (v/8%8) (w/8%8) ^^^ mul8 (v/64%8) (w/64%8)

def B (u : Nat) : Nat :=
  (if u%2 == 1 then 8 else 0) ^^^
  (if u/2%2 == 1 then 16 else 0) ^^^
  (if u/4%2 == 1 then 42 else 0) ^^^
  (if u/8%2 == 1 then 25 else 0)
def orbit (t : Nat) : List Nat := (List.range 16).map fun u => u ^^^ smul t (B u)
def hd (t : Nat) : Nat := [1,9,8,8,15,10,11,12][t]?.getD 0

def transParams : List (Nat × Nat) := (List.range 16).map fun u => (u, 64+B u)
def horizParams (t : Nat) : List (Nat × Nat) :=
  ((List.range 64).filter fun a =>
    let l := line a (hd t)
    l.all (fun p => a ≤ p) && l.all (fun p => !(orbit t).contains p)).map fun a => (64*t+a, hd t)
def parameters : List (Nat × Nat) := [
  (0,64), (1,72), (2,80), (3,88), (4,106), (5,98), (6,122), (7,114),
  (8,89), (9,81), (10,73), (11,65), (12,115), (13,123), (14,99), (15,107),
  (16,1), (24,1), (32,1), (40,1), (48,1), (56,1), (65,9), (66,9),
  (68,9), (69,9), (70,9), (71,9), (132,8), (133,8), (134,8), (135,8),
  (196,8), (197,8), (198,8), (199,8), (257,15), (259,15), (260,15),
  (261,15), (262,15), (263,15), (321,10), (322,10), (323,10), (325,10),
  (326,10), (327,10), (385,11), (386,11), (387,11), (388,11), (389,11),
  (391,11), (449,12), (450,12), (451,12), (453,12), (454,12), (455,12)
]
def lines : List (List Nat) := parameters.map fun av => line av.1 av.2
def holes : List Nat := [130,131,138,139,146,147,154,155,160,161,168,169,176,177,184,185,
                         194,195,202,203,210,211,218,219,224,225,232,233,240,241,248,249]
def allPoints : List Nat := lines.flatten ++ holes

def fieldLaws : Bool := els.all fun a => els.all fun b => els.all fun c =>
  els.contains (add8 a b) && els.contains (mul8 a b) &&
  add8 a b == add8 b a && mul8 a b == mul8 b a &&
  add8 (add8 a b) c == add8 a (add8 b c) &&
  mul8 (mul8 a b) c == mul8 a (mul8 b c) &&
  mul8 a (add8 b c) == add8 (mul8 a b) (mul8 a c) &&
  add8 a 0 == a && add8 a a == 0 && mul8 a 1 == a && mul8 a 0 == 0 &&
  (a == 0 || els.any fun b => mul8 a b == 1)

def validParameters : Bool := parameters.all fun av => av.1 < 512 && av.2 < 512 && av.2 != 0
def validLines : Bool := lines.all fun l => l.length == 8 && l.Nodup && l.all (· < 512)
-- Normalized directions (first nonzero coordinate 1).
def directions : List Nat := (els.flatMap fun y => els.map fun t => 1+8*y+64*t) ++ (els.map fun t => 8+64*t) ++ [64]
def directionComplete : Bool := pts.all fun v => v == 0 || directions.any fun d => els.any fun t => t != 0 && smul t d == v
def noHoleLine : Bool := holes.all fun a => directions.all fun d => !(line a d).all (fun p => holes.contains p)
def spanWitness : Bool := [1,9,64].all (fun d => parameters.any (fun av => av.2 == d)) &&
  pts.all (fun v => v == 0 || [1,9,64].any (fun d => dot v d != 0))

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1024

theorem concrete_field : fieldLaws = true := by decide
#print axioms concrete_field
theorem concrete_parameters : validParameters = true := by decide
#print axioms concrete_parameters
theorem concrete_lines : validLines = true := by decide
#print axioms concrete_lines
def coverageMask : Nat := allPoints.foldl (fun m p => m ||| (1 <<< p)) 0
theorem concrete_partition : coverageMask = 2^512-1 ∧ allPoints.length = 512 ∧ allPoints.all (· < 512) = true := by decide
#print axioms concrete_partition
theorem concrete_counts : lines.length = 60 ∧ holes.length = 32 ∧ holes.Nodup := by decide
#print axioms concrete_counts
theorem concrete_no_hole_line : noHoleLine = true := by decide
#print axioms concrete_no_hole_line
theorem concrete_span : spanWitness = true := by decide
#print axioms concrete_span

end SingletonF8Agent6
