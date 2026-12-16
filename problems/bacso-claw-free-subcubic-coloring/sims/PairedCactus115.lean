import Std
namespace PairedCactus115

def bit (b : Bool) : Nat := if b then 1 else 0

def flag (a : Bool) (i : Nat) : Bool := if i % 2 = 0 then a else !a

def crossCount (a : Bool) (i : Nat) : Nat := if a then i / 2 else (i+1)/2

def pathColor (a c : Bool) (i : Nat) : Bool :=
  if crossCount a i % 2 = 0 then c else !c

theorem flag_step (a : Bool) (i : Nat) : flag a (i+1) = !flag a i := by
  have h : i % 2 = 0 ∨ i % 2 = 1 := by omega
  rcases h with h | h
  · simp [flag,h,show (i+1)%2 ≠ 0 by omega]
  · simp [flag,show i%2 ≠ 0 by omega,show (i+1)%2 = 0 by omega]

theorem cross_step (a : Bool) (i : Nat) :
  crossCount a (i+1) = crossCount a i + bit (!flag a i) := by
  cases a <;> by_cases h : i % 2 = 0 <;> simp [crossCount,flag,bit,h] <;> omega

theorem pathColor_step (a c : Bool) (i : Nat) :
  pathColor a c (i+1) = if flag a i then pathColor a c i else !pathColor a c i := by
  unfold pathColor
  rw [cross_step]
  cases hf : flag a i
  · simp [bit]
    have h : crossCount a i % 2 = 0 ∨ crossCount a i % 2 = 1 := by omega
    rcases h with h | h
    · simp [h,show (crossCount a i+1)%2 ≠ 0 by omega]
    · simp [show crossCount a i%2 ≠ 0 by omega,show (crossCount a i+1)%2 = 0 by omega]
  · simp [bit]

def MatchedPath (n : Nat) (m c : Nat → Bool) : Prop :=
  (∀ i, i+1 < n → m (i+1) = !m i) ∧
  (∀ i, i < n → c (i+1) = if m i then c i else !c i)

theorem matching_flags_unique (n : Nat) (m : Nat → Bool)
    (h : ∀ i, i+1 < n → m (i+1) = !m i) :
    ∀ i, i < n → m i = flag (m 0) i := by
  intro i
  induction i with
  | zero => simp [flag]
  | succ i ih =>
    intro hi
    rw [h i hi, flag_step, ih (by omega)]

theorem matching_colors_unique (n : Nat) (m c : Nat → Bool)
    (h : MatchedPath n m c) : ∀ i, i ≤ n → c i = pathColor (m 0) (c 0) i := by
  intro i
  induction i with
  | zero => cases m 0 <;> simp [pathColor,crossCount]
  | succ i ih =>
    intro hi
    rw [h.2 i (by omega),pathColor_step,matching_flags_unique n m h.1 i (by omega),ih (by omega)]

theorem exact_path (n : Nat) (hn : 0 < n) (a b x y : Bool) :
  (∃ m c : Nat → Bool, MatchedPath n m c ∧ m 0 = a ∧ m (n-1) = b ∧ c 0 = x ∧ c n = y)
  ↔ b = flag a (n-1) ∧ y = pathColor a x n := by
  constructor
  · rintro ⟨m,c,h,hm,hb,hc,hy⟩
    constructor
    · rw [← hb, matching_flags_unique n m h.1 (n-1) (by omega), hm]
    · rw [← hy, matching_colors_unique n m c h n (by omega),hm,hc]
  · rintro ⟨hb,hy⟩
    refine ⟨flag a,pathColor a x,⟨fun i _ => flag_step a i,fun i _ => pathColor_step a x i⟩,?_,hb.symm,?_,hy.symm⟩
    · simp [flag]
    · cases a <;> simp [pathColor,crossCount]

-- If the alternating matched/nonmatched edge pattern covers the path interior,
-- this construction makes exactly its nonmatched edges cross. Every interior
-- vertex is then incident with both kinds of edge.
theorem path_interior (n : Nat) (m c : Nat → Bool) (h : MatchedPath n m c) (i : Nat)
    (hi : i+1 < n) :
    (m i ≠ m (i+1)) ∧ (c (i+1) ≠ c i ∨ c (i+1) ≠ c (i+2)) := by
  have h0 := h.2 i (by omega)
  have h1 := h.2 (i+1) hi
  have h2 := h.1 i hi
  cases hm : m i <;> cases hc : c i <;> simp_all

-- Local matching edges have equal colors.
def Same (m a b : Bool) : Prop := m = true → a = b

-- External match flags x,y,z and internal edge flags e,f,g (ab,bc,ca).
-- For opposite-neighbor necessity permit any unmatched port to be opposite
-- externally (even if absent). The exact criterion implies internal opposite
-- neighbors, so this relaxation is exact for every actual subset of ports.
def TriOK (a b c x y z e f g : Bool) : Prop :=
  bit x + bit e + bit g = 1 ∧ bit y + bit e + bit f = 1 ∧
  bit z + bit f + bit g = 1 ∧
  Same e a b ∧ Same f b c ∧ Same g c a ∧
  (a ≠ b ∨ a ≠ c ∨ x = false) ∧
  (b ≠ a ∨ b ≠ c ∨ y = false) ∧
  (c ≠ a ∨ c ≠ b ∨ z = false)

def TriState (a b c x y z : Bool) : Prop :=
  (x = true ∧ y = false ∧ z = false ∧ b = c ∧ a ≠ b) ∨
  (x = false ∧ y = true ∧ z = false ∧ a = c ∧ b ≠ a) ∨
  (x = false ∧ y = false ∧ z = true ∧ a = b ∧ c ≠ a) ∨
  (x = true ∧ y = true ∧ z = true ∧ (a ≠ b ∨ b ≠ c))

-- Bool quantifiers must be reduced to the two finite cases (kernel computation).
theorem triangle_exact : ∀ a b c x y z : Bool,
    (∃ e f g : Bool, TriOK a b c x y z e f g) ↔ TriState a b c x y z := by
  intro a b c x y z
  cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> cases z <;> simp [Bool.exists_bool, TriOK,TriState,Same,bit]

-- Diamond tips a,b, centers c,d, external matching flags x,y.
-- Internal matching flags e,f,g,h,j for ac,ad,bc,bd,cd.
def DiaOK (a b c d x y e f g h j : Bool) : Prop :=
  bit x + bit e + bit f = 1 ∧ bit y + bit g + bit h = 1 ∧
  bit e + bit g + bit j = 1 ∧ bit f + bit h + bit j = 1 ∧
  Same e a c ∧ Same f a d ∧ Same g b c ∧ Same h b d ∧ Same j c d ∧
  (a ≠ c ∨ a ≠ d ∨ x = false) ∧ (b ≠ c ∨ b ≠ d ∨ y = false) ∧
  (c ≠ a ∨ c ≠ b ∨ c ≠ d) ∧ (d ≠ a ∨ d ≠ b ∨ d ≠ c)

def DiaState (a b x y : Bool) : Prop :=
  (x = false ∧ y = false ∧ a ≠ b) ∨ (x = true ∧ y = true ∧ a = b)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem diamond_exact : ∀ a b x y : Bool,
    (∃ c d e f g h j : Bool, DiaOK a b c d x y e f g h j) ↔ DiaState a b x y := by
  intro a b x y
  cases a <;> cases b <;> cases x <;> cases y <;> simp [Bool.exists_bool, DiaOK,DiaState,Same,bit]

-- In a rigid cyclic chunk a cycle of length L contains k off-cycle matched
-- partners, one at each block, and m internal matching edges. Its nonmatching
-- edge count L-m must be even. The total chunk order is L+k.
theorem rigid_cycle_arithmetic (L k m : Nat) (h : 2*m+k = L) :
    (L-m)%2 = 0 ↔ (L+k)%4 = 0 := by omega

-- A list of endpoint relations: none is unrestricted, some p requires XOR p.
def Rel (r : Option Bool) (a b : Bool) : Prop :=
  match r with
  | none => True
  | some p => b = (a ^^ p)

def Walk : List (Option Bool) → Bool → Bool → Prop
  | [], a, b => a = b
  | r :: rs, a, b => ∃ c, Rel r a c ∧ Walk rs c b

def parity : List (Option Bool) → Bool
  | [] => false
  | r :: rs => r.getD false ^^ parity rs

theorem exact_walk (rs : List (Option Bool)) (a b : Bool) :
  Walk rs a b ↔ none ∈ rs ∨ b = (a ^^ parity rs) := by
  induction rs generalizing a b with
  | nil => simp [Walk,parity,eq_comm]
  | cons r rs ih =>
    cases r with
    | none =>
      constructor
      · intro _
        exact Or.inl (by simp)
      · intro _
        refine ⟨b ^^ parity rs, trivial, (ih _ _).mpr (Or.inr ?_)⟩
        cases b <;> cases parity rs <;> rfl
    | some p =>
      constructor
      · rintro ⟨c,hc,hw⟩
        change c = (a ^^ p) at hc
        subst c
        rcases (ih _ _).mp hw with h | h
        · exact Or.inl (List.mem_cons_of_mem _ h)
        · exact Or.inr (by simpa [parity, Bool.xor_assoc] using h)
      · intro h
        refine ⟨a ^^ p,rfl,(ih _ _).mpr ?_⟩
        rcases h with h | h
        · exact Or.inl (by simpa using h)
        · exact Or.inr (by simpa [parity, Bool.xor_assoc] using h)

theorem cycle_closure (rs : List (Option Bool)) :
    (∃ a : Bool, Walk rs a a) ↔ none ∈ rs ∨ parity rs = false := by
  constructor
  · rintro ⟨a,h⟩
    rcases (exact_walk rs a a).mp h with h | h
    · exact Or.inl h
    · right
      cases a <;> cases hp : parity rs <;> simp [hp] at h ⊢
  · intro h
    refine ⟨false,(exact_walk rs false false).mpr ?_⟩
    rcases h with h | h
    · exact Or.inl h
    · exact Or.inr (by simp [h])

#print axioms flag_step
#print axioms cross_step
#print axioms pathColor_step
#print axioms matching_flags_unique
#print axioms matching_colors_unique
#print axioms exact_path
#print axioms path_interior
#print axioms triangle_exact
#print axioms diamond_exact
#print axioms rigid_cycle_arithmetic
#print axioms exact_walk
#print axioms cycle_closure
end PairedCactus115
