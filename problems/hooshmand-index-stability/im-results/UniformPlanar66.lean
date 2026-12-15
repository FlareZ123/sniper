import Lean

namespace UniformPlanar66

def lo (q a : Int) : Int :=
  if a <= -q then 0 else if a < 0 then -q-a+(if a%2=1 then 1 else 0) else -q

def hi (q a : Int) : Int :=
  if a < 0 then q else q-a-(if a%2=0 then 1 else 0)

def cap (q x : Int) : Int :=
  if x < 0 then 2*q else if x <= q then 2*q-x-(if x%2=0 then 1 else 0)
  else 2*q-x+(if x%2=1 then 1 else 0)

def row (q a : Int) : Prop := -q-1 <= a ∧ a <= q-1

theorem row_contains_zero (q a : Int) (hq : 3 <= q) (odd : q%2=1)
    (ha : row q a) : lo q a <= 0 ∧ 0 <= hi q a := by
  unfold row at ha
  unfold lo hi
  constructor <;> repeat' first | split | omega

theorem cap_upper (q a x : Int) (hq : 3 <= q) (odd : q%2=1)
    (ha : row q a) (hb : row q (a+x)) : hi q (a+x) - lo q a <= cap q x := by
  unfold row at ha hb
  unfold lo hi cap
  repeat' first | split | omega

theorem cap_attained (q x : Int) (hq : 3 <= q) (odd : q%2=1)
    (hx : -2*q <= x ∧ x <= 2*q) :
    ∃ a : Int, row q a ∧ row q (a+x) ∧ hi q (a+x)-lo q a=cap q x := by
  by_cases hn : x < 0
  · by_cases h : -x <= q+1
    · refine ⟨0, ?_⟩
      unfold row lo hi cap
      repeat' first | constructor | split | omega
    · refine ⟨-x-q-1, ?_⟩
      unfold row lo hi cap
      repeat' first | constructor | split | omega
  · by_cases h : x < q
    · refine ⟨0, ?_⟩
      unfold row lo hi cap
      repeat' first | constructor | split | omega
    · refine ⟨-q-1, ?_⟩
      unfold row lo hi cap
      repeat' first | constructor | split | omega

def inA0 (q a b : Int) : Prop := row q a ∧ lo q a <= b ∧ b <= hi q a

theorem interval_difference (l1 u1 l2 u2 y : Int)
    (h1 : l1<=u1) (h2 : l2<=u2) (hy : l2-u1<=y ∧ y<=u2-l1) :
    ∃ b : Int, l1<=b ∧ b<=u1 ∧ l2<=b+y ∧ b+y<=u2 := by
  by_cases h : l1>=l2-y
  · exact ⟨l1, by omega⟩
  · exact ⟨l2-y, by omega⟩

def diffRow (q x y : Int) : Prop :=
  -2*q<=x ∧ x<=2*q ∧ -cap q (-x)<=y ∧ y<=cap q x

theorem integer_difference_exact (q x y : Int) (hq : 3<=q) (odd : q%2=1) :
    (∃ a b : Int, inA0 q a b ∧ inA0 q (a+x) (b+y)) ↔ diffRow q x y := by
  constructor
  · rintro ⟨a,b,ha,hb⟩
    obtain ⟨hra,la,ua⟩ := ha
    obtain ⟨hrb,lb,ub⟩ := hb
    have hpos := cap_upper q a x hq odd hra hrb
    have hrev : row q (a+x + -x) := by unfold row at *; omega
    have hneg := cap_upper q (a+x) (-x) hq odd hrb hrev
    have heq : a+x + -x = a := by omega
    rw [heq] at hneg
    unfold row at hra hrb
    unfold diffRow
    omega
  · intro h
    obtain ⟨xl,xu,yl,yu⟩ := h
    by_cases hn : 0<=y
    · obtain ⟨a,ha,hb,hm⟩ := cap_attained q x hq odd ⟨xl,xu⟩
      obtain ⟨l1,u1⟩ := row_contains_zero q a hq odd ha
      obtain ⟨l2,u2⟩ := row_contains_zero q (a+x) hq odd hb
      obtain ⟨b,hb1,hb2,hb3,hb4⟩ := interval_difference (lo q a) (hi q a)
        (lo q (a+x)) (hi q (a+x)) y (by omega) (by omega) (by omega)
      exact ⟨a,b,⟨ha,hb1,hb2⟩,⟨hb,hb3,hb4⟩⟩
    · obtain ⟨a,ha,hb,hm⟩ := cap_attained q (-x) hq odd (by omega)
      obtain ⟨l1,u1⟩ := row_contains_zero q a hq odd ha
      obtain ⟨l2,u2⟩ := row_contains_zero q (a+ -x) hq odd hb
      obtain ⟨b,hb1,hb2,hb3,hb4⟩ := interval_difference (lo q a) (hi q a)
        (lo q (a+ -x)) (hi q (a+ -x)) (-y) (by omega) (by omega) (by omega)
      refine ⟨a+ -x,b+ -y,⟨hb,hb3,hb4⟩,?_⟩
      have heq1 : a+ -x+x=a := by omega
      have heq2 : b+ -y+y=b := by omega
      rw [heq1,heq2]
      exact ⟨ha,hb1,hb2⟩

def posForbidden (q d e : Int) : Prop :=
  (d=q-1 ∧ e=q+1) ∨ (d=q ∧ e=q+1) ∨ (d=q+1 ∧ e=q) ∨ (d=q+1 ∧ e=q+1)

theorem added_diagonal_avoids_plus (q z d e : Int) (hq : 3<=q) (odd : q%2=1)
    (hz : q+3<=z ∧ z<=2*q) (even : z%2=0) (hf : posForbidden q d e) :
    ¬inA0 q (z+d-(3*q+2)) (e-z) := by
  unfold posForbidden at hf
  unfold inA0 row lo hi
  rcases hf with h|h|h|h <;> repeat' first | split | omega

theorem added_diagonal_avoids_minus (q z d e : Int) (hq : 3<=q) (odd : q%2=1)
    (hz : q+3<=z ∧ z<=2*q) (even : z%2=0) (hf : posForbidden q d e) :
    ¬inA0 q (z-d) (3*q+2-z-e) := by
  unfold posForbidden at hf
  unfold inA0 row lo hi
  rcases hf with h|h|h|h <;> repeat' first | split | omega

def modCovered (q x y : Int) : Prop :=
  let p:=3*q+2
  diffRow q x y ∨ diffRow q x (y-p) ∨ diffRow q (x-p) y ∨ diffRow q (x-p) (y-p)

def missing (q x y : Int) : Prop :=
  posForbidden q x y ∨ posForbidden q (3*q+2-x) (3*q+2-y)

theorem cap_neg (q x : Int) (h : x<0) : cap q x=2*q := by simp [cap,h]

theorem cap_small (q x : Int) (h0 : 0<=x) (hq : x<=q) :
    cap q x=2*q-x-(if x%2=0 then 1 else 0) := by
  simp [cap,show ¬x<0 by omega,hq]

theorem cap_large (q x : Int) (h0 : 0<=x) (hq : q<x) :
    cap q x=2*q-x+(if x%2=1 then 1 else 0) := by
  simp [cap,show ¬x<0 by omega,show ¬x<=q by omega]

theorem cap_nonnegative (q x : Int) (hq : 3<=q) (hx : -2*q<=x ∧ x<=2*q) :
    0<=cap q x := by unfold cap; repeat' first | split | omega

theorem diffRow_neg (q x y : Int) : diffRow q x y ↔ diffRow q (-x) (-y) := by
  unfold diffRow
  rw [Int.neg_neg]
  omega

theorem covered_reflect (q x y : Int) :
    modCovered q x y ↔ modCovered q (3*q+2-x) (3*q+2-y) := by
  unfold modCovered
  dsimp only
  have h1 : 3*q+2-x = -(x-(3*q+2)) := by omega
  have h2 : 3*q+2-y = -(y-(3*q+2)) := by omega
  have h3 : 3*q+2-x-(3*q+2) = -x := by omega
  have h4 : 3*q+2-y-(3*q+2) = -y := by omega
  rw [h3,h4,h1,h2]
  rw [←diffRow_neg q x y, ←diffRow_neg q x (y-(3*q+2)),
      ←diffRow_neg q (x-(3*q+2)) y, ←diffRow_neg q (x-(3*q+2)) (y-(3*q+2))]
  simp only [or_comm, or_left_comm, or_assoc]

theorem positive_missing_not_covered (q x y : Int) (hq : 3<=q) (odd : q%2=1)
    (hf : posForbidden q x y) : ¬modCovered q x y := by
  unfold posForbidden at hf
  have hx : 0<x ∧ x<=q+1 := by omega
  have hneg : cap q (-x)=2*q := cap_neg q _ (by omega)
  unfold modCovered diffRow
  dsimp only
  rw [hneg]
  by_cases hs : x<=q
  · rw [cap_small q x (by omega) hs]
    split <;> omega
  · rw [cap_large q x (by omega) (by omega)]
    split <;> omega

theorem coverage_low (q x y : Int) (hq : 3<=q) (odd : q%2=1)
    (hx : 0<=x ∧ x<=2*q) (hy : 0<=y ∧ y<3*q+2)
    (hn : ¬posForbidden q x y) : modCovered q x y := by
  unfold posForbidden at hn
  unfold modCovered
  dsimp only
  by_cases h0 : x=0
  · subst x
    have hc : cap q 0=2*q-1 := by unfold cap; repeat' first | split | omega
    by_cases h : y<=2*q-1
    · left; unfold diffRow; simp only [Int.neg_zero,hc]; omega
    · right; left; unfold diffRow; simp only [Int.neg_zero,hc]; omega
  · have hneg : cap q (-x)=2*q := cap_neg q _ (by omega)
    by_cases hmid : x<=q+1
    · have hcap : cap q x = if x<=q-2 then 2*q-x-(if x%2=0 then 1 else 0)
        else if x=q+1 then q-1 else q := by
        by_cases hs : x<=q
        · rw [cap_small q x (by omega) hs]; repeat' first | split | omega
        · rw [cap_large q x (by omega) (by omega)]; repeat' first | split | omega
      by_cases h : y>=q+2
      · right; left; unfold diffRow; rw [hneg,hcap]; repeat' first | split | omega
      · left; unfold diffRow; rw [hneg,hcap]; repeat' first | split | omega
    · by_cases h : y>=q+2
      · right; left; unfold diffRow; rw [hneg]
        have hc := cap_nonnegative q x hq (by omega)
        omega
      · right; right; left; unfold diffRow
        rw [cap_neg q (x-(3*q+2)) (by omega)]
        have hc := cap_nonnegative q (-(x-(3*q+2))) hq (by omega)
        omega

theorem residue_coverage (q x y : Int) (hq : 3<=q) (odd : q%2=1)
    (hx : 0<=x ∧ x<3*q+2) (hy : 0<=y ∧ y<3*q+2) :
    modCovered q x y ↔ ¬missing q x y := by
  constructor
  · intro hc hm
    rcases hm with hm|hm
    · exact positive_missing_not_covered q x y hq odd hm hc
    · exact positive_missing_not_covered q _ _ hq odd hm ((covered_reflect q x y).mp hc)
  · intro hn
    unfold missing at hn
    by_cases hlow : x<=2*q
    · exact coverage_low q x y hq odd (by omega) hy ((fun h => hn (Or.inl h)))
    · by_cases hy0 : y=0
      · subst y
        unfold modCovered; dsimp only
        right; right; left
        unfold diffRow
        rw [cap_neg q (x-(3*q+2)) (by omega)]
        have hc := cap_nonnegative q (-(x-(3*q+2))) hq (by omega)
        omega
      · apply (covered_reflect q x y).mpr
        exact coverage_low q _ _ hq odd (by omega) (by omega) ((fun h => hn (Or.inr h)))

#print axioms residue_coverage
#print axioms integer_difference_exact
#print axioms added_diagonal_avoids_plus
#print axioms added_diagonal_avoids_minus
#print axioms row_contains_zero
#print axioms cap_upper
#print axioms cap_attained
end UniformPlanar66
