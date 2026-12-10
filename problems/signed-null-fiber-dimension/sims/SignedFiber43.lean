import Std

namespace SignedFiber43

/-- Each effective sign is independently selectable, even when the underlying
atom is negative. This is the signed coefficient in a parallel block. -/
def coeff : List Bool → Int
  | [] => 0
  | b::bs => (if b then 1 else -1) + coeff bs

theorem coeff_append (xs ys : List Bool) :
    coeff (xs ++ ys) = coeff xs + coeff ys := by
  induction xs with
  | nil => simp [coeff]
  | cons x xs ih => simp [coeff, ih, Int.add_assoc]

theorem coeff_replicate_true (n : Nat) :
    coeff (List.replicate n true) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, coeff, ih]; omega

theorem coeff_replicate_false (n : Nat) :
    coeff (List.replicate n false) = -(n : Int) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, coeff, ih]; omega

/-- All even signed block coefficients from -2m to 2m are attained. -/
theorem paired_grid (m : Nat) (z : Int) (lo : -(m : Int) ≤ z)
    (hi : z ≤ m) :
    ∃ bits : List Bool, bits.length = 2*m ∧ coeff bits = 2*z := by
  let p := (z+(m:Int)).toNat
  let q := ((m:Int)-z).toNat
  have hp : (p:Int) = z+(m:Int) := by
    dsimp [p]; omega
  have hq : (q:Int) = (m:Int)-z := by
    dsimp [q]; omega
  refine ⟨List.replicate p true ++ List.replicate q false, ?_, ?_⟩
  · simp; omega
  · rw [coeff_append, coeff_replicate_true, coeff_replicate_false]
    omega

/-- Exact grid rounding: x/h is any rational numerator target on a block
of scale 1/m, written here as scaled integer x/(m*h). -/
theorem grid_rounding (m h x : Int) (_hm : 0 ≤ m) (hh : 0 < h)
    (lo : -(m*(2*h)) ≤ x) (hi : x ≤ m*(2*h)) :
    ∃ z : Int, -m ≤ z ∧ z ≤ m ∧ 0 ≤ x-z*(2*h) ∧ x-z*(2*h) < 2*h := by
  have hh' : 0 < 2*h := by omega
  let z := x/(2*h)
  have hzlo : -m ≤ z := by
    apply Int.le_ediv_of_mul_le hh'
    simpa [Int.neg_mul] using lo
  have hzhi : z ≤ m := Int.ediv_le_of_le_mul hh' hi
  have h0 := Int.emod_nonneg x (by omega : 2*h ≠ 0)
  have h1 := Int.emod_lt_of_pos x hh'
  have he := Int.ediv_mul_add_emod x (2*h)
  refine ⟨z,hzlo,hzhi,?_,?_⟩ <;> dsimp [z] <;> omega

/-- A fixed free-coordinate pattern and its complement determine a full
finite word, with arbitrary mask (not an assumption of periodic spacing). -/
def keep (mask bits : List Bool) : List Bool :=
  match mask,bits with
  | m::ms,b::bs => if m then b :: keep ms bs else keep ms bs
  | _,_ => []

def flipMask (mask : List Bool) : List Bool := mask.map not

theorem keep_len (mask bits : List Bool) (h : mask.length=bits.length) :
    (keep mask bits).length = mask.count true := by
  induction mask generalizing bits with
  | nil => simp [keep]
  | cons m ms ih =>
    cases bits with
    | nil => simp at h
    | cons b bs =>
      have h' : ms.length=bs.length := by simpa using h
      cases m <;> simp [keep, ih bs h']

theorem keep_pair_injective (mask xs ys : List Bool)
    (hx : mask.length=xs.length) (hy : mask.length=ys.length)
    (h : keep mask xs=keep mask ys)
    (hc : keep (flipMask mask) xs=keep (flipMask mask) ys) : xs=ys := by
  induction mask generalizing xs ys with
  | nil =>
    cases xs <;> cases ys <;> simp_all
  | cons m ms ih =>
    cases xs with
    | nil => simp at hx
    | cons x xs =>
      cases ys with
      | nil => simp at hy
      | cons y ys =>
        have hx' : ms.length=xs.length := by simpa using hx
        have hy' : ms.length=ys.length := by simpa using hy
        cases m <;> simp [keep, flipMask] at h hc
        · rcases hc with ⟨rfl,hc⟩
          exact congrArg (List.cons x) (ih xs ys hx' hy' h (by simpa [flipMask] using hc))
        · rcases h with ⟨rfl,h⟩
          exact congrArg (List.cons x) (ih xs ys hx' hy' h (by simpa [flipMask] using hc))

#print axioms paired_grid
#print axioms grid_rounding
#print axioms keep_len
#print axioms keep_pair_injective

/-- Sign changes of atoms induce a pointwise involution on sign words.
    A true mask entry denotes a negative underlying atom. -/
def effective (negative signs : List Bool) : List Bool :=
  match negative,signs with
  | n::ns,s::ss => (if n then !s else s) :: effective ns ss
  | _,_ => []

theorem effective_len (ns ss : List Bool) (h : ns.length=ss.length) :
    (effective ns ss).length=ss.length := by
  induction ns generalizing ss with
  | nil => cases ss <;> simp_all [effective]
  | cons n ns ih =>
    cases ss with
    | nil => simp at h
    | cons s ss =>
      have h' : ns.length=ss.length := by simpa using h
      simp [effective, ih ss h']

theorem effective_involutive (ns ss : List Bool) (h : ns.length=ss.length) :
    effective ns (effective ns ss)=ss := by
  induction ns generalizing ss with
  | nil => cases ss <;> simp_all [effective]
  | cons n ns ih =>
    cases ss with
    | nil => simp at h
    | cons s ss =>
      have h' : ns.length=ss.length := by simpa using h
      cases n <;> cases s <;> simp [effective, ih ss h']

/-- The grid covers the actual choices for an arbitrary fixed pattern of
    signs of the underlying parallel atoms, not just an unsigned surrogate. -/
theorem actual_paired_grid (ns : List Bool) (m : Nat) (z : Int)
    (hlen : ns.length=2*m) (lo : -(m:Int) ≤ z) (hi : z ≤ m) :
    ∃ signs : List Bool, signs.length=ns.length ∧ coeff (effective ns signs)=2*z := by
  obtain ⟨bits,hbits,hcoeff⟩ := paired_grid m z lo hi
  have h : ns.length=bits.length := hlen.trans hbits.symm
  exact ⟨effective ns bits,(effective_len ns bits h).trans h.symm,
    by rw [effective_involutive ns bits h, hcoeff]⟩

/-- All assignments to free slots, with the other bits fixed false.
    No fixed density, periodicity, or eventual limit is assumed. -/
def maskWords : List Bool → List (List Bool)
  | [] => [[]]
  | b::bs =>
    let ws := maskWords bs
    if b then ws.map (List.cons false) ++ ws.map (List.cons true)
    else ws.map (List.cons false)

theorem maskWords_count (mask : List Bool) :
    (maskWords mask).length = 2^(mask.count true) := by
  induction mask with
  | nil => rfl
  | cons b bs ih =>
    cases b <;> simp [maskWords, ih, Nat.pow_succ] <;> omega

theorem maskWords_length (mask : List Bool) (w : List Bool)
    (h : w ∈ maskWords mask) : w.length=mask.length := by
  induction mask generalizing w with
  | nil => simpa [maskWords] using h
  | cons b bs ih =>
    cases b <;> simp [maskWords] at h
    · obtain ⟨u,hu,rfl⟩ := h
      simp [ih u hu]
    · rcases h with ⟨u,hu,rfl⟩ | ⟨u,hu,rfl⟩ <;> simp [ih u hu]

theorem maskWords_keeps (mask w : List Bool) (h : w ∈ maskWords mask) :
    keep (flipMask mask) w = List.replicate ((flipMask mask).count true) false := by
  induction mask generalizing w with
  | nil => simp [keep, flipMask]
  | cons b bs ih =>
    cases b <;> simp [maskWords] at h
    · obtain ⟨u,hu,rfl⟩ := h
      simp [keep, flipMask, List.replicate_succ]
      simpa [flipMask] using ih u hu
    · rcases h with ⟨u,hu,rfl⟩ | ⟨u,hu,rfl⟩ <;>
      simp [keep, flipMask] <;> simpa [flipMask] using ih u hu

#print axioms effective_involutive
#print axioms actual_paired_grid
#print axioms maskWords_count
#print axioms maskWords_length
#print axioms maskWords_keeps


theorem maskWords_nodup (mask : List Bool) : (maskWords mask).Nodup := by
  induction mask with
  | nil => simp [maskWords]
  | cons b bs ih =>
    have hmap (a : Bool) : ((maskWords bs).map (List.cons a)).Nodup :=
      List.Pairwise.map (List.cons a) (by intro u v huv he; exact huv (List.cons.inj he).2) ih
    cases b
    · exact hmap false
    · simp only [maskWords, ite_true, List.nodup_append]
      refine ⟨hmap false,hmap true,?_⟩
      intro a ha b hb
      obtain ⟨u,_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨v,_,rfl⟩ := List.mem_map.mp hb
      simp

theorem maskWords_complete (mask w : List Bool) (hlen : mask.length=w.length)
    (h : keep (flipMask mask) w = List.replicate ((flipMask mask).count true) false) :
    w ∈ maskWords mask := by
  induction mask generalizing w with
  | nil => cases w <;> simp_all [maskWords]
  | cons b bs ih =>
    cases w with
    | nil => simp at hlen
    | cons x xs =>
      have hlen' : bs.length=xs.length := by simpa using hlen
      cases b
      · simp [keep, flipMask, List.replicate_succ] at h
        obtain ⟨rfl,h⟩ := h
        have hmem := ih xs hlen' (by simpa [flipMask] using h)
        simp [maskWords, hmem]
      · simp [keep, flipMask] at h
        have hmem := ih xs hlen' (by simpa [flipMask] using h)
        cases x <;> simp [maskWords, hmem]

#print axioms maskWords_nodup
#print axioms maskWords_complete
end SignedFiber43

