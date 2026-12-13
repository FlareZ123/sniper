import Std

namespace RegionBounds49

-- A quadrilateral disk with t interior vertices, a interior-interior edges,
-- b crossing edges and c boundary-boundary edges.  The bounds encode planar
-- density, the retained boundary cycle, and simple interior subgraph density.
-- Thus the literal interior degree sum (2*a+b) cannot reach 6*t.
theorem quadrilateral_deficit (t a b c : Nat) (ht : 0<t)
    (hc : 4≤c) (he : a+b+c≤3*t+5)
    (ha3 : 3≤t → a≤3*t-6) (ha1 : t=1 → a=0)
    (ha2 : t=2 → a≤1) : 2*a+b<6*t := by
  by_cases h : 3≤t
  · have := ha3 h; omega
  · have ht' : t=1 ∨ t=2 := by omega
    rcases ht' with h|h
    · have := ha1 h; omega
    · have := ha2 h; omega

theorem quadrilateral_deficit_three (t a b c : Nat) (ht : 3≤t)
    (hc : 4≤c) (he : a+b+c≤3*t+5) (ha : a≤3*t-6) :
    2*a+b+5≤6*t := by omega

-- A total degree sum below 6 times the number of vertices forces a low-degree
-- vertex, with arbitrary finite list size and no computed finite cutoff.
theorem low_degree_witness (ds : List Nat) (h : ds.sum < 6*ds.length) :
    ∃ d ∈ ds, d≤5 := by
  induction ds with
  | nil => simp at h
  | cons d ds ih =>
    by_cases hd : d≤5
    · exact ⟨d,by simp,hd⟩
    · have hh : ds.sum<6*ds.length := by simp at h; omega
      obtain ⟨v,hv,hl⟩ := ih hh
      exact ⟨v,by simp [hv],hl⟩

-- All natural numbers from 1 through 7 contribute to the total of small
-- distinct neighborhoods.  The polynomial envelope uses q>=1.
theorem pow_mono_exp (q a b : Nat) (hq : 1≤q) (h : a≤b) : q^a≤q^b := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
  rw [hd,Nat.pow_add]
  have hp : 1≤q^d := Nat.pow_pos (by omega)
  exact Nat.le_mul_of_pos_right _ hp

-- The two-hub sector argument gives at most 2L+3 eligible centers.  If L is
-- bounded by 24 q^6, rank-eight edges containing the pair have codegree at
-- most 51 B^6 q^6, hence root at most 51 B q (coarse integer bound).
theorem pair_codegree (q B L centers code : Nat) (hq : 1≤q)
    (hL : L≤24*q^6) (hcent : centers≤2*L+3) (hcode : code≤centers*B^6) :
    code≤51*(B*q)^6 := by
  have hp : 1≤q^6 := Nat.pow_pos (by omega)
  have hc : centers≤51*q^6 := by omega
  calc
    code ≤ centers*B^6 := hcode
    _ ≤ (51*q^6)*B^6 := Nat.mul_le_mul_right _ hc
    _ = 51*(B*q)^6 := by rw [Nat.mul_pow]; ac_rfl

theorem single_codegree (q B n code : Nat) (hn : n≤196*q^7)
    (hc : code≤n*B^7) : code≤196*(B*q)^7 := by
  calc
    code ≤ n*B^7 := hc
    _ ≤ (196*q^7)*B^7 := Nat.mul_le_mul_right _ hn
    _ = 196*(B*q)^7 := by rw [Nat.mul_pow]; ac_rfl

#print axioms quadrilateral_deficit
#print axioms quadrilateral_deficit_three
#print axioms low_degree_witness
#print axioms pow_mono_exp
#print axioms pair_codegree
#print axioms single_codegree

end RegionBounds49
