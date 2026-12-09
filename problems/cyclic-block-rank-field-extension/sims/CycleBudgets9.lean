import Std

namespace CycleBudgets9

structure Edge where
  t : Nat
  h : Nat
  deriving Repr, DecidableEq

def q (d : Nat) (e : Edge) : Nat := e.t-d
def cap (r : Nat) (e : Edge) : Nat := r-e.t
def upper (r d S : Nat) (e : Edge) : Nat := min (cap r e) (S-q d e)
def total {A : Type} (f : A -> Nat) (es : List A) : Nat := (es.map f).sum

inductive Fits {A : Type} (lo hi : A -> Nat) : List A -> List Nat -> Prop
  | nil : Fits lo hi [] []
  | cons {e : A} {es : List A} {b : Nat} {bs : List Nat} :
      lo e <= b -> b <= hi e -> Fits lo hi es bs -> Fits lo hi (e::es) (b::bs)

theorem total_mono {A : Type} (lo hi : A -> Nat) (es : List A)
    (h : ∀ e ∈ es, lo e <= hi e) : total lo es <= total hi es := by
  induction es with
  | nil => simp [total]
  | cons e es ih =>
    have he := h e (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [total] at ht ⊢
    omega

theorem allocate {A : Type} (lo hi : A -> Nat) (es : List A) (S : Nat)
    (h : ∀ e ∈ es, lo e <= hi e)
    (hl : total lo es <= S) (hu : S <= total hi es) :
    ∃ bs, Fits lo hi es bs ∧ bs.sum = S := by
  induction es generalizing S with
  | nil =>
    simp [total] at hu
    exact ⟨[], Fits.nil, by simp; omega⟩
  | cons e es ih =>
    have he := h e (by simp)
    have ht : ∀ x ∈ es, lo x <= hi x := fun x hx => h x (by simp [hx])
    have hm := total_mono lo hi es ht
    have hl' : lo e + total lo es <= S := by simpa [total] using hl
    have hu' : S <= hi e + total hi es := by simpa [total] using hu
    let b := min (hi e) (S-total lo es)
    have hb1 : lo e <= b := by dsimp [b]; omega
    have hb2 : b <= hi e := by dsimp [b]; omega
    have hb3 : b <= S := by dsimp [b]; omega
    have hb4 : total lo es <= S-b := by dsimp [b]; omega
    have hb5 : S-b <= total hi es := by dsimp [b]; omega
    obtain ⟨bs, hf, hs⟩ := ih (S-b) ht hb4 hb5
    exact ⟨b::bs, Fits.cons hb1 hb2 hf, by simp [hs]; omega⟩

-- Literal edge budgets: h_i <= b_i <= r-t_i and q_i+b_i <= S.
-- The last inequality is the telescoping condition q_i <= sum_{j≠i} b_j
-- once S is the actual sum of the budgets.
inductive BudgetFit (r d S : Nat) : List Edge -> List Nat -> Prop
  | nil : BudgetFit r d S [] []
  | cons {e : Edge} {es : List Edge} {b : Nat} {bs : List Nat} :
      e.h <= b -> b <= cap r e -> q d e + b <= S ->
      BudgetFit r d S es bs -> BudgetFit r d S (e::es) (b::bs)

theorem fits_to_budget (r d S : Nat) (es : List Edge) (bs : List Nat)
    (hf : Fits Edge.h (upper r d S) es bs)
    (hq : ∀ e ∈ es, q d e <= S) : BudgetFit r d S es bs := by
  induction hf with
  | nil => exact BudgetFit.nil
  | @cons e es b bs hl hu _ ih =>
    have he := hq e (by simp)
    have ht : ∀ x ∈ es, q d x <= S := fun x hx => hq x (by simp [hx])
    unfold upper at hu
    exact BudgetFit.cons hl (by omega) (by omega) (ih ht)

theorem budget_sums (r d S : Nat) (es : List Edge) (bs : List Nat)
    (hf : BudgetFit r d S es bs) :
    total Edge.h es <= bs.sum ∧ bs.sum <= total (cap r) es ∧
    total (q d) es + bs.sum <= es.length * S := by
  induction hf with
  | nil => simp [total]
  | @cons e es b bs hl hu hq _ ih =>
    have hmul : (es.length+1)*S=es.length*S+S := by simpa using Nat.add_mul _ 1 _
    simp [total, List.length_cons] at ih ⊢
    omega

theorem budget_pointwise (r d S : Nat) (es : List Edge) (bs : List Nat)
    (hf : BudgetFit r d S es bs) : ∀ e ∈ es, q d e + e.h <= S := by
  induction hf with
  | nil => simp
  | @cons e es b bs hl hu hq _ ih =>
    intro x hx
    rcases List.mem_cons.mp hx with he|ht
    · subst x; omega
    · exact ih x ht

theorem cap_q_identity (r d : Nat) (es : List Edge)
    (h : ∀ e ∈ es, d <= e.t ∧ e.t <= r) :
    total (cap r) es + total (q d) es = es.length*(r-d) := by
  induction es with
  | nil => simp [total]
  | cons e es ih =>
    have he := h e (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    have hmul : (es.length+1)*(r-d)=es.length*(r-d)+(r-d) := by simpa using Nat.add_mul _ 1 _
    simp [total, cap, q] at ht ⊢
    omega

theorem cap_at_identity (r d S : Nat) (es : List Edge)
    (h : ∀ e ∈ es, d <= e.t ∧ e.t <= r)
    (hq : ∀ e ∈ es, q d e <= S) :
    total (upper r d S) es + es.length*(r-d-S) = total (cap r) es := by
  induction es with
  | nil => simp [total]
  | cons e es ih =>
    have he := h e (by simp)
    have hqe := hq e (by simp)
    have ht := ih (fun x hx => h x (by simp [hx])) (fun x hx => hq x (by simp [hx]))
    have hmul : (es.length+1)*(r-d-S)=es.length*(r-d-S)+(r-d-S) := by simpa using Nat.add_mul _ 1 _
    unfold q at hqe
    simp [total, upper, cap, q] at ht ⊢
    omega

theorem sum_mul_split (k S : Nat) (hk : 1 <= k) :
    k*S=(k-1)*S+S := by
  have h : k-1+1=k := by omega
  conv => lhs; rw [← h]
  simpa using Nat.add_mul (k-1) 1 S

-- Exact total-budget feasibility, all lengths k≥2. The hypothesis on
-- total capacities is exactly the heterogeneous cyclic rank condition.
theorem feasible_total_iff (r d S : Nat) (es : List Edge)
    (hk : 2 <= es.length)
    (hlocal : ∀ e ∈ es, d <= e.t ∧ e.t <= r ∧ e.h <= cap r e) :
    (∃ bs, BudgetFit r d S es bs ∧ bs.sum = S) ↔
    (total Edge.h es <= S ∧ S <= total (cap r) es ∧
      (∀ e ∈ es, q d e + e.h <= S) ∧ total (q d) es <= (es.length-1)*S) := by
  constructor
  · rintro ⟨bs, hf, hs⟩
    have h := budget_sums r d S es bs hf
    have hmul := sum_mul_split es.length S (by omega)
    exact ⟨by omega, by omega, budget_pointwise r d S es bs hf, by omega⟩
  · rintro ⟨hl, hc, hp, hsum⟩
    have hdim : ∀ e ∈ es, d <= e.t ∧ e.t <= r := fun e he => ⟨(hlocal e he).1,(hlocal e he).2.1⟩
    have hq : ∀ e ∈ es, q d e <= S := fun e he => by have := hp e he; omega
    have hord : ∀ e ∈ es, e.h <= upper r d S e := by
      intro e he
      have hl' := (hlocal e he).2.2
      have hp' := hp e he
      unfold upper
      omega
    have hidentity := cap_q_identity r d es hdim
    have hupper := cap_at_identity r d S es hdim hq
    have hu : S <= total (upper r d S) es := by
      by_cases h : r-d <= S
      · have hz : r-d-S=0 := by omega
        rw [hz, Nat.mul_zero, Nat.add_zero] at hupper
        omega
      · have hs : S+(r-d-S)=r-d := by omega
        have hm : es.length*(r-d)=es.length*S+es.length*(r-d-S) := by
          calc
            es.length*(r-d) = es.length*(S+(r-d-S)) := congrArg (fun x => es.length*x) hs.symm
            _ = es.length*S+es.length*(r-d-S) := Nat.mul_add ..
        have hmul := sum_mul_split es.length S (by omega)
        omega
    obtain ⟨bs, hf, hs⟩ := allocate Edge.h (upper r d S) es S hord hl hu
    exact ⟨bs, fits_to_budget r d S es bs hf hq, hs⟩

def maxVal {A : Type} (f : A -> Nat) : List A -> Nat
  | [] => 0
  | e::es => max (f e) (maxVal f es)

theorem maxVal_le_iff {A : Type} (f : A -> Nat) (es : List A) (S : Nat) :
    maxVal f es <= S ↔ ∀ e ∈ es, f e <= S := by
  induction es with
  | nil => simp [maxVal]
  | cons e es ih =>
    rw [maxVal, Nat.max_le, ih]
    constructor
    · rintro ⟨he,ht⟩ x hx
      rcases List.mem_cons.mp hx with rfl|hx
      · exact he
      · exact ht x hx
    · intro h
      exact ⟨h e (by simp), fun x hx => h x (by simp [hx])⟩

def ceilDiv (a b : Nat) : Nat := (a+(b-1))/b

theorem ceilDiv_le_iff (a b S : Nat) (hb : 0 < b) :
    ceilDiv a b <= S ↔ a <= b*S := by
  unfold ceilDiv
  rw [Nat.div_le_iff_le_mul_add_pred hb]
  omega

def minTotal (d : Nat) (es : List Edge) : Nat :=
  max (total Edge.h es) (max (maxVal (fun e => q d e + e.h) es)
    (ceilDiv (total (q d) es) (es.length-1)))

theorem feasible_interval (r d S : Nat) (es : List Edge)
    (hk : 2 <= es.length)
    (hlocal : ∀ e ∈ es, d <= e.t ∧ e.t <= r ∧ e.h <= cap r e) :
    (∃ bs, BudgetFit r d S es bs ∧ bs.sum = S) ↔
    minTotal d es <= S ∧ S <= total (cap r) es := by
  rw [feasible_total_iff r d S es hk hlocal]
  unfold minTotal
  rw [Nat.max_le, Nat.max_le, maxVal_le_iff, ceilDiv_le_iff _ _ _ (by omega)]
  constructor
  · rintro ⟨hl,hc,hp,hq⟩
    exact ⟨⟨hl,hp,hq⟩,hc⟩
  · rintro ⟨⟨hl,hp,hq⟩,hc⟩
    exact ⟨hl,hc,hp,hq⟩

theorem exact_minimum (r d : Nat) (es : List Edge)
    (hk : 2 <= es.length)
    (hlocal : ∀ e ∈ es, d <= e.t ∧ e.t <= r ∧ e.h <= cap r e)
    (hglobal : r-d <= total (cap r) es) :
    (∃ bs, BudgetFit r d (minTotal d es) es bs ∧ bs.sum = minTotal d es) ∧
    (∀ S bs, BudgetFit r d S es bs -> bs.sum=S -> minTotal d es <= S) := by
  have hdim : ∀ e ∈ es, d <= e.t ∧ e.t <= r := fun e he => ⟨(hlocal e he).1,(hlocal e he).2.1⟩
  have hl := total_mono Edge.h (cap r) es (fun e he => (hlocal e he).2.2)
  have hp : ∀ e ∈ es, q d e + e.h <= total (cap r) es := by
    intro e he
    have h := hlocal e he
    unfold q cap at *
    omega
  have hidentity := cap_q_identity r d es hdim
  have hm := Nat.mul_le_mul_left es.length hglobal
  have hsplit := sum_mul_split es.length (total (cap r) es) (by omega)
  have hq : total (q d) es <= (es.length-1)*total (cap r) es := by omega
  have hmin : minTotal d es <= total (cap r) es := by
    unfold minTotal
    rw [Nat.max_le, Nat.max_le, maxVal_le_iff, ceilDiv_le_iff _ _ _ (by omega)]
    exact ⟨hl, hp, hq⟩
  constructor
  · exact (feasible_interval r d _ es hk hlocal).mpr ⟨Nat.le_refl _,hmin⟩
  · intro S bs hf hs
    exact ((feasible_interval r d S es hk hlocal).mp ⟨bs,hf,hs⟩).1

-- Padding dimensions: choosing R=max_i(t_i+b_i) and T_i=R-b_i
-- allows extension of every original map to maximal rank while preserving
-- the original subspace. This is the numerical condition for the local
-- rank inequality in the heterogeneous cyclic theorem.
theorem padded_local (R ti tj bi bj h : Nat)
    (hi : ti+bi <= R) (hj : tj+bj <= R) (hh : h <= tj) (hb : h <= bi) :
    (R-bj)-bi <= min (R-bi) ((tj-h)+((R-bj)-tj)) := by omega

theorem padded_global (R d S k : Nat) (hk : 1 <= k)
    (h : R <= d+S) :
    k*R-S <= d+(k-1)*R := by
  -- A direct arithmetic proof, no extra premise needed.
  have hm := sum_mul_split k R hk
  omega

#print axioms total_mono
#print axioms maxVal_le_iff
#print axioms ceilDiv_le_iff
#print axioms sum_mul_split
#print axioms allocate
#print axioms fits_to_budget
#print axioms budget_sums
#print axioms budget_pointwise
#print axioms cap_q_identity
#print axioms cap_at_identity
#print axioms feasible_total_iff
#print axioms feasible_interval
#print axioms exact_minimum
#print axioms padded_local
#print axioms padded_global
end CycleBudgets9
