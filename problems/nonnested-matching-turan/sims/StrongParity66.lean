import Std

namespace StrongParity66

def missing (k t p x y : Nat) : Prop :=
  (1 ≤ x ∧ x < y ∧ y ≤ t+2) ∨
  (1 ≤ x ∧ x ≤ t+2 ∧ t+2 < y ∧ y ≤ x+k+t ∧ y%2 = p)

-- Monotonicity and a unit minimum gap in rank coordinates.
theorem rank_gap (u : Nat → Nat) (hs : ∀ i, u i + 1 ≤ u (i+1))
    (i d : Nat) : u i + d ≤ u (i+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := hs (i+d)
    have he : i+d+1 = i+(d+1) := by omega
    rw [he] at h
    omega

theorem rank_mono (u : Nat → Nat) (hs : ∀ i, u i + 1 ≤ u (i+1))
    (i j : Nat) (h : i ≤ j) : u i + (j-i) ≤ u j := by
  have g := rank_gap u hs i (j-i)
  have he : i+(j-i)=j := by omega
  rwa [he] at g

-- A threshold crossed by a finite sequence of ranks has a last early rank.
theorem cutoff (u : Nat → Nat) (r a : Nat) (ha : 1 ≤ a)
    (h1 : u 1 ≤ r) (ha1 : r < u (a+1)) :
    ∃ m, 1 ≤ m ∧ m ≤ a ∧ u m ≤ r ∧ r < u (m+1) := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : u (a+1) ≤ r
    · exact ⟨a+1, by omega, by omega, h, ha1⟩
    · have hpos : 1 ≤ a := by
        by_cases hz : a=0
        · subst a; exact False.elim (h h1)
        · omega
      obtain ⟨m, hm1, hm2, hm3, hm4⟩ := ih hpos (by omega)
      exact ⟨m, hm1, by omega, hm3, hm4⟩

-- All numbers of the parity opposite p have gaps at least two.
theorem parity_growth (v : Nat → Nat) (p m : Nat) (hp : p ≤ 1) (hm : 1 ≤ m)
    (hs : ∀ j, v j + 1 ≤ v (j+1))
    (hpar : ∀ j, 1 ≤ j → j ≤ m → v j % 2 ≠ p) :
    v 1 + 2*(m-1) ≤ v m := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases hz : m = 0
    · subst m; simp
    · have hpos : 1 ≤ m := by omega
      have g := ih hpos (fun j hj1 hj2 => hpar j hj1 (by omega))
      have g1 := hpar m hpos (by omega)
      have g2 := hpar (m+1) (by omega) (by omega)
      have h := hs m
      have hgap : v m + 2 ≤ v (m+1) := by omega
      omega

-- Uniform in the omission count t, block size a and selected parity p.
-- u is the sorted list of used vertices, supplied via rank bounds.
theorem first_block_hit (k t p a : Nat) (u : Nat → Nat)
    (hp : p ≤ 1) (ha : 1 ≤ a ∧ a ≤ k)
    (hs : ∀ i, u i + 1 ≤ u (i+1))
    (hb : ∀ i, i ≤ u i ∧ u i ≤ i+t) :
    ∃ i, 1 ≤ i ∧ i ≤ a ∧ missing k t p (u i) (u (a+i)) := by
  by_cases hfirst : u (a+1) ≤ t+2
  · have h := rank_mono u hs 1 (a+1) (by omega)
    exact ⟨1, by omega, ha.1, Or.inl ⟨(hb 1).1, by omega, hfirst⟩⟩
  · have hu1 : u 1 ≤ t+2 := by have h := hb 1; omega
    obtain ⟨m, hm1, hm2, hm3, hm4⟩ := cutoff u (t+2) a ha.1 hu1 (by omega)
    apply Classical.byContradiction
    intro hn
    have hpar (j : Nat) (hj1 : 1 ≤ j) (hj2 : j ≤ m) : u (a+j)%2 ≠ p := by
      intro hpy
      have hx := rank_mono u hs j m hj2
      have hy := rank_mono u hs (a+1) (a+j) (by omega)
      have bl := hb j
      have br := hb (a+j)
      have hit : missing k t p (u j) (u (a+j)) := Or.inr ⟨by omega, by omega, by omega, by omega, hpy⟩
      exact hn ⟨j, hj1, by omega, hit⟩
    let v := fun j => u (a+j)
    have hv (j : Nat) : v j + 1 ≤ v (j+1) := by
      dsimp [v]
      have h := hs (a+j)
      have he : a+j+1=a+(j+1) := by omega
      rwa [he] at h
    have pg := parity_growth v p m hp hm1 hv hpar
    change u (a+1)+2*(m-1) ≤ u (a+m) at pg
    have low := rank_mono u hs (m+1) (a+1) (by omega)
    have high := hb (a+m)
    omega

-- Exact arithmetic sum of ceil(j/2), j=1,...,m.
def ceilSum : Nat → Nat
  | 0 => 0
  | m+1 => ceilSum m + (m+2)/2

theorem ceilSum_even (q : Nat) : ceilSum (2*q) = q*(q+1) := by
  induction q with
  | zero => rfl
  | succ q ih =>
    rw [show 2*(q+1) = (2*q+1)+1 by omega, ceilSum, ceilSum, ih]
    have h1 : (2*q+2)/2=q+1 := by omega
    have h2 : (2*q+1+2)/2=q+1 := by omega
    rw [h1,h2]
    grind

theorem ceilSum_odd (q : Nat) : ceilSum (2*q+1) = (q+1)*(q+1) := by
  rw [ceilSum, ceilSum_even]
  have h : (2*q+2)/2=q+1 := by omega
  rw [h]
  grind

theorem ceilSum_closed (m : Nat) : ceilSum m = ((m+1)*(m+1))/4 := by
  let q := m/2
  by_cases he : m%2=0
  · have hm : m=2*q := by dsimp [q]; omega
    rw [hm, ceilSum_even]
    have h : (2*q+1)*(2*q+1)=4*(q*(q+1))+1 := by grind
    rw [h]
    omega
  · have hm : m=2*q+1 := by dsimp [q]; omega
    rw [hm, ceilSum_odd]
    have h : (2*q+1+1)*(2*q+1+1)=4*((q+1)*(q+1)) := by grind
    rw [h]
    omega

#print axioms rank_gap
#print axioms cutoff
#print axioms parity_growth
#print axioms first_block_hit
#print axioms ceilSum_closed
end StrongParity66
