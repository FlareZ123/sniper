import Std

/-! Supporting exact arithmetic for E(6,4,3;1/8), its two-state carry
maps and the boundary nonachievement obstruction. No real-analysis
axiom is introduced. The real digit-series and integer-cell bridges
are given in the accompanying manuscript. -/
namespace BoundaryCarry7

set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

def subsetSums : List Nat → List Nat
| [] => [0]
| a :: as => subsetSums as ++ (subsetSums as).map (fun x => a + x)

def blockDigits : List Nat := subsetSums [6,4,3]

theorem block_exact : blockDigits = [0,3,4,7,6,9,10,13] := by decide

theorem residues : (blockDigits.map (fun d => d % 8)).Nodup ∧
    ∀ b : Fin 8, b.val ∈ blockDigits.map (fun d => d % 8) := by decide

theorem block_max : ∀ d ∈ blockDigits, d ≤ 13 := by decide

def live (b : Fin 8) : Bool := [0,1,3,5,6].contains b.val

def flip (q : Fin 2) : Fin 2 := if q = 0 then 1 else 0

def back (b : Fin 8) (q : Fin 2) : Fin 2 :=
  if b.val = 0 ∨ b.val = 3 ∨ b.val = 6 then q
  else if b.val = 1 ∨ b.val = 5 then flip q
  else if b.val = 2 then 1 else 0

/-- Actual block-sum equation, not merely a postulated transition. -/
theorem carry_exact : ∀ (b : Fin 8) (q p : Fin 2),
    ((∃ d : Fin 14, d.val ∈ blockDigits ∧ 8*q.val+b.val=d.val+p.val) ↔ q=back b p) := by decide

theorem live_involution : ∀ (b : Fin 8) (q : Fin 2),
    live b = true → back b (back b q) = q := by decide

theorem dead_constant : ∀ (b : Fin 8) (q p : Fin 2),
    live b = false → back b q = back b p := by decide

theorem both_constants : (∀ q : Fin 2, back 2 q = 1) ∧ (∀ q : Fin 2, back 4 q = 0) := by decide

def word : List (Fin 8) → Fin 2 → Fin 2
| [], q => q
| b :: bs, q => back b (word bs q)

theorem goodWordSurj (bs : List (Fin 8)) (h : ∀ b ∈ bs, live b = true) :
    Function.Surjective (word bs) := by
  induction bs with
  | nil => intro q; exact ⟨q, rfl⟩
  | cons b bs ih =>
    intro q
    have hb : live b = true := h b (by simp)
    obtain ⟨p,hp⟩ := ih (fun c hc => h c (by simp [hc])) (back b q)
    exact ⟨p, by simp only [word, hp, live_involution b q hb]⟩

theorem badWordConstant (bs : List (Fin 8)) (h : ∃ b ∈ bs, live b = false) :
    ∀ q p, word bs q = word bs p := by
  induction bs with
  | nil => simp at h
  | cons b bs ih =>
    intro q p
    by_cases hb : live b = false
    · exact dead_constant b _ _ hb
    · obtain ⟨c,hc,hd⟩ := h
      simp only [List.mem_cons] at hc
      rcases hc with rfl | hc
      · exact (hb hd).elim
      · exact congrArg (back b) (ih ⟨c,hc,hd⟩ q p)

/-- When all digits are live, construct a literal infinite carry path from
any prescribed initial integer part. -/
def states (bs : Nat → Fin 8) (q : Fin 2) : Nat → Fin 2
| 0 => q
| i+1 => back (bs i) (states bs q i)

theorem infinite_live_path (bs : Nat → Fin 8) (h : ∀ i, live (bs i) = true) (q : Fin 2) :
    states bs q 0 = q ∧ ∀ i, ∃ d : Fin 14, d.val ∈ blockDigits ∧
      8*(states bs q i).val+(bs i).val=d.val+(states bs q (i+1)).val := by
  refine ⟨rfl, ?_⟩
  intro i
  apply (carry_exact (bs i) (states bs q i) (states bs q (i+1))).2
  exact (live_involution (bs i) (states bs q i) (h i)).symm

/-- The ten closed outer intervals for 56 times the claimed boundary.
Derived directly from the five boundary digits and the two carries. -/
def boundaryDigits : List Nat := (List.range 8).filter (fun b => [0,1,3,5,6].contains b)

def intervals : List (Int × Int) :=
  [0,1].flatMap (fun (h : Int) => boundaryDigits.map (fun d => (56*h+7*(Int.ofNat d), 56*h+7*(Int.ofNat d)+6)))

theorem hull_exact : intervals = [(0,6),(7,13),(21,27),(35,41),(42,48),(56,62),(63,69),(77,83),(91,97),(98,104)] := by decide

/-- Test half-integer cells after multiplying the coordinates by two. -/
def hull2 (z : Int) : Bool := intervals.any (fun p => decide (2*p.1 ≤ z ∧ z ≤ 2*p.2))

def witness2 (t x : Int) : Bool := hull2 (2*x+t) || hull2 (2*x-t)

/-- Every possible large center distance lies in one of two singleton
integer cells. The 209 tests cover ALL integer points and ALL open
integer cells, not merely a sample of rational distances. -/
theorem large_center_cells : ∀ t : Fin 209,
    16 ≤ t.val → hull2 (Int.ofNat t.val) = true →
    witness2 (Int.ofNat t.val) 6 = true → witness2 (Int.ofNat t.val) 13 = true →
    witness2 (Int.ofNat t.val) 21 = true → t.val = 70 ∨ t.val = 112 := by decide

theorem witnesses_and_exclusions :
    hull2 12 = true ∧ hull2 26 = true ∧ hull2 42 = true ∧
    hull2 140 = false ∧ hull2 224 = false ∧
    (∀ t : Fin 209, 26 < t.val → t.val < 42 → hull2 (Int.ofNat t.val) = false) := by decide

/-- A gap-crossing principle in the exact discrete coordinate model:
with increments < gap width, a walk starting on the left cannot reach
the right while avoiding the open gap. The real argument is identical. -/
theorem gap_walk (s : Nat → Int) (a b : Int) (h0 : s 0 ≤ a)
    (hstep : ∀ n, s (n+1) - s n < b-a)
    (hgap : ∀ n, s n ≤ a ∨ b ≤ s n) : ∀ n, s n ≤ a := by
  intro n
  induction n with
  | zero => exact h0
  | succ n ih => have h1 := hstep n; have h2 := hgap (n+1); omega

#print axioms block_exact
#print axioms residues
#print axioms block_max
#print axioms carry_exact
#print axioms live_involution
#print axioms dead_constant
#print axioms both_constants
#print axioms goodWordSurj
#print axioms badWordConstant
#print axioms infinite_live_path
#print axioms hull_exact
#print axioms large_center_cells
#print axioms witnesses_and_exclusions
#print axioms gap_walk
end BoundaryCarry7
