import Std

/-! Finite integer certificate for Agent48 four-cycle switching.
    Grouped-law recurrence completeness, local degree/diagonal implication,
    and numerical charges are formalized. The graph argument is in the manuscript. -/
namespace FourCycle48

-- h.val + 2 is the clamped degree, h ranges over 2,...,10.
def degree (h : Fin 9) : Nat := h.val + 2

def chord (m : Fin 4) (v : Fin 4) : Bool :=
  if v.val % 2 == 0 then m.val % 2 == 1 else m.val / 2 == 1

def internalDegree (m : Fin 4) (v : Fin 4) : Nat :=
  2 + if chord m v then 1 else 0

def adjacent (m : Fin 4) (v s : Fin 4) : Bool :=
  if v == s then false
  else if v.val % 2 != s.val % 2 then true else chord m v

-- All probabilities scaled by 16.
def Z16 : Nat → Nat
  | 0 => 16
  | 1 | 2 => 8
  | 3 | 4 => 4
  | 5 | 6 => 2
  | 7 | 8 => 1
  | _ => 0

def O16 : Nat → Nat
  | 0 | 1 | 2 => 16
  | 3 | 4 => 8
  | 5 | 6 => 4
  | 7 | 8 => 2
  | _ => 0

-- A group records the numbers of neighbors in the two parity classes.
abbrev Group := Fin 3 × Fin 3

def size (g : Group) : Nat := g.1.val + g.2.val

def zeroCount (g : Group) : Nat :=
  (if g.1.val = 0 then 1 else 0) + (if g.2.val = 0 then 1 else 0)

def oneCount (g : Group) : Nat :=
  (if g.1.val = 1 then 1 else 0) + (if g.2.val = 1 then 1 else 0)

def groups : List Group :=
  ((List.finRange 3).flatMap fun a => (List.finRange 3).map fun b => (a,b)).filter
    fun g => 0 < size g

theorem mem_groups (g : Group) (h : 0 < size g) : g ∈ groups := by
  apply List.mem_filter.mpr
  constructor
  · apply List.mem_flatMap.mpr
    exact ⟨g.1, List.mem_finRange _, List.mem_map.mpr ⟨g.2, List.mem_finRange _, rfl⟩⟩
  · simpa using h

-- Integer numerators with denominator 2^r, where r is total positions.
def extend (g : Group) (q : Nat × Nat) : Nat × Nat :=
  let t := 2^(size g-1)
  (q.1 * zeroCount g * t, (q.1 * oneCount g + q.2 * zeroCount g) * t)

def total : List Group → Nat
  | [] => 0
  | g::gs => size g + total gs

def law : List Group → Nat × Nat
  | [] => (1,0)
  | g::gs => extend g (law gs)

-- Explicit recurrence table, closed under every allowed next group.
def laws : Nat → List (Nat × Nat)
  | 0 => [(1,0)]
  | 1 => [(1,1)]
  | 2 => [(0,4),(1,2),(2,0)]
  | 3 => [(0,4),(1,3),(2,2)]
  | 4 => [(0,0),(0,4),(0,8),(1,4),(2,4),(4,0)]
  | 5 => [(0,0),(0,4),(0,8),(1,5),(2,6),(4,4)]
  | 6 => [(0,0),(0,4),(0,8),(0,16),(1,6),(2,8),(4,8),(8,0)]
  | 7 => [(0,0),(0,4),(0,8),(0,16),(1,7),(2,10),(4,12),(8,8)]
  | 8 => [(0,0),(0,4),(0,8),(0,16),(0,32),(1,8),(2,12),(4,16),(8,16),(16,0)]
  | _ => []

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table_closed : ∀ (r : Fin 9) (a b : Fin 3),
    0 < size (a,b) → r.val + size (a,b) ≤ 8 →
    (laws r.val).all (fun q => decide (extend (a,b) q ∈ laws (r.val + size (a,b)))) = true := by
  decide

theorem law_mem (gs : List Group) (hp : ∀ g ∈ gs, 0 < size g)
    (hr : total gs ≤ 8) : law gs ∈ laws (total gs) := by
  induction gs with
  | nil => simp [law,total,laws]
  | cons g gs ih =>
    have hg := hp g (by simp)
    have hgs : ∀ x ∈ gs, 0 < size x := fun x hx => hp x (by simp [hx])
    simp only [total] at hr ⊢
    have ht : total gs ≤ 8 := by omega
    have hm := ih hgs ht
    let r : Fin 9 := ⟨total gs, by omega⟩
    have hs : r.val + size (g.1,g.2) ≤ 8 := by
      change total gs + size (g.1,g.2) ≤ 8
      have he : (g.1,g.2) = g := by cases g; rfl
      rw [he]
      omega
    have h := table_closed r g.1 g.2 hg hs
    have hc := (List.all_eq_true.mp h) (law gs) hm
    have hh := of_decide_eq_true hc
    have he : (g.1,g.2) = g := by cases g; rfl
    change extend (g.1,g.2) (law gs) ∈ laws (total gs + size (g.1,g.2)) at hh
    rw [he, Nat.add_comm] at hh
    exact hh

def bounded (r : Nat) (q : Nat × Nat) : Bool :=
  (16*q.1 ≤ Z16 r * 2^r) && (16*(q.1+q.2) ≤ O16 r * 2^r)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem convolution_certificate : ∀ r : Fin 9,
    (laws r.val).all (bounded r.val) = true := by decide

theorem grouped_law_bounds (gs : List Group) (hp : ∀ g ∈ gs, 0 < size g)
    (hr : total gs ≤ 8) :
    16*(law gs).1 ≤ Z16 (total gs) * 2^(total gs) ∧
    16*((law gs).1+(law gs).2) ≤ O16 (total gs) * 2^(total gs) := by
  have hm := law_mem gs hp hr
  let r : Fin 9 := ⟨total gs, by omega⟩
  have h := (List.all_eq_true.mp (convolution_certificate r)) (law gs) hm
  simpa [bounded,r] using h

def W (h : Fin 9) : Int :=
  match h.val with
  | 0 => 3
  | 1 | 2 => 2
  | 3 => 1
  | 4 => 0
  | 5 => -1
  | _ => -2

def term (m : Fin 4) (h : Fin 9) (v s : Fin 4) : Nat :=
  if v == s then 0 else
  let r := degree h - internalDegree m v
  if adjacent m v s then Z16 r else O16 r

def Q16 (m : Fin 4) (a b c d : Fin 9) (s : Fin 4) : Nat :=
  term m a 0 s + term m b 1 s + term m c 2 s + term m d 3 s

def certificate (m : Fin 4) (a b c d : Fin 9) : Bool :=
  let valid := (internalDegree m 0 <= degree a) && (internalDegree m 1 <= degree b) &&
               (internalDegree m 2 <= degree c) && (internalDegree m 3 <= degree d)
  let nonImproving := (16 <= Q16 m a b c d 0) && (16 <= Q16 m a b c d 1) &&
                      (16 <= Q16 m a b c d 2) && (16 <= Q16 m a b c d 3)
  !(valid && nonImproving) || (0 <= W a + W b + W c + W d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_all : ∀ (m : Fin 4) (a b c d : Fin 9), certificate m a b c d = true := by
  decide

theorem local_degree_dual (m : Fin 4) (a b c d : Fin 9)
    (ha : internalDegree m 0 ≤ degree a)
    (hb : internalDegree m 1 ≤ degree b)
    (hc : internalDegree m 2 ≤ degree c)
    (hd : internalDegree m 3 ≤ degree d)
    (q0 : 16 ≤ Q16 m a b c d 0)
    (q1 : 16 ≤ Q16 m a b c d 1)
    (q2 : 16 ≤ Q16 m a b c d 2)
    (q3 : 16 ≤ Q16 m a b c d 3) :
    0 ≤ W a + W b + W c + W d := by
  have h := certificate_all m a b c d
  simpa [certificate, ha,hb,hc,hd,q0,q1,q2,q3] using h

theorem weight_sum : W 1 + W 2 + W 3 + W 4 + W 5 + W 6 + W 7 + W 8 = -2 := by decide

theorem weight_lower : ∀ h : Fin 9, -2 ≤ W h := by decide

theorem adjacent_drop : ∀ i : Fin 8,
    0 ≤ W (Fin.castLE (by decide : 8 ≤ 9) i) - W i.succ ∧
    W (Fin.castLE (by decide : 8 ≤ 9) i) - W i.succ ≤ 1 := by decide

-- Fixed total and capped original degree bins imply the signed weight bound.
theorem capped_histogram (M n3 n4 n5 n6 n7 tail : Nat)
    (h3 : n3 ≤ M) (h4 : n4 ≤ M) (h5 : n5 ≤ M)
    (h6 : n6 ≤ M) (h7 : n7 ≤ M)
    (hn : n3+n4+n5+n6+n7+tail = 8*M) :
    2*(n3 : Int)+2*n4+n5-n7-2*tail ≤ -2*(M : Int) := by omega

theorem near_factor_budget (M R E : Nat) (C : Int)
    (hc : C ≤ -2*(M : Int)+2*(R : Int)+(E : Int))
    (hb : 2*R+E < 2*M) : C < 0 := by omega

-- If 233 S <= 5 M, then (233/200) S <= M/40.
theorem transversal_charge (M S : Nat) (h : 233*S ≤ 5*M) :
    40*(233*S) ≤ 200*M := by omega

#print axioms table_closed
#print axioms law_mem
#print axioms convolution_certificate
#print axioms grouped_law_bounds
#print axioms certificate_all
#print axioms local_degree_dual
#print axioms weight_sum
#print axioms weight_lower
#print axioms adjacent_drop
#print axioms capped_histogram
#print axioms near_factor_budget
#print axioms transversal_charge
end FourCycle48
