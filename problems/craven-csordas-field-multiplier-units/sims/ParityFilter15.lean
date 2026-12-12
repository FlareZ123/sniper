import Std

namespace ParityFilter15

theorem odd_partition (r a b : Nat) (hr : r % 2 = 1) (hab : a+b=r)
    (ha : 0<a) (hb : 0<b) :
    (a<r ∧ a%2=1) ∨ (b<r ∧ b%2=1) := by omega

theorem sum_zero_of_all (xs : List Nat) (f : Nat → Int)
    (h : ∀ i ∈ xs, f i = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h a (by simp), ih (by intro i hi; exact h i (by simp [hi]))]
    simp

theorem intermediate_zero (u v : Nat → Nat → Int) (i j : Nat)
    (hij : i<j) (hodd : (j-i)%2=1)
    (hU : ∀ a b, a ≤ b → b-a<j-i → (b-a)%2=1 → u a b=0)
    (hV : ∀ a b, a ≤ b → b-a<j-i → (b-a)%2=1 → v a b=0) :
    ((List.range' (i+1) (j-i-1)).map (fun k => u i k * v k j)).sum=0 := by
  apply sum_zero_of_all
  intro k hk
  rw [List.mem_range'] at hk
  have hik : i<k := by omega
  have hkj : k<j := by omega
  have h : (k-i<j-i ∧ (k-i)%2=1) ∨ (j-k<j-i ∧ (j-k)%2=1) :=
    odd_partition (j-i) (k-i) (j-k) hodd (by omega) (by omega) (by omega)
  rcases h with h | h
  · rw [hU i k (by omega) h.1 h.2, Int.zero_mul]
  · rw [hV k j (by omega) h.1 h.2, Int.mul_zero]

theorem odd_gap_add (u v : Nat → Nat → Int) (i j : Nat)
    (hij : i<j) (hodd : (j-i)%2=1)
    (hU : ∀ a b, a ≤ b → b-a<j-i → (b-a)%2=1 → u a b=0)
    (hV : ∀ a b, a ≤ b → b-a<j-i → (b-a)%2=1 → v a b=0)
    (hu : u i i=1) (hv : v j j=1) :
    u i i * v i j + ((List.range' (i+1) (j-i-1)).map (fun k => u i k * v k j)).sum + u i j * v j j = u i j + v i j := by
  rw [intermediate_zero u v i j hij hodd hU hV, hu, hv]
  omega

theorem variance_identity (j A B m c : Int) :
    (j-1)*(A*m)^2-B*c = B*((j-1)*m^2-c)+(j-1)*(A^2-B)*m^2 := by grind

#eval (List.range' 3 4)
#print axioms odd_partition
#print axioms intermediate_zero
#print axioms odd_gap_add
#print axioms variance_identity
end ParityFilter15
