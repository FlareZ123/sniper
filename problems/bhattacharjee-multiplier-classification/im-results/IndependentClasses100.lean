import Std

namespace IndependentClasses100

-- Algebraic interface only: no class-field or number-field theorem is assumed
-- to have been formalized. These axioms are hypotheses on abstract groups.
structure AbelianOps (G : Type) where
  zero : G
  add : G → G → G
  neg : G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  neg_add : ∀ a, add (neg a) a = zero

namespace AbelianOps
variable {G : Type} (o : AbelianOps G)

theorem add_zero (a : G) : o.add a o.zero = a := by
  rw [o.comm, o.zero_add]

theorem add_neg (a : G) : o.add a (o.neg a) = o.zero := by
  rw [o.comm, o.neg_add]

theorem cancel_left {a b c : G} (h : o.add a b = o.add a c) : b = c := by
  have h' := congrArg (o.add (o.neg a)) h
  rw [← o.assoc, ← o.assoc, o.neg_add, o.zero_add, o.zero_add] at h'
  exact h'

theorem cancel_right {a b c : G} (h : o.add b a = o.add c a) : b = c := by
  apply o.cancel_left (a := a)
  rw [o.comm a b, o.comm a c]
  exact h

end AbelianOps

-- The abstract splitting of a retraction: existence and uniqueness of the
-- coordinates in H and ker(f), with an explicit inverse to the product map.
theorem split_coordinates {G H : Type} (g : AbelianOps G) (h : AbelianOps H)
    (f : G → H) (s : H → G)
    (hf : ∀ x y, f (g.add x y) = h.add (f x) (f y))
    (hz : f g.zero = h.zero)
    (hs : ∀ x, f (s x) = x) :
    ∀ x : G, ∃ a : H, ∃ b : G,
      f b = h.zero ∧ g.add (s a) b = x ∧
      ∀ a' b', f b' = h.zero → g.add (s a') b' = x → a' = a ∧ b' = b := by
  intro x
  refine ⟨f x, g.add (g.neg (s (f x))) x, ?_, ?_, ?_⟩
  · have hh : h.add (f (g.neg (s (f x)))) (f x) = h.zero := by
      calc
        h.add (f (g.neg (s (f x)))) (f x) =
          h.add (f (g.neg (s (f x)))) (f (s (f x))) := congrArg (h.add (f (g.neg (s (f x))))) (hs (f x)).symm
        _ = f (g.add (g.neg (s (f x))) (s (f x))) := (hf _ _).symm
        _ = h.zero := by rw [g.neg_add, hz]
    rw [hf]
    exact hh
  · rw [← g.assoc, g.add_neg, g.zero_add]
  · intro a' b' hb' heq
    have ha' : a' = f x := by
      have hh := congrArg f heq
      rw [hf, hs, hb', h.add_zero] at hh
      exact hh
    subst a'
    refine ⟨rfl, g.cancel_left (a := s (f x)) ?_⟩
    rw [heq, ← g.assoc, g.add_neg, g.zero_add]

-- If the joint character map is onto, its extra coordinates are onto
-- already on the kernel of the distinguished-coordinate projection.
theorem kernel_extra_surjective {G H J : Type} (zeroH : H)
    (f : G → H) (q : G → J)
    (honto : Function.Surjective (fun x => (f x, q x))) :
    Function.Surjective (fun x : {x : G // f x = zeroH} => q x.val) := by
  intro y
  obtain ⟨x, hx⟩ := honto (zeroH, y)
  exact ⟨⟨x, congrArg Prod.fst hx⟩, congrArg Prod.snd hx⟩

-- In a diagonal character matrix, each invertible generator detects its
-- coordinate for composite as well as prime modulus.
theorem diagonal_character_injective {n : Nat} (k : Int)
    (a c d u v : Fin n → Int)
    (hbez : ∀ i, u i * a i + v i * k = 1)
    (hm : ∀ i, k ∣ a i * (c i - d i)) :
    ∀ i, k ∣ c i - d i := by
  intro i
  obtain ⟨j, hj⟩ := hm i
  refine ⟨u i*j + v i*(c i-d i), ?_⟩
  have hb := hbez i
  grind

-- A local character of full order k on a group of order k*u remains
-- surjective on its order-k subgroup when gcd(u,k)=1 (Bezout version).
theorem choose_conductor_exponent (k u b inv c : Int)
    (hbez : inv*u+c*k = 1) : ∃ t, k ∣ u*t-b := by
  refine ⟨inv*b, ⟨-c*b, ?_⟩⟩
  grind

-- Lift an imposed double root mod q to an Eisenstein quadratic factor:
-- the integer value is made exactly q modulo q^2 by a one-coefficient shift.
theorem lift_value (q f w u v : Int)
    (hbez : w*u+q*v = 1) (hf : q ∣ f) :
    ∃ t : Int, q*q ∣ (f+q*w*t-q) := by
  obtain ⟨c, hc⟩ := hf
  refine ⟨u*(1-c), ⟨v*(c-1), ?_⟩⟩
  grind

-- The Wronskian of a monic degree-N polynomial and a monic degree-D
-- modulus has leading coefficient N-D in degree N+D-1.
-- This is the degree/leading coefficient core; the polynomial bridge is prose.
theorem wronskian_leading_nonzero (N D q : Nat)
    (hND : D < N) (hq : N < q) :
    (N-D) % q ≠ 0 := by
  have hlt : N-D < q := by omega
  rw [Nat.mod_eq_of_lt hlt]
  omega

-- Exact remaining exponent for the disjoint transposition and odd cycle
-- in Frobenius cycle type (2,n-3,1), for even n >= 6.
theorem transposition_exponent (n : Nat) (hn : 6 ≤ n) (he : n % 2 = 0) :
    0 < n-3 ∧ (n-3) % 2 = 1 := by omega

-- All-r subsets of the r+1 classes, sum relation only: if a coefficient
-- vector omits a P_j, then the Q coefficient is divisible by k as well.
theorem omitted_column_relation {n : Nat} (k m inv v q : Int)
    (c : Fin n → Int) (j : Fin n)
    (hbez : inv*m+v*k = 1)
    (hrel : ∀ i, k ∣ m*c i-q)
    (hj : c j = 0) : k ∣ q ∧ ∀ i, k ∣ c i := by
  obtain ⟨t, ht⟩ := hrel j
  have hq : k ∣ q := by
    refine ⟨-t, ?_⟩
    rw [hj, Int.mul_zero] at ht
    grind
  refine ⟨hq, ?_⟩
  intro i
  obtain ⟨s, hs⟩ := hrel i
  obtain ⟨t', ht'⟩ := hq
  refine ⟨inv*(s+t') + v*c i, ?_⟩
  grind

#print axioms split_coordinates
#print axioms kernel_extra_surjective
#print axioms diagonal_character_injective
#print axioms choose_conductor_exponent
#print axioms lift_value
#print axioms wronskian_leading_nonzero
#print axioms transposition_exponent
#print axioms omitted_column_relation

end IndependentClasses100
