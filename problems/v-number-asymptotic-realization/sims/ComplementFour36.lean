import Std

namespace ComplementFour36

def hit (h : Fin 5) (i : Fin 4) : Nat := if h.val = i.val then 0 else 1

def hdemand (hs : List (Fin 5)) (i : Fin 4) : Nat :=
  (hs.map fun h => hit h i).sum

def total (s : Fin 4 → Nat) : Nat := s 0 + s 1 + s 2 + s 3

def inc2 (s : Fin 4 → Nat) (i j : Fin 4) (l : Fin 4) : Nat :=
  s l + (if l = i then 1 else 0) + (if l = j then 1 else 0)

theorem common_pair : ∀ h g : Fin 5, ∃ i j : Fin 4,
    i ≠ j ∧ hit h i = 1 ∧ hit g i = 1 ∧ hit h j = 1 ∧ hit g j = 1 := by
  decide

theorem inc2_total (s : Fin 4 → Nat) (i j : Fin 4) :
    total (inc2 s i j) = total s + 2 := by
  have H : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
  rcases H i with rfl|rfl|rfl|rfl <;> rcases H j with rfl|rfl|rfl|rfl <;> simp [total, inc2] <;> omega

theorem normalize (hs : List (Fin 5)) (s : Fin 4 → Nat) :
    ∃ (gs : List (Fin 5)) (t : Fin 4 → Nat), gs.length ≤ 1 ∧
      (∀ h ∈ gs, h ∈ hs) ∧ total t + gs.length = total s + hs.length ∧
      ∀ l, 2 * t l + hdemand gs l ≤ 2 * s l + hdemand hs l := by
  match hs with
  | [] => exact ⟨[], s, by decide, by simp, by simp, by simp [hdemand]⟩
  | [h] => exact ⟨[h], s, by simp, by simp, by simp, by simp⟩
  | h :: g :: hs =>
    obtain ⟨i,j,hij,hh_i,hg_i,hh_j,hg_j⟩ := common_pair h g
    obtain ⟨gs,t,hlen,hmem,htot,hd⟩ := normalize hs (inc2 s i j)
    refine ⟨gs,t,hlen,?_,?_,?_⟩
    · intro a ha
      simp only [List.mem_cons]
      exact Or.inr (Or.inr (hmem a ha))
    · rw [htot, inc2_total]
      simp only [List.length_cons]
      omega
    · intro l
      have hh := hd l
      have hbound : 2 * inc2 s i j l ≤ 2 * s l + hit h l + hit g l := by
        by_cases hi : l = i
        · subst l
          simp [inc2, hij, hh_i, hg_i] <;> omega
        · by_cases hj : l = j
          · subst l
            simp [inc2, Ne.symm hij, hh_j, hg_j] <;> omega
          · simp [inc2, hi, hj] <;> omega
      simp only [hdemand, List.map_cons, List.sum_cons] at hh ⊢
      omega
termination_by hs.length
decreasing_by simp <;> omega

theorem parity_demand (q e s h : Nat) (he : e ≤ 1) (hh : h ≤ 1)
    (H : 2*s+h ≤ 2*q+e) : s ≤ q ∧ (h=1 → e=0 → s+1≤q) := by omega

def extra (n r : Nat) (a : Bool) : Nat :=
  if r = n ∨ (r+1=n ∧ a=true) then 1 else 0

def ord (n q r : Nat) (a : Bool) := q + extra n r a

theorem parity_cases (n k q r : Nat) (a : Bool) (oddMin evenMin : Nat)
    (hn : 4 ≤ n) (hk : 1 ≤ k) (hr : r ≤ n)
    (ho : oddMin ≤ 1) (he : evenMin ≤ 1)
    (hord : ord n q r a = k-1)
    (hodd : 0<r → k ≤ q+1+oddMin)
    (heven : r<n → k ≤ q+evenMin)
    (hsmall : r+2<n → evenMin=0)
    (hlast : r=n-1 → evenMin=1) :
    (q+1=k ∧ (r=n-2 ∨ r=n-1)) ∨
    (q+2=k ∧ r=n ∧ oddMin=1) := by
  unfold ord extra at hord
  split at hord <;> rename_i hh
  · have hq : q+2=k := by omega
    have hfull : r=n := by
      by_cases H : r=n
      · exact H
      · have hx := heven (by omega)
        omega
    have hmin := hodd (by omega)
    exact Or.inr ⟨hq,hfull,by omega⟩
  · have hq : q+1=k := by omega
    have hnot : r≠n := by intro H; exact hh (Or.inl H)
    have hb : n-2≤r := by
      by_cases H : n-2≤r
      · exact H
      · have z := hsmall (by omega)
        have hx := heven (by omega)
        omega
    exact Or.inl ⟨hq,by omega⟩

theorem witness_label (n k q w c : Nat)
    (hn : 4≤n) (hq : q+1=k) (hc : c≤w) :
    2*k+n-3+c ≤ 2*q+n-1+w := by omega

theorem witness_pair (n k q w c : Nat)
    (hn : 4≤n) (hq : q+1=k) (hc : c+1≤w) :
    2*k+n-3+c ≤ 2*q+n-2+w := by omega

theorem witness_full (n k q w c : Nat)
    (hn : 4≤n) (hq : q+2=k) (hc : c+1≤w) :
    2*k+n-3+c ≤ 2*q+n+w := by omega

theorem free_slice_bound (n k q0 m t rho : Nat)
    (hn : 4≤n) (ht : m≤t) (hp : 1≤rho) (hk : q0+m<k) :
    2*q0+t*(n-2)+m+1 ≤ 2*k+t*(n-2+rho)-1 := by
  have hmul := Nat.mul_add t (n-2) rho
  omega

theorem proper_slice_bound (n k q0 m t rho h : Nat)
    (hn : 4≤n) (hp : 1≤rho) (ht : m≤t) (hh : 1≤h)
    (hq : q0+h=k) :
    2*q0+t*(n-2)+m*rho+h ≤ 2*k+t*(n-2+rho)-1 := by
  have hmul := Nat.mul_add t (n-2) rho
  have hm := Nat.mul_le_mul_right rho ht
  omega

theorem proper_slice_attain (n k q0 t rho : Nat)
    (hk : q0+1=k) :
    2*q0+t*(n-2)+t*rho+1 = 2*k+t*(n-2+rho)-1 := by
  rw [Nat.mul_add]
  omega

theorem four_block_profile (k t p : Nat) (hk : 1≤k) (ht : 1≤t) :
    2*(k-1)+6*t-(k-1) = k+6*t-1 ∧
    2*k+5*t-1 = 2*k+(5*t-1) ∧
    k+6*t+p-1 = k+(5*t+p-1)+t := by omega

#print axioms common_pair
#print axioms inc2_total
#print axioms normalize
#print axioms parity_demand
#print axioms parity_cases
#print axioms witness_label
#print axioms witness_pair
#print axioms witness_full
#print axioms free_slice_bound
#print axioms proper_slice_bound
#print axioms proper_slice_attain
#print axioms four_block_profile
end ComplementFour36
