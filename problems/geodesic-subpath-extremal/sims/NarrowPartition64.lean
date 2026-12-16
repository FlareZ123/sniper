import Std
namespace NarrowPartition64

/-- The two nonempty, disjoint reachability classes leave at most one vertex. -/
theorem complementAtMostOne (w u v c : Nat) (hw : w ≤ 3) (hu : 0 < u)
    (hv : 0 < v) (h : u+v+c=w) : c ≤ 1 := by omega

theorem classBounds (w u v : Nat) (hw : w ≤ 3) (hu : 0 < u)
    (hv : 0 < v) (h : u+v≤w) : u≤w-1 ∧ v≤w-1 ∧ u*v≤w-1 := by
  have h1 : u ≤ 2 := by omega
  have h2 : v ≤ 2 := by omega
  have hh : u = 1 ∨ v = 1 := by omega
  rcases hh with h'|h'
  · subst u; simp; omega
  · subst v; simp; omega

/-- At most two thirds of cross-layer pairs can be nonreachable. -/
theorem missingPairs : ∀ a b : Fin 4, 2≤a.val → 2≤b.val →
    3*(a.val*b.val-max a.val b.val)≤2*a.val*b.val := by decide

/-- Missing pairs forced by the U and V classes at their two endpoints. -/
theorem missingLower (c d m : Nat) (h : m ≥ 1+c+d) : m≥1 := by omega

/-- The two directional reaches are disjoint whenever their distance sum
    falls strictly below the geodesic length. -/
theorem feasibleInterior (i j b z : Int) (hij : i≤j) (hb : b>0)
    (hlo : i-b<z) (hhi : z<j+b) :
    (if z≤i then i-z else z-i)+(if z≤j then j-z else z-j)<j-i+2*b := by
  split <;> split <;> omega

/-- A width-three reachability trace has a normalized factor at most 2/3. -/
theorem normalizedOrdinary : ∀ a b : Fin 4, 2≤a.val → b.val≤a.val-1 →
    3*b.val≤2*a.val := by decide

/-- The one-hole Gram block contracts by at most 911/1000. -/
theorem sharperNorm : ∀ a b : Fin 4, 2≤a.val → 2≤b.val →
    1000^2*(b.val-1)≤911^2*a.val*b.val ∧
    1000^2*b.val*(a.val-1)≤911^2*a.val*b.val ∧
    1000^4*(b.val-1)^2*(a.val-1)≤
      (911^2*a.val*b.val-1000^2*(b.val-1))*(911^2*a.val*b.val-1000^2*b.val*(a.val-1)) := by decide

def poly (N : Nat) := 69066+331722*N+27648*N*N

theorem tail41 : poly 42*2^41*1000^40 < 4*(1000^40-911^40)*3^41 := by decide

theorem tailRatio (N : Nat) (h : 42≤N) : 2*(N+1)^2<3*N^2 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add]
  omega

theorem slope14 : 12*14*2^14*1000^13 < 2*(1000^13-911^13)*3^14 := by decide

theorem slopeRatio (k : Nat) (h : 14≤k) : 2*(k+1)<3*k := by omega

#print axioms complementAtMostOne
#print axioms classBounds
#print axioms missingPairs
#print axioms missingLower
#print axioms feasibleInterior
#print axioms normalizedOrdinary
#print axioms sharperNorm
#print axioms tail41
#print axioms tailRatio
#print axioms slope14
#print axioms slopeRatio
end NarrowPartition64
