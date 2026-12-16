import Std

namespace AlternatingHeight29

-- A two-edge alternating step x -> y -> u uses a forward S edge
-- and a reverse E edge. The endpoints of every Walk lie on the X side.
inductive Walk {X Y : Type} (S E : X -> Y -> Prop) : X -> X -> Type where
  | nil (x : X) : Walk S E x x
  | step {x u z : X} (y : Y) (f : S x y) (e : E u y)
      (tail : Walk S E u z) : Walk S E x z

def gain {X Y : Type} {S E : X -> Y -> Prop} (r t : X -> Y -> Int)
    {x z : X} : Walk S E x z -> Int
  | .nil _ => 0
  | @Walk.step _ _ _ _ x u _ y _ _ tail =>
      r x y - r u y - t u y + gain r t tail

-- Every feasible pair of potentials gives a telescoping walk bound.
theorem walk_telescope {X Y : Type} {S E : X -> Y -> Prop}
    (r t : X -> Y -> Int) (a : X -> Int) (b : Y -> Int)
    (forward : forall x y, S x y -> r x y <= a x - b y)
    (backward : forall x y, E x y -> a x - b y <= r x y + t x y)
    {x z : X} (w : Walk S E x z) : gain r t w <= a x - a z := by
  induction w with
  | nil x => simp [gain]
  | @step x u z y f e tail ih =>
    have hf := forward x y f
    have hb := backward u y e
    simp only [gain]
    omega

-- Elementary bounded maximum, with no finiteness of the underlying graph.
theorem nat_bounded_max (P : Nat -> Prop) (h0 : P 0) (H : Nat)
    (bound : forall n, P n -> n <= H) :
    exists m, P m /\ forall n, P n -> n <= m := by
  classical
  induction H with
  | zero =>
    exact ⟨0, h0, bound⟩
  | succ H ih =>
    by_cases h : P (H+1)
    · exact ⟨H+1, h, bound⟩
    · apply ih
      intro n hn
      have hb := bound n hn
      by_cases hc : n <= H
      · exact hc
      · have he : n = H+1 := by omega
        exact False.elim (h (he ▸ hn))

theorem int_bounded_max (P : Int -> Prop) (lo hi : Int) (hl : P lo)
    (bound : forall z, P z -> z <= hi) :
    exists m, P m /\ lo <= m /\ forall z, P z -> z <= m := by
  have hle : lo <= hi := bound lo hl
  let Q : Nat -> Prop := fun n => P (lo + (n : Int))
  have h0 : Q 0 := by simpa [Q] using hl
  have hb : forall n, Q n -> n <= (hi-lo).toNat := by
    intro n hn
    have h := bound (lo + (n : Int)) hn
    omega
  obtain ⟨m, hm, hmmax⟩ := nat_bounded_max Q h0 (hi-lo).toNat hb
  refine ⟨lo + (m : Int), hm, by omega, ?_⟩
  intro z hz
  by_cases h : z < lo
  · omega
  · have he : lo + ((z-lo).toNat : Int) = z := by omega
    have hq : Q (z-lo).toNat := by change P (lo + ((z-lo).toNat : Int)); rw [he]; exact hz
    have hmax := hmmax (z-lo).toNat hq
    omega

-- The exact converse: bounded signed alternating walks yield bounded
-- integer source/target potentials, on arbitrary vertex types.
theorem potentials_of_walk_cap {X Y : Type} (S E : X -> Y -> Prop)
    (r t : X -> Y -> Int) (H K : Int) (hH : 0 <= H) (hK : 0 <= K)
    (forward_upper : forall x y, S x y -> r x y <= K)
    (reverse_nonneg : forall x y, E x y -> 0 <= r x y + t x y)
    (cap : forall x z, forall w : Walk S E x z, gain r t w <= H) :
    exists (a : X -> Int) (b : Y -> Int),
      (forall x, 0 <= a x /\ a x <= H) /\
      (forall y, -K <= b y /\ b y <= H) /\
      (forall x y, S x y -> r x y <= a x - b y) /\
      (forall x y, E x y -> a x - b y <= r x y + t x y) := by
  classical
  let Reach : X -> Int -> Prop := fun x g =>
    exists z, exists w : Walk S E x z, gain r t w = g
  have exA (x : X) : exists m, Reach x m /\ 0 <= m /\
      forall g, Reach x g -> g <= m := by
    apply int_bounded_max (Reach x) 0 H
    · exact ⟨x, .nil x, rfl⟩
    · intro g hg
      obtain ⟨z,w,hw⟩ := hg
      rw [← hw]
      exact cap x z w
  let a : X -> Int := fun x => Classical.choose (exA x)
  have ha (x : X) : Reach x (a x) /\ 0 <= a x /\
      forall g, Reach x g -> g <= a x := Classical.choose_spec (exA x)
  have amax (x : X) : a x <= H := by
    obtain ⟨z,w,hw⟩ := (ha x).1
    have h := cap x z w
    omega
  have pairBound (x u : X) (y : Y) (f : S x y) (e : E u y) :
      r x y - r u y - t u y + a u <= a x := by
    obtain ⟨z,w,hw⟩ := (ha u).1
    apply (ha x).2.2
    exact ⟨z, .step y f e w, by simp only [gain, hw]⟩
  let Cand : Y -> Int -> Prop := fun y g =>
    g = -K \/ exists u, E u y /\ g = a u - r u y - t u y
  have exB (y : Y) : exists m, Cand y m /\ -K <= m /\
      forall g, Cand y g -> g <= m := by
    apply int_bounded_max (Cand y) (-K) H
    · exact Or.inl rfl
    · intro g hg
      rcases hg with he | ⟨u,e,he⟩
      · omega
      · have hb := amax u
        have hr := reverse_nonneg u y e
        omega
  let b : Y -> Int := fun y => Classical.choose (exB y)
  have hb (y : Y) : Cand y (b y) /\ -K <= b y /\
      forall g, Cand y g -> g <= b y := Classical.choose_spec (exB y)
  refine ⟨a,b,?_,?_,?_,?_⟩
  · intro x
    exact ⟨(ha x).2.1, amax x⟩
  · intro y
    refine ⟨(hb y).2.1, ?_⟩
    rcases (hb y).1 with he | ⟨u,e,he⟩
    · omega
    · have h := amax u
      have hr := reverse_nonneg u y e
      omega
  · intro x y f
    rcases (hb y).1 with he | ⟨u,e,he⟩
    · have h := forward_upper x y f
      have h0 := (ha x).2.1
      omega
    · have h := pairBound x u y f e
      omega
  · intro x y e
    have h := (hb y).2.2 (a x-r x y-t x y) (Or.inr ⟨x,e,rfl⟩)
    omega

-- Pointwise lattice closure and modularity used to attain the measurable
-- finite-height dual by tailwise infima.
theorem lattice_feasible (a1 a2 b1 b2 r : Int)
    (h1 : r <= a1-b1) (h2 : r <= a2-b2) :
    r <= min a1 a2-min b1 b2 /\ r <= max a1 a2-max b1 b2 := by
  omega

theorem lattice_modular (a1 a2 b1 b2 : Int) :
    (min a1 a2-min b1 b2)+(max a1 a2-max b1 b2) =
      (a1-b1)+(a2-b2) := by omega

-- Conditional clipping: k is the maximum forward reward from any source
-- whose potential can exceed H. The sentinel -1 means no such source.
theorem clip_feasible (p q H k r : Int)
    (h : r <= p-q) (hk : p > H -> r <= k) :
    r <= min p H - min q (H-k) := by
  by_cases hp : p <= H
  · omega
  · have hk' := hk (by omega)
    omega

-- The positive slack increase is controlled simultaneously by the incoming
-- reward surplus and the target's remaining signed-path budget.
theorem clip_excess (p q H k r Q : Int) (h : r <= p-q) (hq : q <= Q) :
    max 0 ((min p H-min q (H-k))-(p-q)) <=
      min (max 0 (k-r)) (max 0 (Q+k-H)) := by
  omega

-- Along a reward-K chain a height-H dual loses at least the excess range.
theorem chain_step (a b k : Int) : k + b-a <= max 0 (k+b-a) := by omega

theorem chain_telescopes (a : Nat -> Int) (K : Int) (n : Nat) :
    (List.range n |>.map (fun i => K+a (i+1)-a i)).sum =
      (n : Int)*K + a n-a 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp [List.range_succ, ih, Int.natCast_succ, Int.add_mul]
    omega

#print axioms walk_telescope
#print axioms nat_bounded_max
#print axioms int_bounded_max
#print axioms potentials_of_walk_cap
#print axioms lattice_feasible
#print axioms lattice_modular
#print axioms clip_feasible
#print axioms clip_excess
#print axioms chain_telescopes

end AlternatingHeight29
