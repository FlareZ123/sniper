import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def pCube (n : Nat) : Nat :=
  ((List.range (n/27+1)).map fun b => (n-27*b)/8+1).sum

def dm (p : Nat → Nat) (m n : Nat) : Int := (p m : Int) * p n - p (m+n)
def sgn (d : Int) : Int := if d<0 then -1 else if d=0 then 0 else 1

def cubicSign (m n : Nat) : Int :=
  let t := m+n
  if m≤15 ∧ n≤15 then
    if t<24 then 1 else if t<27 then 0 else -1
  else if m≤15 ∧ n≤23 then
    if t<32 then 1 else if t<35 then 0 else -1
  else if m≤15 ∧ n≤26 ∧ 40≤t then 0
  else if 16≤m ∧ n≤23 ∧ 43≤t then 0 else 1

theorem cubes_all_small_signs :
  (List.range 24).all (fun i => (List.range (24-i)).all fun j =>
    decide (sgn (dm pCube (i+8) (i+j+8)) = cubicSign (i+8) (i+j+8))) = true := by decide

theorem cubes_strict_tail_first_block :
  (List.range 8).all (fun i => (List.range 8).all fun j =>
    decide (dm pCube (i+8) (j+32)>0)) = true := by decide

theorem cubes_strict_tail_other_blocks :
  (List.range 8).all (fun i => (List.range 8).all fun j =>
    decide (dm pCube (i+16) (j+24)>0)) = true := by decide

-- Exact enumeration of multiplicities of a^4,a^3,a^2,a, with ones filling.
-- For a>=2 this is the unrestricted a-ary count for n < a^5.
def pAry (a n : Nat) : Nat :=
  ((List.range (n/a^4+1)).map fun d =>
    let t := n-a^4*d
    ((List.range (t/a^3+1)).map fun c =>
      let u := t-a^3*c
      ((List.range (u/a^2+1)).map fun b => (u-a^2*b)/a+1).sum).sum).sum

def eqRow (a m stop : Nat) : List Nat :=
  ((List.range (stop+1-m)).map (·+m)).filter (fun n => decide (dm (pAry a) m n = 0))
def failRow (a m stop : Nat) : List Nat :=
  ((List.range (stop+1-m)).map (·+m)).filter (fun n => decide (dm (pAry a) m n < 0))
def rectPos (a u v : Nat) : Bool :=
  (List.range a).all fun i => (List.range a).all fun j =>
    decide (dm (pAry a) (u+i) (v+j)>0)

theorem binary_rows :
    [eqRow 2 2 9, eqRow 2 3 9] = [[2,3],[9]] ∧
    [failRow 2 2 9, failRow 2 3 9] = [[],[3,5,7]] := by decide

theorem binary_tail : rectPos 2 2 10 = true ∧ rectPos 2 4 4 = true := by decide

theorem ternary_rows :
    (List.range 6).map (fun i => eqRow 3 (i+3) 8) = [[],[],[],[],[8],[8]] ∧
    (List.range 6).map (fun i => failRow 3 (i+3) 8) = [[],[5,8],[5,7,8],[],[],[]] := by decide

theorem ternary_tail : rectPos 3 3 9 = true ∧ rectPos 3 6 9 = true := by decide

theorem quaternary_rows :
    (List.range 4).map (fun i => eqRow 4 (i+4) 15) =
       [[],[7,11,15],[6,7,10,11,14,15],[7,9,10,11,13,14,15]] ∧
    (List.range 4).map (fun i => failRow 4 (i+4) 15) = [[],[],[],[]] := by decide

theorem quaternary_tail : rectPos 4 4 16 = true ∧ rectPos 4 8 8 = true := by decide

-- Arithmetic underlying the universal gap-large alphabet theorem.
theorem first_block_count (a m n : Nat) (_ha : 0<a)
    (hm : a≤m ∧ m<2*a) (hn : a≤n ∧ n<2*a) :
    m/a+1=2 ∧ n/a+1=2 ∧
      (if m+n<3*a then (m+n)/a+1=3 else (m+n)/a+1=4) := by
  have h1 : m/a=1 := Nat.div_eq_of_lt_le (by omega) (by omega)
  have h2 : n/a=1 := Nat.div_eq_of_lt_le (by omega) (by omega)
  constructor
  · omega
  constructor
  · omega
  split
  · have h3 : (m+n)/a=2 := Nat.div_eq_of_lt_le (by omega) (by omega)
    omega
  · have h3 : (m+n)/a=3 := Nat.div_eq_of_lt_le (by omega) (by omega)
    omega

theorem second_block_strict (a m n : Nat) (ha : 0<a)
    (hm : 2*a≤m ∧ m<3*a) (hn : a≤n ∧ n<2*a) :
    (m/a+1)*(n/a+1) > (m+n)/a+1 := by
  have h1 : m/a=2 := Nat.div_eq_of_lt_le (by omega) (by omega)
  have h2 : n/a=1 := Nat.div_eq_of_lt_le (by omega) (by omega)
  have h3 : (m+n)/a<5 := (Nat.div_lt_iff_lt_mul ha).2 (by omega)
  simp [h1,h2]
  omega

theorem step_tail (a : Nat) (ha : 0<a) (D : Nat → Int)
    (h : ∀ n, D n ≤ D (n+a)) (t : Nat)
    (h0 : ∀ i, i<a → 0<D (t+i)) : ∀ n, t≤n → 0<D n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hnear : n<t+a
    · have hpos := h0 (n-t) (by omega)
      have he : t+(n-t)=n := by omega
      rw [he] at hpos
      exact hpos
    · have hpos := ih (n-a) (by omega) (by omega)
      have hstep := h (n-a)
      have he : n-a+a=n := by omega
      rw [he] at hstep
      omega

#print axioms cubes_all_small_signs
#print axioms cubes_strict_tail_first_block
#print axioms cubes_strict_tail_other_blocks
#print axioms binary_rows
#print axioms binary_tail
#print axioms ternary_rows
#print axioms ternary_tail
#print axioms quaternary_rows
#print axioms quaternary_tail
#print axioms first_block_count
#print axioms second_block_strict
#print axioms step_tail
