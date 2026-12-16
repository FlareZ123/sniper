import Std

namespace SingleCapSupport28

-- Counts are literal red (= distinguished quota) memberships, not token copies.
theorem binary_chords (a z q t : Int) (ha : 0 <= a) (ha' : a <= 1)
    (hz : 0 <= z) (hz' : z <= 1) (hq : 0 <= q) (hq' : q <= 1)
    (h : Not (a = z)) :
    (t-a+q = t /\ t-q+z = t-a+z) \/
    (t-a+q = t-a+z /\ t-q+z = t) := by omega

theorem stable_crossing (p n g l : Nat) (balance : p = n)
    (nonzero : 0 < p) (gain : g <= p) (loss : l <= n)
    (oneway : g = 0 \/ l = 0) : 0 < p-g + (n-l) := by omega

theorem capacity_interior (r u : Nat) (h : 4 <= u) : r < (u-1)+(r-2) := by
  omega

theorem pair_excursion (t d e : Int) (hd : -1 <= d) (hd' : d <= 1)
    (_he : -1 <= e) (_he' : e <= 1) (balanced : d+e=0) :
    t-1 <= t+d /\ t+d <= t+1 /\ t+d+e=t := by omega

theorem safe_band (t u x : Int) (ht : 2 <= t) (hu : t <= u-1)
    (hl : t-1 <= x) (hh : x <= t+1) : 1 <= x /\ x <= u := by omega

theorem sharp_budget (r k W d c T b : Nat) (hk : 1 <= k)
    (hW : W+T=r*k) (hd : d+c=r) (hc : c+b<=T) :
    W-(d-b) <= r*(k-1) := by
  have hk' : k-1+1 = k := by omega
  have hmul : r*k = r*(k-1)+r := by
    calc
      r*k = r*(k-1+1) := by rw [hk']
      _ = r*(k-1)+r := by simp [Nat.mul_add]
  omega

-- Reduced four-row obstruction. A moving label is 0,1,2,3.
-- Fillers are unique, fixed, and immobile in any tree-length path.
-- Rows 0 and 2 have one moving slot and forbid 2 and 3, respectively.
-- Row 1 has three moving slots and at most one A (0 or 1).
-- Row 3 has one moving slot and forbids A.
def pop (m : Nat) : Nat := ((List.range 4).filter (fun a => m.testBit a)).length

def valid (i m : Nat) : Bool :=
  m < 16 && (if i == 1 then pop m == 3 && pop (m &&& 3) <= 1
    else pop m == 1 && (if i == 0 then !m.testBit 2
      else if i == 2 then !m.testBit 3 else m &&& 3 == 0))

def next (s : List Nat) : List (List Nat) :=
  (List.range 4).flatMap fun i => (List.range 4).flatMap fun j =>
  if i >= j then [] else
  (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
    let x := s[i]!
    let y := s[j]!
    if x.testBit a && !y.testBit a && y.testBit b && !x.testBit b then
      let x' := x ^^^ (2^a + 2^b)
      let y' := y ^^^ (2^a + 2^b)
      if valid i x' && valid j y' then [(s.set i x').set j y'] else []
    else []

def start : List Nat := [1,14,4,8]
def goal : List Nat := [8,13,2,4]

def reaches : Nat -> List Nat -> Bool
  | 0, s => s == goal
  | n+1, s => (s == goal) || (next s).any (reaches n)

theorem obstruction : reaches 3 start = false := by decide

def Walk : Nat -> List Nat -> Prop
  | 0, s => s = goal
  | n+1, s => s = goal \/ Exists (fun t => t ∈ next s /\ Walk n t)

theorem sound (n : Nat) (s : List Nat) (h : Walk n s) : reaches n s = true := by
  induction n generalizing s with
  | zero =>
    simp [Walk] at h
    subst s
    simp [reaches]
  | succ n ih =>
    rcases h with h | h
    · subst s
      simp [reaches]
    · obtain ⟨t, hm, hw⟩ := h
      have ht := ih t hw
      have ha : (next s).any (reaches n) = true := List.any_eq_true.mpr ⟨t, hm, ht⟩
      simp [reaches, ha]

theorem no_tree_path : Not (Walk 3 start) := by
  intro h
  have ht := sound 3 start h
  rw [obstruction] at ht
  contradiction

#print axioms binary_chords
#print axioms stable_crossing
#print axioms capacity_interior
#print axioms pair_excursion
#print axioms safe_band
#print axioms sharp_budget
#print axioms obstruction
#print axioms no_tree_path

end SingleCapSupport28
