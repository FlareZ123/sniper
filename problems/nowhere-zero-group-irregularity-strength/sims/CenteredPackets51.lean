import Std

namespace CenteredPackets51

/-- The arithmetic interface used in the proof is an arbitrary additive
    abelian group. These are hypotheses, not new global axioms. -/
structure AddGroupLaws (G : Type) [Add G] [Neg G] [Zero G] : Prop where
  assoc : forall a b c : G, (a + b) + c = a + (b + c)
  comm : forall a b : G, a + b = b + a
  zero_add : forall a : G, 0 + a = a
  add_zero : forall a : G, a + 0 = a
  neg_add : forall a : G, -a + a = 0
  add_neg : forall a : G, a + -a = 0
  neg_neg : forall a : G, -(-a) = a

variable {G : Type} [Add G] [Neg G] [Zero G]

/-- If the triple c,a,b sums to zero, negating c makes it the
    center of the additive triple. -/
theorem centered_from_zero (g : AddGroupLaws G) (a b c : G)
    (h : (a + b) + c = 0) : a + b = -c := by
  calc
    a + b = (a + b) + 0 := (g.add_zero _).symm
    _ = (a + b) + (c + -c) := by rw [g.add_neg]
    _ = ((a + b) + c) + -c := (g.assoc _ _ _).symm
    _ = -c := by rw [h, g.zero_add]

/-- Equivalent packet equation after replacing the selected element. -/
theorem centered_packet_sum (g : AddGroupLaws G) (a b c : G)
    (h : (a + b) + c = 0) : (a + b) + -c = -c + -c := by
  have hc := centered_from_zero g a b c h
  rw [hc]

/-- Flip the chosen elements, given a negation-invariant selector. -/
def signFlip (selected : G -> Bool) (x : G) : G :=
  if selected x then -x else x

theorem flip_involutive (g : AddGroupLaws G) (selected : G -> Bool)
    (closed : forall x, selected (-x) = selected x) (x : G) :
    signFlip selected (signFlip selected x) = x := by
  by_cases hx : selected x = true
  · simp [signFlip, hx, closed x, g.neg_neg]
  · have hf : selected x = false := by cases h : selected x <;> simp_all
    simp [signFlip, hf]

theorem flip_injective (g : AddGroupLaws G) (selected : G -> Bool)
    (closed : forall x, selected (-x) = selected x) {x y : G}
    (h : signFlip selected x = signFlip selected y) : x = y := by
  have hh := congrArg (signFlip selected) h
  rw [flip_involutive g selected closed, flip_involutive g selected closed] at hh
  exact hh

theorem flip_preserves_nonzero (g : AddGroupLaws G) (selected : G -> Bool)
    (closed : forall x, selected (-x) = selected x)
    (zeroNeg : -(0 : G) = 0) (x : G) (hx : Not (x = 0)) :
    Not (signFlip selected x = 0) := by
  intro h
  have hz : signFlip selected (0 : G) = 0 := by
    simp [signFlip, zeroNeg]
  exact hx (flip_injective g selected closed (h.trans hz.symm))

/-- The special three-pair switch: (x, -(x+s), s) has sum zero. -/
theorem switch_triple_zero (g : AddGroupLaws G) (x s : G) :
    (x + -(x + s)) + s = 0 := by
  calc
    (x + -(x + s)) + s = (-(x+s) + x) + s := by rw [g.comm x (-(x+s))]
    _ = -(x+s) + (x+s) := g.assoc _ _ _
    _ = 0 := g.neg_add _

/-- The selected element becomes the center, while the two leaves are fixed. -/
theorem selected_center_transfer (g : AddGroupLaws G) (selected : G -> Bool)
    (a b c : G) (ha : selected a = false) (hb : selected b = false)
    (hc : selected c = true) (hs : (a+b)+c = 0) :
    signFlip selected a + signFlip selected b = signFlip selected c := by
  simp [signFlip, ha, hb, hc, centered_from_zero g a b c hs]

/-- Distinct self-inverse translates have distinct labels, and opposite
    translates force the double of the base to be a difference in E. -/
theorem translate_injective (g : AddGroupLaws G) (x s t : G)
    (h : x+s = x+t) : s=t := by
  have h' := congrArg (fun y => -x+y) h
  rw [<-g.assoc, <-g.assoc, g.neg_add, g.zero_add, g.zero_add] at h'
  exact h'

theorem opposite_translate_double (g : AddGroupLaws G) (x s t : G)
    (hs : -s = s) (ht : -t = t)
    (h : x+s = -(x+t)) : x+x = s+t := by
  have h0 : (x+s)+(x+t) = 0 := by rw [h, g.neg_add]
  have he : (x+x)+(s+t) = 0 := by
    calc
      (x+x)+(s+t) = x+(x+(s+t)) := g.assoc _ _ _
      _ = x+((x+s)+t) := by rw [g.assoc]
      _ = x+((s+x)+t) := by rw [g.comm x s]
      _ = x+(s+(x+t)) := by rw [g.assoc]
      _ = (x+s)+(x+t) := (g.assoc _ _ _).symm
      _ = 0 := h0
  have hneg : (s+t)+(s+t)=0 := by
    calc
      (s+t)+(s+t) = s+(t+(s+t)) := g.assoc _ _ _
      _ = s+((t+s)+t) := by rw [g.assoc]
      _ = s+((s+t)+t) := by rw [g.comm t s]
      _ = (s+s)+(t+t) := by simp only [g.assoc]
      _ = 0 := by
        have hs0 : s+s=0 := by simpa only [hs] using g.neg_add s
        have ht0 : t+t=0 := by simpa only [ht] using g.neg_add t
        rw [hs0,ht0,g.zero_add]
  calc
    x+x = (x+x)+0 := (g.add_zero _).symm
    _ = (x+x)+((s+t)+(s+t)) := by rw [hneg]
    _ = ((x+x)+(s+t))+(s+t) := (g.assoc _ _ _).symm
    _ = s+t := by rw [he,g.zero_add]

/-- A zero-sum packet centered at an involution has leaf sum equal
    to its center; here a denotes the sum of all the leaves. -/
theorem involution_center (g : AddGroupLaws G) (a c : G)
    (h : a + c = 0) (hc : -c = c) : a = c := by
  calc
    a = a + 0 := (g.add_zero _).symm
    _ = a + (c + -c) := by rw [g.add_neg]
    _ = (a + c) + -c := (g.assoc _ _ _).symm
    _ = c := by rw [h, g.zero_add, hc]

/-- Padding a centered packet with an inverse pair preserves its leaf sum. -/
theorem padding (g : AddGroupLaws G) (leafSum c x : G)
    (h : leafSum = c) : (leafSum + x) + -x = c := by
  rw [g.assoc, g.add_neg, g.add_zero, h]

/-- Arithmetic for the low-involution-count case. t=number of stars,
    e=number of self-inverse elements, n=group order, f=off-E pairs,
    p=padding pairs, u=pure-partition residual. -/
theorem ordinary_profile (n e t f p u : Nat)
    (hn : n = e + 2*f) (hp : n = 3*t + 2*p)
    (he : e + 2 <= 3*t) (hu : 3*t = e + 2 + 2*u) :
    p + 1 <= f /\ f = p + 1 + u /\
      n - 1 = 3*(t-1) + 2*(p+1) := by
  omega

/-- There are enough elements to run the exceptional three-pair switch. -/
theorem exceptional_profile (n e t : Nat)
    (he : e >= 8) (h : 3*t = e+4) (hn : n >= 2*e) :
    t >= 4 /\ n >= 3*t+2 /\ n-e >= 6 /\
    e-1 = 4+3*(t-3) /\ 5+3*(t-1) = e+6 := by omega

/-- In the high-involution case an even number of extra positions
    is available, and at least one base packet can have size >=5. -/
theorem high_profile (e t n : Nat) (he : e % 2 = 0)
    (ht : t % 2 = 0) (hle : 3*t <= e) (hne : Not (e = 3*t))
    (hn : e <= n) : e >= 3*t+2 /\ (e-3*t)%2=0 /\ e-3*t <= n-3*t := by omega

#print axioms centered_from_zero
#print axioms centered_packet_sum
#print axioms flip_involutive
#print axioms flip_injective
#print axioms flip_preserves_nonzero
#print axioms switch_triple_zero
#print axioms selected_center_transfer
#print axioms translate_injective
#print axioms opposite_translate_double
#print axioms involution_center
#print axioms padding
#print axioms ordinary_profile
#print axioms exceptional_profile
#print axioms high_profile

end CenteredPackets51
