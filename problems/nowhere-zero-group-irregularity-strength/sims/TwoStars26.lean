import Std
set_option warningAsError true
open Lean.Grind
namespace TwoStars26
variable {A : Type} [IntModule A]

-- A star's total weight is twice its center, independently of the leaf count.
theorem star_total (c l : A) (h : l = c) : c+l = c+c := by rw [h]

-- If the entire odd-order group is used by two stars, one center is zero;
-- injective doubling forces the other center to be zero as well.
theorem two_centers_zero (c d : A) (hd : ∀ x : A, x+x=0 → x=0)
    (hc : c=0) (ht : (c+c)+(d+d)=0) : d=0 := by
  apply hd
  grind

-- At a unique involution in order divisible by four, c has double t.
theorem odd_core (c t : A) (h : c+c=t) : t + (-c) = c := by grind

theorem even_core (c t x y : A) (hc : c+c=t) (hxy : x+y=t) :
    (-c)+x+y=c := by grind

-- A multiple-involution even core, with two disjoint noninvolution pairs.
theorem multi_even_core (c b x : A) (_hc : c+c=0) (hb : b+b=0) :
    (b+c)+x+(b-x)=c := by grind

theorem multi_even_total (c b x : A) (hc : c+c=0) (hb : b+b=0) :
    c+((b+c)+x+(b-x))=0 := by grind

theorem involution_translate_noninv (b x : A) (hb : b+b=0) (hx : x+x≠0) :
    (b-x)+(b-x)≠0 := by
  intro h
  apply hx
  have he : x+x = (b+b)-((b-x)+(b-x)) := by grind
  rw [hb,h] at he
  exact he.trans (by grind)

theorem involution_pair_distinct (b x : A) (hb : b≠x+x) : b-x≠x := by grind

theorem involution_pair_not_opposite (b x : A) (hb : b≠0) : b-x≠ -x := by grind

-- The one-omission construction when the group has a unique involution.
theorem omission_core (c t o : A) (h : o=t-(c+c)) :
    t + (-c) + (-o) = c := by grind

theorem omission_nonzero (c t : A) (h : c+c≠t) : t-(c+c)≠0 := by grind

theorem omission_not_involution (c t : A) (h : c+c≠0) : t-(c+c)≠t := by grind

theorem omission_not_center (c t : A) (h : c+c+c≠t) : t-(c+c)≠c := by grind

theorem omission_not_neg_center (c t : A) (h : c≠t) : t-(c+c)≠ -c := by grind

-- Opposite star packets in the cyclic and rank-two constructions.
theorem cyclic_even_packet (a : A) :
    (a+a)+(a+a+a)+(-(a+a+a+a))=a := by grind

theorem rank_two_even_packet (a b : A) : (a+a)+b+(-(a+b))=a := by grind

theorem opposite_packet (c x y z : A) (h : x+y+z=c) :
    (-x)+(-y)+(-z)= -c := by grind

-- Exponent three: if zero is a center and one element is omitted,
-- the other center equals the omitted weight, a collision.
theorem exponent_three_omission (c o : A) (hc : c+c+c=0) (ho : c+c= -o) : c=o := by
  have he : c = (c+c+c)-(c+c) := by grind
  rw [hc,ho] at he
  exact he.trans (by grind)

-- Pure 2-group subset cores: the displayed triples/five-sets sum to zero.
theorem two_group_triple (a b : A) (ha : a+a=0) (hb : b+b=0) :
    a+b+(a+b)=0 := by grind

theorem two_group_quad (a b x : A) (ha : a+a=0) (hb : b+b=0) (hx : x+x=0) :
    x+(x+a)+(x+b)+(x+a+b)=0 := by grind

theorem two_group_five (a b c d : A) (ha : a+a=0) (hb : b+b=0)
    (hc : c+c=0) (hd : d+d=0) : a+b+c+d+(a+b+c+d)=0 := by grind

-- A25's four-edge switch: only the three even-index weights change.
theorem path_switch (w1 w2 w3 ws : A) :
    ws+(w2-ws)=w2 ∧
    (w2-ws)+(w3-w1+ws-w2)=w3-w1 ∧
    (w3-w1+ws-w2)+w2=(w3-w1)+ws := by grind

#print axioms star_total
#print axioms two_centers_zero
#print axioms odd_core
#print axioms even_core
#print axioms multi_even_core
#print axioms multi_even_total
#print axioms involution_translate_noninv
#print axioms involution_pair_distinct
#print axioms involution_pair_not_opposite
#print axioms omission_core
#print axioms omission_nonzero
#print axioms omission_not_involution
#print axioms omission_not_center
#print axioms omission_not_neg_center
#print axioms cyclic_even_packet
#print axioms rank_two_even_packet
#print axioms opposite_packet
#print axioms exponent_three_omission
#print axioms two_group_triple
#print axioms two_group_quad
#print axioms two_group_five
#print axioms path_switch
end TwoStars26
