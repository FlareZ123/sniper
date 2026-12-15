import PathExact80

namespace WeightedCaps80
open PathWeakCapacity42 PathGap121 GapUpper121

/-- The sum of the powers of two associated to the first n inorder positions. -/
def load (a : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => load a n + 2^(a n)

theorem load_add (a : Nat → Nat) (k n : Nat) :
    load a (k+n) = load a k + load (fun i => a (k+i)) n := by
  induction n with
  | zero => simp [load]
  | succ n ih =>
    rw [show k+(n+1)=k+n+1 by omega, load, ih, load]
    omega

theorem load_mono (a b : Nat → Nat) (n : Nat)
    (hle : ∀ i, i<n → a i ≤ b i) : load a n ≤ load b n := by
  induction n with
  | zero => simp [load]
  | succ n ih =>
    rw [load,load]
    have hl := ih (fun i hi => hle i (by omega))
    have hp := Nat.pow_le_pow_right (by decide : 0<2) (hle n (by omega))
    omega

theorem load_mono_len (a : Nat → Nat) {k n : Nat} (h : k≤n) :
    load a k ≤ load a n := by
  have H := load_add a k (n-k)
  rw [show k+(n-k)=n by omega] at H
  omega

theorem load_ge_weight (a : Nat → Nat) {i n : Nat} (h : i<n) :
    2^a i ≤ load a n := by
  have H := load_mono_len a (show i+1≤n by omega)
  rw [load] at H
  omega

theorem load_ge_len (a : Nat → Nat) (n : Nat) : n≤load a n := by
  induction n with
  | zero => simp [load]
  | succ n ih =>
    rw [load]
    have H := one_le_pow_two (a n)
    omega

theorem load_dvd (a : Nat → Nat) (n b : Nat) (H : ∀ i, i<n → b≤a i) :
    2^b ∣ load a n := by
  induction n with
  | zero => simp [load]
  | succ n ih =>
    rw [load]
    exact Nat.dvd_add (ih (fun i hi => H i (by omega))) (Nat.pow_dvd_pow 2 (H n (by omega)))

/-- Consecutive multiples of d are at least d apart. -/
theorem dvd_gap {d x y : Nat} (hd : 0<d) (hx : d∣x) (hy : d∣y) (hlt : x<y) :
    x+d≤y := by
  obtain ⟨i,hi⟩ := hx
  obtain ⟨j,hj⟩ := hy
  have h : d*i<d*j := by rwa [←hi,←hj]
  have hij := (Nat.mul_lt_mul_left hd).mp h
  have H := Nat.mul_le_mul_left d (show i+1≤j by omega)
  rw [Nat.mul_add,Nat.mul_one,←hi,←hj] at H
  exact H

/-- Weighted median: both strict sides fit at half the original capacity. -/
theorem weighted_cut (a : Nat → Nat) (N M : Nat) (hn : 0<N) (hm : 0<M)
    (ht : load a N<2*M) :
    ∃ k, k<N ∧ load a k<M ∧ load (fun i=>a (k+1+i)) (N-k-1)<M := by
  by_cases hh : load a N<M
  · refine ⟨0,hn,by simpa [load] using hm,?_⟩
    have H := load_add a 1 (N-1)
    rw [show 1+(N-1)=N by omega] at H
    simp only [Nat.zero_add,Nat.sub_zero] at *
    omega
  · obtain ⟨k,hk,hleft,hcross⟩ := prefix_cross (load a) N M (by simpa [load] using hm) (by omega)
    refine ⟨k,hk,hleft,?_⟩
    have H := load_add a (k+1) (N-k-1)
    rw [show k+1+(N-k-1)=N by omega] at H
    omega

/-- Sufficiency for arbitrary depth caps, with no monotonicity assumption. -/
theorem weighted_tree_exists (h N : Nat) (a : Nat → Nat) (H : load a N<2^h) :
    ∃ t : Tree, size t=N ∧ ∀ i, i<N → depthAt t i + a i≤h := by
  induction h generalizing N a with
  | zero =>
    have Hn := load_ge_len a N
    simp at H
    have Hzero : N=0 := by omega
    subst N
    exact ⟨.empty,rfl,by omega⟩
  | succ h ih =>
    by_cases hn : N=0
    · subst N
      exact ⟨.empty,rfl,by omega⟩
    · have hp := one_le_pow_two h
      rw [Nat.pow_succ,Nat.mul_comm] at H
      obtain ⟨k,hk,hl,hr⟩ := weighted_cut a N (2^h) (by omega) (by omega) H
      obtain ⟨l,hls,hlc⟩ := ih k a hl
      obtain ⟨r,hrs,hrc⟩ := ih (N-k-1) (fun i=>a (k+1+i)) hr
      refine ⟨.node l r,by simp [size,hls,hrs]; omega,?_⟩
      intro i hi
      by_cases hil : i<k
      · have Hl := hlc i hil
        simp [depthAt,hls,hil]
        omega
      · by_cases hie : i=k
        · have Hp := load_ge_weight a hk
          have Hpow : 2^a k < 2^(h+1) := by rw [Nat.pow_succ,Nat.mul_comm]; omega
          have Hcap := (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp Hpow
          subst i
          simp [depthAt,hls]
          omega
        · have Hi : i-k-1<N-k-1 := by omega
          have Hr := hrc (i-k-1) Hi
          rw [show k+1+(i-k-1)=i by omega] at Hr
          simp [depthAt,hls,hil,hie]
          omega

/-- Monotone decreasing exponents are necessary as well as sufficient.
    Proof: induct on the height allowance. The left subtree's weight sum and
    half the capacity are multiples of the root weight, since every left
    exponent is at least the root exponent. Thus a strict left inequality
    leaves an entire root weight of slack, not merely one unit. -/
theorem weighted_tree_necessary (h : Nat) (t : Tree) (a : Nat → Nat)
    (hm : ∀ i j, i≤j → j<size t → a j≤a i)
    (hc : ∀ i, i<size t → depthAt t i+a i≤h) : load a (size t)<2^h := by
  induction h generalizing t a with
  | zero =>
    cases t with
    | empty => simp [size,load]
    | node l r =>
      have H := hc (size l) (by simp [size]; omega)
      simp [depthAt] at H
  | succ h ih =>
    cases t with
    | empty => simp [size,load,Nat.pow_pos]
    | node l r =>
      have Hroot := hc (size l) (by simp [size]; omega)
      simp [depthAt] at Hroot
      have haroot : a (size l)≤h := by omega
      have hml : ∀ i j, i≤j → j<size l → a j≤a i := by
        intro i j hij hj
        exact hm i j hij (by simp [size]; omega)
      have hcl : ∀ i, i<size l → depthAt l i+a i≤h := by
        intro i hi
        have H := hc i (by simp [size]; omega)
        simp [depthAt,hi] at H
        omega
      let b := fun i=>a (size l+1+i)
      have hmr : ∀ i j, i≤j → j<size r → b j≤b i := by
        intro i j hij hj
        apply hm <;> (simp [size]; omega)
      have hcr : ∀ i, i<size r → depthAt r i+b i≤h := by
        intro i hi
        have H := hc (size l+1+i) (by simp [size]; omega)
        have Hn : ¬size l+1+i<size l := by omega
        have He : size l+1+i≠size l := by omega
        simp [depthAt,Hn,He,show size l+1+i-size l-1=i by omega] at H
        dsimp [b]
        omega
      have Hl := ih l a hml hcl
      have Hr := ih r b hmr hcr
      have hdl : 2^a (size l) ∣ load a (size l) := by
        apply load_dvd
        intro i hi
        exact hm i (size l) (by omega) (by simp [size]; omega)
      have hdh := Nat.pow_dvd_pow 2 haroot
      have Hslack := dvd_gap (Nat.pow_pos (by decide : 0<2)) hdl hdh Hl
      have H := load_add a (size l+1) (size r)
      rw [show size l+1+size r=size (.node l r) by simp [size]; omega, load] at H
      change load a (size (.node l r))=load a (size l)+2^a (size l)+load b (size r) at H
      rw [H,Nat.pow_succ,Nat.mul_comm]
      omega

/-- Exact general capacity theorem for a monotone sequence of inorder caps. -/
theorem weighted_tree_iff (h N : Nat) (a : Nat → Nat)
    (hm : ∀ i j, i≤j → j<N → a j≤a i) :
    (∃ t : Tree, size t=N ∧ ∀ i, i<N → depthAt t i+a i≤h) ↔ load a N<2^h := by
  constructor
  · rintro ⟨t,ht,hc⟩
    subst N
    exact weighted_tree_necessary h t a hm hc
  · exact weighted_tree_exists h N a

end WeightedCaps80

#print axioms WeightedCaps80.weighted_tree_exists
#print axioms WeightedCaps80.weighted_tree_necessary
#print axioms WeightedCaps80.weighted_tree_iff
