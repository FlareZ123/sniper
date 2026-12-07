import Std
namespace Boundary6Agent43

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

def flags : List Nat := [1,2,4,7]
def flagOdd (f : Nat) : Bool := ((List.range 3).countP (fun i => f.testBit i)) % 2 == 1
theorem flags_complete (f : Nat) (hf : f < 8) (ho : flagOdd f = true) : f ∈ flags := by
  have h : f = 0 ∨ f = 1 ∨ f = 2 ∨ f = 3 ∨ f = 4 ∨ f = 5 ∨ f = 6 ∨ f = 7 := by omega
  rcases h with h|h|h|h|h|h|h|h <;> subst f <;> revert ho <;> decide

def arcParity (f j : Nat) : Nat := if j % 2 == 0 then 1 else if f.testBit ((j % 6) / 2) then 0 else 1
def gapOdd (f a b : Nat) : Bool := ((List.range (b-a)).foldl (fun s i => s + arcParity f (a+i)) 0) % 2 == 1
def consecutiveOdd (f : Nat) : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => gapOdd f a b && consecutiveOdd f (b :: rest)
def good (d : List Nat) (f m : Nat) : Bool :=
  let pos := (List.range 6).filter (fun i => m.testBit (d.getD i 6))
  match pos with
  | [] => false
  | a :: rest => consecutiveOdd f (a :: rest) && gapOdd f ((a :: rest).getLast (by simp)) (a+6)
def card (m : Nat) : Nat := (List.range 6).countP (fun i => m.testBit i)
def identity : List Nat := List.range 6
def candidates (c : Nat) : List Nat := (List.range 64).filter (fun m => (card m == 3 || card m == 5) && good identity c m)
def orders : List (List Nat) := (perms [1,2,3,4,5]).map (0 :: ·)
def check6 : Bool := flags.all (fun c => let ms := candidates c; orders.all (fun d => flags.all (fun e => ms.any (good d e))))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check6_true : check6 = true := by decide

theorem common_six_lemma (tail : List Nat) (ht : tail.Perm [1,2,3,4,5])
    (c e : Nat) (hc : c < 8) (he : e < 8)
    (hco : flagOdd c = true) (heo : flagOdd e = true) :
    ∃ m, m < 64 ∧ (card m = 3 ∨ card m = 5) ∧ good identity c m = true ∧ good (0 :: tail) e m = true := by
  have hd : 0 :: tail ∈ orders := List.mem_map.mpr ⟨tail, perms_complete _ _ ht, rfl⟩
  have all := List.all_eq_true.mp check6_true c (flags_complete c hc hco)
  have all' := List.all_eq_true.mp all (0 :: tail) hd
  have ans := List.all_eq_true.mp all' e (flags_complete e he heo)
  obtain ⟨m, hm, hy⟩ := List.any_eq_true.mp ans
  have h := List.mem_filter.mp hm
  simp at h
  exact ⟨m, h.1, h.2.1, h.2.2, hy⟩
#print axioms perms_complete
#print axioms flags_complete
#print axioms check6_true
#print axioms common_six_lemma
end Boundary6Agent43
