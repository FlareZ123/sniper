import Std

/-!
# Exact kernels and fibers of binary rank-one updates

All vector spaces in this file are explicit coordinate spaces over F₂.
For a linear map H, a linear functional phi, and a vector v, write
  update H phi v x = H x + phi(x) v.

The file proves literal kernel descriptions and explicit inverse maps. It
does not assume or assert a matrix-rank distribution or a counting law for
primary components. Its conclusions can be used to justify those analytic
counting arguments separately.

The three structural branches are all represented:
* v outside im H: ker(update) = ker H intersect ker phi;
* v=H y and phi(y)=0: correction is an explicit kernel bijection, and
  the kernels are literally equal if phi kills ker H;
* v=H y and phi(y)=1: ker(update) is in explicit bijection with
  (ker H intersect ker phi) times F₂. If phi kills ker H this doubles
  the kernel, with the nonzero image-vector obligation proved internally.

A final pair of maps splits ker H itself into the same two cosets whenever
phi is nonzero on ker H. Thus the statements include the exact kernel
bijections needed for the non-annihilating branches as well.
-/

namespace RankOneFibers117

abbrev Vec (n : Nat) := Fin n → Bool
def zero (n : Nat) : Vec n := fun _ => false
def add {n : Nat} (x y : Vec n) : Vec n := fun i => Bool.xor (x i) (y i)
def scale {n : Nat} (b : Bool) (x : Vec n) : Vec n := if b then x else zero n

theorem add_zero {n : Nat} (x : Vec n) : add x (zero n) = x := by
  funext i
  cases h : x i <;> simp [add, zero, h]
theorem zero_add {n : Nat} (x : Vec n) : add (zero n) x = x := by
  funext i
  cases h : x i <;> simp [add, zero, h]
theorem add_self {n : Nat} (x : Vec n) : add x x = zero n := by
  funext i
  cases h : x i <;> simp [add, zero, h]
theorem add_cancel {n : Nat} (x y : Vec n) : add (add x y) y = x := by
  funext i
  cases hx : x i <;> cases hy : y i <;> simp [add, hx, hy]
theorem add_eq_zero_iff {n : Nat} (x y : Vec n) : add x y = zero n ↔ x = y := by
  constructor
  · intro h
    funext i
    have hi := congrFun h i
    cases hx : x i <;> cases hy : y i <;> simp [add, zero, hx, hy] at hi ⊢
  · intro h
    subst y
    exact add_self x
theorem bool_xor_false_iff (b c : Bool) : Bool.xor b c = false ↔ b = c := by
  cases b <;> cases c <;> decide

theorem scale_zero (n : Nat) (b : Bool) : scale b (zero n) = zero n := by
  cases b <;> rfl

theorem scale_xor {n : Nat} (b c : Bool) (x : Vec n) :
    scale (Bool.xor b c) x = add (scale b x) (scale c x) := by
  cases b <;> cases c <;> simp [scale, add_zero, zero_add, add_self]

theorem add_shuffle {n : Nat} (a b c d : Vec n) :
    add (add a b) (add c d) = add (add a c) (add b d) := by
  funext i
  cases ha : a i <;> cases hb : b i <;> cases hc : c i <;> cases hd : d i <;>
    simp [add, ha, hb, hc, hd]

structure Linear (n m : Nat) where
  toFun : Vec n → Vec m
  map_zero : toFun (zero n) = zero m
  map_add : ∀ x y, toFun (add x y) = add (toFun x) (toFun y)

instance {n m : Nat} : CoeFun (Linear n m) (fun _ => Vec n → Vec m) := ⟨Linear.toFun⟩

structure Functional (n : Nat) where
  toFun : Vec n → Bool
  map_zero : toFun (zero n) = false
  map_add : ∀ x y, toFun (add x y) = Bool.xor (toFun x) (toFun y)

instance {n : Nat} : CoeFun (Functional n) (fun _ => Vec n → Bool) := ⟨Functional.toFun⟩

theorem linear_scale {n m : Nat} (H : Linear n m) (b : Bool) (x : Vec n) :
    H (scale b x) = scale b (H x) := by
  cases b <;> simp [scale, H.map_zero]

theorem functional_scale {n : Nat} (phi : Functional n) (b : Bool) (x : Vec n) :
    phi (scale b x) = if b then phi x else false := by
  cases b <;> simp [scale, phi.map_zero]

def update {n m : Nat} (H : Linear n m) (phi : Functional n) (v : Vec m)
    (x : Vec n) : Vec m := add (H x) (scale (phi x) v)

theorem update_map_zero {n m : Nat} (H : Linear n m) (phi : Functional n) (v : Vec m) :
    update H phi v (zero n) = zero m := by
  simp [update, H.map_zero, phi.map_zero, scale, zero_add]

theorem update_map_add {n m : Nat} (H : Linear n m) (phi : Functional n) (v : Vec m)
    (x y : Vec n) : update H phi v (add x y) = add (update H phi v x) (update H phi v y) := by
  unfold update
  rw [H.map_add, phi.map_add, scale_xor]
  exact add_shuffle _ _ _ _

def updatedLinear {n m : Nat} (H : Linear n m) (phi : Functional n) (v : Vec m) :
    Linear n m where
  toFun := update H phi v
  map_zero := update_map_zero H phi v
  map_add := update_map_add H phi v

theorem update_zero_vector {n m : Nat} (H : Linear n m) (phi : Functional n) (x : Vec n) :
    update H phi (zero m) x = H x := by
  unfold update
  rw [scale_zero, add_zero]

def correction {n : Nat} (phi : Functional n) (y x : Vec n) : Vec n :=
  add x (scale (phi x) y)

def KillsKernel {n m : Nat} (H : Linear n m) (phi : Functional n) : Prop :=
  ∀ x, H x = zero m → phi x = false

theorem update_zero_iff {n m : Nat} (H : Linear n m) (phi : Functional n)
    (v : Vec m) (x : Vec n) :
    update H phi v x = zero m ↔ H x = scale (phi x) v :=
  add_eq_zero_iff _ _

/-- A functional killing ker H has a well-defined value on every H-fiber. -/
theorem functional_constant_on_fibers {n m : Nat} (H : Linear n m) (phi : Functional n)
    (hkill : KillsKernel H phi) {x y : Vec n} (hxy : H x = H y) :
    phi x = phi y := by
  have hz : H (add x y) = zero m := by
    rw [H.map_add, hxy, add_self]
  have hp := hkill (add x y) hz
  rw [phi.map_add] at hp
  exact (bool_xor_false_iff _ _).mp hp

/-- Rank-one updating factors through the explicit correction of the input. -/
theorem update_factorization {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (x : Vec n) :
    H (correction phi y x) = update H phi v x := by
  unfold correction update
  rw [H.map_add, linear_scale, hy]

theorem correction_phi_zero {n : Nat} (phi : Functional n) {y : Vec n}
    (hy : phi y = false) (x : Vec n) : phi (correction phi y x) = phi x := by
  unfold correction
  rw [phi.map_add, functional_scale, hy]
  cases hx : phi x <;> rfl

theorem correction_phi_one {n : Nat} (phi : Functional n) {y : Vec n}
    (hy : phi y = true) (x : Vec n) : phi (correction phi y x) = false := by
  unfold correction
  rw [phi.map_add, functional_scale, hy]
  cases hx : phi x <;> rfl

/-- If phi(y)=0, the input correction is an involution, without a kernel hypothesis. -/
theorem correction_involution {n : Nat} (phi : Functional n) {y : Vec n}
    (hy : phi y = false) (x : Vec n) :
    correction phi y (correction phi y x) = x := by
  unfold correction at *
  have hp : phi (add x (scale (phi x) y)) = phi x := correction_phi_zero phi hy x
  rw [hp]
  exact add_cancel x _

/-- In the annihilating case phi(y)=0, the two kernels are literally equal. -/
theorem kernel_unchanged {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hkill : KillsKernel H phi)
    (hpy : phi y = false) (x : Vec n) :
    update H phi v x = zero m ↔ H x = zero m := by
  constructor
  · intro hx
    have hc : H (correction phi y x) = zero m := (update_factorization H phi hy x).trans hx
    have hp : phi x = false := (correction_phi_zero phi hpy x).symm.trans (hkill _ hc)
    have he := (update_zero_iff H phi v x).mp hx
    simpa [scale, hp] using he
  · intro hx
    apply (update_zero_iff H phi v x).mpr
    simpa [scale, hkill x hx] using hx

/-- If the update vector is outside im H, both Hx and phi(x) must vanish. -/
theorem kernel_nonimage {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} (hnon : ∀ y, H y ≠ v) (x : Vec n) :
    update H phi v x = zero m ↔ H x = zero m ∧ phi x = false := by
  constructor
  · intro hx
    have he := (update_zero_iff H phi v x).mp hx
    cases hp : phi x
    · exact ⟨by simpa [scale, hp] using he, rfl⟩
    · have hbad : H x = v := by simpa [scale, hp] using he
      exact False.elim (hnon x hbad)
  · rintro ⟨hx, hp⟩
    apply (update_zero_iff H phi v x).mpr
    simpa [scale, hp] using hx

abbrev Kernel {n m : Nat} (H : Linear n m) := {x : Vec n // H x = zero m}
abbrev UpdatedKernel {n m : Nat} (H : Linear n m) (phi : Functional n) (v : Vec m) :=
  {x : Vec n // update H phi v x = zero m}

/-- With phi(y)=0, correction gives exact inverse maps between the kernels. -/
def involutionToKernel {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v)
    (x : UpdatedKernel H phi v) : Kernel H :=
  ⟨correction phi y x.val, (update_factorization H phi hy x.val).trans x.property⟩

def involutionFromKernel {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = false)
    (x : Kernel H) : UpdatedKernel H phi v := by
  refine ⟨correction phi y x.val, ?_⟩
  rw [← update_factorization H phi hy, correction_involution phi hpy]
  exact x.property

theorem involution_left_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = false)
    (x : Kernel H) :
    involutionToKernel H phi hy (involutionFromKernel H phi hy hpy x) = x := by
  apply Subtype.ext
  exact correction_involution phi hpy x.val

theorem involution_right_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = false)
    (x : UpdatedKernel H phi v) :
    involutionFromKernel H phi hy hpy (involutionToKernel H phi hy x) = x := by
  apply Subtype.ext
  exact correction_involution phi hpy x.val

/-- The kernel intersection used in the general phi(y)=1 case. -/
abbrev KernelIntersection {n m : Nat} (H : Linear n m) (phi : Functional n) :=
  {x : Vec n // H x = zero m ∧ phi x = false}

theorem translate_phi {n : Nat} (phi : Functional n) {y z : Vec n}
    (hy : phi y = true) (hz : phi z = false) (b : Bool) :
    phi (add z (scale b y)) = b := by
  rw [phi.map_add, hz, functional_scale, hy]
  cases b <;> rfl

theorem translate_image {n m : Nat} (H : Linear n m) {v : Vec m} {y z : Vec n}
    (hy : H y = v) (hz : H z = zero m) (b : Bool) :
    H (add z (scale b y)) = scale b v := by
  rw [H.map_add, hz, linear_scale, hy, zero_add]

def doubleToUpdated {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = true)
    (p : KernelIntersection H phi × Bool) : UpdatedKernel H phi v := by
  refine ⟨add p.1.val (scale p.2 y), ?_⟩
  apply (update_zero_iff H phi v _).mpr
  rw [translate_phi phi hpy p.1.property.2]
  exact translate_image H hy p.1.property.1 p.2

def updatedToDouble {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = true)
    (x : UpdatedKernel H phi v) : KernelIntersection H phi × Bool :=
  (⟨correction phi y x.val,
    (update_factorization H phi hy x.val).trans x.property,
    correction_phi_one phi hpy x.val⟩, phi x.val)

theorem double_left_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = true)
    (p : KernelIntersection H phi × Bool) :
    updatedToDouble H phi hy hpy (doubleToUpdated H phi hy hpy p) = p := by
  apply Prod.ext
  · apply Subtype.ext
    change correction phi y (add p.1.val (scale p.2 y)) = p.1.val
    unfold correction
    rw [translate_phi phi hpy p.1.property.2]
    exact add_cancel _ _
  · exact translate_phi phi hpy p.1.property.2 p.2

theorem double_right_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = true)
    (x : UpdatedKernel H phi v) :
    doubleToUpdated H phi hy hpy (updatedToDouble H phi hy hpy x) = x := by
  apply Subtype.ext
  exact add_cancel x.val (scale (phi x.val) y)

/-- The literal span/coset description, valid without phi killing ker H. -/
theorem kernel_one_cosets {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hpy : phi y = true) (x : Vec n) :
    update H phi v x = zero m ↔
      ∃ z, H z = zero m ∧ phi z = false ∧ ∃ b : Bool, x = add z (scale b y) := by
  constructor
  · intro hx
    refine ⟨correction phi y x, (update_factorization H phi hy x).trans hx,
      correction_phi_one phi hpy x, phi x, ?_⟩
    exact (add_cancel x (scale (phi x) y)).symm
  · rintro ⟨z, hz, hpz, b, rfl⟩
    exact (doubleToUpdated H phi hy hpy (⟨z, hz, hpz⟩, b)).property

/-- Under the annihilator hypothesis the intersection in the preceding theorem is ker H. -/
theorem kernel_one_full_cosets {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hkill : KillsKernel H phi)
    (hpy : phi y = true) (x : Vec n) :
    update H phi v x = zero m ↔
      ∃ z, H z = zero m ∧ ∃ b : Bool, x = add z (scale b y) := by
  rw [kernel_one_cosets H phi hy hpy]
  constructor
  · rintro ⟨z, hz, _, b, hx⟩
    exact ⟨z, hz, b, hx⟩
  · rintro ⟨z, hz, b, hx⟩
    exact ⟨z, hz, hkill z hz, b, hx⟩

theorem image_vector_nonzero {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hkill : KillsKernel H phi)
    (hpy : phi y = true) : v ≠ zero m := by
  intro hv
  have hp := hkill y (hy.trans hv)
  rw [hpy] at hp
  contradiction

/-- Literal inverse maps ker H × F₂ ↔ ker H' in the rank-decrease case. -/
def kernelDoubleForward {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hkill : KillsKernel H phi)
    (hpy : phi y = true) (p : Kernel H × Bool) : UpdatedKernel H phi v :=
  doubleToUpdated H phi hy hpy (⟨p.1.val, p.1.property, hkill _ p.1.property⟩, p.2)

def kernelDoubleBackward {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (x : UpdatedKernel H phi v) : Kernel H × Bool :=
  (involutionToKernel H phi hy x, phi x.val)

theorem kernel_double_left_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hkill : KillsKernel H phi)
    (hpy : phi y = true) (p : Kernel H × Bool) :
    kernelDoubleBackward H phi hy (kernelDoubleForward H phi hy hkill hpy p) = p := by
  apply Prod.ext
  · apply Subtype.ext
    change correction phi y (add p.1.val (scale p.2 y)) = p.1.val
    unfold correction
    rw [translate_phi phi hpy (hkill _ p.1.property)]
    exact add_cancel _ _
  · exact translate_phi phi hpy (hkill _ p.1.property) p.2

theorem kernel_double_right_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y : Vec n} (hy : H y = v) (hkill : KillsKernel H phi)
    (hpy : phi y = true) (x : UpdatedKernel H phi v) :
    kernelDoubleForward H phi hy hkill hpy (kernelDoubleBackward H phi hy x) = x := by
  apply Subtype.ext
  exact add_cancel x.val (scale (phi x.val) y)

/-- A nonzero restriction to ker H permits a solution y with phi(y)=0. -/
theorem choose_zero_solution {n m : Nat} (H : Linear n m) (phi : Functional n)
    {v : Vec m} {y z : Vec n} (hy : H y = v) (hz : H z = zero m)
    (hpz : phi z = true) : ∃ t, H t = v ∧ phi t = false := by
  cases hpy : phi y
  · exact ⟨y, hy, hpy⟩
  · refine ⟨add y z, ?_, ?_⟩
    · rw [H.map_add, hy, hz, add_zero]
    · rw [phi.map_add, hpy, hpz]
      rfl

/-- A nonzero functional on ker H splits that kernel into two exact cosets. -/
def kernelSplitForward {n m : Nat} (H : Linear n m) (phi : Functional n)
    {y : Vec n} (hy : H y = zero m) (_hpy : phi y = true)
    (p : KernelIntersection H phi × Bool) : Kernel H := by
  refine ⟨add p.1.val (scale p.2 y), ?_⟩
  rw [translate_image H hy p.1.property.1, scale_zero]

def kernelSplitBackward {n m : Nat} (H : Linear n m) (phi : Functional n)
    {y : Vec n} (hy : H y = zero m) (hpy : phi y = true)
    (x : Kernel H) : KernelIntersection H phi × Bool := by
  refine (⟨correction phi y x.val, ?_, correction_phi_one phi hpy x.val⟩, phi x.val)
  rw [update_factorization H phi hy, update_zero_vector]
  exact x.property

theorem kernel_split_left_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {y : Vec n} (hy : H y = zero m) (hpy : phi y = true)
    (p : KernelIntersection H phi × Bool) :
    kernelSplitBackward H phi hy hpy (kernelSplitForward H phi hy hpy p) = p := by
  apply Prod.ext
  · apply Subtype.ext
    change correction phi y (add p.1.val (scale p.2 y)) = p.1.val
    unfold correction
    rw [translate_phi phi hpy p.1.property.2]
    exact add_cancel _ _
  · exact translate_phi phi hpy p.1.property.2 p.2

theorem kernel_split_right_inverse {n m : Nat} (H : Linear n m) (phi : Functional n)
    {y : Vec n} (hy : H y = zero m) (hpy : phi y = true) (x : Kernel H) :
    kernelSplitForward H phi hy hpy (kernelSplitBackward H phi hy hpy x) = x := by
  apply Subtype.ext
  exact add_cancel x.val (scale (phi x.val) y)

#print axioms functional_constant_on_fibers
#print axioms update_factorization
#print axioms correction_involution
#print axioms kernel_unchanged
#print axioms kernel_nonimage
#print axioms involution_left_inverse
#print axioms involution_right_inverse
#print axioms double_left_inverse
#print axioms double_right_inverse
#print axioms kernel_one_cosets
#print axioms kernel_one_full_cosets
#print axioms image_vector_nonzero
#print axioms kernel_double_left_inverse
#print axioms kernel_double_right_inverse
#print axioms update_map_add
#print axioms choose_zero_solution
#print axioms kernel_split_left_inverse
#print axioms kernel_split_right_inverse

end RankOneFibers117
