import PresentableOracle36

namespace PresentableOracle2
open PresentableOracle36

/-- Finite Boolean syntax for rational interval unions. `cutLT c` and
    `cutLE c` mean the corresponding initial interval relative to [0,1].
    Boolean combinations give all endpoint conventions, including singleton
    rational endpoints. -/
inductive Query where
  | empty
  | cutLT (c : Rat)
  | cutLE (c : Rat)
  | union (a b : Query)
  | inter (a b : Query)
  | compl (a : Query)

def eval : Query → Rat → Bool
  | .empty, _ => false
  | .cutLT c, x => decide (x < c)
  | .cutLE c, x => decide (x ≤ c)
  | .union a b, x => eval a x || eval b x
  | .inter a b, x => eval a x && eval b x
  | .compl a, x => !(eval a x)

/-- Distinct sample points strictly inside the source ground interval. -/
def point (n : Nat) : Rat := 1 / ((n+2 : Nat) : Rat)

theorem denom_pos (n : Nat) : (0 : Rat) < ((n+2 : Nat) : Rat) := by
  exact Rat.natCast_lt_natCast.mpr (by omega : 0 < n+2)

theorem point_pos (n : Nat) : 0 < point n := by
  unfold point
  rw [Rat.div_def, Rat.one_mul]
  exact Rat.inv_pos.mpr (denom_pos n)

theorem point_lt_one (n : Nat) : point n < 1 := by
  unfold point
  apply (Rat.div_lt_iff (denom_pos n)).2
  rw [Rat.one_mul]
  exact Rat.natCast_lt_natCast.mpr (by omega : 1 < n+2)

theorem point_strict {x y : Nat} (h : x < y) : point y < point x := by
  have hd : ((x+2 : Nat) : Rat) < ((y+2 : Nat) : Rat) :=
    Rat.natCast_lt_natCast.mpr (by omega)
  have hp := Rat.mul_lt_mul_of_pos_left hd (point_pos x)
  have hn : ((x+2 : Nat) : Rat) ≠ 0 := by
    have := denom_pos x
    grind
  have hm : point x * ((x+2 : Nat) : Rat) = 1 := by
    exact Rat.div_mul_cancel hn
  rw [hm] at hp
  unfold point
  exact (Rat.div_lt_iff (denom_pos y)).2 hp

/-- Every pair is oriented-separable by one literal rational cut or its
    complement. No assumed separation property remains in the final theorem. -/
theorem separates (x y : Nat) (h : x ≠ y) :
    ∃ q : Query, eval q (point x) = false ∧ eval q (point y) = true := by
  by_cases hxy : x < y
  · refine ⟨.cutLT (point x), ?_, ?_⟩
    · simp [eval]
    · simp [eval, point_strict hxy]
  · have hyx : y < x := by omega
    refine ⟨.compl (.cutLT (point y)), ?_, ?_⟩
    · simp [eval, point_strict hyx]
    · simp [eval]

def algebra : QueryAlgebra Query where
  mem q n := eval q (point n)
  empty := .empty
  union := .union
  inter := .inter
  mem_empty := by intro n; rfl
  mem_union := by intro a b n; rfl
  mem_inter := by intro a b n; rfl
  separates := separates

/-- Literal interval with independent endpoint-inclusion flags. -/
def interval (lo hi : Rat) (leftClosed rightClosed : Bool) : Query :=
  .inter (.compl (if leftClosed then .cutLT lo else .cutLE lo))
    (if rightClosed then .cutLE hi else .cutLT hi)

theorem interval_mem (lo hi x : Rat) (lc rc : Bool) :
    eval (interval lo hi lc rc) x =
      ((if lc then decide (lo ≤ x) else decide (lo < x)) &&
       (if rc then decide (x ≤ hi) else decide (x < hi))) := by
  cases lc <;> cases rc <;> simp [interval, eval] <;> grind

def unionList : List Query → Query
  | [] => .empty
  | a :: as => .union a (unionList as)

theorem unionList_mem (qs : List Query) (x : Rat) :
    eval (unionList qs) x = qs.any (fun q => eval q x) := by
  induction qs with
  | nil => rfl
  | cons a as ih => simp [unionList, eval, ih]

/-- Semantic equality is needed only on the source's interval [0,1]. -/
def SemEq (a b : Query) : Prop :=
  ∀ r : Rat, 0 ≤ r → r ≤ 1 → eval a r = eval b r

theorem pair_extensional (x y : Nat) (a b : Query) (h : SemEq a b) :
    pairOracle algebra x y a = pairOracle algebra x y b := by
  have hx := h (point x) (by have := point_pos x; grind)
    (by have := point_lt_one x; grind)
  have hy := h (point y) (by have := point_pos y; grind)
    (by have := point_lt_one y; grind)
  simp [pairOracle, algebra, hx, hy]

def top : Query := .compl .empty

/-- Actual normalized, bounded, integer-valued modular oracles, including
    semantic extensionality and zero total. -/
def Valid (K : Int) (f : Query → Int) : Prop :=
  f .empty = 0 ∧ f top = 0 ∧
  (∀ a, -K ≤ f a ∧ f a ≤ K) ∧
  (∀ a b, f (.union a b) + f (.inter a b) = f a + f b) ∧
  (∀ a b, SemEq a b → f a = f b)

/-- The witness is explicitly a scaled difference of point evaluations, so
    it descends to the actual algebra of sets regardless of representation. -/
theorem scaled_valid (K : Int) (hK : 0 ≤ K) (x y : Nat) :
    Valid K (fun a => K * pairOracle algebra x y a) := by
  have h := pairOracle_admissible algebra x y
  rcases h with ⟨he, hb, hm⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · change K * pairOracle algebra x y algebra.empty = 0
    simp [he]
  · simp [top, pairOracle, algebra, eval, bitInt]
  · intro a
    obtain ⟨hl,hu⟩ := hb a
    have hlm := Int.mul_le_mul_of_nonneg_left hl hK
    have hum := Int.mul_le_mul_of_nonneg_left hu hK
    constructor
    · simpa using hlm
    · simpa using hum
  · intro a b
    have hma := hm a b
    change pairOracle algebra x y (.union a b) +
      pairOracle algebra x y (.inter a b) = _ at hma
    rw [← Int.mul_add, ← Int.mul_add, hma]
  · intro a b hab
    change K * pairOracle algebra x y a = K * pairOracle algebra x y b
    rw [pair_extensional x y a b hab]

/-- Full concrete adversary, with arbitrary positive integer scale and no
    assumptions on query algebra beyond its literal definition above. -/
theorem interval_adversary {S : Type} (M : Machine Query S) (s : S)
    (K : Int) (hK : 0 ≤ K) (qs : List Query) (out : Query)
    (hr : Run M (fun _ => 0) s qs out) :
    ∃ x y : Nat, x < y ∧
      let f := fun a => K * pairOracle algebra x y a
      Valid K f ∧ Run M f s qs out ∧ f out = 0 ∧ (∃ q, f q = -K) := by
  have hu : Unbounded (fun _ => True) := fun n => ⟨n, Nat.le_refl _, trivial⟩
  obtain ⟨x,y,hxy,_,_,he⟩ := finite_twins ((out :: qs).map algebra.mem) _ hu
  have hz : ∀ q ∈ out :: qs, pairOracle algebra x y q = 0 := by
    intro q hq
    have hb := he (algebra.mem q) (List.mem_map.mpr ⟨q,hq,rfl⟩)
    simp [pairOracle, hb]
  refine ⟨x,y,hxy,scaled_valid K hK x y,?_,?_,?_⟩
  · apply run_transfer hr
    intro q hq
    rw [hz q (by simp [hq]), Int.mul_zero]
  · simp [hz out (by simp)]
  · obtain ⟨q,hx,hy⟩ := algebra.separates x y (by omega)
    exact ⟨q, by simp [pairOracle, bitInt, hx, hy]⟩

/-- For every rational accuracy and integer scale larger than it, the literal
    presentable-set problem has no deterministic finite-time guarantee even
    on bounded, extensional, zero-total modular oracles. -/
theorem no_interval_approximation {S : Type} (M : Machine Query S) (s : S)
    (K : Int) (hK : 0 ≤ K) (eps : Rat) (he : eps < (K : Rat))
    (ht : ∃ qs out, Run M (fun _ => 0) s qs out) :
    ¬ (∀ f, Valid K f → ∀ qs out, Run M f s qs out →
      ∀ q, (f out : Rat) ≤ (f q : Rat) + eps) := by
  intro hc
  obtain ⟨qs,out,hr⟩ := ht
  obtain ⟨x,y,_,hf,hr',hz,q,hq⟩ := interval_adversary M s K hK qs out hr
  have hbad := hc _ hf qs out hr' q
  change ((K * pairOracle algebra x y out : Int) : Rat) ≤
    ((K * pairOracle algebra x y q : Int) : Rat) + eps at hbad
  dsimp at hz hq
  rw [hz,hq] at hbad
  grind

#print axioms point_pos
#print axioms point_lt_one
#print axioms point_strict
#print axioms separates
#print axioms interval_mem
#print axioms unionList_mem
#print axioms pair_extensional
#print axioms scaled_valid
#print axioms interval_adversary
#print axioms no_interval_approximation

end PresentableOracle2
