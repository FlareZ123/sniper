import ComparisonBoundary54
set_option autoImplicit false
set_option warningAsError true

namespace ComparisonGrid

def BAt {l : Nat} (j : Fin (l+1)) (x y : Point l) : Prop :=
  x 0 = y 0 ∧ 0 < j.val ∧
  (∀ i : Fin (l+1), 0 < i.val → i.val < j.val → y i < x i) ∧
  x j < y j ∧ (∀ i : Fin (l+1), j.val < i.val → x i = y i)

theorem b_at_irrefl {l : Nat} (j : Fin (l+1)) (x : Point l) :
    ¬ BAt j x x := by
  rintro ⟨_, _, _, h, _⟩
  omega

theorem b_at_trans {l : Nat} {j : Fin (l+1)} {x y z : Point l}
    (hxy : BAt j x y) (hyz : BAt j y z) : BAt j x z := by
  obtain ⟨h0, hj0, hlo, hj, hhi⟩ := hxy
  obtain ⟨h0', _, hlo', hj', hhi'⟩ := hyz
  exact ⟨h0.trans h0', hj0,
    fun i hi hij => Nat.lt_trans (hlo' i hi hij) (hlo i hi hij),
    Nat.lt_trans hj hj', fun i hi => (hhi i hi).trans (hhi' i hi)⟩

theorem b_at_level {l : Nat} {j : Fin (l+1)} {x y : Point l}
    (h : BAt j x y) :
    x 0 = y 0 ∧ x j < y j ∧
      ∀ i : Fin (l+1), j.val < i.val → x i = y i :=
  ⟨h.1, h.2.2.2.1, h.2.2.2.2⟩

def WithoutB {l : Nat} (k : Fin (l+1)) (x y : Point l) : Prop :=
  AEdge x y ∨ ∃ j : Fin (l+1), j ≠ k ∧ BAt j x y

theorem without_b_step {l : Nat} {k : Fin (l+1)} {x y : Point l}
    (hk : 0 < k.val) (h : WithoutB k x y) :
    y k ≤ x k ∧ (y k < x k ∨ TailLT x y) := by
  rcases h with ha | ⟨j, hne, h0, hj0, hlo, hj, hhi⟩
  · have hs := ha.2 k hk
    exact ⟨Nat.le_of_lt hs, Or.inl hs⟩
  · have hval : j.val ≠ k.val := fun he => hne (Fin.ext he)
    have hle : y k ≤ x k := by
      by_cases hjk : j.val < k.val
      · exact Nat.le_of_eq (hhi k hjk).symm
      · exact Nat.le_of_lt (hlo k hk (by omega))
    exact ⟨hle, Or.inr ⟨j, hj0, hj, hhi⟩⟩

theorem without_b_walk {l : Nat} {k : Fin (l+1)} {x y : Point l}
    (hk : 0 < k.val) (h : Walk (WithoutB k) x y) :
    y k ≤ x k ∧ (y k < x k ∨ TailLT x y) := by
  induction h with
  | step h => exact without_b_step hk h
  | cons h _ ih =>
    obtain ⟨h1, h1'⟩ := without_b_step hk h
    obtain ⟨h2, h2'⟩ := ih
    refine ⟨Nat.le_trans h2 h1, ?_⟩
    rcases h1' with hs | ht
    · exact Or.inl (Nat.lt_of_le_of_lt h2 hs)
    · rcases h2' with hs | ht'
      · exact Or.inl (Nat.lt_of_lt_of_le hs h1)
      · exact Or.inr (tail_trans ht ht')

theorem without_b_no_cycle {l : Nat} (k : Fin (l+1))
    (hk : 0 < k.val) (x : Point l) :
    ¬ Walk (WithoutB k) x x := by
  intro h
  rcases (without_b_walk hk h).2 with hs | ht
  · omega
  · exact tail_irrefl x ht

theorem b_only_no_cycle {l : Nat} (x : Point l) : ¬ Walk BEdge x x := by
  have aux {a b : Point l} (h : Walk BEdge a b) : TailLT a b := by
    induction h with
    | step h =>
      obtain ⟨_, j, hj0, _, hj, hhi⟩ := h
      exact ⟨j, hj0, hj, hhi⟩
    | cons h _ ih =>
      obtain ⟨_, j, hj0, _, hj, hhi⟩ := h
      exact tail_trans ⟨j, hj0, hj, hhi⟩ ih
  intro h
  exact tail_irrefl x (aux h)

end ComparisonGrid

#print axioms ComparisonGrid.b_at_trans
#print axioms ComparisonGrid.b_at_level
#print axioms ComparisonGrid.without_b_no_cycle
#print axioms ComparisonGrid.b_only_no_cycle

set_option linter.unusedSimpArgs false

namespace HierarchyCounts

theorem amgm4 (a b : Nat) : 4 * (a*b) ≤ (a+b)*(a+b) := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm d a]
    omega
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_comm d b]
    omega

theorem cauchy_step (r x y a b c d : Nat)
    (hx : x*x ≤ r*(a*b)) (hy : y*y ≤ r*(c*d)) :
    (x+y)*(x+y) ≤ r*((a+c)*(b+d)) := by
  have hp := Nat.mul_le_mul hx hy
  have ham := Nat.mul_le_mul_left (r*r) (amgm4 (a*d) (c*b))
  have hs : (2*(x*y))*(2*(x*y)) ≤ (r*(a*d+c*b))*(r*(a*d+c*b)) := by
    calc
      (2*(x*y))*(2*(x*y)) = 4*((x*x)*(y*y)) := by
        simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
      _ ≤ 4*((r*(a*b))*(r*(c*d))) := Nat.mul_le_mul_left 4 hp
      _ = (r*r)*(4*((a*d)*(c*b))) := by
        simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
      _ ≤ (r*r)*((a*d+c*b)*(a*d+c*b)) := ham
      _ = (r*(a*d+c*b))*(r*(a*d+c*b)) := by
        simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
  have hc := Nat.mul_self_le_mul_self_iff.mp hs
  calc
    (x+y)*(x+y) = x*x + y*y + 2*(x*y) := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_comm y x]
      omega
    _ ≤ r*(a*b) + r*(c*d) + r*(a*d+c*b) :=
      Nat.add_le_add (Nat.add_le_add hx hy) hc
    _ = r*((a+c)*(b+d)) := by
      simp only [Nat.mul_add, Nat.add_mul]
      omega

structure Layer where
  size : Nat
  c2 : Nat
  c3 : Nat

def total (ls : List Layer) := (ls.map Layer.size).sum
def count2 (ls : List Layer) := (ls.map Layer.c2).sum
def count3 (ls : List Layer) := (ls.map Layer.c3).sum

theorem list_cauchy (r : Nat) (ls : List Layer)
    (h : ∀ l ∈ ls, l.size*l.size ≤ r*(l.c2*l.c3)) :
    total ls * total ls ≤ r*(count2 ls*count3 ls) := by
  induction ls with
  | nil => simp [total, count2, count3]
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun l hl => h l (by simp [hl]))
    simpa [total, count2, count3] using
      cauchy_step r a.size (total t) a.c2 a.c3 (count2 t) (count3 t) ha ht

theorem layer_count_bound (r : Nat) (ls : List Layer)
    (hsize : ∀ l ∈ ls, l.size ≤ r)
    (hcross : ∀ l ∈ ls, l.size ≤ l.c2*l.c3)
    (h2 : count2 ls ≤ r) (h3 : count3 ls ≤ r) :
    total ls ^ 2 ≤ r ^ 3 := by
  have hs := list_cauchy r ls
    (fun l hl => Nat.mul_le_mul (hsize l hl) (hcross l hl))
  calc
    total ls ^ 2 = total ls * total ls := Nat.pow_two _
    _ ≤ r*(count2 ls*count3 ls) := hs
    _ ≤ r*(r*r) := Nat.mul_le_mul_left r (Nat.mul_le_mul h2 h3)
    _ = r^3 := by simp [Nat.pow_succ, Nat.mul_assoc]

end HierarchyCounts

#print axioms HierarchyCounts.cauchy_step
#print axioms HierarchyCounts.layer_count_bound
