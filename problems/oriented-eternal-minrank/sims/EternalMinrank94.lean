import Std

namespace EternalMinrank94

-- Vectors are Boolean-valued functions; this covers any finite binary matrix
-- by extending its columns by zero. No finite-width assumption is needed.
abbrev Vec := Nat → Bool
def add (u v : Vec) : Vec := fun i => u i ^^ v i
def zero : Vec := fun _ => false

theorem add_assoc (u v w : Vec) : add (add u v) w = add u (add v w) := by
  funext i; exact Bool.xor_assoc _ _ _
theorem add_comm (u v : Vec) : add u v = add v u := by
  funext i; exact Bool.xor_comm _ _
theorem add_zero (u : Vec) : add u zero = u := by
  funext i; exact Bool.xor_false _
theorem zero_add (u : Vec) : add zero u = u := by
  funext i; exact Bool.false_xor _
theorem add_self (u : Vec) : add u u = zero := by
  funext i; exact Bool.xor_self _
theorem cancel_right (u v : Vec) : add (add u v) v = u := by
  rw [add_assoc,add_self,add_zero]
theorem add_swap (u v w : Vec) : add u (add v w) = add v (add u w) := by
  rw [←add_assoc,add_comm u v,add_assoc]

def sum (col : Nat → Vec) : List Nat → Vec
  | [] => zero
  | x::xs => add (col x) (sum col xs)

theorem sum_erase (col : Nat → Vec) (I : List Nat) (v : Nat) (hv : v∈I) :
    sum col I = add (col v) (sum col (I.erase v)) := by
  induction I with
  | nil => simp at hv
  | cons x xs ih =>
    by_cases h : x=v
    · subst x; simp [sum]
    · have hmem : v∈xs := by
        rcases List.mem_cons.mp hv with h'|h'
        · exact False.elim (h h'.symm)
        · exact h'
      simp only [List.erase_cons,beq_iff_eq,h,ite_false,sum]
      rw [ih hmem,add_swap]

def toggle (v : Nat) (I : List Nat) : List Nat := if v∈I then I.erase v else v::I

theorem toggle_sum (col : Nat → Vec) (I : List Nat) (v : Nat) :
    sum col (toggle v I) = add (col v) (sum col I) := by
  unfold toggle
  split
  · rename_i h
    rw [sum_erase col I v h,←add_assoc,add_self,zero_add]
  · rfl

theorem toggle_nodup (I : List Nat) (v : Nat) (h : I.Nodup) : (toggle v I).Nodup := by
  unfold toggle
  split
  · exact h.erase v
  · rename_i hn
    exact List.nodup_cons.mpr ⟨hn,h⟩

theorem toggle_sub (I C : List Nat) (v : Nat) (h : I⊆C) (hv : v∈C) : toggle v I⊆C := by
  intro x hx
  unfold toggle at hx
  split at hx
  · exact h (List.mem_of_mem_erase hx)
  · rcases List.mem_cons.mp hx with rfl|hx
    · exact hv
    · exact h hx

def Span (col : Nat → Vec) (C : List Nat) (u : Vec) : Prop :=
  ∃ I, I.Nodup ∧ I⊆C ∧ sum col I=u

theorem span_zero (col : Nat → Vec) (C : List Nat) : Span col C zero := by
  exact ⟨[],by simp,by simp,rfl⟩
theorem span_gen {col : Nat → Vec} {C : List Nat} {v : Nat} (hv : v∈C) : Span col C (col v) := by
  refine ⟨[v],by simp,?_,?_⟩
  · intro x hx; simp at hx; simpa [hx] using hv
  · simp [sum,add_zero]

theorem span_add_generator {col : Nat → Vec} {C : List Nat} {u : Vec} {v : Nat}
    (hu : Span col C u) (hv : v∈C) : Span col C (add (col v) u) := by
  obtain ⟨I,hn,hs,he⟩ := hu
  exact ⟨toggle v I,toggle_nodup I v hn,toggle_sub I C v hs hv,by rw [toggle_sum,he]⟩

theorem span_add_sum {col : Nat → Vec} {C I : List Nat} {u : Vec}
    (hI : I⊆C) (hu : Span col C u) : Span col C (add (sum col I) u) := by
  induction I with
  | nil => simpa [sum,zero_add] using hu
  | cons v I ih =>
    have ht : I⊆C := fun x hx => hI (List.mem_cons.mpr (Or.inr hx))
    have hv : v∈C := hI (by simp)
    simpa [sum,add_assoc] using span_add_generator (ih ht) hv

theorem span_add {col : Nat → Vec} {C : List Nat} {u v : Vec}
    (hu : Span col C u) (hv : Span col C v) : Span col C (add u v) := by
  obtain ⟨I,_,hs,he⟩ := hu
  simpa [he] using span_add_sum hs hv

theorem span_sum {col : Nat → Vec} {C I : List Nat}
    (h : ∀ v∈I, Span col C (col v)) : Span col C (sum col I) := by
  induction I with
  | nil => exact span_zero _ _
  | cons v I ih =>
    exact span_add (h v (by simp)) (ih (fun x hx => h x (List.mem_cons.mpr (Or.inr hx))))

theorem span_trans {col : Nat → Vec} {C D : List Nat} {u : Vec}
    (hu : Span col C u) (h : ∀ v∈C, Span col D (col v)) : Span col D u := by
  obtain ⟨I,_,hs,he⟩ := hu
  rw [←he]
  exact span_sum (fun v hv => h v (hs hv))

-- If the sum of column entries in row a is 1, some selected column has a 1
-- in that row. This is the actual directed fitting-matrix condition.
theorem nonzero_sum {col : Nat → Vec} {I : List Nat} {a : Nat}
    (h : sum col I a=true) : ∃ v, v∈I ∧ col v a=true := by
  induction I with
  | nil => simp [sum,zero] at h
  | cons v I ih =>
    cases hv : col v a with
    | true => exact ⟨v,by simp,hv⟩
    | false =>
      have ht : sum col I a=true := by simpa [sum,add,hv] using h
      obtain ⟨w,hw,he⟩ := ih ht
      exact ⟨w,by simp [hw],he⟩

-- From a spanning set C and a unique-support binary representation of the
-- attacked column, a selected column v may be exchanged for a. All old
-- columns remain spanned, not merely the attacked one.
theorem exchange_span {col : Nat → Vec} {C I : List Nat} {a v : Nat}
    (hn : I.Nodup) (hs : I⊆C) (he : sum col I=col a) (hv : v∈I) :
    ∀ x∈C, Span col (a::C.erase v) (col x) := by
  have hsub : I.erase v⊆a::C.erase v := by
    intro x hx
    have hne : x≠v := fun h => (hn.mem_erase_iff.mp hx).1 h
    exact List.mem_cons.mpr (Or.inr ((List.mem_erase_of_ne hne).mpr (hs (List.mem_of_mem_erase hx))))
  have hrest : Span col (a::C.erase v) (sum col (I.erase v)) :=
    span_sum (fun x hx => span_gen (hsub hx))
  have hnew : Span col (a::C.erase v) (col a) := span_gen (by simp)
  have hvspan := span_add hnew hrest
  have heq : add (col a) (sum col (I.erase v)) = col v := by
    rw [←he,sum_erase col I v hv,cancel_right]
  intro x hx
  by_cases hxv : x=v
  · simpa [hxv,heq] using hvspan
  · exact span_gen (List.mem_cons.mpr (Or.inr ((List.mem_erase_of_ne hxv).mpr hx)))

-- One-move eternal domination closed family, identical semantics to the
-- tournament proof. In a finite digraph, a nonempty closed family is exactly
-- an indefinite strategy, since a legal reply is possible to every attack.
def Closed (arc : Nat → Nat → Prop) (active : Nat → Prop) (g : Nat)
    (win : List Nat → Prop) : Prop :=
  ∀ C, win C → C.length=g ∧ C.Nodup ∧ (∀ v∈C,active v) ∧
    (∀ a,active a → a∉C → ∃ v,v∈C ∧ arc v a ∧ win (a::C.erase v))

def SpanningPlacement (col : Nat → Vec) (active : Nat → Prop) (g : Nat) (C : List Nat) : Prop :=
  C.length=g ∧ C.Nodup ∧ (∀ v∈C,active v) ∧ ∀ a,active a → Span col C (col a)

-- The binary fitting condition is M[a,a]=1 and M[a,v]=1 only when v→a
-- for distinct active vertices. Columns are indexed by their guard vertices.
theorem binary_minrank_upper (col : Nat → Vec) (arc : Nat → Nat → Prop)
    (active : Nat → Prop) (g : Nat)
    (diag : ∀ a,active a → col a a=true)
    (fits : ∀ a v,active a → active v → a≠v → col v a=true → arc v a) :
    Closed arc active g (SpanningPlacement col active g) := by
  intro C hC
  obtain ⟨hl,hn,hact,hspan⟩ := hC
  refine ⟨hl,hn,hact,?_⟩
  intro a ha han
  obtain ⟨I,hI,hs,he⟩ := hspan a ha
  have hsum : sum col I a=true := by rw [he,diag a ha]
  obtain ⟨v,hv,hval⟩ := nonzero_sum hsum
  have hvc := hs hv
  have hne : a≠v := fun h => han (h ▸ hvc)
  refine ⟨v,hvc,fits a v ha (hact v hvc) hne hval,?_,?_,?_,?_⟩
  · have hlen := List.length_erase_of_mem hvc
    have hp : C.length>0 := by cases C with
      | nil => simp at hvc
      | cons x xs => simp
    simp only [List.length_cons]; omega
  · exact List.nodup_cons.mpr ⟨fun h => han (List.mem_of_mem_erase h),hn.erase v⟩
  · intro x hx
    rcases List.mem_cons.mp hx with rfl|hx
    · exact ha
    · exact hact x (List.mem_of_mem_erase hx)
  · intro x hx
    exact span_trans (hspan x hx) (exchange_span hI hs he hv)

-- A finite binary matrix of column rank g has a spanning placement of g
-- distinct active columns by the standard linear algebra definition of rank.
-- This theorem expresses the full implication once those columns are supplied.
theorem binary_strategy_exists (col : Nat → Vec) (arc : Nat → Nat → Prop)
    (active : Nat → Prop) (g : Nat)
    (diag : ∀ a,active a → col a a=true)
    (fits : ∀ a v,active a → active v → a≠v → col v a=true → arc v a)
    (basis : ∃ C, SpanningPlacement col active g C) :
    ∃ win, Closed arc active g win ∧ ∃ C,win C :=
  ⟨SpanningPlacement col active g,binary_minrank_upper col arc active g diag fits,basis⟩

#print axioms sum_erase
#print axioms toggle_sum
#print axioms span_add
#print axioms span_trans
#print axioms nonzero_sum
#print axioms exchange_span
#print axioms binary_minrank_upper
#print axioms binary_strategy_exists

end EternalMinrank94
