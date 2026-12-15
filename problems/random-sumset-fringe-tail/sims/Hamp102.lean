import Std

set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace Hamp102

def u (i k : Nat) : Int := if i = k then 1 else 0

def root (i j k : Nat) : Int := u i k - u j k

def shape (i j h k : Nat) : Int := u i k + u j k - u h k

theorem u_nonneg (i k : Nat) : 0 ≤ u i k := by
  unfold u
  split <;> omega

theorem u_eq_one (i : Nat) : u i i = 1 := by simp [u]

theorem cross_pair_parity (v w : Nat → Int) (i j a b : Nat)
    (hij : i ≠ j)
    (hp : ∀ k, v k - w k = root i j k)
    (hm : ∀ k, v k + w k = u a k + u b k) :
    ∀ k, v k = u i k ∧ w k = u j k := by
  have hi : a = i ∨ b = i := by
    have H := hp i
    have M := hm i
    by_cases hai : a = i
    · exact Or.inl hai
    by_cases hbi : b = i
    · exact Or.inr hbi
    simp [root,u,Ne.symm hij,hai,hbi] at H M
    omega
  have hj : a = j ∨ b = j := by
    have H := hp j
    have M := hm j
    by_cases haj : a = j
    · exact Or.inl haj
    by_cases hbj : b = j
    · exact Or.inr hbj
    simp [root,u,hij,haj,hbj] at H M
    omega
  rcases hi with hai | hbi <;> rcases hj with haj | hbj
  · exact False.elim (hij (hai.symm.trans haj))
  · subst a; subst b
    intro k
    have P := hp k
    have M := hm k
    simp only [root] at P
    constructor <;> omega
  · subst a; subst b
    intro k
    have P := hp k
    have M := hm k
    simp only [root] at P
    constructor <;> omega
  · exact False.elim (hij (hbi.symm.trans hbj))

-- If both stars have two base collisions, an opposite-sign crossing
-- necessarily includes an already-base edge. The omitted edge is explicit.
theorem double_loss_minus (i j h p r l a b : Nat)
    (hij : i ≠ j) (hih : i ≠ h) (hjh : j ≠ h)
    (hpr : p ≠ r) (hpl : p ≠ l) (hrl : r ≠ l)
    (hs : ∀ k, shape i j h k + shape p r l k = u a k + u b k) :
    ∃ s t : Nat, h ≠ l ∧
      (∀ k, shape i j h k - u s k = root l h k) ∧
      (∀ k, shape p r l k - u t k = root h l k) ∧
      (∀ k, u s k + u t k = u a k + u b k) := by
  have hhl : h ≠ l := by
    intro he
    subst l
    have H := hs h
    have A := u_nonneg a h
    have B := u_nonneg b h
    simp [shape,u,hih,hjh,hpl,hrl] at H
    omega
  have hp : p = h ∨ r = h := by
    by_cases hph : p = h
    · exact Or.inl hph
    by_cases hrh : r = h
    · exact Or.inr hrh
    have H := hs h
    have A := u_nonneg a h
    have B := u_nonneg b h
    simp [shape,u,hih,hjh,hph,hrh,Ne.symm hhl] at H
    omega
  have hi : i = l ∨ j = l := by
    by_cases hil : i = l
    · exact Or.inl hil
    by_cases hjl : j = l
    · exact Or.inr hjl
    have H := hs l
    have A := u_nonneg a l
    have B := u_nonneg b l
    simp [shape,u,hil,hjl,hhl,hpl,hrl] at H
    omega
  rcases hp with hph | hrh <;> rcases hi with hil | hjl
  · subst p; subst i
    refine ⟨j,r,hhl,?_,?_,?_⟩
    · intro k; unfold shape root; omega
    · intro k; unfold shape root; omega
    · intro k; have H := hs k; unfold shape at H; omega
  · subst p; subst j
    refine ⟨i,r,hhl,?_,?_,?_⟩
    · intro k; unfold shape root; omega
    · intro k; unfold shape root; omega
    · intro k; have H := hs k; unfold shape at H; omega
  · subst r; subst i
    refine ⟨j,p,hhl,?_,?_,?_⟩
    · intro k; unfold shape root; omega
    · intro k; unfold shape root; omega
    · intro k; have H := hs k; unfold shape at H; omega
  · subst r; subst j
    refine ⟨i,p,hhl,?_,?_,?_⟩
    · intro k; unfold shape root; omega
    · intro k; unfold shape root; omega
    · intro k; have H := hs k; unfold shape at H; omega

-- The combinatorial collision count, once the shape and crossing lemmas
-- have excluded the extreme cases. All quantities are natural counts.
theorem loss_five (lv lw inter : Nat)
    (hv : lv ≤ 2) (hw : lw ≤ 2) (hi : inter ≤ 3)
    (hIntegral : lv = 2 ∨ lw = 2 → inter ≤ 2)
    (hBoth : lv = 2 ∧ lw = 2 → inter ≤ 1) :
    lv + lw + inter ≤ 5 := by
  by_cases a : lv = 2 <;> by_cases b : lw = 2
  · have := hBoth ⟨a,b⟩; omega
  · have := hIntegral (Or.inl a); omega
  · have := hIntegral (Or.inr b); omega
  · omega

-- Cardinality comparison with the triangular number of q+2 vertices.
-- The displayed q(q-1)/2 term is shared; no division reasoning is hidden.
theorem three_star_gate (q T : Nat) (hq : 16 ≤ q) :
    T + 3*q - 15 ≥ T + 2*q + 1 := by omega

theorem two_star_gate (q T : Nat) (hq : 5 ≤ q) :
    T + 2*q - 5 ≥ T + q := by omega

-- Direct proof of the exact threshold for the leading-coefficient comparison.
-- With x=m-7, a nested monotone product argument starts at x=32.
theorem ratio_gate (x : Nat) (hx : 32 ≤ x) :
    6*(x+1)*(x+2)*(x+3) + 720*(x+2)*(x+3) + 2640*(x+3) + 1440
      < x*(x+1)*(x+2)*(x+3) := by
  have h0 : 858 ≤ (x-6)*(x+1) := Nat.mul_le_mul (show 26 ≤ x-6 by omega) (show 33 ≤ x+1 by omega)
  have h1 := Nat.mul_le_mul_right (x+2) h0
  have h2 : 4692 ≤ 138*(x+2) := Nat.mul_le_mul (show 138 ≤ 138 by omega) (show 34 ≤ x+2 by omega)
  have h3 : 720*(x+2)+2640+2052 ≤ (x-6)*(x+1)*(x+2) := by omega
  have h4 := Nat.mul_le_mul_right (x+3) h3
  simp only [Nat.add_mul] at h4
  have h5 : 71820 ≤ 2052*(x+3) := Nat.mul_le_mul (show 2052 ≤ 2052 by omega) (show 35 ≤ x+3 by omega)
  have h6 : 720*(x+2)*(x+3)+2640*(x+3)+1440 < (x-6)*(x+1)*(x+2)*(x+3) := by omega
  have he : x*(x+1)*(x+2)*(x+3) = 6*(x+1)*(x+2)*(x+3)+(x-6)*(x+1)*(x+2)*(x+3) := by
    rw [← Nat.add_mul, ← Nat.add_mul, ← Nat.add_mul]
    rw [show 6+(x-6)=x by omega]
  rw [he]
  simpa only [Nat.add_assoc] using Nat.add_lt_add_left h6 (6*(x+1)*(x+2)*(x+3))


def predicted (k : Nat) : Nat := k*(k-1)+3

theorem predicted_mono {a b : Nat} (h : a ≤ b) : predicted a ≤ predicted b := by
  unfold predicted
  exact Nat.add_le_add_right (Nat.mul_le_mul h (by omega)) 3

theorem nonpredicted (m k : Nat) (hm : 6 ≤ m) :
    m*(m-1)-5 ≠ predicted k := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le hm
  have hleft : predicted (6+x-1) < (6+x)*(6+x-1)-5 := by
    unfold predicted
    have e1 : 6+x-1 = 5+x := by omega
    have e2 : 5+x-1 = 4+x := by omega
    rw [e1,e2]
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  have hright : (6+x)*(6+x-1)-5 < predicted (6+x) := by
    unfold predicted
    omega
  by_cases hk : k ≤ 6+x-1
  · have h := predicted_mono hk
    omega
  · have h := predicted_mono (a := 6+x) (b := k) (by omega)
    omega

-- Finite support counts for sorted vertices. There is exactly one possible
-- AP row for each three-set and one possible balance row for each four-set.
def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => let t := subsets xs; t ++ t.map (fun p => x :: p)

def rowSupports (k : Nat) : List (List Nat) :=
  (subsets (List.range k)).filter (fun p => p.length == 3 || p.length == 4)

def unorderedPairs {α : Type} : List α → List (α × α)
  | [] => []
  | x :: xs => xs.map (fun y => (x,y)) ++ unorderedPairs xs

def fullUnion (k : Nat) (pq : List Nat × List Nat) : Bool :=
  (List.range k).all (fun i => pq.1.contains i || pq.2.contains i)

def mixed (pq : List Nat × List Nat) : Bool := pq.1.length != pq.2.length

def pairCount (k : Nat) : Nat :=
  ((unorderedPairs (rowSupports k)).filter (fullUnion k)).length

def mixedPairCount (k : Nat) : Nat :=
  ((unorderedPairs (rowSupports k)).filter (fun pq => fullUnion k pq && mixed pq)).length

theorem support_count_four : pairCount 4 = 10 := by decide

theorem support_count_five : pairCount 5 = 55 := by decide

theorem support_count_six_mixed : mixedPairCount 6 = 60 := by decide

#print axioms cross_pair_parity
#print axioms double_loss_minus
#print axioms loss_five
#print axioms three_star_gate
#print axioms two_star_gate
#print axioms ratio_gate
#print axioms nonpredicted
#print axioms support_count_four
#print axioms support_count_five
#print axioms support_count_six_mixed
end Hamp102
