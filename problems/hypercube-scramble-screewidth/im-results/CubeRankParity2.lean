import Std

namespace CubeRankParity2

-- A state records the actual cube bits, the side of the bipartite graph,
-- and the coordinate directions of all positive-weight incident edges.
structure State (n : Nat) where
  bits : Fin n -> Bool
  side : Bool
  active : Fin n -> Bool

def flip {n : Nat} (x : Fin n -> Bool) (i : Fin n) : Fin n -> Bool :=
  fun j => if j = i then !(x j) else x j

def center {n : Nat} (s : State n) : Fin n -> Bool :=
  fun j => (!(s.active j)) ^^ s.bits j ^^ s.side

def Step {n : Nat} (s t : State n) : Prop :=
  exists i : Fin n, s.active i = true /\ t.bits = flip s.bits i /\
    t.side = !s.side /\ (forall j, t.active j = if j = i then true else !(s.active j))

theorem center_step {n : Nat} {s t : State n} (h : Step s t) : center s = center t := by
  obtain ⟨i, hi, hb, hs, ha⟩ := h
  funext j
  simp only [center, hb, hs, ha, flip]
  by_cases hj : j = i
  · subst j
    simp only [hi]
    cases s.bits i <;> cases s.side <;> decide
  · simp only [ite_eq_right hj]
    cases s.active j <;> cases s.bits j <;> cases s.side <;> decide

inductive Walk {n : Nat} : State n -> State n -> Prop where
  | refl (s : State n) : Walk s s
  | next {s t u : State n} : Walk s t -> Step t u -> Walk s u

theorem center_walk {n : Nat} {s t : State n} (h : Walk s t) : center s = center t := by
  induction h with
  | refl => rfl
  | next _ hst ih => exact ih.trans (center_step hst)

theorem active_iff {n : Nat} (s : State n) (j : Fin n) :
    s.active j = true ↔ s.bits j = (center s j ^^ s.side) := by
  unfold center
  cases s.active j <;> cases s.bits j <;> cases s.side <;> decide

def one (b : Bool) : Nat := if b then 1 else 0

def activeCount {α : Type} (xs : List α) (a : α -> Bool) : Nat :=
  (xs.map (fun x => one (a x))).sum

theorem count_pair {α : Type} [DecidableEq α] (xs : List α) (a b : α -> Bool) (i : α)
    (hi : a i = true) (h : ∀ j, b j = if j = i then true else !(a j)) :
    activeCount xs a + activeCount xs b = xs.length + xs.countP (fun j => decide (j = i)) := by
  induction xs with
  | nil => rfl
  | cons j js ih =>
    have hfirst : one (a j) + one (b j) = 1 + (if j = i then 1 else 0) := by
      by_cases hj : j = i
      · subst j
        have hbi : b i = true := by simp [h]
        simp [one, hi, hbi]
      · have hbj : b j = !(a j) := by simp [h, hj]
        rw [hbj]
        cases a j <;> simp [one, hj]
    simp only [activeCount, List.map_cons, List.sum_cons, List.length_cons, List.countP_cons]
      at ih ⊢
    by_cases hj : j = i
    · simp only [hj, decide_true, ite_true] at hfirst ⊢
      omega
    · simp only [hj, decide_false, Bool.false_eq_true, ite_false] at hfirst ⊢
      omega

theorem edge_degree_sum {n : Nat} (s t : State n) (h : Step s t) :
    activeCount (List.finRange n) s.active + activeCount (List.finRange n) t.active = n + 1 := by
  obtain ⟨i, hi, _, _, ha⟩ := h
  have hp := count_pair (List.finRange n) s.active t.active i hi ha
  have hc : (List.finRange n).countP (fun j => decide (j = i)) = 1 := by
    have he : (List.finRange n).countP (fun j => decide (j = i)) = (List.finRange n).count i := by
      rw [List.count_eq_countP]
      apply congrArg (fun p => (List.finRange n).countP p)
      funext j
      by_cases hj : j = i <;> simp [hj]
    rw [he]
    exact (List.nodup_finRange n).count_of_mem (List.mem_finRange i)
  rw [hc] at hp
  simpa using hp

theorem even_regular_impossible (n d : Nat) (he : n % 2 = 0) (hdeg : d + d = n + 1) : False := by omega

-- Rational arithmetic for the disjoint-support minimization of the local energy.
def energy (u v : Rat) : Rat := u*u + v*v + 4*u*v

theorem two_shift (u v s t z : Rat) :
    energy (u+z) (v-z) + energy (s-z) (t+z) - (energy u v + energy s t) =
      2*z*(v-u+s-t) - 4*z*z := by
  unfold energy
  grind

theorem two_shift_forward (u v s t z : Rat) (hz : 0 ≤ z) (h : v-u+s-t ≤ 0) :
    energy (u+z) (v-z) + energy (s-z) (t+z) ≤ energy u v + energy s t := by
  have ha := Rat.mul_nonneg hz hz
  have hb := Rat.mul_nonneg hz (show 0 ≤ -(v-u+s-t) by grind)
  have he := two_shift u v s t z
  grind

theorem two_shift_backward (u v s t z : Rat) (hz : 0 ≤ z) (h : 0 ≤ v-u+s-t) :
    energy (u-z) (v+z) + energy (s+z) (t-z) ≤ energy u v + energy s t := by
  have ha := Rat.mul_nonneg hz hz
  have hb := Rat.mul_nonneg hz h
  have he := two_shift u v s t (-z)
  grind

-- The one remaining mixed direction; p,q count the pure directions.
def mixedEnergy (p q b x y : Rat) : Rat :=
  q*(b-x)*(b-x) + p*(b-y)*(b-y) + p*q*energy x y

theorem mixed_shift (p q b x y z : Rat) :
    mixedEnergy p q b (x+z) (y-z) - mixedEnergy p q b x y =
    2*z*(q*(x-b)+p*(b-y)+p*q*(y-x)) + (p+q-2*p*q)*z*z := by
  unfold mixedEnergy energy
  grind

theorem mixed_curvature (p q : Rat) (hp : 1 ≤ p) (hq : 1 ≤ q) : p+q-2*p*q ≤ 0 := by
  have ha := Rat.mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ q-1 by grind)
  have hb := Rat.mul_nonneg (show 0 ≤ q by grind) (show 0 ≤ p-1 by grind)
  grind

theorem mixed_forward (p q b x y z : Rat) (hp : 1 ≤ p) (hq : 1 ≤ q) (hz : 0 ≤ z)
    (h : q*(x-b)+p*(b-y)+p*q*(y-x) ≤ 0) :
    mixedEnergy p q b (x+z) (y-z) ≤ mixedEnergy p q b x y := by
  have hc := mixed_curvature p q hp hq
  have ha := Rat.mul_nonneg hz hz
  have hb := Rat.mul_nonneg hz (show 0 ≤ -(q*(x-b)+p*(b-y)+p*q*(y-x)) by grind)
  have hd := Rat.mul_nonneg (show 0 ≤ -(p+q-2*p*q) by grind) ha
  have he := mixed_shift p q b x y z
  grind

theorem mixed_backward (p q b x y z : Rat) (hp : 1 ≤ p) (hq : 1 ≤ q) (hz : 0 ≤ z)
    (h : 0 ≤ q*(x-b)+p*(b-y)+p*q*(y-x)) :
    mixedEnergy p q b (x-z) (y+z) ≤ mixedEnergy p q b x y := by
  have hc := mixed_curvature p q hp hq
  have ha := Rat.mul_nonneg hz hz
  have hb := Rat.mul_nonneg hz h
  have hd := Rat.mul_nonneg (show 0 ≤ -(p+q-2*p*q) by grind) ha
  have he := mixed_shift p q b x y (-z)
  grind

-- If all of one weight family is in the mixed direction, transferring
-- the other family to the q pure directions does not increase energy.
theorem one_pure_side (q b y : Rat) (hq : 1 ≤ q) (hb : 0 ≤ b) (hy : 0 ≤ y) :
    q*energy b 0+b*b ≤ q*energy b y+(b-y)*(b-y) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ q+1 by grind) (Rat.mul_nonneg hy hy)
  have h2 := Rat.mul_nonneg (show 0 ≤ 4*q-2 by grind) (Rat.mul_nonneg hb hy)
  unfold energy
  grind

-- Integer parity gate: no two positive integral support sizes of total
-- 2d-1 have product exceeding d(d-1).
theorem odd_sum_product (p q d : Int) (h : p+q=2*d-1) : p*q ≤ d*(d-1) := by
  have hprod : 0 ≤ (p-d)*(p-d+1) := by
    by_cases hp : p-d ≥ 0
    · exact Int.mul_nonneg hp (by omega)
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hq : q = 2*d-1-p := by omega
  rw [hq]
  have he : d*(d-1)-p*(2*d-1-p) = (p-d)*(p-d+1) := by grind
  omega

-- Given the two Cauchy inequalities and the integer parity gate,
-- this is the cross-multiplied disjoint-support energy lower bound.
theorem disjoint_lower (p q d b u v : Rat) (hp : 0 < p) (hq : 0 < q)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hs : p+q=2*d-1) (hm : p*q ≤ d*(d-1))
    (hcu : b*b ≤ p*u) (hcv : b*b ≤ q*v) :
    (2*d-1)*b*b ≤ d*(d-1)*(u+v) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ q by grind) (show 0 ≤ p*u-b*b by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ q*v-b*b by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ d*(d-1)-p*q by grind) (show 0 ≤ u+v by grind)
  have he : q*(p*u-b*b)+p*(q*v-b*b)+(d*(d-1)-p*q)*(u+v) =
      d*(d-1)*(u+v)-(p+q)*b*b := by grind
  rw [hs] at he
  grind

-- Minimize over the distinguished edge weight a, without division.
theorem even_local_energy (d M a F : Rat) (hd : 1 < d)
    (hF : (2*d-1)*(M-a)*(M-a) ≤ d*(d-1)*F) :
    2*(2*d-1)*M*M ≤ (2*d*d-1)*(2*a*a+F) := by
  have hdd := Rat.mul_nonneg (show 0 ≤ d by grind) (show 0 ≤ d-1 by grind)
  have hp : 0 ≤ 2*d*d-1 := by grind
  have hmul := Rat.mul_nonneg hp (show 0 ≤ d*(d-1)*F-(2*d-1)*(M-a)*(M-a) by grind)
  have hsquare (x : Rat) : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -x := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hz := hsquare ((2*d*d-1)*a-(2*d-1)*M)
  have ht : 0 ≤ d*(d-1)*((2*d*d-1)*(2*a*a+F)-2*(2*d-1)*M*M) := by grind
  have hpos : 0 < d*(d-1) := Rat.mul_pos (by grind) (by grind)
  have h0 := Rat.le_of_mul_le_mul_left (show d*(d-1)*0 ≤ d*(d-1)*((2*d*d-1)*(2*a*a+F)-2*(2*d-1)*M*M) by simpa using ht) hpos
  grind

-- Exact scalar translation of the improved trace deficit.
theorem even_rank_trace (d k M r s p t : Rat) (hd : 1 < d) (hk : 0 < k)
    (hM : 0 < M) (hr : 0 ≤ r)
    (hdef : (2*d-1)*k*M*M ≤ (2*d*d-1)*(s+4*p))
    (ht : t=2*k*M*M-s-4*p) (hcs : k*k*M*M ≤ r*t) :
    k*(2*d*d-1) ≤ r*(4*d*d-2*d-1) := by
  have ha : 0 ≤ 2*d*d-1 := by
    have := Rat.mul_nonneg (show 0 ≤ d-1 by grind) (show 0 ≤ d+1 by grind)
    grind
  have htrace : (4*d*d-2*d-1)*k*M*M-(2*d*d-1)*t =
      (2*d*d-1)*(s+4*p)-(2*d-1)*k*M*M := by rw [ht]; grind
  have hdiff : 0 ≤ (4*d*d-2*d-1)*k*M*M-(2*d*d-1)*t := by rw [htrace]; grind
  have hb := Rat.mul_nonneg hr hdiff
  have hc := Rat.mul_nonneg ha (show 0 ≤ r*t-k*k*M*M by grind)
  have hd2 : 0 < k*M*M := Rat.mul_pos (Rat.mul_pos hk hM) hM
  have he : (k*M*M)*(k*(2*d*d-1)) ≤ (k*M*M)*(r*(4*d*d-2*d-1)) := by grind
  exact Rat.le_of_mul_le_mul_left he hd2

end CubeRankParity2

#print axioms CubeRankParity2.center_step
#print axioms CubeRankParity2.center_walk
#print axioms CubeRankParity2.active_iff
#print axioms CubeRankParity2.count_pair
#print axioms CubeRankParity2.edge_degree_sum
#print axioms CubeRankParity2.even_regular_impossible
#print axioms CubeRankParity2.two_shift_forward
#print axioms CubeRankParity2.two_shift_backward
#print axioms CubeRankParity2.mixed_forward
#print axioms CubeRankParity2.mixed_backward
#print axioms CubeRankParity2.one_pure_side
#print axioms CubeRankParity2.odd_sum_product
#print axioms CubeRankParity2.disjoint_lower
#print axioms CubeRankParity2.even_local_energy
#print axioms CubeRankParity2.even_rank_trace
