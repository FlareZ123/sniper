import Std.Tactic

namespace CompactRoman91

/-- The doubled number of bad core pairs is z(z-1)+2zb. -/
theorem weightBound (z b c t : Nat) (ht : 5 ≤ t) (hs : z+b+c=t) :
    2*t ≤ 2*b+3*c+z*(z-1)+2*z*b := by
  by_cases h0 : z=0
  · subst z; simp at *; omega
  by_cases h1 : z=1
  · subst z; simp at *; omega
  by_cases h2 : z=2
  · subst z; simp at *; omega
  have hz : 2 ≤ z-1 := by omega
  have hm := Nat.mul_le_mul_left z hz
  omega

/-- Degree calculation without subtraction in the final statement. -/
theorem degreeBalance (n r t : Nat) (hn : n+1=2*r) (ht : 1 ≤ t) :
    r*(2*(t-1)) + 2 = n*(t-1)+(t+1) := by
  have h := congrArg (fun x : Nat => x*(t-1)) hn
  simp only [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at h
  have e : r*(2*(t-1)) = 2*(r*(t-1)) := by ac_rfl
  rw [e]
  omega

/-- A strict original violation occurs for every odd core size t≥5. -/
theorem strictRatio (t q : Nat) (ht : 5 ≤ t) (hq : 2*q=3*t-1) :
    4*t < 3*q := by omega

-- Six block labels among five necessarily collide (finite concrete case).
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem blocks6 : ∀ a b c d e f : Fin 5,
    a=b ∨ a=c ∨ a=d ∨ a=e ∨ a=f ∨ b=c ∨ b=d ∨ b=e ∨ b=f ∨
    c=d ∨ c=e ∨ c=f ∨ d=e ∨ d=f ∨ e=f := by decide +kernel

/-- If a total dominating set selects at least t-1 cores, the edge witnesses
    needed to cover t cores give the required lower bound. -/
theorem coreCover (t q c w : Nat) (ht : 5 ≤ t) (hq : 2*q=3*t-1)
    (hc : t-1 ≤ c) (hw : t ≤ 2*w) : q ≤ c+w := by omega

/-- In the full-rank case, the near-extremal dimension leaves at most one
    selected core. With one extra column there are no selected cores. -/
theorem rankBudget (q d c w : Nat) (hd : q-2 ≤ d) (hw : d ≤ w)
    (hs : c+w < q) : c ≤ 1 ∧ w ≤ d+1 ∧ (w=d+1 → c=0) := by omega

end CompactRoman91

#print axioms CompactRoman91.weightBound
#print axioms CompactRoman91.degreeBalance
#print axioms CompactRoman91.strictRatio
#print axioms CompactRoman91.blocks6
#print axioms CompactRoman91.coreCover
#print axioms CompactRoman91.rankBudget
