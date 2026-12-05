import Std

/-! Algebraic core of the binary-quotient adjacent-log-spectrum theorem.
    No analytic or regular-language asymptotics are asserted by this file. -/
namespace MaltsevBinaryAgent71

abbrev Op3 (A : Type) := A → A → A → A

def Maltsev {A : Type} (p : Op3 A) : Prop :=
  (∀ x y, p x y y = x) ∧ (∀ x y, p x x y = y)

def coordP {ι A : Type} (p : Op3 A) (x y z : ι → A) : ι → A :=
  fun i => p (x i) (y i) (z i)

def AgreeOff {ι A : Type} (i : ι) (x y : ι → A) : Prop :=
  ∀ j, j ≠ i → x j = y j

def Essential {ι A B : Type} (h : (ι → A) → B) (i : ι) : Prop :=
  ∃ x y, AgreeOff i x y ∧ h x ≠ h y

def Hom3 {ι A B : Type} (p : Op3 A) (q : Op3 B) (h : (ι → A) → B) : Prop :=
  ∀ x y z, h (coordP p x y z) = q (h x) (h y) (h z)

-- A literal coordinate-fiber version of Mal'cev image lifting.
theorem liftOff {ι A B : Type} (p : Op3 A) (q : Op3 B)
    (hp : Maltsev p) (hq : Maltsev q) (h : (ι → A) → B)
    (hh : Hom3 p q h) (i : ι) (x u v : ι → A)
    (huv : AgreeOff i u v) (hx : h x = h u) :
    ∃ z, AgreeOff i x z ∧ h z = h v := by
  refine ⟨coordP p x u v, ?_, ?_⟩
  · intro j hj
    simp only [coordP, ← huv j hj, hp.1]
  · rw [hh x u v, hx, hq.2]

theorem bool_eq_or_eq_of_ne {a b c : Bool} (h : a ≠ b) : c = a ∨ c = b := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem bool_ne_iff_not {a b : Bool} : a ≠ b ↔ a = !b := by
  cases a <;> cases b <;> decide

def toggle {ι : Type} [DecidableEq ι] (x : ι → Bool) (i : ι) : ι → Bool :=
  fun j => if j = i then !x j else x j

theorem toggle_off {ι : Type} [DecidableEq ι] (x : ι → Bool) (i : ι) :
    AgreeOff i x (toggle x i) := by
  intro j hj
  simp [toggle, hj]

theorem toggle_at {ι : Type} [DecidableEq ι] (x : ι → Bool) (i : ι) :
    toggle x i i = !x i := by simp [toggle]

-- If a Boolean output depends on a coordinate, every coordinate line flips.
theorem essential_toggle {ι : Type} [DecidableEq ι]
    (p : Op3 Bool) (hp : Maltsev p) (h : (ι → Bool) → Bool)
    (hh : Hom3 p p h) (i : ι) (he : Essential h i) (x : ι → Bool) :
    h (toggle x i) = !h x := by
  obtain ⟨u,v,huv,hn⟩ := he
  have hz : ∃ z, AgreeOff i x z ∧ h z ≠ h x := by
    rcases bool_eq_or_eq_of_ne (c := h x) hn with hu | hv
    · obtain ⟨z,hz,hval⟩ := liftOff p p hp hp h hh i x u v huv hu
      refine ⟨z,hz,?_⟩
      rw [hval,hu]
      exact Ne.symm hn
    · have hrev : AgreeOff i v u := by
        intro j hj
        exact (huv j hj).symm
      obtain ⟨z,hz,hval⟩ := liftOff p p hp hp h hh i x v u hrev hv
      refine ⟨z,hz,?_⟩
      rw [hval,hv]
      exact hn
  obtain ⟨z,hz,hnz⟩ := hz
  have hzi : z i ≠ x i := by
    intro hi
    have heq : z = x := by
      funext j
      by_cases hj : j = i
      · subst j; exact hi
      · exact (hz j hj).symm
    exact hnz (congrArg h heq)
  have heq : z = toggle x i := by
    funext j
    by_cases hj : j = i
    · subst j
      rw [toggle_at]
      exact bool_ne_iff_not.mp hzi
    · simp [toggle, hj, hz j hj]
  rw [← heq]
  exact bool_ne_iff_not.mp hnz

-- A closed Boolean relation with a private fork in each coordinate is full.
def Closed3 {ι A : Type} (p : Op3 A) (R : (ι → A) → Prop) : Prop :=
  ∀ x y z, R x → R y → R z → R (coordP p x y z)

def PrivateFork {ι A : Type} (R : (ι → A) → Prop) (i : ι) : Prop :=
  ∃ u v, R u ∧ R v ∧ AgreeOff i u v ∧ u i ≠ v i

theorem patch_bool {ι : Type} (p : Op3 Bool) (hp : Maltsev p)
    (R : (ι → Bool) → Prop) (hc : Closed3 p R) (i : ι)
    (hf : PrivateFork R i) (x : ι → Bool) (hx : R x) (b : Bool) :
    ∃ z, R z ∧ AgreeOff i x z ∧ z i = b := by
  by_cases hb : x i = b
  · exact ⟨x,hx,fun _ _ => rfl,hb⟩
  obtain ⟨u,v,hu,hv,hoff,hn⟩ := hf
  rcases bool_eq_or_eq_of_ne (c := x i) hn with hxu | hxv
  · refine ⟨coordP p x u v,hc x u v hx hu hv,?_,?_⟩
    · intro j hj
      simp [coordP, ← hoff j hj, hp.1]
    · simp only [coordP, hxu, hp.2]
      cases hxi : x i <;> cases bu : u i <;> cases bv : v i <;> cases b <;> simp_all
  · refine ⟨coordP p x v u,hc x v u hx hv hu,?_,?_⟩
    · intro j hj
      simp [coordP, hoff j hj, hp.1]
    · simp only [coordP, hxv, hp.2]
      cases hxi : x i <;> cases bu : u i <;> cases bv : v i <;> cases b <;> simp_all

theorem patch_list {ι : Type} [DecidableEq ι] (p : Op3 Bool) (hp : Maltsev p)
    (R : (ι → Bool) → Prop) (hc : Closed3 p R)
    (hf : ∀ i, PrivateFork R i) (target : ι → Bool)
    (xs : List ι) (x : ι → Bool) (hx : R x) :
    ∃ z, R z ∧ ∀ i, i ∈ xs → z i = target i := by
  induction xs with
  | nil => exact ⟨x,hx,by simp⟩
  | cons i xs ih =>
    obtain ⟨y,hy,hym⟩ := ih
    obtain ⟨z,hz,hoff,hzi⟩ := patch_bool p hp R hc i (hf i) y hy (target i)
    refine ⟨z,hz,?_⟩
    intro j hj
    by_cases hji : j = i
    · subst j; exact hzi
    · have hjx : j ∈ xs := by simpa [List.mem_cons, hji] using hj
      rw [← hoff j hji, hym j hjx]

theorem private_forks_full {ι : Type} [DecidableEq ι]
    (cover : List ι) (hall : ∀ i, i ∈ cover)
    (p : Op3 Bool) (hp : Maltsev p) (R : (ι → Bool) → Prop)
    (hc : Closed3 p R) (hne : ∃ x, R x) (hf : ∀ i, PrivateFork R i) :
    ∀ target, R target := by
  intro target
  obtain ⟨x,hx⟩ := hne
  obtain ⟨z,hz,hmatch⟩ := patch_list p hp R hc hf target cover x hx
  have heq : z = target := funext (fun i => hmatch i (hall i))
  rwa [heq] at hz

-- Two essential coordinates force every preserved Boolean operation to be affine.
def assign2 {ι : Type} [DecidableEq ι] (x : ι → Bool) (i j : ι) (a b : Bool) : ι → Bool :=
  fun k => if k = i then a else if k = j then b else x k

theorem assign_toggle_i {ι : Type} [DecidableEq ι] (x : ι → Bool) (i j : ι) (a b : Bool) :
    toggle (assign2 x i j a b) i = assign2 x i j (!a) b := by
  funext k
  by_cases h : k = i <;> simp [toggle,assign2,h]

theorem assign_toggle_j {ι : Type} [DecidableEq ι] (x : ι → Bool) (i j : ι)
    (hij : i ≠ j) (a b : Bool) :
    toggle (assign2 x i j a b) j = assign2 x i j a (!b) := by
  funext k
  by_cases hk : k = j
  · subst k
    simp [toggle,assign2,Ne.symm hij]
  · by_cases hi : k = i <;> simp [toggle,assign2,hk,hi,hij]

theorem section_xor {ι : Type} [DecidableEq ι]
    (p : Op3 Bool) (hp : Maltsev p) (h : (ι → Bool) → Bool)
    (hh : Hom3 p p h) (i j : ι) (hij : i ≠ j)
    (hi : Essential h i) (hj : Essential h j) (x : ι → Bool) (a b : Bool) :
    h (assign2 x i j a b) = Bool.xor (h (assign2 x i j false false)) (Bool.xor a b) := by
  have fi (a b : Bool) : h (assign2 x i j (!a) b) = !h (assign2 x i j a b) := by
    rw [← assign_toggle_i]
    exact essential_toggle p hp h hh i hi _
  have fj (a b : Bool) : h (assign2 x i j a (!b)) = !h (assign2 x i j a b) := by
    rw [← assign_toggle_j x i j hij]
    exact essential_toggle p hp h hh j hj _
  have h10 : h (assign2 x i j true false) = !h (assign2 x i j false false) := by simpa using fi false false
  have h01 : h (assign2 x i j false true) = !h (assign2 x i j false false) := by simpa using fj false false
  have h11 : h (assign2 x i j true true) = h (assign2 x i j false false) := by
    calc
      h (assign2 x i j true true) = !h (assign2 x i j false true) := by simpa using fi false true
      _ = h (assign2 x i j false false) := by simp [h01]
  cases a <;> cases b <;> simp [h10,h01,h11,Bool.xor]

def coordOp {ι κ : Type} (g : (κ → Bool) → Bool) (rows : κ → ι → Bool) : ι → Bool :=
  fun i => g (fun k => rows k i)

def Preserves {ι κ : Type} (h : (ι → Bool) → Bool) (g : (κ → Bool) → Bool) : Prop :=
  ∀ rows : κ → ι → Bool, h (coordOp g rows) = g (fun k => h (rows k))

def Affine {κ : Type} (g : (κ → Bool) → Bool) : Prop :=
  ∀ u v w : κ → Bool,
    g (fun k => Bool.xor (u k) (Bool.xor (v k) (w k))) = Bool.xor (g u) (Bool.xor (g v) (g w))

theorem coord_assign2 {ι κ : Type} [DecidableEq ι] (g : (κ → Bool) → Bool)
    (x : ι → Bool) (i j : ι) (hij : i ≠ j) (u v : κ → Bool) :
    coordOp g (fun k => assign2 x i j (u k) (v k)) =
      assign2 (fun l => g (fun _ => x l)) i j (g u) (g v) := by
  funext l
  by_cases hli : l = i
  · subst l
    simp [coordOp,assign2]
  · by_cases hlj : l = j
    · subst l
      simp [coordOp,assign2,hli]
    · simp [coordOp,assign2,hli,hlj]

theorem shifted_law_affine {κ : Type} (g : (κ → Bool) → Bool) (c d : Bool)
    (law : ∀ u v : κ → Bool,
      g (fun k => Bool.xor c (Bool.xor (u k) (v k))) = Bool.xor d (Bool.xor (g u) (g v))) :
    Affine g := by
  intro u v w
  let uv : κ → Bool := fun k => Bool.xor c (Bool.xor (u k) (v k))
  have heq : (fun k => Bool.xor c (Bool.xor (uv k) (w k))) =
      (fun k => Bool.xor (u k) (Bool.xor (v k) (w k))) := by
    funext k
    dsimp [uv]
    cases c <;> cases u k <;> cases v k <;> cases w k <;> rfl
  rw [← heq, law uv w]
  have huv : g uv = Bool.xor d (Bool.xor (g u) (g v)) := law u v
  rw [huv]
  cases d <;> cases g u <;> cases g v <;> cases g w <;> rfl

theorem two_essential_forces_affine {ι κ : Type} [DecidableEq ι]
    (p : Op3 Bool) (hp : Maltsev p) (h : (ι → Bool) → Bool)
    (hh : Hom3 p p h) (i j : ι) (hij : i ≠ j)
    (hi : Essential h i) (hj : Essential h j)
    (g : (κ → Bool) → Bool) (hg : Preserves h g) : Affine g := by
  let x : ι → Bool := fun _ => false
  let x' : ι → Bool := fun l => g (fun _ => x l)
  let c := h (assign2 x i j false false)
  let d := h (assign2 x' i j false false)
  apply shifted_law_affine g c d
  intro u v
  have hcomp := hg (fun k => assign2 x i j (u k) (v k))
  rw [coord_assign2 g x i j hij u v] at hcomp
  have hsection : (fun k => h (assign2 x i j (u k) (v k))) =
      (fun k => Bool.xor c (Bool.xor (u k) (v k))) := by
    funext k
    exact section_xor p hp h hh i j hij hi hj x (u k) (v k)
  rw [hsection] at hcomp
  have hout := section_xor p hp h hh i j hij hi hj x' (g u) (g v)
  exact hcomp.symm.trans hout

theorem nonaffine_one_essential {ι κ : Type} [DecidableEq ι]
    (p : Op3 Bool) (hp : Maltsev p) (h : (ι → Bool) → Bool)
    (hh : Hom3 p p h) (g : (κ → Bool) → Bool) (hg : Preserves h g)
    (hn : ¬ Affine g) (i j : ι) (hi : Essential h i) (hj : Essential h j) : i = j := by
  by_cases hij : i = j
  · exact hij
  · exact False.elim (hn (two_essential_forces_affine p hp h hh i j hij hi hj g hg))

-- Affine maps are determined by the value at zero and the coordinate differences;
-- the two-coordinate duplicate operation has a kernel of size at most two.
-- The latter reduces to the following literal Boolean coefficient law.
theorem xor_pair_kernel (a b c d : Bool) (h : Bool.xor a b = Bool.xor c d) :
    (a = c ∧ b = d) ∨ (a = !c ∧ b = !d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [Bool.xor]

-- Exact prefix-fiber lifting with a fixed quotient of the term operation.
def PrefixEq {ι A : Type} (before : ι → ι → Prop) (i : ι) (x y : ι → A) : Prop :=
  ∀ j, before j i → x j = y j

def QuotEq {ι A B : Type} (q : A → B) (x y : ι → A) : Prop :=
  ∀ j, q (x j) = q (y j)

def PrefixFork {ι A B : Type} (R : (ι → A) → Prop) (before : ι → ι → Prop)
    (q : A → B) (i : ι) (a b : A) : Prop :=
  ∃ x y, R x ∧ R y ∧ PrefixEq before i x y ∧ QuotEq q x y ∧ x i = a ∧ y i = b

theorem prefix_fork_lift {ι A B : Type} (p : Op3 A) (pB : Op3 B)
    (hp : Maltsev p) (hB : Maltsev pB) (q : A → B)
    (hq : ∀ a b c, q (p a b c) = pB (q a) (q b) (q c))
    (R : (ι → A) → Prop) (hc : Closed3 p R) (before : ι → ι → Prop)
    (i : ι) (x : ι → A) (hx : R x) (b : A)
    (hf : PrefixFork R before q i (x i) b) :
    ∃ z, R z ∧ PrefixEq before i x z ∧ QuotEq q x z ∧ z i = b := by
  obtain ⟨u,v,hu,hv,hpre,hquo,hi,hbi⟩ := hf
  refine ⟨coordP p x u v,hc x u v hx hu hv,?_,?_,?_⟩
  · intro j hj
    simp [coordP, ← hpre j hj, hp.1]
  · intro j
    simp [coordP,hq,← hquo j,hB.1]
  · simp [coordP,hi,hbi,hp.2]

theorem prefix_fork_exact {ι A B : Type} (p : Op3 A) (pB : Op3 B)
    (hp : Maltsev p) (hB : Maltsev pB) (q : A → B)
    (hq : ∀ a b c, q (p a b c) = pB (q a) (q b) (q c))
    (R : (ι → A) → Prop) (hc : Closed3 p R) (before : ι → ι → Prop)
    (i : ι) (x : ι → A) (hx : R x) (b : A) :
    PrefixFork R before q i (x i) b ↔
      ∃ z, R z ∧ PrefixEq before i x z ∧ QuotEq q x z ∧ z i = b := by
  constructor
  · exact prefix_fork_lift p pB hp hB q hq R hc before i x hx b
  · intro h
    obtain ⟨z,hz,hpre,hquo,hzi⟩ := h
    exact ⟨x,z,hx,hz,hpre,hquo,rfl,hzi⟩

-- Restriction along an order-preserving embedding can only enlarge the fork.
-- In the application the embedding is the ordered variable-duplication map.
theorem prefix_fork_restrict {ι κ A B : Type} (d : ι → κ)
    (small : ι → ι → Prop) (large : κ → κ → Prop)
    (hord : ∀ i j, small i j → large (d i) (d j))
    (R : (ι → A) → Prop) (S : (κ → A) → Prop)
    (hr : ∀ t, S t → R (t ∘ d)) (q : A → B) (i : ι) (a b : A)
    (hf : PrefixFork S large q (d i) a b) : PrefixFork R small q i a b := by
  obtain ⟨u,v,hu,hv,hpre,hquo,hai,hbi⟩ := hf
  refine ⟨u ∘ d,v ∘ d,hr u hu,hr v hv,?_,?_,hai,hbi⟩
  · intro j hj
    exact hpre (d j) (hord j i hj)
  · intro j
    exact hquo (d j)

-- A finite binary-weight partition factorizes over independent blocks.
-- The list contains all output exponents for each of the two choices.
def blockEnergies : List (Nat × Nat) → List Nat
  | [] => [0]
  | (u,v)::bs => (blockEnergies bs).map (fun n => u+n) ++
                  (blockEnergies bs).map (fun n => v+n)

def zWeight (l : List Nat) : Nat := (l.map (fun n => 2^n)).sum

def zProduct : List (Nat × Nat) → Nat
  | [] => 1
  | (u,v)::bs => (2^u + 2^v)*zProduct bs

theorem zWeight_append (a b : List Nat) : zWeight (a++b) = zWeight a + zWeight b := by
  simp [zWeight,List.map_append,List.sum_append]

theorem zWeight_shift (u : Nat) (a : List Nat) :
    zWeight (a.map (fun n => u+n)) = 2^u * zWeight a := by
  induction a with
  | nil => simp [zWeight]
  | cons n ns ih =>
    simp only [List.map_cons,zWeight,List.sum_cons] at ih ⊢
    rw [Nat.pow_add, ih, Nat.mul_add]

theorem independent_partition (bs : List (Nat × Nat)) : zWeight (blockEnergies bs) = zProduct bs := by
  induction bs with
  | nil => simp [zWeight,blockEnergies,zProduct]
  | cons b bs ih =>
    obtain ⟨u,v⟩ := b
    simp only [blockEnergies,zProduct,zWeight_append,zWeight_shift,ih,Nat.add_mul]

#print axioms liftOff
#print axioms essential_toggle
#print axioms patch_list
#print axioms private_forks_full
#print axioms section_xor
#print axioms shifted_law_affine
#print axioms two_essential_forces_affine
#print axioms nonaffine_one_essential
#print axioms xor_pair_kernel
#print axioms prefix_fork_lift
#print axioms prefix_fork_exact
#print axioms prefix_fork_restrict
#print axioms independent_partition

end MaltsevBinaryAgent71
