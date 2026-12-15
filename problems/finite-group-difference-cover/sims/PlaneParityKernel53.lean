import Std

set_option warningAsError true
set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace PlaneParityKernel53

-- All vector coordinates are in the normalized six-dimensional binary space.
def ok (a b : Fin 64) : Bool :=
  let c := a.val ^^^ b.val
  a.val != 0 && b.val != 0 && c != 0 &&
  !([1, 2, 3, 4, 8, 12].contains a.val) &&
  !([1, 2, 3, 4, 8, 12].contains b.val) &&
  !([1, 2, 3, 4, 8, 12].contains c)

def coord (a h : Nat) : Bool :=
  let w := a &&& h
  w.testBit 0 ^^ w.testBit 1 ^^ w.testBit 2 ^^ w.testBit 3 ^^ w.testBit 4 ^^ w.testBit 5

def sig (hs : List Nat) (a : Nat) : Nat :=
  match hs with
  | [] => 0
  | h :: rest => (if coord a h then 1 else 0) + 2 * sig rest a

def mask (hs : List Nat) (a b : Fin 64) : Nat := sig hs a.val ||| sig hs b.val

def allowed5 : Nat := 3923828744

-- Finite kernel reduction over the 4096 ordered pairs, including degenerate
-- pairs (which are rejected by ok). No native evaluation axiom is used.
theorem table0 : ∀ a b : Fin 64, ok a b = true → (allowed5.testBit (mask [1,2,3,17,18] a b)) = true := by
  decide


def allowed10 : Nat := 164080801526805272690130296368836876413461448139383411006445142891970563310322961185719933661097132198709863576377659404696533589024358930874774747617673524259508434141708506054939195124292200234012556892848665714736086720247534020052108404872393632217800717261624241066504364693015755827527773514923694358528

theorem table1 : forall a b : Fin 64, ok a b = true -> (allowed5.testBit (mask [4, 8, 12, 20, 24] a b)) = true := by
  decide

theorem table16 : forall a b : Fin 64, ok a b = true -> (allowed5.testBit (mask [1, 2, 3, 33, 34] a b)) = true := by
  decide

theorem table5 : forall a b : Fin 64, ok a b = true -> (allowed10.testBit (mask [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] a b)) = true := by
  decide

theorem sig_lt (hs : List Nat) (a : Nat) : sig hs a < 2 ^ hs.length := by
  induction hs with
  | nil => simp [sig]
  | cons h t ih =>
    simp only [sig, List.length_cons, Nat.pow_succ]
    split <;> omega

theorem mask_lt (hs : List Nat) (a b : Fin 64) : mask hs a b < 2 ^ hs.length :=
  Nat.or_lt_two_pow (sig_lt hs a.val) (sig_lt hs b.val)

theorem noMatch5 : forall p : Fin 32, allowed5.testBit p.val = true ->
    allowed5.testBit (p.val ^^^ 31) = false := by decide

theorem noMatch10 : forall p : Fin 1024, allowed10.testBit p.val = true ->
    allowed10.testBit (p.val ^^^ 841) = false := by decide

theorem noMatch (hs : List Nat) (m : Nat) (hm : 2 ^ hs.length = m)
    (allowed target : Nat)
    (ht : forall a b : Fin 64, ok a b = true -> allowed.testBit (mask hs a b) = true)
    (hn : forall p : Fin m, allowed.testBit p.val = true ->
      allowed.testBit (p.val ^^^ target) = false)
    (a b c d : Fin 64) (hab : ok a b = true) (hcd : ok c d = true)
    (heq : mask hs a b ^^^ mask hs c d = target) : False := by
  have hp := mask_lt hs a b
  rw [hm] at hp
  have hh := hn ⟨mask hs a b, hp⟩ (ht a b hab)
  have he : mask hs a b ^^^ target = mask hs c d := by
    rw [← heq, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
  change allowed.testBit (mask hs a b ^^^ target) = false at hh
  rw [he, ht c d hcd] at hh
  contradiction

-- The hypotheses are exact equality of the signatures on the selected
-- characters. If four plane signatures have even parity, the two remaining
-- signatures xor to the signature of the fixed normalized first pair.
theorem obstruction0 (a b c d : Fin 64) (hab : ok a b = true) (hcd : ok c d = true)
    (heq : mask [1, 2, 3, 17, 18] a b ^^^ mask [1, 2, 3, 17, 18] c d =
      mask [1, 2, 3, 17, 18] 1 2 ^^^ mask [1, 2, 3, 17, 18] 4 8) : False := by
  have htarget : mask [1, 2, 3, 17, 18] 1 2 ^^^ mask [1, 2, 3, 17, 18] 4 8 = 31 := by decide
  rw [htarget] at heq
  exact noMatch [1, 2, 3, 17, 18] 32 (by decide) allowed5 31 table0 noMatch5 a b c d hab hcd heq

theorem obstruction1 (a b c d : Fin 64) (hab : ok a b = true) (hcd : ok c d = true)
    (heq : mask [4, 8, 12, 20, 24] a b ^^^ mask [4, 8, 12, 20, 24] c d =
      mask [4, 8, 12, 20, 24] 1 2 ^^^ mask [4, 8, 12, 20, 24] 4 8) : False := by
  have htarget : mask [4, 8, 12, 20, 24] 1 2 ^^^ mask [4, 8, 12, 20, 24] 4 8 = 31 := by decide
  rw [htarget] at heq
  exact noMatch [4, 8, 12, 20, 24] 32 (by decide) allowed5 31 table1 noMatch5 a b c d hab hcd heq

theorem obstruction16 (a b c d : Fin 64) (hab : ok a b = true) (hcd : ok c d = true)
    (heq : mask [1, 2, 3, 33, 34] a b ^^^ mask [1, 2, 3, 33, 34] c d =
      mask [1, 2, 3, 33, 34] 1 2 ^^^ mask [1, 2, 3, 33, 34] 4 8) : False := by
  have htarget : mask [1, 2, 3, 33, 34] 1 2 ^^^ mask [1, 2, 3, 33, 34] 4 8 = 31 := by decide
  rw [htarget] at heq
  exact noMatch [1, 2, 3, 33, 34] 32 (by decide) allowed5 31 table16 noMatch5 a b c d hab hcd heq

theorem obstruction5 (a b c d : Fin 64) (hab : ok a b = true) (hcd : ok c d = true)
    (heq : mask [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] a b ^^^ mask [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] c d =
      mask [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] 1 2 ^^^ mask [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] 4 8) : False := by
  have htarget : mask [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] 1 2 ^^^ mask [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] 4 8 = 841 := by decide
  rw [htarget] at heq
  exact noMatch [2, 5, 7, 8, 10, 16, 18, 21, 24, 34] 1024 (by decide) allowed10 841 table5 noMatch10 a b c d hab hcd heq

#print axioms table0
#print axioms table1
#print axioms table16
#print axioms table5
#print axioms noMatch5
#print axioms noMatch10
#print axioms obstruction0
#print axioms obstruction1
#print axioms obstruction16
#print axioms obstruction5
end PlaneParityKernel53
