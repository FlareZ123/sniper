
import Std
open Nat
namespace CoreTransfer60

/-- Literal directed walk with a specified number of edges. -/
inductive Walk (E : Nat → Nat → Prop) : Nat → Nat → Nat → Prop where
  | nil (i : Nat) : Walk E i i 0
  | cons {i j h n : Nat} : E i j → Walk E j h n → Walk E i h (n+1)

theorem walk_append {E : Nat → Nat → Prop} {a b c m n : Nat}
    (p : Walk E a b m) (q : Walk E b c n) : Walk E a c (m+n) := by
  induction p with
  | nil i => simpa using q
  | @cons i j h l hij p ih =>
    have h : Walk E i c ((l+n)+1) := Walk.cons hij (ih q)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h

/-- Move forward without crossing the wrap-around edge. -/
theorem forward_walk {E : Nat → Nat → Prop} {k a n : Nat}
    (succ : ∀ i, i+1 < k → E i (i+1))
    (bound : a+n < k) : Walk E a (a+n) n := by
  induction n generalizing a with
  | zero => simpa using Walk.nil (E:=E) a
  | succ n ih =>
    have h : a+1 < k := by omega
    have hh : a+1+n < k := by omega
    have w := Walk.cons (succ a h) (ih (a:=a+1) hh)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using w

/-- A directed Hamiltonian cycle, if no shorter closed walk exists,
    admits no chord. This statement includes loops. -/
theorem chordless_transfer {E : Nat → Nat → Prop} {k : Nat}
    (hk : 2 ≤ k)
    (succ : ∀ i, i+1 < k → E i (i+1))
    (wrap : E (k-1) 0)
    (noShort : ∀ i n, i<k → 0<n → n<k → ¬ Walk E i i n)
    {i j : Nat} (hi : i<k) (hj : j<k) (e : E i j) :
    (i+1<k ∧ j=i+1) ∨ (i+1=k ∧ j=0) := by
  by_cases hji : j ≤ i
  · by_cases hwrap : i+1=k ∧ j=0
    · exact Or.inr hwrap
    · have hlen : i-j+1<k := by omega
      have hh : j+(i-j)<k := by omega
      have p := forward_walk (E:=E) (k:=k) (a:=j) (n:=i-j) succ hh
      have peq : j+(i-j)=i := by omega
      rw [peq] at p
      exact False.elim (noShort i (i-j+1) hi (by omega) hlen (Walk.cons e p))
  · by_cases hnext : j=i+1
    · exact Or.inl ⟨by omega,hnext⟩
    · have hlen : (k-1-j)+1+i+1 < k := by omega
      have hh : j+(k-1-j)<k := by omega
      have p := forward_walk (E:=E) (k:=k) (a:=j) (n:=k-1-j) succ hh
      have peq : j+(k-1-j)=k-1 := by omega
      rw [peq] at p
      have w : Walk E (k-1) 0 1 := Walk.cons wrap (Walk.nil 0)
      have v : Walk E 0 i i := by
        simpa using forward_walk (E:=E) (k:=k) (a:=0) (n:=i) succ (by omega)
      have p2 := walk_append (walk_append p w) v
      exact False.elim (noShort i ((k-1-j)+1+i+1) hi (by omega) hlen (Walk.cons e p2))

/-- The transfer edge is witnessed by an actual label, not a token. -/
def Transfer {L : Type} (X Y : Nat → L → Prop) (i j : Nat) : Prop :=
  ∃ x, X i x ∧ Y j x

/-- Shortest cycle labels cannot repeat: a repeated edge witness creates
    a shortcut from the first source to the second receiver. -/
theorem shared_label_chord {L : Type} {X Y : Nat → L → Prop}
    {i j p q : Nat} {x : L} (h1 : X i x ∧ Y j x)
    (h2 : X p x ∧ Y q x) :
    Transfer X Y i q ∧ Transfer X Y p j :=
  ⟨⟨x,h1.1,h2.2⟩,⟨x,h2.1,h1.2⟩⟩

/-- Every old core label has a target occurrence, and transfer has
    only the Hamiltonian successor as a possible receiver. Thus all
    old core labels are in both anchors. The strict intersection
    condition is encoded literally by a bound on any distinct list
    of common members. -/
theorem anchor_successor {L H : Type} {X Y : Nat → L → Prop}
    {A : Nat → H} {mem : H → L → Prop} {r i j : Nat}
    (hr : 3≤r)
    (old : List L) (nd : old.Nodup) (sz : old.length = r-1)
    (oldmem : ∀ x, x ∈ old → X i x)
    (compat : ∀ x, X i x → ∃ p, Y p x)
    (unique : ∀ p x, X i x → Y p x → p=j)
    (xin : ∀ x, X i x → mem (A i) x)
    (yin : ∀ x, Y j x → mem (A j) x)
    (strict : A i ≠ A j → ∀ l : List L, l.Nodup →
        (∀ x, x∈l → mem (A i) x ∧ mem (A j) x) → l.length≤r-3) :
    A i = A j := by
  classical
  by_cases h : A i = A j
  · exact h
  · exfalso
    have hb : ∀ x, x∈old → mem (A i) x ∧ mem (A j) x := by
      intro x hx
      have a := oldmem x hx
      obtain ⟨p,b⟩ := compat x a
      have eq := unique p x a b
      subst p
      exact ⟨xin x a,yin x b⟩
    have hc := strict h old nd hb
    omega

/-- Accounting for a proper core cycle and a row untouched by it. -/
theorem proper_cycle_credit {r remaining total : Nat}
    (hr : 3≤r) (left : r-1 ≤ remaining) (totalEq : total=remaining+1) :
    r≤total := by omega

/-- Positive agreement credit, including the case of core agreements
    and outsider agreements not occurring in the same row. -/
theorem agreement_credit {k r t c g : Nat}
    (_hk : 2≤k) (ht : 1≤t) (_hr : 3≤r)
    (hc : c+c≤t) (hg : r-1-c≤g) :
    r≤t+g := by omega

/-- Converting a sufficient number of cheap cycle savings into the
    literal universal exchange bound. -/
theorem exchange_budget {k r w t s d : Nat}
    (hw : w+t=k*r) (hs : r≤t+s) (hd : d+s≤w) :
    d≤k*r-r := by omega

#print axioms walk_append
#print axioms forward_walk
#print axioms chordless_transfer
#print axioms shared_label_chord
#print axioms anchor_successor
#print axioms proper_cycle_credit
#print axioms agreement_credit
#print axioms exchange_budget
end CoreTransfer60
