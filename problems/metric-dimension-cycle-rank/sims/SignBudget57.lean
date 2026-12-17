import Std

namespace SignBudget57

/-- Source counting in a path after retaining only saturated directed edges. -/
inductive Orient where
  | plus | minus | cut
  deriving DecidableEq, Repr
open Orient

def source (l r : Orient) : Nat := if l≠plus ∧ r≠minus then 1 else 0
def peak (l r : Orient) : Nat := if l=plus ∧ r=minus then 1 else 0
def cutcost (r : Orient) : Nat := if r=cut then 1 else 0
def base (l : Orient) : Nat := if l=plus then 0 else 1

def sources (prev : Orient) : List Orient → Nat
  | [] => source prev cut
  | e::es => source prev e + sources e es

def peaks (prev : Orient) : List Orient → Nat
  | [] => 0
  | e::es => peak prev e + peaks e es

def cuts : List Orient → Nat
  | [] => 0
  | e::es => cutcost e + cuts es

theorem local_source_identity (l r : Orient) :
    source l r + base r = base l + cutcost r + peak l r := by
  cases l <;> cases r <;> decide

theorem source_count_general (es : List Orient) (prev : Orient) :
    sources prev es = base prev + cuts es + peaks prev es := by
  induction es generalizing prev with
  | nil => cases prev <;> decide
  | cons e es ih =>
    simp only [sources,peaks,cuts,ih e]
    have id := local_source_identity prev e
    omega

theorem source_count (es : List Orient) :
    sources cut es = 1 + cuts es + peaks cut es := by
  rw [source_count_general]
  rfl

/-- Sign changes within and between positive-length sign intervals. -/
def diff (a b : Bool) : Nat := if a=b then 0 else 1

def flip : Nat → Bool → Bool
  | 0,s => s
  | n+1,s => flip n (!s)

def switches (prev : Bool) : List Bool → Nat
  | [] => 0
  | b::bs => diff prev b + switches b bs

def last (prev : Bool) : List Bool → Bool
  | [] => prev
  | b::bs => last b bs

theorem flip_add (m n : Nat) (s : Bool) : flip (m+n) s = flip n (flip m s) := by
  induction m generalizing s with
  | zero => simp [flip]
  | succ m ih =>
    rw [Nat.succ_add]
    simp only [flip]
    exact ih (!s)

theorem step_sign (a b : Bool) : flip (diff a b) a=b := by
  cases a <;> cases b <;> decide

theorem switch_parity (bs : List Bool) (prev : Bool) :
    flip (switches prev bs) prev = last prev bs := by
  induction bs generalizing prev with
  | nil => rfl
  | cons b bs ih =>
    simp only [switches,last,flip_add,step_sign]
    exact ih b

theorem zero_switch_constant (bs : List Bool) (prev : Bool)
    (z : switches prev bs=0) : ∀ b, b∈bs → b=prev := by
  induction bs generalizing prev with
  | nil => simp
  | cons b bs ih =>
    have z' : diff prev b + switches b bs=0 := z
    have d0 : diff prev b=0 := by omega
    have s0 : switches b bs=0 := by omega
    have eq : b=prev := by
      cases prev <;> cases b <;> simp [diff] at d0 ⊢
    intro c hc
    simp only [List.mem_cons] at hc
    rcases hc with h|h
    · exact h.trans eq
    · exact (ih b s0 c h).trans eq

/-- A nonsaturated interval contains both signs. It has at least one
interior switch, and at least two when its endpoint signs agree. -/
theorem nonsat_lower (bs : List Bool) (prev : Bool)
    (mixed : ∃ b, b∈bs ∧ b≠prev) :
    1 + (if prev=last prev bs then 1 else 0) ≤ switches prev bs := by
  have nz : switches prev bs≠0 := by
    intro z
    obtain ⟨b,hb,ne⟩ := mixed
    exact ne (zero_switch_constant bs prev z b hb)
  by_cases same : prev=last prev bs
  · simp only [ite_eq_left same]
    have no1 : switches prev bs≠1 := by
      intro one
      have p := switch_parity bs prev
      rw [one,←same] at p
      cases prev <;> simp [flip] at p
    omega
  · simp [same]
    omega

structure NS where
  first : Bool
  last : Bool
  deriving Repr

def surplus (e : NS) : Nat := if e.first=e.last then 1 else 0

/-- Surplus above one charged switch per nonsaturated interval, including
all boundary switches inside a block and at its saturated flanks. -/
def excess (left : Bool) (es : List NS) (right : Bool) : Nat :=
  match es with
  | [] => diff left right
  | e::rest => diff left e.first + surplus e + excess e.last rest right

theorem diff_zero {a b : Bool} (h : diff a b=0) : a=b := by
  cases a <;> cases b <;> simp [diff] at h ⊢

theorem surplus_zero {e : NS} (h : surplus e=0) : e.last = !e.first := by
  rcases e with ⟨a,b⟩
  cases a <;> cases b <;> simp [surplus] at h ⊢

/-- Parity mismatch forces a spare switch in every flanked nonsaturated
block, not only those of length one or two. -/
theorem zero_excess_flip (es : List NS) (left right : Bool)
    (z : excess left es right=0) : right=flip es.length left := by
  induction es generalizing left with
  | nil => exact (diff_zero z).symm
  | cons e es ih =>
    have z' : diff left e.first + surplus e + excess e.last es right=0 := z
    have lf := diff_zero (show diff left e.first=0 by omega)
    have el := surplus_zero (show surplus e=0 by omega)
    have rest := ih e.last (show excess e.last es right=0 by omega)
    rw [el,←lf] at rest
    exact rest

def spare (left : Bool) (es : List NS) (right : Bool) : Nat :=
  if right=flip es.length left then 0 else 1

theorem parity_spare (left : Bool) (es : List NS) (right : Bool) :
    spare left es right ≤ excess left es right := by
  by_cases eq : right=flip es.length left
  · simp [spare,eq]
  · simp [spare,eq]
    have nz : excess left es right≠0 := fun z => eq (zero_excess_flip es left right z)
    omega

theorem same_flanks_single (s : Bool) (e : NS) : 1 ≤ excess s [e] s := by
  have h := parity_spare s [e] s
  cases s <;> simpa [spare,flip] using h

theorem opposite_flanks_double (s : Bool) (e f : NS) : 1 ≤ excess s [e,f] (!s) := by
  have h := parity_spare s [e,f] (!s)
  cases s <;> simpa [spare,flip] using h

structure FlankedBlock where
  left : Bool
  middle : List NS
  right : Bool

def spareSum : List FlankedBlock → Nat
  | [] => 0
  | b::bs => spare b.left b.middle b.right + spareSum bs

def excessSum : List FlankedBlock → Nat
  | [] => 0
  | b::bs => excess b.left b.middle b.right + excessSum bs

theorem total_spare (bs : List FlankedBlock) : spareSum bs ≤ excessSum bs := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    have h := parity_spare b.left b.middle b.right
    simp only [spareSum,excessSum]
    omega

end SignBudget57

#print axioms SignBudget57.source_count
#print axioms SignBudget57.nonsat_lower
#print axioms SignBudget57.parity_spare
#print axioms SignBudget57.total_spare
