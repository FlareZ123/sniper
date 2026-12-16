import Std

namespace Tournament25

/-- High x-supports are complements of at most two of six indices. -/
def high (s : Nat) : Bool := s < 64 && 4 <= (List.range 6).countP (fun i => s.testBit i)

def common (s t : Nat) : Nat :=
  (List.range 6).countP (fun i => s.testBit i && t.testBit i)

theorem high_support_intersection :
    (List.range 64).all (fun s => (List.range 64).all (fun t =>
      !(high s && high t) || 2 <= common s t)) = true := by decide

/-- A label block is outside with no certified prime colon, outside with a
    prime colon, or inside. A minimal witness costs respectively 0, v, a. -/
inductive Status where
  | outside | witness | member
  deriving DecidableEq, Repr

def member : Status -> Bool
  | .member => true
  | _ => false

def sumMember (s t : Status) : Bool := member s || member t

def productPrime (s t : Status) : Bool :=
  (s == .member && t == .witness) || (s == .witness && t == .member)

def cost (a v : Nat) : Status -> Nat
  | .outside => 0
  | .witness => v
  | .member => a

def pairValid (ip im jp jm : Status) : Bool :=
  sumMember ip im && sumMember jp jm && productPrime ip jm

theorem pair_cost_lower (a v : Nat) (ip im jp jm : Status)
    (h : pairValid ip im jp jm = true) :
    2*a+v <= cost a v ip + cost a v im + cost a v jp + cost a v jm := by
  cases ip <;> cases im <;> cases jp <;> cases jm <;>
    simp [pairValid, sumMember, member, productPrime, cost] at h ⊢ <;> omega

theorem pair_cost_attained (a v : Nat) :
    pairValid .witness .member .outside .member = true ∧
    cost a v .witness + cost a v .member + cost a v .outside +
      cost a v .member = 2*a+v := by
  simp [pairValid, sumMember, member, productPrime, cost]
  omega

/-- For i<j<k, pair membership for all three pairs requires i+, j-, j+, k-.
    No degree constraint is needed for i- or k+. -/
def tripleValid (ip _im jp jm _kp km : Status) : Bool :=
  (member ip && member jm) && (member ip && member km) &&
    (member jp && member km)

theorem triple_four_members (ip im jp jm kp km : Status)
    (h : tripleValid ip im jp jm kp km = true) :
    ip = .member ∧ jp = .member ∧ jm = .member ∧ km = .member := by
  cases ip <;> cases jp <;> cases jm <;> cases km <;>
    simp [tripleValid, member] at h ⊢

theorem triple_cost_lower (a v : Nat) (ip im jp jm kp km : Status)
    (h : tripleValid ip im jp jm kp km = true) :
    4*a <= cost a v ip + cost a v im + cost a v jp + cost a v jm +
      cost a v kp + cost a v km := by
  obtain ⟨hi,hj,hjm,hk⟩ := triple_four_members ip im jp jm kp km h
  subst ip; subst jp; subst jm; subst km
  simp [cost]
  omega

theorem triple_cost_attained (a v : Nat) :
    tripleValid .member .outside .member .member .outside .member = true ∧
    cost a v .member + cost a v .outside + cost a v .member +
      cost a v .member + cost a v .outside + cost a v .member = 4*a := by
  simp [tripleValid, member, cost]
  omega

/-- Exact normalization of the three prime-colon cases. -/
theorem v_intercept (m a v : Nat) (hm : 6 <= m) (ha : 1 <= a) :
    min (m-1+2*v) (min (m-2+2*a+v) (m-3+4*a)) =
      m-1+2*min v (2*a-1) := by
  by_cases hv : v <= 2*a-1
  · have h1 : m-1+2*v <= m-2+2*a+v := by omega
    have h2 : m-1+2*v <= m-3+4*a := by omega
    rw [Nat.min_eq_left hv, Nat.min_eq_left (by omega : m-1+2*v <= min (m-2+2*a+v) (m-3+4*a))]
  · have h1 : m-3+4*a <= m-2+2*a+v := by omega
    have h2 : m-3+4*a <= m-1+2*v := by omega
    rw [Nat.min_eq_right h1, Nat.min_eq_right h2, Nat.min_eq_right (by omega : 2*a-1 <= v)]
    omega

/-- The all-odd second-power witness is never cheaper. -/
theorem no_second_power_discount (m a v : Nat) (hm : 6 <= m) (ha : 1 <= a) :
    m-1+2*min v (2*a-1) <= m+m*a-2 := by
  have h : min v (2*a-1) <= 2*a-1 := Nat.min_le_right ..
  have hh : 6*a <= m*a := Nat.mul_le_mul_right a hm
  omega

theorem regularity_max (m r : Nat) (hm : 6 <= m) (hr : 1 <= r) :
    max (m-1+2*(r-1)) (max (m-2+(2*r-1)) (m-3)) = m+2*r-3 := by
  omega

/-- New block compresses two complement-support blocks by one unit in each
    budget. Hence the ratio strictly increases whenever C+1>r. -/
theorem compression_strict (C r : Nat) (h : r < C+1) :
    (2*C+6)*(2*r+3) < (2*C+5)*(2*r+4) := by
  have h' : (2*C+5)*(2*r+4) = (2*C+5)*(2*r+3)+(2*C+5) := by
    rw [show 2*r+4 = (2*r+3)+1 by omega, Nat.mul_add, Nat.mul_one]
  have h'' : (2*C+6)*(2*r+3) = (2*C+5)*(2*r+3)+(2*r+3) := by
    rw [show 2*C+6 = (2*C+5)+1 by omega, Nat.add_mul, Nat.one_mul]
  omega

theorem record_all_fields :
    5+2*min 24 (2*12-1) = 51 ∧ 3+2*18 = 39 ∧ 10*51 > 13*39 := by decide

theorem record_non_two :
    5+2*min 18 (2*9-1) = 39 ∧ 3+2*13 = 29 ∧ 3*39 > 4*29 := by decide

#print axioms high_support_intersection
#print axioms pair_cost_lower
#print axioms pair_cost_attained
#print axioms triple_four_members
#print axioms triple_cost_lower
#print axioms triple_cost_attained
#print axioms v_intercept
#print axioms no_second_power_discount
#print axioms regularity_max
#print axioms compression_strict
#print axioms record_all_fields
#print axioms record_non_two

end Tournament25
