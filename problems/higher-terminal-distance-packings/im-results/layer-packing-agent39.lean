import Std

/-! Simultaneous geodesic layers, with arbitrary terminal residues. -/
namespace LayerPacking
universe v
variable {α : Type v}
structure DiscreteGeodesic (α : Type v) where
  d : α → α → Nat
  self : ∀ a, d a a = 0
  sym : ∀ a b, d a b = d b a
  tri : ∀ a b c, d a c ≤ d a b + d b c
  point : ∀ a b n, n ≤ d a b → ∃ z, d a z = n ∧ d z b = d a b - n
variable (D : DiscreteGeodesic α) (L : Nat)
def q (a b : α) : Nat := D.d a b / L
def res (a b : α) : Nat := D.d a b % L

theorem div_decomp (a b : α) : D.d a b = L*q D L a b + res D L a b := by
  unfold q res
  have h := Nat.mod_add_div (D.d a b) L
  omega

noncomputable def sample (a : α) (p : Nat × α) : α :=
  if h : p.1 ≤ D.d a p.2 then Classical.choose (D.point a p.2 p.1 h) else a

theorem sample_spec (a : α) (p : Nat × α) (h : p.1 ≤ D.d a p.2) :
    D.d a (sample D a p) = p.1 ∧ D.d (sample D a p) p.2 = D.d a p.2 - p.1 := by
  unfold sample
  rw [dite_eq_left h]
  exact Classical.choose_spec (D.point a p.2 p.1 h)

-- If depths differ by at least L, or same-depth terminal distances certify
-- separation, the corresponding geodesic samples are separated.
def rawCompatible (a : α) (p r : Nat × α) : Prop :=
  p.1 + L ≤ r.1 ∨ r.1 + L ≤ p.1 ∨
    (p.1 = r.1 ∧ D.d a p.2 + D.d a r.2 + L ≤ D.d p.2 r.2 + 2*p.1)

theorem raw_sep (a : α) (p r : Nat × α)
    (hp : p.1 ≤ D.d a p.2) (hr : r.1 ≤ D.d a r.2)
    (h : rawCompatible D L a p r) : L ≤ D.d (sample D a p) (sample D a r) := by
  obtain ⟨hpa,hpe⟩ := sample_spec D a p hp
  obtain ⟨hra,hre⟩ := sample_spec D a r hr
  rcases h with h | h | ⟨he,h⟩
  · have ht := D.tri a (sample D a p) (sample D a r)
    omega
  · have ht := D.tri a (sample D a r) (sample D a p)
    rw [D.sym (sample D a r) (sample D a p)] at ht
    omega
  · have h1 := D.tri p.2 (sample D a p) r.2
    rw [D.sym p.2 (sample D a p)] at h1
    have h2 := D.tri (sample D a p) (sample D a r) r.2
    omega

def PackingBound (ρ : Nat) : Prop :=
  ∀ xs : List α, xs.Pairwise (fun x y => L ≤ D.d x y) → xs.length ≤ ρ

theorem raw_layer_packing (ρ : Nat) (hp : PackingBound D L ρ) (a : α)
    (ps : List (Nat × α)) (hvalid : ∀ p ∈ ps, p.1 ≤ D.d a p.2)
    (hcomp : ps.Pairwise (rawCompatible D L a)) : ps.length ≤ ρ := by
  have hsep : (ps.map (sample D a)).Pairwise (fun x y => L ≤ D.d x y) := by
    rw [List.pairwise_map]
    apply hcomp.imp_of_mem
    intro p r hp' hr' h
    exact raw_sep D L a p r (hvalid p hp') (hvalid r hr') h
  have hb := hp _ hsep
  simpa using hb

-- A floor-only same-layer edge certificate.  The +3 pays both unknown
-- endpoint residues as well as the required L separation.
def floorCompatible (a : α) (p r : Nat × α) : Prop :=
  p.1 ≠ r.1 ∨ q D L a p.2 + q D L a r.2 + 3 ≤ q D L p.2 r.2 + 2*p.1

theorem floor_valid (a : α) (p : Nat × α) (h : p.1 ≤ q D L a p.2) :
    L*p.1 ≤ D.d a p.2 := by
  have hm := Nat.mul_le_mul_left L h
  have hd := div_decomp D L a p.2
  omega

theorem floor_to_raw (hL : 0 < L) (a : α) (p r : Nat × α)
    (h : floorCompatible D L a p r) :
    rawCompatible D L a (L*p.1,p.2) (L*r.1,r.2) := by
  rcases h with h | h
  · by_cases ht : p.1 < r.1
    · left
      have hm := Nat.mul_le_mul_left L (show p.1+1 ≤ r.1 by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      exact hm
    · right; left
      have hm := Nat.mul_le_mul_left L (show r.1+1 ≤ p.1 by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      exact hm
  · by_cases ht : p.1 < r.1
    · left
      have hm := Nat.mul_le_mul_left L (show p.1+1 ≤ r.1 by omega)
      rw [Nat.mul_add,Nat.mul_one] at hm
      exact hm
    · by_cases hu : r.1 < p.1
      · right; left
        have hm := Nat.mul_le_mul_left L (show r.1+1 ≤ p.1 by omega)
        rw [Nat.mul_add,Nat.mul_one] at hm
        exact hm
      · right; right
        have he : p.1 = r.1 := by omega
        refine ⟨congrArg (fun t => L*t) he, ?_⟩
        have hp := div_decomp D L a p.2
        have hr := div_decomp D L a r.2
        have hpr := div_decomp D L p.2 r.2
        have rp : res D L a p.2 < L := Nat.mod_lt _ hL
        have rr : res D L a r.2 < L := Nat.mod_lt _ hL
        have hm := Nat.mul_le_mul_left L h
        simp only [Nat.mul_add] at hm
        rw [show L*3=L+L+L by omega, show L*(2*p.1)=2*(L*p.1) by simp [Nat.mul_left_comm]] at hm
        simp only
        omega

theorem floor_layer_packing (hL : 0 < L) (ρ : Nat) (hp : PackingBound D L ρ)
    (a : α) (ps : List (Nat × α)) (hvalid : ∀ p ∈ ps, p.1 ≤ q D L a p.2)
    (hcomp : ps.Pairwise (floorCompatible D L a)) : ps.length ≤ ρ := by
  let rs := ps.map (fun p => (L*p.1,p.2))
  have hv : ∀ p ∈ rs, p.1 ≤ D.d a p.2 := by
    intro p hh
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hh
    exact floor_valid D L a r (hvalid r hr)
  have hc : rs.Pairwise (rawCompatible D L a) := by
    rw [List.pairwise_map]
    exact hcomp.imp (floor_to_raw D L hL a _ _)
  have h := raw_layer_packing D L ρ hp a rs hv hc
  simpa [rs] using h

#print axioms raw_layer_packing
#print axioms floor_layer_packing
end LayerPacking
