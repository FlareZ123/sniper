import Lean

namespace SpeyerLayer16

-- A generic vanishing-on-dense-image interface. The admissibility predicate
-- describes regular scalar functions; no topology is postulated as an axiom.
def DenseImage {X Y K : Type} (z : K) (f : X → Y) (regular : (Y → K) → Prop) : Prop :=
  ∀ φ, regular φ → (∀ x, φ (f x) = z) → ∀ y, φ y = z

theorem dense_then_surj {X Y A K : Type} (z : K) (j : X → Y) (d : Y → A)
    (regY : (Y → K) → Prop) (regA : (A → K) → Prop)
    (hj : DenseImage z j regY) (hd : ∀ a, ∃ y, d y = a)
    (hreg : ∀ φ, regA φ → regY (fun y => φ (d y))) :
    DenseImage z (fun x => d (j x)) regA := by
  intro φ hφ hz a
  obtain ⟨y,hy⟩ := hd a
  have h := hj (fun y => φ (d y)) (hreg φ hφ) hz y
  simpa [hy] using h

-- Here the triple commutators are known to centralize the bottom layer B;
-- d is [g,n]Z descended to U for a fixed rational g. This directly forces
-- B abelian, without any dimension or connectedness of an intersection.
theorem bottom_from_triple_density {X U A B K : Type} (z : K) (j : X → U)
    (d : U → A) (regU : (U → K) → Prop) (regA : (A → K) → Prop)
    (c : B → A → K) (hj : DenseImage z j regU)
    (hd : ∀ a, ∃ u, d u = a)
    (hreg : ∀ b, regA (c b) ∧ regU (fun u => c b (d u)))
    (htriple : ∀ b x, c b (d (j x)) = z) : ∀ b a, c b a = z := by
  intro b a
  obtain ⟨u,hu⟩ := hd a
  have h := hj (fun u => c b (d u)) (hreg b).2 (htriple b) u
  simpa [hu] using h

-- Normal-form multiplication for r^i s^j, with r of order n, conjugation
-- exponent q, and s^2=r^c. We use integer representatives so q=-1 is literal.
def mul (n q c : Int) (x y : Int × Bool) : Int × Bool :=
  ((x.1 + (if x.2 then q*y.1 else y.1) + (if x.2 && y.2 then c else 0)) % n,
    x.2 ^^ y.2)

def r : Int × Bool := (1,false)
def s : Int × Bool := (0,true)

def central (n q c : Int) (x : Int × Bool) : Prop :=
  mul n q c x r = mul n q c r x ∧ mul n q c x s = mul n q c s x

theorem central_iff_rotation_fixed (n q c i : Int) (j : Bool)
    (hn : 1 < n) (hi : 0 ≤ i) (hi' : i < n) (hq : q % n ≠ 1) :
    central n q c (i,j) ↔ j=false ∧ (q*i)%n=i := by
  cases j
  · simp [central,mul,r,s,Int.emod_eq_of_lt hi hi', eq_comm]
    rw [Int.add_comm i 1]
    simp
  · simp [central,mul,r,s]
    intro h
    have he : (i+q)%n=(i+1)%n := by simpa [Int.add_comm] using h
    have hq' := (Int.emod_add_cancel_left (m:=q) (k:=1) (n:=n) (i:=i)).mp he
    rw [Int.emod_eq_of_lt (by omega : (0:Int)≤1) hn] at hq'
    exact False.elim (hq hq')

theorem neg_fixed (h i : Int) (_hh : 0 < h) (hi : 0 ≤ i) (hi' : i < 2*h) :
    (-i)%(2*h)=i ↔ i=0 ∨ i=h := by
  by_cases hz : i=0
  · simp [hz]
  · have he : (-i)%(2*h)=2*h-i := by
      rw [Int.neg_emod_eq_sub_emod]
      exact Int.emod_eq_of_lt (by omega) (by omega)
    rw [he]
    omega

theorem half_mul_mod (h i : Int) (hh : 0 < h) :
    (h*i)%(2*h)=h*(i%2) := by
  rw [Int.mul_comm 2 h]
  exact Int.mul_emod_mul_of_pos i 2 hh

theorem sd_fixed (k i : Int) (hk : 0 < k) (hi : 0 ≤ i) (hi' : i < 8*k) :
    ((4*k-1)*i)%(8*k)=i ↔ i=0 ∨ i=4*k := by
  let h := 4*k
  have hh : 0<h := by dsimp [h]; omega
  have hi2 : i<2*h := by dsimp [h]; omega
  rw [show 8*k=2*(4*k) by omega]
  change ((h-1)*i)%(2*h)=i ↔ i=0 ∨ i=h
  have he : ((h-1)*i)%(2*h)=(h*(i%2)-i)%(2*h) := by
    rw [Int.sub_mul,Int.one_mul,Int.sub_emod,half_mul_mod h i hh,Int.emod_eq_of_lt hi hi2]
  rw [he]
  rcases Int.emod_two_eq i with hp | hp
  · simp only [hp,Int.mul_zero,Int.zero_sub]
    exact neg_fixed h i hh hi hi2
  · simp only [hp,Int.mul_one]
    have hne : i≠0 ∧ i≠h := by dsimp [h]; omega
    by_cases hle : i≤h
    · rw [Int.emod_eq_of_lt (by omega : 0≤h-i) (by omega : h-i<2*h)]
      dsimp [h] at *
      omega
    · have hmod : (h-i)%(2*h)=3*h-i := by
        rw [Int.emod_eq_add_self_emod, show h-i+2*h=3*h-i by omega]
        exact Int.emod_eq_of_lt (by omega) (by omega)
      rw [hmod]
      dsimp [h] at *
      omega

-- Applies to every modulus n=2h with h>=2 and any carry c (the latter does
-- not enter commutation with generators). In the actual D/Q groups c=0,h.
theorem dq_center (h c i : Int) (j : Bool) (hh : 2 ≤ h)
    (hi : 0 ≤ i) (hi' : i < 2*h) :
    central (2*h) (-1) c (i,j) ↔ j=false ∧ (i=0 ∨ i=h) := by
  have hq : (-1:Int)%(2*h)≠1 := by
    rw [Int.neg_emod_eq_sub_emod, Int.emod_eq_of_lt (by omega : 0≤2*h-1) (by omega : 2*h-1<2*h)]
    omega
  rw [central_iff_rotation_fixed (2*h) (-1) c i j (by omega) hi hi' hq]
  simp only [Int.neg_mul, Int.one_mul]
  rw [neg_fixed h i (by omega) hi hi']

theorem sd_center (k i : Int) (j : Bool) (hk : 0 < k) (hi : 0 ≤ i) (hi' : i < 8*k) :
    central (8*k) (4*k-1) 0 (i,j) ↔ j=false ∧ (i=0 ∨ i=4*k) := by
  have hq : (4*k-1)%(8*k)≠1 := by
    rw [Int.emod_eq_of_lt (by omega : 0≤4*k-1) (by omega : 4*k-1<8*k)]
    omega
  rw [central_iff_rotation_fixed (8*k) (4*k-1) 0 i j (by omega) hi hi' hq,sd_fixed k i hk hi hi']

-- Reduction of the exponent modulo h is the exact central quotient map,
-- not merely a cardinality computation.
def quot (h : Int) (x : Int × Bool) : Int × Bool := (x.1%h,x.2)

theorem half_dvd (h : Int) : h ∣ 2*h := ⟨2,by omega⟩

theorem quot_mul (h q c : Int) (x y : Int × Bool) (hq : q%h=(-1)%h)
    (hc : c%h=0) :
    quot h (mul (2*h) q c x y) = mul h (-1) 0 (quot h x) (quot h y) := by
  rcases x with ⟨i,j⟩; rcases y with ⟨l,m⟩
  have hm : (q*l)%h=(-(l%h))%h := by
    rw [Int.mul_emod q l h,hq]
    simpa using (Int.mul_emod (-1) (l%h) h).symm
  cases j <;> cases m <;> simp [quot,mul,Int.emod_emod_of_dvd _ (half_dvd h)]
  · exact Int.add_emod_eq_add_emod_left i hm
  · rw [Int.add_emod (i+q*l) c h,hc,Int.add_zero,Int.emod_emod]
    exact Int.add_emod_eq_add_emod_left i hm

theorem dq_quotient (h c : Int) (x y : Int × Bool) (hc : c%h=0) :
    quot h (mul (2*h) (-1) c x y)=mul h (-1) 0 (quot h x) (quot h y) :=
  quot_mul h (-1) c x y rfl hc

theorem sd_quotient (h : Int) (x y : Int × Bool) :
    quot h (mul (2*h) (h-1) 0 x y)=mul h (-1) 0 (quot h x) (quot h y) := by
  apply quot_mul
  · rw [← Int.neg_emod_eq_sub_emod]
  · simp

-- The quotient kernel on the canonical representatives consists exactly of
-- the identity and the central involution.
theorem quotient_kernel (h i : Int) (j : Bool) (hh : 0<h) (hi : 0≤i) (hi' : i<2*h) :
    quot h (i,j)=(0,false) ↔ j=false ∧ (i=0 ∨ i=h) := by
  simp [quot]
  have he : i%h=0 ↔ i=0 ∨ i=h := by
    by_cases hl : i<h
    · rw [Int.emod_eq_of_lt hi hl]; omega
    · have hm : i%h=(i-h)%h := by rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,show i-(i-h)=h by omega,Int.emod_self]
      rw [hm,Int.emod_eq_of_lt (by omega : 0≤i-h) (by omega : i-h<h)]
      omega
  rw [he]
  exact and_comm

#print axioms dense_then_surj
#print axioms bottom_from_triple_density
#print axioms central_iff_rotation_fixed
#print axioms neg_fixed
#print axioms half_mul_mod
#print axioms sd_fixed
#print axioms dq_center
#print axioms sd_center
#print axioms quot_mul
#print axioms dq_quotient
#print axioms sd_quotient
#print axioms quotient_kernel

end SpeyerLayer16
