import Std

namespace ProperSplit18

-- A finite modular character, represented by arbitrary integer lifts.
def annihilates (allowed : Nat → Nat → Prop) (s : Nat → Int) (t : Int) (n : Nat) : Prop :=
  ∀ i j, i < n → j < n → i ≠ j → allowed i j → (s i + s j + t) % 6 = 0

-- Deleting all edges internal to a fixed exceptional vertex set leaves three
-- exterior anchors; each anchor can compare the character values of any two
-- distinct vertices. The statement only uses allowed edges, not a random model.
theorem kernel_uniform (n a b c : Nat) (s : Nat → Int) (t : Int)
    (allowed : Nat → Nat → Prop)
    (ha : a < n) (hb : b < n) (hc : c < n)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hallowed : ∀ i j, i < n → j < n → i ≠ j →
      (j = a ∨ j = b ∨ j = c) → allowed i j)
    (hk : annihilates allowed s t n) :
    ∀ i, i < n → s i % 6 = s a % 6 := by
  intro i hi
  have compare (x y z : Nat) (hx : x < n) (hy : y < n) (hz : z < n)
      (hxz : x ≠ z) (hyz : y ≠ z) (hz' : z = a ∨ z = b ∨ z = c) :
      s x % 6 = s y % 6 := by
    have h1 := hk x z hx hz hxz (hallowed x z hx hz hxz hz')
    have h2 := hk y z hy hz hyz (hallowed y z hy hz hyz hz')
    omega
  by_cases hib : i = b
  · exact compare i a c hi ha hc (by omega) hac (Or.inr (Or.inr rfl))
  · exact compare i a b hi ha hb hib hab (Or.inr (Or.inl rfl))

theorem kernel_t (n a b : Nat) (s : Nat → Int) (t : Int)
    (allowed : Nat → Nat → Prop) (ha : a < n) (hb : b < n) (hab : a ≠ b)
    (he : allowed a b) (hk : annihilates allowed s t n)
    (hu : s b % 6 = s a % 6) : t % 6 = (-2 * s a) % 6 := by
  have h := hk a b ha hb hab he
  omega

theorem uniform_annihilates (n : Nat) (s : Nat → Int) (t u : Int)
    (allowed : Nat → Nat → Prop) (hs : ∀ i, i < n → s i % 6 = u % 6)
    (ht : t % 6 = (-2*u) % 6) : annihilates allowed s t n := by
  intro i j hi hj _ _
  have h1 := hs i hi
  have h2 := hs j hj
  omega

-- One fixed K5 suffices precisely in the exceptional congruence class. K8
-- is an alternate remainder when weight on five-point lines vanishes.
theorem triangular_mod3 (n N : Nat) (hN : 2*N = n*(n-1)) :
    (N % 3 = 1 ↔ n % 3 = 2) ∧ (N % 3 = 0 ∨ N % 3 = 1) := by
  have h : (2*N) % 3 = (n*(n-1)) % 3 := congrArg (· % 3) hN
  rw [Nat.mul_mod n (n-1) 3] at h
  rw [Nat.mul_mod 2 N 3] at h
  by_cases hn : n = 0
  · subst n; simp at hN; omega
  · have hh : (n-1) % 3 = (n+2) % 3 := by omega
    rw [hh] at h
    have hh2 : (n+2) % 3 = ((n%3)+2)%3 := by omega
    rw [hh2] at h
    have h0 : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by omega
    rcases h0 with h0|h0|h0 <;> rw [h0] at h <;> omega

theorem remainder_five (N : Nat) (hN : N % 3 = 1) (hsize : 10 ≤ N) : (N-10) % 3 = 0 := by omega

theorem remainder_eight (N : Nat) (hN : N % 3 = 1) (hsize : 28 ≤ N) : (N-28) % 3 = 0 := by omega

theorem residue_compatible (oddCount : Nat) (h : oddCount % 2 = 0) : (3*oddCount) % 6 = 0 := by omega

-- Simultaneous K3/K4 divisibility, expressed with exact complement counts.
theorem split_edges (total blue : Nat) (h : total % 3 = 0)
    (hb : blue % 6 = 0) (hle : blue ≤ total) :
    blue % 6 = 0 ∧ (total-blue) % 3 = 0 := by omega

theorem split_degree (total blue : Nat) (hle : blue ≤ total)
    (hb : blue % 6 = if total % 2 = 0 then 0 else 3) :
    blue % 3 = 0 ∧ (total-blue) % 2 = 0 := by
  split at hb <;> omega

-- Deleting a q-clique preserves both divisibility conditions, in the two
-- exact cases used by the theorem. No hypothesis about typicality is encoded.
theorem remove_tri_edges (m : Nat) (h : m % 3 = 0) (hle : 3 ≤ m) : (m-3)%3=0 := by omega
theorem remove_tri_degree (d : Nat) (h : d%2=0) (hle : 2 ≤ d) : (d-2)%2=0 := by omega
theorem remove_tet_edges (m : Nat) (h : m%6=0) (hle : 6 ≤ m) : (m-6)%6=0 := by omega
theorem remove_tet_degree (d : Nat) (h : d%3=0) (hle : 3 ≤ d) : (d-3)%3=0 := by omega

-- Alternative deterministic repair: lift all residual degrees into [6,17]
-- with the exact total-degree congruence mod 12. This is the arithmetic core
-- of applying Erdos-Gallai to the reserve graph, not the graph theorem itself.
theorem reserve_sum_lift (S e : Nat) (h : S%6=(2*e)%6) :
    S%12=(2*e)%12 ∨ (S+6)%12=(2*e)%12 := by omega

theorem sum_map_lift (rs : List Nat) : (rs.map (fun x => 6+x)).sum % 6 = rs.sum % 6 := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    simp only [List.map_cons, List.sum_cons]
    omega

theorem reserve_lifts (r : Nat) (rs : List Nat) (e : Nat)
    (hr : r < 6) (hrs : ∀ x ∈ rs, x < 6)
    (h : (r+rs.sum)%6 = (2*e)%6) :
    ∃ d : Nat, 6 ≤ d ∧ d ≤ 17 ∧ d%6=r ∧
      (d+(rs.map (fun x => 6+x)).sum)%12=(2*e)%12 ∧
      (∀ x ∈ rs.map (fun x => 6+x), 6 ≤ x ∧ x ≤ 17) := by
  let S := 6+r+(rs.map (fun x => 6+x)).sum
  have hS : S%6=(2*e)%6 := by
    have H := sum_map_lift rs
    dsimp [S]
    omega
  have hall : ∀ x ∈ rs.map (fun x => 6+x), 6 ≤ x ∧ x ≤ 17 := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    have hy' := hrs y hy
    omega
  rcases reserve_sum_lift S e hS with h1|h2
  · exact ⟨6+r, by omega, by omega, by omega, h1, hall⟩
  · refine ⟨12+r, by omega, by omega, by omega, ?_, hall⟩
    dsimp [S] at h2
    omega

-- The three elementary numeric bounds used by the Erdos-Gallai argument
-- for s >= 70 and target degrees in [6,17].
theorem eg_small (s k : Nat) (hs : 70 ≤ s) (hk : k < 6) :
    17*k ≤ (s-k)*k := by
  exact Nat.mul_le_mul_right k (by omega)

theorem eg_middle (s k : Nat) (hs : 70 ≤ s) (hk : k ≤ 17) :
    17*k ≤ 6*(s-k) := by omega

theorem eg_large (k : Nat) (hk : 18 ≤ k) : 17*k ≤ k*(k-1) := by
  rw [Nat.mul_comm 17 k]
  exact Nat.mul_le_mul_left k (by omega)

theorem half_sum_residue (D e E : Nat) (hD : D=2*E)
    (h : D%12=(2*e)%12) : E%6=e%6 := by omega

#print axioms reserve_sum_lift
#print axioms sum_map_lift
#print axioms reserve_lifts
#print axioms eg_small
#print axioms eg_middle
#print axioms eg_large
#print axioms half_sum_residue
#print axioms kernel_uniform
#print axioms kernel_t
#print axioms uniform_annihilates
#print axioms triangular_mod3
#print axioms remainder_five
#print axioms remainder_eight
#print axioms residue_compatible
#print axioms split_edges
#print axioms split_degree
#print axioms remove_tri_edges
#print axioms remove_tri_degree
#print axioms remove_tet_edges
#print axioms remove_tet_degree
end ProperSplit18
