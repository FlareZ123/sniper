import Std

namespace PairCounts

abbrev Bits := Bool × Bool

def xor (p q : Bits) : Bits := (Bool.xor p.1 q.1, Bool.xor p.2 q.2)

def zero : Bits := (false,false)

def outputs : List Bits → List Bits
  | [] => [zero]
  | p :: ps => outputs ps ++ (outputs ps).map (xor p)

def cnt (l : List Bits) (p : Bits) : Nat := l.countP (fun q => q == p)

theorem xor_cancel (p q r : Bits) : (xor p q == r) = (q == xor p r) := by
  rcases p with ⟨p1,p2⟩
  rcases q with ⟨q1,q2⟩
  rcases r with ⟨r1,r2⟩
  cases p1 <;> cases p2 <;> cases q1 <;> cases q2 <;> cases r1 <;> cases r2 <;> decide

theorem count_step (p q : Bits) (l : List Bits) :
    cnt (outputs (p::l)) q = cnt (outputs l) q + cnt (outputs l) (xor p q) := by
  simp only [outputs, cnt]
  rw [List.countP_append, List.countP_map]
  congr 1
  apply congrArg (fun f => List.countP f (outputs l))
  funext x
  exact xor_cancel p x q

theorem count_swap (p q r : Bits) (l : List Bits) :
    cnt (outputs (p::q::l)) r = cnt (outputs (q::p::l)) r := by
  repeat rw [count_step]
  rcases p with ⟨p1,p2⟩
  rcases q with ⟨q1,q2⟩
  rcases r with ⟨r1,r2⟩
  cases p1 <;> cases p2 <;> cases q1 <;> cases q2 <;> cases r1 <;> cases r2 <;>
    simp [xor, Bool.xor] <;> omega

def uniform (l : List Bits) : Prop := ∀ p q : Bits, cnt (outputs l) p = cnt (outputs l) q

theorem two_uniform (p q : Bits) (l : List Bits)
    (hp : p ≠ zero) (hq : q ≠ zero) (hne : p ≠ q) : uniform (p::q::l) := by
  intro r s
  repeat rw [count_step]
  rcases p with ⟨p1,p2⟩
  rcases q with ⟨q1,q2⟩
  rcases r with ⟨r1,r2⟩
  rcases s with ⟨s1,s2⟩
  cases p1 <;> cases p2 <;> cases q1 <;> cases q2 <;> cases r1 <;> cases r2 <;>
    cases s1 <;> cases s2 <;> simp [zero, xor, Bool.xor] at hp hq hne ⊢ <;> omega

theorem uniform_cons (p : Bits) (l : List Bits) (h : uniform l) : uniform (p::l) := by
  intro r s
  rw [count_step, count_step, h r s, h (xor p r) (xor p s)]

theorem move_front (pre tail : List Bits) (p r : Bits) :
    cnt (outputs (pre ++ p :: tail)) r = cnt (outputs (p :: (pre ++ tail))) r := by
  induction pre generalizing r with
  | nil => rfl
  | cons q qs ih =>
    simp only [List.cons_append]
    rw [count_step q r, ih r, ih (xor q r)]
    rw [← count_step q r]
    exact count_swap q p r (qs ++ tail)

theorem uniform_of_two (l : List Bits) (p q : Bits)
    (hp : p ≠ zero) (hq : q ≠ zero) (hne : p ≠ q)
    (hpl : p ∈ l) (hql : q ∈ l) : uniform l := by
  rcases List.mem_iff_append.mp hpl with ⟨pre,tail,hl⟩
  subst l
  have hqrest : q ∈ pre ++ tail := by
    rw [List.mem_append] at hql ⊢
    rcases hql with h | h
    · exact Or.inl h
    · rw [List.mem_cons] at h
      rcases h with heq | hm
      · exact False.elim (hne heq.symm)
      · exact Or.inr hm
  rcases List.mem_iff_append.mp hqrest with ⟨pre2,tail2,hrest⟩
  intro r s
  rw [move_front pre tail p r, move_front pre tail p s]
  rw [count_step, count_step]
  rw [hrest]
  rw [move_front pre2 tail2 q r, move_front pre2 tail2 q (xor p r),
      move_front pre2 tail2 q s, move_front pre2 tail2 q (xor p s)]
  rw [← count_step, ← count_step]
  exact two_uniform p q (pre2 ++ tail2) hp hq hne r s

theorem output_length (l : List Bits) : (outputs l).length = 2^l.length := by
  induction l with
  | nil => rfl
  | cons p ps ih =>
    simp [outputs, ih, Nat.pow_succ, Nat.mul_two]

theorem count_total (l : List Bits) :
    cnt l (false,false) + cnt l (false,true) + cnt l (true,false) + cnt l (true,true) = l.length := by
  induction l with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨p1,p2⟩
    cases p1 <;> cases p2 <;> simp [cnt] at ih ⊢ <;> omega

theorem exact_count (l : List Bits) (p q r : Bits)
    (hp : p ≠ zero) (hq : q ≠ zero) (hne : p ≠ q)
    (hpl : p ∈ l) (hql : q ∈ l) (hlen : 2 ≤ l.length) :
    cnt (outputs l) r = 2^(l.length-2) := by
  have hu := uniform_of_two l p q hp hq hne hpl hql
  have ht := count_total (outputs l)
  rw [output_length] at ht
  rw [hu (false,false) r, hu (false,true) r, hu (true,false) r, hu (true,true) r] at ht
  have hh : l.length = l.length-2+2 := by omega
  conv at ht => rhs; rw [hh, Nat.pow_add]; simp
  omega

#print axioms count_step
#print axioms uniform_of_two
#print axioms exact_count
end PairCounts
