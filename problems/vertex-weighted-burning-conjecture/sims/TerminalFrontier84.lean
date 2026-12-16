import Std

namespace TerminalFrontier84

-- Only the cuts, not the numerical magnitudes of the delays, matter.
def CutPair (c : Nat → Int) (n : Nat) (l u : Int) : Prop :=
  ∃ i j : Nat, i < j ∧ j ≤ n ∧ l ≤ c i ∧ c j ≤ u

theorem weak_mono (c : Nat → Int)
    (hc : ∀ i j, i < j → c i < c j) (i j : Nat) (hij : i ≤ j) : c i ≤ c j := by
  rcases Nat.lt_or_eq_of_le hij with h | h
  · exact Int.le_of_lt (hc i j h)
  · subst j; omega

theorem first_nat (P : Nat → Prop) (q : Nat) (hq : P q) :
    ∃ h ≤ q, P h ∧ ∀ i < h, ¬ P i := by
  classical
  induction q using Nat.strongRecOn with
  | ind q ih =>
    by_cases H : ∃ i < q, P i
    · obtain ⟨i, hi, hPi⟩ := H
      obtain ⟨h, hle, hP, hmin⟩ := ih i hi hPi
      exact ⟨h, by omega, hP, hmin⟩
    · exact ⟨q, Nat.le_refl q, hq, fun i hi hPi => H ⟨i, hi, hPi⟩⟩

-- A bridge is impossible precisely when a single pivot separates the two
-- bounding cuts.  The integer r+1 inequalities are all forward constraints.
theorem no_bridge_iff (c : Nat → Int) (n p q : Nat) (r : Int)
    (hc : ∀ i j, i < j → c i < c j) (hpq : p < q) (hqn : q < n)
    (hr : 0 ≤ r) :
    (¬ CutPair c n (c q - r) (c (p+1) + r)) ↔
    ∃ h : Nat, p < h ∧ h ≤ q ∧ c q - c (h-1) ≥ r+1 ∧
      c (h+1) - c (p+1) ≥ r+1 := by
  constructor
  · intro hn
    obtain ⟨h, hhq, hlow, hmin⟩ :=
      first_nat (fun i => c q - r ≤ c i) q (by omega)
    have hph : p < h := by
      by_cases H : p < h
      · exact H
      · have hm := weak_mono c hc (h+1) (p+1) (by omega)
        exact False.elim (hn ⟨h, h+1, by omega, by omega, hlow, by omega⟩)
    have hl := hmin (h-1) (by omega)
    have hu : ¬ c (h+1) ≤ c (p+1)+r := by
      intro H
      exact hn ⟨h, h+1, by omega, by omega, hlow, H⟩
    exact ⟨h, hph, hhq, by omega, by omega⟩
  · rintro ⟨h, hph, hhq, hl, hu⟩ ⟨i, j, hij, hjn, hli, hju⟩
    by_cases H : i < h
    · have hm := weak_mono c hc i (h-1) (by omega)
      omega
    · have hm := weak_mono c hc (h+1) j (by omega)
      omega

theorem forward_edges (p q h : Nat) (hp : p < h) (hq : h ≤ q) :
    h-1 < q ∧ p+1 < h+1 := by omega

-- When cuts are deleted, a retained adjacent pair of old cuts remains adjacent.
-- An inserted new terminal cut above the interval's upper bound cannot create
-- a pair in the interval.
theorem delete_cut_pair (c d : Nat → Int) (n m : Nat) (l u : Int)
    (hmap : ∀ i ≤ m, d i ≤ u → ∃ j ≤ n, d i = c j)
    (hc : ∀ i j, i < j → c i < c j)
    (hd : ∀ i j, i < j → d i < d j) :
    CutPair d m l u → CutPair c n l u := by
  rintro ⟨i, j, hij, hjm, hi, hj⟩
  have hlt := hd i j hij
  obtain ⟨a, ha, hea⟩ := hmap i (by omega) (by omega)
  obtain ⟨b, hb, heb⟩ := hmap j hjm hj
  have hab : a < b := by
    by_cases H : a < b
    · exact H
    · have hw := weak_mono c hc b a (by omega)
      omega
  exact ⟨a, b, hab, hb, by omega, by omega⟩

-- A failed endpoint bridge requires an arc with mass at least b+1.
-- With M <= b+2*t*L, fewer than 2*t preceding weights lie outside it.
theorem outside_bound (L b t M o : Int) (hL : 0 < L)
    (h1 : b+1+L*o ≤ M) (h2 : M ≤ b+L*(2*t)) : o < 2*t := by
  by_cases H : o < 2*t
  · exact H
  · have h := Int.mul_le_mul_of_nonneg_left (show 2*t ≤ o by omega) (by omega : 0 ≤ L)
    omega

-- Two disjoint failed arcs of combined length at most ell+1 leave at
-- least t-1 other preceding weights, contradicting the second bound.
theorem two_arc_bound (L b t M o : Int) (hL : 0 ≤ L)
    (ho : t-1 ≤ o) (h1 : 2*(b+1)+L*o ≤ M) :
    2*b+L*(t-1)+2 ≤ M := by
  have h := Int.mul_le_mul_of_nonneg_left ho hL
  omega

-- Endpoint-pivot arithmetic: either A0,At or B0,Bt are disjoint, short
-- arcs; if the last pivot is at the terminal vertex, use A0,At only.
theorem endpoint_pivots (ell t d e : Int)
    (hEll : 1 ≤ ell) (ht : 1 ≤ t) (hd1 : 1 ≤ d) (hd2 : d ≤ ell)
    (he1 : 1 ≤ e) (he2 : e ≤ ell) (hd : d ≤ t)
    (he : e < ell → ell-t+1 ≤ e) :
    (ell ≤ t+e-1 ∧ (ell+1-d)+(ell+1-e) ≤ ell+1) ∨
    (e < ell ∧ d+1 ≤ t+1 ∧ d+e ≤ ell+1) := by
  by_cases H : e = ell
  · left; omega
  · have hh := he (by omega)
    by_cases HS : d+e ≤ ell+1
    · right; omega
    · left; omega

-- Sum the lower bounds on the gaps outside one or two required arcs.
theorem one_arc_mass (c : Nat → Int) (N a z : Nat) (L b : Int)
    (hc0 : c 0 = 0)
    (gap : ∀ i j : Nat, i ≤ j → j ≤ N → L*((j:Int)-(i:Int)) ≤ c j-c i)
    (haz : a ≤ z) (hzN : z ≤ N) (hm : b+1 ≤ c z-c a) :
    b+1+L*((N:Int)-((z:Int)-(a:Int))) ≤ c N := by
  have h0 := gap 0 a (by omega) (by omega)
  have h1 := gap z N hzN (by omega)
  simp only [Int.ofNat_zero, Int.sub_zero, Int.mul_sub] at h0 h1 ⊢
  omega

theorem two_arc_mass (c : Nat → Int) (N a z a' z' : Nat) (L b : Int)
    (hc0 : c 0 = 0)
    (gap : ∀ i j : Nat, i ≤ j → j ≤ N → L*((j:Int)-(i:Int)) ≤ c j-c i)
    (ha : a ≤ z) (hd : z ≤ a') (ha' : a' ≤ z') (hz' : z' ≤ N)
    (hm : b+1 ≤ c z-c a) (hm' : b+1 ≤ c z'-c a') :
    2*(b+1)+L*((N:Int)-(((z:Int)-(a:Int))+((z':Int)-(a':Int)))) ≤ c N := by
  have h0 := gap 0 a (by omega) (by omega)
  have h1 := gap z a' hd (by omega)
  have h2 := gap z' N hz' (by omega)
  simp only [Int.ofNat_zero, Int.sub_zero, Int.mul_sub, Int.mul_add] at h0 h1 h2 ⊢
  omega

-- The endpoint-cover theorem for a single positive radius and t zero slots.
-- The preceding N=ell+t delays are at least L; the terminal delay is free.
theorem one_positive_endpoint (c : Nat → Int) (ell t : Nat) (b L : Int)
    (hL : 0 < L) (hb : 0 ≤ b) (ht : 0 < t) (hell : 0 < ell)
    (hc : ∀ i j, i < j → c i < c j) (hc0 : c 0 = 0)
    (gap : ∀ i j : Nat, i ≤ j → j ≤ ell+t → L*((j:Int)-(i:Int)) ≤ c j-c i)
    (hM1 : c (ell+t) ≤ b+L*(2*(t:Int)))
    (hM2 : c (ell+t) ≤ 2*b+L*((t:Int)-1)+1) :
    CutPair c (ell+t+1) (c ell-b) (c 1+b) ∨
    CutPair c (ell+t+1) (c (ell+t)-b) (c (t+1)+b) := by
  by_cases H0 : CutPair c (ell+t+1) (c ell-b) (c 1+b)
  · exact Or.inl H0
  · by_cases Ht : CutPair c (ell+t+1) (c (ell+t)-b) (c (t+1)+b)
    · exact Or.inr Ht
    · exfalso
      obtain ⟨d, hd0, hdell, hdA, hdB⟩ :=
        (no_bridge_iff c (ell+t+1) 0 ell b hc hell (by omega) hb).mp H0
      obtain ⟨e, het, heell, heA, heB⟩ :=
        (no_bridge_iff c (ell+t+1) t (ell+t) b hc (by omega) (by omega) hb).mp Ht
      have hmA := one_arc_mass c (ell+t) (d-1) ell L b hc0 gap
        (by omega) (by omega) hdA
      have hdout := outside_bound L b t (c (ell+t))
        ((ell+t:Nat)-((ell:Int)-((d-1:Nat):Int))) hL hmA hM1
      have hdt : d ≤ t := by omega
      have heBound : e < ell+t → (ell:Int)-(t:Int)+1 ≤ (e:Int)-(t:Int) := by
        intro H
        have hmB := one_arc_mass c (ell+t) (t+1) (e+1) L b hc0 gap
          (by omega) (by omega) heB
        have heout := outside_bound L b t (c (ell+t))
          ((ell+t:Nat)-(((e+1:Nat):Int)-((t+1:Nat):Int))) hL hmB hM1
        omega
      have cases := endpoint_pivots ell t d ((e:Int)-(t:Int))
        (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
        (by intro H; exact heBound (by omega))
      rcases cases with H | H
      · have hm := two_arc_mass c (ell+t) (d-1) ell (e-1) (ell+t) L b hc0 gap
          (by omega) (by omega) (by omega) (by omega) hdA heA
        have hout : (t:Int)-1 ≤ ((ell+t:Nat):Int)-(((ell:Int)-((d-1:Nat):Int))+(((ell+t:Nat):Int)-((e-1:Nat):Int))) := by omega
        have hbad := two_arc_bound L b t (c (ell+t)) _ (by omega) hout hm
        omega
      · have hm := two_arc_mass c (ell+t) 1 (d+1) (t+1) (e+1) L b hc0 gap
          (by omega) (by omega) (by omega) (by omega) hdB heB
        have hout : (t:Int)-1 ≤ ((ell+t:Nat):Int)-(((((d+1:Nat):Int))-1)+((((e+1:Nat):Int))-(((t+1:Nat):Int)))) := by omega
        have hbad := two_arc_bound L b t (c (ell+t)) _ (by omega) hout hm
        omega

-- Algebraic allocation of zero slots to positive-radius groups.
theorem zero_group (b t : Nat) :
    min (2*b+t+1) (b+2*t+1) = b+1+t+min b t := by omega

theorem saturated_zero_group (b t : Nat) (h : b ≤ t) :
    min (2*b+t+1) (b+2*t+1) = 2*b+1+t := by omega

#print axioms no_bridge_iff
#print axioms forward_edges
#print axioms delete_cut_pair
#print axioms outside_bound
#print axioms two_arc_bound
#print axioms endpoint_pivots
#print axioms one_positive_endpoint
#print axioms zero_group
#print axioms saturated_zero_group

end TerminalFrontier84
