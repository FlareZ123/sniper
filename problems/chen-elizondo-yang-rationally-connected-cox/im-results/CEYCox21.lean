import Std

namespace CEYCox21

-- Total-transform coordinates (H,E_1,...,E_9).
abbrev I := Fin 10
abbrev D := I → Int

def H : D := fun j => if j.val = 0 then 1 else 0
def E (i : I) : D := fun j => if j = i then 1 else 0

def R (i : I) : D := fun j =>
  if i.val = 0 then
    if j.val = 0 then 1 else if j.val ≤ 3 then -1 else 0
  else if j = i then 1 else if j.val = i.val+1 then -1 else 0

def B (i : I) : D := fun j =>
  if j.val = 0 then (if i.val = 0 then 1 else Int.ofNat (min i.val 3))
  else if j.val ≤ i.val then -1 else 0

def dot (a b : D) : Int := a 0*b 0 - (List.ofFn (fun j : Fin 9 => a j.succ*b j.succ)).sum

def F : D := B 9

def fm : I → Nat := fun i => #[3,2,4,6,5,4,3,2,1,0][i.val]!

def linR (y : I → Nat) : D := fun j => (List.ofFn (fun i => (y i : Int)*R i j)).sum

def gram (i j : I) : Int := dot (R i) (R j)

abbrev adjacent (i j : I) : Prop :=
  (i.val = 0 ∧ j.val = 3) ∨ (i.val = 3 ∧ j.val = 0) ∨
    (0 < i.val ∧ 0 < j.val ∧ (i.val+1=j.val ∨ j.val+1=i.val))

-- All 100 pairings checked by kernel reduction, not native evaluation.
theorem dual_basis : ∀ i j : I, dot (B i) (R j) = if i=j then 1 else 0 := by decide

theorem prime_gram : ∀ i j : I, gram i j =
  if i=j then (if i.val=9 then -1 else -2) else (if adjacent i j then 1 else 0) := by decide

theorem forward_basis : ∀ i : I, 0 < B i 0 ∧ 0 ≤ dot (B i) (B i) := by decide

theorem anticanonical : F 0 = 3 ∧ (∀ j : Fin 9, F j.succ = -1) ∧ dot F F = 0 := by decide

theorem fundamental_cycle : ∀ j : I, F j = linR fm j := by decide

theorem F_boundary : (∀ j : Fin 9, dot F (R j.castSucc)=0) ∧ dot F (R 9)=1 ∧ fm 8=1 := by decide

theorem nonnegative_off_diagonal : ∀ i j : I, i ≠ j → 0 ≤ gram i j := by decide

-- The cubic section jet in the basis [1,u,u²,u³,uv,u²v,v²,uv²,v-u³,v³].
-- This function computes the coefficient of u^k after v=u³+u⁸,
-- for 0<=k<9. Each pair (u exponent,v exponent) is expanded by binomial
-- multiplication of the truncated polynomial [u³,u⁸].
abbrev Jet := Fin 9 → Int

def monoJet (a b : Nat) (k : Fin 9) : Int :=
  (List.ofFn (fun j : Fin (b+1) =>
    if k.val = a+3*(b-j.val)+8*j.val then
      (match b,j.val with
       | 0,0 => 1
       | 1,0 | 1,1 => 1
       | 2,0 | 2,2 => 1
       | 2,1 => 2
       | 3,0 | 3,3 => 1
       | 3,1 | 3,2 => 3
       | _,_ => 0) else 0)).sum

def cubicJet (i : I) : Jet :=
  match i.val with
  | 0 => monoJet 0 0
  | 1 => monoJet 1 0
  | 2 => monoJet 2 0
  | 3 => monoJet 3 0
  | 4 => monoJet 1 1
  | 5 => monoJet 2 1
  | 6 => monoJet 0 2
  | 7 => monoJet 1 2
  | 8 => fun k => monoJet 0 1 k - monoJet 3 0 k
  | _ => monoJet 0 3

theorem jet_matrix : ∀ i : I, ∀ k : Fin 9,
    cubicJet i k = if i.val=k.val then 1 else 0 := by decide

-- Nefness after adding a candidate correction is exactly the ten inequalities
-- x_j + sum_i gram(i,j) delta_i >= 0 in the dual integral basis.
abbrev NVec := I → Nat

def corr (delta : NVec) (j : I) : Int := (List.ofFn (fun i => (delta i : Int)*gram i j)).sum

def feasible (x delta : NVec) : Prop := ∀ j, 0 ≤ (x j : Int)+corr delta j

def bad (x y : NVec) : Prop := ∃ delta : NVec,
  (∃ i, 0 < delta i) ∧ (∀ i, delta i ≤ y i) ∧ feasible x delta

theorem bad_upward (x y x' y' : NVec) (hx : ∀ i, x i ≤ x' i)
    (hy : ∀ i, y i ≤ y' i) (h : bad x y) : bad x' y' := by
  obtain ⟨d,hpos,hle,hf⟩ := h
  refine ⟨d,hpos,fun i => Nat.le_trans (hle i) (hy i),?_⟩
  intro j
  have h1 := hx j
  have h2 := hf j
  omega

private theorem sum_nonneg (l : List Int) (h : ∀ a ∈ l, 0 ≤ a) : 0 ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons]
    omega

-- Core least-unloading invariant. If a remainder is feasible with all residual
-- coefficients nonnegative and residual i coefficient zero, then its correction
-- cannot make the pairing with R_i negative.
theorem unloading_no_overshoot (p : Int) (delta : NVec) (i : I)
    (hp : 0 ≤ p) (hz : delta i = 0) : 0 ≤ p + corr delta i := by
  have h : 0 ≤ corr delta i := by
    apply sum_nonneg
    intro a ha
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp ha
    by_cases hj : j=i
    · subst j; simp [hz]
    · exact Int.mul_nonneg (by omega) (nonnegative_off_diagonal j i hj)
  omega

-- A negative pairing forces the correction's coefficient to be positive, the
-- induction step used to establish the least correction irrespective of order.
theorem negative_requires_subtraction (p : Int) (delta : NVec) (i : I)
    (hp : 0 ≤ p) (hn : p + corr delta i < 0) : 0 < delta i := by
  by_cases h : delta i = 0
  · have hh := unloading_no_overshoot p delta i hp h
    omega
  · omega

-- Finite sums and their exact additive behaviour.
private theorem sumAddInt (n : Nat) (f g : Fin n → Int) :
    (List.ofFn (fun j => f j + g j)).sum = (List.ofFn f).sum + (List.ofFn g).sum := by
  induction n with
  | zero => simp [List.ofFn_zero]
  | succ n ih =>
    simp only [List.ofFn_succ, List.sum_cons]
    rw [ih (fun j => f j.succ) (fun j => g j.succ)]
    omega

private theorem sumAddNat (n : Nat) (f g : Fin n → Nat) :
    (List.ofFn (fun j => f j + g j)).sum = (List.ofFn f).sum + (List.ofFn g).sum := by
  induction n with
  | zero => simp [List.ofFn_zero]
  | succ n ih =>
    simp only [List.ofFn_succ, List.sum_cons]
    rw [ih (fun j => f j.succ) (fun j => g j.succ)]
    omega

abbrev vadd (a b : NVec) : NVec := fun j => a j+b j
abbrev vsub (a b : NVec) : NVec := fun j => a j-b j
abbrev vle (a b : NVec) : Prop := ∀ j, a j ≤ b j
abbrev vzero : NVec := fun _ => 0
abbrev unit (i : I) : NVec := fun j => if i=j then 1 else 0

def weight (a : NVec) : Nat := (List.ofFn a).sum

def nef (d : NVec) : Prop := ∀ j, 0 ≤ corr d j

def valid (d n : NVec) : Prop := vle n d ∧ nef (vsub d n)

theorem corr_add (a b : NVec) (j : I) : corr (vadd a b) j = corr a j+corr b j := by
  unfold corr
  have h : (fun i => (vadd a b i : Int)*gram i j) =
      (fun i => (a i : Int)*gram i j+(b i : Int)*gram i j) := by
    funext i
    simp only [vadd, Int.natCast_add, Int.add_mul]
  rw [h, sumAddInt]

private theorem weight_add (a b : NVec) : weight (vadd a b) = weight a + weight b := by
  unfold weight
  exact sumAddNat 10 a b

private theorem weight_unit : ∀ i : I, weight (unit i)=1 := by decide

private theorem sub_cancel (d n : NVec) (h : vle n d) : vadd (vsub d n) n=d := by
  funext j
  have hj := h j
  exact Nat.sub_add_cancel hj

private theorem corr_split (d n : NVec) (h : vle n d) (j : I) :
    corr d j = corr (vsub d n) j + corr n j := by
  have ha := corr_add (vsub d n) n j
  rw [sub_cancel d n h] at ha
  exact ha

-- All effective coordinate vectors have an order-independent least correction.
-- Strong induction on the total effective multiplicity is an explicit terminating
-- algorithmic proof, not an assumption of existence of a nef remainder.
theorem least_correction (d : NVec) :
    ∃ n : NVec, valid d n ∧ ∀ n' : NVec, valid d n' → vle n n' := by
  classical
  let P (w : Nat) : Prop := ∀ a : NVec, weight a=w →
    ∃ n : NVec, valid a n ∧ ∀ n' : NVec, valid a n' → vle n n'
  have main (w : Nat) : P w := by
    induction w using Nat.strongRecOn with
    | ind w ih =>
      intro a ha
      by_cases hnef : nef a
      · refine ⟨vzero,?_,?_⟩
        · refine ⟨fun _ => Nat.zero_le _,?_⟩
          exact hnef
        · intro n hn j
          exact Nat.zero_le _
      · have hi : ∃ i : I, corr a i<0 := by
          by_cases h : ∃ i : I, corr a i<0
          · exact h
          · exact False.elim (hnef (fun i => by
              have hni : ¬ corr a i<0 := fun q => h ⟨i,q⟩
              omega))
        obtain ⟨i,hi⟩ := hi
        have hai : 0 < a i := negative_requires_subtraction 0 a i (by omega) (by omega)
        have hue : vle (unit i) a := by
          intro j
          by_cases hji : i=j
          · subst j; simp [unit]; omega
          · simp [unit,hji]
        let b := vsub a (unit i)
        have hba : vadd b (unit i)=a := sub_cancel a (unit i) hue
        have hw : weight b < w := by
          have hwa := weight_add b (unit i)
          rw [hba, weight_unit i, ha] at hwa
          omega
        obtain ⟨m,hm,hmin⟩ := ih (weight b) hw b rfl
        let n := vadd m (unit i)
        have hn : valid a n := by
          constructor
          · intro j
            have hj := hm.1 j
            have hj2 := congrFun hba j
            dsimp [n,vadd] at *
            omega
          · have eq : vsub a n = vsub b m := by
              funext j
              have hj := hm.1 j
              have hj2 := congrFun hba j
              dsimp [n,vadd,vsub] at *
              omega
            rw [eq]
            exact hm.2
        refine ⟨n,hn,?_⟩
        intro n' hn'
        have hni : 0 < n' i := by
          have hs := corr_split a n' hn'.1 i
          have hp := hn'.2 i
          exact negative_requires_subtraction (corr (vsub a n') i) n' i hp (by omega)
        have hun : vle (unit i) n' := by
          intro j
          by_cases hji : i=j
          · subst j; simp [unit]; omega
          · simp [unit,hji]
        let q := vsub n' (unit i)
        have hqn : vadd q (unit i)=n' := sub_cancel n' (unit i) hun
        have hq : valid b q := by
          constructor
          · intro j
            have hj := hn'.1 j
            have hj1 := congrFun hba j
            have hj2 := congrFun hqn j
            dsimp [vadd] at *
            omega
          · have eq : vsub b q = vsub a n' := by
              funext j
              have hj1 := congrFun hba j
              have hj2 := congrFun hqn j
              dsimp [vadd,vsub] at *
              omega
            rw [eq]
            exact hn'.2
        intro j
        have hj := hmin q hq j
        have hj2 := congrFun hqn j
        dsimp [n,vadd] at *
        omega
  exact main (weight d) d rfl

-- Any two componentwise-least corrections coincide.
theorem least_unique (d n m : NVec) (hn : valid d n) (hm : valid d m)
    (h1 : ∀ a, valid d a → vle n a) (h2 : ∀ a, valid d a → vle m a) : n=m := by
  funext j
  exact Nat.le_antisymm (h1 m hm j) (h2 n hn j)

-- Literal identification of good pairs with least corrections. The vector p
-- is the nef part in the R-basis; x gives its intersection-dual B-coordinates.
theorem good_iff_least (p x y : NVec) (hx : ∀ j, corr p j = (x j : Int)) :
    ¬ bad x y ↔ ∀ n : NVec, valid (vadd p y) n → vle y n := by
  have hy : valid (vadd p y) y := by
    constructor
    · intro j; dsimp [vadd]; omega
    · have eq : vsub (vadd p y) y=p := by
        funext j; dsimp [vsub,vadd]; omega
      rw [eq]
      intro j; rw [hx]; omega
  constructor
  · intro hn n hvalid
    obtain ⟨m,hm,hmin⟩ := least_correction (vadd p y)
    have hmy := hmin y hy
    have heq : y=m := by
      funext j
      have hmj := hmy j
      by_cases hj : y j = m j
      · exact hj
      · apply False.elim
        apply hn
        let delta := vsub y m
        refine ⟨delta,⟨j,by dsimp [delta,vsub]; omega⟩,fun i => Nat.sub_le _ _,?_⟩
        intro i
        have eq : vsub (vadd p y) m = vadd p delta := by
          funext k
          have hk := hmy k
          dsimp [delta,vadd,vsub]
          omega
        have hh := hm.2 i
        rw [eq,corr_add,hx] at hh
        exact hh
    rw [heq]
    exact hmin n hvalid
  · intro hleast hbad
    obtain ⟨delta,⟨i,hi⟩,hd,hf⟩ := hbad
    let n := vsub y delta
    have hn : valid (vadd p y) n := by
      constructor
      · intro j; dsimp [n,vsub,vadd]; omega
      · have eq : vsub (vadd p y) n = vadd p delta := by
          funext j
          have hj := hd j
          dsimp [n,vsub,vadd]
          omega
        rw [eq]
        intro j
        rw [corr_add,hx]
        exact hf j
    have hh := hleast n hn i
    have hd' := hd i
    dsimp [n,vsub] at hh
    omega

#print axioms dual_basis
#print axioms prime_gram
#print axioms forward_basis
#print axioms anticanonical
#print axioms fundamental_cycle
#print axioms F_boundary
#print axioms nonnegative_off_diagonal
#print axioms jet_matrix
#print axioms bad_upward
#print axioms unloading_no_overshoot
#print axioms negative_requires_subtraction
#print axioms corr_add
#print axioms least_correction
#print axioms least_unique
#print axioms good_iff_least

end CEYCox21
