import Std

/-! Exact tensor multiplier formula without primitive-target assumptions.
    Integer basis-coordinate embeddings model arbitrary finite free lattices.
    The scalar gcd/denominator statement includes nonprimitive targets. -/
namespace KnutsonContent111

def listGcd : List Nat → Nat
  | [] => 0
  | x :: xs => Nat.gcd x (listGcd xs)

theorem dvd_listGcd_iff (d : Nat) (xs : List Nat) :
    d ∣ listGcd xs ↔ ∀ x ∈ xs, d ∣ x := by
  induction xs with
  | nil => simp [listGcd]
  | cons x xs ih => simp [listGcd, Nat.dvd_gcd_iff, ih]

theorem listGcd_scale (a : Nat) (xs : List Nat) :
    listGcd (xs.map (fun x => a*x)) = a*listGcd xs := by
  induction xs with
  | nil => simp [listGcd]
  | cons x xs ih => simp [listGcd, ih, Nat.gcd_mul_left]

def content {n : Nat} (u : Fin n → Int) : Nat :=
  listGcd (List.ofFn fun i => (u i).natAbs)

theorem scaled_content_dvd_iff {n d : Nat} (a : Nat) (u : Fin n → Int) :
    d ∣ a*content u ↔ ∀ i, d ∣ a*(u i).natAbs := by
  rw [content, ← listGcd_scale, dvd_listGcd_iff]
  constructor
  · intro h i
    apply h
    apply List.mem_map.mpr
    exact ⟨(u i).natAbs, List.mem_ofFn.mpr ⟨i,rfl⟩, rfl⟩
  · intro h x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    obtain ⟨i,hi⟩ := List.mem_ofFn.mp hy
    rw [← hi]
    exact h i

theorem tensor_content_dvd_iff {a b : Nat} (u : Fin a → Int) (v : Fin b → Int)
    (d q : Nat) :
    d ∣ q*(content u*content v) ↔
    ∀ i j, (d : Int) ∣ (q : Int)*u i*v j := by
  constructor
  · intro h i j
    have h1 : d ∣ (q*content v)*(u i).natAbs :=
      (scaled_content_dvd_iff (q*content v) u).mp
        (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h) i
    have h2 : d ∣ (q*(u i).natAbs)*(v j).natAbs :=
      (scaled_content_dvd_iff (q*(u i).natAbs) v).mp
        (by simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h1) j
    apply Int.natAbs_dvd_natAbs.mp
    simpa [Int.natAbs_mul] using h2
  · intro h
    have h1 : ∀ i, d ∣ (q*(u i).natAbs)*content v := by
      intro i
      apply (scaled_content_dvd_iff (q*(u i).natAbs) v).mpr
      intro j
      simpa [Int.natAbs_mul] using Int.natAbs_dvd_natAbs.mpr (h i j)
    have h2 : d ∣ (q*content v)*content u := by
      apply (scaled_content_dvd_iff (q*content v) u).mpr
      intro i
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h1 i
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h2

def scale {I : Type} (a : Int) (u : I → Int) : I → Int := fun i => a*u i
def pure {I J : Type} (u : I → Int) (v : J → Int) : I × J → Int :=
  fun ij => u ij.1 * v ij.2
def homogeneous {I J : Type} (F : (I → Int) → (J → Int)) : Prop :=
  ∀ a u, F (scale a u) = scale a (F u)

/-- For arbitrary targets r,s, no primitivity or minimality is assumed.
    The coefficient contents are measured in bases of the image lattices. -/
theorem tensor_multiplier_content {a b m n : Nat}
    (F : (Fin a → Int) → (Fin m → Int))
    (G : (Fin b → Int) → (Fin n → Int))
    (T : (Fin a × Fin b → Int) → (Fin m × Fin n → Int))
    (ht : homogeneous T) (hinj : Function.Injective T)
    (hpure : ∀ u v, T (pure u v) = pure (F u) (G v))
    (r : Fin m → Int) (s : Fin n → Int)
    (k l : Nat) (hk : 0 < k) (hl : 0 < l)
    (u : Fin a → Int) (v : Fin b → Int)
    (hu : F u = scale (k : Int) r) (hv : G v = scale (l : Int) s) (q : Nat) :
    (∃ z, T z = scale (q : Int) (pure r s)) ↔
      k*l ∣ q*(content u*content v) := by
  have hbase : T (pure u v) = scale ((k*l : Nat) : Int) (pure r s) := by
    rw [hpure, hu, hv]
    funext ij
    simp [pure, scale, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  constructor
  · intro ⟨z,hz⟩
    have he : scale ((k*l : Nat) : Int) z = scale (q : Int) (pure u v) := by
      apply hinj
      rw [ht, ht, hz, hbase]
      funext ij
      simp [scale, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
    apply (tensor_content_dvd_iff u v (k*l) q).mpr
    intro i j
    have hij := congrFun he (i,j)
    change ((k*l : Nat) : Int)*z (i,j) = (q : Int)*(u i*v j) at hij
    exact ⟨z (i,j), by simpa [Int.mul_assoc] using hij.symm⟩
  · intro h
    have hd := (tensor_content_dvd_iff u v (k*l) q).mp h
    let z : Fin a × Fin b → Int := fun ij => ((q : Int)*u ij.1*v ij.2)/((k*l : Nat) : Int)
    have hz : scale ((k*l : Nat) : Int) z = scale (q : Int) (pure u v) := by
      funext ij
      change ((k*l : Nat) : Int)*(((q : Int)*u ij.1*v ij.2)/((k*l : Nat) : Int)) =
        (q : Int)*(u ij.1*v ij.2)
      rw [Int.mul_ediv_cancel' (hd ij.1 ij.2), Int.mul_assoc]
    refine ⟨z, ?_⟩
    have he := congrArg T hz
    rw [ht, ht, hbase] at he
    funext ij
    have hh := congrFun he ij
    change ((k*l : Nat) : Int)*T z ij = (q : Int)*(((k*l : Nat) : Int)*pure r s ij) at hh
    apply Int.eq_of_mul_eq_mul_left (a := ((k*l : Nat) : Int)) (by exact_mod_cast Nat.ne_of_gt (Nat.mul_pos hk hl))
    change ((k*l : Nat) : Int)*T z ij = ((k*l : Nat) : Int)*((q : Int)*pure r s ij)
    simpa [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc] using hh

/-- Exactly the multiples of d/gcd(d,h) satisfy d | q*h. -/
theorem reduced_multiplier_iff (d h q : Nat) (hd : 0 < d) :
    d ∣ q*h ↔ d / Nat.gcd d h ∣ q := by
  let g := Nat.gcd d h
  have hg : 0 < g := Nat.gcd_pos_of_pos_left h hd
  have hgd : g ∣ d := Nat.gcd_dvd_left d h
  have hgh : g ∣ h := Nat.gcd_dvd_right d h
  have hcop : (d/g).Coprime (h/g) := Nat.coprime_div_gcd_div_gcd hg
  have hdg : g*(d/g) = d := by rw [Nat.mul_comm, Nat.div_mul_cancel hgd]
  have hhg : g*(h/g) = h := by rw [Nat.mul_comm, Nat.div_mul_cancel hgh]
  constructor
  · intro hdiv
    have h1 : g*(d/g) ∣ g*(q*(h/g)) := by
      rw [hdg, ← Nat.mul_assoc, Nat.mul_comm g q, Nat.mul_assoc, hhg]
      exact hdiv
    exact hcop.dvd_of_dvd_mul_right ((Nat.mul_dvd_mul_iff_left hg).mp h1)
  · intro hdiv
    have h1 : d/g ∣ q*(h/g) := Nat.dvd_trans hdiv (Nat.dvd_mul_right q (h/g))
    have h2 := (Nat.mul_dvd_mul_iff_left hg).mpr h1
    rwa [hdg, ← Nat.mul_assoc, Nat.mul_comm g q, Nat.mul_assoc, hhg] at h2

theorem tensor_multiplier_exact {a b m n : Nat}
    (F : (Fin a → Int) → (Fin m → Int))
    (G : (Fin b → Int) → (Fin n → Int))
    (T : (Fin a × Fin b → Int) → (Fin m × Fin n → Int))
    (ht : homogeneous T) (hinj : Function.Injective T)
    (hpure : ∀ u v, T (pure u v) = pure (F u) (G v))
    (r : Fin m → Int) (s : Fin n → Int)
    (k l : Nat) (hk : 0 < k) (hl : 0 < l)
    (u : Fin a → Int) (v : Fin b → Int)
    (hu : F u = scale (k : Int) r) (hv : G v = scale (l : Int) s) (q : Nat) :
    (∃ z, T z = scale (q : Int) (pure r s)) ↔
      (k*l) / Nat.gcd (k*l) (content u*content v) ∣ q := by
  exact (tensor_multiplier_content F G T ht hinj hpure r s k l hk hl u v hu hv q).trans
    (reduced_multiplier_iff (k*l) (content u*content v) q (Nat.mul_pos hk hl))

#print axioms dvd_listGcd_iff
#print axioms listGcd_scale
#print axioms scaled_content_dvd_iff
#print axioms tensor_content_dvd_iff
#print axioms tensor_multiplier_content
#print axioms reduced_multiplier_iff
#print axioms tensor_multiplier_exact
end KnutsonContent111
