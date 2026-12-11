import Std
set_option warningAsError true
namespace Support50

def sumFin {n : Nat} (f : Fin n → Int) : Int := (List.ofFn f).sum

theorem sumFin_zero (f : Fin 0 → Int) : sumFin f = 0 := by simp [sumFin]

theorem sumFin_succ {n : Nat} (f : Fin (n+1) → Int) :
    sumFin f = f 0 + sumFin (fun i => f i.succ) := by
  simp [sumFin, List.ofFn_succ]

theorem sumFin_add {n : Nat} (f g : Fin n → Int) :
    sumFin (fun i => f i + g i) = sumFin f + sumFin g := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
    simp only [sumFin_succ, ih]
    omega

theorem sumFin_mul {n : Nat} (a : Int) (f : Fin n → Int) :
    sumFin (fun i => a * f i) = a * sumFin f := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih => simp only [sumFin_succ, ih, Int.mul_add]

theorem sumFin_const (n : Nat) (a : Int) : sumFin (fun _ : Fin n => a) = (n : Int) * a := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
    rw [sumFin_succ, ih]
    grind

theorem sumFin_mod2_congr {n : Nat} (f g : Fin n → Int)
    (h : ∀ i, f i % 2 = g i % 2) : sumFin f % 2 = sumFin g % 2 := by
  induction n with
  | zero => simp [sumFin]
  | succ n ih =>
    rw [sumFin_succ, sumFin_succ]
    calc
      _ = (f 0 % 2 + sumFin (fun i => f i.succ) % 2) % 2 := Int.add_emod ..
      _ = (g 0 % 2 + sumFin (fun i => g i.succ) % 2) % 2 := by rw [h 0, ih _ _ (fun i => h i.succ)]
      _ = _ := (Int.add_emod ..).symm

theorem sumFin_delta {n : Nat} (i : Fin n) (a : Int) :
    sumFin (fun j => if j = i then a else 0) = a := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun k => ?_) i
    · rw [sumFin_succ]
      have hz : (fun j : Fin n => if j.succ = (0 : Fin (n+1)) then a else 0) = (fun _ => 0) := by
        funext j
        simp [Fin.succ_ne_zero]
      rw [hz, sumFin_const]
      simp
    · rw [sumFin_succ]
      have hz : (fun j : Fin n => if j.succ = k.succ then a else 0) = (fun j => if j = k then a else 0) := by
        funext j
        simp
      rw [hz, ih]
      simp [Ne.symm (Fin.succ_ne_zero k)]

def SignMatrix {n : Nat} (A : Fin n → Fin n → Int) : Prop :=
  (∀ i, A i i = 0) ∧ (∀ i j, i ≠ j → A i j = 1 ∨ A i j = -1)

def NullVec {n : Nat} (A : Fin n → Fin n → Int) (p : Fin n → Int) : Prop :=
  ∀ i, sumFin (fun j => A i j * p j) = 0

-- Each coordinate of a null vector has the same parity as its total sum.
theorem null_coord_parity {n : Nat} {A : Fin n → Fin n → Int}
    (hA : SignMatrix A) {p : Fin n → Int} (hp : NullVec A p) (i : Fin n) :
    p i % 2 = sumFin p % 2 := by
  have h := sumFin_mod2_congr
    (fun j => A i j * p j + if j = i then p i else 0) p (by
      intro j
      by_cases hj : j = i
      · subst j
        simp [hA.1]
      · rcases hA.2 i j (Ne.symm hj) with ha | ha
        · simp [ha, hj]
        · simp [ha, hj])
  rw [sumFin_add, sumFin_delta, hp i, Int.zero_add] at h
  exact h

-- Even order rules out an odd coordinate.
theorem even_null_divisible {n : Nat} {A : Fin n → Fin n → Int}
    (hA : SignMatrix A) (hn : n % 2 = 0) {p : Fin n → Int} (hp : NullVec A p) :
    ∀ i, p i % 2 = 0 := by
  have h := sumFin_mod2_congr p (fun _ => sumFin p) (null_coord_parity hA hp)
  rw [sumFin_const, Int.mul_emod] at h
  have hn' : (n : Int) % 2 = 0 := by omega
  rw [hn', Int.zero_mul] at h
  have hz : sumFin p % 2 = 0 := by omega
  intro i
  rw [null_coord_parity hA hp i, hz]

-- Integral null vectors vanish by repeated division by two. Rational
-- nonsingularity follows in the manuscript by clearing denominators.
theorem even_null_zero {n : Nat} {A : Fin n → Fin n → Int}
    (hA : SignMatrix A) (hn : n % 2 = 0) (p : Fin n → Int) (hp : NullVec A p) (i : Fin n) : p i = 0 := by
  have aux : ∀ k : Nat, ∀ q : Fin n → Int, NullVec A q → (q i).natAbs = k → q i = 0 := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro q hq hk
      by_cases hz : q i = 0
      · exact hz
      let r : Fin n → Int := fun j => q j / 2
      have hd : ∀ j, q j = 2 * r j := by
        intro j
        have hj := even_null_divisible hA hn hq j
        dsimp [r]
        omega
      have hr : NullVec A r := by
        intro j
        have hx := hq j
        have he : (fun l => A j l * q l) = (fun l => 2 * (A j l * r l)) := by
          funext l
          rw [hd l]
          grind
        rw [he, sumFin_mul] at hx
        omega
      have ha : (q i).natAbs = 2 * (r i).natAbs := by
        rw [hd i, Int.natAbs_mul]
        rfl
      have hpos : 0 < (q i).natAbs := Int.natAbs_pos.mpr hz
      have hlt : (r i).natAbs < k := by omega
      have hri := ih _ hlt r hr rfl
      rw [hd i, hri]
      simp
  exact aux _ p hp rfl

-- Adjacent equal colours in a switched transitive word are twins, apart
-- from the arc between them. The degree formula counts incoming arcs.
def indeg (pre : List Bool) (c : Bool) (post : List Bool) : Nat :=
  pre.count c + post.count (!c)

theorem adjacent_equal_degree (pre post : List Bool) (c : Bool) :
    indeg (pre ++ [c]) c post = indeg pre c (c :: post) + 1 := by
  cases c <;> simp [indeg, List.count_append] <;> omega

def regularWord (w : List Bool) : Prop :=
  ∀ pre c post, w = pre ++ c :: post → indeg pre c post = w.length / 2

theorem regular_no_equal_pair (w : List Bool) (h : regularWord w)
    (pre post : List Bool) (c : Bool) : w ≠ pre ++ c :: c :: post := by
  intro he
  have h1 := h pre c (c::post) he
  have h2 := h (pre++[c]) c post (by simpa [List.append_assoc] using he)
  have hd := adjacent_equal_degree pre post c
  omega

#print axioms null_coord_parity
#print axioms even_null_divisible
#print axioms even_null_zero
#print axioms adjacent_equal_degree
#print axioms regular_no_equal_pair
end Support50
