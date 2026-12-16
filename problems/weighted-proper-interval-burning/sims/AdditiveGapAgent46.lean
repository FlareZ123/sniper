import Lean

namespace AdditiveGapAgent46

def bit : Bool → Nat
  | false => 0
  | true => 1

def miss (a b : Bool) : Nat := bit (!a && !b)
def overlap (a b : Bool) : Nat := bit (a && b)

theorem local_balance (a b : Bool) :
    bit a + bit b + miss a b = 1 + overlap a b := by
  cases a <;> cases b <;> decide

def active : List Bool → Nat
  | [] => 0
  | a::as => bit a + active as

-- All interior adjacencies after the indicated first edge.
def innerMiss (a : Bool) : List Bool → Nat
  | [] => 0
  | b::bs => miss a b + innerMiss b bs

def innerOverlap (a : Bool) : List Bool → Nat
  | [] => 0
  | b::bs => overlap a b + innerOverlap b bs

def lastMiss (a : Bool) : List Bool → Nat
  | [] => miss a false
  | b::bs => lastMiss b bs

theorem incidence_tail (a : Bool) (xs : List Bool) :
    bit a + 2*active xs + innerMiss a xs + lastMiss a xs =
      xs.length + 1 + innerOverlap a xs := by
  induction xs generalizing a with
  | nil => cases a <;> decide
  | cons b bs ih =>
    simp only [active, innerMiss, lastMiss, innerOverlap, List.length_cons]
    have h := local_balance a b
    have hb := ih b
    omega

-- The first/last heavy cliques are singletons; interior ones have size two.
def endpoints (a : Bool) (xs : List Bool) : Nat := miss false a + lastMiss a xs

theorem gadget_balance (a : Bool) (xs : List Bool) :
    endpoints a xs + 2*innerMiss a xs + 2*active (a::xs) =
      (a::xs).length + 1 + innerMiss a xs + innerOverlap a xs := by
  have h := incidence_tail a xs
  have h0 : miss false a + bit a = 1 := by cases a <;> decide
  simp only [endpoints,active,List.length_cons]
  omega

abbrev Pair := Bool × Bool

def flatten : List Pair → List Bool
  | [] => []
  | (a,b)::ps => a::b::flatten ps

theorem flatten_length (ps : List Pair) : (flatten ps).length = 2*ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [flatten, List.length_cons]
    omega

def missingPairs : List Pair → Nat
  | [] => 0
  | (a,b)::ps => miss a b + missingPairs ps

theorem missing_le_from (prev : Bool) (ps : List Pair) :
    missingPairs ps ≤ innerMiss prev (flatten ps) := by
  induction ps generalizing prev with
  | nil => simp [missingPairs,flatten,innerMiss]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    simp only [missingPairs, flatten, innerMiss]
    have h := ih b
    omega

structure Gadget where
  first : Pair
  rest : List Pair

def pairs (g : Gadget) : List Pair := g.first::g.rest

def A (g : Gadget) : Nat := active (flatten (pairs g))
def Q (g : Gadget) : Nat := innerMiss g.first.1 (g.first.2::flatten g.rest)
def O (g : Gadget) : Nat := innerOverlap g.first.1 (g.first.2::flatten g.rest)
def P (g : Gadget) : Nat := endpoints g.first.1 (g.first.2::flatten g.rest) + 2*Q g

theorem pair_gadget_balance (g : Gadget) :
    P g + 2*A g = 2*(pairs g).length + 1 + Q g + O g := by
  rcases g with ⟨⟨a,b⟩,ps⟩
  have h := gadget_balance a (b::flatten ps)
  have hl := flatten_length ((a,b)::ps)
  simp only [P,Q,O,A,pairs,flatten] at h hl ⊢
  omega

theorem missing_le_Q (g : Gadget) : missingPairs (pairs g) ≤ Q g := by
  rcases g with ⟨⟨a,b⟩,ps⟩
  simp only [missingPairs, pairs, Q, innerMiss]
  have h := missing_le_from b ps
  omega

-- With no missing or doubly covered interior markers, neighboring
-- edges have opposite truth values, so all occurrence pairs agree.
def alternatingFrom (prev : Bool) : List Bool → Prop
  | [] => True
  | b::bs => b = !prev ∧ alternatingFrom b bs

theorem no_defects_alternate (a : Bool) (xs : List Bool)
    (hm : innerMiss a xs = 0) (ho : innerOverlap a xs = 0) :
    alternatingFrom a xs := by
  induction xs generalizing a with
  | nil => trivial
  | cons b bs ih =>
    simp only [innerMiss, innerOverlap] at hm ho
    have h1 : miss a b = 0 := by omega
    have h2 : overlap a b = 0 := by omega
    have hab : b = !a := by
      cases a <;> cases b <;> simp_all [miss,overlap,bit]
    exact ⟨hab, ih b (by omega) (by omega)⟩

theorem alternating_pairs (a : Bool) (ps : List Pair)
    (h : alternatingFrom (!a) (flatten ps)) :
    ∀ p ∈ ps, p = (a,!a) := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    rcases p with ⟨b,c⟩
    simp only [flatten, alternatingFrom] at h
    have hb : b=a := by cases a <;> simp_all
    have hc : c= !a := by rw [← hb]; exact h.2.1
    have hh : alternatingFrom (!a) (flatten ps) := by rw [← hc]; exact h.2.2
    intro p hp
    simp only [List.mem_cons] at hp
    rcases hp with he | ht
    · rw [he,hb,hc]
    · exact ih hh p ht

theorem good_variable (g : Gadget) (hq : Q g=0) (ho : O g=0) :
    ∀ p ∈ pairs g, p = (g.first.1, !g.first.1) := by
  rcases g with ⟨⟨a,b⟩,ps⟩
  have h := no_defects_alternate a (b::flatten ps) hq ho
  change b = !a ∧ alternatingFrom b (flatten ps) at h
  intro p hp
  simp only [pairs, List.mem_cons] at hp
  rcases hp with he | ht
  · rw [he,h.1]
  · apply alternating_pairs a ps _ p ht
    rw [← h.1]
    exact h.2

def sumBy (f : Gadget → Nat) : List Gadget → Nat
  | [] => 0
  | g::gs => f g + sumBy f gs

def occurrences (g : Gadget) : Nat := (pairs g).length

theorem global_balance (gs : List Gadget) :
    sumBy P gs + 2*sumBy A gs =
      2*sumBy occurrences gs + gs.length + sumBy Q gs + sumBy O gs := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    simp only [sumBy, List.length_cons]
    have h := pair_gadget_balance g
    change P g + 2*A g = 2*occurrences g + 1 + Q g + O g at h
    omega

theorem gap_defect_budget (gs : List Gadget) (C : Nat)
    (hs : sumBy P gs ≤ gs.length+C)
    (ha : sumBy A gs ≤ sumBy occurrences gs+C) :
    sumBy Q gs + sumBy O gs ≤ 3*C := by
  have h := global_balance gs
  omega

def bad (g : Gadget) : Nat := if Q g+O g=0 then 0 else 1

theorem bad_le_defects (gs : List Gadget) :
    sumBy bad gs ≤ sumBy Q gs + sumBy O gs := by
  induction gs with
  | nil => simp [sumBy]
  | cons g gs ih =>
    simp only [sumBy,bad]
    split <;> omega

theorem all_missing_le (gs : List Gadget) :
    sumBy (fun g => missingPairs (pairs g)) gs ≤ sumBy Q gs := by
  induction gs with
  | nil => simp [sumBy]
  | cons g gs ih =>
    simp only [sumBy]
    have h := missing_le_Q g
    omega

-- At budget B+C, C extra high slots and ≤3C missing pairs cannot
-- repair an unsatisfied clause repeated R=4C+1 times.
theorem band_gap (C R U D H : Nat) (hD : D ≤ 3*C) (hR : R=4*C+1)
    (hneed : U ≤ H+D) (hslots : H+R ≤ U+C) : False := by omega

theorem one_clean_copy (C badCount copies : Nat)
    (hb : badCount ≤ 3*C) (hc : copies=3*C+1) : badCount < copies := by omega

theorem no_shorter_budget (gs : List Gadget) (hbudget : Nat)
    (hpos : 0 < hbudget)
    (hs : sumBy P gs+hbudget ≤ gs.length)
    (ha : sumBy A gs+hbudget ≤ sumBy occurrences gs) : False := by
  have h := global_balance gs
  omega

#print axioms local_balance
#print axioms incidence_tail
#print axioms gadget_balance
#print axioms flatten_length
#print axioms pair_gadget_balance
#print axioms missing_le_Q
#print axioms good_variable
#print axioms global_balance
#print axioms gap_defect_budget
#print axioms bad_le_defects
#print axioms all_missing_le
#print axioms band_gap
#print axioms one_clean_copy
#print axioms no_shorter_budget

end AdditiveGapAgent46
