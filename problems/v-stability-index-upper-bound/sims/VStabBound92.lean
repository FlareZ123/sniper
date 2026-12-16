import Std

/-! Agent 92: combinatorial and arithmetic kernel of the effective v-stability
bound. Steinitz rearrangement, rational convex compression, and the
factor-count/prime-colon correspondence are supplied in the analytic proof. -/
namespace VStabBound92

def Vec (m : Nat) := Fin m → Nat

def Divides {m} (a b : Vec m) : Prop := ∀ j, a j ≤ b j

def Bad {m} (G : Vec m → Prop) (b : Vec m) : Prop :=
  ∃ g, G g ∧ Divides g b

def ray {m} (b : Vec m) (i : Fin m) (t : Nat) : Vec m :=
  fun j => b j + if j=i then t else 0

def atLeast {m} (b : Vec m) (i : Fin m) (H : Nat) : Vec m :=
  fun j => if j=i then max (b j) H else b j

-- A factor-count direction at a coordinate exceeding every forbidden
-- minimal generator is pumpable from any positive seed dividing it.
theorem ray_safe {m H : Nat} {G : Vec m → Prop} {b beta : Vec m} {i : Fin m}
    (hG : ∀ g, G g → ∀ j, g j ≤ H) (hbeta : Divides beta b)
    (hi : H ≤ b i) (hbad : ¬ Bad G b) (t : Nat) :
    ¬ Bad G (ray beta i t) := by
  intro h
  obtain ⟨g,hg,hdiv⟩ := h
  apply hbad
  refine ⟨g,hg,?_⟩
  intro j
  by_cases hj : j=i
  · subst j
    exact Nat.le_trans (hG g hg i) hi
  · have hh := hdiv j
    simp [ray,hj] at hh
    exact Nat.le_trans hh (hbeta j)

-- Conversely the bounded probe at max(beta_i,H) is sufficient for all t.
theorem probe_safe {m H : Nat} {G : Vec m → Prop} {beta : Vec m} {i : Fin m}
    (hG : ∀ g, G g → ∀ j, g j ≤ H)
    (hbad : ¬ Bad G (atLeast beta i H)) (t : Nat) :
    ¬ Bad G (ray beta i t) := by
  apply ray_safe hG ?_ ?_ hbad t
  · intro j
    by_cases hj : j=i <;> simp [atLeast,hj] <;> omega
  · simp [atLeast]
    omega

theorem probe_necessary {m H : Nat} {G : Vec m → Prop} {beta : Vec m} {i : Fin m}
    (h : ∀ t, ¬ Bad G (ray beta i t)) : ¬ Bad G (atLeast beta i H) := by
  have he : ray beta i (H-beta i) = atLeast beta i H := by
    funext j
    by_cases hj : j=i
    · subst j
      simp [ray,atLeast]
      omega
    · simp [ray,atLeast,hj]
  rw [← he]
  exact h _

-- A finite-state block of pair steps, including its initial state, has
-- at most H states if no contiguous zero-sum subblock is allowed.
theorem nodup_states {H : Nat} (l : List (Fin H)) (h : l.Nodup) :
    l.length ≤ H := by
  have hh := h.length_le_of_subset (l₂:=List.finRange H) (fun x _ => List.mem_finRange x)
  simpa using hh

-- A sequence of regular blocks separated by h distinguished steps has
-- at most (h+1)(H-1) regular steps; every block includes both endpoints.
def RegularCount {H : Nat} (blocks : List (List (Fin H))) : Nat :=
  (blocks.map fun b => b.length-1).sum

theorem regular_count {H : Nat} (blocks : List (List (Fin H)))
    (h : ∀ b, b ∈ blocks → b.Nodup) :
    RegularCount blocks ≤ blocks.length*(H-1) := by
  induction blocks with
  | nil => simp [RegularCount]
  | cons b bs ih =>
    have hb := nodup_states b (h b (by simp))
    have hbs : ∀ c, c ∈ bs → c.Nodup := fun c hc => h c (by simp [hc])
    have hh := ih hbs
    simp only [RegularCount,List.map_cons,List.sum_cons,List.length_cons] at *
    rw [Nat.add_mul]
    omega

-- There are t-1 or fewer fractional residual slots after flooring a
-- t-supported rational representation. The count outside that support
-- is bounded by the regular pair count plus those slots.
theorem compressed_outside (H t h R O : Nat) (hH : 1≤H) (ht : 1≤t)
    (hh : h<t) (hR : R≤(h+1)*(H-1)) (hO : O≤R+h) : O<t*H := by
  have h1 := Nat.mul_le_mul_right (H-1) (show h+1≤t by omega)
  have he : t*H=t*(H-1)+t := by
    calc t*H=t*((H-1)+1) := by congr 1; omega
      _ = _ := by simp [Nat.mul_add]
  omega

theorem abundant_coordinate (H J n t inside outside K : Nat)
    (hH : 1≤H) (hJ : 1≤J) (ht : t≤n)
    (hin : inside≤t*(H-1)) (hout : outside<t*J)
    (hK : K=inside+outside) (hlarge : n*(H+J-1)≤K) : False := by
  have hmul := Nat.mul_le_mul_right (H+J-1) ht
  have he : t*(H+J-1)=t*(H-1)+t*J := by
    calc t*(H+J-1)=t*((H-1)+J) := by congr 1; omega
      _ = _ := by simp [Nat.mul_add]
  omega

-- Exact eventual affine line in excess coordinates, using an available
-- minimum-excess ray and the lower-bound property of any sufficiently
-- large count of cheapest factors. No asymptotic assumption is needed.
theorem eventual_exact (W : Nat → Nat → Prop) (B C Q E : Nat)
    (hC : 1≤C) (hE : E≤C*B)
    (hupper : ∀ k, B≤k → W k E)
    (hpump : ∀ k c, W k c → Q≤k-c → E≤c)
    (k : Nat) (hk : C*B+Q≤k) :
    W k E ∧ ∀ c, W k c → E≤c := by
  have hB := Nat.mul_le_mul_right B hC
  simp at hB
  refine ⟨hupper k (by omega),?_⟩
  intro c hc
  by_cases h : E≤c
  · exact h
  · exact hpump k c hc (by omega)

#print axioms ray_safe
#print axioms probe_safe
#print axioms probe_necessary
#print axioms nodup_states
#print axioms regular_count
#print axioms compressed_outside
#print axioms abundant_coordinate
#print axioms eventual_exact
end VStabBound92
