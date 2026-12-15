import Std
namespace MSTDEnergy2
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def energy2 (l : List Int) : Int := (l.map (fun x => x*(x-1))).sum

theorem bound2 (m : Int) (hm : 1 ≤ m) : 4*m-6 ≤ m*(m-1) := by
  have hz : 0 ≤ (m-2)*(m-3) := by
    by_cases h : m ≤ 2
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at hz ⊢
  omega

theorem bound3 (m : Int) (hm : 1 ≤ m) : 6*m-12 ≤ m*(m-1) := by
  have hz : 0 ≤ (m-3)*(m-4) := by
    by_cases h : m ≤ 3
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    · exact Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_sub] at hz ⊢
  omega

theorem eq_bound2 (m : Int) (h : m*(m-1)=4*m-6) : m=2 ∨ m=3 := by
  have hz : (m-2)*(m-3)=0 := by
    simp only [Int.sub_mul, Int.mul_sub] at h ⊢
    omega
  rcases Int.mul_eq_zero.mp hz with h2|h3
  · left; omega
  · right; omega

theorem energy_bounds (l : List Int) (hp : ∀ x ∈ l, 1 ≤ x) :
  4*l.sum-6*(l.length:Int) ≤ energy2 l ∧ 6*l.sum-12*(l.length:Int) ≤ energy2 l := by
  induction l with
  | nil => simp [energy2]
  | cons x l ih =>
    have hx := hp x (by simp)
    have hl := ih (fun y hy => hp y (by simp [hy]))
    have h2 := bound2 x hx
    have h3 := bound3 x hx
    simp only [energy2,List.sum_cons,List.map_cons,List.length_cons,Int.natCast_succ] at hl ⊢
    omega

theorem energy_equality (l : List Int) (hp : ∀ x ∈ l, 1 ≤ x)
    (heq : energy2 l=4*l.sum-6*(l.length:Int)) : ∀ x ∈ l, x=2 ∨ x=3 := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hx := hp x (by simp)
    have hp' : ∀ y ∈ l, 1 ≤ y := fun y hy => hp y (by simp [hy])
    have hl := (energy_bounds l hp').1
    have h2 := bound2 x hx
    have hs : energy2 (x::l) = x*(x-1)+energy2 l := by simp [energy2]
    rw [hs,List.sum_cons,List.length_cons,Int.natCast_succ] at heq
    have hxeq : x*(x-1)=4*x-6 := by omega
    have hleq : energy2 l=4*l.sum-6*(l.length:Int) := by omega
    intro y hy
    rcases List.mem_cons.mp hy with hy|hy
    · subst y; exact eq_bound2 x hxeq
    · exact ih hp' hleq y hy

-- The one diameter singleton is removed before applying the energy bounds.
theorem one_singleton_bounds (l : List Int) (hp : ∀ x ∈ l, 1 ≤ x)
    (N delta E : Int) (hN : l.sum=N-1) (hd : (l.length:Int)=delta-1)
    (hE : 2*E=energy2 l) : E ≥ 2*N+1-3*delta ∧ E ≥ 3*N+3-6*delta := by
  have hh := energy_bounds l hp
  omega

-- Number of collisions of positive differences contributed by a sum class
-- with at most two off-diagonal representations, and at most one diagonal.
theorem sumclass_bound : ∀ t u : Fin 3,
    u.val ≤ 1 → 1 ≤ t.val+u.val →
    (Int.ofNat t.val)*(Int.ofNat t.val-1)+(Int.ofNat t.val)*(Int.ofNat u.val)
      ≤ 2*(Int.ofNat t.val+Int.ofNat u.val-1) := by decide

-- For every size >=10 the no-symmetric-triple assumption is impossible.
-- N and T count the off-diagonal and all unordered sums, respectively.
theorem all_ge10_triple (k N T delta sigma E : Int) (hk : k≥10)
    (hN : 2*N=k*(k-1)) (hT : T=N+k)
    (hM : sigma≥2*delta+2)
    (hA : E≥2*N+1-3*delta) (hB : E≥3*N+3-6*delta)
    (hNoTriple : E≤2*(T-sigma)) : False := by
  have hz : 0 ≤ (k-10)*(k-3) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul,Int.mul_sub] at hz hN
  omega

#print axioms bound2
#print axioms bound3
#print axioms energy_bounds
#print axioms energy_equality
#print axioms one_singleton_bounds
#print axioms sumclass_bound
#print axioms all_ge10_triple
end MSTDEnergy2
