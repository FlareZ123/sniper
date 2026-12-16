import Lean

namespace IdealReconstruct22
abbrev Pred := Nat → Prop

def incl (A B : Pred) := ∀ n, A n → B n
def eqs (A B : Pred) := ∀ n, A n ↔ B n
def add (A B : Pred) : Pred := fun n => ∃ a b, A a ∧ B b ∧ a + b = n
def closed (S : Pred) := S 0 ∧ ∀ a b, S a → S b → S (a+b)
def ideal (S I : Pred) := I 0 ∧ ∀ a b, I a → S b → I (a+b)
def divs (S I J : Pred) := ∃ K, ideal S K ∧ eqs (add I K) J
def adjoin (S : Pred) (x : Nat) : Pred := fun n => S n ∨ n=x
def principal (S : Pred) (x : Nat) : Pred := fun n => S n ∨ ∃ s, S s ∧ x+s=n

theorem eqs_eq {A B : Pred} (h : eqs A B) : A=B := funext fun n => propext (h n)
theorem add_comm (A B : Pred) : add A B = add B A := by
  apply eqs_eq; intro n; constructor
  · rintro ⟨a,b,ha,hb,h⟩; exact ⟨b,a,hb,ha,by omega⟩
  · rintro ⟨a,b,ha,hb,h⟩; exact ⟨b,a,hb,ha,by omega⟩
theorem add_assoc (A B C : Pred) : add (add A B) C = add A (add B C) := by
  apply eqs_eq; intro n; constructor
  · rintro ⟨ab,c,⟨a,b,ha,hb,hab⟩,hc,h⟩
    exact ⟨a,b+c,ha,⟨b,c,hb,hc,rfl⟩,by omega⟩
  · rintro ⟨a,bc,ha,⟨b,c,hb,hc,hbc⟩,h⟩
    exact ⟨a+b,c,⟨a,b,ha,hb,rfl⟩,hc,by omega⟩
theorem add_ideal {S I J : Pred} (hi : ideal S I) (hj : ideal S J) : ideal S (add I J) := by
  refine ⟨⟨0,0,hi.1,hj.1,rfl⟩, ?_⟩
  rintro a b ⟨x,y,hx,hy,hxy⟩ hb
  exact ⟨x,y+b,hx,hj.2 y b hy hb,by omega⟩
theorem ideal_contains {S I : Pred} (hi : ideal S I) : incl S I := by
  intro n hn; simpa using hi.2 0 n hi.1 hn
theorem ideal_identity {S I : Pred} (hs : S 0) (hi : ideal S I) : add I S=I := by
  apply eqs_eq; intro n; constructor
  · rintro ⟨a,b,ha,hb,rfl⟩; exact hi.2 a b ha hb
  · intro hn; exact ⟨n,0,hn,hs,by omega⟩
theorem divs_inclusion {S I J : Pred} (h : divs S I J) : incl I J := by
  rcases h with ⟨K,hK,he⟩; intro n hn
  exact (he n).mp ⟨n,0,hn,hK.1,by omega⟩
theorem principal_ideal {S : Pred} (hs : closed S) (x : Nat) : ideal S (principal S x) := by
  refine ⟨Or.inl hs.1,?_⟩; intro a b ha hb
  rcases ha with ha | ⟨s,hS,he⟩
  · exact Or.inl (hs.2 a b ha hb)
  · exact Or.inr ⟨s+b,hs.2 s b hS hb,by omega⟩

-- Adjoin the largest missing integer by a single divisibility step.
theorem largest_missing_step {S I : Pred} (hs : closed S) (hi : ideal S I)
    (x : Nat) (hx : ∀ n, x < n → I n) : add I (principal S x) = adjoin I x := by
  apply eqs_eq; intro n; constructor
  · rintro ⟨a,b,ha,hb,rfl⟩
    rcases hb with hb | ⟨s,hS,hb⟩
    · exact Or.inl (hi.2 a b ha hb)
    · by_cases h : a+s=0
      · exact Or.inr (by omega)
      · exact Or.inl (hx _ (by omega))
  · intro hn; rcases hn with h | rfl
    · exact ⟨n,0,h,Or.inl hs.1,by omega⟩
    · exact ⟨0,n,hi.1,Or.inr ⟨0,hs.1,by omega⟩,by omega⟩
theorem largest_missing_divisibility {S I : Pred} (hs : closed S) (hi : ideal S I)
    (x : Nat) (hx : ∀ n, x<n → I n) : divs S I (adjoin I x) := by
  exact ⟨principal S x,principal_ideal hs x,fun n => by rw [largest_missing_step hs hi x hx]⟩

-- Largest ideal omitting a gap, i.e. complement of the principal gap downset.
def forbidden (S : Pred) (x n : Nat) := ∃ s, S s ∧ 0<n ∧ n+s=x

theorem forbidden_gap {S : Pred} (hs : closed S) {x n : Nat} (hx : ¬S x)
    (h : forbidden S x n) : ¬ S n := by
  rintro hn; rcases h with ⟨s,hS,_,he⟩; exact hx (he ▸ hs.2 n s hn hS)
theorem complement_forbidden_ideal {S : Pred} (hs : closed S) (x : Nat) (hx : ¬S x) :
    ideal S (fun n => ¬ forbidden S x n) := by
  refine ⟨?_,?_⟩
  · rintro ⟨s,_,h,_⟩; omega
  · rintro a b ha hb ⟨t,ht,_,he⟩
    by_cases hz : a=0
    · have hbt : b+t=x := by omega
      exact hx (hbt ▸ hs.2 b t hb ht)
    · exact ha ⟨b+t,hs.2 b t hb ht,by omega,by omega⟩
theorem omission_forces {S I : Pred} (hi : ideal S I) {x n : Nat}
    (hx : ¬ I x) (h : forbidden S x n) : ¬ I n := by
  intro hn; rcases h with ⟨s,hs,_,he⟩; exact hx (he ▸ hi.2 n s hn hs)

-- Special high pseudo-Frobenius gap is an oversemigroup.
theorem adjoin_special_closed {S : Pred} (hs : closed S) (x : Nat)
    (hpf : ∀ s, 0<s → S s → S (x+s)) (h2 : S (x+x)) : closed (adjoin S x) := by
  refine ⟨Or.inl hs.1,?_⟩; intro a b ha hb
  rcases ha with ha | rfl <;> rcases hb with hb | rfl
  · exact Or.inl (hs.2 a b ha hb)
  · by_cases h : a=0
    · exact Or.inr (by omega)
    · exact Or.inl (by rw [Nat.add_comm]; exact hpf a (by omega) ha)
  · by_cases h : b=0
    · exact Or.inr (by omega)
    · exact Or.inl (hpf b (by omega) hb)
  · exact Or.inl h2

theorem multiples_closed {S : Pred} (hs : closed S) {m : Nat} (hm : S m) (k : Nat) : S (m*k) := by
  induction k with
  | zero => simpa using hs.1
  | succ k ih => simpa [Nat.mul_succ] using hs.2 (m*k) m ih hm

theorem last_multiple_gt_half {m F u r : Nat} (_hm : 0<m) (hu : m<=u)
    (h : F=u+r) (hr : r<m) : F<u+u := by omega

theorem all_above_iff_stable {S U I : Pred} (_hSU : incl S U) (hu : closed U)
    (hi : ideal S I) : divs S U I ↔ add I U=I := by
  constructor
  · rintro ⟨K,hK,he⟩
    have h : add U K=I := eqs_eq he
    rw [← h,add_comm (add U K) U,← add_assoc,ideal_identity hu.1 hu]
  · intro he
    exact ⟨I,hi,fun n => by rw [add_comm U I,he]⟩
theorem stable_iff_U_ideal {U I : Pred} (hu : closed U) (hi : I 0) :
    add I U=I ↔ ideal U I := by
  constructor
  · intro h; refine ⟨hi,?_⟩; intro a b ha hb
    have H : add I U (a+b) := ⟨a,b,ha,hb,rfl⟩
    rwa [h] at H
  · exact ideal_identity hu.1

theorem restrict_upper_order {S U I J : Pred} (hSU : incl S U) (hu : closed U)
    (_hi : ideal U I) (hj : ideal U J) : divs S I J ↔ divs U I J := by
  constructor
  · rintro ⟨K,hK,he⟩
    have hKU : ideal U (add K U) := by
      refine ⟨⟨0,0,hK.1,hu.1,rfl⟩,?_⟩
      rintro a b ⟨x,y,hx,hy,h⟩ hb
      exact ⟨x,y+b,hx,hu.2 y b hy hb,by omega⟩
    refine ⟨add K U,hKU,?_⟩
    intro n; rw [← add_assoc,eqs_eq he,ideal_identity hu.1 hj]
  · rintro ⟨K,hK,he⟩
    exact ⟨K,⟨hK.1,fun a b ha hb => hK.2 a b ha (hSU b hb)⟩,he⟩

-- Frobenius projection is the poset join with Q_F.
theorem stable_join {S Q I J : Pred} (hI : divs S I J) (hQ : add Q J=J) :
    divs S (add I Q) J := by
  rcases hI with ⟨K,hK,he⟩
  refine ⟨K,hK,?_⟩; intro n
  have h : add (add I Q) K = add Q (add I K) := by
    rw [add_comm I Q,add_assoc]
  rw [h,eqs_eq he,hQ]
theorem adjoin_fiber {I J : Pred} {x : Nat} (hI : ¬I x) (hJ : ¬J x)
    (h : adjoin I x=adjoin J x) : I=J := by
  apply eqs_eq; intro n; by_cases e : n=x
  · subst n; exact iff_of_false hI hJ
  · have H : adjoin I x n ↔ adjoin J x n := by rw [h]
    simpa [adjoin,e] using H

-- Ordinary semigroups: Q_x is not below the two-gap ideal {x,y}+S.
def ordinary (g : Nat) : Pred := fun n => n=0 ∨ g<n

theorem ordinary_rankone_separation {g x y : Nat}
    (hx : 0<x) (hy : 0<y) (hne : y≠x) (h2 : y≠x+x)
    (hs : x+y<=g) : ¬divs (ordinary g) (adjoin (ordinary g) x)
      (adjoin (adjoin (ordinary g) x) y) := by
  rintro ⟨K,hK,he⟩
  have subK : incl K (adjoin (adjoin (ordinary g) x) y) := by
    intro n hn; exact (he n).mp ⟨0,n,Or.inl (Or.inl rfl),hn,by omega⟩
  have Y : add (adjoin (ordinary g) x) K y := (he y).mpr (Or.inr rfl)
  have Ky : K y := by
    rcases Y with ⟨a,b,ha,hb,hab⟩
    rcases ha with ha | rfl
    · rcases ha with h | h
      · have hby : b=y := by omega
        exact hby ▸ hb
      · omega
    · rcases subK b hb with (h | h) | h
      · rcases h with h | h <;> omega
      · omega
      · omega
  have H := (he (x+y)).mp ⟨x,y,Or.inr rfl,Ky,rfl⟩
  rcases H with (h | h) | h
  · rcases h with h | h <;> omega
  · omega
  · omega

#print axioms largest_missing_divisibility
#print axioms forbidden_gap
#print axioms complement_forbidden_ideal
#print axioms omission_forces
#print axioms adjoin_special_closed
#print axioms multiples_closed
#print axioms last_multiple_gt_half
#print axioms all_above_iff_stable
#print axioms stable_iff_U_ideal
#print axioms restrict_upper_order
#print axioms stable_join
#print axioms adjoin_fiber
#print axioms ordinary_rankone_separation
end IdealReconstruct22
