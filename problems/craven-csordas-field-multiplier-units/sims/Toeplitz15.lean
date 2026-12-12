import Std

namespace Toeplitz15

def dot : List Int → List Int → Int
  | a :: as, b :: bs => a*b + dot as bs
  | _, _ => 0

-- Moving the smaller head value to the earlier (smaller) weight strictly improves the score.
theorem swap_gain (s u v : List Int) (a b c : Int)
    (hlen : u.length < s.length) (hgt : ∀ x ∈ s, c < x) (hab : a < b) :
    c*b + dot s (u ++ a::v) < c*a + dot s (u ++ b::v) := by
  induction u generalizing s with
  | nil =>
    cases s with
    | nil => simp at hlen
    | cons x xs =>
      have hx : c < x := hgt x (by simp)
      have hp : 0 < (x-c)*(b-a) := Int.mul_pos (by omega) (by omega)
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at hp
      simp only [List.nil_append, dot]
      omega
  | cons y ys ih =>
    cases s with
    | nil => simp at hlen
    | cons x xs =>
      have hh : ys.length < xs.length := by simpa using hlen
      have hg : ∀ z ∈ xs, c < z := fun z hz => hgt z (by simp [hz])
      have h := ih xs hh hg
      simp only [List.cons_append, dot]
      omega

-- Strict rearrangement for any two increasing integer lists and any permutation of one of them.
theorem strict_rearrangement (s q p : List Int)
    (hs : s.Pairwise (· < ·)) (hq : q.Pairwise (· < ·))
    (hp : p.Perm q) (hlen : s.length = q.length) :
    dot s p ≤ dot s q ∧ (dot s p = dot s q → p = q) := by
  induction s generalizing q p with
  | nil =>
    have hq0 : q = [] := List.eq_nil_of_length_eq_zero (by simpa using hlen.symm)
    subst q
    have hp0 : p = [] := hp.eq_nil
    subst p
    simp [dot]
  | cons c cs ih =>
    cases q with
    | nil => simp at hlen
    | cons a as =>
      cases p with
      | nil => exact False.elim (List.not_perm_nil_cons a as hp)
      | cons b bs =>
        have hcs := (List.pairwise_cons.mp hs).2
        have has := (List.pairwise_cons.mp hq).2
        have hca := (List.pairwise_cons.mp hs).1
        have haa := (List.pairwise_cons.mp hq).1
        have hl : cs.length = as.length := by simpa using hlen
        by_cases hab : b = a
        · subst b
          have pp := hp.cons_inv
          have h := ih as bs hcs has pp hl
          simp only [dot, List.cons.injEq, true_and]
          constructor
          · omega
          · intro he
            apply h.2
            omega
        · have hbmem : b ∈ a::as := hp.mem_iff.mp (by simp)
          have hbm : b ∈ as := (List.mem_cons.mp hbmem).resolve_left hab
          have hlt : a < b := haa b hbm
          have hamem : a ∈ b::bs := hp.mem_iff.mpr (by simp)
          have ham : a ∈ bs := (List.mem_cons.mp hamem).resolve_left (Ne.symm hab)
          obtain ⟨u,v,huv⟩ := List.mem_iff_append.mp ham
          subst bs
          have hlp : u.length < cs.length := by
            have h := hp.length_eq
            simp at h
            omega
          have hswap := swap_gain cs u v a b c hlp hca hlt
          have hp' : (a :: (u ++ b::v)).Perm (b :: (u ++ a::v)) :=
            (List.Perm.cons a List.perm_middle).trans
              ((List.Perm.swap b a (u++v)).trans (List.Perm.cons b List.perm_middle.symm))
          have hpt : (u ++ b::v).Perm as := (hp'.trans hp).cons_inv
          have h := ih as (u ++ b::v) hcs has hpt hl
          simp only [dot]
          constructor
          · omega
          · intro he
            omega

-- Convex cost distinguishes the identity determinant monomial from every other term.
def squares : List Int → Int
  | [] => 0
  | x :: xs => x*x + squares xs

def cost : List Int → List Int → Int
  | a :: as, b :: bs => (a-b)*(a-b) + cost as bs
  | _, _ => 0

theorem squares_perm {p q : List Int} (h : p.Perm q) : squares p = squares q := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp only [squares, ih]
  | swap x y l => simp only [squares]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem cost_dot (s p : List Int) (hlen : s.length = p.length) :
    cost s p = squares s + squares p - 2 * dot s p := by
  induction s generalizing p with
  | nil =>
    have hp : p = [] := List.eq_nil_of_length_eq_zero (by simpa using hlen.symm)
    subst p
    rfl
  | cons a as ih =>
    cases p with
    | nil => simp at hlen
    | cons b bs =>
      have h := ih bs (by simpa using hlen)
      simp only [cost, squares, dot, h, Int.sub_mul, Int.mul_sub, Int.mul_comm b a]
      omega

theorem unique_min_cost (s q p : List Int)
    (hs : s.Pairwise (· < ·)) (hq : q.Pairwise (· < ·))
    (hp : p.Perm q) (hlen : s.length = q.length) (hne : p ≠ q) :
    cost s q < cost s p := by
  have h := strict_rearrangement s q p hs hq hp hlen
  have hd : dot s p < dot s q := by
    have hn : dot s p ≠ dot s q := fun he => hne (h.2 he)
    omega
  rw [cost_dot s q hlen, cost_dot s p (hlen.trans hp.length_eq.symm), squares_perm hp]
  omega

-- The diagonal coefficient indices s_i-i are all in [0,n+1-r].
theorem lower_index (s : List Nat) (hs : s.Pairwise (· < ·))
    (a i : Nat) (ha : ∀ x ∈ s, a ≤ x) (hi : i < s.length) :
    a+i ≤ s[i] := by
  induction s generalizing a i with
  | nil => simp at hi
  | cons x xs ih =>
    have hx : a ≤ x := ha x (by simp)
    cases i with
    | zero => simpa using hx
    | succ i =>
      have ht : ∀ y ∈ xs, a+1 ≤ y := by
        intro y hy
        have hh := (List.pairwise_cons.mp hs).1 y hy
        omega
      have hh := ih (List.pairwise_cons.mp hs).2 (a+1) i ht (by simpa using hi)
      simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hh

theorem upper_index (s : List Nat) (hs : s.Pairwise (· < ·))
    (n i : Nat) (hn : ∀ x ∈ s, x ≤ n) (hi : i < s.length) :
    s[i] + (s.length-1-i) ≤ n := by
  induction s generalizing i with
  | nil => simp at hi
  | cons x xs ih =>
    cases i with
    | zero =>
      have hxn : x ≤ n := hn x (by simp)
      cases xs with
      | nil => simpa using hxn
      | cons y ys =>
        have hxy : x < y := (List.pairwise_cons.mp hs).1 y (by simp)
        have hh := ih (List.pairwise_cons.mp hs).2 0 (fun z hz => hn z (by simp [hz])) (by simp)
        simp at hh ⊢
        omega
    | succ i =>
      have hh := ih (List.pairwise_cons.mp hs).2 i (fun z hz => hn z (by simp [hz])) (by simpa using hi)
      simp only [List.getElem_cons_succ, List.length_cons]
      simpa [Nat.sub_sub, Nat.add_comm] using hh

theorem diagonal_index (s : List Nat) (hs : s.Pairwise (· < ·))
    (n i : Nat) (hn : ∀ x ∈ s, x ≤ n) (hi : i < s.length) :
    i ≤ s[i] ∧ s[i]-i ≤ n+1-s.length := by
  have hl := lower_index s hs 0 i (fun _ _ => Nat.zero_le _) hi
  have hu := upper_index s hs n i hn hi
  constructor <;> omega

#print axioms swap_gain
#print axioms strict_rearrangement
#print axioms squares_perm
#print axioms cost_dot
#print axioms unique_min_cost
#print axioms lower_index
#print axioms upper_index
#print axioms diagonal_index
end Toeplitz15
