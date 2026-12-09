import Std
namespace RankSixWeightGate13
/- Arithmetic/Boolean certificate only; geometry and its bridge are in the manuscript. -/
theorem lower_weight (w a t : Nat) (hi : 2*t ≤ w+a) (ho : t+a ≤ w) : 3*t ≤ 2*w := by omega
theorem equality_class (w a t : Nat) (hi : 2*t ≤ w+a) (ho : t+a ≤ w)
    (eq : 2*w = 3*t) : 2*a = t := by omega

-- Units 1/64: an omitted low block of weight u, p omitted quarters,
-- r other omitted low blocks of total weight v.
def OmitLow (a w u : Nat) : Prop :=
  ∃ p r v : Nat, p+1+r ≤ 3 ∧ a ≤ p+3 ∧ v ≤ 8*r ∧ w = 64+16*p+u+v

theorem omit_large {a w u : Nat} (ha : 6≤a) (h : OmitLow a w u) : False := by
  rcases h with ⟨p,r,v,hp,ha',hv,hw⟩; omega
theorem omit_five {a w u : Nat} (ha : a=5) (h : OmitLow a w u) : w=96+u := by
  rcases h with ⟨p,r,v,hp,ha',hv,hw⟩; omega
theorem omit_strict {a w u : Nat} (hw : 96<w) (hu : u≤8) (h : OmitLow a w u) : w=96+u := by
  rcases h with ⟨p,r,v,hp,ha',hv,hwt⟩; omega
theorem omit_equal {a w u : Nat} (hw : w=96) (hu0 : 0<u) (hu : u≤8)
    (h : OmitLow a w u) : u=8 := by
  rcases h with ⟨p,r,v,hp,ha',hv,hwt⟩; omega

theorem zero_or {n : Nat} {P : Prop} (h : 0<n → P) : n=0 ∨ P := by
  by_cases hn : n=0
  · exact Or.inl hn
  · exact Or.inr (h (by omega))

-- Counts a,b,c,d,e of weights 16,8,4,2,1. The hypotheses are necessary,
-- not sufficient, for a rank-six gadget with nine unmarked blocks.
theorem nine_patterns (a b c d e w : Nat)
    (hn : a+b+c+d+e=9) (hw : w=16*a+8*b+4*c+2*d+e)
    (hlo : 96≤w) (hhi : w≤112)
    (h8 : 0<b → OmitLow a w 8) (h4 : 0<c → OmitLow a w 4)
    (h2 : 0<d → OmitLow a w 2) (h1 : 0<e → OmitLow a w 1) :
    (a=3 ∧ b=6 ∧ c=0 ∧ d=0 ∧ e=0 ∧ w=96) ∨
    (a=4 ∧ b=5 ∧ c=0 ∧ d=0 ∧ e=0 ∧ w=104) := by
  by_cases h : a≤3
  · left; omega
  by_cases h6 : 6≤a
  · have gb := zero_or (fun hn => omit_large h6 (h8 hn))
    have gc := zero_or (fun hn => omit_large h6 (h4 hn))
    have gd := zero_or (fun hn => omit_large h6 (h2 hn))
    have ge := zero_or (fun hn => omit_large h6 (h1 hn))
    simp at gb gc gd ge
    omega
  by_cases h5 : a=5
  · have gb := zero_or (fun hn => omit_five h5 (h8 hn))
    have gc := zero_or (fun hn => omit_five h5 (h4 hn))
    have gd := zero_or (fun hn => omit_five h5 (h2 hn))
    have ge := zero_or (fun hn => omit_five h5 (h1 hn))
    omega
  by_cases heq : w=96
  · have gc := zero_or (fun hn => omit_equal heq (by decide : 0<4) (by decide : 4≤8) (h4 hn))
    have gd := zero_or (fun hn => omit_equal heq (by decide : 0<2) (by decide : 2≤8) (h2 hn))
    have ge := zero_or (fun hn => omit_equal heq (by decide : 0<1) (by decide : 1≤8) (h1 hn))
    simp at gc gd ge
    omega
  have hs : 96<w := by omega
  have gb := zero_or (fun hn => omit_strict hs (by decide : 8≤8) (h8 hn))
  have gc := zero_or (fun hn => omit_strict hs (by decide : 4≤8) (h4 hn))
  have gd := zero_or (fun hn => omit_strict hs (by decide : 2≤8) (h2 hn))
  have ge := zero_or (fun hn => omit_strict hs (by decide : 1≤8) (h1 hn))
  right; omega

theorem four_five_profile (a b : Nat) (hw : 16*a+8*b=64) (hn : 6≤a+b)
    (_ha : a≤4) (hb : b≤5) : a=2 ∧ b=4 := by omega
theorem triangle_sizes (a b c : Nat) (h : a+b+c=9)
    (hab : 6≤a+b) (hbc : 6≤b+c) (hca : 6≤c+a) : a=3 ∧ b=3 ∧ c=3 := by omega
theorem half_group (a b : Nat) (hn : a+b=3) (hw : 16*a+8*b=32) : a=1 ∧ b=2 := by omega

theorem five_parity (a b c d e : Bool)
    (ha : (b ^^ c ^^ d ^^ e)=false) (hb : (a ^^ c ^^ d ^^ e)=false)
    (hc : (a ^^ b ^^ d ^^ e)=false) (hd : (a ^^ b ^^ c ^^ e)=false)
    (he : (a ^^ b ^^ c ^^ d)=false) : a=b ∧ b=c ∧ c=d ∧ d=e := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all

theorem five_masks {X : Type} (a b c d e : X → Bool)
    (ha : ∀ x, (b x ^^ c x ^^ d x ^^ e x)=false)
    (hb : ∀ x, (a x ^^ c x ^^ d x ^^ e x)=false)
    (hc : ∀ x, (a x ^^ b x ^^ d x ^^ e x)=false)
    (hd : ∀ x, (a x ^^ b x ^^ c x ^^ e x)=false)
    (he : ∀ x, (a x ^^ b x ^^ c x ^^ d x)=false) : a=b ∧ b=c ∧ c=d ∧ d=e := by
  have h := fun x => five_parity (a x) (b x) (c x) (d x) (e x) (ha x) (hb x) (hc x) (hd x) (he x)
  exact ⟨funext (fun x => (h x).1), funext (fun x => (h x).2.1),
    funext (fun x => (h x).2.2.1), funext (fun x => (h x).2.2.2)⟩

def Paired {X : Type} (a b c d : X) : Prop :=
  (a=b ∧ c=d ∧ a≠c) ∨ (a=c ∧ b=d ∧ a≠b) ∨ (a=d ∧ b=c ∧ a≠b)
def SamePair {X : Type} (a b c d : X) : Prop := (a=c ∧ b=d) ∨ (a=d ∧ b=c)
theorem three_pairs {X : Type} (a b c d e f : X) (hab : Paired a b c d) (hac : Paired a b e f) :
    (a=b ∧ c=d ∧ e=f) ∨ (a≠b ∧ SamePair a b c d ∧ SamePair a b e f) := by
  unfold Paired at hab hac
  by_cases h : a=b
  · left
    refine ⟨h, ?_, ?_⟩
    · rcases hab with hh | hh | hh
      · exact hh.2.1
      · exact False.elim (hh.2.2 h)
      · exact False.elim (hh.2.2 h)
    · rcases hac with hh | hh | hh
      · exact hh.2.1
      · exact False.elim (hh.2.2 h)
      · exact False.elim (hh.2.2 h)
  · right
    refine ⟨h, ?_, ?_⟩
    · rcases hab with hh | hh | hh
      · exact False.elim (h hh.1)
      · exact Or.inl ⟨hh.1, hh.2.1⟩
      · exact Or.inr ⟨hh.1, hh.2.1⟩
    · rcases hac with hh | hh | hh
      · exact False.elim (h hh.1)
      · exact Or.inl ⟨hh.1, hh.2.1⟩
      · exact Or.inr ⟨hh.1, hh.2.1⟩

#print axioms lower_weight
#print axioms equality_class
#print axioms nine_patterns
#print axioms four_five_profile
#print axioms triangle_sizes
#print axioms half_group
#print axioms five_masks
#print axioms three_pairs
end RankSixWeightGate13
