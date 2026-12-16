import Std
/-! Independent arithmetic and literal 17-vertex witness for A57.
Graph-to-resolvent and complex spectral bridges are analytic in review. -/
namespace PSTReview34

def gap (uv : Nat × Nat) : Nat := uv.2^2-uv.1^2
def valid (uv : Nat × Nat) : Prop :=
  0 < uv.1 ∧ uv.1 < uv.2 ∧ uv.1 % 2 = 1 ∧ uv.2 % 2 = 1

theorem odd_square_mod8 (n : Nat) (h : n % 2 = 1) : n^2 % 8 = 1 := by
  have hr : n%8=1 ∨ n%8=3 ∨ n%8=5 ∨ n%8=7 := by omega
  rw [Nat.pow_mod]
  rcases hr with h|h|h|h <;> rw [h] <;> decide

theorem gap_factor (u v : Nat) (_h : u ≤ v) :
    v^2-u^2=(v-u)*(v+u) := by
  rw [Nat.mul_sub_right_distrib, Nat.mul_add, Nat.mul_add, Nat.mul_comm u v]
  simp [Nat.pow_succ]
  omega

theorem gap_dvd8 (uv : Nat × Nat) (h : valid uv) : 8 ∣ gap uv := by
  rcases uv with ⟨u,v⟩
  rcases h with ⟨hu,hv,ho,hp⟩
  have h1 := odd_square_mod8 u ho
  have h2 := odd_square_mod8 v hp
  have h3 := Nat.mod_add_div (u^2) 8
  have h4 := Nat.mod_add_div (v^2) 8
  rw [h1] at h3
  rw [h2] at h4
  apply Nat.dvd_of_mod_eq_zero
  unfold gap
  simp only
  omega

theorem gap_pos (uv : Nat × Nat) (h : valid uv) : 0 < gap uv := by
  rcases uv with ⟨u,v⟩
  rcases h with ⟨hu,hv,ho,hp⟩
  change u < v at hv
  have hs := Nat.mul_self_lt_mul_self hv
  change 0 < v^2-u^2
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  omega

theorem gap_ge8 (uv : Nat × Nat) (h : valid uv) : 8 ≤ gap uv :=
  Nat.le_of_dvd (gap_pos uv h) (gap_dvd8 uv h)

theorem gap_small (uv : Nat × Nat) (h : valid uv) (hg : gap uv ≤ 16) :
    uv = (1,3) ∨ uv = (3,5) := by
  rcases uv with ⟨u,v⟩
  rcases h with ⟨hu,hv,ho,hp⟩
  have hd : 2 ≤ v-u := by omega
  have hf := gap_factor u v (by omega)
  have hh := Nat.mul_le_mul_right (v+u) hd
  change v^2-u^2 ≤ 16 at hg
  have hs : v+u ≤ 8 := by omega
  exact (show ∀ u v : Fin 9, 0<u.val → u.val<v.val →
       u.val%2=1 → v.val%2=1 → v.val^2-u.val^2≤16 →
       (u.val,v.val)=(1,3) ∨ (u.val,v.val)=(3,5) from by decide)
    ⟨u,by omega⟩ ⟨v,by omega⟩ hu hv ho hp hg

theorem gap_eq8 (uv : Nat × Nat) (h : valid uv) (hg : gap uv=8) : uv=(1,3) := by
  rcases gap_small uv h (by omega) with hh|hh
  · exact hh
  · rw [hh] at hg
    simp [gap] at hg

theorem gap_eq16 (uv : Nat × Nat) (h : valid uv) (hg : gap uv=16) : uv=(3,5) := by
  rcases gap_small uv h (by omega) with hh|hh
  · rw [hh] at hg
    simp [gap] at hg
  · exact hh

def gapProd (ps : List (Nat × Nat)) : Nat := (ps.map gap).prod

theorem prod_div (ps : List (Nat × Nat)) (h : ∀ p ∈ ps, valid p) :
    8^ps.length ∣ gapProd ps := by
  induction ps with
  | nil => decide
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, valid q := by
      intro q hq
      exact h q (by simp [hq])
    simp [gapProd,Nat.pow_succ]
    rw [Nat.mul_comm (8^ps.length) 8]
    exact Nat.mul_dvd_mul (gap_dvd8 p hp) (ih ht)

theorem prod_pos (ps : List (Nat × Nat)) (h : ∀ p ∈ ps, valid p) :
    0 < gapProd ps := by
  induction ps with
  | nil => decide
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, valid q := by
      intro q hq
      exact h q (by simp [hq])
    change 0 < gap p * gapProd ps
    exact Nat.mul_pos (gap_pos p hp) (ih ht)

theorem product_edge_divisibility (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, valid p) (l : Nat) :
    2^(1+3*ps.length) ∣ (2*l)*gapProd ps := by
  rw [Nat.pow_add,Nat.pow_mul]
  change 2*8^ps.length ∣ (2*l)*gapProd ps
  exact Nat.mul_dvd_mul (Nat.dvd_mul_right 2 l) (prod_div ps h)

theorem pair_gap (p q : Nat × Nat) (hp : valid p) (hq : valid q)
    (hne : p ≠ q) : 128 ≤ gap p * gap q := by
  have h1 := gap_ge8 p hp
  have h2 := gap_ge8 q hq
  have h3 := gap_dvd8 p hp
  have h4 := gap_dvd8 q hq
  have h5 : 16 ≤ gap p ∨ 16 ≤ gap q := by
    apply Classical.byContradiction
    intro hn
    have e1 : gap p=8 := by
      have hh := Nat.dvd_iff_mod_eq_zero.mp h3
      omega
    have e2 : gap q=8 := by
      have hh := Nat.dvd_iff_mod_eq_zero.mp h4
      omega
    exact hne ((gap_eq8 p hp e1).trans (gap_eq8 q hq e2).symm)
  rcases h5 with h5|h5
  · exact Nat.mul_le_mul h5 h2
  · exact Nat.mul_le_mul h1 h5

theorem triple_gap (p q r : Nat × Nat) (hp : valid p) (hq : valid q)
    (hr : valid r) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    3072 ≤ gap p * gap q * gap r := by
  have big : 24≤gap p ∨ 24≤gap q ∨ 24≤gap r := by
    apply Classical.byContradiction
    intro hn
    have h1 : gap p ≤16 := by
      have h := Nat.dvd_iff_mod_eq_zero.mp (gap_dvd8 p hp)
      omega
    have h2 : gap q ≤16 := by
      have h := Nat.dvd_iff_mod_eq_zero.mp (gap_dvd8 q hq)
      omega
    have h3 : gap r ≤16 := by
      have h := Nat.dvd_iff_mod_eq_zero.mp (gap_dvd8 r hr)
      omega
    rcases gap_small p hp h1 with e1|e1 <;>
      rcases gap_small q hq h2 with e2|e2 <;>
      rcases gap_small r hr h3 with e3|e3 <;> simp_all
  rcases big with h|h|h
  · have hh := Nat.mul_le_mul (pair_gap q r hq hr hqr) h
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hh
  · have hh := Nat.mul_le_mul (pair_gap p r hp hr hpr) h
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hh
  · exact Nat.mul_le_mul (pair_gap p q hp hq hpq) h

theorem unique_minimum_parameters (u v l : Nat)
    (h : valid (u,v)) (hl : 0<l)
    (he : 2*l*gap (u,v)=16) :
    u=1 ∧ v=3 ∧ l=1 := by
  have hg := gap_ge8 (u,v) h
  have hl' : l=1 := by
    apply Classical.byContradiction
    intro hn
    have h1 := Nat.mul_le_mul (show 2≤l by omega) hg
    have h2 : 2*l*gap (u,v) = 2*(l*gap (u,v)) := Nat.mul_assoc 2 l (gap (u,v)) 
    omega
  have h8 : gap (u,v)=8 := by rw [hl'] at he; omega
  have hh := gap_eq8 (u,v) h h8
  simp_all

-- A concrete graph on 17 vertices: centre 0, leaves 1,2,
-- seven arm roots 3..9, seven outer leaves 10..16.
abbrev V := Fin 17
def par (i : V) : Nat := if i.val ≤ 9 then 0 else i.val-7
def adj (i j : V) : Bool :=
  (decide (i.val ≠ 0 ∧ par i = j.val)) ||
  (decide (j.val ≠ 0 ∧ par j = i.val))
def deg (i : V) : Nat :=
  ((List.ofFn (fun j : V => if adj i j then (1:Nat) else 0))).sum

theorem graph_parent : ∀ i : V, i.val ≠ 0 →
    par i < i.val ∧ ∃ j : V, j.val=par i ∧ adj i j=true := by decide
theorem graph_symmetric : ∀ i j : V, adj i j=adj j i := by decide
theorem graph_loopless : ∀ i : V, adj i i=false := by decide
theorem graph_degree : ∀ i : V,
    deg i = if i.val=0 then 9 else if 3≤i.val ∧ i.val≤9 then 2 else 1 := by decide
theorem graph_degree_sum : (List.ofFn deg).sum=32 := by decide

-- Multiply out the degree denominators. vThird is scaled by 21.
def walkSum (f : V → Int) (i : V) : Int :=
    (List.ofFn (fun j : V => if adj i j then f j else 0)).sum
def sign (i : V) : Int := if i.val=0 ∨ 10≤i.val then -1 else 1
def vOne (_ : V) : Int := 1
def vThird (i : V) : Int :=
  if i.val=0 then 7 else if i.val≤2 then 21
  else if i.val≤9 then -3 else -9
def vNeg (f : V → Int) (i : V) := sign i * f i
def beta (i : V) : Int := if i.val=1 ∨ i.val=2 then 1 else 0
def alpha (i : V) : Int := if i.val=1 then 1 else if i.val=2 then -1 else 0
theorem mode_plus_one : ∀ i : V, walkSum vOne i = (deg i : Int)*vOne i := by decide
theorem mode_minus_one : ∀ i : V, walkSum (vNeg vOne) i = -(deg i : Int)*vNeg vOne i := by decide
theorem mode_plus_third : ∀ i : V, 3*walkSum vThird i = (deg i : Int)*vThird i := by decide
theorem mode_minus_third : ∀ i : V, 3*walkSum (vNeg vThird) i = -(deg i : Int)*vNeg vThird i := by decide
theorem mode_anti : ∀ i : V, walkSum alpha i=0 := by decide
theorem beta_decomp : ∀ i : V,
    48*beta i = 3*vOne i + 3*vNeg vOne i
          + vThird i + vNeg vThird i := by decide
-- Numerators of normalized-Laplacian eigenphases at t=3*pi.
theorem exact_phases :
    (3:Int)-3=0 ∧ (3:Int)-(-3)=6 ∧
    (3:Int)-1=2 ∧ (3:Int)-(-1)=4 ∧
    (3:Int)-0=3 := by decide

#print axioms odd_square_mod8
#print axioms gap_factor
#print axioms gap_dvd8
#print axioms gap_ge8
#print axioms gap_small
#print axioms gap_eq8
#print axioms gap_eq16
#print axioms product_edge_divisibility
#print axioms prod_pos
#print axioms pair_gap
#print axioms triple_gap
#print axioms unique_minimum_parameters
#print axioms graph_parent
#print axioms graph_symmetric
#print axioms graph_loopless
#print axioms graph_degree
#print axioms graph_degree_sum
#print axioms mode_plus_one
#print axioms mode_minus_one
#print axioms mode_plus_third
#print axioms mode_minus_third
#print axioms mode_anti
#print axioms beta_decomp
#print axioms exact_phases
end PSTReview34
