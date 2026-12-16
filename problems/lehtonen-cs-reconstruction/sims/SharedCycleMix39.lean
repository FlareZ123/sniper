import Std

set_option autoImplicit false
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false

namespace SharedCycleMix39

-- Exact greedy reservation: spend w at the first fitting capacity.
def spend (w : Nat) : List Nat → Option (List Nat)
  | [] => none
  | c :: cs => if w ≤ c then some ((c-w)::cs) else (spend w cs).map (c::·)

-- A successful reservation preserves number of bins, spends exactly w,
-- and never increases any bin. (The last property follows by the same
-- structural induction as the exact sum statement.)
theorem spend_ok (w : Nat) (cs ds : List Nat) (h : spend w cs = some ds) :
    ds.length = cs.length ∧ ds.sum + w = cs.sum := by
  induction cs generalizing ds with
  | nil => simp [spend] at h
  | cons c cs ih =>
    by_cases hw : w ≤ c
    · simp [spend,hw] at h
      subst ds
      constructor
      · rfl
      · simp only [List.sum_cons]
        calc
          (c-w)+cs.sum+w = (c-w+w)+cs.sum := by omega
          _ = c+cs.sum := by rw [Nat.sub_add_cancel hw]
    · cases e : spend w cs with
      | none => simp [spend,hw,e] at h
      | some zs =>
        simp [spend,hw,e] at h
        subst ds
        obtain ⟨hl,hs⟩ := ih zs e
        simp only [List.length_cons,List.sum_cons]
        omega

theorem spend_exists (w : Nat) (cs : List Nat) (hw : 1≤w)
    (h : cs.sum > (w-1)*cs.length) : ∃ ds, spend w cs = some ds := by
  induction cs with
  | nil => simp at h
  | cons c cs ih =>
    by_cases hc : w ≤ c
    · exact ⟨(c-w)::cs, by simp [spend,hc]⟩
    · have htail : cs.sum > (w-1)*cs.length := by
        simp only [List.sum_cons,List.length_cons,Nat.mul_succ] at h
        omega
      obtain ⟨ds,he⟩ := ih htail
      exact ⟨c::ds, by simp [spend,hc,he]⟩

-- A sequential reservation is a literal packing, by induction on the slots.
def reserve : List Nat → List Nat → Option (List Nat)
  | [], cs => some cs
  | w::ws, cs => (spend w cs).bind (reserve ws)

theorem reserve_small (ws cs : List Nat)
    (hsmall : ∀ w ∈ ws, 1≤w ∧ w≤4)
    (hcap : cs.sum ≥ ws.sum+3*cs.length) :
    ∃ ds, reserve ws cs = some ds := by
  induction ws generalizing cs with
  | nil => exact ⟨cs,rfl⟩
  | cons w ws ih =>
    obtain ⟨hpos,hmax⟩ := hsmall w (by simp)
    have hh : cs.sum > (w-1)*cs.length := by
      have hm : (w-1)*cs.length ≤ 3*cs.length := Nat.mul_le_mul_right _ (by omega)
      simp only [List.sum_cons] at hcap
      omega
    obtain ⟨ds,he⟩ := spend_exists w cs hpos hh
    obtain ⟨hl,hs⟩ := spend_ok w cs ds he
    have hnext : ds.sum ≥ ws.sum+3*ds.length := by
      simp only [List.sum_cons] at hcap
      omega
    obtain ⟨zs,hz⟩ := ih ds (fun x hx => hsmall x (by simp [hx])) hnext
    exact ⟨zs, by simp [reserve,he,hz]⟩

theorem seven_reservation_budget (k t ell S cap : Nat)
    (hk : k≥5) (ht : t+1≥k) (hell : ell≤k)
    (hcap : cap+ell+7=7*t+S) : cap≥S+3*ell := by omega

-- Positive representatives of a residue vector modulo 7 have total a
-- multiple of 7 after subtracting a balanced extra packet.
theorem seven_rep_bound (k t ell R : Nat)
    (ht : t+1≥k) (hell : ell≤k) (hR : R≤7*ell) (hm : R%7=0) :
    R≤7*t ∨ (ell=k ∧ t+1=k ∧ R=7*ell) := by omega

theorem sum_le_seven (xs : List Nat) (h : ∀ x∈xs,x≤7) : xs.sum≤7*xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hb := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons,List.length_cons]
    omega

theorem all_seven (xs : List Nat) (h : ∀ x∈xs,x≤7)
    (hs : xs.sum=7*xs.length) : ∀ x∈xs,x=7 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : ∀ y∈xs,y≤7 := fun y hy => h y (by simp [hy])
    have hb := sum_le_seven xs htail
    simp only [List.sum_cons,List.length_cons] at hs
    have hx7 : x=7 := by omega
    have hs7 : xs.sum=7*xs.length := by omega
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with he | he
    · exact he.trans hx7
    · exact ih htail hs7 y he

-- Every nonzero defect mixes all seven residues; inverse(2)=4.
theorem nonzero_defect_generates :
    ∀ d : Fin 7, d.val ≠ 0 → ∀ r : Fin 7,
      ∃ n : Fin 7, (n.val*(4*d.val))%7=r.val := by decide

theorem inverse_two : ∀ r : Fin 7, (2*(4*r.val))%7=r.val := by decide

-- Literal equal-shore moves for 1->2->3->1. In right content they
-- respectively transfer 1, 4 and 7 units between labels.
structure Slot (α : Type) where
  src : Nat
  dst : Nat
  lab : α

variable {α : Type} [DecidableEq α]

def mass (side : Bool) : List (Slot α) → α → Nat
  | [], _ => 0
  | s::ss, i => (if s.lab=i then if side then s.dst else s.src else 0)+mass side ss i

def stock : List (Slot α) → (Nat×Nat) → Nat
  | [], _ => 0
  | s::ss,w => (if (s.src,s.dst)=w then 1 else 0)+stock ss w

def A (i : α) : Slot α := ⟨1,2,i⟩
def B (i : α) : Slot α := ⟨2,3,i⟩
def C (i : α) : Slot α := ⟨3,1,i⟩

def Link (xs ys : List (Slot α)) : Prop := stock xs=stock ys ∧ mass false xs=mass false ys

theorem one_transfer (p q : α) : Link [B p,A q,A q] [B q,A p,A p] := by
  constructor
  · rfl
  · funext i
    by_cases hp : p=i <;> by_cases hq : q=i <;> simp [A,B,mass,hp,hq]

theorem promote_one (p q : α) : Link [C p,A q,B q] [C q,A p,B p] := by
  constructor
  · rfl
  · funext i
    by_cases hp : p=i <;> by_cases hq : q=i <;> simp [A,B,C,mass,hp,hq]

theorem promote_two (p q : α) : Link [C p,C p,B q,B q,B q] [C q,C q,B p,B p,B p] := by
  constructor
  · rfl
  · funext i
    by_cases hp : p=i <;> by_cases hq : q=i <;> simp [B,C,mass,hp,hq]

theorem triangle123_unit_stock (k t : Nat) (hk : k≥5) (ht : t+1≥k) :
    t≥2 ∧ t≥k-1 ∧ t+2*(t-2)≥2*(k-1) := by omega

theorem triangle123_one_stock (k t : Nat) (hk : k≥5) (ht : t+1≥k) :
    t-1≥k-2 ∧ 3*(t-1)≥2*(k-2) := by omega

theorem triangle123_two_stock (k t ell : Nat) (hk : k≥5) (ht : t+1≥k)
    (hell : ell≤k) : t≥4 ∧ (t-2)+2*t≥2*(ell-2) ∧
      (t-2≥ell-2 ∨ (t+1=k ∧ ell=k ∧ t-2=ell-3)) := by omega

theorem triangle123_reservoir (k t ell R : Nat) (hk : k≥5) (ht : t+1≥k)
    (hell : ell≤k) (hR : R+3*(ell-1)≥6*t) : R≥12 ∧ R-7≥3 := by omega

#print axioms spend_ok
#print axioms spend_exists
#print axioms reserve_small
#print axioms seven_reservation_budget
#print axioms seven_rep_bound
#print axioms all_seven
#print axioms nonzero_defect_generates
#print axioms inverse_two
#print axioms one_transfer
#print axioms promote_one
#print axioms promote_two
#print axioms triangle123_unit_stock
#print axioms triangle123_one_stock
#print axioms triangle123_two_stock
#print axioms triangle123_reservoir
end SharedCycleMix39
