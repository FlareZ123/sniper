import Std

/-! Literal five-coefficient witnesses for the exceptional C10^4 rank-four third
row, with source labels, binary-zero masks and polynomial moment rows generated
from the actual twelve labels rather than an imported numerical matrix.
The general linear-combination implication is proved mathematically in the
companion review. The kernel checks these exact scalar certificates. -/

private abbrev F := Fin 5
private def y : Array Nat := #[1,1,5,5,25,25,46,46,125,26,550,45]
private def pw : Array Nat := #[1,5,25,125]
private def coord (i j : Nat) : F := Fin.ofNat 5 ((y[i]! / pw[j]!) % 5)
private def point (m j : Nat) : F :=
  3 * ((List.range 12).foldl (fun s i =>
    s + (if Nat.testBit m i then (4 : F) else (1 : F)) * coord i j) 0)

private def triple : Array (Nat × Nat × Nat) := #[(0,0,0), (0,0,1), (0,0,2), (0,0,3),
 (0,1,1),(0,1,2),(0,1,3),(0,2,2),(0,2,3),(0,3,3),
 (1,1,1),(1,1,2),(1,1,3),(1,2,2),(1,2,3),(1,3,3),
 (2,2,2),(2,2,3),(2,3,3),(3,3,3)]
private def row (m k : Nat) : F :=
  if k < 20 then
    let (a,b,c) := triple[k]!
    let mult : F := if a == c then 1 else if a == b || b == c then 3 else 1
    mult * point m a * point m b * point m c
  else point m (k-20)
private def rhs (m : Nat) : F :=
  if m == 0 then 1 else if m == 4095 then 4 else 0
private def maskXor (m : Nat) : Nat :=
  (List.range 12).foldl (fun a i => if Nat.testBit m i then Nat.xor a (i+4) else a) 0

private def ws (j : Fin 5) : List (Nat × Nat) :=
match j.val with
| 0 => [(51,4),(60,3),(195,3),(240,4),(255,3),(273,3),(331,2),(375,2),
        (466,3),(541,2),(583,1),(628,2),(721,1),(975,3),(1011,2),
        (1051,2),(1647,3),(1918,3)]
| 1 => [(0,1),(15,4),(51,4),(60,3),(195,3),(255,3),(273,3),(331,2),
        (375,2),(466,3),(541,2),(628,2),(721,4),(975,3),(1011,2),
        (1051,2),(1647,3),(1918,2)]
| 2 => [(0,4),(15,1),(51,1),(60,2),(195,3),(240,1),(255,2),(541,3),
        (628,3),(1918,4)]
| 3 => [(0,1),(15,4),(51,4),(60,3),(195,3),(240,3),(255,1),(273,3),
        (331,2),(375,2),(466,3),(541,2),(628,4),(721,1),(975,3),
        (1011,2),(1051,2),(1647,3),(1918,2)]
| _ => [(51,3),(195,3),(240,3),(255,3),(583,2),(628,2),(721,2),(1918,3)]
private def wantedIndex (j : Fin 5) : Fin 24 :=
  match j.val with | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | _ => 5
private def wantedValue (j : Fin 5) : F :=
  match j.val with | 0 => 0 | 1 => 1 | 2 => 4 | 3 => 1 | _ => 0
private def lhsWitness (j : Fin 5) (k : Fin 24) : F :=
  (ws j).foldl (fun s (m,w) => s + Fin.ofNat 5 w * row m k.val) 0
private def rhsWitness (j : Fin 5) : F :=
  (ws j).foldl (fun s (m,w) => s + Fin.ofNat 5 w * rhs m) 0

-- Every selected mask is genuinely binary-XOR-zero in original positions 4..15.
theorem c4_witness_masks31 :
    ∀ j : Fin 5, ((ws j).all (fun p => maskXor p.1 == 0)) = true := by decide

-- Each witness combination equals one original tensor coordinate unit vector.
theorem c4_witness_rows31 :
    ∀ j : Fin 5, ∀ k : Fin 24,
      lhsWitness j k = if k = wantedIndex j then 1 else 0 := by decide

-- The same combination of the original source right-hand sides is the value.
theorem c4_witness_values31 :
    ∀ j : Fin 5, rhsWitness j = wantedValue j := by decide

#print axioms c4_witness_masks31
#print axioms c4_witness_rows31
#print axioms c4_witness_values31

private theorem commAddF : ∀ a b : F, a+b=b+a := by decide
private theorem assocAddF : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
private theorem fourAddF : ∀ a b c d : F,
    (a+b)+(c+d)=(a+c)+(b+d) := by decide
private theorem distRightF : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
private theorem distLeftF : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide

private def dotL (l : List (Fin 24)) (a x : Fin 24 → F) : F :=
   (l.map (fun k => a k * x k)).sum
private def dot (a x : Fin 24 → F) : F := dotL (List.finRange 24) a x

private theorem dotL_add (l : List (Fin 24)) (a b x : Fin 24 → F) :
  dotL l (fun k => a k+b k) x = dotL l a x+dotL l b x := by
  induction l with
  | nil => simp [dotL, Fin.add_zero]
  | cons i l ih =>
    simp only [dotL, List.map_cons, List.sum_cons] at ih ⊢
    rw [distRightF, ih]
    exact fourAddF (a i*x i) (b i*x i)
      ((l.map (fun k => a k*x k)).sum) ((l.map (fun k => b k*x k)).sum)

private theorem dotL_smul (l : List (Fin 24)) (c : F) (a x : Fin 24 → F) :
  dotL l (fun k => c*a k) x = c*dotL l a x := by
  induction l with
  | nil => simp [dotL, Fin.mul_zero]
  | cons i l ih =>
    simp only [dotL, List.map_cons, List.sum_cons] at ih ⊢
    rw [Fin.mul_assoc, ih, distLeftF]

private def weighted (w : List (Nat × Nat)) (k : Fin 24) : F :=
  (w.map (fun (m,c) => Fin.ofNat 5 c * row m k.val)).sum

private theorem weighted_dot (w : List (Nat × Nat)) (x : Fin 24 → F) :
  dot (weighted w) x =
  (w.map (fun (m,c) => Fin.ofNat 5 c * dot (fun k => row m k.val) x)).sum := by
  induction w with
  | nil => simp [weighted, dot, dotL, List.finRange, Fin.zero_mul, Fin.add_zero]
  | cons p w ih =>
    have hp : weighted (p::w) =
      (fun k => Fin.ofNat 5 p.2 * row p.1 k.val + weighted w k) := by
      funext k
      simp [weighted, List.sum_cons]
    rw [hp, dot, dotL_add, dotL_smul]
    change (Fin.ofNat 5 p.2 * dot (fun k => row p.1 k.val) x + dot (weighted w) x) =
      (Fin.ofNat 5 p.2 * dot (fun k => row p.1 k.val) x +
       (w.map (fun (m,c) => Fin.ofNat 5 c * dot (fun k => row m k.val) x)).sum)
    exact congrArg (fun z => Fin.ofNat 5 p.2 * dot (fun k => row p.1 k.val) x + z) ih

theorem c4_witness_rows_sum31 :
    ∀ j : Fin 5, ∀ k : Fin 24,
      weighted (ws j) k = if k = wantedIndex j then 1 else 0 := by decide

theorem c4_witness_rhs_sum31 :
    ∀ j : Fin 5,
      ((ws j).map (fun (m,c) => Fin.ofNat 5 c * rhs m)).sum = wantedValue j := by decide

private theorem unit_dot (j : Fin 5) (x : Fin 24 → F) :
  dot (fun k => if k = wantedIndex j then 1 else 0) x = x (wantedIndex j) := by
  have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases cases with h|h|h|h|h
  all_goals subst j
  all_goals simp only [show wantedIndex (0 : Fin 5) = 0 from by decide,
      show wantedIndex (1 : Fin 5) = 1 from by decide,
      show wantedIndex (2 : Fin 5) = 2 from by decide,
      show wantedIndex (3 : Fin 5) = 4 from by decide,
      show wantedIndex (4 : Fin 5) = 5 from by decide]
  all_goals simp [dot, dotL, List.finRange,
      Fin.zero_mul, Fin.one_mul, Fin.add_zero]

-- Fully formal conditional implication for all 24 unknown coefficients.
-- No exhaustive search over the coefficient space is needed.
theorem c4_five_forced_coordinates31 (x : Fin 24 → F)
    (h : ∀ m : Nat, maskXor m = 0 →
      dot (fun k => row m k.val) x = rhs m) :
    ∀ j : Fin 5, x (wantedIndex j) = wantedValue j := by
  intro j
  have hm : ∀ p : Nat × Nat, p ∈ ws j → maskXor p.1 = 0 := by
    intro p hp
    have hbool := (List.all_eq_true.mp (c4_witness_masks31 j)) p hp
    simpa using hbool
  have hmap :
      (ws j).map (fun (m,c) => Fin.ofNat 5 c * dot (fun k => row m k.val) x) =
      (ws j).map (fun (m,c) => Fin.ofNat 5 c * rhs m) := by
    apply List.map_congr_left
    intro p hp
    simp only
    rw [h p.1 (hm p hp)]
  have heq : weighted (ws j) =
       (fun k => if k = wantedIndex j then 1 else 0) := by
    funext k
    exact c4_witness_rows_sum31 j k
  have hrhs : ((ws j).map (fun (m,c) => Fin.ofNat 5 c * rhs m)).sum = wantedValue j := by
    exact c4_witness_rhs_sum31 j
  calc
    x (wantedIndex j) = dot (weighted (ws j)) x := by rw [heq]; exact (unit_dot j x).symm
    _ = ((ws j).map (fun (m,c) => Fin.ofNat 5 c * dot (fun k => row m k.val) x)).sum := weighted_dot (ws j) x
    _ = ((ws j).map (fun (m,c) => Fin.ofNat 5 c * rhs m)).sum := by rw [hmap]
    _ = wantedValue j := hrhs

#print axioms c4_five_forced_coordinates31
