import Std

/- Agent 48: arithmetic and group-semantic core of the balanced-packet
   reduction. All group operations and laws are explicit hypotheses.
   The existence of the initial packet partitions and graph-incidence
   transfer are the external, written mathematical premises. -/
namespace BalancedPackets48

universe u
structure AddGroup (G : Type u) where
  zero : G
  add : G → G → G
  neg : G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zeroRight : ∀ a, add a zero = a
  negRight : ∀ a, add a (neg a) = zero

variable {G : Type u} (g : AddGroup G)
local infixl:65 " +g " => g.add
local prefix:75 "-g" => g.neg

 theorem zero_left (x : G) : g.zero +g x = x := by
  rw [g.comm, g.zeroRight]
 theorem neg_left (x : G) : (-g x) +g x = g.zero := by
  rw [g.comm, g.negRight]
 theorem cancel_right {x y z : G} (h : x +g z = y +g z) : x = y := by
  have hh := congrArg (fun w => w +g (-g z)) h
  simp only [g.assoc, g.negRight, g.zeroRight] at hh
  exact hh
 theorem cancel_left {x y z : G} (h : z +g x = z +g y) : x = y := by
  rw [g.comm z x, g.comm z y] at h
  exact cancel_right g h
 theorem neg_unique {x y : G} (h : x +g y = g.zero) : y = -g x := by
  apply cancel_left g (z:=x)
  rw [h, g.negRight]
 theorem neg_neg (x : G) : -g (-g x) = x := by
  exact (neg_unique g (neg_left g x)).symm
 theorem swap_middle (a b c d : G) :
    (a +g b) +g (c +g d) = (a +g c) +g (b +g d) := by
  rw [g.assoc a b, ← g.assoc b c d, g.comm b c, g.assoc c b d, ← g.assoc a c]

-- A centered 4-packet is also balanced 2:2 if one leaf is self-inverse.
 theorem flexible_four {c x y z : G}
    (hc : c = (x +g y) +g z) (hz : z +g z = g.zero) :
    c +g z = x +g y := by
  rw [hc, g.assoc, hz, g.zeroRight]

 theorem flexible_any_leaf {c x y z : G}
    (hc : c = (x +g y) +g z)
    (hi : x +g x = g.zero ∨ y +g y = g.zero ∨ z +g z = g.zero) :
    c +g x = y +g z ∨ c +g y = x +g z ∨ c +g z = x +g y := by
  rcases hi with hx | hy | hz
  · left
    apply flexible_four g (z:=x)
    · rw [hc, g.assoc x y z, g.comm x (y +g z)]
    · exact hx
  · right; left
    apply flexible_four g (z:=y)
    · rw [hc, g.comm x y, g.assoc y x z, g.comm y (x +g z)]
    · exact hy
  · right; right
    exact flexible_four g hc hz

-- A pair of inverse pairs is a balanced 4-packet.
 theorem two_pairs (x y : G) : x +g (-g x) = y +g (-g y) := by
  rw [g.negRight, g.negRight]

-- If all four self-inverse weights have total zero, every 2:2 split balances.
 theorem inv_four {a b c d : G}
    (ha : a +g a = g.zero) (hb : b +g b = g.zero)
    (h : (a +g b) +g (c +g d) = g.zero) :
    a +g b = c +g d := by
  have hab : (a +g b) +g (a +g b) = g.zero := by
    rw [swap_middle g, ha, hb, g.zeroRight]
  exact (neg_unique g hab).trans (neg_unique g h).symm

-- Exact exceptional 5-packet conversion: 0 plus four involutions, and a
-- fresh inverse pair, supply one centered 3 and one balanced 4.
 theorem five_plus_pair {a b c d x : G}
    (ha : a +g a = g.zero) (hb : b +g b = g.zero)
    (h : (a +g b) +g (c +g d) = g.zero) :
    x +g (-g x) = g.zero ∧ a +g b = c +g d :=
  ⟨g.negRight x, inv_four g ha hb h⟩

-- Inverse-pair padding does not change either side sum.
 theorem pad_pair (s x : G) : (s +g x) +g (-g x) = s := by
  rw [g.assoc, g.negRight, g.zeroRight]

-- Four possible solutions of 2t=sum S ensure one outside a triple.
 theorem four_avoid_three (a b c w x y z : G)
    (h1 : w ≠ x) (h2 : w ≠ y) (h3 : w ≠ z)
    (h4 : x ≠ y) (h5 : x ≠ z) (h6 : y ≠ z) :
    (w ≠ a ∧ w ≠ b ∧ w ≠ c) ∨
    (x ≠ a ∧ x ≠ b ∧ x ≠ c) ∨
    (y ≠ a ∧ y ≠ b ∧ y ≠ c) ∨
    (z ≠ a ∧ z ≠ b ∧ z ≠ c) := by
  classical
  grind

-- All named root choices outside the three vertex weights give nonzero
-- opposite edge labels and the correct incident sums.
 theorem triangle_edges {a b c t : G}
    (ht : t +g t = (a +g b) +g c)
    (ha : t ≠ a) (hb : t ≠ b) (hc : t ≠ c) :
    t +g (-g a) ≠ g.zero ∧ t +g (-g b) ≠ g.zero ∧ t +g (-g c) ≠ g.zero ∧
    (t +g (-g b)) +g (t +g (-g c)) = a ∧
    (t +g (-g a)) +g (t +g (-g c)) = b ∧
    (t +g (-g a)) +g (t +g (-g b)) = c := by
  have nonzero (x : G) (hx : t ≠ x) : t +g (-g x) ≠ g.zero := by
    intro hz
    apply hx
    apply cancel_right g (z:= -g x)
    rw [hz, g.negRight]
  have weight (x y z : G) (h : t +g t = (x +g y) +g z) :
      (t +g (-g y)) +g (t +g (-g z)) = x := by
    rw [swap_middle g, h]
    rw [g.assoc x y z, g.assoc]
    have hp : (y +g z) +g ((-g y) +g (-g z)) = g.zero := by
      rw [swap_middle g, g.negRight, g.negRight, g.zeroRight]
    rw [hp, g.zeroRight]
  refine ⟨nonzero a ha, nonzero b hb, nonzero c hc, weight a b c ht, ?_, ?_⟩
  · apply weight b a c
    rw [g.comm b a]
    exact ht
  · apply weight c a b
    rw [g.assoc c a b, g.comm c (a +g b)]
    exact ht

-- Choose the number r of 4-packets in the auxiliary star cover.
-- a is even, M is the even number of self-inverse elements.
 theorem choose_aux (M e b a : Nat) (hM : M % 2 = 0) (ha : a % 2 = 0)
    (h : M ≤ 4*(e+b)+3*a) :
    ∃ r : Nat, e ≤ r ∧ r ≤ e+b ∧ M ≤ 4*r+3*a ∧
      (e < r → 4*r+3*a ≤ M+2) := by
  by_cases h0 : M ≤ 4*e+3*a
  · exact ⟨e, by omega, by omega, h0, by omega⟩
  · let r := (M-3*a+3)/4
    have hr : r = (M-3*a+3)/4 := rfl
    exact ⟨r, by omega, by omega, by omega, by omega⟩

 theorem profile_conversion (N M e b a p r : Nat)
    (hn : N=4*(e+b)+3*a+2*p)
    (hr : e≤r) (hb : r≤e+b) (hm : M≤4*r+3*a)
    (hmin : e<r → 4*r+3*a≤M+2) :
    N=4*r+3*a+2*(p+2*(e+b-r)) ∧
    (r-e)+(e+b-r)=b ∧
    (e<r → 4*r+3*a-M≤2) := by omega

-- A 4-packet with at most two non-involution atoms has an involution leaf.
 theorem inv_leaf_flag (i j k l : Nat)
    (hi : i≤1) (hj : j≤1) (hk : k≤1) (hl : l≤1)
    (h : i+j+k+l≤2) : j=0 ∨ k=0 ∨ l=0 := by omega

-- When b>=1, the exceptional all-odd construction has one fresh pair
-- for splitting the 5-core into an A-packet and a balanced B-packet.
 theorem exception_padding (N b a p : Nat)
    (hb : 1≤b) (hn : N=4*b+3*a+2*p) :
    3*a+4≤N ∧ N-(3*a+2) = 2*(p+2*b-1) ∧
    1≤p+2*b-1 ∧ p+2*b-2 = p+2*(b-1) := by omega

-- Distribute a prescribed number of units among finite capacities.
 theorem distribute : ∀ (caps : List Nat) (s : Nat), s≤caps.sum →
    ∃ xs : List Nat, xs.length=caps.length ∧ xs.sum=s ∧
      (xs.zipWith (fun x c => decide (x <= c)) caps).all id = true := by
  intro caps
  induction caps with
  | nil =>
    intro s h
    have hs : s=0 := by simpa using h
    exact ⟨[], rfl, hs.symm, rfl⟩
  | cons c cs ih =>
    intro s h
    let x := min c s
    have hx : x≤c := Nat.min_le_left _ _
    have hxs : x≤s := Nat.min_le_right _ _
    have hr : s-x≤cs.sum := by
      simp only [List.sum_cons] at h
      dsimp [x]
      omega
    obtain ⟨ys,hylen,hysum,hycap⟩ := ih (s-x) hr
    refine ⟨x::ys, by simp [hylen], by simp [hysum]; omega, ?_⟩
    simp [hx, hycap]

-- Any admissible even padding can be apportioned to the two parts,
-- starting with their prescribed minimal packet side sizes.
 theorem split_capacity (P Q p0 q0 m : Nat)
    (hp : p0≤P) (hq : q0≤Q) (hP : (P-p0)%2=0) (hQ : (Q-q0)%2=0)
    (hm0 : p0+q0≤m) (hm1 : m≤P+Q) (hpar : (m-p0-q0)%2=0) :
    ∃ p1 q1 : Nat, p0≤p1 ∧ p1≤P ∧ q0≤q1 ∧ q1≤Q ∧
      p1+q1=m ∧ (p1-p0)%2=0 ∧ (q1-q0)%2=0 := by
  let r := min ((P-p0)/2) ((m-p0-q0)/2)
  refine ⟨p0+2*r, m-(p0+2*r), ?_⟩
  dsimp [r]
  omega

#print axioms flexible_any_leaf
#print axioms two_pairs
#print axioms five_plus_pair
#print axioms pad_pair
#print axioms four_avoid_three
#print axioms triangle_edges
#print axioms choose_aux
#print axioms profile_conversion
#print axioms inv_leaf_flag
#print axioms exception_padding
#print axioms distribute
#print axioms split_capacity
end BalancedPackets48
