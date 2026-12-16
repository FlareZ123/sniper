import Std

/-! Independent core-Lean certificate for the Tărnăuceanu–Fodor witness.
    No Mathlib, external packages, native_decide, or sorry. -/
namespace AbelianOrderSumReview

/-- The order of residue x in the additive cyclic group modulo n. -/
def cyclicOrder (n x : Nat) : Nat := n / Nat.gcd n x

theorem cyclicOrder_dvd_iff {n x k : Nat} (hn : 0 < n) :
    cyclicOrder n x ∣ k ↔ n ∣ k * x := by
  rw [cyclicOrder, Nat.div_dvd_iff_dvd_mul (Nat.gcd_dvd_left n x) (Nat.gcd_pos_of_pos_left x hn)]
  rw [Nat.mul_comm (Nat.gcd n x) k, Nat.dvd_mul_gcd_iff_dvd_mul]

/-- The dependent tuple of cyclic residues in a product of cyclic groups. -/
def Tuple : List Nat → Type
  | [] => Unit
  | n :: ns => Fin n × Tuple ns

def tupleOrder : (ns : List Nat) → Tuple ns → Nat
  | [], _ => 1
  | n :: ns, x => Nat.lcm (cyclicOrder n x.1.val) (tupleOrder ns x.2)

def annihilates : (ns : List Nat) → Tuple ns → Nat → Prop
  | [], _, _ => True
  | n :: ns, x, k => n ∣ k * x.1.val ∧ annihilates ns x.2 k

theorem tupleOrder_dvd_iff (ns : List Nat) (x : Tuple ns) (k : Nat)
    (h : ∀ n ∈ ns, 0 < n) : tupleOrder ns x ∣ k ↔ annihilates ns x k := by
  induction ns with
  | nil => simp [tupleOrder, annihilates]
  | cons n ns ih =>
    change Nat.lcm (cyclicOrder n x.1.val) (tupleOrder ns x.2) ∣ k ↔
      n ∣ k * x.1.val ∧ annihilates ns x.2 k
    rw [Nat.lcm_dvd_iff, cyclicOrder_dvd_iff (h n (by simp)),
        ih x.2 (fun m hm => h m (by simp [hm]))]

abbrev Mass := List (Nat × Nat)

/-- Evaluate a statistic on the multiset represented by weighted order masses. -/
def massEval (f : Nat → Nat) : Mass → Nat
  | [] => 0
  | (a, c) :: xs => c * f a + massEval f xs

/-- Insert one weighted order, merging an existing equal order. -/
def addMass (a c : Nat) : Mass → Mass
  | [] => [(a,c)]
  | (b,d) :: xs => if a = b then (b,d+c) :: xs else (b,d) :: addMass a c xs

theorem eval_addMass (f : Nat → Nat) (a c : Nat) (xs : Mass) :
    massEval f (addMass a c xs) = c * f a + massEval f xs := by
  induction xs with
  | nil => simp [addMass, massEval]
  | cons hd xs ih =>
    rcases hd with ⟨b,d⟩
    by_cases h : a = b
    · subst b
      simp [addMass, massEval, Nat.add_mul, Nat.add_comm, Nat.add_left_comm]
    · simp [addMass, massEval, h, ih, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

def compact : Mass → Mass
  | [] => []
  | (a,c) :: xs => addMass a c (compact xs)

theorem eval_compact (f : Nat → Nat) (xs : Mass) :
    massEval f (compact xs) = massEval f xs := by
  induction xs with
  | nil => rfl
  | cons hd xs ih =>
    rcases hd with ⟨a,c⟩
    simp [compact, massEval, eval_addMass, ih]

def rawWith (a c : Nat) (ys : Mass) : Mass :=
  ys.map (fun (b,d) => (Nat.lcm a b, c*d))

def rawConv (xs ys : Mass) : Mass :=
  xs.flatMap (fun (a,c) => rawWith a c ys)

def conv (xs ys : Mass) : Mass := compact (rawConv xs ys)

theorem eval_append (f : Nat → Nat) (xs ys : Mass) :
    massEval f (xs ++ ys) = massEval f xs + massEval f ys := by
  induction xs with
  | nil => simp [massEval]
  | cons hd xs ih =>
    rcases hd with ⟨a,c⟩
    simp [massEval, ih, Nat.add_assoc]

theorem eval_rawWith (f : Nat → Nat) (a c : Nat) (ys : Mass) :
    massEval f (rawWith a c ys) = c * massEval (fun b => f (Nat.lcm a b)) ys := by
  induction ys with
  | nil => simp [rawWith, massEval]
  | cons hd ys ih =>
    rcases hd with ⟨b,d⟩
    change (c*d) * f (Nat.lcm a b) + massEval f (rawWith a c ys) =
      c * (d * f (Nat.lcm a b) + massEval (fun b => f (Nat.lcm a b)) ys)
    rw [ih, Nat.mul_add, Nat.mul_assoc]

theorem eval_rawConv (f : Nat → Nat) (xs ys : Mass) :
    massEval f (rawConv xs ys) =
      massEval (fun a => massEval (fun b => f (Nat.lcm a b)) ys) xs := by
  induction xs with
  | nil => rfl
  | cons hd xs ih =>
    rcases hd with ⟨a,c⟩
    change massEval f (rawWith a c ys ++ rawConv xs ys) =
      c * massEval (fun b => f (Nat.lcm a b)) ys +
      massEval (fun a => massEval (fun b => f (Nat.lcm a b)) ys) xs
    rw [eval_append, eval_rawWith, ih]

theorem eval_conv (f : Nat → Nat) (xs ys : Mass) :
    massEval f (conv xs ys) =
      massEval (fun a => massEval (fun b => f (Nat.lcm a b)) ys) xs := by
  rw [conv, eval_compact, eval_rawConv]

/-- Directly enumerate each cyclic factor, then merge equal orders. -/
def cyclicMass (n : Nat) : Mass :=
  compact ((List.finRange n).map (fun x => (cyclicOrder n x.val, 1)))

theorem eval_cyclicMass (n : Nat) (f : Nat → Nat) :
    massEval f (cyclicMass n) = ((List.finRange n).map (fun x => f (cyclicOrder n x.val))).sum := by
  rw [cyclicMass, eval_compact]
  generalize List.finRange n = xs
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [massEval, ih]

/-- All order multiplicities of a direct product, computed by lcm convolution. -/
def tupleMass : List Nat → Mass
  | [] => [(1,1)]
  | n :: ns => conv (cyclicMass n) (tupleMass ns)

/-- Independent literal nested sum over all cyclic-residue coordinates. -/
def tupleEval : List Nat → (Nat → Nat) → Nat
  | [], f => f 1
  | n :: ns, f => ((List.finRange n).map (fun x =>
      tupleEval ns (fun b => f (Nat.lcm (cyclicOrder n x.val) b)))).sum

theorem eval_tupleMass (ns : List Nat) (f : Nat → Nat) :
    massEval f (tupleMass ns) = tupleEval ns f := by
  induction ns generalizing f with
  | nil => simp [tupleMass, tupleEval, massEval]
  | cons n ns ih =>
    rw [tupleMass, eval_conv, eval_cyclicMass, tupleEval]
    congr 1
    apply List.map_congr_left
    intro x hx
    exact ih _


/-- The order formula gives the least positive coordinate annihilator. -/
theorem tupleOrder_pos (ns : List Nat) (x : Tuple ns)
    (h : ∀ n ∈ ns, 0 < n) : 0 < tupleOrder ns x := by
  induction ns with
  | nil => simp [tupleOrder]
  | cons n ns ih =>
    change 0 < Nat.lcm (cyclicOrder n x.1.val) (tupleOrder ns x.2)
    apply Nat.lcm_pos
    · exact Nat.div_gcd_pos_of_pos_left _ (h n (by simp))
    · exact ih x.2 (fun m hm => h m (by simp [hm]))

theorem tupleOrder_least (ns : List Nat) (x : Tuple ns)
    (h : ∀ n ∈ ns, 0 < n) :
    0 < tupleOrder ns x ∧ annihilates ns x (tupleOrder ns x) ∧
      ∀ k, 0 < k → annihilates ns x k → tupleOrder ns x ≤ k := by
  refine ⟨tupleOrder_pos ns x h, (tupleOrder_dvd_iff ns x _ h).mp (Nat.dvd_refl _), ?_⟩
  intro k hk ha
  exact Nat.le_of_dvd hk ((tupleOrder_dvd_iff ns x k h).mpr ha)

/-- Explicit enumeration of all coordinate tuples. -/
def enum : (ns : List Nat) → List (Tuple ns)
  | [] => [()]
  | n :: ns => (List.finRange n).flatMap (fun x => (enum ns).map (fun xs => (x,xs)))

theorem enum_mem (ns : List Nat) (x : Tuple ns) : x ∈ enum ns := by
  induction ns with
  | nil =>
    change x ∈ ([()] : List Unit)
    cases x
    exact List.mem_cons_self ..
  | cons n ns ih =>
    change x ∈ (List.finRange n).flatMap (fun a => (enum ns).map (fun xs => (a,xs)))
    apply List.mem_flatMap.mpr
    refine ⟨x.1, List.mem_finRange x.1, ?_⟩
    exact List.mem_map.mpr ⟨x.2, ih x.2, by cases x; rfl⟩

theorem enum_nodup (ns : List Nat) : (enum ns).Nodup := by
  induction ns with
  | nil =>
    change ([()] : List Unit).Nodup
    simp
  | cons n ns ih =>
    change List.Pairwise (· ≠ ·) ((List.finRange n).flatMap
      (fun a => (enum ns).map (fun xs => (a,xs))))
    rw [List.pairwise_flatMap]
    constructor
    · intro a _
      exact List.Pairwise.map (fun xs => (a,xs))
        (fun x y h hxy => h (congrArg Prod.snd hxy)) ih
    · apply List.Pairwise.imp _ (List.nodup_finRange n)
      intro a b hab x hx y hy hxy
      rcases List.mem_map.mp hx with ⟨xx, _, rfl⟩
      rcases List.mem_map.mp hy with ⟨yy, _, rfl⟩
      exact hab (congrArg Prod.fst hxy)

private theorem sum_map_flatMap {α β : Type} (xs : List α) (g : α → List β)
    (f : β → Nat) : ((xs.flatMap g).map f).sum =
      (xs.map (fun a => ((g a).map f).sum)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.map_append, List.sum_append, ih]

theorem eval_enum (ns : List Nat) (f : Nat → Nat) :
    tupleEval ns f = ((enum ns).map (fun x => f (tupleOrder ns x))).sum := by
  induction ns generalizing f with
  | nil =>
    change f 1 = (([()] : List Unit).map (fun _ => f 1)).sum
    simp
  | cons n ns ih =>
    rw [tupleEval, enum, sum_map_flatMap]
    congr 1
    apply List.map_congr_left
    intro x hx
    change tupleEval ns (fun b => f (Nat.lcm (cyclicOrder n x.val) b)) =
      (((enum ns).map (fun xs => (x,xs))).map
        (fun y : Fin n × Tuple ns => f (Nat.lcm (cyclicOrder n y.1.val) (tupleOrder ns y.2)))).sum
    rw [List.map_map]
    exact ih _

theorem mass_eval_is_enum (ns : List Nat) (f : Nat → Nat) :
    massEval f (tupleMass ns) = ((enum ns).map (fun x => f (tupleOrder ns x))).sum :=
  (eval_tupleMass ns f).trans (eval_enum ns f)

private theorem sum_ones_eq_length {α : Type} (xs : List α) :
    (xs.map (fun _ => 1 : α → Nat)).sum = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih, Nat.add_comm]

-- The actual cyclic factor lists. All arithmetic below uses only compact
-- order histograms, not an enumeration of 21 billion tuples.
def G2 := [32,4,4,2,2,2,2,2,2,2]
def G3 := [9,9,9,9]
def G7 := [49]
def H2 := [256,2,2,2,2,2,2,2,2]
def H3 := [9,3,3,3,3,3,3]
def H7 := [7,7]
def G := G2 ++ G3 ++ G7
def H := H2 ++ H3 ++ H7

def psi (ns : List Nat) : Nat := massEval id (tupleMass ns)
def card (ns : List Nat) : Nat := massEval (fun _ => 1) (tupleMass ns)
def countOrder (ns : List Nat) (r : Nat) : Nat :=
  massEval (fun a => if a = r then 1 else 0) (tupleMass ns)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem sylow_arithmetic :
    psi G2 = 1406975 ∧ psi G3 = 58561 ∧ psi G7 = 2101 ∧
    psi H2 = 11185151 ∧ psi H3 = 45925 ∧ psi H7 = 337 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem full_arithmetic :
    card G = 21069103104 ∧ card H = 21069103104 ∧
    psi G = 173109506110475 ∧ psi H = 173109506110475 ∧
    countOrder G 256 = 0 ∧ 0 < countOrder H 256 := by decide


/-- Literal enumeration statements, obtained without reducing the huge tuple lists. -/
theorem actual_counterexample :
    (enum G).Nodup ∧ (enum H).Nodup ∧
    (∀ x : Tuple G, x ∈ enum G) ∧ (∀ y : Tuple H, y ∈ enum H) ∧
    (enum G).length = (enum H).length ∧
    ((enum G).map (tupleOrder G)).sum = ((enum H).map (tupleOrder H)).sum ∧
    ((enum G).map (fun x => if tupleOrder G x = 256 then 1 else 0)).sum = 0 ∧
    0 < ((enum H).map (fun y => if tupleOrder H y = 256 then 1 else 0)).sum := by
  rcases full_arithmetic with ⟨gc,hc,gp,hp,go,ho⟩
  refine ⟨enum_nodup G, enum_nodup H, enum_mem G, enum_mem H, ?_, ?_, ?_, ?_⟩
  · have g := mass_eval_is_enum G (fun _ => 1)
    have h := mass_eval_is_enum H (fun _ => 1)
    simp only [sum_ones_eq_length] at g h
    exact g.symm.trans (gc.trans (hc.symm.trans h))
  · have g := mass_eval_is_enum G id
    have h := mass_eval_is_enum H id
    simpa [id] using g.symm.trans (gp.trans (hp.symm.trans h))
  · exact (mass_eval_is_enum G (fun a => if a = 256 then 1 else 0)).symm.trans go
  · exact (mass_eval_is_enum H (fun a => if a = 256 then 1 else 0)) ▸ ho

#print axioms tupleOrder_least
#print axioms mass_eval_is_enum
#print axioms actual_counterexample
#print axioms tupleOrder_dvd_iff
#print axioms eval_tupleMass
#print axioms sylow_arithmetic
#print axioms full_arithmetic

end AbelianOrderSumReview
