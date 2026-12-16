import CoverTransfer41

namespace CoverTransfer41

/-! Literal Cohen--Tits group, its cube cover, and independence/max-degree
    statements for the actual finite graph. Core Lean only. -/

def xorCube : {d : Nat} → Cube d → Cube d → Cube d
  | 0, _, _ => .nil
  | _+1, .bit b x, .bit c y => .bit (b ^^ c) (xorCube x y)

def zeroCube : (d : Nat) → Cube d
  | 0 => .nil
  | d+1 => .bit false (zeroCube d)

def parity : {d : Nat} → Cube d → Bool
  | 0, _ => false
  | _+1, .bit b x => b ^^ parity x

/-- Bilinear upper-triangular cocycle. This convention is isomorphic to the
    lower-triangular convention by reversing coordinate order. -/
def cocycle : {d : Nat} → Cube d → Cube d → Bool
  | 0, _, _ => false
  | _+1, .bit b x, .bit _ y => (b && parity y) ^^ cocycle x y

theorem xorCube_assoc {d} (x y z : Cube d) :
    xorCube (xorCube x y) z = xorCube x (xorCube y z) := by
  induction x with
  | nil => cases y; cases z; rfl
  | bit b x ih =>
    cases y with
    | bit c y =>
      cases z with
      | bit e z => simp [xorCube, ih]

theorem xorCube_comm {d} (x y : Cube d) : xorCube x y = xorCube y x := by
  induction x with
  | nil => cases y; rfl
  | bit b x ih =>
    cases y with
    | bit c y => simp [xorCube, Bool.xor_comm, ih]

theorem xorCube_zero {d} (x : Cube d) : xorCube x (zeroCube d) = x := by
  induction x with
  | nil => rfl
  | bit b x ih => simp [xorCube, zeroCube, ih]

theorem zeroCube_xor {d} (x : Cube d) : xorCube (zeroCube d) x = x := by
  rw [xorCube_comm, xorCube_zero]

theorem xorCube_self {d} (x : Cube d) : xorCube x x = zeroCube d := by
  induction x with
  | nil => rfl
  | bit b x ih => simp [xorCube, zeroCube, ih]

theorem parity_zero (d : Nat) : parity (zeroCube d) = false := by
  induction d with
  | zero => rfl
  | succ d ih => simp [zeroCube, parity, ih]

theorem parity_xor {d} (x y : Cube d) : parity (xorCube x y) = (parity x ^^ parity y) := by
  induction x with
  | nil => cases y; rfl
  | bit b x ih =>
    cases y with
    | bit c y =>
      simp only [xorCube, parity, ih]
      cases b <;> cases c <;> cases parity x <;> cases parity y <;> rfl

theorem cocycle_zero_right {d} (x : Cube d) : cocycle x (zeroCube d) = false := by
  induction x with
  | nil => rfl
  | bit b x ih => simp [zeroCube, cocycle, parity_zero, ih]

theorem cocycle_zero_left {d} (x : Cube d) : cocycle (zeroCube d) x = false := by
  induction x with
  | nil => rfl
  | bit b x ih => simp [zeroCube, cocycle, ih]

theorem cocycle_add_left {d} (x y z : Cube d) :
    cocycle (xorCube x y) z = (cocycle x z ^^ cocycle y z) := by
  induction x with
  | nil => cases y; cases z; rfl
  | bit b x ih =>
    cases y with
    | bit c y =>
      cases z with
      | bit e z =>
        simp only [xorCube, cocycle, ih]
        cases b <;> cases c <;> cases parity z <;>
          cases cocycle x z <;> cases cocycle y z <;> rfl

theorem cocycle_add_right {d} (x y z : Cube d) :
    cocycle x (xorCube y z) = (cocycle x y ^^ cocycle x z) := by
  induction x with
  | nil => cases y; cases z; rfl
  | bit b x ih =>
    cases y with
    | bit c y =>
      cases z with
      | bit e z =>
        simp only [xorCube, cocycle, parity_xor, ih]
        cases b <;> cases parity y <;> cases parity z <;>
          cases cocycle x y <;> cases cocycle x z <;> rfl

abbrev CT (d : Nat) := Cube d × Bool

def ctMul {d} (x y : CT d) : CT d :=
  (xorCube x.1 y.1, x.2 ^^ y.2 ^^ cocycle x.1 y.1)

def ctOne (d : Nat) : CT d := (zeroCube d, false)

def ctInv {d} (x : CT d) : CT d := (x.1, x.2 ^^ cocycle x.1 x.1)

theorem ctMul_assoc {d} (x y z : CT d) : ctMul (ctMul x y) z = ctMul x (ctMul y z) := by
  rcases x with ⟨x,a⟩; rcases y with ⟨y,b⟩; rcases z with ⟨z,c⟩
  apply Prod.ext
  · exact xorCube_assoc x y z
  · simp only [ctMul, cocycle_add_left, cocycle_add_right]
    cases a <;> cases b <;> cases c <;>
      cases cocycle x y <;> cases cocycle x z <;> cases cocycle y z <;> rfl

theorem ctMul_one {d} (x : CT d) : ctMul x (ctOne d) = x := by
  rcases x with ⟨x,a⟩
  simp [ctMul, ctOne, xorCube_zero, cocycle_zero_right]

theorem ctOne_mul {d} (x : CT d) : ctMul (ctOne d) x = x := by
  rcases x with ⟨x,a⟩
  simp [ctMul, ctOne, zeroCube_xor, cocycle_zero_left]

theorem ctMul_inv {d} (x : CT d) : ctMul x (ctInv x) = ctOne d := by
  rcases x with ⟨x,a⟩
  simp only [ctMul, ctInv, ctOne, xorCube_self]
  cases a <;> cases cocycle x x <;> rfl

theorem ctInv_mul {d} (x : CT d) : ctMul (ctInv x) x = ctOne d := by
  rcases x with ⟨x,a⟩
  simp only [ctMul, ctInv, ctOne, xorCube_self]
  cases a <;> cases cocycle x x <;> rfl

/-- Coordinate vectors and projections. -/
def basis : {d : Nat} → Fin d → Cube d
  | 0, i => Fin.elim0 i
  | d+1, i => Fin.cases (.bit true (zeroCube d)) (fun j => .bit false (basis j)) i

def coordinate : {d : Nat} → Cube d → Fin d → Bool
  | 0, _, i => Fin.elim0 i
  | _+1, .bit b x, i => Fin.cases b (coordinate x) i

theorem basis_zero {d} : basis (0 : Fin (d+1)) = Cube.bit true (zeroCube d) := by
  simp [basis]

theorem basis_succ {d} (i : Fin d) : basis i.succ = Cube.bit false (basis i) := by
  simp [basis]

theorem coordinate_zero {d} (i : Fin d) : coordinate (zeroCube d) i = false := by
  induction d with
  | zero => exact Fin.elim0 i
  | succ d ih => refine Fin.cases ?_ (fun j => ?_) i
                 · simp [coordinate, zeroCube]
                 · simp [coordinate, zeroCube, ih]

theorem coordinate_basis {d} (i j : Fin d) : coordinate (basis i) j = decide (i = j) := by
  induction d with
  | zero => exact Fin.elim0 i
  | succ d ih =>
    refine Fin.cases ?_ (fun i => ?_) i
    · refine Fin.cases ?_ (fun j => ?_) j
      · simp [coordinate, basis_zero]
      · simp [coordinate, basis_zero, coordinate_zero, Fin.succ_ne_zero, eq_comm]
    · refine Fin.cases ?_ (fun j => ?_) j
      · simp [coordinate, basis_succ, Fin.succ_ne_zero]
      · simp [coordinate, basis_succ, ih]

theorem coordinate_xor {d} (x y : Cube d) (i : Fin d) :
    coordinate (xorCube x y) i = (coordinate x i ^^ coordinate y i) := by
  induction x with
  | nil => exact Fin.elim0 i
  | bit b x ih =>
    cases y with
    | bit c y =>
      refine Fin.cases ?_ (fun j => ?_) i
      · simp [coordinate, xorCube]
      · simp [coordinate, xorCube, ih]

theorem parity_basis {d} (i : Fin d) : parity (basis i) = true := by
  induction d with
  | zero => exact Fin.elim0 i
  | succ d ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [basis_zero, parity, parity_zero]
    · simp [basis_succ, parity, ih]

theorem cocycle_basis_self {d} (i : Fin d) : cocycle (basis i) (basis i) = false := by
  induction d with
  | zero => exact Fin.elim0 i
  | succ d ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [basis_zero, cocycle, parity_zero, cocycle_zero_right]
    · simp [basis_succ, cocycle, ih]

theorem cocycle_basis {d} (i j : Fin d) : cocycle (basis i) (basis j) = decide (i < j) := by
  induction d with
  | zero => exact Fin.elim0 i
  | succ d ih =>
    refine Fin.cases ?_ (fun i => ?_) i
    · refine Fin.cases ?_ (fun j => ?_) j
      · simp [cocycle_basis_self]
      · simp [basis_zero, basis_succ, cocycle, parity_basis, cocycle_zero_left]
    · refine Fin.cases ?_ (fun j => ?_) j
      · simp [basis_zero, basis_succ, cocycle, cocycle_zero_right]
      · simp [basis_succ, cocycle, ih]

def ctGen {d} (i : Fin d) : CT d := (basis i, false)

def ctZ (d : Nat) : CT d := (zeroCube d, true)

theorem ctGen_square {d} (i : Fin d) : ctMul (ctGen i) (ctGen i) = ctOne d := by
  simp [ctMul, ctGen, ctOne, xorCube_self, cocycle_basis_self]

theorem ctGen_ne_one {d} (i : Fin d) : ctGen i ≠ ctOne d := by
  intro h
  have he := congrArg (fun p : CT d => coordinate p.1 i) h
  simp [ctGen, ctOne, coordinate_basis, coordinate_zero] at he

theorem ctGen_inj {d} (i j : Fin d) (h : ctGen i = ctGen j) : i=j := by
  have he := congrArg (fun p : CT d => coordinate p.1 i) h
  simp [ctGen, coordinate_basis] at he
  exact he.symm

theorem ctZ_ne_one (d : Nat) : ctZ d ≠ ctOne d := by
  intro h
  have he := congrArg Prod.snd h
  simp [ctZ,ctOne] at he

/-- Distinct generators have commutator z; the order-four relation is the
    obstruction to 4-cycles. -/
theorem ctGen_pair_square {d} (i j : Fin d) (hij : i ≠ j) :
    ctMul (ctMul (ctGen i) (ctGen j)) (ctMul (ctGen i) (ctGen j)) = ctZ d := by
  simp only [ctMul, ctGen, ctZ, xorCube_self, Bool.xor_self, Bool.false_xor,
    cocycle_add_left, cocycle_add_right, cocycle_basis_self, Bool.xor_false]
  rw [cocycle_basis, cocycle_basis]
  by_cases h : i < j
  · have hn : ¬ j < i := by omega
    simp [h,hn]
  · have hp : j < i := by
      have hv : i.val ≠ j.val := fun he => hij (Fin.eq_of_val_eq he)
      omega
    simp [h,hp]


theorem ct_left_cancel {d} (a b c : CT d) (h : ctMul a b = ctMul a c) : b = c := by
  have he := congrArg (ctMul (ctInv a)) h
  rw [← ctMul_assoc, ← ctMul_assoc, ctInv_mul, ctOne_mul, ctOne_mul] at he
  exact he

theorem ct_right_gen_involution {d} (x : CT d) (i : Fin d) :
    ctMul (ctMul x (ctGen i)) (ctGen i) = x := by
  rw [ctMul_assoc, ctGen_square, ctMul_one]

def ctWord {d : Nat} : List (Fin d) → CT d
  | [] => ctOne d
  | i::is => ctMul (ctGen i) (ctWord is)

theorem ctWord_append {d} (l r : List (Fin d)) : ctWord (l++r) = ctMul (ctWord l) (ctWord r) := by
  induction l with
  | nil => simp [ctWord, ctOne_mul]
  | cons i l ih => simp [ctWord, ih, ctMul_assoc]

def xorWord {d : Nat} : List (Fin d) → Cube d
  | [] => zeroCube d
  | i::is => xorCube (basis i) (xorWord is)

theorem ctWord_proj {d} (l : List (Fin d)) : (ctWord l).1 = xorWord l := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [ctWord, ctMul, ctGen, xorWord, ih]

theorem xorWord_succ {d} (l : List (Fin d)) :
    xorWord (l.map Fin.succ) = Cube.bit false (xorWord l) := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [xorWord, basis_succ, ih, xorCube]

def baseWord : {d : Nat} → Cube d → List (Fin d)
  | 0, _ => []
  | _+1, .bit b x => if b then 0 :: (baseWord x).map Fin.succ else (baseWord x).map Fin.succ

theorem baseWord_proj {d} (x : Cube d) : xorWord (baseWord x) = x := by
  induction x with
  | nil => rfl
  | bit b x ih =>
    cases b <;> simp [baseWord, xorWord, xorWord_succ, basis_zero, ih, xorCube, zeroCube_xor]

theorem ctWord_omitted {d} (l : List (Fin d)) (i : Fin d) (h : i ∉ l) :
    coordinate (ctWord l).1 i = false := by
  rw [ctWord_proj]
  induction l with
  | nil => exact coordinate_zero i
  | cons j l ih =>
    have hj : j ≠ i := by intro he; subst j; exact h (by simp)
    have hl : i ∉ l := fun he => h (by simp [he])
    simp [xorWord, coordinate_xor, coordinate_basis, hj, ih hl]

theorem ctGen_indispensable {d} (i : Fin d) (l : List (Fin d)) (h : i ∉ l) :
    ctWord l ≠ ctGen i := by
  intro he
  have hh := ctWord_omitted l i h
  rw [he] at hh
  simp [ctGen, coordinate_basis] at hh

theorem ctWord_four {d} (i j k l : Fin d) :
    ctWord [i,j,k,l] = ctMul (ctMul (ctGen i) (ctGen j)) (ctMul (ctGen k) (ctGen l)) := by
  simp [ctWord, ctMul_one, ctMul_assoc]

theorem ctWord_z {d} (i j : Fin d) (h : i ≠ j) : ctWord [i,j,i,j] = ctZ d := by
  rw [ctWord_four, ctGen_pair_square i j h]

theorem ctMul_z {d} (p : CT d) : ctMul p (ctZ d) = (p.1, !p.2) := by
  rcases p with ⟨x,a⟩
  cases a <;> simp [ctMul, ctZ, xorCube_zero, cocycle_zero_right]

/-- The basis involutions generate the entire group in all d>=2. -/
theorem ct_generates {d} (hd : 2 ≤ d) (p : CT d) : ∃ l : List (Fin d), ctWord l = p := by
  let i : Fin d := ⟨0, by omega⟩
  let j : Fin d := ⟨1, by omega⟩
  have hij : i ≠ j := by intro h; have he := congrArg Fin.val h; contradiction
  let l := baseWord p.1
  have hp : (ctWord l).1 = p.1 := by rw [ctWord_proj]; exact baseWord_proj p.1
  by_cases he : (ctWord l).2 = p.2
  · exact ⟨l, Prod.ext hp he⟩
  · refine ⟨l++[i,j,i,j], ?_⟩
    rw [ctWord_append, ctWord_z i j hij, ctMul_z]
    apply Prod.ext
    · exact hp
    · change (!(ctWord l).2) = p.2
      cases h1 : (ctWord l).2 <;> cases h2 : p.2 <;> simp_all

/-- The actual cube adjacency equals right translation by a unique basis
    vector on the elementary abelian quotient. -/
theorem cubeAdj_xor_basis {d} (x : Cube d) (i : Fin d) :
    cubeAdj x (xorCube x (basis i)) = true := by
  induction x with
  | nil => exact Fin.elim0 i
  | bit b x ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · cases b <;> simp [basis_zero, xorCube, xorCube_zero, cubeAdj]
    · cases b <;> simp [basis_succ, xorCube, cubeAdj, ih]

theorem cubeAdj_basis {d} (x y : Cube d) : cubeAdj x y = true ↔ ∃ i : Fin d, y = xorCube x (basis i) := by
  constructor
  · induction x with
    | nil => cases y; simp [cubeAdj]
    | bit b x ih =>
      cases y with
      | bit c y =>
        intro h
        by_cases he : b=c
        · subst c
          have hh : cubeAdj x y = true := by simpa [cubeAdj] using h
          obtain ⟨j,hj⟩ := ih y hh
          exact ⟨j.succ, by simp [basis_succ, xorCube, hj]⟩
        · have hh : x=y := by simpa [cubeAdj, he] using h
          subst y
          refine ⟨0, ?_⟩
          cases b <;> cases c <;> simp_all [basis_zero, xorCube, xorCube_zero]
  · rintro ⟨i,rfl⟩
    exact cubeAdj_xor_basis x i

theorem xorCube_cancel {d} (x y : Cube d) : xorCube x (xorCube x y) = y := by
  rw [← xorCube_assoc, xorCube_self, zeroCube_xor]

def ctAdjacent {d} (x y : CT d) : Prop := ∃ i : Fin d, ctMul x (ctGen i) = y

theorem ctAdjacent_sym {d} (x y : CT d) : ctAdjacent x y ↔ ctAdjacent y x := by
  constructor <;> rintro ⟨i,hi⟩
  · exact ⟨i, by rw [← hi, ct_right_gen_involution]⟩
  · exact ⟨i, by rw [← hi, ct_right_gen_involution]⟩

theorem ctAdjacent_loopless {d} (x : CT d) : ¬ ctAdjacent x x := by
  rintro ⟨i,h⟩
  have he : ctMul x (ctGen i) = ctMul x (ctOne d) := by rwa [ctMul_one]
  exact ctGen_ne_one i (ct_left_cancel _ _ _ he)

theorem ctAdjacent_parity {d} (x y : CT d) (h : ctAdjacent x y) :
    parity y.1 = !parity x.1 := by
  obtain ⟨i,rfl⟩ := h
  change parity (xorCube x.1 (basis i)) = !parity x.1
  rw [parity_xor, parity_basis]
  cases parity x.1 <;> rfl

theorem ctAdjacent_cover_iff {d} (x y : CT d) :
    ctAdjacent x y ↔ cubeAdj x.1 y.1 = true ∧
      y.2 = (x.2 ^^ cocycle x.1 (xorCube x.1 y.1)) := by
  constructor
  · rintro ⟨i,rfl⟩
    change cubeAdj x.1 (xorCube x.1 (basis i)) = true ∧
      (x.2 ^^ false ^^ cocycle x.1 (basis i)) =
        (x.2 ^^ cocycle x.1 (xorCube x.1 (xorCube x.1 (basis i))))
    simp [cubeAdj_xor_basis, xorCube_cancel]
  · rintro ⟨h,hc⟩
    obtain ⟨i,hi⟩ := (cubeAdj_basis x.1 y.1).mp h
    refine ⟨i, Prod.ext hi.symm ?_⟩
    change (x.2 ^^ false ^^ cocycle x.1 (basis i)) = y.2
    rw [hc,hi,xorCube_cancel, Bool.xor_false]

/-- No simple 4-cycle. Only the two opposite-vertex inequalities are needed. -/
theorem ct_no_square {d} (a b c e : CT d)
    (hab : ctAdjacent a b) (hbc : ctAdjacent b c)
    (hce : ctAdjacent c e) (hea : ctAdjacent e a)
    (hac : a ≠ c) (hbe : b ≠ e) : False := by
  obtain ⟨i,hi⟩ := hab
  obtain ⟨j,hj⟩ := hbc
  obtain ⟨k,hk⟩ := hce
  obtain ⟨l,hl⟩ := hea
  have hij : i ≠ j := by intro h; subst j; rw [← hi, ct_right_gen_involution] at hj; exact hac hj
  have hjk : j ≠ k := by intro h; subst k; rw [← hj, ct_right_gen_involution] at hk; exact hbe hk
  have hkl : k ≠ l := by intro h; subst l; rw [← hk, ct_right_gen_involution] at hl; exact hac hl.symm
  have hli : l ≠ i := by intro h; subst l; rw [← hl, ct_right_gen_involution] at hi; exact hbe hi.symm
  have hloop : ctMul a (ctMul (ctMul (ctGen i) (ctGen j)) (ctMul (ctGen k) (ctGen l))) = a := by
    rw [← ctMul_assoc a, ← ctMul_assoc a, hi, hj, ← ctMul_assoc c, hk, hl]
  have hprod : ctMul (ctMul (ctGen i) (ctGen j)) (ctMul (ctGen k) (ctGen l)) = ctOne d := by
    apply ct_left_cancel a
    rw [hloop,ctMul_one]
  have hci := congrArg (fun p : CT d => coordinate p.1 i) hprod
  have hki : k = i := by
    simp [ctMul, ctGen, ctOne, coordinate_xor, coordinate_basis, coordinate_zero, Ne.symm hij, hli] at hci
    exact hci
  have hcj := congrArg (fun p : CT d => coordinate p.1 j) hprod
  have hlj : l = j := by
    simp [ctMul, ctGen, ctOne, coordinate_xor, coordinate_basis, coordinate_zero, hij, Ne.symm hjk] at hcj
    exact hcj
  subst k; subst l
  rw [ctGen_pair_square i j hij] at hprod
  exact ctZ_ne_one d hprod


def finToBool (i : Fin 2) : Bool := decide (i.val = 1)
def boolToFin (b : Bool) : Fin 2 := if b then 1 else 0

theorem finToBool_boolToFin (b : Bool) : finToBool (boolToFin b) = b := by
  cases b <;> decide

theorem boolToFin_finToBool (i : Fin 2) : boolToFin (finToBool i) = i := by
  refine Fin.cases ?_ (fun j => ?_) i
  · decide
  · refine Fin.cases ?_ (fun j => Fin.elim0 j) j
    decide

def ctMatch {d} (x y : Cube d) (i : Fin 2) : Fin 2 :=
  boolToFin (finToBool i ^^ cocycle x (xorCube x y))

theorem ctMatch_inv {d} (x y : Cube d) (h : cubeAdj x y = true) (i : Fin 2) :
    ctMatch y x (ctMatch x y i) = i := by
  obtain ⟨j,rfl⟩ := (cubeAdj_basis x y).mp h
  have he : xorCube (xorCube x (basis j)) x = basis j := by
    rw [xorCube_comm, xorCube_cancel]
  unfold ctMatch
  rw [finToBool_boolToFin, xorCube_cancel, he, cocycle_add_left, cocycle_basis_self, Bool.xor_false]
  have hf : (finToBool i ^^ cocycle x (basis j) ^^ cocycle x (basis j)) = finToBool i := by
    rw [Bool.xor_assoc, Bool.xor_self, Bool.xor_false]
  rw [hf,boolToFin_finToBool]

def ctAdjB {d} (x y : CT d) : Bool :=
  cubeAdj x.1 y.1 && decide (y.2 = (x.2 ^^ cocycle x.1 (xorCube x.1 y.1)))

theorem ctAdjB_iff {d} (x y : CT d) : ctAdjB x y = true ↔ ctAdjacent x y := by
  rw [ctAdjacent_cover_iff]
  simp [ctAdjB]

def ctVertices (d : Nat) : List (CT d) :=
  (vertices d).flatMap (fun x => [(x,false),(x,true)])

theorem ssum_flatMap (xs : List α) (g : α → List β) (f : β → Int) :
    ssum (xs.flatMap g) f = ssum xs (fun x => ssum (g x) f) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.flatMap_cons, ssum_append, ssum_cons, ih]

theorem ctVertices_nodup (d : Nat) : (ctVertices d).Nodup := by
  have h (xs : List (Cube d)) (hn : xs.Nodup) :
      (xs.flatMap (fun x => [(x,false),(x,true)])).Nodup := by
    induction xs with
    | nil => simp
    | cons x xs ih =>
      rw [List.nodup_cons] at hn
      rw [List.flatMap_cons,List.nodup_append]
      refine ⟨by simp,ih hn.2,?_⟩
      intro a ha b hb he
      obtain ⟨y,hy,hyb⟩ := List.mem_flatMap.mp hb
      have ha' : a.1 = x := by simp at ha; rcases ha with h | h <;> simp [h]
      have hb' : b.1 = y := by simp at hyb; rcases hyb with h | h <;> simp [h]
      rw [he,hb'] at ha'
      subst y
      exact hn.1 hy
  exact h _ (vertices_nodup d)

theorem ctVertices_all {d} (p : CT d) : p ∈ ctVertices d := by
  apply List.mem_flatMap.mpr
  refine ⟨p.1,vertices_all _,?_⟩
  rcases p with ⟨x,b⟩
  cases b <;> simp

theorem ctVertices_length (d : Nat) : (ctVertices d).length = 2*2^d := by
  unfold ctVertices
  rw [List.length_flatMap]
  have h (xs : List (Cube d)) :
      (xs.map (fun x => ([(x,false),(x,true)] : List (CT d)).length)).sum = 2*xs.length := by
    induction xs with
    | nil => simp
    | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons,List.length_nil]
      change 2 + (xs.map (fun x => ([(x,false),(x,true)] : List (CT d)).length)).sum = 2*(xs.length+1)
      rw [ih]; omega
  rw [h,vertices_length]

theorem finRange_two : List.finRange 2 = [0,1] := by decide

theorem ct_count_fibers {d} (S : CT d → Bool) :
    countI (ctVertices d) S =
      ssum (vertices d) (fiberCount (fun x i => S (x,finToBool i))) := by
  rw [countI_eq_sum,ctVertices,ssum_flatMap]
  apply ssum_congr
  intro x hx
  simp [fiberCount,countI_eq_sum,finRange_two,finToBool]

def ctDegree {d} (S : CT d → Bool) (x : CT d) : Int :=
  countI (ctVertices d) (fun y => ctAdjB x y && S y)

theorem ct_degree_cover {d} (S : CT d → Bool) (x : Cube d) (i : Fin 2) :
    ctDegree S (x,finToBool i) =
      selectedDegree (vertices d) cubeAdj ctMatch (fun y j => S (y,finToBool j)) x i := by
  unfold ctDegree selectedDegree
  rw [countI_eq_sum,ctVertices,ssum_flatMap,countI_eq_sum]
  apply ssum_congr
  intro y hy
  cases h : cubeAdj x y
  · simp [ctAdjB,h]
  · cases e : (finToBool i ^^ cocycle x (xorCube x y)) <;>
      simp [ctAdjB,h,ctMatch,finToBool_boolToFin,e]

/-- Independent means no two selected vertices are adjacent. -/
def ctIndependent {d} (S : CT d → Bool) : Prop :=
  ∀ x y, S x = true → S y = true → ¬ ctAdjacent x y

theorem ct_gen_perm {d} (i : Fin d) :
    ((ctVertices d).map (fun p => ctMul p (ctGen i))).Perm (ctVertices d) := by
  have hinj : ∀ p q : CT d, ctMul p (ctGen i) = ctMul q (ctGen i) → p=q := by
    intro p q he
    have hh := congrArg (fun t => ctMul t (ctGen i)) he
    simp only [ct_right_gen_involution] at hh
    exact hh
  apply (List.perm_ext_iff_of_nodup
      (nodup_map_inj _ _ (ctVertices_nodup d) hinj) (ctVertices_nodup d)).mpr
  intro p
  exact ⟨fun _ => ctVertices_all _,fun _ => List.mem_map.mpr ⟨ctMul p (ctGen i),ctVertices_all _,ct_right_gen_involution p i⟩⟩

theorem ct_count_gen {d} (i : Fin d) (S : CT d → Bool) :
    countI (ctVertices d) (fun p => S (ctMul p (ctGen i))) = countI (ctVertices d) S := by
  rw [countI_eq_sum,countI_eq_sum,← ssum_map (ctVertices d) (fun p => ctMul p (ctGen i)) (fun p => if S p then 1 else 0)]
  exact ssum_perm (ct_gen_perm i) _

/-- The matching by a generator proves that no independent set exceeds half. -/
theorem ct_independence_upper {d} (hd : 1 ≤ d) (S : CT d → Bool) (hS : ctIndependent S) :
    2*countI (ctVertices d) S ≤ ((ctVertices d).length : Int) := by
  let i : Fin d := ⟨0,by omega⟩
  have h := ct_count_gen i S
  have hlen : ssum (ctVertices d) (fun _ => 1) = ((ctVertices d).length : Int) := by simp [ssum_const]
  have hh : countI (ctVertices d) S + countI (ctVertices d) (fun p => S (ctMul p (ctGen i))) ≤
      ((ctVertices d).length : Int) := by
    rw [countI_eq_sum,countI_eq_sum,← ssum_add,← hlen]
    apply ssum_le
    intro p hp
    have ha : ctAdjacent p (ctMul p (ctGen i)) := ⟨i,rfl⟩
    cases h1 : S p <;> cases h2 : S (ctMul p (ctGen i)) <;> simp
    exact False.elim (hS p _ h1 h2 ha)
  omega

def paritySet {d} (p : CT d) : Bool := parity p.1

theorem ct_parity_independent {d} : ctIndependent (@paritySet d) := by
  intro x y hx hy ha
  have hh := ctAdjacent_parity x y ha
  unfold paritySet at hx hy
  simp [hx,hy] at hh

theorem ct_parity_half {d} (hd : 1 ≤ d) :
    2*countI (ctVertices d) (@paritySet d) = ((ctVertices d).length : Int) := by
  let i : Fin d := ⟨0,by omega⟩
  have h := ct_count_gen i (@paritySet d)
  have he : (fun p : CT d => paritySet (ctMul p (ctGen i))) = (fun p => !paritySet p) := by
    funext p
    exact ctAdjacent_parity p _ ⟨i,rfl⟩
  rw [he] at h
  have hh := countI_complement (ctVertices d) (@paritySet d)
  omega

/-- The cube-cover bound is now a literal induced-degree theorem on the group. -/
theorem ct_majority_degree_lower {d} (S : CT d → Bool) (k : Int) (hk : 0 ≤ k)
    (hmajor : ((ctVertices d).length : Int) < 2*countI (ctVertices d) S)
    (hdeg : ∀ p, S p = true → ctDegree S p ≤ k) : (d : Int) ≤ 2*k*k := by
  have hm : (2 : Int)*(2^d : Nat) < 2*ssum (vertices d) (fiberCount (fun x i => S (x,finToBool i))) := by
    rw [ct_count_fibers,ctVertices_length] at hmajor
    simpa [Int.natCast_mul] using hmajor
  have h := cube_cover_lower_bound ctMatch (fun x i => S (x,finToBool i)) k hk ctMatch_inv hm (by
    intro x i hi
    rw [← ct_degree_cover]
    exact hdeg _ hi)
  exact h

/-- A non-induced cube subgraph is an injective adjacency-preserving map. -/
def cubeEmbeds (n d : Nat) : Prop := ∃ f : Cube n → CT d,
    (∀ x y, f x = f y → x=y) ∧
    ∀ x y, cubeAdj x y = true → ctAdjacent (f x) (f y)

theorem ct_no_large_cube {n d} (hn : 2 ≤ n) : ¬ cubeEmbeds n d := by
  rintro ⟨f,hinj,hpres⟩
  let i : Fin n := ⟨0,by omega⟩
  let j : Fin n := ⟨1,by omega⟩
  have hij : i ≠ j := by intro h; have he := congrArg Fin.val h; contradiction
  let a := zeroCube n
  let b := basis i
  let c := xorCube (basis i) (basis j)
  let e := basis j
  have hab : cubeAdj a b = true := by
    dsimp [a,b]; rw [cubeAdj_basis]; exact ⟨i,(zeroCube_xor _).symm⟩
  have hbc : cubeAdj b c = true := cubeAdj_xor_basis b j
  have hce : cubeAdj c e = true := by
    rw [cubeAdj_sym]; dsimp [c,e]; rw [xorCube_comm]; exact cubeAdj_xor_basis _ _
  have hea : cubeAdj e a = true := by
    rw [cubeAdj_sym]; dsimp [a,e]; rw [cubeAdj_basis]; exact ⟨j,(zeroCube_xor _).symm⟩
  have hac : f a ≠ f c := by
    intro h
    have he := congrArg (fun x => coordinate x i) (hinj _ _ h)
    simp [a,c,coordinate_zero,coordinate_xor,coordinate_basis,Ne.symm hij] at he
  have hbe : f b ≠ f e := by
    intro h
    have he := congrArg (fun x => coordinate x i) (hinj _ _ h)
    simp [b,e,coordinate_basis,Ne.symm hij] at he
  exact ct_no_square _ _ _ _ (hpres _ _ hab) (hpres _ _ hbc) (hpres _ _ hce) (hpres _ _ hea) hac hbe

theorem ct_cube_one {d} (hd : 1 ≤ d) : cubeEmbeds 1 d := by
  let i : Fin d := ⟨0,by omega⟩
  let f : Cube 1 → CT d := fun x => if parity x then ctGen i else ctOne d
  refine ⟨f,?_,?_⟩
  · intro x y h
    cases x with
    | bit b x => cases x; cases y with
      | bit c y => cases y; cases b <;> cases c <;> simp [f,parity] at h ⊢
                     <;> exact False.elim (ctGen_ne_one i (by first | exact h | exact h.symm))
  · intro x y h
    cases x with
    | bit b x => cases x; cases y with
      | bit c y =>
        cases y
        cases b <;> cases c <;> simp [cubeAdj,cubeAdj_loopless] at h
        · exact ⟨i, by simp [f,parity,ctOne_mul]⟩
        · exact ⟨i, by simp [f,parity,ctGen_square]⟩

/-- Source-faithful negation of the proposed Q7.7 bound. Given any function
    B on the maximum cube dimension, there exists a finite bipartite graph
    realized by the indispensable generating involutions of an explicit
    group, whose maximum cube dimension is one and for every induced set
    larger than an independent maximum there is a vertex of degree > B 1.
    The group axioms, generation, irredundance, independence equality and
    cube embedding assertions are all established in this file. -/
theorem question77_counterexample (B : Nat → Nat) :
    ∃ d : Nat, 2 ≤ d ∧
      (ctVertices d).Nodup ∧ (∀ p : CT d, p ∈ ctVertices d) ∧
      (∀ x y z : CT d, ctMul (ctMul x y) z = ctMul x (ctMul y z)) ∧
      (∀ x : CT d, ctMul x (ctOne d) = x ∧ ctMul (ctOne d) x = x ∧
        ctMul x (ctInv x) = ctOne d ∧ ctMul (ctInv x) x = ctOne d) ∧
      (∀ i : Fin d, ctGen i ≠ ctOne d ∧ ctMul (ctGen i) (ctGen i) = ctOne d) ∧
      (∀ i j : Fin d, ctGen i = ctGen j → i=j) ∧
      (∀ p : CT d, ∃ l : List (Fin d), ctWord l = p) ∧
      (∀ i : Fin d, ∀ l : List (Fin d), i ∉ l → ctWord l ≠ ctGen i) ∧
      (∀ x : CT d, ¬ ctAdjacent x x) ∧
      (∀ x y : CT d, ctAdjacent x y ↔ ctAdjacent y x) ∧
      (∀ x y : CT d, ctAdjacent x y → parity y.1 = !parity x.1) ∧
      cubeEmbeds 1 d ∧ (∀ n, 2 ≤ n → ¬ cubeEmbeds n d) ∧
      (∀ S : CT d → Bool, ctIndependent S → 2*countI (ctVertices d) S ≤ ((ctVertices d).length : Int)) ∧
      (∃ S : CT d → Bool, ctIndependent S ∧ 2*countI (ctVertices d) S = ((ctVertices d).length : Int)) ∧
      (∀ S : CT d → Bool, ((ctVertices d).length : Int) < 2*countI (ctVertices d) S →
        ∃ p : CT d, S p = true ∧ (B 1 : Int) < ctDegree S p) := by
  let d := 2*(B 1)*(B 1)+2
  have hd : 2 ≤ d := by dsimp [d]; omega
  refine ⟨d,hd,ctVertices_nodup d,ctVertices_all,ctMul_assoc,
    fun x => ⟨ctMul_one x,ctOne_mul x,ctMul_inv x,ctInv_mul x⟩,
    fun i => ⟨ctGen_ne_one i,ctGen_square i⟩,ctGen_inj,
    ct_generates hd,ctGen_indispensable,ctAdjacent_loopless,ctAdjacent_sym,ctAdjacent_parity,ct_cube_one (by omega),
    fun n hn => ct_no_large_cube hn,ct_independence_upper (by omega),
    ⟨paritySet,ct_parity_independent,ct_parity_half (by omega)⟩,?_⟩
  intro S hs
  classical
  by_cases he : ∃ p : CT d, S p = true ∧ (B 1 : Int) < ctDegree S p
  · exact he
  · exfalso
    have hb : ∀ p, S p = true → ctDegree S p ≤ (B 1 : Int) := by
      intro p hp
      by_cases hh : (B 1 : Int) < ctDegree S p
      · exact False.elim (he ⟨p,hp,hh⟩)
      · omega
    have h := ct_majority_degree_lower S (B 1 : Int) (by omega) hs hb
    dsimp [d] at h
    omega

end CoverTransfer41
