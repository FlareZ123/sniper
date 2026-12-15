import Checker96

namespace Cover96
open Quotient96 Mask96 Checker96

def zeroBlock (k : Nat) (b : List Nat) : Bool := decide (b.length=k) && b.all (fun n => decide (n=0))

theorem zeroBlock_sound {ns b : List Nat} (h : zeroBlock ns.length b=true) : CountsLE b ns := by
  have hlen : b.length=ns.length := of_decide_eq_true (Bool.and_eq_true_iff.mp h).1
  have hz : ∀ n ∈ b, n=0 := fun n hn => of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp h).2 n hn)
  clear h
  induction ns generalizing b with
  | nil =>
    have he : b=[] := List.length_eq_zero_iff.mp (by simpa using hlen)
    subst b; exact .nil
  | cons n ns ih =>
    cases b with
    | nil => simp at hlen
    | cons a bs =>
      have ha := hz a (by simp)
      exact .cons (by omega) (ih (by simpa using hlen) (fun x hx => hz x (by simp [hx])))

def restrict (n : Nat) (blocks : List (List Nat)) : List (List Nat) :=
  blocks.filterMap fun b => match b with
    | [] => none
    | a::bs => if a≤n then some bs else none

theorem restrict_sound {n : Nat} {blocks : List (List Nat)} {b : List Nat} (h : b ∈ restrict n blocks) :
    ∃ a, a≤n ∧ a::b ∈ blocks := by
  obtain ⟨x,hx,he⟩ := List.mem_filterMap.mp h
  cases x with
  | nil => simp at he
  | cons a xs =>
    by_cases hle : a≤n
    · simp [hle] at he
      subst xs; exact ⟨a,hle,hx⟩
    · simp [hle] at he

-- The zero-tail test also handles one-fiber upper bounds early; it is not
-- necessary to trust any external cap or suffix-sum calculation.
def coverGo (S : V) : List Fiber → Nat → V → List (List Nat) → Bool
  | gs, rem, acc, bs =>
    if bs.any (zeroBlock gs.length) then true else
      match gs with
      | [] => decide (rem≠0 ∨ acc≠S)
      | g::rest => (List.range (rem+1)).all fun n =>
        coverGo S rest (rem-n) (add acc (scale n g.representative)) (restrict n bs)

theorem coverGo_sound (S : V) (gs : List Fiber) (ns : List Nat) (rem : Nat) (acc : V) (bs : List (List Nat))
    (hlen : ns.length=gs.length) (hrem : ns.sum=rem)
    (ht : add acc (profileTotal gs ns)=S) (hc : coverGo S gs rem acc bs=true) :
    ∃ b ∈ bs, CountsLE b ns := by
  induction gs generalizing ns rem acc bs with
  | nil =>
    have he : ns=[] := List.length_eq_zero_iff.mp (by simpa using hlen)
    subst ns
    by_cases hz : bs.any (zeroBlock 0)=true
    · obtain ⟨b,hb,hz'⟩ := List.any_eq_true.mp hz
      exact ⟨b,hb,zeroBlock_sound (ns:=[]) hz'⟩
    · simp [coverGo,hz] at hc
      simp [profileTotal,add_zero] at ht
      have hr : rem=0 := by simpa using hrem.symm
      exact False.elim (hc.elim (fun h => h hr) (fun h => h ht))
  | cons g gs ih =>
    cases ns with
    | nil => simp at hlen
    | cons n ns =>
      by_cases hz : bs.any (zeroBlock (g::gs).length)=true
      · obtain ⟨b,hb,hz'⟩ := List.any_eq_true.mp hz
        exact ⟨b,hb,zeroBlock_sound (hlen.symm ▸ hz')⟩
      · have hn : n<rem+1 := by simp at hrem; omega
        have hs : coverGo S gs (rem-n) (add acc (scale n g.representative)) (restrict n bs)=true := by
          rw [coverGo,if_neg hz] at hc
          exact List.all_eq_true.mp hc n (List.mem_range.mpr hn)
        have ht' : add (add acc (scale n g.representative)) (profileTotal gs ns)=S := by
          simpa [profileTotal,add_assoc] using ht
        have hrem' : ns.sum=rem-n := by simp at hrem; omega
        obtain ⟨b,hb,hle⟩ := ih ns _ _ _ (by simpa using hlen) hrem' ht' hs
        obtain ⟨a,ha,hab⟩ := restrict_sound hb
        exact ⟨a::b,hab,.cons ha hle⟩

def coverCheck (S : V) (gs : List Fiber) (bs : List (List Nat)) : Bool := coverGo S gs 13 zero bs

theorem cover_sound (S : V) (gs : List Fiber) (bs : List (List Nat)) (hc : coverCheck S gs bs=true)
    (ns : List Nat) (hlen : ns.length=gs.length) (hrem : ns.sum=13) (ht : profileTotal gs ns=S) :
    ∃ b ∈ bs, CountsLE b ns := coverGo_sound S gs ns 13 zero bs hlen hrem (by simpa [zero_add] using ht) hc

-- A finite certificate can be accepted without assuming that either generator
-- or local table minimizer was correct.
def validTables (B : Mask) : List Fiber → List Table → Bool
  | [],[] => true
  | g::gs,T::Ts => checkTable B g.members T && validTables B gs Ts
  | _,_ => false

theorem validTables_sound {B : Mask} {gs : List Fiber} {Ts : List Table} (h : validTables B gs Ts=true) : TablesValid B gs Ts := by
  induction gs generalizing Ts with
  | nil => cases Ts <;> simp [validTables,TablesValid] at *
  | cons g gs ih =>
    cases Ts with
    | nil => simp [validTables] at h
    | cons T Ts =>
      exact ⟨(Bool.and_eq_true_iff.mp h).1,ih (Bool.and_eq_true_iff.mp h).2⟩

def check (B : Mask) (target : V) (gs : List Fiber) (Ts : List Table) (bs : List (List Nat)) : Bool :=
  validTables B gs Ts && bs.all (checkBlock B Ts) && coverCheck target gs bs

theorem check_sound (D : List V) (Fbad : V → Prop) (S : V) (gs : List Fiber)
    (q : V → V) (qzero : q zero=zero) (qadd : ∀ a b, q (add a b)=add (q a) (q b))
    (hd : ∀ x ∈ D, x ∈ gs.flatMap Fiber.members)
    (hp : ∀ g ∈ gs, ∀ x ∈ g.members, q x=g.representative)
    (B : Mask) (hB : ∀ v, memMask v B → ProperBad Fbad S v)
    (Ts : List Table) (bs : List (List Nat)) (hc : check B (q S) gs Ts bs=true)
    (l : List V) (hl : l.length=13) (hD : ∀ x ∈ l, x ∈ D)
    (ht : total l=S) (hg : FullGood Fbad l) : False := by
  have hc' := Bool.and_eq_true_iff.mp hc
  have htable := validTables_sound (Bool.and_eq_true_iff.mp hc'.1).1
  have hblocks := (Bool.and_eq_true_iff.mp hc'.1).2
  refine exclude D Fbad S gs q qzero qadd hd hp bs ?_ (cover_sound (q S) gs bs hc'.2) l hl hD ht hg
  intro b hb
  exact block_sound hB htable (List.all_eq_true.mp hblocks b hb)

#print axioms coverGo_sound
#print axioms cover_sound
#print axioms check_sound
end Cover96
