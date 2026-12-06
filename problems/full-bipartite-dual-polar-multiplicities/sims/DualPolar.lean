import Std

/-!
A formal arithmetic core of the interval-moment inversion.
The geometric input (distance-regular intersection counts and
Fernández–Maleki–Miklavič–Monzillo's thin module theorem) is proved or
cited in the accompanying manuscript, not asserted as a Lean axiom.
-/
namespace DualPolar

def gb (q : Nat) : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => gb q n k + q^(k+1) * gb q n (k+1)

theorem gb_over (q n k : Nat) (h : n < k) : gb q n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp [gb, ih k (by omega), ih (k+1) (by omega)]

theorem gb_diag (q n : Nat) : gb q n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [gb, ih, gb_over q n (n+1) (by omega)]

def weight (D q i j r s : Nat) : Nat :=
  q^((j-i)*(D-s)) * gb q (j-r) (j-i) * gb q (s-i) (j-i)

theorem own_weight (D q i j : Nat) :
    weight D q i j i j = q^((j-i)*(D-j)) := by
  simp [weight, gb_diag]

def others (D i j : Nat) : List (Nat × Nat) :=
  ((List.range i).flatMap fun r =>
    (List.range (D-j+1)).map fun v => (r,j+v)) ++
  ((List.range (D-j)).map fun v => (i,j+v+1))

theorem others_larger {D i j r s : Nat}
    (hij : i ≤ j) (hj : j ≤ D) (h : (r,s) ∈ others D i j) :
    r ≤ s ∧ s ≤ D ∧ r+(D-s) < i+(D-j) := by
  simp only [others, List.mem_append, List.mem_flatMap, List.mem_map,
    List.mem_range, Prod.mk.injEq] at h
  rcases h with ⟨a, ha, b, hb, hr, hs⟩ | ⟨b, hb, hr, hs⟩
  · omega
  · omega

theorem map_sum_congr {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x = g x) :
    (xs.map f).sum = (xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : f x = g x := h x (by simp)
    have ht : ∀ y ∈ xs, f y = g y := by
      intro y hy
      exact h y (by simp [hy])
    simp [hx, ih ht]

def moment (D q i j : Nat) (M : Nat → Nat → Nat) : Nat :=
  M i j * weight D q i j i j +
    ((others D i j).map fun p => M p.1 p.2 * weight D q i j p.1 p.2).sum

theorem triangular_unique (D q : Nat) (hq : 0 < q)
    (M N : Nat → Nat → Nat)
    (hm : ∀ i j, i ≤ j → j ≤ D → moment D q i j M = moment D q i j N) :
    ∀ i j, i ≤ j → j ≤ D → M i j = N i j := by
  have H : ∀ a i j, i+(D-j) = a → i ≤ j → j ≤ D → M i j = N i j := by
    intro a
    induction a using Nat.strongRecOn with
    | ind a ih =>
      intro i j ha hij hj
      have hs :
        ((others D i j).map fun p => M p.1 p.2 * weight D q i j p.1 p.2).sum =
        ((others D i j).map fun p => N p.1 p.2 * weight D q i j p.1 p.2).sum := by
        apply map_sum_congr
        intro p hp
        obtain ⟨hrs, hsd, hl⟩ := others_larger hij hj hp
        rw [ih (p.1+(D-p.2)) (by omega) p.1 p.2 rfl hrs hsd]
      have he := hm i j hij hj
      simp only [moment, hs, own_weight] at he
      have he' : M i j * q^((j-i)*(D-j)) = N i j * q^((j-i)*(D-j)) := by omega
      exact Nat.eq_of_mul_eq_mul_right (Nat.pow_pos hq) he'
  intro i j hij hj
  exact H (i+(D-j)) i j rfl hij hj


def F (q E : Nat) : Nat → Nat
  | 0 => 1
  | 1 => E-1
  | n+2 => (E-1)*q^(n+1)*F q E (n+1) +
      E*q^n*(q^(n+1)-1)*F q E n

def mult (D q E r s : Nat) : Nat :=
  if r+s < D then 0 else
    let t := r+s-D
    let h := D-s
    gb q D t * F q E t *
      (gb q (D-t) h - if h = 0 then 0 else gb q (D-t) (h-1))

def layer (D q E i : Nat) : Nat :=
  gb q D i * E^i * q^(i*(i-1)/2)

def testMoment (D q E i j : Nat) : Prop :=
  moment D q i j (mult D q E) = layer D q E i * gb q (D-i) (j-i)

instance (D q E i j : Nat) : Decidable (testMoment D q E i j) :=
  inferInstanceAs (Decidable (_ = _))

theorem C3_2_moments :
    ∀ i j : Fin 4, i ≤ j → testMoment 3 2 2 i.val j.val := by decide

theorem Hermitian3_4_moments :
    ∀ i j : Fin 4, i ≤ j → testMoment 3 4 2 i.val j.val := by decide

def spectrumMult (D q E ell : Nat) : Nat :=
  let k := min ell (2*D-ell)
  ((List.range (k+1)).map fun t =>
    if (k-t)%2 = 0 then gb q D t * F q E t * gb q (D-t) ((k-t)/2)
    else 0).sum

theorem C3_2_spectrum :
    (List.range 7).map (spectrumMult 3 2 2) = [1,7,35,49,35,7,1] := by decide

theorem Hermitian3_4_spectrum :
    (List.range 7).map (spectrumMult 3 4 2) = [1,21,231,385,231,21,1] := by decide

#print axioms triangular_unique
#print axioms C3_2_moments
#print axioms Hermitian3_4_moments
#print axioms C3_2_spectrum
#print axioms Hermitian3_4_spectrum

end DualPolar
