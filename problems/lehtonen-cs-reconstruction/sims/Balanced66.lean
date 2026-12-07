import Std
open Nat

namespace Balanced66

-- Greedy allocation: if every remaining bin is too small, its total is too small.
theorem sum_le_of_each_le (cs : List Nat) (m : Nat)
    (h : ∀ x ∈ cs, x ≤ m) : cs.sum ≤ cs.length * m := by
  induction cs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ m := h a (by simp)
    have hx : ∀ x ∈ xs, x ≤ m := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih hx
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

theorem greedy_bin (cs : List Nat) (w U : Nat)
    (hcs : cs.length ≥ 1) (hw : 1 ≤ w) (hU : w ≤ U)
    (hs : cs.sum ≥ w + (cs.length - 1) * (U - 1)) :
    ∃ x ∈ cs, w ≤ x := by
  by_cases hn : ∃ x ∈ cs, w ≤ x
  · exact hn
  · exfalso
    have hh : ∀ x ∈ cs, x ≤ w - 1 := by
      intro x hx
      have hlt : ¬ w ≤ x := by
        intro hg
        exact hn ⟨x, hx, hg⟩
      omega
    have hb := sum_le_of_each_le cs (w-1) hh
    have hm := Nat.mul_le_mul_left (cs.length-1) (show w-1 ≤ U-1 by omega)
    have he : cs.length * (w-1) = (cs.length-1)*(w-1)+(w-1) := by
      have hlen : cs.length = (cs.length-1)+1 := by omega
      calc
        cs.length * (w-1) = ((cs.length-1)+1)*(w-1) := congrArg (fun q => q*(w-1)) hlen
        _ = (cs.length-1)*(w-1)+(w-1) := by rw [Nat.add_mul, Nat.one_mul]
    omega

-- A common neutral mass can be allocated after setting aside the active groups.
theorem residual_slack (n W C k U : Nat)
    (hc : C ≤ W) (hn : W + (k-1)*(U-1) ≤ n) :
    (W-C)+(k-1)*(U-1) ≤ n-C := by omega

-- Effective group bound implies enough total mass for a largest reservoir.
theorem total_group_budget (n W U k : Nat)
    (hk : k ≥ 1) (hU : U ≥ 1) (hW : U ≤ W)
    (hn : W+(k-1)*(U-1) ≤ n) :
    k*(U-1)+1 ≤ n := by
  have he : k*(U-1) = (k-1)*(U-1)+(U-1) := by
    have hlen : k=(k-1)+1 := by omega
    calc
      k*(U-1) = ((k-1)+1)*(U-1) := congrArg (fun q=>q*(U-1)) hlen
      _ = (k-1)*(U-1)+(U-1) := by rw [Nat.add_mul, Nat.one_mul]
  omega

-- Residue representatives can be lifted by fewer than d extra copies per active label.
theorem residue_lift_budget (k d U W n : Nat)
    (hk : k ≥ 2) (hd : d ≥ 1) (hU : 2*d+2 ≤ U)
    (hW : U ≤ W) (hn : W+(k-1)*(U-1) ≤ n) :
    U + k*d - 2 ≤ n := by
  have h1 : d ≤ U-1 := by omega
  have h2 : 2*d ≤ U-1 := by omega
  have hm := Nat.mul_le_mul_left (k-2) h1
  have he : k*d = (k-2)*d+2*d := by
    have hlen : k=(k-2)+2 := by omega
    calc
      k*d = ((k-2)+2)*d := congrArg (fun q=>q*d) hlen
      _ = (k-2)*d+2*d := by rw [Nat.add_mul]
  have he2 : (k-1)*(U-1) = (k-2)*(U-1)+(U-1) := by
    have hlen : k-1=(k-2)+1 := by omega
    calc
      (k-1)*(U-1) = ((k-2)+1)*(U-1) := congrArg (fun q=>q*(U-1)) hlen
      _ = (k-2)*(U-1)+(U-1) := by rw [Nat.add_mul, Nat.one_mul]
  omega

-- Unit-mismatch saturation: all other labels can end at counts at most d+1.
theorem promotion_budget (n U h d k : Nat)
    (hk : k ≥ 1) (hh : h ≤ U-1) (hd : d+1 ≤ h)
    (hn : k*(U-1) ≤ n) :
    h+(k-1)*(d+1) ≤ n := by
  have hm := Nat.mul_le_mul_left (k-1) (show d+1 ≤ U-1 by omega)
  have he : k*(U-1) = (k-1)*(U-1)+(U-1) := by
    have hlen : k=(k-1)+1 := by omega
    calc
      k*(U-1) = ((k-1)+1)*(U-1) := congrArg (fun q=>q*(U-1)) hlen
      _ = (k-1)*(U-1)+(U-1) := by rw [Nat.add_mul, Nat.one_mul]
  omega

theorem two_reservoir_step (a c h d : Nat)
    (hd : d < h) (hs : a+c ≥ 2*h-d-1) :
    a ≥ h ∨ c ≥ h-d := by omega

theorem endpoint_budget (n U h d k : Nat)
    (hk : k ≥ 2) (hh : h ≤ U-1) (hd : d+1 ≤ h)
    (hn : k*(U-1) ≤ n) :
    (k-2)*(d+1)+(2*h-d-1) ≤ n := by
  have hm := Nat.mul_le_mul_left (k-2) (show d+1 ≤ U-1 by omega)
  have he : k*(U-1) = (k-2)*(U-1)+2*(U-1) := by
    have hlen : k=(k-2)+2 := by omega
    calc
      k*(U-1) = ((k-2)+2)*(U-1) := congrArg (fun q=>q*(U-1)) hlen
      _ = (k-2)*(U-1)+2*(U-1) := by rw [Nat.add_mul]
  omega

-- Removing l singleton copies does not compromise greedy balanced allocation.
theorem singleton_slack (n S k l U : Nat)
    (hk : k ≥ l+1) (hu : U ≥ 2)
    (hn : S+(k-1)*(U-1) ≤ n) :
    S+(k-l-1)*(U-1) ≤ n-l := by
  have he : (k-1)*(U-1) = (k-l-1)*(U-1)+l*(U-1) := by
    have hlen : k-1=(k-l-1)+l := by omega
    calc
      (k-1)*(U-1) = ((k-l-1)+l)*(U-1) := congrArg (fun q=>q*(U-1)) hlen
      _ = (k-l-1)*(U-1)+l*(U-1) := by rw [Nat.add_mul]
  have hl := Nat.mul_le_mul_left l (show 1 ≤ U-1 by omega)
  rw [Nat.mul_one] at hl
  omega

-- With all-good group size at least B+1, the two deleted positions fit.
theorem deletion_visibility (n S k B U : Nat)
    (hk : k ≥ 2) (hB : B ≥ 2) (hu : U ≥ B+1)
    (hn : S+1+(k-1)*(U-1) ≤ n) :
    S+(k-1)*(B-1)+2 ≤ n := by
  have hq : (k-1)*(U-1) ≥ (k-1)*B :=
    Nat.mul_le_mul_left (k-1) (by omega)
  have he : (k-1)*B = (k-1)*(B-1)+(k-1) := by
    have hlen : B=(B-1)+1 := by omega
    calc
      (k-1)*B = (k-1)*((B-1)+1) := congrArg (fun q=>(k-1)*q) hlen
      _ = (k-1)*(B-1)+(k-1) := by rw [Nat.mul_add, Nat.mul_one]
  omega

-- Pairwise compatibility can be tested on a free domain large enough for reassembly.
theorem reassembly_coverage (n S k U : Nat)
    (_hk : k ≥ 2) (hu : U ≥ 3)
    (hn : S+1+(k-1)*(U-1) ≤ n) :
    S+2*(k-1) ≤ n := by
  have hq := Nat.mul_le_mul_left (k-1) (show 2 ≤ U-1 by omega)
  rw [Nat.mul_comm (k-1) 2] at hq
  omega

end Balanced66

#print axioms Balanced66.sum_le_of_each_le
#print axioms Balanced66.greedy_bin
#print axioms Balanced66.residual_slack
#print axioms Balanced66.total_group_budget
#print axioms Balanced66.residue_lift_budget
#print axioms Balanced66.promotion_budget
#print axioms Balanced66.two_reservoir_step
#print axioms Balanced66.endpoint_budget
#print axioms Balanced66.singleton_slack
#print axioms Balanced66.deletion_visibility
#print axioms Balanced66.reassembly_coverage
