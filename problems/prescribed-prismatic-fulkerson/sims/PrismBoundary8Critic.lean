import Std

namespace PrismBoundary8Critic

def insertions (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b :: bs => (a :: b :: bs) :: (insertions a bs).map (fun r => b :: r)

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a :: as => (perms as).flatMap (insertions a)

theorem insertions_complete (a : Nat) (l r : List Nat) :
    l ++ a :: r ∈ insertions a (l ++ r) := by
  induction l with
  | nil => cases r <;> simp [insertions]
  | cons b l ih =>
    simp only [List.cons_append, insertions, List.mem_cons]
    exact Or.inr (List.mem_map.mpr ⟨_, ih, rfl⟩)

theorem perms_complete (l r : List Nat) (h : r.Perm l) : r ∈ perms l := by
  induction l generalizing r with
  | nil => simpa [perms] using h.eq_nil
  | cons a as ih =>
    have ha : a ∈ r := h.mem_iff.mpr (by simp)
    obtain ⟨u,v,hr⟩ := List.append_of_mem ha
    subst r
    have hh : (u ++ v).Perm as := (List.perm_middle.symm.trans h).cons_inv
    exact List.mem_flatMap.mpr ⟨_, ih _ hh, insertions_complete a u v⟩

-- A flag is the parity of the number of unselected labels between adjacent
-- domino blocks. An odd flag sum is the precise odd-cycle condition.
def flags : List Nat := [1,2,4,7,8,11,13,14]

def flagOdd (f : Nat) : Bool :=
  ((List.range 4).countP (fun i => f.testBit i)) % 2 == 1

theorem flags_complete (f : Nat) (hf : f < 16) (ho : flagOdd f = true) : f ∈ flags := by
  have h : f = 0 ∨ f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 ∨ f = 5 ∨ f = 6 ∨ f = 7 ∨ f = 8 ∨ f = 9 ∨ f = 10 ∨ f = 11 ∨ f = 12 ∨ f = 13 ∨ f = 14 ∨ f = 15 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst f <;> revert ho <;> decide

-- All cyclic gaps between successive chosen positions are literally odd.
def arcParity (f j : Nat) : Nat :=
  if j % 2 == 0 then 1 else if f.testBit ((j % 8) / 2) then 0 else 1

def gapOdd (f a b : Nat) : Bool :=
  ((List.range (b-a)).foldl (fun s i => s + arcParity f (a+i)) 0) % 2 == 1

def consecutiveOdd (f : Nat) : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => gapOdd f a b && consecutiveOdd f (b :: rest)

def good (d : List Nat) (f m : Nat) : Bool :=
  let pos := (List.range 8).filter (fun i => m.testBit (d.getD i 8))
  match pos with
  | [] => false
  | a :: rest => consecutiveOdd f (a :: rest) && gapOdd f ((a :: rest).getLast (by simp)) (a+8)

def card (m : Nat) : Nat := (List.range 8).countP (fun i => m.testBit i)
def identity : List Nat := List.range 8

def masks (n : Nat) : List Nat := (List.range 256).filter (fun m => card m == n)

def redMasks (c n : Nat) : List Nat := (masks n).filter (good identity c)

def common (d : List Nat) (c e n : Nat) : List Nat :=
  (redMasks c n).filter (good d e)

def split8 (d : List Nat) (c e : Nat) : Bool :=
  if !(common d c e 5).isEmpty then true else
    let ts := common d c e 3
    ts.any (fun m => ts.any (fun n => (m &&& n) == 0))

def orders : List (List Nat) := (perms [1,2,3,4,5,6,7]).map (0 :: ·)

def splitCached (d : List Nat) (e : Nat) (fs ts : List Nat) : Bool :=
  if !(fs.filter (good d e)).isEmpty then true else
    let us := ts.filter (good d e)
    us.any (fun m => us.any (fun n => (m &&& n) == 0))

theorem split_cached_eq (d : List Nat) (c e : Nat) :
    splitCached d e (redMasks c 5) (redMasks c 3) = split8 d c e := rfl

def check8 : Bool := flags.all (fun c =>
  let fs := redMasks c 5
  let ts := redMasks c 3
  orders.all (fun d => flags.all (fun e => splitCached d e fs ts)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check8_true : check8 = true := by native_decide

-- The actual statement over arbitrary normalized orders and four-bit flags;
-- permutation enumeration completeness is separately proved above.
theorem finite_boundary8 (tail : List Nat) (ht : tail.Perm [1,2,3,4,5,6,7])
    (c e : Nat) (hc : c < 16) (he : e < 16)
    (hco : flagOdd c = true) (heo : flagOdd e = true) :
    split8 (0 :: tail) c e = true := by
  have hd : 0 :: tail ∈ orders := List.mem_map.mpr ⟨tail, perms_complete _ _ ht, rfl⟩
  have all := List.all_eq_true.mp check8_true c (flags_complete c hc hco)
  have all' := List.all_eq_true.mp all (0 :: tail) hd
  have ans := List.all_eq_true.mp all' e (flags_complete e he heo)
  exact (split_cached_eq _ _ _).symm ▸ ans

theorem common_sound {d : List Nat} {c e n m : Nat} (h : m ∈ common d c e n) :
    m < 256 ∧ card m = n ∧ good identity c m = true ∧ good d e m = true := by
  have h₁ := List.mem_filter.mp h
  have h₂ := List.mem_filter.mp h₁.1
  have h₃ := List.mem_filter.mp h₂.1
  exact ⟨List.mem_range.mp h₃.1, beq_iff_eq.mp h₃.2, h₂.2, h₁.2⟩

def CommonGood (d : List Nat) (c e n m : Nat) : Prop :=
  m < 256 ∧ card m = n ∧ good identity c m = true ∧ good d e m = true

theorem split8_sound {d : List Nat} {c e : Nat} (h : split8 d c e = true) :
    (∃ m, CommonGood d c e 5 m) ∨
    (∃ m n, CommonGood d c e 3 m ∧ CommonGood d c e 3 n ∧ m &&& n = 0) := by
  unfold split8 at h
  split at h
  · rename_i hn
    cases hh : common d c e 5 with
    | nil => simp [hh] at hn
    | cons m ms => exact Or.inl ⟨m, common_sound (by simp [hh])⟩
  · have ⟨m, hm, hy⟩ := List.any_eq_true.mp h
    have ⟨n, hn, hmn⟩ := List.any_eq_true.mp hy
    exact Or.inr ⟨m, n, common_sound hm, common_sound hn, beq_iff_eq.mp hmn⟩

theorem common_eight_lemma (tail : List Nat) (ht : tail.Perm [1,2,3,4,5,6,7])
    (c e : Nat) (hc : c < 16) (he : e < 16)
    (hco : flagOdd c = true) (heo : flagOdd e = true) :
    (∃ m, CommonGood (0 :: tail) c e 5 m) ∨
    (∃ m n, CommonGood (0 :: tail) c e 3 m ∧ CommonGood (0 :: tail) c e 3 n ∧ m &&& n = 0) :=
  split8_sound (finite_boundary8 tail ht c e hc he hco heo)

#print axioms perms_complete
#print axioms flags_complete
#print axioms common_eight_lemma
end PrismBoundary8Critic
