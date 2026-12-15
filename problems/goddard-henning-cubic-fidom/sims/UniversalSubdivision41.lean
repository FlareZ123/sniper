import Std

namespace UniversalSubdivision41

abbrev Row := Nat × Nat
abbrev Table := List Row

def mass (t : Table) (P : Nat → Bool) : Nat :=
  ((t.filter (fun r => P r.1)).map Prod.snd).sum

def b (w i : Nat) : Bool := w.testBit i

def interiorOK (w k : Nat) : Bool :=
  (List.range k).all fun j => !b w (j+1) || b w j || b w (j+2)

def endpoints (w k : Nat) (x y : Bool) : Bool :=
  (b w 0 == x) && (b w (k+1) == y)

def probNum (x : Bool) : Nat := if x then 79 else 46

def states : List Bool := [false,true]

def ordinaryOK (t : Table) (k d : Nat) : Bool :=
  states.all fun x => states.all fun y =>
    let e := mass t (fun w => endpoints w k x y)
    (15625*e == d*probNum x*probNum y) &&
    (!x || 79*mass t (fun w => endpoints w k x y && b w 1) == 50*e) &&
    (!y || 79*mass t (fun w => endpoints w k x y && b w k) == 50*e)

def loopOK (t : Table) (k d : Nat) : Bool :=
  (t.all fun r => b r.1 0 == b r.1 (k+1)) &&
  (125*mass t (fun w => b w 0) == 79*d) &&
  (79^2 * mass t (fun w => b w 0 && !b w 1 && !b w k) <=
    29^2 * mass t (fun w => b w 0))

def interfaceOK (t : Table) (d : Nat) : Bool :=
  (mass t (fun w => !b w 1 && !b w 2) == 0) &&
  (states.all fun x => states.all fun y =>
    5*mass t (fun w => (b w 1 == x) && (b w 2 == y)) <= 2*d)

def tableOK (t : Table) (k d : Nat) (loop pump : Bool) : Bool :=
  (mass t (fun _ => true) == d) &&
  t.all (fun r => r.2 > 0 && r.1 < 2^(k+2) && interiorOK r.1 k) &&
  (List.range k).all (fun j => 5*mass t (fun w => b w (j+1)) >= 3*d) &&
  (List.range (k+1)).all (fun j => 5*mass t (fun w => b w j && b w (j+1)) <= 2*d) &&
  (if loop then loopOK t k d else ordinaryOK t k d) &&
  (!pump || interfaceOK t d)

def t2 : Table := [(6,2116),(8,1334),(12,834),(14,1466),(1,1334),(3,1291),(7,1009),(13,2291),(11,2291),(15,1659)]
def t3 : Table := [(12,1791),(6,325),(16,834),(22,500),(30,2300),(13,1334),(7,2300),(25,2291),(19,2291),(27,834),(31,825)]
def t4 : Table := [(6,2116),(44,1334),(54,1291),(62,1009),(13,509),(29,825),(27,2300),(45,2291),(59,2116),(55,1834)]
def t5 : Table := [(54,2116),(76,325),(70,1009),(110,9),(126,2291),(13,500),(29,834),(3,1291),(51,1009),(109,2291),(91,2291),(123,834),(103,825)]
def t6 : Table := [(118,632),(110,1484),(188,966),(198,2300),(182,368),(29,9),(61,1325),(123,834),(7,825),(55,466),(111,175),(237,1466),(221,825),(243,1659),(155,2291)]
def l2 : Table := [(6,46),(13,29),(11,50)]
def l3 : Table := [(12,1659),(6,1134),(14,841),(17,841),(29,1450),(27,2500),(23,1450)]
def l4 : Table := [(28,21),(6,21),(30,4),(49,25),(45,4),(59,25),(39,4),(47,21)]
def l6 : Table := [(108,1134),(118,1975),(110,525),(237,316),(157,316),(221,1134),(189,525),(195,525),(219,1975),(183,1450)]
def l7 : Table := [(236,21),(54,21),(246,4),(365,4),(413,25),(307,4),(475,25),(359,21)]

-- Fixed, small, exact rational distributions. No native evaluation.
theorem ordinary_2 : tableOK t2 2 15625 false false = true := by decide
theorem ordinary_3 : tableOK t3 3 15625 false false = true := by decide
theorem ordinary_4 : tableOK t4 4 15625 false true = true := by decide
theorem ordinary_5 : tableOK t5 5 15625 false true = true := by decide
theorem ordinary_6 : tableOK t6 6 15625 false true = true := by decide
theorem loop_2 : tableOK l2 2 125 true true = true := by decide
theorem loop_3 : tableOK l3 3 9875 true false = true := by decide
theorem loop_4 : tableOK l4 4 125 true false = true := by decide
theorem loop_6 : tableOK l6 6 9875 true true = true := by decide
theorem loop_7 : tableOK l7 7 125 true true = true := by decide

-- Inserting the three bits v, !(u&&v), u into an interface uv.
def mid (u v : Bool) : Bool := !(u && v)
def good (a b c : Bool) : Bool := !b || a || c

-- Existing endpoint tests unchanged because immediate neighbors are retained;
-- all three inserted vertices have support.
theorem insert_local (u v : Bool) (h : u || v = true) :
  good u v (mid u v) = true ∧
  good v (mid u v) u = true ∧
  good (mid u v) u v = true := by
  cases u <;> cases v <;> simp_all [good, mid]

-- The three possible pair states are cyclically permuted by the insertion.
-- Thus each new vertex is omitted with one of the three old state masses;
-- each new edge has both endpoints included with one of those masses.
theorem insertion_arithmetic (d p01 p10 p11 : Nat)
    (sum : p01+p10+p11=d)
    (a : 5*p01<=2*d) (b : 5*p10<=2*d) (c : 5*p11<=2*d) :
    3*d <= 5*(p10+p11) ∧ 3*d <= 5*(p01+p11) ∧
    3*d <= 5*(p01+p10) := by omega

theorem interface_permutation (u v : Bool) (h : u || v = true) :
  (v && mid u v) = (!u && v) ∧
  (mid u v && u) = (u && !v) ∧
  (u || v) = true := by cases u <;> cases v <;> simp_all [mid]

def pathOK : List Bool → Bool
  | a::b::c::t => good a b c && pathOK (b::c::t)
  | _ => true

-- The path can be pumped at its first two internal vertices. Old interior
-- triples at both boundaries are preserved literally.
theorem insert_path (h u v : Bool) (tail : List Bool) (hpair : u || v = true) :
    pathOK (h::u::v::mid u v::u::v::tail) = pathOK (h::u::v::tail) := by
  obtain ⟨h1,h2,h3⟩ := insert_local u v hpair
  simp [pathOK,h1,h2,h3]

-- All-length pumping, with the original first interface still available.
def pump (h u v : Bool) (tail : List Bool) (n : Nat) : List Bool :=
  match n with
  | 0 => h::u::v::tail
  | n+1 => pump h u v (mid u v::u::v::tail) n

theorem pump_valid (h u v : Bool) (tail : List Bool) (n : Nat) (hpair : u || v = true) :
    pathOK (pump h u v tail n) = pathOK (h::u::v::tail) := by
  induction n generalizing tail with
  | zero => rfl
  | succ n ih =>
    rw [pump,ih,insert_path h u v tail hpair]

theorem pump_length (h u v : Bool) (tail : List Bool) (n : Nat) :
    (pump h u v tail n).length = tail.length+3+3*n := by
  induction n generalizing tail with
  | zero => simp [pump]
  | succ n ih => rw [pump,ih]; simp; omega

-- Exact scalar constraints for singleton paths and repeated endpoints.
theorem singleton_constants :
  46*46+2*79*46+2616+3625=15625 ∧
  79*79=2616+3625 ∧
  5*(2*79*46+2616)>=3*15625 ∧
  5*(79*46+2616)=2*15625 ∧
  3625*79=29*9875 ∧
  2*2616<=6241 ∧ 6241<=3*2616 ∧
  79*(6241-2*2616)*125 <= 46^2*6241 := by decide

theorem direct_and_repair :
  5*79^2<=2*125^2 ∧
  29*125<=46*79 ∧
  5*79*(125^3-46^3)>=3*125^4 := by decide

theorem repair_failure_power (k : Nat) (hk : 3 <= k) :
    395*46^k <= 20*125^k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
  clear hk
  induction j with
  | zero => decide
  | succ j ih =>
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ]
    calc
      395 * (46^(3+j) * 46) = (395*46^(3+j))*46 := by rw [Nat.mul_assoc]
      _ <= (20*125^(3+j))*46 := Nat.mul_le_mul_right _ ih
      _ <= (20*125^(3+j))*125 := Nat.mul_le_mul_left _ (by decide)
      _ = 20 * (125^(3+j)*125) := by rw [Nat.mul_assoc]

theorem repair_marginal (k : Nat) (hk : 3 <= k) :
    5*79*(125^k-46^k) >= 3*125^(k+1) := by
  have h := repair_failure_power k hk
  have hpow : 46^k <= 125^k := Nat.pow_le_pow_left (by decide) _
  rw [Nat.mul_sub, Nat.pow_succ]
  omega

-- Every cycle length admits r disjoint runs, each of length >=2,
-- separated by at least one zero. The desired mean count is at least
-- 3n/5 and at most n-r, while each edge count is at most 2n/5.
theorem cycle_counts (n : Nat) (hn : 3<=n) :
    let r := n/3
    1<=r ∧ 3*r<=n ∧ n<=5*r ∧ 3*n<=5*(n-r) ∧ 5*r<=2*n := by
  have h : n%3<3 := Nat.mod_lt _ (by decide)
  have he := Nat.mod_add_div n 3
  dsimp
  omega

-- If all chosen low vertices already have a chosen neighbor, removing only
-- isolated high vertices does not remove a witness for any chosen vertex.
theorem repair_no_isolates {V : Type} (E : V → V → Prop)
    (sym : ∀ v w, E v w → E w v) (R : V → Prop) (High : V → Prop)
    (low : ∀ v, R v → ¬High v → ∃ w, R w ∧ E v w) :
    let U := fun v => R v ∧ (High v → ∃ w, R w ∧ E v w)
    ∀ v, U v → ∃ w, U w ∧ E v w := by
  classical
  dsimp
  intro v hv
  have ex : ∃ w, R w ∧ E v w := by
    by_cases h : High v
    · exact hv.2 h
    · exact low v hv.1 h
  obtain ⟨w, hw, edge⟩ := ex
  exact ⟨w, ⟨hw, fun _ => ⟨v,hv.1,sym v w edge⟩⟩, edge⟩

#print axioms ordinary_2
#print axioms ordinary_3
#print axioms ordinary_4
#print axioms ordinary_5
#print axioms ordinary_6
#print axioms loop_2
#print axioms loop_3
#print axioms loop_4
#print axioms loop_6
#print axioms loop_7
#print axioms insert_local
#print axioms insertion_arithmetic
#print axioms interface_permutation
#print axioms insert_path
#print axioms pump_valid
#print axioms pump_length
#print axioms singleton_constants
#print axioms direct_and_repair
#print axioms repair_failure_power
#print axioms repair_marginal
#print axioms cycle_counts
#print axioms repair_no_isolates

end UniversalSubdivision41
