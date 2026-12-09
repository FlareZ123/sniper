import Std

namespace ScalarRigidity12
abbrev K := BitVec 7

def xt (x : K) : K := (x <<< 1) ^^^ (if x[6] then 3 else 0)
def mul (x y : K) : K :=
  (if y[0] then x else 0) ^^^
  (if y[1] then xt x else 0) ^^^
  (if y[2] then xt (xt x) else 0) ^^^
  (if y[3] then xt (xt (xt x)) else 0) ^^^
  (if y[4] then xt (xt (xt (xt x))) else 0) ^^^
  (if y[5] then xt (xt (xt (xt (xt x)))) else 0) ^^^
  (if y[6] then xt (xt (xt (xt (xt (xt x))))) else 0)

def fieldElems : List K := (List.range 128).map (BitVec.ofNat 7)

theorem mem_fieldElems (x : K) : x ∈ fieldElems := by
  have h : x.toNat ∈ List.range 128 := List.mem_range.mpr x.isLt
  exact List.mem_map.mpr ⟨x.toNat, h, by simp⟩

-- Closed finite computations use kernel reduction, not native_decide/bv_decide.
theorem xor_left_comm (a b c : K) : a ^^^ (b ^^^ c) = b ^^^ (a ^^^ c) := by
  rw [← BitVec.xor_assoc, BitVec.xor_comm a b, BitVec.xor_assoc]

theorem xt_xor (x y : K) : xt (x ^^^ y) = xt x ^^^ xt y := by
  unfold xt
  rw [BitVec.shiftLeft_xor_distrib]
  simp only [BitVec.getElem_xor]
  cases hx : x[6] <;> cases hy : y[6] <;>
    simp [BitVec.xor_assoc, xor_left_comm, BitVec.xor_comm]
  rw [← BitVec.xor_assoc]; simp

theorem xt_ite (b : Bool) (x : K) : xt (if b then x else 0) = (if b then xt x else 0) := by
  cases b <;> simp [xt]

theorem xt_mul (x y : K) : xt (mul x y) = mul (xt x) y := by
  unfold mul
  simp only [xt_xor, xt_ite]
 theorem one_mul (x : K) : mul 1 x = x := by
  have h : (fieldElems.all fun a => mul 1 a == a) = true := by decide
  exact beq_iff_eq.mp (List.all_eq_true.mp h x (mem_fieldElems x))
 theorem zero_mul (x : K) : mul 0 x = 0 := by
  have h : (fieldElems.all fun a => mul 0 a == 0) = true := by decide
  exact beq_iff_eq.mp (List.all_eq_true.mp h x (mem_fieldElems x))

def pow2 : Nat → K
  | 0 => 1
  | n+1 => xt (pow2 n)

def powers : List K := (List.range 127).map pow2

-- A finite certificate in the actual polynomial basis (not a group axiom).
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
 theorem orbit_cover (z : K) (hz : z ≠ 0) : ∃ n : Nat, pow2 n = z := by
  have h : (List.range 128).all (fun n => n == 0 || powers.contains (BitVec.ofNat 7 n)) = true := by decide
  have hm : z.toNat ∈ List.range 128 := List.mem_range.mpr z.isLt
  have hp := List.all_eq_true.mp h z.toNat hm
  have h0 : (z.toNat == 0) = false := by
    apply beq_eq_false_iff_ne.mpr
    intro eq
    apply hz
    exact BitVec.eq_of_toNat_eq eq
  rw [h0, Bool.false_or] at hp
  have he : BitVec.ofNat 7 z.toNat = z := by simp
  rw [he] at hp
  have hm2 := List.contains_iff_mem.mp hp
  simp [powers] at hm2
  obtain ⟨n, _, hn⟩ := hm2
  exact ⟨n, hn⟩

-- If the finite prefix test excludes a nonconstant adjacent slope everywhere,
-- this theorem promotes the local obstruction to an arbitrary additive map.
theorem adjacent_scalar (H : K → K) (hz : H 0 = 0)
    (step : ∀ x : K, H (xt x) = xt (H x)) :
    ∀ x : K, H x = mul x (H 1) := by
  have aux : ∀ n : Nat, H (pow2 n) = mul (pow2 n) (H 1) := by
    intro n
    induction n with
    | zero => change H 1 = mul 1 (H 1); rw [one_mul]
    | succ n ih => simp only [pow2, step, ih, xt_mul]
  intro x
  by_cases hx : x = 0
  · subst x; rw [hz, zero_mul]
  · obtain ⟨n, rfl⟩ := orbit_cover x hx
    exact aux n

-- Explicit scalar action and local-to-global theorem for triple-valued maps.
def shft : Nat → K → K
  | 0, x => x
  | n+1, x => xt (shft n x)

theorem shft_add (m n : Nat) (x : K) : shft m (shft n x) = shft (m+n) x := by
  induction m with
  | zero => simp [shft]
  | succ m ih => rw [Nat.succ_add]; simp [shft, ih]

theorem shft_xor (n : Nat) (x y : K) : shft n (x ^^^ y) = shft n x ^^^ shft n y := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [shft, ih, xt_xor]

theorem shft_mul (n : Nat) (x y : K) : shft n (mul x y) = mul (shft n x) y := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [shft, ih, xt_mul]

theorem shft_zero (n : Nat) : shft n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => change xt (shft n 0) = 0; rw [ih]; decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
 theorem shft_cycle (x : K) : shft 127 x = x := by
  have h : (fieldElems.all fun a => shft 127 a == a) = true := by decide
  exact beq_iff_eq.mp (List.all_eq_true.mp h x (mem_fieldElems x))

theorem shft_inverse (n : Nat) (hn : n ≤ 127) (x : K) : shft (127-n) (shft n x) = x := by
  rw [shft_add, Nat.sub_add_cancel hn, shft_cycle]

theorem shft_inverse' (n : Nat) (hn : n ≤ 127) (x : K) : shft n (shft (127-n) x) = x := by
  rw [shft_add, Nat.add_comm, Nat.sub_add_cancel hn, shft_cycle]

theorem shft_nonzero (n : Nat) (hn : n ≤ 127) (x : K) (hx : x ≠ 0) : shft n x ≠ 0 := by
  intro h
  have e := shft_inverse n hn x
  rw [h, shft_zero] at e
  exact hx e.symm

theorem shft_one (n : Nat) : shft n 1 = pow2 n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [shft, pow2, ih]

theorem shft_xt (n : Nat) (x : K) : shft n (xt x) = xt (shft n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [shft, ih]

theorem orbit_cover_bounded (z : K) (hz : z ≠ 0) : ∃ n : Nat, n < 127 ∧ shft n 1 = z := by
  have h : (List.range 128).all (fun n => n == 0 || powers.contains (BitVec.ofNat 7 n)) = true := by decide
  have hm : z.toNat ∈ List.range 128 := List.mem_range.mpr z.isLt
  have hp := List.all_eq_true.mp h z.toNat hm
  have h0 : (z.toNat == 0) = false := by
    apply beq_eq_false_iff_ne.mpr
    intro eq
    apply hz
    exact BitVec.eq_of_toNat_eq eq
  rw [h0, Bool.false_or] at hp
  have he : BitVec.ofNat 7 z.toNat = z := by simp
  rw [he] at hp
  have hm2 := List.contains_iff_mem.mp hp
  simp [powers] at hm2
  obtain ⟨n, hn, heq⟩ := hm2
  exact ⟨n, hn, by rw [shft_one, heq]⟩

abbrev V := Fin 3 → K

def scale (x : K) (v : V) : V := fun i => mul x (v i)
def vxor (u v : V) : V := fun i => u i ^^^ v i

def Additive (H : K → V) : Prop := ∀ x y, H (x ^^^ y) = vxor (H x) (H y)
def Allowed (L : V → Prop) (H : K → V) (x : K) : Prop := ∃ v, L v ∧ H x = scale x v

-- The finite test enumerates restrictions to the polynomial-basis span of 1,2,4,8.
-- It need only exclude the case H(2) ≠ xt(H(1)); H is not assumed K-linear.
def PrefixRigid (L : V → Prop) : Prop := ∀ H : K → V, Additive H →
  (∀ x : K, x ≠ 0 → x.toNat < 16 → Allowed L H x) →
  ∀ i, H 2 i = xt (H 1 i)

set_option maxHeartbeats 0 in
 theorem local_to_global (L : V → Prop) (hlocal : PrefixRigid L) (H : K → V)
    (ha : Additive H) (hgood : ∀ x, x ≠ 0 → Allowed L H x) :
    ∀ x, H x = scale x (H 1) := by
  have hz : ∀ i, H 0 i = 0 := by
    intro i
    have e := congrFun (ha 0 0) i
    simpa [vxor] using e
  have hstep : ∀ x i, H (xt x) i = xt (H x i) := by
    intro x i
    by_cases hx : x = 0
    · subst x
      have e : xt 0 = 0 := by decide
      rw [e, hz i, e]
    obtain ⟨n, hn, heq⟩ := orbit_cover_bounded x hx
    have hn' : n ≤ 127 := by omega
    let G : K → V := fun a j => shft (127-n) (H (shft n a) j)
    have ga : Additive G := by
      intro a b
      funext j
      dsimp [G, vxor]
      rw [shft_xor, ha]
      exact shft_xor _ _ _
    have gg : ∀ a : K, a ≠ 0 → a.toNat < 16 → Allowed L G a := by
      intro a hna _
      obtain ⟨v, hv, he⟩ := hgood (shft n a) (shft_nonzero n hn' a hna)
      refine ⟨v, hv, ?_⟩
      funext j
      change shft (127-n) (H (shft n a) j) = mul a (v j)
      rw [he]
      change shft (127-n) (mul (shft n a) (v j)) = mul a (v j)
      rw [shft_mul, shft_inverse n hn']
    have gstep := hlocal G ga gg i
    change shft (127-n) (H (shft n 2) i) = xt (shft (127-n) (H (shft n 1) i)) at gstep
    have eq2 : shft n 2 = xt x := by
      rw [← heq, ← shft_xt]
      rfl
    rw [eq2, heq, ← shft_xt] at gstep
    have e := congrArg (shft n) gstep
    simpa only [shft_inverse' n hn'] using e
  intro x
  funext i
  exact adjacent_scalar (fun z => H z i) (hz i) (fun z => hstep z i) x

end ScalarRigidity12
#print axioms ScalarRigidity12.xt_mul
#print axioms ScalarRigidity12.orbit_cover
#print axioms ScalarRigidity12.adjacent_scalar
#print axioms ScalarRigidity12.local_to_global
