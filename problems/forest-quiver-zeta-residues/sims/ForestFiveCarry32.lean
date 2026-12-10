import Std

namespace ForestFiveCarry32

-- The target carry 3 occupies the same residue at s and s+d, not s+2d.
theorem target_top (s B d ell n : Nat) (hs : s=B+d+ell)
    (hn : n+2*d=s) : n+d=B+ell := by omega

-- Boundary J correction does not wrap with the five-cut arm.
theorem boundary_prefix (d a b c s g v : Nat) (ha : a+b=s+d)
    (hv : b+v<s) (hg : c+a+g=2*d) : g+v<d := by omega

-- Three or more hidden top exponents must fit beyond the target and below B-D4.
theorem hidden_slack (B d ell D4 lo hi h : Nat)
    (hlo : lo+d>=B+ell+1) (hhi : hi+D4<=B)
    (hh : h+lo<=hi+1) (hh3 : h>=3) : D4+ell+3<=d := by omega

-- In the short reverse-gap range, the C2 digit lies exactly at the
-- reflected early correction index.  Avoid subtraction in the identity.
theorem reflected_early (B d ell s T gstar n g eta : Nat)
    (hs : s=B+d+ell) (ht : T+ell=gstar)
    (hn : n+eta=B) (he : n+3*d+gstar=s+2*d+g) : g+eta=T := by omega

-- The two largest distinct differences of five ordered points: only the
-- two outer-minus-next-endpoint pairs can reach the second-largest value.
theorem second_largest (v0 v1 v2 v3 v4 : Int)
    (h01 : v0<v1) (h12 : v1<v2) (h23 : v2<v3) (h34 : v3<v4) :
    let D := max (v3-v0) (v4-v1)
    v4-v0>D ∧ v1-v0<D ∧ v2-v0<D ∧ v2-v1<D ∧
    v3-v1<D ∧ v3-v2<D ∧ v4-v2<D ∧ v4-v3<D := by
  dsimp
  omega

-- Three popular positive differences would consume nine distinct pairs,
-- excluding the two largest differences. There are only ten pairs.
theorem no_three_popular (p q r a b : Nat)
    (hp : p>=3) (hq : q>=3) (hr : r>=3) (ha : a>=1) (hb : b>=1)
    (h : p+q+r+a+b<=10) : False := by omega

-- The last small opposite arm has four short gaps, five long gaps,
-- exactly three hidden residues and no visible carry 4.
theorem nine_cut_counts (L w shortlong hidden visible4 : Nat)
    (hL : L<=9) (hw : w>=4) (hA : shortlong>=5) (hs : L=w+shortlong)
    (hh : hidden>=3) (hc : hidden+visible4<=3) :
    L=9 ∧ w=4 ∧ shortlong=5 ∧ hidden=3 ∧ visible4=0 := by omega

-- 8 times the common step cannot belong to the seven positive residues
-- (including when it wraps exactly once around d).
theorem eighth_not_active (d delta : Nat) (hd : 7*delta<d) (hp : 0<delta) :
    ¬ (∃ j : Nat, 1<=j ∧ j<=7 ∧ (8*delta)%d=j*delta) := by
  rintro ⟨j,hj,hj7,he⟩
  have hle : j*delta<=7*delta := Nat.mul_le_mul_right delta hj7
  have hge : delta<=j*delta := by
    have h := Nat.mul_le_mul_right delta hj
    simpa using h
  by_cases h : 8*delta<d
  · rw [Nat.mod_eq_of_lt h] at he
    omega
  · have hlt : 8*delta<d+d := by omega
    have hsub : 8*delta-d<d := by omega
    have hm : (8*delta)%d=8*delta-d := by
      rw [Nat.mod_eq_sub_mod (show 8*delta>=d by omega), Nat.mod_eq_of_lt hsub]
    rw [hm] at he
    have hsum := Nat.sub_add_cancel (show d<=8*delta by omega)
    omega

-- Within an interval shorter than d, congruent integers are equal.
theorem short_interval_unique (a b n d v : Nat)
    (hd : v<d) (ha : a<=n ∧ n<=a+v) (hb : b<=n ∧ n<=b+v)
    (hmod : a%d=b%d) : a=b := by
  have h1 := Nat.mod_add_div a d
  have h2 := Nat.mod_add_div b d
  rw [hmod] at h1
  by_cases h : a/d=b/d
  · rw [h] at h1; omega
  · rcases (show a/d+1<=b/d ∨ b/d+1<=a/d by omega) with hab | hba
    · have hmul := Nat.mul_le_mul_left d hab
      rw [Nat.mul_add, Nat.mul_one] at hmul
      omega
    · have hmul := Nat.mul_le_mul_left d hba
      rw [Nat.mul_add, Nat.mul_one] at hmul
      omega

#print axioms target_top
#print axioms boundary_prefix
#print axioms hidden_slack
#print axioms reflected_early
#print axioms second_largest
#print axioms no_three_popular
#print axioms nine_cut_counts
#print axioms eighth_not_active
#print axioms short_interval_unique
end ForestFiveCarry32
