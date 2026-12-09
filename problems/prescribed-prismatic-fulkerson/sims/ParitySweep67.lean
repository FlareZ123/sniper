import Std

namespace ParitySweep67

abbrev Matching := Nat → Option Nat
abbrev Labels := Nat → Prop

def Closed (r b : Matching) (S : Labels) : Prop :=
  ∀ x, S x → (∃ y, r x = some y ∧ S y) ∧ (∃ y, b x = some y ∧ S y)

inductive Reach (r b : Matching) (x : Nat) : Nat → Prop
  | refl : Reach r b x x
  | tail {u v : Nat} : Reach r b x u → (r u = some v ∨ b u = some v) → Reach r b x v

def Cycle (r b : Matching) (S : Labels) : Prop :=
  (∃ x, S x) ∧ Closed r b S ∧ ∀ x y, S x → S y → Reach r b x y

theorem closed_reach {r b : Matching} {S : Labels} {x y : Nat}
    (hc : Closed r b S) (hx : S x) (h : Reach r b x y) : S y := by
  induction h with
  | refl => exact hx
  | @tail u v _ he ih =>
    rcases hc u ih with ⟨⟨p,hp,sp⟩,⟨q,hq,sq⟩⟩
    rcases he with he | he
    · have hEq : p = v := Option.some.inj (hp.symm.trans he)
      simpa [hEq] using sp
    · have hEq : q = v := Option.some.inj (hq.symm.trans he)
      simpa [hEq] using sq

theorem reach_congr_on_closed {r b r' : Matching} {S : Labels} {x y : Nat}
    (hc : Closed r b S) (hx : S x) (heq : ∀ u, S u → r u = r' u)
    (h : Reach r b x y) : Reach r' b x y := by
  induction h with
  | refl => exact .refl
  | @tail u v hr he ih =>
    have hu := closed_reach hc hx hr
    apply Reach.tail ih
    rcases he with he | he
    · exact Or.inl ((heq u hu).symm.trans he)
    · exact Or.inr he

theorem cycle_congr_on_labels {r b r' : Matching} {S : Labels}
    (h : Cycle r b S) (heq : ∀ u, S u → r u = r' u) : Cycle r' b S := by
  rcases h with ⟨hn,hc,hconn⟩
  refine ⟨hn, ?_, ?_⟩
  · intro u hu
    rcases hc u hu with ⟨⟨v,hv,sv⟩,hblue⟩
    exact ⟨⟨v,(heq u hu).symm.trans hv,sv⟩,hblue⟩
  · intro u v hu hv
    exact reach_congr_on_closed hc hu heq (hconn u v hu hv)

theorem overlapping_cycles_equal {r b : Matching} {S T : Labels} {x : Nat}
    (hS : Cycle r b S) (hT : Cycle r b T) (sx : S x) (tx : T x) : S = T := by
  funext y
  apply propext
  constructor
  · intro sy
    exact closed_reach hT.2.1 tx (hS.2.2 x y sx sy)
  · intro ty
    exact closed_reach hS.2.1 sx (hT.2.2 x y tx ty)

-- Exposed a becomes matched to v, whose former partner w becomes exposed.
def stepRed (r : Matching) (a v w : Nat) : Matching := fun x =>
  if x = a then some v else if x = v then some a else if x = w then none else r x

theorem new_cycle_uses_inserted_edge {r b : Matching} {S : Labels} {a v w : Nat}
    (hav : a ≠ v) (haw : a ≠ w) (hvw : v ≠ w)
    (h : Cycle (stepRed r a v w) b S) : S a ∨ Cycle r b S := by
  classical
  by_cases ha : S a
  · exact Or.inl ha
  · right
    have hv : ¬ S v := by
      intro sv
      rcases (h.2.1 v sv).1 with ⟨y,hy,sy⟩
      have : a = y := by simpa [stepRed, Ne.symm hav] using hy
      exact ha (this.symm ▸ sy)
    have hw : ¬ S w := by
      intro sw
      rcases (h.2.1 w sw).1 with ⟨y,hy,_⟩
      simp [stepRed, Ne.symm haw, Ne.symm hvw] at hy
    apply cycle_congr_on_labels h
    intro x sx
    have hxa : x ≠ a := fun e => ha (e ▸ sx)
    have hxv : x ≠ v := fun e => hv (e ▸ sx)
    have hxw : x ≠ w := fun e => hw (e ▸ sx)
    simp [stepRed,hxa,hxv,hxw]

theorem at_most_one_new_cycle {r b : Matching} {S T : Labels} {a v w : Nat}
    (hav : a ≠ v) (haw : a ≠ w) (hvw : v ≠ w)
    (hs : Cycle (stepRed r a v w) b S) (ht : Cycle (stepRed r a v w) b T)
    (ns : ¬ Cycle r b S) (nt : ¬ Cycle r b T) : S = T := by
  have sa := (new_cycle_uses_inserted_edge hav haw hvw hs).resolve_right ns
  have ta := (new_cycle_uses_inserted_edge hav haw hvw ht).resolve_right nt
  exact overlapping_cycles_equal hs ht sa ta

theorem unaffected_cycle_survives {r b : Matching} {S : Labels} {a v w : Nat}
    (h : Cycle r b S) (ra : r a = none) (rw : r w = some v) (sv : ¬ S v) :
    Cycle (stepRed r a v w) b S := by
  have sa : ¬ S a := by
    intro ha
    obtain ⟨y,hy,_⟩ := (h.2.1 a ha).1
    simp [ra] at hy
  have sw : ¬ S w := by
    intro hw
    obtain ⟨y,hy,sy⟩ := (h.2.1 w hw).1
    have e : v = y := Option.some.inj (rw.symm.trans hy)
    exact sv (e.symm ▸ sy)
  apply cycle_congr_on_labels h
  intro x sx
  have hxa : x ≠ a := fun e => sa (e ▸ sx)
  have hxv : x ≠ v := fun e => sv (e ▸ sx)
  have hxw : x ≠ w := fun e => sw (e ▸ sx)
  simp [stepRed,hxa,hxv,hxw]

-- Actual cyclic edge-index sweep: surviving pairs keep their identities;
-- the inserted pair has fresh stamp t+m.
theorem surviving_pair_index (n a j : Nat) :
    (a + 3 + 2*j) % n = (a + 1 + 2*(j+1)) % n := by
  have e : a + 3 + 2*j = a + 1 + 2*(j+1) := by omega
  rw [e]

theorem inserted_pair_index (m a : Nat) (hm : 0 < m) (ha : a < 2*m+1) :
    (a + 3 + 2*(m-1)) % (2*m+1) = a := by
  have e : a + 3 + 2*(m-1) = a + (2*m+1) := by omega
  rw [e, Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt ha]

theorem new_stamp_is_last (m t j : Nat) (hj : j < m) : t+j < t+m := by omega

structure Key where
  rlo : Nat
  rhi : Nat
  blo : Nat
  bhi : Nat
  cross : Bool

def bridge (a b c d : Nat) : Prop := (a<c ∧ b<d) ∨ (c<a ∧ d<b)
def pairCert (x y : Key) : Prop := bridge x.rlo x.rhi y.rlo y.rhi ∧ bridge x.blo x.bhi y.blo y.bhi

theorem pairCert_symm {x y : Key} (h : pairCert x y) : pairCert y x := by
  rcases h with ⟨hr,hb⟩
  exact ⟨hr.symm,hb.symm⟩

theorem fresh_pair_iff (old fresh : Key) (hmax : old.rhi < fresh.rhi) :
    pairCert old fresh ↔ old.rlo < fresh.rlo ∧
      ((old.blo < fresh.blo ∧ old.bhi < fresh.bhi) ∨
       (fresh.blo < old.blo ∧ fresh.bhi < old.bhi)) := by
  unfold pairCert bridge
  constructor
  · rintro ⟨hr,hb⟩
    rcases hr with ⟨h,_⟩ | ⟨_,h⟩
    · exact ⟨h,hb⟩
    · omega
  · rintro ⟨hr,hb⟩
    exact ⟨Or.inl ⟨hr,hmax⟩,hb⟩

def cert (C : List Key) : Prop :=
  (∃ x, x ∈ C ∧ x.cross = true) ∨
  (∃ x y, x ∈ C ∧ y ∈ C ∧ pairCert x y)

theorem no_cert_subset {A B : List Key} (hs : ∀ x, x ∈ B → x ∈ A) (hn : ¬ cert A) : ¬ cert B := by
  intro h
  apply hn
  rcases h with ⟨x,hx,hc⟩ | ⟨x,y,hx,hy,hc⟩
  · exact Or.inl ⟨x,hs x hx,hc⟩
  · exact Or.inr ⟨x,y,hs x hx,hs y hy,hc⟩

theorem fresh_cert_iff (C : List Key) (f : Key) (hn : ¬ cert C) :
    cert (f::C) ↔ f.cross = true ∨ (∃ x, x ∈ C ∧ pairCert x f) := by
  constructor
  · intro h
    rcases h with ⟨x,hx,hc⟩ | ⟨x,y,hx,hy,hc⟩
    · simp only [List.mem_cons] at hx
      rcases hx with e | hx
      · left; simpa [e] using hc
      · exact False.elim (hn (Or.inl ⟨x,hx,hc⟩))
    · simp only [List.mem_cons] at hx hy
      rcases hx with ex | hx <;> rcases hy with ey | hy
      · subst x; subst y
        unfold pairCert bridge at hc
        rcases hc.1 with h | h <;> omega
      · right; exact ⟨y,hy,pairCert_symm (ex ▸ hc)⟩
      · right; exact ⟨x,hx,ey ▸ hc⟩
      · exact False.elim (hn (Or.inr ⟨x,y,hx,hy,hc⟩))
  · intro h
    rcases h with h | ⟨x,hx,h⟩
    · exact Or.inl ⟨f,by simp,h⟩
    · exact Or.inr ⟨x,f,by simp [hx],by simp,h⟩

-- A deleted red extreme is made the cut at the origin of the remaining
-- path. The other red extreme at p separates the two blue edge arcs.
theorem interlace_cut (p b₁ b₂ : Nat) (h₁ : 0 < b₁) (h₂ : 0 < b₂) :
    (((0 < b₁ ∧ b₁ < p) ∧ ¬(0 < b₂ ∧ b₂ < p)) ∨
     ((0 < b₂ ∧ b₂ < p) ∧ ¬(0 < b₁ ∧ b₁ < p))) ↔
    ((b₁ < p ∧ ¬b₂ < p) ∨ (b₂ < p ∧ ¬b₁ < p)) := by simp [h₁,h₂]

#print axioms closed_reach
#print axioms reach_congr_on_closed
#print axioms cycle_congr_on_labels
#print axioms overlapping_cycles_equal
#print axioms new_cycle_uses_inserted_edge
#print axioms at_most_one_new_cycle
#print axioms unaffected_cycle_survives
#print axioms surviving_pair_index
#print axioms inserted_pair_index
#print axioms new_stamp_is_last
#print axioms fresh_pair_iff
#print axioms no_cert_subset
#print axioms fresh_cert_iff
#print axioms interlace_cut

end ParitySweep67
