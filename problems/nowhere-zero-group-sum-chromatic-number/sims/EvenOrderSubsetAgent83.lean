import Std

namespace EvenOrderSubset

def xsum (xs : List Nat) : Nat := xs.foldr (fun x a => x ^^^ a) 0

theorem xsum_append (xs ys : List Nat) :
    xsum (xs ++ ys) = xsum xs ^^^ xsum ys := by
  induction xs with
  | nil => simp [xsum]
  | cons a xs ih =>
    change a ^^^ xsum (xs ++ ys) = (a ^^^ xsum xs) ^^^ xsum ys
    rw [ih, Nat.xor_assoc]

def block (a : Nat) : List Nat := [4*a, 4*a+1, 4*a+2, 4*a+3]

theorem pair01 (a : Nat) : (4*a) ^^^ (4*a+1) = 1 := by
  have hd := Nat.xor_div_two_pow (a := 4*a) (b := 4*a+1) (n := 2)
  have hm := Nat.xor_mod_two_pow (a := 4*a) (b := 4*a+1) (n := 2)
  change ((4*a) ^^^ (4*a+1))/4 = (4*a/4) ^^^ ((4*a+1)/4) at hd
  change ((4*a) ^^^ (4*a+1))%4 = (4*a%4) ^^^ ((4*a+1)%4) at hm
  rw [show 4*a/4 = a by omega, show (4*a+1)/4 = a by omega, Nat.xor_self] at hd
  rw [show 4*a%4 = 0 by omega, show (4*a+1)%4 = 1 by omega, Nat.zero_xor] at hm
  omega

theorem pair23 (a : Nat) : (4*a+2) ^^^ (4*a+3) = 1 := by
  have hd := Nat.xor_div_two_pow (a := 4*a+2) (b := 4*a+3) (n := 2)
  have hm := Nat.xor_mod_two_pow (a := 4*a+2) (b := 4*a+3) (n := 2)
  change ((4*a+2) ^^^ (4*a+3))/4 = ((4*a+2)/4) ^^^ ((4*a+3)/4) at hd
  change ((4*a+2) ^^^ (4*a+3))%4 = ((4*a+2)%4) ^^^ ((4*a+3)%4) at hm
  rw [show (4*a+2)/4 = a by omega, show (4*a+3)/4 = a by omega, Nat.xor_self] at hd
  rw [show (4*a+2)%4 = 2 by omega, show (4*a+3)%4 = 3 by omega] at hm
  change ((4*a+2) ^^^ (4*a+3))%4 = 1 at hm
  omega

theorem block_sum (a : Nat) : xsum (block a) = 0 := by
  simp only [xsum, block, List.foldr_cons, List.foldr_nil, Nat.xor_zero]
  rw [pair23, <- Nat.xor_assoc, pair01, Nat.xor_self]

def blocks (a : Nat) : Nat -> List Nat
  | 0 => []
  | n+1 => block a ++ blocks (a+1) n

theorem blocks_sum (a n : Nat) : xsum (blocks a n) = 0 := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => simp [blocks, xsum_append, block_sum, ih]

theorem blocks_length (a n : Nat) : (blocks a n).length = 4*n := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => simp [blocks, block, ih]; omega


theorem block_bounds {a x : Nat} (hx : x ∈ block a) : 4*a ≤ x ∧ x < 4*(a+1) := by
  simp [block] at hx
  omega

theorem block_nodup (a : Nat) : (block a).Nodup := by
  simp [block, List.nodup_cons]

theorem blocks_bounds {a n x : Nat} (hx : x ∈ blocks a n) :
    4*a ≤ x ∧ x < 4*(a+n) := by
  induction n generalizing a with
  | zero => simp [blocks] at hx
  | succ n ih =>
    simp only [blocks, List.mem_append] at hx
    rcases hx with hx | hx
    · have hb := block_bounds hx; omega
    · have hb := ih hx; omega

theorem blocks_nodup (a n : Nat) : (blocks a n).Nodup := by
  induction n generalizing a with
  | zero => simp [blocks]
  | succ n ih =>
    rw [blocks, List.nodup_append]
    refine ⟨block_nodup a, ih (a+1), ?_⟩
    intro x hx y hy he
    subst y
    have hb := block_bounds hx
    have hs := blocks_bounds hy
    omega


/-- Extend a zero-xor prefix by disjoint consecutive four-element blocks. -/
theorem extend_blocks (B : List Nat) (a n h : Nat)
    (hB : B.Nodup) (hs : xsum B = 0)
    (hb : ∀ x ∈ B, x < 4*a) (he : 4*(a+n) ≤ h) :
    ∃ xs : List Nat, xs.Nodup ∧ xs.length = B.length+4*n ∧
      (∀ x ∈ xs, x < h) ∧ xsum xs = 0 := by
  refine ⟨B ++ blocks a n, ?_, ?_, ?_, ?_⟩
  · rw [List.nodup_append]
    refine ⟨hB, blocks_nodup a n, ?_⟩
    intro x hx y hy heq
    subst y
    have hb' := hb x hx
    have hc := blocks_bounds hy
    omega
  · simp [blocks_length]
  · intro x hx
    rw [List.mem_append] at hx
    rcases hx with hx | hx
    · have hb' := hb x hx; omega
    · have hc := blocks_bounds hx; omega
  · simp [xsum_append, hs, blocks_sum]

/-- In a consecutive universe of size divisible by four, every cardinality
    except two and the complement of two has a distinct zero-xor subset.
    In particular this covers every elementary 2-group of rank at least two. -/
theorem zero_xor_subset (h t : Nat) (hm : h % 4 = 0) (ht : t ≤ h)
    (ht2 : t ≠ 2) (htc : t+2 ≠ h) :
    ∃ xs : List Nat, xs.Nodup ∧ xs.length = t ∧
      (∀ x ∈ xs, x < h) ∧ xsum xs = 0 := by
  by_cases h0 : t % 4 = 0
  · obtain ⟨xs,hn,hl,hb,hs⟩ := extend_blocks [] 0 (t/4) h (by decide) (by decide)
      (by simp) (by omega)
    exact ⟨xs,hn,by simpa [List.length_nil] using (show xs.length = t by simp at hl; omega),hb,hs⟩
  by_cases h1 : t % 4 = 1
  · obtain ⟨xs,hn,hl,hb,hs⟩ := extend_blocks [0] 1 (t/4) h (by decide) (by decide)
      (by simp) (by omega)
    refine ⟨xs,hn,?_,hb,hs⟩
    simp at hl; omega
  by_cases h3 : t % 4 = 3
  · obtain ⟨xs,hn,hl,hb,hs⟩ := extend_blocks [1,2,3] 1 (t/4) h (by decide) (by decide)
      (by decide) (by omega)
    refine ⟨xs,hn,?_,hb,hs⟩
    simp at hl; omega
  have h2 : t % 4 = 2 := by omega
  have h6 : 6 ≤ t := by omega
  have hc : t+6 ≤ h := by omega
  obtain ⟨xs,hn,hl,hb,hs⟩ := extend_blocks [1,4,5,2,8,10] 3 ((t-6)/4) h
    (by decide) (by decide) (by decide) (by omega)
  refine ⟨xs,hn,?_,hb,hs⟩
  simp at hl; omega

#print axioms zero_xor_subset

end EvenOrderSubset
