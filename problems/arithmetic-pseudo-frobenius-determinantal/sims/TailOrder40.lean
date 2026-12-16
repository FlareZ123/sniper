import Std
namespace TailOrder40
-- The hypotheses express the first adjacency and the no-hole property.
theorem first_tail_block (H : Nat → Prop) (s a t : Nat)
    (hs : H s) (hsa : H (s+a))
    (hb : H (s+(t+1)*a))
    (fill : ∀ x d j : Nat, H x → H (x+d*a) → d≤t → j≤d → H (x+j*a)) :
    ∀ j : Nat, j≤t+1 → H (s+j*a) := by
  intro j hj
  cases j with
  | zero => simpa using hs
  | succ k =>
    have he : s+a+t*a=s+(t+1)*a := by rw [Nat.add_mul]; omega
    have hb' : H (s+a+t*a) := he ▸ hb
    have hk : k≤t := by omega
    have hh := fill (s+a) t k hsa hb' (Nat.le_refl _) hk
    have he' : s+a+k*a=s+(k+1)*a := by rw [Nat.add_mul]; omega
    exact he' ▸ hh

-- A factor shared by two early elements contradicts first adjacency.
theorem disjoint_early_supports (H : Nat → Prop) (s a t m i j g : Nat)
    (ha : 0<a) (hij : i<j) (hjt : j≤t) (hmg : m≤g)
    (hlarge : t*a<m)
    (first : ∀ z, H z → H (z+a) → s≤z)
    (fill : ∀ x d k : Nat, H x → H (x+d*a) → d≤t → k≤d → H (x+k*a))
    (hdiv : g≤s+i*a) (h1 : H (s+i*a-g)) (h2 : H (s+j*a-g)) : False := by
  have him : i*a≤t*a := Nat.mul_le_mul_right a (by omega)
  have hji : i*a≤j*a := Nat.mul_le_mul_right a (Nat.le_of_lt hij)
  have he : (s+i*a-g)+(j-i)*a=s+j*a-g := by
    rw [Nat.sub_mul]; omega
  have h2' : H ((s+i*a-g)+(j-i)*a) := he ▸ h2
  have h3 := fill (s+i*a-g) (j-i) 1 h1 h2' (by omega) (by omega)
  have h4 : H ((s+i*a-g)+a) := by simpa using h3
  have hh := first (s+i*a-g) h1 h4
  omega

-- A member of the alpha-subgroup before the first block must have
-- remainder zero modulo the block length (assuming its earlier block
-- multiple and no-hole).
theorem earlier_subgroup_multiple (H : Nat → Prop) (s a t k j : Nat)
    (hj : 0<j ∧ j≤t)
    (hbase : H (k*((t+1)*a))) (hx : H (k*((t+1)*a)+j*a))
    (hbefore : k*((t+1)*a)+j*a<s)
    (first : ∀ z, H z → H (z+a) → s≤z)
    (fill : ∀ x d u : Nat, H x → H (x+d*a) → d≤t → u≤d → H (x+u*a)) : False := by
  have hz := fill (k*((t+1)*a)) j 1 hbase hx hj.2 (by omega)
  have hz' : H (k*((t+1)*a)+a) := by simpa using hz
  have h := first _ hbase hz'
  omega

-- Residue-order collision: choose a complementary coefficient pair
-- whose sum does not exceed the common prime modulus.
theorem choose_small_pair (p c d : Nat) (hc : 0<c ∧ c<p) (hd : 0<d ∧ d<p) :
    (c+d≤p) ∨ (0<p-c ∧ 0<p-d ∧ (p-c)+(p-d)≤p) := by omega

-- Weighted bound for the resulting two-generator collision (scaled by p).
theorem collision_bound (p c d s i j a t : Nat)
    (hcd : c+d≤p) (hi : i≤t) (hj : j≤t) :
    c*(s+i*a)+d*(s+j*a) ≤ p*(s+t*a) := by
  have h1 : s+i*a≤s+t*a := by
    have h := Nat.mul_le_mul_right a hi; omega
  have h2 : s+j*a≤s+t*a := by
    have h := Nat.mul_le_mul_right a hj; omega
  have h3 := Nat.mul_le_mul_left c h1
  have h4 := Nat.mul_le_mul_left d h2
  have h5 := Nat.mul_le_mul_right (s+t*a) hcd
  rw [Nat.add_mul] at h5
  omega

-- The normal forms for the base semigroup have distinct residue classes.
theorem residue_normal_distinct (q i j k l : Nat)
    (hq : 0<q) (hi : i<q) (hj : j<q)
    (he : q*k + i = q*l+j) : i=j ∧ k=l := by
  have h := congrArg (fun x : Nat => x%q) he
  simp [Nat.add_mod, Nat.mul_mod_right, Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj] at h
  have hprod : q*k=q*l := by omega
  exact ⟨h, Nat.eq_of_mul_eq_mul_left hq hprod⟩

-- Index push in a product of base powers preserves the sum.
theorem index_push (i j : Nat) (hi : 0<i) : (i-1)+(j+1)=i+j := by omega

#print axioms first_tail_block
#print axioms disjoint_early_supports
#print axioms earlier_subgroup_multiple
#print axioms choose_small_pair
#print axioms collision_bound
#print axioms residue_normal_distinct
#print axioms index_push
end TailOrder40
