import Std

namespace DominatingResidual93

-- These integer polynomial identities hold over every commutative ring.
theorem triangle (a b w : Int) : a - b = (a - w) - (b - w) := by omega

theorem flip_single (a a' b : Int) : a - b = (a' - b) + (a - a') := by omega

theorem garnir (a b c d : Int) :
  (a-b)*(c-d) = (a-c)*(b-d) - (a-d)*(b-c) := by
  simp only [Int.mul_sub, Int.mul_comm]
  omega

theorem flip_double (a a' b c : Int) :
  (a-b)*(a'-c) = (a-c)*(a'-b) + (a-a')*(b-c) := by
  simp only [Int.mul_sub, Int.mul_comm]
  omega

-- Transport x to z along a genuine singleton edge xz.
theorem transport_free (x u z : Int) : x-u = (x-z) + (z-u) := by omega
theorem transport_used (x u z v : Int) :
  (x-u)*(z-v) = (x-z)*(u-v) + (z-u)*(x-v) := by
  simp only [Int.mul_sub, Int.mul_comm]
  omega

-- Swap the endpoint tokens when they are adjacent in the residual graph.
theorem swap_ends (x u v y : Int) :
  (x-u)*(v-y) = (y-u)*(v-x) + (x-y)*(v-u) := by
  simp only [Int.mul_sub, Int.mul_comm]
  omega

-- Both sides of a dominating pair have neighbors. They can be chosen distinct
-- provided there are at least two singleton vertices.
theorem distinct_bits {V : Type} (A : V → Bool → Prop)
    (total : ∀ v, A v false ∨ A v true)
    (z : ∃ v, A v false) (o : ∃ v, A v true)
    (two : ∃ u v : V, u ≠ v) :
    ∃ x y, x ≠ y ∧ A x false ∧ A y true := by
  classical
  obtain ⟨x, hx⟩ := z
  obtain ⟨y, hy⟩ := o
  by_cases h : x = y
  · subst y
    obtain ⟨u, v, huv⟩ := two
    have H : ∃ w : V, w ≠ x := by
      by_cases hux : u = x
      · exact ⟨v, fun hvx => huv (hux.trans hvx.symm)⟩
      · exact ⟨u, hux⟩
    obtain ⟨w, hw⟩ := H
    rcases total w with hw0 | hw1
    · exact ⟨w, x, hw, hw0, hy⟩
    · exact ⟨x, w, Ne.symm hw, hx, hw1⟩
  · exact ⟨x, y, h, hx, hy⟩

-- Given three distinct singleton vertices, some vertex avoids two prescribed ones.
theorem third_vertex {V : Type} (x y : V)
    (three : ∃ a b c : V, a ≠ b ∧ a ≠ c ∧ b ≠ c) :
    ∃ w : V, w ≠ x ∧ w ≠ y := by
  classical
  obtain ⟨a,b,c,hab,hac,hbc⟩ := three
  by_cases hax : a = x
  · subst a
    by_cases hby : b = y
    · subst b
      exact ⟨c, Ne.symm hac, Ne.symm hbc⟩
    · exact ⟨b, Ne.symm hab, hby⟩
  · by_cases hay : a = y
    · subst a
      by_cases hbx : b = x
      · subst b
        exact ⟨c, Ne.symm hbc, Ne.symm hac⟩
      · exact ⟨b, hbx, Ne.symm hab⟩
    · exact ⟨a,hax,hay⟩

-- A path's bit compatibility relation is a fixed parity. There always exist
-- distinct endpoint singleton vertices satisfying it under the split hypothesis.
theorem compatible_ends {V : Type} (A B : V → Bool → Prop)
    (atotal : ∀ v, A v false ∨ A v true)
    (btotal : ∀ v, B v false ∨ B v true)
    (az : ∃ v, A v false) (ao : ∃ v, A v true)
    (three : ∃ a b c : V, a ≠ b ∧ a ≠ c ∧ b ≠ c)
    (parity : Bool) :
    ∃ x y : V, x ≠ y ∧ ∃ a b : Bool, A x a ∧ B y b ∧ (a ^^ b) = parity := by
  have two : ∃ u v : V, u ≠ v := by
    obtain ⟨u,v,w,huv,_,_⟩ := three
    exact ⟨u,v,huv⟩
  obtain ⟨x0,x1,_,hx0,hx1⟩ := distinct_bits A atotal az ao two
  obtain ⟨y,hy0,hy1⟩ := third_vertex x0 x1 three
  rcases btotal y with hb0 | hb1
  · cases parity with
    | false => exact ⟨x0,y,Ne.symm hy0,false,false,hx0,hb0,rfl⟩
    | true => exact ⟨x1,y,Ne.symm hy1,true,false,hx1,hb0,rfl⟩
  · cases parity with
    | false => exact ⟨x1,y,Ne.symm hy1,true,true,hx1,hb1,rfl⟩
    | true => exact ⟨x0,y,Ne.symm hy0,false,true,hx0,hb1,rfl⟩

#print axioms triangle
#print axioms flip_single
#print axioms garnir
#print axioms flip_double
#print axioms transport_free
#print axioms transport_used
#print axioms swap_ends
#print axioms distinct_bits
#print axioms third_vertex
#print axioms compatible_ends
end DominatingResidual93
