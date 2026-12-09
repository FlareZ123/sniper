import Std
namespace Holes29
-- true is an opening parenthesis (spine color); false is a closing one.
-- The normal form is a unmatched zeros followed by b unmatched ones.
def mul (x y : Nat × Nat) : Nat × Nat :=
  (x.1 + (y.1 - x.2), y.2 + (x.2 - y.1))
def letter (b : Bool) : Nat × Nat := if b then (0,1) else (1,0)
def red : List Bool → Nat × Nat
  | [] => (0,0)
  | b::w => mul (letter b) (red w)

theorem mul_assoc (x y z : Nat × Nat) : mul (mul x y) z = mul x (mul y z) := by
  rcases x with ⟨a,b⟩; rcases y with ⟨c,d⟩; rcases z with ⟨e,f⟩
  simp only [mul, Prod.mk.injEq]
  constructor <;> omega

theorem red_append (u v : List Bool) : red (u++v) = mul (red u) (red v) := by
  induction u with
  | nil => simp [red,mul]
  | cons x u ih => simp only [List.cons_append,red,ih,mul_assoc]

theorem red_parity (w : List Bool) : w.length % 2 = ((red w).1 + (red w).2) % 2 := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    cases h : red w with
    | mk a b =>
      cases x <;> simp [red,letter,mul,h] at ih ⊢ <;> omega

-- Removing adjacent 10 leaves the normal form unchanged, including arbitrary surrounding words.
theorem cancel_middle (u v : List Bool) : red (u ++ true::false::v) = red (u++v) := by
  simp only [red_append,red,letter,mul]
  rcases red u with ⟨a,b⟩; rcases red v with ⟨c,d⟩
  simp <;> omega

-- Split at the final surviving zero of the ordinary linear scan.
theorem split_last_zero (w : List Bool) (a b : Nat) (h : red w = (a+1,b)) :
    ∃ u v, w = u ++ false::v ∧ red u = (a,0) ∧ red v = (0,b) := by
  induction w generalizing a b with
  | nil => simp [red] at h
  | cons x w ih =>
    cases x
    · cases hw : red w with
      | mk c d =>
        simp [red,letter,mul,hw] at h
        rcases h with ⟨hh,hd⟩
        have hc : c = a := by omega
        subst c; subst d
        cases a with
        | zero => exact ⟨[],w,rfl,rfl,hw⟩
        | succ a =>
          obtain ⟨u,v,hu,hru,hrv⟩ := ih a b hw
          refine ⟨false::u,v,?_,?_,hrv⟩
          · simp [hu]
          · simp [red,letter,mul,hru,Nat.add_comm]
    · cases hw : red w with
      | mk c d =>
        simp [red,letter,mul,hw] at h
        have hc : c = a+2 := by omega
        have hd : d = b := by omega
        subst c; subst d
        obtain ⟨u,v,hu,hru,hrv⟩ := ih (a+1) b hw
        refine ⟨true::u,v,?_,?_,hrv⟩
        · simp [hu]
        · simp [red,letter,mul,hru]

-- A zero at a cut is a hole iff all ones of the other letters are
-- matched and exactly one unmatched zero remains.
def HoleCut (before after : List Bool) : Prop := red (after++before) = (1,0)

-- Both specified zeros are holes exactly when both open arcs reduce to empty.
theorem two_holes_iff (u v : List Bool) :
    (red (u ++ false::v) = (1,0) ∧ red (v ++ false::u) = (1,0)) ↔
    (red u = (0,0) ∧ red v = (0,0)) := by
  cases hu : red u with
  | mk a b =>
    cases hv : red v with
    | mk c d =>
      simp [red_append,red,letter,mul,hu,hv]
      omega

-- The total surplus condition is exactly a=b+2 in the linear normal form.
-- Existence: split twice at the last unmatched zero.  The cyclic arc B++P
-- and middle arc C are both internally balanced.
theorem two_holes_exist (w : List Bool) (a : Nat) (h : red w = (a+2,a)) :
    ∃ p c b, w = p ++ false::(c ++ false::b) ∧ red c = (0,0) ∧ red (b++p) = (0,0) := by
  obtain ⟨u,b,hw,hu,hb⟩ := split_last_zero w (a+1) a h
  obtain ⟨p,c,hup,hp,hc⟩ := split_last_zero u a 0 hu
  refine ⟨p,c,b,?_,hc,?_⟩
  · simp [hw,hup,List.append_assoc]
  · simp [red_append,hb,hp,mul]

-- Three alleged cut holes, in cyclic order, cannot coexist.
-- This is an all-length result, not a bounded finite check.
theorem no_three_holes (a b c : List Bool)
    (h1 : red (a ++ false::(b ++ false::c)) = (1,0))
    (h2 : red (b ++ false::(c ++ false::a)) = (1,0))
    (h3 : red (c ++ false::(a ++ false::b)) = (1,0)) : False := by
  have hA := (two_holes_iff a (b++false::c)).mp ⟨h1, by simpa [List.append_assoc] using h2⟩
  have hB := (two_holes_iff b (c++false::a)).mp ⟨h2, by simpa [List.append_assoc] using h3⟩
  have hC := (two_holes_iff c (a++false::b)).mp ⟨h3, by simpa [List.append_assoc] using h1⟩
  simp [red_append,red,letter,mul,hB.1,hC.1] at hA

-- In an even circular palette, the two hole indices have opposite parity.
theorem holes_opposite_parity (p c : List Bool)
    (hc : red c = (0,0)) : p.length % 2 ≠ (p.length+1+c.length) % 2 := by
  have h := red_parity c
  rw [hc] at h
  simp at h
  omega

-- The number of symbols in the original word, modulo 2, equals the
-- number of unmatched symbols; for two holes the palette is even.
theorem even_palette (w : List Bool) (a : Nat) (h : red w=(a+2,a)) : w.length%2=0 := by
  have hp := red_parity w
  rw [h] at hp
  simp at hp
  omega

-- Literal surplus: zero contributes +1 and one contributes -1.
def surplus : List Bool → Int
  | [] => 0
  | x::xs => (if x then -1 else 1) + surplus xs

theorem red_surplus (w : List Bool) : surplus w = (red w).1 - (red w).2 := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    cases h : red w with
    | mk a b =>
      cases x <;> simp [surplus,red,letter,mul,h] at ih ⊢ <;> omega

-- The actual index of a zero whose complementary linear cut is all matched.
def HoleAt (w : List Bool) (i : Nat) : Prop :=
  ∃ u v, w = u ++ false::v ∧ u.length=i ∧ HoleCut u v

-- Two distinct splits of one literal word must be nested.
theorem ordered_splits (u v u' v' : List Bool)
    (h : u ++ false::v = u' ++ false::v') (hlt : u.length < u'.length) :
    ∃ m, u' = u++false::m ∧ v=m++false::v' := by
  induction u generalizing u' v v' with
  | nil =>
    cases u' with
    | nil => simp at hlt
    | cons x u' =>
      simp at h
      obtain ⟨hx,hv⟩ := h
      subst x
      exact ⟨u',rfl,hv⟩
  | cons x u ih =>
    cases u' with
    | nil => simp at hlt
    | cons y u' =>
      simp only [List.cons_append,List.cons.injEq] at h
      obtain ⟨hxy,ht⟩ := h
      subst y
      have hh : u.length < u'.length := by simpa using hlt
      obtain ⟨m,hm,hv⟩ := ih v u' v' ht hh
      exact ⟨m,by simp [hm],hv⟩

theorem no_three_indices (w : List Bool) (i j k : Nat) (hij : i<j) (hjk : j<k)
    (hi : HoleAt w i) (hj : HoleAt w j) (hk : HoleAt w k) : False := by
  obtain ⟨p,v,hp,hip,holei⟩ := hi
  obtain ⟨p',v',hp',hjp,holej⟩ := hj
  obtain ⟨p'',v'',hp'',hkp,holek⟩ := hk
  obtain ⟨a,ha,hv⟩ := ordered_splits p v p' v' (hp.symm.trans hp') (by omega)
  obtain ⟨b,hb,hv'⟩ := ordered_splits p' v' p'' v'' (hp'.symm.trans hp'') (by omega)
  unfold HoleCut at holei holej holek
  apply no_three_holes a b (v''++p)
  · simpa [hv,hv',List.append_assoc] using holei
  · simpa [ha,hv',List.append_assoc] using holej
  · simpa [ha,hb,List.append_assoc] using holek

-- End-to-end exact cut statement, for every literal Boolean palette word.
-- No finiteness bound on the number of colors is used.
theorem exact_two_opposite_holes (w : List Bool) (h : surplus w = 2) :
    ∃ i j : Nat, i<j ∧ j<w.length ∧ i%2 ≠ j%2 ∧ ∀ t, HoleAt w t ↔ t=i ∨ t=j := by
  have hs := red_surplus w
  cases hr : red w with
  | mk a b =>
    rw [hr] at hs
    simp at hs
    have ha : a=b+2 := by omega
    subst a
    obtain ⟨p,c,v,hw,hc,hvp⟩ := two_holes_exist w b hr
    let i := p.length
    let j := p.length+1+c.length
    have hij : i<j := by dsimp [i,j]; omega
    have hi : HoleAt w i := by
      refine ⟨p,c++false::v,hw,rfl,?_⟩
      unfold HoleCut
      rw [show (c++false::v)++p = c++false::(v++p) by simp [List.append_assoc],red_append,hc]
      simp [red,letter,mul,hvp]
    have hj : HoleAt w j := by
      refine ⟨p++false::c,v,by simpa [List.append_assoc] using hw,by simp [j]; omega,?_⟩
      unfold HoleCut
      rw [← List.append_assoc,red_append,hvp]
      simp [red,letter,mul,hc]
    have hjl : j<w.length := by rw [hw]; simp [j]; omega
    refine ⟨i,j,hij,hjl,holes_opposite_parity p c hc,?_⟩
    intro t
    constructor
    · intro ht
      by_cases hti : t=i
      · exact Or.inl hti
      by_cases htj : t=j
      · exact Or.inr htj
      exfalso
      by_cases hlt : t<i
      · exact no_three_indices w t i j hlt hij ht hi hj
      · by_cases hmid : t<j
        · exact no_three_indices w i t j (by omega) hmid hi ht hj
        · exact no_three_indices w i j t hij (by omega) hi hj ht
    · intro ht
      rcases ht with hti|htj
      · rwa [hti]
      · rwa [htj]

#print axioms red_surplus
#print axioms ordered_splits
#print axioms no_three_indices
#print axioms exact_two_opposite_holes
#print axioms mul_assoc
#print axioms red_append
#print axioms red_parity
#print axioms cancel_middle
#print axioms split_last_zero
#print axioms two_holes_iff
#print axioms two_holes_exist
#print axioms no_three_holes
#print axioms holes_opposite_parity
#print axioms even_palette
end Holes29
