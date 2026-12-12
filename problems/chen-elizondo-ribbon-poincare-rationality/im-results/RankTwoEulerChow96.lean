import Std

namespace RankTwoEulerChow96

-- A primitive isotropic ray (u,v) has a Bezout dual (p,q).
-- A determinant-zero difference of lattice points is an integral multiple.
theorem primitive_kernel (u v p q x y : Int)
    (hprim : p*u+q*v = 1) (hdet : u*y = v*x) :
    ∃ k : Int, x = k*u ∧ y = k*v := by
  refine ⟨p*x+q*y, ?_, ?_⟩ <;> grind

-- If the intersection functional with a primitive isotropic class is nonzero,
-- its kernel is that primitive line. Here r*u+s*v=0 and (r,s)≠(0,0).
theorem isotropic_strip (u v p q r s x y X Y : Int)
    (hprim : p*u+q*v=1) (hiso : r*u+s*v=0)
    (hne : r ≠ 0 ∨ s ≠ 0) (hdegree : r*x+s*y = r*X+s*Y) :
    ∃ k : Int, x=X+k*u ∧ y=Y+k*v := by
  have hdelta : r*(x-X)+s*(y-Y)=0 := by grind
  have hd : u*(y-Y)=v*(x-X) := by
    rcases hne with hr|hs
    · have h : r*(u*(y-Y)-v*(x-X))=0 := by grind
      have hz := Int.mul_eq_zero.mp h
      omega
    · have h : s*(u*(y-Y)-v*(x-X))=0 := by grind
      have hz := Int.mul_eq_zero.mp h
      omega
  obtain ⟨k,hx,hy⟩ := primitive_kernel u v p q (x-X) (y-Y) hprim hd
  exact ⟨k,by omega,by omega⟩

-- Fixed-component removal in a non-nef chamber.
-- -D.C = m*d + a, d=-C^2>0, 0<=a<d. A representative's
-- multiplicity k at C has k*d >= -D.C (other components meet C >=0).
theorem fixed_component_ceiling (d m a k : Int)
    (hd : 0 < d) (ha : 0 ≤ a)
    (h : m*d+a ≤ k*d) :
    m+(if a=0 then 0 else 1) ≤ k := by
  split
  · rename_i h0
    by_cases hn : m ≤ k
    · omega
    · have hneg : k-m < 0 := by omega
      have hp := Int.mul_neg_of_neg_of_pos hneg hd
      grind
  · rename_i h0
    by_cases hn : m+1 ≤ k
    · exact hn
    · have hnonpos : k-m ≤ 0 := by omega
      have hp := Int.mul_nonpos_of_nonpos_of_nonneg hnonpos (by omega : 0 ≤ d)
      grind

-- The integer residual intersection is bounded in a fixed strip and does
-- not depend on m after subtracting the required fixed C multiplicity.
theorem ceiling_residue (d m a : Int) (hd : 0 < d) (ha : 0 ≤ a) (had : a < d) :
    0 ≤ (m+(if a=0 then 0 else 1))*d-(m*d+a) ∧
    (m+(if a=0 then 0 else 1))*d-(m*d+a) < d := by
  split <;> grind

-- A rational simplicial chamber admits finite residue classes modulo integral
-- generators. In integer determinant coordinates divide by positive det.
theorem residue_coordinate (D x : Int) (hD : 0 < D) :
    ∃ q r : Int, x=q*D+r ∧ 0 ≤ r ∧ r < D := by
  refine ⟨x/D,x%D,?_,Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hD⟩
  exact (Int.ediv_mul_add_emod x D).symm

-- On each fixed-degree isotropic strip, an independent nef functional
-- becomes positive after a finite shift. The unchanging degree is the
-- sole obstruction to eventual interior/ample membership.
theorem eventually_interior (d kd e a : Int) (h : kd < d) (ha : 0 < a) :
    ∃ N : Nat, ∀ n : Nat, N ≤ n → 0 < d-kd ∧ 0 < e+(n:Int)*a := by
  refine ⟨(1-e).toNat, ?_⟩
  intro n hn
  have hN : 1-e ≤ (n:Int) := by omega
  have hn0 : 0 ≤ (n:Int) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left (show 1 ≤ a by omega) hn0
  constructor <;> grind

-- A fixed degree d outside the finite exceptional interval is either zero
-- (the unshifted ray) or eventually handled by the preceding lemma, provided
-- the divisor lies in the pseudoeffective cone (d>=0).
theorem exceptional_strip (d kd : Int) (hd : 0 ≤ d) :
    d=0 ∨ kd<d ∨ (0<d ∧ d≤kd) := by omega

#print axioms primitive_kernel
#print axioms isotropic_strip
#print axioms fixed_component_ceiling
#print axioms ceiling_residue
#print axioms residue_coordinate
#print axioms eventually_interior
#print axioms exceptional_strip

end RankTwoEulerChow96
