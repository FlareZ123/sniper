import Std
namespace SameLane8
-- Pure arithmetic supporting exact frontier compression.
def Partial (K p t q : Nat) : Prop := ∃ g : Nat, p=q+t+(K-1)*g

def Full (K p A t q : Nat) : Prop := ∃ h : Nat, p+A=t+K*q+(K-1)*h

theorem digit_mass_identity (K f : Nat) (hK : 2≤K) : K*f=f+(K-1)*f := by
  have h : K=1+(K-1) := by omega
  calc
    K*f = (1+(K-1))*f := congrArg (fun x => x*f) h
    _ = _ := by simp [Nat.add_mul]

theorem partial_iff (K p t q : Nat) (hK : 2≤K) :
    (∃ u f h : Nat, u≤p ∧ u=t+K*f+(K-1)*h ∧ q=p-u+f) ↔ Partial K p t q := by
  constructor
  · rintro ⟨u,f,h,hu,hm,hq⟩
    refine ⟨f+h,?_⟩
    rw [Nat.mul_add]
    have he := digit_mass_identity K f hK
    omega
  · rintro ⟨g,hg⟩
    refine ⟨t+(K-1)*g,0,g,?_,by simp,?_⟩ <;> omega

theorem partial_raise (K p t q z : Nat) (h : Partial K p t q) :
    Partial K (p+(K-1)*z) t q := by
  obtain ⟨g,hg⟩ := h
  exact ⟨g+z,by rw [Nat.mul_add]; omega⟩

theorem full_raise (K p A t q z : Nat) (h : Full K p A t q) :
    Full K (p+(K-1)*z) A t q := by
  obtain ⟨g,hg⟩ := h
  exact ⟨g+z,by rw [Nat.mul_add]; omega⟩

theorem partial_lower (K p t q z : Nat) (h : Partial K p t (q+(K-1)*z)) :
    Partial K p t q := by
  obtain ⟨g,hg⟩ := h
  exact ⟨z+g,by rw [Nat.mul_add]; omega⟩

theorem full_lower (K p A t q z : Nat) (h : Full K p A t (q+(K-1)*z)) :
    Full K p A t q := by
  obtain ⟨g,hg⟩ := h
  refine ⟨K*z+g,?_⟩
  rw [Nat.mul_add] at hg ⊢
  have he : K*((K-1)*z)=(K-1)*(K*z) := by
    rw [← Nat.mul_assoc, Nat.mul_comm K, Nat.mul_assoc]
  omega

theorem partial_invariant (K S T p t q l : Nat) (hS : S=T+p+(K-1)*l)
    (h : Partial K p t q) : ∃ l', S=(T+t)+q+(K-1)*l' := by
  obtain ⟨g,hg⟩ := h
  exact ⟨l+g,by rw [Nat.mul_add]; omega⟩

theorem full_invariant (K S T p A t q l : Nat) (hK : 2≤K)
    (hS : S=T+p+(K-1)*l) (h : Full K p A t q) :
    ∃ l', S+A=(T+t)+q+(K-1)*l' := by
  obtain ⟨g,hg⟩ := h
  refine ⟨l+q+g,?_⟩
  simp only [Nat.mul_add]
  have he := digit_mass_identity K q hK
  omega

theorem full_iff_bound_residue (K p A t q : Nat) (hK : 2≤K) :
    Full K p A t q ↔ t+K*q≤p+A ∧ q%(K-1)=(p+A-t)%(K-1) := by
  have he := digit_mass_identity K q hK
  constructor
  · rintro ⟨g,hg⟩
    refine ⟨by omega,?_⟩
    have ha : p+A-t=q+(K-1)*(q+g) := by rw [Nat.mul_add]; omega
    rw [ha, Nat.add_mod, Nat.mul_mod]
    simp
  · rintro ⟨hle,hr⟩
    let d := p+A-t-K*q
    have hsum : q+(K-1)*q+d=p+A-t := by dsimp [d]; omega
    have hq : (q+d)%(K-1)=q%(K-1) := by
      have ha : p+A-t=q+d+(K-1)*q := by omega
      rw [ha, Nat.add_mod, Nat.mul_mod] at hr
      simpa using hr.symm
    have hdiv : d%(K-1)=0 := by
      have hmod := Nat.add_mod q d (K-1)
      have hqmod := Nat.mod_lt q (by omega : 0<K-1)
      have hdmod := Nat.mod_lt d (by omega : 0<K-1)
      rw [hq] at hmod
      by_cases hlt : q%(K-1)+d%(K-1)<K-1
      · rw [Nat.mod_eq_of_lt hlt] at hmod
        omega
      · have hge : K-1≤q%(K-1)+d%(K-1) := by omega
        have hlt2 : q%(K-1)+d%(K-1)-(K-1)<K-1 := by omega
        have hw : (q%(K-1)+d%(K-1))%(K-1) = q%(K-1)+d%(K-1)-(K-1) :=
          (Nat.mod_eq_sub_mod hge).trans (Nat.mod_eq_of_lt hlt2)
        rw [hw] at hmod
        omega
    refine ⟨d/(K-1),?_⟩
    have hd := Nat.mod_add_div d (K-1)
    rw [hdiv, Nat.zero_add] at hd
    omega

-- A frontier represents a set by its largest reachable pending count.
def Frontier (K : Nat) (S : Nat → Nat) (T : Nat) (P : Nat → Option Nat)
    (j p : Nat) : Prop :=
  ∃ m l, P j=some m ∧ p≤m ∧ S j=T+p+(K-1)*l

def ValidFrontier (K : Nat) (S : Nat → Nat) (T : Nat) (P : Nat → Option Nat) : Prop :=
  ∀ j m, P j=some m → ∃ l, S j=T+m+(K-1)*l

theorem frontier_raise (K : Nat) (S : Nat → Nat) (T : Nat) (P : Nat → Option Nat)
    (j p : Nat) (hK : 2≤K) (hV : ValidFrontier K S T P) (hF : Frontier K S T P j p) :
    ∃ m z, P j=some m ∧ m=p+(K-1)*z := by
  obtain ⟨m,l,hm,hpm,hS⟩ := hF
  obtain ⟨l',hS'⟩ := hV j m hm
  have hmul : (K-1)*l'≤(K-1)*l := by omega
  have hl : l'≤l := Nat.le_of_mul_le_mul_left hmul (by omega)
  refine ⟨m,l-l',hm,?_⟩
  rw [Nat.mul_sub_left_distrib]
  omega

def Advance (K : Nat) (S : Nat → Nat) (R : Nat → Nat → Prop) (t k q : Nat) : Prop :=
  (∃ p, R k p ∧ Partial K p t q) ∨
    (∃ j p, j≤k ∧ R j p ∧ Full K p (S k-S j) t q)

def AdvanceMax (K : Nat) (S : Nat → Nat) (P : Nat → Option Nat) (t k q : Nat) : Prop :=
  (∃ p, P k=some p ∧ Partial K p t q) ∨
    (∃ j p, j≤k ∧ P j=some p ∧ Full K p (S k-S j) t q)

theorem advance_iff_maxima (K : Nat) (S : Nat → Nat) (T : Nat) (P : Nat → Option Nat)
    (t k q : Nat) (hK : 2≤K) (hV : ValidFrontier K S T P) :
    Advance K S (Frontier K S T P) t k q ↔ AdvanceMax K S P t k q := by
  constructor
  · intro h
    rcases h with ⟨p,hF,h⟩ | ⟨j,p,hjk,hF,h⟩
    · obtain ⟨m,z,hm,he⟩ := frontier_raise K S T P k p hK hV hF
      exact Or.inl ⟨m,hm,he ▸ partial_raise K p t q z h⟩
    · obtain ⟨m,z,hm,he⟩ := frontier_raise K S T P j p hK hV hF
      exact Or.inr ⟨j,m,hjk,hm,he ▸ full_raise K p (S k-S j) t q z h⟩
  · intro h
    rcases h with ⟨p,hp,h⟩ | ⟨j,p,hjk,hp,h⟩
    · obtain ⟨l,hl⟩ := hV k p hp
      exact Or.inl ⟨p,⟨p,l,hp,Nat.le_refl _,hl⟩,h⟩
    · obtain ⟨l,hl⟩ := hV j p hp
      exact Or.inr ⟨j,p,hjk,⟨p,l,hp,Nat.le_refl _,hl⟩,h⟩

theorem sweep_full (K : Nat) (S : Nat → Nat) (T : Nat) (P : Nat → Option Nat)
    (t k q j0 p0 l0 : Nat) (hS : ∀ j≤k, S j≤S k)
    (hV : ValidFrontier K S T P)
    (hj0 : j0≤k) (hp0 : P j0=some p0) (h0 : S j0=T+p0+(K-1)*l0)
    (hmin : ∀ j≤k, ∀ p l, P j=some p → S j=T+p+(K-1)*l → l0≤l) :
    (∃ j p, j≤k ∧ P j=some p ∧ Full K p (S k-S j) t q) ↔
    Full K p0 (S k-S j0) t q := by
  constructor
  · rintro ⟨j,p,hjk,hp,g,hg⟩
    obtain ⟨l,hl⟩ := hV j p hp
    have hl0 := hmin j hjk p l hp hl
    have hmul := Nat.mul_le_mul_left (K-1) hl0
    have he := Nat.mul_sub_left_distrib (K-1) l l0
    have hs := hS j hjk
    have hs0 := hS j0 hj0
    refine ⟨g+(l-l0),?_⟩
    rw [Nat.mul_add,he]
    omega
  · intro h
    exact ⟨j0,p0,hj0,hp0,h⟩

theorem advance_max_invariant (K : Nat) (S : Nat → Nat) (T : Nat) (P : Nat → Option Nat)
    (t k q : Nat) (hK : 2≤K) (hS : ∀ j≤k, S j≤S k)
    (hV : ValidFrontier K S T P) (h : AdvanceMax K S P t k q) :
    ∃ l, S k=T+t+q+(K-1)*l := by
  rcases h with ⟨p,hp,h⟩ | ⟨j,p,hjk,hp,h⟩
  · obtain ⟨l,hl⟩ := hV k p hp
    exact partial_invariant K (S k) T p t q l hl h
  · obtain ⟨l,hl⟩ := hV j p hp
    obtain ⟨l',hl'⟩ := full_invariant K (S j) T p (S k-S j) t q l hK hl h
    have hs := hS j hjk
    exact ⟨l',by omega⟩

theorem advance_max_downward (K : Nat) (S : Nat → Nat) (P : Nat → Option Nat)
    (t k q z : Nat) (h : AdvanceMax K S P t k (q+(K-1)*z)) :
    AdvanceMax K S P t k q := by
  rcases h with ⟨p,hp,h⟩ | ⟨j,p,hjk,hp,h⟩
  · exact Or.inl ⟨p,hp,partial_lower K p t q z h⟩
  · exact Or.inr ⟨j,p,hjk,hp,full_lower K p (S k-S j) t q z h⟩

theorem residue_max (D r U : Nat) (hD : 0<D) (hr : r<D) (hU : r≤U) :
    let M := r+D*((U-r)/D)
    M≤U ∧ M%D=r ∧ ∀ q, q≤U → q%D=r → q≤M := by
  dsimp
  have he := Nat.mod_add_div (U-r) D
  refine ⟨by omega,?_,?_⟩
  · rw [Nat.add_mod,Nat.mul_mod,Nat.mod_eq_of_lt hr]
    simp [Nat.mod_eq_of_lt hr]
  · intro q hq hqr
    have hd := Nat.mod_add_div q D
    rw [hqr] at hd
    have hmul : D*(q/D)≤U-r := by omega
    have hle : q/D≤(U-r)/D := (Nat.le_div_iff_mul_le hD).mpr (by simpa [Nat.mul_comm] using hmul)
    have hmul' := Nat.mul_le_mul_left D hle
    omega

theorem residue_empty (D r U : Nat) (_hD : 0<D) (hU : U<r) :
    ¬ ∃ q, q≤U ∧ q%D=r := by
  rintro ⟨q,hq,hr⟩
  have he := Nat.mod_add_div q D
  omega

#print axioms partial_iff
#print axioms full_iff_bound_residue
#print axioms advance_iff_maxima
#print axioms sweep_full
#print axioms advance_max_invariant
#print axioms advance_max_downward
#print axioms residue_max
-- Computable maxima for a single predecessor and for a union of branches.
def IsMaximum (R : Nat → Prop) : Option Nat → Prop
| none => ∀ q, ¬ R q
| some m => R m ∧ ∀ q, R q → q≤m

def bestPartial (p t : Nat) : Option Nat :=
  if t≤p then some (p-t) else none

def bestFull (K p A t : Nat) : Option Nat :=
  if t≤p+A then
    let U := (p+A-t)/K
    let r := (p+A-t)%(K-1)
    if r≤U then some (r+(K-1)*((U-r)/(K-1))) else none
  else none

theorem bestPartial_correct (K p t : Nat) : IsMaximum (Partial K p t) (bestPartial p t) := by
  unfold bestPartial
  split
  · rename_i hle
    refine ⟨⟨0,by simp; omega⟩,?_⟩
    rintro q ⟨g,hg⟩
    omega
  · rename_i hn
    rintro q ⟨g,hg⟩
    omega

theorem bestFull_correct (K p A t : Nat) (hK : 2≤K) :
    IsMaximum (Full K p A t) (bestFull K p A t) := by
  have hK0 : 0<K := by omega
  have hD : 0<K-1 := by omega
  unfold bestFull
  split
  · rename_i hle
    dsimp only
    split
    · rename_i hrU
      let U := (p+A-t)/K
      let r := (p+A-t)%(K-1)
      have hr := Nat.mod_lt (p+A-t) hD
      obtain ⟨hMU,hMr,hMmax⟩ := residue_max (K-1) r U hD hr hrU
      refine ⟨(full_iff_bound_residue K p A t _ hK).mpr ⟨?_,hMr⟩,?_⟩
      · have hb := (Nat.le_div_iff_mul_le hK0).mp hMU
        rw [Nat.mul_comm] at hb
        dsimp [U,r] at hb
        omega
      · intro q hq
        obtain ⟨hb,hqr⟩ := (full_iff_bound_residue K p A t q hK).mp hq
        apply hMmax q ?_ hqr
        apply (Nat.le_div_iff_mul_le hK0).mpr
        rw [Nat.mul_comm]
        omega
    · rename_i hn
      intro q hq
      obtain ⟨hb,hqr⟩ := (full_iff_bound_residue K p A t q hK).mp hq
      have hqU : q≤(p+A-t)/K := by
        apply (Nat.le_div_iff_mul_le hK0).mpr
        rw [Nat.mul_comm]; omega
      exact residue_empty (K-1) ((p+A-t)%(K-1)) ((p+A-t)/K) hD (by omega) ⟨q,hqU,hqr⟩
  · rename_i hn
    rintro q ⟨g,hg⟩
    omega

def optMax : Option Nat → Option Nat → Option Nat
| none,b => b
| a,none => a
| some a,some b => some (max a b)

theorem optMax_correct (R Q : Nat→Prop) (a b : Option Nat)
    (ha : IsMaximum R a) (hb : IsMaximum Q b) :
    IsMaximum (fun q => R q ∨ Q q) (optMax a b) := by
  cases a with
  | none =>
    cases b with
    | none => exact fun q h => h.elim (ha q) (hb q)
    | some b =>
      refine ⟨Or.inr hb.1,fun q h => h.elim (fun h => False.elim (ha q h)) (hb.2 q)⟩
  | some a =>
    cases b with
    | none =>
      refine ⟨Or.inl ha.1,fun q h => h.elim (ha.2 q) (fun h => False.elim (hb q h))⟩
    | some b =>
      change (R (max a b) ∨ Q (max a b)) ∧ ∀ q,R q ∨ Q q → q≤max a b
      refine ⟨?_,?_⟩
      · by_cases h : a≤b
        · rw [Nat.max_eq_right h]; exact Or.inr hb.1
        · rw [Nat.max_eq_left (by omega)]; exact Or.inl ha.1
      · intro q h
        exact h.elim (fun hr => Nat.le_trans (ha.2 q hr) (Nat.le_max_left _ _))
          (fun hq => Nat.le_trans (hb.2 q hq) (Nat.le_max_right _ _))

-- Given the computed maximum, the entire new row is exactly its frontier.
theorem advance_representation (K : Nat) (S : Nat → Nat) (T : Nat) (P : Nat→Option Nat)
    (t k q : Nat) (m : Option Nat) (hK : 2≤K) (hS : ∀ j≤k, S j≤S k)
    (hV : ValidFrontier K S T P) (hM : IsMaximum (AdvanceMax K S P t k) m) :
    Advance K S (Frontier K S T P) t k q ↔
    ∃ b l, m=some b ∧ q≤b ∧ S k=T+t+q+(K-1)*l := by
  rw [advance_iff_maxima K S T P t k q hK hV]
  cases m with
  | none => simp; exact hM q
  | some b =>
    constructor
    · intro h
      obtain ⟨l,hl⟩ := advance_max_invariant K S T P t k q hK hS hV h
      exact ⟨b,l,rfl,hM.2 q h,hl⟩
    · rintro ⟨b',l,hb,hqb,hl⟩
      cases hb
      obtain ⟨lb,hlb⟩ := advance_max_invariant K S T P t k b hK hS hV hM.1
      have hmul : (K-1)*lb≤(K-1)*l := by omega
      have hle : lb≤l := Nat.le_of_mul_le_mul_left hmul (by omega)
      have he : b=q+(K-1)*(l-lb) := by rw [Nat.mul_sub_left_distrib]; omega
      have hB := hM.1
      rw [he] at hB
      exact advance_max_downward K S P t k q (l-lb) hB

#print axioms bestPartial_correct
#print axioms bestFull_correct
#print axioms optMax_correct
#print axioms advance_representation
end SameLane8
