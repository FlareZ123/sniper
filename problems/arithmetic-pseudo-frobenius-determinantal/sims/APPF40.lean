import Std.Tactic

namespace APPF40
abbrev Closed (H : Int → Prop) := ∀ x y, H x → H y → H (x+y)

-- The maximal-gap property is the only finiteness input.
def AP (H : Int → Prop) (h a t : Int) : Prop :=
  (∀ r : Int, 1 ≤ r → r ≤ t → ¬ H (h+r*a)) ∧
  (∀ z : Int, ¬ H z → ∃ r : Int, 1 ≤ r ∧ r ≤ t ∧ H (h+r*a-z))

theorem left_boundary (H : Int → Prop) (h a t s : Int)
    (cl : Closed H) (ap : AP H h a t) (ht : 1 ≤ t) (hs : H s) :
    ¬ H (s+a) ↔ H (h-s) := by
  constructor
  · intro hn
    obtain ⟨r, hr, hrt, hz⟩ := ap.2 (s+a) hn
    have hz2 := cl s (h+r*a-(s+a)) hs hz
    have eq1 : s+(h+r*a-(s+a)) = h+(r-1)*a := by
      rw [Int.sub_mul]; simp; omega
    rw [eq1] at hz2
    by_cases h1 : r=1
    · subst r
      have heq : h+1*a-(s+a)=h-s := by simp; omega
      rwa [heq] at hz
    · exact False.elim (ap.1 (r-1) (by omega) (by omega) hz2)
  · intro hh hn
    have hx := cl (h-s) (s+a) hh hn
    have heq : h-s+(s+a)=h+1*a := by simp; omega
    rw [heq] at hx
    exact ap.1 1 (by omega) ht hx

theorem right_boundary (H : Int → Prop) (h a t s : Int)
    (cl : Closed H) (ap : AP H h a t) (ht : 1 ≤ t) (hs : H s) :
    ¬ H (s-a) ↔ H (h+(t+1)*a-s) := by
  constructor
  · intro hn
    obtain ⟨r, hr, hrt, hz⟩ := ap.2 (s-a) hn
    have hz2 := cl s (h+r*a-(s-a)) hs hz
    have eq1 : s+(h+r*a-(s-a)) = h+(r+1)*a := by
      rw [Int.add_mul]; simp; omega
    rw [eq1] at hz2
    by_cases h1 : r=t
    · subst r
      have heq : h+t*a-(s-a)=h+(t+1)*a-s := by rw [Int.add_mul]; simp; omega
      rwa [heq] at hz
    · exact False.elim (ap.1 (r+1) (by omega) (by omega) hz2)
  · intro hh hn
    have hx := cl (h+(t+1)*a-s) (s-a) hh hn
    have heq : h+(t+1)*a-s+(s-a)=h+t*a := by
      rw [Int.add_mul]; simp; omega
    rw [heq] at hx
    exact ap.1 t ht (by omega) hx

-- A positive gap run following an element contains the next t shifts.
theorem long_gap (H : Int → Prop) (h a t s r : Int)
    (cl : Closed H) (ap : AP H h a t) (ht : 1 ≤ t)
    (hs : H s) (hg : ¬ H (s+a)) (hr : 1 ≤ r) (hrt : r ≤ t) :
    ¬ H (s+r*a) := by
  intro hsr
  have hh := (left_boundary H h a t s cl ap ht hs).1 hg
  have hx := cl (h-s) (s+r*a) hh hsr
  have heq : h-s+(s+r*a)=h+r*a := by omega
  rw [heq] at hx
  exact ap.1 r hr hrt hx

-- No hole in a segment of t+1 successive shifts with both ends in H.
theorem no_hole (H : Int → Prop) (h a t s : Int)
    (cl : Closed H) (ap : AP H h a t) (ht : 1 ≤ t)
    (q : Nat) (hq : (q:Int) ≤ t) (hs : H s) (he : H (s+(q:Int)*a)) :
    ∀ j : Nat, j ≤ q → H (s+(j:Int)*a) := by
  intro j hj
  induction j with
  | zero => simpa using hs
  | succ j ih =>
    have hp := ih (by omega)
    classical
    by_cases hn : H (s+((j+1:Nat):Int)*a)
    · exact hn
    exfalso
    have heq : s+(j:Int)*a+a = s+((j+1:Nat):Int)*a := by
      have hc : ((j+1:Nat):Int)=(j:Int)+1 := by omega
      rw [hc, Int.add_mul]; simp; omega
    have hn' : ¬ H (s+(j:Int)*a+a) := by rwa [heq]
    have hg := long_gap H h a t (s+(j:Int)*a) ((q:Int)-(j:Int)) cl ap ht hp hn' (by omega) (by omega)
    have heq' : s+(j:Int)*a+((q:Int)-(j:Int))*a = s+(q:Int)*a := by
      rw [Int.sub_mul]; omega
    rw [heq'] at hg
    exact hg he

-- Common-divisor complementary membership: the input to Alexander duality.
theorem complement_membership (H : Int → Prop) (h a t d b : Int)
    (cl : Closed H) (ap : AP H h a t) (ht : 1 ≤ t)
    (hd : H (h-d)) (hdp : H (h+(t+1)*a-d)) (hb : H b)
    (r : Nat) (hr : 1 ≤ r) (hrt : (r:Int) ≤ t) :
    H (h-d+b+(r:Int)*a) ↔ ¬ H (d-b) := by
  constructor
  · intro hy hx
    have hz := cl (d-b) (h-d+b+(r:Int)*a) hx hy
    have heq : d-b+(h-d+b+(r:Int)*a)=h+(r:Int)*a := by omega
    rw [heq] at hz
    exact ap.1 (r:Int) (by omega) hrt hz
  · intro hn
    have hs := cl (h-d) b hd hb
    have heq : h-(h-d+b)=d-b := by omega
    have hfirst : H (h-d+b+a) := by
      classical
      by_cases hneg : H (h-d+b+a)
      · exact hneg
      exfalso
      have hx := (left_boundary H h a t (h-d+b) cl ap ht hs).1 hneg
      rw [heq] at hx
      exact hn hx
    have hsp := cl (h+(t+1)*a-d) b hdp hb
    have hlast : H (h-d+b+t*a) := by
      have heqp : h+(t+1)*a-d+b=h-d+b+(t+1)*a := by omega
      have hp : H (h-d+b+(t+1)*a) := by rwa [heqp] at hsp
      classical
      by_cases hneg : H (h-d+b+t*a)
      · exact hneg
      exfalso
      have heq2 : h-d+b+(t+1)*a-a=h-d+b+t*a := by rw [Int.add_mul]; simp; omega
      have hneg2 : ¬ H (h-d+b+(t+1)*a-a) := by rwa [heq2]
      have hx := (right_boundary H h a t (h-d+b+(t+1)*a) cl ap ht hp).1 hneg2
      have heq3 : h+(t+1)*a-(h-d+b+(t+1)*a)=d-b := by omega
      rw [heq3] at hx
      exact hn hx
    let q := Int.toNat (t-1)
    have hq : (q:Int)=t-1 := Int.toNat_of_nonneg (by omega)
    have he : H (h-d+b+a+(q:Int)*a) := by
      have heq : h-d+b+a+(q:Int)*a=h-d+b+t*a := by rw [hq, Int.sub_mul]; simp; omega
      rwa [heq]
    have hm := no_hole H h a t (h-d+b+a) cl ap ht q (by omega) hfirst he (r-1) (by omega)
    have heq4 : h-d+b+a+((r-1:Nat):Int)*a=h-d+b+(r:Int)*a := by
      rw [Int.ofNat_sub (by omega : 1 ≤ r)]; rw [Int.sub_mul]; simp; omega
    rwa [heq4] at hm

-- Distinct common divisor degrees do not differ by a short progression step.
theorem separated (H : Int → Prop) (h a t d e k : Int)
    (cl : Closed H) (ap : AP H h a t) (hd : H (h-d)) (he : H e)
    (hk : 1 ≤ k) (hkt : k ≤ t) (heq : e=d+k*a) : False := by
  have hz := cl (h-d) e hd he
  have heq' : h-d+e=h+k*a := by omega
  rw [heq'] at hz
  exact ap.1 k hk hkt hz

#print axioms left_boundary
#print axioms right_boundary
#print axioms long_gap
#print axioms no_hole
#print axioms complement_membership
#print axioms separated
end APPF40
