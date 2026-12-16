import GameIso
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace C4Game

structure Table where
  size : Nat
  masks : Nat
  stats : Nat
  moves : Array Nat

def maskAt (t : Table) (i : Nat) : Nat := (t.masks >>> (64*i)) % (2^64)
def graphAt (t : Table) (i : Nat) : Graph := fun a b => (maskAt t i).testBit (8*a.val+b.val)
def fuelAt (t : Table) (i : Nat) : Nat := (t.stats >>> (10*i)) % 32
def nimAt (t : Table) (i : Nat) : Nat := (t.stats >>> (10*i+5)) % 32

def code (t : Table) (i : Nat) (a b : V) : Nat := (t.moves.getD i 0 >>> (57*(8*a.val+b.val))) % (2^57)
def present (t : Table) (i : Nat) (a b : V) : Prop := code t i a b % 512 ≠ 0
def child (t : Table) (i : Nat) (a b : V) : Nat := code t i a b % 512 - 1
def perm (t : Table) (i : Nat) (a b : V) (x : V) : V := ⟨(code t i a b >>> (9+3*x.val))%8,Nat.mod_lt _ (by decide)⟩
def inv (t : Table) (i : Nat) (a b : V) (x : V) : V := ⟨(code t i a b >>> (33+3*x.val))%8,Nat.mod_lt _ (by decide)⟩

instance (t : Table) (i : Nat) (a b : V) : Decidable (present t i a b) := inferInstanceAs (Decidable (code t i a b % 512 ≠ 0))

def MoveOK (t : Table) (i : Nat) (a b : V) : Prop :=
  (Legal (graphAt t i) a b ↔ present t i a b) ∧
  (present t i a b →
    let j := child t i a b
    j < t.size ∧ fuelAt t j + 1 = fuelAt t i ∧ nimAt t j ≠ nimAt t i ∧
    (∀ x, perm t i a b (inv t i a b x) = x) ∧
    (∀ x, inv t i a b (perm t i a b x) = x) ∧
    (∀ x y, add (graphAt t i) a b x y = graphAt t j (perm t i a b x) (perm t i a b y)))

instance (t : Table) (i : Nat) (a b : V) : Decidable (MoveOK t i a b) := by unfold MoveOK; infer_instance

def RowOK (t : Table) (i : Nat) : Prop :=
  (fuelAt t i = 0 → nimAt t i = 0) ∧
  (∀ a b : V, MoveOK t i a b) ∧
  (∀ k : Fin (nimAt t i), ∃ a b : V, present t i a b ∧ nimAt t (child t i a b) = k.val)

instance (t : Table) (i : Nat) : Decidable (RowOK t i) := by unfold RowOK; infer_instance

theorem table_sound (t : Table) (ht : ∀ i, i<t.size → RowOK t i) (f : Nat) (i : Nat) (hi : i<t.size) (hf : fuelAt t i = f) : HasValue f (graphAt t i) (nimAt t i) := by
  induction f generalizing i with
  | zero =>
    have h := ht i hi
    refine ⟨h.1 hf,?_⟩
    intro a b hl
    have hm := h.2.1 a b
    have hc := (hm.2 (hm.1.mp hl)).2.1
    omega
  | succ f ih =>
    have h := ht i hi
    have step (a b : V) (hp : present t i a b) : HasValue f (add (graphAt t i) a b) (nimAt t (child t i a b)) := by
      let j := child t i a b
      obtain ⟨hj,hfuel,_,hpq,hqp,hadj⟩ := (h.2.1 a b).2 hp
      have hfuel' : fuelAt t j + 1 = fuelAt t i := hfuel
      have hv := ih j hj (by omega)
      let iso : Iso (add (graphAt t i) a b) (graphAt t j) := ⟨perm t i a b,inv t i a b,hpq,hqp,hadj⟩
      exact value_iso f _ _ iso.symm _ hv
    constructor
    · intro a b hl
      have hm := h.2.1 a b
      have hp := hm.1.mp hl
      exact ⟨_,step a b hp,(hm.2 hp).2.2.1⟩
    · intro k hk
      obtain ⟨a,b,hp,hk'⟩ := h.2.2 ⟨k,hk⟩
      refine ⟨a,b,(h.2.1 a b).1.mpr hp,?_⟩
      have hv := step a b hp
      change nimAt t (child t i a b) = k at hk'
      rwa [hk'] at hv

end C4Game
