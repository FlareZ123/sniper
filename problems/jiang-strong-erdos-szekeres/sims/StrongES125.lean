import Std

namespace StrongES125

-- The scaled second-moment inequality under the assumption M >= 2.
theorem moment_nine (m : Nat) (hm : 0 < m)
    (h : m*(m+3)+32*m ≤ 4*m*(m+2)) : 9 ≤ m := by
  have h' : m*(m+35) ≤ m*(4*(m+2)) := by
    rw [show (35 : Nat) = 3 + 32 by decide, Nat.mul_add, Nat.mul_add m 3 32, ← Nat.add_assoc]
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have := Nat.le_of_mul_le_mul_left h' hm
  omega

-- Equality at nine forces every nonzero degree to be seven, impossible.
theorem sum_multiple (r : Nat) (ds : List Nat)
    (h : ∀ d ∈ ds, d = 0 ∨ d = r) : ∃ t : Nat, ds.sum = r*t := by
  induction ds with
  | nil => exact ⟨0, by simp⟩
  | cons d ds ih =>
    obtain ⟨t, ht⟩ := ih (fun e he => h e (by simp [he]))
    rcases h d (by simp) with hd | hd
    · exact ⟨t, by simp [hd, ht]⟩
    · exact ⟨t+1, by simp [hd, ht, Nat.mul_succ, Nat.add_comm]⟩

theorem degree_nine (ds : List Nat) (hs : ds.sum = 27)
    (h : ∀ d ∈ ds, d = 0 ∨ d = 7) : False := by
  obtain ⟨t, ht⟩ := sum_multiple 7 ds h
  omega

-- The first ordering has five consecutive blocks y,x,A\{x,y},B\S,S.
-- The second ordering has the same internal block orders, arranged B\S,x,S,y,A\{x,y}.
-- Categories 0 and 1 are singletons; equal categories preserve internal order.
def rank2 (b : Fin 5) : Nat := [3,1,4,0,2][b.val]!
def inv (a b : Fin 5) : Bool := decide (rank2 a > rank2 b)
def allA (a b c : Fin 5) : Prop := a.val ≤ 2 ∧ b.val ≤ 2 ∧ c.val ≤ 2
def allB (a b c : Fin 5) : Prop := 3 ≤ a.val ∧ 3 ≤ b.val ∧ 3 ≤ c.val

def valid (a b c : Fin 5) : Prop :=
  a ≤ b ∧ b ≤ c ∧
  (a = b → 2 ≤ a.val) ∧ (b = c → 2 ≤ b.val) ∧
  (allA a b c → a.val = 0 ∧ b.val = 1 ∧ c.val = 2) ∧
  ¬ allB a b c ∧
  (a.val = 0 ∧ b.val = 1 ∧ 3 ≤ c.val → c.val = 4) ∧
  ¬ (a.val = 1 ∧ b.val = 4 ∧ c.val = 4)

def monotone (a b c : Fin 5) : Prop := inv a b = inv a c ∧ inv a c = inv b c

instance (a b c : Fin 5) : Decidable (allA a b c) := by unfold allA; infer_instance
instance (a b c : Fin 5) : Decidable (allB a b c) := by unfold allB; infer_instance
instance (a b c : Fin 5) : Decidable (valid a b c) := by unfold valid; infer_instance
instance (a b c : Fin 5) : Decidable (monotone a b c) := by unfold monotone; infer_instance

theorem repair_types : ∀ a b c : Fin 5, valid a b c → ¬ monotone a b c := by decide +kernel

-- Lift the inversion table to actual vertices by recording their internal rank.
structure Vertex where
  block : Fin 5
  index : Nat

def before1 (u v : Vertex) : Prop :=
  u.block < v.block ∨ (u.block = v.block ∧ u.index < v.index)
def before2 (u v : Vertex) : Prop :=
  rank2 u.block < rank2 v.block ∨ (u.block = v.block ∧ u.index < v.index)

theorem rank2_inj : ∀ a b : Fin 5, rank2 a = rank2 b → a = b := by decide +kernel

theorem inversion_lift (u v : Vertex) (h : before1 u v) :
    before2 v u ↔ inv u.block v.block = true := by
  unfold before1 at h
  unfold before2 inv
  rcases h with h | ⟨he, hi⟩
  · have hn : v.block ≠ u.block := by intro he; rw [he] at h; exact Nat.lt_irrefl _ h
    simp [hn]
  · rw [he]
    simp [Nat.not_lt_of_ge (Nat.le_of_lt hi)]

-- Encode distinct edge witnesses by the A-subset (one of three pairs or
-- one of three singletons) and the remaining B vertex/vertices.
inductive EdgeTag where
  | mono
  | pair (p : Fin 3) (b : Nat)
  | single (x : Fin 3) (b c : Nat)
  deriving DecidableEq, Repr

def witness (p q r s t u a b c d e f : Nat) : List EdgeTag :=
  [.mono,.pair 0 p,.pair 0 q,.pair 1 r,.pair 1 s,.pair 2 t,.pair 2 u,
   .single 0 a b,.single 1 c d,.single 2 e f]

theorem witness_nodup (p q r s t u a b c d e f : Nat)
    (h0 : p ≠ q) (h1 : r ≠ s) (h2 : t ≠ u) :
    (witness p q r s t u a b c d e f).Nodup := by
  simp [witness, h0, h1, h2, List.nodup_cons]

theorem ten_witnesses (H : List EdgeTag) (p q r s t u a b c d e f : Nat)
    (h0 : p ≠ q) (h1 : r ≠ s) (h2 : t ≠ u)
    (h : ∀ x ∈ witness p q r s t u a b c d e f, x ∈ H) : 10 ≤ H.length := by
  have hh := (witness_nodup p q r s t u a b c d e f h0 h1 h2).length_le_of_subset h
  simpa [witness] using hh

-- All six balanced-coloring cases n <= 14, and equality at n=15.
def choose (n k : Nat) : Nat :=
  (List.range k).foldl (fun z i => z*(n-i)) 1 / (List.range k).foldl (fun z i => z*(i+1)) 1

theorem balanced_small : ∀ n : Fin 15, 3 ≤ n.val →
    10*(choose (n.val/2) 3 + choose ((n.val+1)/2) 3) < 2*choose n.val 3 := by decide +kernel

theorem balanced_fifteen : 10*(choose 7 3 + choose 8 3) = 2*choose 15 3 := by decide +kernel

-- Exact covering-design finite comparison. D = # L-sets containing an edge.
def N : Nat := 1445
def D : Nat := choose (N-34) (39-34)
def A : Nat := choose N 34
def C : Nat := choose 39 34
def B : Nat := choose 1090 34
def bound : Nat := (A*(10+7*46)+10*C-1)/(10*C)
theorem d_bits : 2^45 < D ∧ D ≤ 2^46 := by decide +kernel
theorem covering_witness : 100*bound < 96*B := by decide +kernel

#print axioms moment_nine
#print axioms sum_multiple
#print axioms degree_nine
#print axioms repair_types
#print axioms rank2_inj
#print axioms inversion_lift
#print axioms witness_nodup
#print axioms ten_witnesses
#print axioms balanced_small
#print axioms balanced_fifteen
#print axioms d_bits
#print axioms covering_witness
end StrongES125
