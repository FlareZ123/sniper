import Std

/-! Literal pivot-set path certificates for one interior pivot. A SafeStep is a
replacement of one actual label by an absent distinct label, with two different
colours among the fixed labels. List permutations represent the same literal set.
The donor rows and walk extraction are analytic in the manuscript. -/
namespace OneInteriorPivot28

def Mixed (col : Nat → Nat) (L : List Nat) : Prop :=
  ∃ x ∈ L, ∃ y ∈ L, col x ≠ col y

def Feasible (col : Nat → Nat) (L : List Nat) : Prop := L.Nodup ∧ Mixed col L

theorem mixed_pair (col : Nat → Nat) (a b : Nat) (F : List Nat)
    (h : col a ≠ col b) : Mixed col (a::b::F) := by
  exact ⟨a, by simp, b, by simp, h⟩

theorem mixed_cons (col : Nat → Nat) (a : Nat) (F : List Nat)
    (h : Mixed col F) : Mixed col (a::F) := by
  obtain ⟨x,hx,y,hy,hxy⟩ := h
  exact ⟨x, List.mem_cons.mpr (Or.inr hx), y, List.mem_cons.mpr (Or.inr hy), hxy⟩

theorem feasible_perm (col : Nat → Nat) {S T : List Nat} (h : S.Perm T)
    (hf : Feasible col T) : Feasible col S := by
  obtain ⟨hn,x,hx,y,hy,hxy⟩ := hf
  exact ⟨h.nodup_iff.mpr hn, x, h.mem_iff.mpr hx, y, h.mem_iff.mpr hy, hxy⟩

def SafeStep (col : Nat → Nat) (S T : List Nat) : Prop :=
  ∃ (F : List Nat) (a b : Nat), S.Perm (a::F) ∧ T.Perm (b::F) ∧
    F.Nodup ∧ Mixed col F ∧ a ∉ F ∧ b ∉ F ∧ a ≠ b

theorem safe_step_literal (col : Nat → Nat) {S T : List Nat}
    (h : SafeStep col S T) :
    Feasible col S ∧ Feasible col T ∧ S.length=T.length ∧
    ∃ a b : Nat, a∈S ∧ a∉T ∧ b∈T ∧ b∉S ∧
      ∀ x : Nat, x∈T ↔ x=b ∨ (x∈S ∧ x≠a) := by
  obtain ⟨F,a,b,hs,ht,hn,hm,ha,hb,hab⟩ := h
  refine ⟨feasible_perm col hs ⟨List.nodup_cons.mpr ⟨ha,hn⟩, mixed_cons col a F hm⟩,
    feasible_perm col ht ⟨List.nodup_cons.mpr ⟨hb,hn⟩, mixed_cons col b F hm⟩, ?_, a,b,?_,?_,?_,?_,?_⟩
  · exact hs.length_eq.trans ht.length_eq.symm
  · exact hs.mem_iff.mpr (by simp)
  · intro hmem
    have H := List.mem_cons.mp (ht.mem_iff.mp hmem)
    exact H.elim hab ha
  · exact ht.mem_iff.mpr (by simp)
  · intro hmem
    have H := List.mem_cons.mp (hs.mem_iff.mp hmem)
    exact H.elim (Ne.symm hab) hb
  · intro x
    rw [ht.mem_iff,hs.mem_iff,List.mem_cons,List.mem_cons]
    constructor
    · intro H
      rcases H with hxb | hx
      · exact Or.inl hxb
      · exact Or.inr ⟨Or.inr hx, fun he => ha (he ▸ hx)⟩
    · intro H
      rcases H with hxb | ⟨hx,hne⟩
      · exact Or.inl hxb
      · exact Or.inr (hx.resolve_left hne)

inductive Route (col : Nat → Nat) : Nat → List Nat → List Nat → Prop where
  | zero {S T} : S.Perm T → Route col 0 S T
  | cons {S U T n} : SafeStep col S U → Route col n U T → Route col (n+1) S T

theorem safe_step_left (col : Nat → Nat) {S S' T : List Nat} (p : S'.Perm S)
    (h : SafeStep col S T) : SafeStep col S' T := by
  obtain ⟨F,a,b,hs,ht,hn,hm,ha,hb,hab⟩ := h
  exact ⟨F,a,b,p.trans hs,ht,hn,hm,ha,hb,hab⟩

theorem route_left (col : Nat → Nat) {n : Nat} {S S' T : List Nat}
    (p : S'.Perm S) (h : Route col n S T) : Route col n S' T := by
  cases h with
  | zero h => exact Route.zero (p.trans h)
  | cons h q => exact Route.cons (safe_step_left col p h) q

theorem route_append (col : Nat → Nat) {n m : Nat} {S U T : List Nat}
    (a : Route col n S U) (b : Route col m U T) : Route col (n+m) S T := by
  induction a with
  | zero h => simpa using route_left col h b
  | @cons S V U n h q ih =>
    have H := Route.cons h (ih b)
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using H

def finish (a : Nat) : List Nat → Nat
  | [] => a
  | b::bs => finish b bs

theorem segment (col : Nat → Nat) (F : List Nat) (a : Nat) (P : List Nat)
    {S T : List Nat} (hs : S.Perm (a::F)) (ht : T.Perm (finish a P::F))
    (hn : F.Nodup) (hm : Mixed col F) (hp : (a::P).Nodup)
    (ha : ∀ x ∈ a::P, x ∉ F) : Route col P.length S T := by
  induction P generalizing a S with
  | nil => exact Route.zero (hs.trans ht.symm)
  | cons b P ih =>
    have ha0 : a∉F := ha a (by simp)
    have hb0 : b∉F := ha b (by simp)
    have hab : a≠b := by
      intro he
      exact (List.nodup_cons.mp hp).1 (by simp [he])
    have htail : (b::P).Nodup := (List.nodup_cons.mp hp).2
    have htailF : ∀ x∈b::P, x∉F := fun x hx => ha x (List.mem_cons.mpr (Or.inr hx))
    have H : SafeStep col S (b::F) := ⟨F,a,b,hs,List.Perm.refl _,hn,hm,ha0,hb0,hab⟩
    have R : Route col P.length (b::F) T := ih b (List.Perm.refl _) ht htail htailF
    exact Route.cons H R

-- A segment plan records actual distinct new labels, the fixed literal set,
-- and the two different-colour anchors that remain fixed during every swap.
def Plan (col : Nat → Nat) (F : List Nat) (a b : Nat) (P : List Nat) : Prop :=
  F.Nodup ∧ Mixed col F ∧ (a::P).Nodup ∧
    (∀ x∈a::P, x∉F) ∧ finish a P=b

theorem plan_route (col : Nat → Nat) {F : List Nat} {a b : Nat} {P S T : List Nat}
    (h : Plan col F a b P) (hs : S.Perm (a::F)) (ht : T.Perm (b::F)) :
    Route col P.length S T := by
  obtain ⟨hn,hm,hp,ha,hend⟩ := h
  apply segment col F a P hs _ hn hm hp ha
  simpa [hend] using ht

-- Adjacent swaps of list order have no physical cost, since states are sets.
theorem perm_rotate3 (a b c : Nat) (F : List Nat) :
    (a::b::c::F).Perm (b::c::a::F) :=
  (List.Perm.swap b a (c::F)).trans (List.Perm.cons b (List.Perm.swap c a F))

-- Four-stage single-chain interleaving: w,p,q initially occupied, h,v vacant
-- as guaranteed by the ordered position argument. The hypotheses are exactly
-- the four disjoint fixed-label segment plans, not an asserted global route.
theorem four_stage (col : Nat → Nat) (F : List Nat) (w p q h v : Nat)
    (P1 W Q P2 : List Nat)
    (h1 : Plan col (w::q::F) p h P1)
    (h2 : Plan col (h::q::F) w p W)
    (h3 : Plan col (h::p::F) q v Q)
    (h4 : Plan col (p::v::F) h q P2) :
    Route col (P1.length+W.length+Q.length+P2.length)
      (p::w::q::F) (q::p::v::F) := by
  have R1 : Route col P1.length (p::w::q::F) (w::h::q::F) :=
    plan_route col h1 (List.Perm.refl _) (List.Perm.swap h w (q::F))
  have R2 : Route col W.length (w::h::q::F) (q::h::p::F) :=
    plan_route col h2 (List.Perm.refl _) ((List.Perm.swap h q (p::F)).trans (perm_rotate3 p h q F).symm)
  have R3 : Route col Q.length (q::h::p::F) (h::p::v::F) :=
    plan_route col h3 (List.Perm.refl _) (perm_rotate3 v h p F).symm
  have R4 : Route col P2.length (h::p::v::F) (q::p::v::F) :=
    plan_route col h4 (List.Perm.refl _) (List.Perm.refl _)
  exact route_append col (route_append col (route_append col R1 R2) R3) R4

-- Three chord-free crossed chains, using three distinct initial colours.
theorem three_stage (col : Nat → Nat) (a b c x y z : Nat) (P Q R : List Nat)
    (h1 : Plan col [b,c] a x P)
    (h2 : Plan col [x,c] b y Q)
    (h3 : Plan col [x,y] c z R) :
    Route col (P.length+Q.length+R.length) [a,b,c] [z,x,y] := by
  have A : Route col P.length [a,b,c] [b,x,c] :=
    plan_route col h1 (List.Perm.refl _) (List.Perm.swap x b [c])
  have B : Route col Q.length [b,x,c] [c,x,y] :=
    plan_route col h2 (List.Perm.refl _) ((List.Perm.swap x c [y]).trans (perm_rotate3 y x c []).symm)
  have C : Route col R.length [c,x,y] [z,x,y] :=
    plan_route col h3 (List.Perm.refl _) (List.Perm.refl _)
  exact route_append col (route_append col A B) C

-- The arithmetic for a shortest allowed walk revisiting its tightened pivot.
theorem repeated_visit_bound (r t : Nat) (hr : 3≤r) (h : t*(r-2)≤r) :
    t≤3 ∧ (5≤r → t≤1) ∧ (r=4 → t≤2) := by
  have hpos : 1≤r-2 := by omega
  have ht := Nat.mul_le_mul_left t hpos
  rw [Nat.mul_one] at ht
  have h3 : t≤3 := by
    by_cases hn : t≤3
    · exact hn
    · have h4 : 4≤t := by omega
      have H := Nat.mul_le_mul_right (r-2) h4
      omega
  refine ⟨h3,?_,?_⟩
  · intro h5
    by_cases hn : t≤1
    · exact hn
    · have h2 : 2≤t := by omega
      have H := Nat.mul_le_mul_right (r-2) h2
      omega
  · intro he; subst r; omega

theorem interleave_step_count (w p h q v : Nat)
    (hwp : w≤p) (hph : p≤h) (hhq : h≤q) (hqv : q≤v) :
    (h-p)+(p-w)+(v-q)+(q-h)=v-w := by omega

theorem global_bound (W d r k : Nat) (h : W≤d+r*(k-1)) : W-d≤r*(k-1) := by omega

#print axioms safe_step_literal
#print axioms route_append
#print axioms segment
#print axioms plan_route
#print axioms four_stage
#print axioms three_stage
#print axioms repeated_visit_bound
#print axioms interleave_step_count
#print axioms global_bound
end OneInteriorPivot28
