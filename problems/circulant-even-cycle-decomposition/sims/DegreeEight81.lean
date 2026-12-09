import Std

/-! Independent kernel checks for the new arithmetic and small-support packing
    obligations of the degree-eight circulant theorem. The inherited Hamilton
    switch construction and the general CRT/packing assembly are analytic. -/
namespace DegreeEight81

/-- A cross-pair with a proper intersection divisor cannot reach `h`
    whenever its extra gcd multiplier is at most the missing cofactor. -/
theorem cross_lt (h u c : Nat) (hh : 0 < h) (hu : 0 < u)
    (proper : Nat.gcd h c < h) (bound : u <= h / Nat.gcd h c) :
    Nat.gcd (h * u) c < h := by
  have hd : 0 < Nat.gcd h c := Nat.gcd_pos_of_pos_left c hh
  have hdiv := Nat.gcd_mul_left_dvd_mul_gcd c h u
  have hle : Nat.gcd (h*u) c <= Nat.gcd h c * u := by
    have hp : 0 < Nat.gcd u c := Nat.gcd_pos_of_pos_left c hu
    exact Nat.le_trans (Nat.le_of_dvd (Nat.mul_pos hd hp) hdiv)
      (Nat.mul_le_mul_left _ (Nat.gcd_le_left c hu))
  have heq : Nat.gcd h c * (h / Nat.gcd h c) = h := by
    rw [Nat.mul_comm, Nat.div_mul_cancel (Nat.gcd_dvd_left h c)]
  have hle' : Nat.gcd (h*u) c <= h := by
    calc
      Nat.gcd (h*u) c <= Nat.gcd h c * u := hle
      _ <= Nat.gcd h c * (h / Nat.gcd h c) := Nat.mul_le_mul_left _ bound
      _ = h := heq
  have hne : Not (Nat.gcd (h*u) c = h) := by
    intro eq
    have div := Nat.gcd_dvd_right (h*u) c
    rw [eq] at div
    have := Nat.gcd_eq_left div
    omega
  omega

/-- A proper divisor of an odd positive integer has odd cofactor at least 3. -/
theorem proper_cofactor (h d : Nat) (odd : h % 2 = 1) (_pos : 0 < d)
    (proper : d < h) (div : d ∣ h) : 3 <= h / d := by
  have eq := Nat.div_mul_cancel div
  have cofOdd : (h / d) % 2 = 1 := by
    have e : (h / d * d) % 2 = 1 := by rw [eq, odd]
    rw [Nat.mul_mod] at e
    by_cases hz : (h / d) % 2 = 0
    · simp [hz] at e
    · omega
  have notOne : Not (h / d = 1) := by
    intro eq1
    rw [eq1, Nat.one_mul] at eq
    omega
  have nonneg : 0 <= h / d := Nat.zero_le _
  omega

/-- If 3 is excluded, the cofactor is at least 5. -/
theorem proper_cofactor_no3 (h d : Nat) (odd : h % 2 = 1) (pos : 0 < d)
    (proper : d < h) (div : d ∣ h) (no3 : Not (3 ∣ h)) : 5 <= h / d := by
  have ge := proper_cofactor h d odd pos proper div
  have eq := Nat.div_mul_cancel div
  have cofOdd : (h / d) % 2 = 1 := by
    have e : (h / d * d) % 2 = 1 := by rw [eq, odd]
    rw [Nat.mul_mod] at e
    by_cases hz : (h / d) % 2 = 0
    · simp [hz] at e
    · omega
  have noThree : Not (h / d = 3) := by
    intro e
    apply no3
    exact ⟨d, by simpa [e] using eq.symm⟩
  omega

/-- If 3 and 5 are excluded, the cofactor is at least 7. -/
theorem proper_cofactor_no3_no5 (h d : Nat) (odd : h % 2 = 1) (pos : 0 < d)
    (proper : d < h) (div : d ∣ h) (no3 : Not (3 ∣ h)) (no5 : Not (5 ∣ h)) :
    7 <= h / d := by
  have ge := proper_cofactor_no3 h d odd pos proper div no3
  have eq := Nat.div_mul_cancel div
  have cofOdd : (h / d) % 2 = 1 := by
    have e : (h / d * d) % 2 = 1 := by rw [eq, odd]
    rw [Nat.mul_mod] at e
    by_cases hz : (h / d) % 2 = 0
    · simp [hz] at e
    · omega
  have noFive : Not (h / d = 5) := by
    intro e
    apply no5
    exact ⟨d, by simpa [e] using eq.symm⟩
  omega

/-- For the only case with an extra multiplier 5 and a possible factor 3
    in h, at least one of two coprime proper intersection divisors has
    cofactor greater than 5. -/
theorem one_cofactor_gt_five (h d e : Nat) (hh : 5 < h) (odd : h % 2 = 1)
    (dp : 0 < d) (ep : 0 < e) (dh : d < h) (eh : e < h)
    (dd : d ∣ h) (ed : e ∣ h) (cop : Nat.gcd d e = 1)
    (no5 : Not (5 ∣ h)) : 5 < h / d ∨ 5 < h / e := by
  by_cases hdgt : 5 < h / d
  · exact Or.inl hdgt
  by_cases hegt : 5 < h / e
  · exact Or.inr hegt
  exfalso
  have dge := proper_cofactor h d odd dp dh dd
  have ege := proper_cofactor h e odd ep eh ed
  have deq := Nat.div_mul_cancel dd
  have eeq := Nat.div_mul_cancel ed
  have dod : (h / d) % 2 = 1 := by
    have p : (h / d * d) % 2 = 1 := by rw [deq, odd]
    rw [Nat.mul_mod] at p
    by_cases z : (h / d) % 2 = 0
    · simp [z] at p
    · omega
  have eod : (h / e) % 2 = 1 := by
    have p : (h / e * e) % 2 = 1 := by rw [eeq, odd]
    rw [Nat.mul_mod] at p
    by_cases z : (h / e) % 2 = 0
    · simp [z] at p
    · omega
  have dn5 : Not (h / d = 5) := by
    intro eq
    exact no5 ⟨d, by simpa [eq] using deq.symm⟩
  have en5 : Not (h / e = 5) := by
    intro eq
    exact no5 ⟨e, by simpa [eq] using eeq.symm⟩
  have d3 : h / d = 3 := by omega
  have e3 : h / e = 3 := by omega
  rw [d3] at deq
  rw [e3] at eeq
  have same : d = e := by omega
  rw [same, Nat.gcd_self] at cop
  omega

/-- A scalar table, using literal positive inverse-class representatives. -/
theorem normalized_divisors :
    (∀ a : Fin 7, 0 < a.val ∧ a.val <= 3 → Nat.gcd 7 a.val = 1) ∧
    (∀ a : Fin 9, 0 < a.val ∧ a.val <= 4 →
       Nat.gcd 9 a.val = 1 ∨ (Nat.gcd 9 a.val = 3 ∧ a.val = 3)) ∧
    (∀ a : Fin 11, 0 < a.val ∧ a.val <= 5 → Nat.gcd 11 a.val = 1) ∧
    (∀ a : Fin 13, 0 < a.val ∧ a.val <= 6 → Nat.gcd 13 a.val = 1) ∧
    (∀ a : Fin 15, 0 < a.val ∧ a.val <= 7 →
       Nat.gcd 15 a.val = 1 ∨ Nat.gcd 15 a.val = 3 ∨
       (Nat.gcd 15 a.val = 5 ∧ a.val = 5)) := by decide

/-- Literal undirected edge encoding; equality is unordered endpoint equality. -/
def edge (u v : Nat) : Nat × Nat := (min u v, max u v)

def cycleEdges (p : List Nat) : List (Nat × Nat) :=
  p.zipWith edge (p.tail ++ [p.headD 0])

def circulantEdges (n a b : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun x => [edge x ((x+a)%n), edge x ((x+b)%n)]

def validCycle (n : Nat) (p : List Nat) : Bool :=
  decide (4 <= p.length ∧ p.length % 2 = 0 ∧ p.Nodup) && p.all (fun v => v < n)

def validCert (n a b : Nat) (cs : List (List Nat)) : Bool :=
  cs.all (validCycle n) && (cs.flatMap cycleEdges).isPerm (circulantEdges n a b)

def cert7A : List (List Nat) := [[0,1,3,2],[0,5,4,6],[1,2,4,3,5,6]]
def cert7B : List (List Nat) := [[0,1,3,5],[0,2,4,6],[1,2,3,4,5,6]]

def freePair (n : Nat) (p : List Nat) (d : Nat) : Prop :=
  ∃ x : Fin n, Not (x.val ∈ p) ∧ Not ((x.val+d)%n ∈ p)

/-- The order-7 exceptional cycle can leave a pair at every prescribed
    separation: two explicit partitions suffice for normalized steps 1,2. -/
theorem order7_certs :
    validCert 7 1 2 cert7A = true ∧ validCert 7 1 2 cert7B = true ∧
    (∀ d : Fin 7, d.val > 0 →
       freePair 7 (cert7A.headD []) d.val ∨ freePair 7 (cert7B.headD []) d.val) := by
  unfold freePair
  decide

/-- Each certificate is three simple even cycles and partitions the literal
    edge list; verify the boolean edge check implies its mathematical meaning. -/
theorem cert_edges (n a b : Nat) (cs : List (List Nat))
    (h : validCert n a b cs = true) :
    (cs.flatMap cycleEdges).Perm (circulantEdges n a b) := by
  have t : (cs.flatMap cycleEdges).isPerm (circulantEdges n a b) = true := by
    simp [validCert] at h
    exact h.2
  exact List.isPerm_iff.mp t

def disjointLists (xs ys : List Nat) : Bool := xs.all fun x => !(ys.contains x)

def shiftSquare (n a b x : Nat) : List Nat :=
  [x%n,(x+a)%n,(x+b)%n,(x+a+b)%n]

def twoEdges (n c y z : Nat) : List Nat := [y%n,(y+c)%n,z%n,(z+c)%n]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
/-- Every square with one direction of order five and the other outside the
    order-five subgroup of Z/15 has a translate avoiding any two edges of
    an arbitrary order-five direction.  The finite kernel proof uses the
    full two-start domain, not only selected test cases. -/
theorem order15_packing :
    ∀ a c : Fin 2, ∀ b : Fin 5, ∀ y z : Fin 15,
    ∃ x : Fin 15,
      disjointLists (shiftSquare 15 (3*(a.val+1)) ([1,2,4,5,7].get b) x.val)
        (twoEdges 15 (3*(c.val+1)) y.val z.val) = true := by decide

/-- The literal avoidance predicate has the expected vertex-set meaning. -/
theorem disjointLists_spec (xs ys : List Nat) (h : disjointLists xs ys = true) :
    ∀ x, x ∈ xs → Not (x ∈ ys) := by
  intro x hx hy
  have e := List.all_eq_true.mp h x hx
  simp [List.contains_eq_mem, hy] at e

#print axioms cross_lt
#print axioms proper_cofactor
#print axioms proper_cofactor_no3
#print axioms proper_cofactor_no3_no5
#print axioms one_cofactor_gt_five
#print axioms normalized_divisors
#print axioms order7_certs
#print axioms cert_edges
#print axioms order15_packing
#print axioms disjointLists_spec

end DegreeEight81
