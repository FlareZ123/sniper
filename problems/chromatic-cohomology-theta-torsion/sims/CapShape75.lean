import Std
namespace CapShape75

-- The numerical depth and the odd-block budget.
def depth (m a : Nat) : Nat := min a (m-a)
def B (d : Nat) : Nat := 2^d-1

theorem Bzero : B 0 = 0 := by decide

theorem Bsucc (d : Nat) : B (d+1) = 2*B d+1 := by
  have hp : 0 < 2^d := Nat.pow_pos (by decide)
  simp [B,Nat.pow_succ]
  omega

theorem Bstrict {a b : Nat} (h : a < b) : B a < B b := by
  have hp : 0 < 2^a := Nat.pow_pos (by decide)
  have hq : 2^a < 2^b := Nat.pow_lt_pow_right (by decide : 1 < 2) h
  unfold B
  omega

theorem Bmono {a b : Nat} (h : a <= b) : B a <= B b := by
  rcases Nat.eq_or_lt_of_le h with rfl | h
  · exact Nat.le_refl _
  · exact Nat.le_of_lt (Bstrict h)

theorem Bpos {d : Nat} (h : 0 < d) : 0 < B d := by
  simpa [Bzero] using Bstrict h

theorem Breflect {m a : Nat} (ha : a <= m) : depth m (m-a) = depth m a := by
  unfold depth
  have he : m-(m-a)=a := by omega
  rw [he,Nat.min_comm]

-- Rooted triangle-only block tree. A merge represents two subcacti
-- identified at their roots, and may contain harmless empty factors.
inductive Tree where
| leaf : Tree
| merge : Tree → Tree → Tree
| tri : Tree → Tree → Tree
  deriving DecidableEq, Repr

def budget : Tree → Nat
| .leaf => 0
| .merge l r => budget l + budget r
| .tri l r => 1 + budget l + budget r

def seed : Nat → Tree
| 0 => .leaf
| d+1 => .tri (seed d) (seed d)

def join (l r : Tree) : Tree :=
  if l = .leaf then r else if r = .leaf then l else .merge l r

def norm : Tree → Tree
| .leaf => .leaf
| .merge l r => join (norm l) (norm r)
| .tri l r => .tri (norm l) (norm r)

theorem norm_zero {t : Tree} (h : budget t=0) : norm t = .leaf := by
  induction t with
  | leaf => rfl
  | merge l r il ir =>
    simp only [budget] at h
    simp [norm,join,il (by omega),ir (by omega)]
  | tri l r il ir => simp [budget] at h

-- Abstract local output rule: a new larger depth is produced only by
-- two children of exactly the preceding depth, and is the upper cap.
-- This is the strengthened rational second-difference lemma.
def Rule (m a b k : Nat) : Prop :=
  depth m k <= max (depth m a) (depth m b) ∨
    (depth m a = depth m b ∧ depth m k = depth m a + 1 ∧ k = m-depth m k)

inductive Cert (m : Nat) : Tree → Nat → Prop
| leaf : Cert m .leaf m
| merge {l r : Tree} {a b : Nat} : Cert m l a → Cert m r b → Cert m (.merge l r) (min a b)
| tri {l r : Tree} {a b k : Nat} : Cert m l a → Cert m r b → Rule m a b k → Cert m (.tri l r) k

theorem cost {m a : Nat} {t : Tree} (h : Cert m t a) : B (depth m a) <= budget t := by
  induction h with
  | leaf => simp [budget,depth,B]
  | @merge l r a b hl hr il ir =>
    by_cases hab : a <= b
    · rw [Nat.min_eq_left hab]
      simp only [budget]
      omega
    · rw [Nat.min_eq_right (by omega : b <= a)]
      simp only [budget]
      omega
  | @tri l r a b k hl hr rule il ir =>
    simp only [budget]
    rcases rule with h | ⟨he,hk,_⟩
    · have hmax : max (depth m a) (depth m b) = depth m a ∨ max (depth m a) (depth m b) = depth m b := by omega
      rcases hmax with hmax | hmax
      · have hb := Bmono (hmax ▸ h)
        omega
      · have hb := Bmono (hmax ▸ h)
        omega
    · rw [hk,Bsucc]
      rw [he] at il ⊢
      omega

theorem tri_equality {m a b k c e : Nat} (h : Rule m a b k)
    (hc : B (depth m a) <= c) (he : B (depth m b) <= e)
    (ht : 1+c+e = B (depth m k)) :
    depth m a = depth m b ∧ depth m k = depth m a+1 ∧
      k=m-depth m k ∧ c=B (depth m a) ∧ e=B (depth m b) := by
  rcases h with h | ⟨hab,hk,hhigh⟩
  · have hmax : max (depth m a) (depth m b) = depth m a ∨ max (depth m a) (depth m b) = depth m b := by omega
    rcases hmax with hmax | hmax
    · have hb := Bmono (hmax ▸ h)
      omega
    · have hb := Bmono (hmax ▸ h)
      omega
  · refine ⟨hab,hk,hhigh,?_,?_⟩
    · rw [hk,Bsucc,hab] at ht
      rw [hab] at hc ⊢
      omega
    · rw [hk,Bsucc,hab] at ht
      rw [hab] at hc
      omega

-- At the exact budget, the normalized triangle-only cactus is the unique
-- recursively full binary seed; the realized cap is upper-side.
theorem exact_shape {m a : Nat} {t : Tree} (h : Cert m t a)
    (he : budget t = B (depth m a)) : norm t = seed (depth m a) ∧ a=m-depth m a := by
  induction h with
  | leaf => simp [depth,seed,norm]
  | @merge l r a b hl hr il ir =>
    have cl := cost hl
    have cr := cost hr
    simp only [budget] at he
    by_cases hab : a <= b
    · rw [Nat.min_eq_left hab] at he ⊢
      have el : budget l=B (depth m a) := by omega
      have er : budget r=0 := by omega
      obtain ⟨hshape,hhigh⟩ := il el
      refine ⟨?_,hhigh⟩
      simp [norm,join,norm_zero er,hshape]
      exact Eq.symm
    · rw [Nat.min_eq_right (by omega : b<=a)] at he ⊢
      have el : budget l=0 := by omega
      have er : budget r=B (depth m b) := by omega
      obtain ⟨hshape,hhigh⟩ := ir er
      exact ⟨by simp [norm,join,norm_zero el,hshape],hhigh⟩
  | @tri l r a b k hl hr rule il ir =>
    simp only [budget] at he
    obtain ⟨hab,hk,hhigh,el,er⟩ := tri_equality rule (cost hl) (cost hr) he
    obtain ⟨sl,_⟩ := il el
    obtain ⟨sr,_⟩ := ir er
    refine ⟨?_,hhigh⟩
    rw [hk]
    simp [norm,seed,sl,sr,hab]

-- Vertex minimum: any strict lower-side cap needs at least one unit of
-- excess vertex count beyond the all-triangle count.
theorem lower_side_penalty {m a v w : Nat} (ha : a < m-depth m a)
    (hc : B (depth m a) <= w) (hv : 2*w+1 <= v)
    (ht : v=2*w+1 → w=B (depth m a) → a=m-depth m a) :
    2*B (depth m a)+2 <= v := by
  by_cases hn : 2*B (depth m a)+2 <= v
  · exact hn
  have he : w=B (depth m a) := by omega
  have hv' : v=2*w+1 := by omega
  have := ht hv' he
  omega

-- Equality at first-primary threshold: three disjoint critical branches
-- each spend the exact cap budget, with no blocks left over.
theorem three_exact {j w a b c extra : Nat}
    (ha : B j <= a) (hb : B j <= b) (hc : B j <= c)
    (he : w = 1+a+b+c+extra) (hw : w=3*B j+1) :
    a=B j ∧ b=B j ∧ c=B j ∧ extra=0 := by omega

theorem centroid_budget {j w s : Nat} (hw : w <= 3*B j+1) (hs : 2*s <= w) :
    s < B (j+1) := by
  rw [Bsucc]
  omega

-- Root shifts of the unique deepest interval and its first exceptional
-- three-cap factor; the analytic graded-kink proof supplies the local shift.
def birth (m : Nat) : Nat → Nat
| 0 => 0
| i+1 => 2 * birth m i + (m-2)

theorem birth_exact (m i : Nat) : birth m i = B i * (m-2) := by
  induction i with
  | zero => simp [birth,Bzero]
  | succ i ih =>
    rw [birth,ih,Bsucc,Nat.add_mul,Nat.mul_assoc,Nat.one_mul]

theorem local_kink_shift {k s q : Nat} (hk : 2 <= k)
    (h : s+k-1 = 3+(q+(k-1)-1)) : s=q+2 := by omega

theorem seam_birth (m j : Nat) (hm : 3 <= m) :
    2*birth m j+(m-3)=B (j+1)*(m-2)-1 := by
  rw [birth_exact,Bsucc,Nat.add_mul,Nat.mul_assoc,Nat.one_mul]
  omega

theorem central_grade (m j : Nat) (hm : 4 <= m) (hj : 2*j+2 <= m) :
    3*birth m j+(2*m-3-j)=3*B j*(m-2)+(2*m-3-j) := by
  rw [birth_exact,Nat.mul_assoc]

#print axioms birth_exact
#print axioms local_kink_shift
#print axioms seam_birth
#print axioms central_grade

#print axioms Bstrict
#print axioms Breflect
#print axioms cost
#print axioms tri_equality
#print axioms exact_shape
#print axioms lower_side_penalty
#print axioms three_exact
#print axioms centroid_budget
end CapShape75
