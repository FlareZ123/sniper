import Std

namespace BipartiteQ12

-- A permutation preserving the path relation and moving endpoint 0 must
-- reverse the path. This is the discrete gate for the bipartition sign.
def adjacent (i j : Nat) : Prop := i+1=j ∨ j+1=i

theorem sign_path_reversal (d : Nat) (s : Nat → Nat)
    (hd : 0 < d)
    (bound : ∀ i, i ≤ d → s i ≤ d)
    (inj : ∀ i j, i ≤ d → j ≤ d → s i = s j → i=j)
    (surj : ∀ j, j ≤ d → ∃ i, i ≤ d ∧ s i=j)
    (adj : ∀ i j, i ≤ d → j ≤ d → (adjacent i j ↔ adjacent (s i) (s j)))
    (move : s 0 ≠ 0) : ∀ i, i ≤ d → s i=d-i := by
  have h0 : s 0 = d := by
    have hb := bound 0 (Nat.zero_le d)
    by_cases hn : s 0 = d
    · exact hn
    have hp : 0 < s 0 := Nat.pos_of_ne_zero move
    obtain ⟨i,hi,hei⟩ := surj (s 0-1) (by omega)
    obtain ⟨j,hj,hej⟩ := surj (s 0+1) (by omega)
    have ai : adjacent 0 i := (adj 0 i (Nat.zero_le d) hi).mpr (by unfold adjacent; omega)
    have aj : adjacent 0 j := (adj 0 j (Nat.zero_le d) hj).mpr (by unfold adjacent; omega)
    unfold adjacent at ai aj
    have hij : i=j := by omega
    have heq : s i=s j := congrArg s hij
    omega
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    by_cases hz : i=0
    · subst i; simpa using h0
    have hp : i-1 < i := by omega
    have hpb : i-1 ≤ d := by omega
    have hsi := ih (i-1) hp hpb
    have ha := (adj (i-1) i hpb hi).mp (Or.inl (by omega))
    unfold adjacent at ha
    rcases ha with h|h
    · by_cases hone : i=1
      · have hb := bound i hi
        omega
      · have hpp : i-2 < i := by omega
        have hppb : i-2 ≤ d := by omega
        have hsPrev := ih (i-2) hpp hppb
        have he : s i=s (i-2) := by omega
        have hc := inj i (i-2) hi hppb he
        omega
    · omega

-- The divisibility interval gate for coprime odd-prime-power half orders.
theorem div_interval (m k t : Nat) (ht : 0<t) (htk : t<k) (hk : k<m)
    (h : m ∣ (k-t) ∨ m ∣ (k+t)) : k+t=m := by
  rcases h with h|h
  · have hh := Nat.le_of_dvd (show 0<k-t by omega) h
    omega
  · obtain ⟨q,hq⟩ := h
    have hq0 : 0<q := by
      by_cases hn : q=0
      · simp [hn] at hq
        omega
      · omega
    by_cases hq1 : q=1
    · simp [hq1] at hq
      omega
    · have hq2 : 2≤q := by omega
      have hh := Nat.mul_le_mul_left m hq2
      omega

def S5 : List Nat := [1,2,4,8,15]
def S17 : List Nat := [7,10,12,14,15,21,23,28,30,35,39,42,46,49,55,58,60]
def T17 : List Nat := [3,12,14,20,22,25,27,28,29,34,37,40,48,50,55,58,61]

def capOK (n : Nat) (S : List Nat) : Bool :=
  S.all (fun s => decide (0<s ∧ s<n)) &&
  S.all (fun s => S.all (fun t => !(S.contains (s ^^^ t)))) &&
  (List.range n).all (fun x => S.contains x || S.any (fun s => S.contains (x ^^^ s)))

def dotParity (a x y : Nat) : Bool :=
  (List.range a).foldl (fun b i => xor b (x.testBit i && y.testBit i)) false

def walsh (a x : Nat) (S : List Nat) : Int :=
  S.foldl (fun z s => z + if dotParity a x s then -1 else 1) 0

def hist (a : Nat) (S : List Nat) (v : Int) : Nat :=
  ((List.range (2^a)).drop 1 |>.filter (fun x => walsh a x S == v)).length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem complete_caps : capOK 16 S5 = true ∧ capOK 64 S17 = true ∧ capOK 64 T17 = true := by decide

theorem near_affine : walsh 4 7 S5 = -3 ∧ walsh 6 9 S17 = -15 ∧ walsh 6 37 T17 = -15 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem nonisomorphic_concurrence : hist 6 S17 (-7)=6 ∧ hist 6 T17 (-7)=0 := by decide

#print axioms sign_path_reversal
#print axioms div_interval
#print axioms complete_caps
#print axioms near_affine
#print axioms nonisomorphic_concurrence

end BipartiteQ12
