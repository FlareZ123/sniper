import Std

namespace GenusTree40

-- A forest leaf u adjacent to v: the equations at u and v, and the
-- remaining equations (where v contributes only through x_v).
def leafSystem {α : Type} (s : (α → Bool) → Bool)
    (r : (α → Bool) → α → Bool) (a : α → Bool)
    (xu xv : Bool) (w : α → Bool) : Prop :=
  xv = false ∧ (xu ^^ s w) = false ∧
    ∀ i, (r w i ^^ (a i && xv)) = false

theorem leaf_elimination {α : Type} (s : (α → Bool) → Bool)
    (r : (α → Bool) → α → Bool) (a : α → Bool)
    (xu xv : Bool) (w : α → Bool) :
    leafSystem s r a xu xv w ↔
      xv = false ∧ xu = s w ∧ ∀ i, r w i = false := by
  cases xv <;> cases xu <;> cases hs : s w <;> simp [leafSystem, hs]

theorem leaf_extension_unique {α : Type} (s : (α → Bool) → Bool)
    (r : (α → Bool) → α → Bool) (a : α → Bool) (w : α → Bool)
    (h : ∀ i, r w i = false) :
    leafSystem s r a (s w) false w ∧
      ∀ xu xv, leafSystem s r a xu xv w → (xu, xv) = (s w, false) := by
  constructor
  · exact (leaf_elimination s r a _ _ w).mpr ⟨rfl, rfl, h⟩
  · intro xu xv hsys
    obtain ⟨hv, hu, _⟩ := (leaf_elimination s r a _ _ w).mp hsys
    rw [hu, hv]

-- Local alternation is a parity toggle at the two shared-edge endpoints.
def crossing (flipU flipV : Bool) : Bool := flipU ^^ flipV

theorem two_flip_invariant (u v : Bool) : crossing (!u) (!v) = crossing u v := by
  cases u <;> cases v <;> decide

theorem one_flip_toggles (u v : Bool) : crossing (!u) v = !(crossing u v) := by
  cases u <;> cases v <;> decide

theorem xor_fibre (b : Bool) :
    ([(false,false),(false,true),(true,false),(true,true)].filter
      (fun p => crossing p.1 p.2 == b)).length = 2 := by
  cases b <;> decide

-- Literal matching dynamic program on a rooted path, edge order root-first.
-- Result = (matching number, increment at first vertex).
def pathState : List Bool → Nat × Bool
  | [] => (0,false)
  | e :: es =>
    let (m,b) := pathState es
    let c := e && !b
    (m + (if c then 1 else 0), c)

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

def p4counts (b : Bool) (m : Nat) : Nat :=
  ((words 3).filter fun w => pathState w == (m,b)).length

theorem p4_table :
    p4counts false 0 = 1 ∧ p4counts false 1 = 4 ∧
    p4counts false 2 = 0 ∧ p4counts true 0 = 0 ∧
    p4counts true 1 = 1 ∧ p4counts true 2 = 2 := by decide

theorem p4_states_exhaust :
    (words 3).all (fun w => (pathState w).1 ≤ 2) = true := by decide

-- Bernoulli decomposition conditional on the path-root increment.
def p4Weight (b : Bool) (x : Nat) : Nat :=
  ((words 3).filter (fun w => (pathState w).2 == b)).foldl
    (fun s w => s + x ^ (pathState w).1) 0

theorem p4_weights (x : Nat) :
    p4Weight false x = 1 + 4*x ∧ p4Weight true x = x + 2*x*x := by
  simp [p4Weight, words, pathState, Nat.pow_succ]
  simp only [Nat.mul_assoc]
  omega

-- Strict arithmetic midpoint implies strict adjacent-product inequality.
theorem midpoint_implies_product (a b c : Nat) (h : a+c < 2*b) : a*c < b*b := by
  by_cases hab : a ≤ b
  · have hb : b > 0 := by omega
    by_cases hcb : c ≤ b
    · have hlt : a < b ∨ c < b := by omega
      rcases hlt with ha | hc
      · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left a hcb) (Nat.mul_lt_mul_of_pos_right ha hb)
      · exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right c hab) (Nat.mul_lt_mul_of_pos_left hc hb)
    · have hdiff : c-b < b-a := by omega
      have heq : a + (b-a) = b := by omega
      have hc : c = b + (c-b) := by omega
      have hprod : a*(c-b) < b*(b-a) := by
        exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right (c-b) hab)
          (Nat.mul_lt_mul_of_pos_left hdiff hb)
      calc
        a*c = a*b+a*(c-b) := by exact congrArg (a * ·) hc |>.trans (Nat.mul_add a b (c-b))
        _ < a*b+b*(b-a) := Nat.add_lt_add_left hprod _
        _ = b*b := by rw [Nat.mul_comm a b, ←Nat.mul_add, heq]
  · have hswap : c+a < 2*b := by omega
    have hc : c ≤ b := by omega
    have hb : b > 0 := by omega
    have hdiff : a-b < b-c := by omega
    have heq : c+(b-c)=b := by omega
    have ha : a = b+(a-b) := by omega
    have hp : c*(a-b)<b*(b-c) := by
      exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right (a-b) hc)
        (Nat.mul_lt_mul_of_pos_left hdiff hb)
    calc
      a*c = c*a := Nat.mul_comm _ _
      _ = c*b+c*(a-b) := by exact congrArg (c * ·) ha |>.trans (Nat.mul_add c b (a-b))
      _ < c*b+b*(b-c) := Nat.add_lt_add_left hp _
      _ = b*b := by rw [Nat.mul_comm c b, ←Nat.mul_add, heq]

#print axioms leaf_elimination
#print axioms leaf_extension_unique
#print axioms two_flip_invariant
#print axioms one_flip_toggles
#print axioms xor_fibre
#print axioms p4_table
#print axioms p4_states_exhaust
#print axioms p4_weights
#print axioms midpoint_implies_product
end GenusTree40
