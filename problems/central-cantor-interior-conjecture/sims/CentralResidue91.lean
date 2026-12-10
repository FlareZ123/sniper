import Std

namespace CentralResidue91

-- Exact signed digit alphabet for the block (7,3).
def digits : List Int := [-10,-7,-4,-3,0,3,4,7,10]
def signs : List Int := [-1,0,1]
def signedSums : List Int := signs.flatMap (fun x => signs.map (fun y => 7*x+3*y))

theorem digit_exact : forall s : Int, s ∈ signedSums ↔ s ∈ digits := by
  intro s
  simp [signedSums, signs, digits]

theorem signed_gap : forall s : Int, s ∈ digits -> s = 0 ∨ s <= -3 ∨ 3 <= s := by
  intro s h
  simp [digits] at h
  omega

theorem signed_bound : forall s : Int, s ∈ digits -> -10 <= s ∧ s <= 10 := by
  intro s h
  simp [digits] at h
  omega

theorem residues : forall r : Fin 8, ∃ s ∈ digits, s % 8 = (r.val : Int) := by decide

-- State i represents the integer carry i-2.  State masks use four bits.
def carry (i : Fin 4) : Int := (i.val : Int) - 2
abbrev Mask := Fin 16
def mem (m : Mask) (i : Fin 4) : Bool := m.val.testBit i.val

def edge (i : Fin 4) (r : Fin 8) (j : Fin 4) : Bool :=
  decide ((r.val : Int) + 8 * carry i - carry j ∈ digits)

def nextMem (m : Mask) (r : Fin 8) (j : Fin 4) : Bool :=
  (List.finRange 4).any (fun i => mem m i && edge i r j)

def step (m : Mask) (r : Fin 8) : Mask :=
  Fin.ofNat 16 (((List.finRange 4).map (fun j => if nextMem m r j then 2^j.val else 0)).sum)

def good (m : Mask) : Bool := [6,7,11,13,14,15].contains m.val

theorem step_spec : forall m : Mask, forall r : Fin 8, forall j : Fin 4,
  mem (step m r) j = true ↔ ∃ i : Fin 4, mem m i = true ∧ edge i r j = true := by decide

theorem good_nonempty : forall m : Mask, good m = true -> ∃ i : Fin 4, mem m i = true := by decide

theorem good_closed : forall m : Mask, forall r : Fin 8, good m = true -> good (step m r) = true := by decide

-- Singleton mask 4 is carry zero; reading first digit 3 reaches { -1, 0 }.
theorem seed : step (4 : Mask) (3 : Fin 8) = (6 : Mask) := by decide

theorem singleton_zero : forall i : Fin 4, mem (4 : Mask) i = true ↔ i = (2 : Fin 4) := by decide

def run (m : Mask) : List (Fin 8) -> Mask
  | [] => m
  | r :: rs => run (step m r) rs

def path (i : Fin 4) : List (Fin 8) -> Fin 4 -> Prop
  | [], j => i = j
  | r :: rs, j => ∃ k : Fin 4, edge i r k = true ∧ path k rs j

theorem run_spec (rs : List (Fin 8)) (m : Mask) (j : Fin 4) :
  mem (run m rs) j = true ↔ ∃ i : Fin 4, mem m i = true ∧ path i rs j := by
  induction rs generalizing m j with
  | nil => simp [run, path]
  | cons r rs ih =>
    rw [run, ih]
    constructor
    · intro ⟨k, hk, hp⟩
      obtain ⟨i, hi, he⟩ := (step_spec m r k).mp hk
      exact ⟨i, hi, k, he, hp⟩
    · intro ⟨i, hi, k, he, hp⟩
      exact ⟨k, (step_spec m r k).mpr ⟨i, hi, he⟩, hp⟩

theorem run_good (rs : List (Fin 8)) (m : Mask) (hm : good m = true) :
    good (run m rs) = true := by
  induction rs generalizing m with
  | nil => exact hm
  | cons r rs ih => exact ih (step m r) (good_closed m r hm)

theorem prefix_path (rs : List (Fin 8)) : ∃ j : Fin 4, path (2 : Fin 4) (3 :: rs) j := by
  have h : good (run (4 : Mask) (3 :: rs)) = true := by
    change good (run (step (4 : Mask) (3 : Fin 8)) rs) = true
    rw [seed]
    exact run_good rs (6 : Mask) (by decide)
  obtain ⟨j,hj⟩ := good_nonempty _ h
  obtain ⟨i,hi,hp⟩ := (run_spec (3 :: rs) (4 : Mask) j).mp hj
  rw [(singleton_zero i).mp hi] at hp
  exact ⟨j,hp⟩

-- Integral high-order prefix values.
def val8 : List Int -> Int
  | [] => 0
  | x :: xs => x * 8^xs.length + val8 xs

theorem path_integer (rs : List (Fin 8)) (i j : Fin 4) (h : path i rs j) :
  ∃ ss : List Int, ss.length = rs.length ∧ (∀ s ∈ ss, s ∈ digits) ∧
    val8 (rs.map (fun r => (r.val : Int))) + 8^rs.length * carry i = val8 ss + carry j := by
  induction rs generalizing i j with
  | nil =>
    have he : i = j := h
    subst j
    exact ⟨[], by simp [val8]⟩
  | cons r rs ih =>
    obtain ⟨k,he,hp⟩ := h
    obtain ⟨ss,hlen,hd,hh⟩ := ih k j hp
    let s : Int := (r.val : Int) + 8*carry i - carry k
    have hs : s ∈ digits := of_decide_eq_true he
    refine ⟨s :: ss, by simp [hlen], ?_, ?_⟩
    · intro z hz
      simp only [List.mem_cons] at hz
      rcases hz with h | h
      · simpa [h] using hs
      · exact hd z h
    · simp only [List.map_cons, val8, List.length_map, List.length_cons, hlen, Int.pow_succ]
      dsimp [s]
      rw [Int.sub_mul, Int.add_mul, Int.mul_assoc]
      -- Normalize the common power products before linear cancellation.
      grind [Int.mul_comm, Int.mul_assoc]

theorem prefix_integer (rs : List (Fin 8)) :
    ∃ ss : List Int, ss.length = rs.length+1 ∧ (∀ s ∈ ss, s ∈ digits) ∧
      ∃ j : Fin 4, val8 ((3 : Int) :: rs.map (fun r => (r.val : Int))) = val8 ss + carry j := by
  obtain ⟨j,h⟩ := prefix_path rs
  obtain ⟨ss,hlen,hd,he⟩ := path_integer (3 :: rs) (2 : Fin 4) j h
  refine ⟨ss, by simpa using hlen, hd, j, ?_⟩
  have h3 : ((3 : Fin 8).val : Int) = 3 := rfl
  have hzero : carry (2 : Fin 4) = 0 := rfl
  simpa [h3, hzero] using he

theorem carry_bound : forall i : Fin 4, -2 <= carry i ∧ carry i <= 1 := by decide

-- Rational arithmetic for the positive geometric block and gap criterion.
theorem witness_arithmetic : let R : Rat := 10/7; R < 3 ∧ 3+R < 7 ∧ 2*R < 3 ∧ 8*R = 10+R := by dsimp; grind

#print axioms digit_exact
#print axioms signed_gap
#print axioms signed_bound
#print axioms residues
#print axioms step_spec
#print axioms good_nonempty
#print axioms good_closed
#print axioms seed
#print axioms run_spec
#print axioms run_good
#print axioms prefix_path
#print axioms path_integer
#print axioms prefix_integer
#print axioms carry_bound
#print axioms witness_arithmetic
end CentralResidue91
