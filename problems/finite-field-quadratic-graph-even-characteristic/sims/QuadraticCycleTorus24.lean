import Std
open Lean.Grind

namespace QuadraticCycleTorus24

-- All identities are over an arbitrary field of characteristic two.
def Q {K : Type} [CommRing K] (b x y : K) : K := x*x + b*x*y + y*y

theorem factor_level {K : Type} [Field K] (b r x y : K)
    (hr : r ≠ 0) (hb : b = r + r⁻¹) :
    Q b x y = (y+r*x)*(y+r⁻¹*x) := by
  simp [Q, hb]
  grind

theorem q_zero_edges {K : Type} [Field K] (b r x y : K)
    (h2 : (2 : K) = 0) (hr : r ≠ 0) (hb : b = r+r⁻¹) :
    Q b x y = 0 ↔ y=r*x ∨ y=r⁻¹*x := by
  rw [factor_level b r x y hr hb]
  constructor <;> intro h <;> grind

def pi {K : Type} [Field K] (b s u : K) : K := (s/b)*(u+u⁻¹)

-- Parametrization of an ordered nonzero level edge.  It is valid in
-- either the split field or a quadratic extension containing the root.
theorem cycle_param {K : Type} [Field K] (b r s u : K)
    (h2 : (2 : K) = 0) (hr : r ≠ 0) (hb0 : b ≠ 0)
    (hb : b = r+r⁻¹) (hu : u ≠ 0) :
    pi b s (r⁻¹*u) + r*pi b s u = s*u ∧
    pi b s (r⁻¹*u) + r⁻¹*pi b s u = s*u⁻¹ := by
  simp [pi]
  grind

theorem cycle_level {K : Type} [Field K] (b r s u : K)
    (h2 : (2 : K) = 0) (hr : r ≠ 0) (hb0 : b ≠ 0)
    (hb : b = r+r⁻¹) (hu : u ≠ 0) :
    Q b (pi b s u) (pi b s (r⁻¹*u)) = s*s := by
  have h := cycle_param b r s u h2 hr hb0 hb hu
  rw [factor_level b r _ _ hr hb,h.1,h.2]
  grind

theorem level_param_converse {K : Type} [Field K] (b r s x y : K)
    (h2 : (2 : K) = 0) (hr : r ≠ 0) (hb0 : b ≠ 0)
    (hb : b = r+r⁻¹) (hs : s ≠ 0) (hQ : Q b x y = s*s) :
    let u := (y+r*x)/s
    u ≠ 0 ∧ x = pi b s u ∧ y = pi b s (r⁻¹*u) := by
  dsimp
  have hprod := factor_level b r x y hr hb
  have huv : ((y+r*x)/s)*((y+r⁻¹*x)/s)=1 := by
    grind
  have hu : (y+r*x)/s ≠ 0 := by grind
  have hv : ((y+r*x)/s)⁻¹ = (y+r⁻¹*x)/s := by grind
  have hx : x = pi b s ((y+r*x)/s) := by
    simp only [pi, hv]
    grind
  have h := (cycle_param b r s ((y+r*x)/s) h2 hr hb0 hb hu).1
  refine ⟨hu,hx,?_⟩
  grind

-- Equal projected vertices mean exactly equality or inversion.
theorem projection_fibers {K : Type} [Field K] (b s u v : K)
    (hb : b ≠ 0) (hs : s ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0) :
    pi b s u = pi b s v ↔ u=v ∨ u=v⁻¹ := by
  simp only [pi]
  constructor <;> intro h
  · have hh : u+u⁻¹=v+v⁻¹ := by grind
    have hp : (u-v)*(u*v-1)=0 := by grind
    grind
  · grind

theorem projection_zero {K : Type} [Field K] (b s u : K)
    (h2 : (2 : K) = 0) (hb : b ≠ 0) (hs : s ≠ 0) (hu : u ≠ 0) :
    pi b s u = 0 ↔ u=1 := by
  simp only [pi]
  constructor <;> intro h
  · have hh : u+u⁻¹=0 := by grind
    have hp : (u-1)*(u-1)=0 := by grind
    grind
  · grind

-- The exact Artin-Schreier change of coordinate on the two-level
-- intersection curve.  Starting from v + v^-1 = a*(u+u^-1), put
-- c = a*(u+u^-1), z=v/c, g=a^(-1/2)/(u+1), w=z+c^-1+g.
-- The displayed rational identity is the only algebra in the genus-zero
-- reduction; irreducibility and valuations remain geometric lemmas.
theorem artin_schreier_reduce {K : Type} [Field K] (a h u v : K)
    (h2 : (2 : K) = 0) (ha : a ≠ 0) (hh : h*h=a⁻¹)
    (hu : u ≠ 0) (hu1 : u+1 ≠ 0) (hv : v ≠ 0)
    (heq : v+v⁻¹ = a*(u+u⁻¹)) :
    let c := a*(u+u⁻¹)
    let w := v/c+c⁻¹+h/(u+1)
    c ≠ 0 ∧ w*w+w=(a⁻¹+h)/(u+1) := by
  dsimp
  have hux : u+u⁻¹ = (u+1)*(u+1)/u := by grind
  have hc : a*(u+u⁻¹) ≠ 0 := by rw [hux]; grind
  have hz : (v/(a*(u+u⁻¹)))*(v/(a*(u+u⁻¹)))+v/(a*(u+u⁻¹)) =
      (a*(u+u⁻¹))⁻¹*(a*(u+u⁻¹))⁻¹ := by grind
  have hi : (a*(u+u⁻¹))⁻¹ = a⁻¹*((u+1)⁻¹+(u+1)⁻¹*(u+1)⁻¹) := by
    rw [hux]
    grind
  refine ⟨hc,?_⟩
  grind

theorem artin_schreier_coefficient {K : Type} [Field K] (a h : K)
    (h2 : (2 : K) = 0) (ha : a ≠ 0) (ha1 : a ≠ 1) (hh : h*h=a⁻¹) :
    a⁻¹+h ≠ 0 := by grind

-- Arithmetic side of the Kummer independence: the two pole valuations
-- i+j and i-j annihilate no nonzero vector modulo an odd t.
theorem odd_mod_pair (t : Nat) (i j : Int) (ht : t % 2 = 1)
    (h1 : (t : Int) ∣ i+j) (h2 : (t : Int) ∣ i-j) :
    (t : Int) ∣ i ∧ (t : Int) ∣ j := by
  obtain ⟨a,ha⟩ := h1
  obtain ⟨b,hb⟩ := h2
  have ht2 : (t : Int) % 2 = 1 := by omega
  have hI : 2*i = (t : Int)*(a+b) := by grind
  have hJ : 2*j = (t : Int)*(a-b) := by grind
  have hi : (a+b)%2=0 := by
    have hp : ((t : Int)*(a+b))%2=0 := by omega
    rw [Int.mul_emod,ht2] at hp
    omega
  have hj : (a-b)%2=0 := by omega
  constructor
  · refine ⟨(a+b)/2,?_⟩
    have he : a+b=2*((a+b)/2) := by omega
    rw [he] at hI
    grind
  · refine ⟨(a-b)/2,?_⟩
    have he : a-b=2*((a-b)/2) := by omega
    rw [he] at hJ
    grind

-- For the split intersection cover, the valuation at u=1 is 2j,
-- while that at u=0 is i-j.
theorem odd_mod_split (t : Nat) (i j : Int) (ht : t % 2 = 1)
    (h1 : (t : Int) ∣ 2*j) (h2 : (t : Int) ∣ i-j) :
    (t : Int) ∣ i ∧ (t : Int) ∣ j := by
  apply odd_mod_pair t i j ht _ h2
  obtain ⟨a,ha⟩ := h1
  obtain ⟨b,hb⟩ := h2
  exact ⟨a+b,by grind⟩

-- Riemann-Hurwitz genus calculations (twice-genus form, avoiding
-- natural subtraction in the proof).  Ramification itself is geometric.
theorem two_level_genus (t : Int) :
    -2*t*t+4*t*(t-1)=2*(t-1)*(t-1)-2 := by grind

theorem split_genus (t : Int) :
    -2*t*t+3*t*(t-1)=(t-1)*(t-2)-2 := by grind

-- Finite quotient of the self-inverse cyclic component.  Here the
-- odd cycle length is 2*k+1 and j is its canonical residue 0..2*k.
def fold (k j : Nat) : Nat := if j ≤ k then j else 2*k+1-j

theorem fold_bound (k j : Nat) (hj : j < 2*k+1) : fold k j ≤ k := by
  unfold fold
  split <;> omega

theorem fold_reaches (k a : Nat) (ha : a ≤ k) :
    ∃ j, j < 2*k+1 ∧ fold k j = a := by
  refine ⟨a,by omega,?_⟩
  simp [fold,ha]

theorem fold_fibers (k i j : Nat) (hi : i < 2*k+1) (hj : j < 2*k+1) :
    fold k i=fold k j ↔ i=j ∨ i+j=2*k+1 := by
  unfold fold
  by_cases h1 : i ≤ k <;> by_cases h2 : j ≤ k <;> simp only [h1,h2,ite_true,ite_false] <;> omega

def next (k j : Nat) : Nat := if j=2*k then 0 else j+1

theorem fold_edge (k j : Nat) (hj : j < 2*k+1) :
    fold k (next k j)=fold k j+1 ∨
    fold k j=fold k (next k j)+1 ∨
    fold k j=fold k (next k j) := by
  unfold next fold
  split <;> split <;> split <;> omega

theorem fold_loop (k j : Nat) (hj : j < 2*k+1) (hk : k>0) :
    fold k j=fold k (next k j) ↔ j=k := by
  unfold next fold
  split <;> split <;> split <;> omega

theorem quotient_path (k a b : Nat) (ha : a ≤ k) (hb : b ≤ k) :
    (a ≠ b ∧ ∃ j, j < 2*k+1 ∧
      ((fold k j=a ∧ fold k (next k j)=b) ∨
       (fold k j=b ∧ fold k (next k j)=a))) ↔
    b=a+1 ∨ a=b+1 := by
  constructor
  · intro ⟨hn,j,hj,h⟩
    have he := fold_edge k j hj
    rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> omega
  · intro h
    constructor
    · omega
    · rcases h with h | h
      · refine ⟨a,by omega,Or.inl ⟨?_,?_⟩⟩
        · simp [fold,ha]
        · have hh : a ≠ 2*k := by omega
          have hh2 : a+1 ≤ k := by omega
          simp [next,fold,hh,hh2,h]
      · refine ⟨b,by omega,Or.inr ⟨?_,?_⟩⟩
        · simp [fold,hb]
        · have hh : b ≠ 2*k := by omega
          have hh2 : b+1 ≤ k := by omega
          simp [next,fold,hh,hh2,h]

-- A coset in an odd cyclic quotient is fixed by inversion only at 0.
theorem odd_coset_self_inverse (k j : Nat) (hj : j < 2*k+1) :
    (2*j) % (2*k+1)=0 ↔ j=0 := by
  constructor
  · intro h
    by_cases h0 : 2*j < 2*k+1
    · rw [Nat.mod_eq_of_lt h0] at h
      omega
    · have hlt : 2*j-(2*k+1)<2*k+1 := by omega
      have he : 2*j=(2*j-(2*k+1))+(2*k+1) := by omega
      have h' : (2*j-(2*k+1)+(2*k+1)) % (2*k+1)=0 := by
        calc
          _ = (2*j) % (2*k+1) := congrArg (fun x : Nat => x % (2*k+1)) he.symm
          _ = 0 := h
      rw [Nat.add_mod_right,Nat.mod_eq_of_lt hlt] at h'
      omega
  · rintro rfl
    simp

#print axioms factor_level
#print axioms q_zero_edges
#print axioms cycle_param
#print axioms cycle_level
#print axioms level_param_converse
#print axioms projection_fibers
#print axioms projection_zero
#print axioms artin_schreier_reduce
#print axioms artin_schreier_coefficient
#print axioms odd_mod_pair
#print axioms odd_mod_split
#print axioms two_level_genus
#print axioms split_genus
#print axioms fold_bound
#print axioms fold_reaches
#print axioms fold_fibers
#print axioms fold_edge
#print axioms fold_loop
#print axioms quotient_path
#print axioms odd_coset_self_inverse
end QuadraticCycleTorus24
