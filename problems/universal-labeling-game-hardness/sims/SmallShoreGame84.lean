import ManyHub84

namespace SmallShoreGame84
open ManyHub84

/-- At scale n≥40m, width floor(n/14) covers the positive preload range
with at most 15m bins. For small m use a 17-fold width estimate;
for m≥6 use 15-fold. The result is expressed as a covering budget,
not via division by a variable. -/
theorem width_budget (n m j : Nat) (hm : 2 ≤ m) (hn : 40*m ≤ n)
    (hj : j < m) : 0 < n/14 ∧ j*n ≤ (15*m)*(n/14) := by
  have hw : 0 < n/14 := by omega
  refine ⟨hw,?_⟩
  by_cases hs : m < 6
  · have h17 : n ≤ 17*(n/14) := by omega
    have hj17 : 17*j ≤ 15*m := by omega
    calc
      j*n ≤ j*(17*(n/14)) := Nat.mul_le_mul_left j h17
      _ = (17*j)*(n/14) := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
      _ ≤ (15*m)*(n/14) := Nat.mul_le_mul_right _ hj17
  · have h15 : n ≤ 15*(n/14) := by omega
    calc
      j*n ≤ j*(15*(n/14)) := Nat.mul_le_mul_left j h15
      _ = (15*j)*(n/14) := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
      _ ≤ (15*m)*(n/14) := Nat.mul_le_mul_right _ (by omega)

/-- At most one unpaired column per bin leaves at least 3m pairs. -/
theorem enough_pairs (p m bins pairs leftover : Nat)
    (hp : 21*m ≤ p) (hb : bins ≤ 15*m) (hl : leftover ≤ bins)
    (hc : p = 2*pairs+leftover) : 3*m ≤ pairs := by omega

/-- The enlarged bin width still leaves enough common outward targets. -/
theorem pair_budget_14 (m n a i j q d w : Nat)
    (hm : 2 ≤ m) (hn : 40*m ≤ n) (ha : a < 3*m) (hi : i ≤ 2*m)
    (hj : j < m) (hq : q ≤ a+i) (hd : d ≤ 3*m) (hw : w ≤ n/14) :
    j+2+2*q+2*d < n/2+2-w := by omega

/-- A positive B, a list of all prior low hub sums, and a cover of old
relevant sums suffice to choose a zero-preload tag strictly above n/3. -/
theorem high_zero_tag (n B : Nat) (L P Q : List Nat)
    (hB : 0 < B) (hc : Cover B P Q)
    (hcount : L.length+Q.length+1 < n-n/3) :
    ∃ b, n/3 < b ∧ Legal n B 0 b L P := by
  let F := L ++ targetForbidden B 0 Q []
  have hF : F.length < n-n/3 := by
    simpa [F,targetForbidden,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hcount
  rcases choose_interval (n/3+1) (n-n/3) F hF with ⟨b,hlo,hhi,hb⟩
  have ha : b ∉ L := by intro h; exact hb (by simp [F,h])
  have hf : b ∉ targetForbidden B 0 Q [] := by intro h; exact hb (by simp [F,h])
  have h := (target_legal n B 0 b L P Q [] hc (by omega) (by omega) ha hf).1
  exact ⟨b,by omega,h⟩

/-- An outward zero edge does not invalidate the same tag on the next
zero edge if B stays positive. -/
theorem repeat_zero_tag (n B b : Nat) (L P : List Nat)
    (hB : 0 < B) (h : Legal n B 0 b L P) : Legal n B 0 b L (b::P) := by
  rcases h with ⟨h0,hn,hL,hout,hin,hP⟩
  exact ⟨h0,hn,hL,hout,hin,by simpa using And.intro (show B+b ≠ b by omega) hP⟩

/-- Three inward zero replies at high tags force B above n. -/
theorem three_high (n B a b c : Nat)
    (ha : n/3 < a) (hb : n/3 < b) (hc : n/3 < c) : n < B+a+b+c := by omega

/-- At most 3 zero neighbours per earlier low-sum hub, plus 21m
initial positive columns and 3 exceptional zero-tag episodes, fit
strictly below the upper two thirds of the palette. -/
theorem zero_budget (n m j p dangerous q0 extra : Nat)
    (hm : 2 ≤ m) (hn : 40*m ≤ n) (hj : j < m)
    (hp : p < 21*m) (hd : dangerous ≤ 3*j)
    (hq : q0 ≤ p+dangerous) (he : extra ≤ 3) :
    j+q0+extra+1 < n-n/3 := by omega

/-- Paired positive stage uses at most 5m cover entries. -/
theorem large_zero_budget (n m j q0 extra : Nat)
    (hm : 2 ≤ m) (hn : 40*m ≤ n) (hj : j < m)
    (hq : q0 ≤ 5*m+3*j) (he : extra ≤ 3) :
    j+q0+extra+1 < n-n/3 := by omega

/-- After a first inward positive edge, the small positive tail
remains legal even after all zeros have been processed. -/
theorem small_tail_budget (n m j p done remaining q : Nat)
    (hn : 40*m ≤ n) (hj : j < m) (hp : p < 21*m)
    (hpart : done+remaining = p) (hq : q ≤ done+3) :
    q+remaining+j+1 ≤ n := by omega

#print axioms width_budget
#print axioms enough_pairs
#print axioms pair_budget_14
#print axioms high_zero_tag
#print axioms repeat_zero_tag
#print axioms three_high
#print axioms zero_budget
#print axioms large_zero_budget
#print axioms small_tail_budget

end SmallShoreGame84
