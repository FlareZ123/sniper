import Std

namespace WidthRelativeAnchor23
open Lean.Grind

variable {F : Type} [Field F]

-- The exact null-line radial-cut numerator. Here u is theta dot (b-c),
-- and a2 is w^2 + |b-c|^2. The real part of ell minus 1 is this
-- numerator divided by the positive quadratic denominator.
theorem radialCutNumerator (r u a2 : F) :
    2*r*(r-u) - (r*r - 2*r*u + a2) = r*r - a2 := by
  grind

-- Polynomial moment of weighted scalar nodes.
def moment (ws : List (F × F)) (k : Nat) : F :=
  match ws with
  | [] => 0
  | (a,t) :: rest => a*t^k + moment rest k

-- On the parabolic parameter curve, A_i^2 = u + v*t_i^2.
def parabolicMoment (u v : F) (ws : List (F × F)) (k l : Nat) : F :=
  match ws with
  | [] => 0
  | (a,t) :: rest => a*t^k*(u+v*t^2)^l + parabolicMoment u v rest k l

theorem parabolic_zero_order (u v : F) (ws : List (F × F)) (k : Nat) :
    parabolicMoment u v ws k 0 = moment ws k := by
  induction ws with
  | nil => rfl
  | cons w rest ih =>
    rcases w with ⟨a,t⟩
    simp [parabolicMoment, moment, ih, Semiring.pow_zero, Semiring.mul_one]

theorem parabolic_recur (u v : F) (ws : List (F × F)) (k l : Nat) :
    parabolicMoment u v ws k (l+1) =
      u*parabolicMoment u v ws k l + v*parabolicMoment u v ws (k+2) l := by
  induction ws with
  | nil => simp [parabolicMoment, Semiring.mul_zero, Semiring.add_zero]
  | cons w rest ih =>
    rcases w with ⟨a,t⟩
    simp only [parabolicMoment] at *
    rw [ih, Semiring.pow_succ, Semiring.pow_add]
    grind

-- Exact cancellation through arbitrary tail order K, including all trace terms.
theorem parabolic_cancel (u v : F) (ws : List (F × F)) (K k l : Nat)
    (h : ∀ j ≤ K, moment ws j = 0) (hk : k+2*l ≤ K) :
    parabolicMoment u v ws k l = 0 := by
  induction l generalizing k with
  | zero =>
    rw [parabolic_zero_order]
    exact h k (by omega)
  | succ l ih =>
    rw [parabolic_recur, ih k (by omega), ih (k+2) (by omega)]
    grind

-- First surviving parabolic term is governed by the top ordinary moment.
theorem parabolic_top (u v : F) (ws : List (F × F)) (K k l : Nat)
    (h : ∀ j < K, moment ws j = 0) (hk : k+2*l = K) :
    parabolicMoment u v ws k l = v^l * moment ws K := by
  induction l generalizing k with
  | zero =>
    have he : k = K := by omega
    subst k
    rw [parabolic_zero_order, Semiring.pow_zero, Semiring.one_mul]
  | succ l ih =>
    have hz : parabolicMoment u v ws k l = 0 := by
      apply parabolic_cancel u v ws (K-1) k l
      · intro j hj
        apply h j
        omega
      · omega
    rw [parabolic_recur, hz, ih (k+2) (by omega), Semiring.pow_succ]
    grind

-- A recursive exact divided-difference construction. The head coefficient
-- cancels the zeroth moment; the tail is divided by the node differences.
def reweight (a : F) (ws : List (F × F)) : List (F × F) :=
  ws.map (fun (c,t) => (c*(t-a),t))

def unweight (a : F) (ws : List (F × F)) : List (F × F) :=
  ws.map (fun (c,t) => (c/(t-a),t))

theorem reweight_moment (a : F) (ws : List (F × F)) (k : Nat) :
    moment (reweight a ws) k = moment ws (k+1) - a*moment ws k := by
  induction ws with
  | nil => simp [moment, reweight, Semiring.mul_zero, AddCommGroup.sub_self]
  | cons w rest ih =>
    rcases w with ⟨c,t⟩
    simp only [moment, reweight, List.map_cons] at *
    rw [ih, Semiring.pow_succ]
    grind

theorem reweight_unweight (a : F) (ws : List (F × F))
    (hne : ∀ w ∈ ws, w.2 ≠ a) : reweight a (unweight a ws) = ws := by
  induction ws with
  | nil => rfl
  | cons w rest ih =>
    rcases w with ⟨c,t⟩
    have ht : t ≠ a := hne (c,t) (by simp)
    have hh : t-a ≠ 0 := by grind
    have hi := ih (fun w hw => hne w (by simp [hw]))
    simp only [reweight, unweight, List.map_cons, List.cons.injEq]
    constructor
    · have hmul : c/(t-a)*(t-a) = c := by grind
      simp [hmul]
    · exact hi

def dividedWeights : List F → List (F × F)
  | [] => []
  | [a] => [(1,a)]
  | a :: b :: rest =>
    let tail := unweight a (dividedWeights (b::rest))
    (- moment tail 0,a) :: tail

theorem divided_nodes (xs : List F) : (dividedWeights xs).map Prod.snd = xs := by
  cases xs with
  | nil => rfl
  | cons a xs =>
    cases xs with
    | nil => rfl
    | cons b rest =>
      simp only [dividedWeights, List.map_cons, unweight, List.map_map, Function.comp_def]
      have h := divided_nodes (b::rest)
      simpa only [List.cons.injEq, true_and] using h
termination_by xs.length

theorem divided_zeroth (a b : F) (rest : List F) :
    moment (dividedWeights (a::b::rest)) 0 = 0 := by
  simp only [dividedWeights, moment, Semiring.pow_zero, Semiring.mul_one]
  grind

-- If the scalar nodes are distinct, exact moments of orders below n-1
-- vanish and the (n-1)-st moment is one.
theorem divided_moments (xs : List F) (hne : xs ≠ []) (hd : xs.Pairwise (· ≠ ·)) :
    (∀ k < xs.length-1, moment (dividedWeights xs) k = 0) ∧
    moment (dividedWeights xs) (xs.length-1) = 1 := by
  cases xs with
  | nil => contradiction
  | cons a xs =>
    cases xs with
    | nil =>
      simp [dividedWeights, moment, Semiring.pow_zero, Semiring.mul_one, Semiring.add_zero]
    | cons b rest =>
      let tw := dividedWeights (b::rest)
      let uw := unweight a tw
      have hd' := List.pairwise_cons.mp hd
      have htail := divided_moments (b::rest) (by simp) hd'.2
      have hne' : ∀ w ∈ tw, w.2 ≠ a := by
        intro w hw he
        have hm : w.2 ∈ (tw.map Prod.snd) := List.mem_map.mpr ⟨w, hw, rfl⟩
        rw [show tw.map Prod.snd = b::rest from divided_nodes (b::rest)] at hm
        exact (hd'.1 w.2 hm) he.symm
      have hre : reweight a uw = tw := reweight_unweight a tw hne'
      have hrec (k : Nat) :
          moment (dividedWeights (a::b::rest)) (k+1) =
          a*moment (dividedWeights (a::b::rest)) k + moment tw k := by
        have h := reweight_moment a uw k
        rw [hre] at h
        change (- moment uw 0)*a^(k+1) + moment uw (k+1) =
          a*((- moment uw 0)*a^k + moment uw k) + moment tw k
        rw [Semiring.pow_succ]
        grind
      have hz : ∀ k < (a::b::rest).length-1,
          moment (dividedWeights (a::b::rest)) k = 0 := by
        intro k
        induction k with
        | zero => intro _; exact divided_zeroth a b rest
        | succ k ih =>
          intro hk
          rw [hrec, ih (by omega), htail.1 k (by simp at hk ⊢; omega)]
          grind
      constructor
      · exact hz
      · have he : (a::b::rest).length-1 = (b::rest).length-1+1 := by simp
        rw [he, hrec, hz _ (by simp), htail.2]
        grind
termination_by xs.length

#print axioms radialCutNumerator
#print axioms parabolic_recur
#print axioms parabolic_cancel
#print axioms parabolic_top
#print axioms reweight_unweight
#print axioms divided_nodes
#print axioms divided_moments

end WidthRelativeAnchor23
