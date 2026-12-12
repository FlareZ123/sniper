import Std
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast Ring.intCast

namespace GammaDivisor115

-- A second difference determines a real logarithmic interpolant on the
-- integers up to its two initial data. No analytic hypothesis enters here.
def second {R : Type} [Ring R] (f : Nat → R) (n : Nat) : R :=
  f (n+2) - 2*f (n+1) + f n

theorem discrete_unique {R : Type} [Ring R] (f g : Nat → R)
    (h0 : f 0 = g 0) (h1 : f 1 = g 1)
    (h : ∀ n, second f n = second g n) : ∀ n, f n = g n := by
  have step : ∀ n, f n = g n ∧ f (n+1) = g (n+1) := by
    intro n
    induction n with
    | zero => exact ⟨h0,h1⟩
    | succ n ih =>
      have hn := h n
      unfold second at hn
      constructor
      · exact ih.2
      · have ha := ih.1
        have hb := ih.2
        grind
  intro n
  exact (step n).1

-- A common period of a commensurable grid splits it into finitely many rays.
theorem split_index (n K : Nat) (hK : 0 < K) :
    ∃ j m : Nat, j < K ∧ n = j + K*m := by
  exact ⟨n % K,n / K,Nat.mod_lt _ hK,(Nat.mod_add_div n K).symm⟩

theorem split_index_unique (K j l m n : Nat) (hK : 0<K)
    (hj : j<K) (hl : l<K) (h : j+K*m=l+K*n) : j=l ∧ m=n := by
  have h1 : (j+K*m)%K=j := by simp [Nat.add_mod, Nat.mod_eq_of_lt hj]
  have h2 : (l+K*n)%K=l := by simp [Nat.add_mod, Nat.mod_eq_of_lt hl]
  have h3 : j=l := by grind
  have h4 : K*m=K*n := by omega
  exact ⟨h3, Nat.eq_of_mul_eq_mul_left hK h4⟩

-- If one numerator progression is contained in the denominator progression,
-- its first two nodes already force an integer step ratio and integral shift.
theorem first_two_poles {F : Type} [Field F] (u c d : F) (m0 m1 : Int)
    (hu : u ≠ 0)
    (h0 : c = u*(1+d+(m0:F)))
    (h1 : 2*c = u*(1+d+(m1:F))) :
    c = u*((m1-m0 : Int):F) ∧ d = ((m1-2*m0-1 : Int):F) := by
  have h : u*(d-((m1-2*m0-1 : Int):F)) = 0 := by grind
  have hz : d-((m1-2*m0-1 : Int):F)=0 := by
    grind
  grind

theorem grid_index (q d n : Int) (hq : 1 ≤ q) (_hd : 0≤d) (hdq : d<q) (hn : 0≤n) :
    0≤q*(n+1)-d-1 ∧ 1+d+(q*(n+1)-d-1)=q*(n+1) := by
  have hprod := Int.mul_nonneg (by omega : 0≤q) hn
  grind

theorem grid_membership {F : Type} [Field F] (u c : F) (q d n : Int)
    (h : c=u*(q:F)) :
    c*((n+1 : Int):F) = u*((1+d+(q*(n+1)-d-1) : Int):F) := by
  grind

-- Two numerator grids contained in a single denominator grid must meet.
-- At that point the divisor mass +1-1-1 is negative.
theorem double_overlap (p q d : Int) (hp : 1≤p) (hq : 1≤q) (_hd : 0≤d)
    (hdp : d<p) (_hdq : d<q) :
    ∃ n m l : Int, 0≤n ∧ 0≤m ∧ 0≤l ∧
      p*(n+1)=1+d+l ∧ q*(m+1)=1+d+l := by
  refine ⟨q-1,p-1,p*q-d-1,by omega,by omega,?_,?_,?_⟩
  · have h := Int.mul_nonneg (show 0≤p by omega) (show 0≤q-1 by omega)
    grind
  · grind
  · grind

theorem overlap_mass : (1:Int)-1-1 = -1 := by decide

-- Two incommensurable arithmetic grids can share at most one node.
-- The ratio hypothesis is expressed without quotient or rational embedding:
-- no nonzero integer multiple of h equals an integer multiple of k.
theorem unique_crossing {F : Type} [Field F] (b c h k : F)
    (hk : k ≠ 0)
    (hirr : ∀ r s : Int, r≠0 → (r:F)*h ≠ (s:F)*k)
    (hinj : ∀ v : Int, (v:F)=0 → v=0) (i j m n : Int)
    (h1 : b+(i:F)*h=c+(j:F)*k)
    (h2 : b+(m:F)*h=c+(n:F)*k) : i=m ∧ j=n := by
  have he : ((i-m : Int):F)*h=((j-n : Int):F)*k := by grind
  have hi : i=m := by
    by_cases hn : i=m
    · exact hn
    · exact False.elim (hirr (i-m) (j-n) (by omega) he)
  have hjz : ((j-n : Int):F)*k=0 := by grind
  have hj : ((j-n : Int):F)=0 := by grind
  exact ⟨hi,by have heq := hinj (j-n) hj; omega⟩

#print axioms discrete_unique
#print axioms split_index
#print axioms split_index_unique
#print axioms first_two_poles
#print axioms grid_index
#print axioms grid_membership
#print axioms double_overlap
#print axioms overlap_mass
#print axioms unique_crossing
end GammaDivisor115
