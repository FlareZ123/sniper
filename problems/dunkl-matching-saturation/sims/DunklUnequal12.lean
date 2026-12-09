import Std

namespace DunklUnequal12

-- General ideal swap / clean-pair identities in the actual bracket convention.
def br {R : Type} [Sub R] (a b : R) : R := a-b

theorem swap_two {R : Type} [Lean.Grind.CommRing R] (u v a b : R) :
    br v a * br u b - br u a * br v b = - (br u v * br a b) := by
  unfold br
  grind

theorem garnir {R : Type} [Lean.Grind.CommRing R] (u v a b : R) :
    br u v * br a b = br u a * br v b + br u b * br a v := by
  unfold br
  grind

-- The exact perfect-order single-block identification of a matching using
-- |S|=k-1 cross factors and one internal edge gives a difference of omissions.
theorem omission {R : Type} [Lean.Grind.CommRing R] (u v tail : R) :
    br u v * tail = u * tail - v * tail := by
  unfold br
  grind

theorem omission_path {R : Type} [Lean.Grind.CommRing R] (u v w : R) :
    br u v + br v w = br u w := by
  unfold br
  grind

-- Cardinal arithmetic in the perfect-order (q = a + 2r) cut argument.
def coverCap (r : Nat) : Nat := if r = 2 then 21 else if r = 3 then 30 else 50

theorem cap_check (r : Fin 5) (c : Fin 8) :
    2 <= r.val -> 1 <= c.val -> c.val <= r.val+3 ->
    5*(r.val+c.val)*(r.val+c.val-1) <= 2*coverCap r.val*c.val := by
  revert r c
  decide

theorem small_q_check (r : Fin 5) (q : Fin 16) :
    2 <= r.val -> 2*r.val+1 <= q.val -> q.val <= 3*r.val+3 ->
    2*coverCap r.val*(q.val-2*r.val) <
      5*q.val*(q.val-min (r.val+1) (q.val-r.val-2)) := by
  revert r q
  decide

theorem L_check (r : Fin 5) : 2 <= r.val ->
    (r.val+1)*(r.val+1)/4 <= r.val+2 ∧
    (r.val+1)*(r.val+1)/4 < 2*r.val := by
  revert r
  decide

theorem gap_identity (x y L r : Int) :
    x*y-L*(x+y-2*r) = (x-L)*(y-L)+L*(2*r-L) := by
  grind

theorem small_efficiency (a b r : Int) :
    (r+1-a)*(a+b-r)-b = (r-a)*(b-(r+1-a)) := by
  grind

theorem monotone_a (a b x r : Int) :
    x*(a+b-r)-a*(x+b-r) = (x-a)*(b-r) := by
  grind

theorem monotone_b (x b y r : Int) :
    y*(x+b-r)-b*(x+y-r) = (y-b)*(x-r) := by
  grind

-- Literal 5-label membership patterns; repeated masks represent distinct B vertices.
abbrev Mask := BitVec 5

def pc (p : Mask) : Nat := p.cpop.toNat
def disj (p q : Mask) : Bool := (p &&& q) == 0
def isSingle (p : Mask) : Bool := pc p == 1
def direct (xs : List Mask) (p : Mask) : Bool :=
  xs.any fun e => isSingle e && (p == e || disj p e)
def core (xs : List Mask) (p : Mask) : Bool :=
  direct xs p || xs.any (fun q => disj p q && direct xs q)
def outside (xs : List Mask) (p : Mask) : Bool := !(core xs p)

def extra (p : Mask) : Nat := pc p-1
def nonSingleInc (S p : Mask) : Nat := pc (p &&& ~~~S)

theorem single_direct (xs : List Mask) (p : Mask) (hp : p ∈ xs) (hs : pc p = 1) :
    direct xs p = true := by
  apply List.any_eq_true.mpr
  refine ⟨p,hp,?_⟩
  simp [isSingle, hs]

theorem disjoint_direct (xs : List Mask) (p e : Mask) (he : e ∈ xs)
    (hs : pc e = 1) (hd : disj p e = true) : direct xs p = true := by
  apply List.any_eq_true.mpr
  refine ⟨e,he,?_⟩
  simp [isSingle, hs, hd]

theorem core_of_direct (xs : List Mask) (p : Mask) (h : direct xs p = true) :
    core xs p = true := by simp [core, h]

theorem core_of_step (xs : List Mask) (p q : Mask) (hq : q ∈ xs)
    (hd : disj p q = true) (hc : direct xs q = true) : core xs p = true := by
  have h : (xs.any fun q => disj p q && direct xs q) = true := by
    apply List.any_eq_true.mpr
    exact ⟨q,hq,by simp [hd,hc]⟩
  simp [core,h]

-- All of these finite bitmask facts are proved by kernel reduction.
-- In particular, no opaque native_decide axiom is used.
theorem singleton_intersect (p e q : Mask) : pc e = 1 ->
    disj p e = false -> disj p q = true -> disj q e = true := by
  revert p e q
  decide

theorem subset_from_singletons (p S : Mask) :
    (∀ e : Mask, pc e = 1 -> e &&& S = e -> disj p e = false) -> p &&& S = S := by
  revert p S
  decide

theorem outside_large (xs : List Mask) (p e : Mask)
    (hp : p ∈ xs) (he : e ∈ xs) (hs : pc e = 1)
    (hsmall : ∀ q ∈ xs, pc q <= 2 -> ∃ z ∈ xs, disj q z = true)
    (hout : outside xs p = true) : 3 <= pc p := by
  have hno : core xs p = false := by simpa [outside] using hout
  have hpe : disj p e = false := by
    cases h : disj p e
    · rfl
    · have h' := core_of_direct xs p (disjoint_direct xs p e he hs h)
      simp [hno] at h'
  by_cases h : 3 <= pc p
  · exact h
  · exfalso
    have hle : pc p <= 2 := by omega
    obtain ⟨q,hq,hd⟩ := hsmall p hp hle
    have hqe := singleton_intersect p e q hs hpe hd
    have hc := core_of_step xs p q hq hd (disjoint_direct xs q e he hs hqe)
    simp [hno] at hc

theorem outside_contains (xs : List Mask) (p S : Mask)
    (hs : ∀ e : Mask, pc e = 1 -> e &&& S = e -> e ∈ xs)
    (hout : outside xs p = true) : p &&& S = S := by
  apply subset_from_singletons
  intro e he hsub
  have hno : core xs p = false := by simpa [outside] using hout
  cases h : disj p e
  · rfl
  · have hc := core_of_direct xs p (disjoint_direct xs p e (hs e he hsub) he h)
    simp [hno] at hc

theorem inc_bound (S p : Mask) : 1 <= pc p ->
    (pc p = 1 -> p &&& S = p) -> nonSingleInc S p <= 2*extra p := by
  revert S p
  decide

theorem outside_inc_bound (S p : Mask) : 3 <= pc p -> p &&& S = S ->
    nonSingleInc S p + (pc S+1) <= 2*extra p := by
  revert S p
  decide

-- Weighted incidence inequality for any list with the stated pointwise facts.
-- The filter is the actual outside-core membership predicate on the original list.
theorem incidence_sum (xs : List Mask) (S : Mask) (out : Mask → Bool)
    (h : ∀ p ∈ xs, nonSingleInc S p + (if out p then pc S+1 else 0) <= 2*extra p) :
    (xs.map (nonSingleInc S)).sum + (pc S+1)*(xs.filter out).length <=
      2*(xs.map extra).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    cases hpout : out p <;>
      simp [hpout,Nat.mul_add] at hp ⊢ <;> omega

theorem singleton_core_bound (xs : List Mask) (S : Mask) (r : Nat)
    (hpos : ∀ p ∈ xs, 1 <= pc p)
    (he : ∃ e ∈ xs, pc e = 1)
    (hS1 : ∀ p ∈ xs, pc p = 1 -> p &&& S = p)
    (hS2 : ∀ e : Mask, pc e = 1 -> e &&& S = e -> e ∈ xs)
    (hsmall : ∀ q ∈ xs, pc q <= 2 -> ∃ z ∈ xs, disj q z = true)
    (hcap : (xs.map extra).sum <= 3*r)
    (hinc : (5-pc S)*(r+1) <= (xs.map (nonSingleInc S)).sum) :
    (xs.filter (outside xs)).length <= r := by
  obtain ⟨e,hem,hes⟩ := he
  have hsum := incidence_sum xs S (outside xs) (by
    intro p hp
    cases h : outside xs p
    · simp
      exact inc_bound S p (hpos p hp) (hS1 p hp)
    · simp
      exact outside_inc_bound S p (outside_large xs p e hp hem hes hsmall h)
        (outside_contains xs p S hS2 h))
  have hs : pc S <= 5 := by
    have H : ∀ S : Mask, pc S <= 5 := by decide
    exact H S
  have heq : (5-pc S)+(pc S+1) = 6 := by omega
  have h6 : (5-pc S)*r+(pc S+1)*r = 6*r := by
    rw [← Nat.add_mul, heq]
  have hinc' : (5-pc S)*r <= (xs.map (nonSingleInc S)).sum := by
    calc
      _ <= (5-pc S)*(r+1) := Nat.mul_le_mul_left _ (by omega)
      _ <= _ := hinc
  have hf : (pc S+1)*(xs.filter (outside xs)).length <= (pc S+1)*r := by omega
  exact Nat.le_of_mul_le_mul_left hf (by omega)

-- If <=4 actual labels, each occurrence of a mask with >=3 labels spends >=2
-- of the excess budget. The main combinatorial proof derives a singleton from
-- b>2r, then applies this count to the graph-theoretic core.
theorem outside_count_four (xs : List Mask) (out : Mask → Bool)
    (h : ∀ p ∈ xs, out p = true -> 3 <= pc p) :
    2*(xs.filter out).length <= (xs.map extra).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have ht := ih (fun q hq => h q (by simp [hq]))
    cases hp : out p
    · simp [hp]; omega
    · have hh := h p (by simp) hp
      simp [hp,extra] at hh ⊢
      omega

end DunklUnequal12

#print axioms DunklUnequal12.swap_two
#print axioms DunklUnequal12.garnir
#print axioms DunklUnequal12.omission
#print axioms DunklUnequal12.omission_path
#print axioms DunklUnequal12.cap_check
#print axioms DunklUnequal12.small_q_check
#print axioms DunklUnequal12.L_check
#print axioms DunklUnequal12.gap_identity
#print axioms DunklUnequal12.small_efficiency
#print axioms DunklUnequal12.monotone_a
#print axioms DunklUnequal12.monotone_b
#print axioms DunklUnequal12.singleton_intersect
#print axioms DunklUnequal12.subset_from_singletons
#print axioms DunklUnequal12.outside_large
#print axioms DunklUnequal12.outside_contains
#print axioms DunklUnequal12.inc_bound
#print axioms DunklUnequal12.outside_inc_bound
#print axioms DunklUnequal12.incidence_sum
#print axioms DunklUnequal12.singleton_core_bound
#print axioms DunklUnequal12.outside_count_four
