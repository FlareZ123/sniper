import Std

/-! Universal arithmetic, checkerboard parity, square-boundary and period
lemmas for the unbounded exact-square exclusion. The finite abstract graph
closure and the period-insertion argument are supplied by the manuscript
and independent Python checker, not claimed kernel-formalized here. -/
namespace DominoStrip40
abbrev Cell := Int × Int

def Adj (p q : Cell) : Prop :=
  (q.1 = p.1 + 1 ∧ q.2 = p.2) ∨ (q.1 = p.1 - 1 ∧ q.2 = p.2) ∨
  (q.1 = p.1 ∧ q.2 = p.2 + 1) ∨ (q.1 = p.1 ∧ q.2 = p.2 - 1)

def Inside (k : Int) (p : Cell) : Prop := 0 ≤ p.1 ∧ p.1 < k ∧ 0 ≤ p.2 ∧ p.2 < k

-- A cell outside an axis-parallel square cannot have two distinct neighbors inside.
theorem outside_atMostOne (k : Int) (v x y : Cell) (hv : ¬ Inside k v)
    (hx : Inside k x) (hy : Inside k y) (ax : Adj v x) (ay : Adj v y) : x = y := by
  rcases v with ⟨vr,vc⟩
  rcases x with ⟨xr,xc⟩
  rcases y with ⟨yr,yc⟩
  simp only [Inside,Adj,Prod.mk.injEq] at *
  rcases ax with ax | ax | ax | ax <;> rcases ay with ay | ay | ay | ay <;> omega

theorem checkerboard_step (p q : Cell) (h : Adj p q) :
    (q.1 + q.2 - p.1 - p.2) % 2 = 1 := by
  rcases h with h | h | h | h <;> omega

theorem checkerboard_walk (v : Nat → Cell) (n : Nat)
    (walk : ∀ i, i < n → Adj (v i) (v (i+1))) :
    ( (v n).1 + (v n).2 - (v 0).1 - (v 0).2 ) % 2 = (n : Int) % 2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    have h := ih (fun i hi => walk i (by omega))
    have hs := checkerboard_step (v n) (v (n+1)) (walk n (by omega))
    omega

theorem even_walk_same_parity (v : Nat → Cell) (n : Nat)
    (he : n % 2 = 0) (walk : ∀ i, i < n → Adj (v i) (v (i+1))) :
    ((v n).1 + (v n).2) % 2 = ((v 0).1 + (v 0).2) % 2 := by
  have h := checkerboard_walk v n walk
  omega

-- Actual occupied path after a four-move cycle advances four rows or columns.
-- The geometric span bound supplies ha and hb; the finite closure supplies ht.
theorem no_even_large_square (k a b tail turns : Nat)
    (hk : 6 ≤ k) (he : k % 2 = 0) (ha : 4*a+1 ≤ k) (hb : 4*b+1 ≤ k)
    (ht : tail ≤ 8) (hw : turns = 1+4*a+4*b+tail) (hs : 2*turns = k*k) : False := by
  by_cases h6 : k = 6
  · subst k
    omega
  · have h8 : 8 ≤ k := by omega
    have hp : 8*k ≤ k*k := Nat.mul_le_mul_right k h8
    omega

theorem four_square_tail (a b tail turns : Nat)
    (ha : 4*a+1 ≤ 4) (hb : 4*b+1 ≤ 4)
    (hw : turns = 1+4*a+4*b+tail) (hs : 2*turns = 4*4) :
    a=0 ∧ b=0 ∧ tail=7 := by omega

-- Three doubly infinite period patterns; t=0 is A, t=1 is B, t=2 is C.
def occ (t : Fin 3) (u v : Int) : Bool :=
  let r := u % 4
  if t.val == 0 then
    if r == 0 then v == 0 || v == 1
    else if r == 1 then v == -1 || v == 0 || v == 1
    else if r == 2 then v == -1 || v == 0
    else v == 0
  else if t.val == 1 then
    if r == 0 then v == 0 || v == 1
    else if r == 1 then v == 1
    else if r == 2 then v == 1 || v == 2
    else v == 0 || v == 1 || v == 2
  else
    if r == 0 then v == 0 || v == -1
    else if r == 1 then v == -1
    else if r == 2 then v == -1 || v == -2
    else v == 0 || v == -1 || v == -2

def deg (t : Fin 3) (u v : Int) : Nat :=
  (if occ t (u+1) v then 0 else 1) + (if occ t (u-1) v then 0 else 1) +
  (if occ t u (v+1) then 0 else 1) + (if occ t u (v-1) then 0 else 1)

theorem finite_period_check : ∀ t : Fin 3, ∀ u : Fin 4, ∀ v : Fin 7,
    occ t (u.val : Int) ((v.val : Int)-3) = false →
    2 ≤ deg t (u.val : Int) ((v.val : Int)-3) := by decide

theorem occ_period (t : Fin 3) (u v : Int) : occ t (u%4) v = occ t u v := by
  simp [occ]

theorem deg_period (t : Fin 3) (u v : Int) : deg t (u%4) v = deg t u v := by
  unfold deg occ
  simp only [Int.emod_emod]
  have h1 : (u%4+1)%4 = (u+1)%4 := by omega
  have h2 : (u%4-1)%4 = (u-1)%4 := by omega
  rw [h1,h2]

theorem occ_outside (t : Fin 3) (u v : Int) (h : v < -2 ∨ 2 < v) : occ t u v = false := by
  have h0 : v ≠ 0 := by omega
  have h1 : v ≠ 1 := by omega
  have hm1 : v ≠ -1 := by omega
  have h2 : v ≠ 2 := by omega
  have hm2 : v ≠ -2 := by omega
  simp [occ,h0,h1,hm1,h2,hm2]

theorem periodic_no_low_degree (t : Fin 3) (u v : Int) (h : occ t u v = false) : 2 ≤ deg t u v := by
  by_cases hv : -3 ≤ v ∧ v ≤ 3
  · let ui : Fin 4 := ⟨(u%4).toNat, by omega⟩
    let vi : Fin 7 := ⟨(v+3).toNat, by omega⟩
    have hui : (ui.val : Int) = u%4 := by dsimp [ui]; omega
    have hvi : (vi.val : Int)-3 = v := by dsimp [vi]; omega
    have h' := finite_period_check t ui vi
    rw [hui,hvi,occ_period,deg_period] at h'
    exact h' h
  · have h0 := occ_outside t (u+1) v (by omega)
    have h1 := occ_outside t (u-1) v (by omega)
    have h2 := occ_outside t u (v+1) (by omega)
    have h3 := occ_outside t u (v-1) (by omega)
    simp [deg,h0,h1,h2,h3]

#print axioms outside_atMostOne
#print axioms checkerboard_step
#print axioms checkerboard_walk
#print axioms even_walk_same_parity
#print axioms no_even_large_square
#print axioms four_square_tail
#print axioms finite_period_check
#print axioms periodic_no_low_degree
end DominoStrip40
