import TwoFatReflect91
open Lean.Grind
namespace TwoFat91
variable {F : Type} [Field F] [IsCharP F 2]
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false

-- Literal unsigned determinant of a principal submatrix in characteristic two.
def insertEverywhere (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b :: bs => (a :: b :: bs) :: (insertEverywhere a bs).map (b :: ·)
def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | a :: as => (permutations as).flatMap (insertEverywhere a)
def entry (d e : Nat → F) (i j : Nat) : F :=
  if i < j then d (j-i) ^ (2^i)
  else if j < i then e (i-j) ^ (2^j)
  else 0
def detOn (d e : Nat → F) (is : List Nat) : F :=
  ((permutations is).map (fun js => (is.zipWith (entry d e) js).prod)).sum

def seq (a v x : F) : Nat → F
| 1 => 1
| 2 => a
| 3 => v
| 4 => x
| _ => 0

def minor (a b v w x y : F) (is : List Nat) : F := detOn (seq a v x) (seq b w y) is

def weight (is : List Nat) : Nat := (is.map (fun i => 2^i)).sum

def MinorLaw (l s d a b v w x y : F) : Prop :=
  ∀ is : List Nat, is.Nodup → (∀ i ∈ is, i < 5) → minor a b v w x y is = leads l s d (weight is)

theorem lead5 (l s d : F) : leads l s d 5 = s := by simp [leads]; grind
theorem lead7 (l s d : F) : leads l s d 7 = r s d := by simp [leads,r]; grind

structure MinorEqs (l s d a b v w x y : F) : Prop where
  hab : a*b = s
  hasum : a+b = r s d
  hvw : v*w = leads l s d 9
  hH : a^2*w+b^2*v = leads l s d 11
  hK : a*w+b*v = leads l s d 13
  h15 : 1+s^3+leads l s d 9+(v+w)+s*r s d+((r s d)^2+s)*leads l s d 13+r s d*s*(v+w) = leads l s d 15
  hxy : x*y = leads l s d 17
  hN : v^2*y+w^2*x = leads l s d 19
  hT : a^5*y+b^5*x = leads l s d 21
  hR : v*y+w*x = leads l s d 25
  h31 : minor a b v w x y [0,1,2,3,4] = leads l s d 31

private theorem extract02 (a b v w x y : F) : minor a b v w x y [0,2] = a*b := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract012 (a b v w x y : F) : minor a b v w x y [0,1,2] = a+b := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract03 (a b v w x y : F) : minor a b v w x y [0,3] = v*w := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract013 (a b v w x y : F) : minor a b v w x y [0,1,3] = a^2*w+b^2*v := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract023 (a b v w x y : F) : minor a b v w x y [0,2,3] = a*w+b*v := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract0123 (a b v w x y : F) : minor a b v w x y [0,1,2,3] =
  1+(a*b)^3+v*w+(v+w)+(a*b)*(a+b)+((a+b)^2+a*b)*(a*w+b*v)+(a+b)*(a*b)*(v+w) := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract04 (a b v w x y : F) : minor a b v w x y [0,4] = x*y := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract014 (a b v w x y : F) : minor a b v w x y [0,1,4] = v^2*y+w^2*x := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract024 (a b v w x y : F) : minor a b v w x y [0,2,4] = a^5*y+b^5*x := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind
private theorem extract034 (a b v w x y : F) : minor a b v w x y [0,3,4] = v*y+w*x := by
  simp [minor,detOn,permutations,insertEverywhere,entry,seq,List.prod_cons,List.sum_cons]; grind

theorem extract (l s d a b v w x y : F) (H : MinorLaw l s d a b v w x y) : MinorEqs l s d a b v w x y := by
  have h5 := H [0,2] (by decide) (by decide)
  have h7 := H [0,1,2] (by decide) (by decide)
  have h9 := H [0,3] (by decide) (by decide)
  have h11 := H [0,1,3] (by decide) (by decide)
  have h13 := H [0,2,3] (by decide) (by decide)
  have h15 := H [0,1,2,3] (by decide) (by decide)
  have h17 := H [0,4] (by decide) (by decide)
  have h19 := H [0,1,4] (by decide) (by decide)
  have h21 := H [0,2,4] (by decide) (by decide)
  have h25 := H [0,3,4] (by decide) (by decide)
  have h31 := H [0,1,2,3,4] (by decide) (by decide)
  rw [extract02] at h5
  change a*b = leads l s d 5 at h5
  rw [lead5] at h5
  rw [extract012] at h7
  change a+b = leads l s d 7 at h7
  rw [lead7] at h7
  rw [extract03] at h9
  change v*w = leads l s d 9 at h9
  rw [extract013] at h11
  change a^2*w+b^2*v = leads l s d 11 at h11
  rw [extract023] at h13
  change a*w+b*v = leads l s d 13 at h13
  rw [extract0123] at h15
  change _ = leads l s d 15 at h15
  rw [h13,h9,h7,h5] at h15
  rw [extract04] at h17
  change x*y = leads l s d 17 at h17
  rw [extract014] at h19
  change v^2*y+w^2*x = leads l s d 19 at h19
  rw [extract024] at h21
  change a^5*y+b^5*x = leads l s d 21 at h21
  rw [extract034] at h25
  change v*y+w*x = leads l s d 25 at h25
  exact ⟨h5,h7,h9,h11,h13,h15,h17,h19,h21,h25,h31⟩

-- Identities with names for the leading coefficients, to avoid expanding their
-- recurrences during ring normalization.
theorem constraints (s r G H K M N T R h15 a b v w x y : F)
  (hab : a*b=s) (hr : a+b=r) (hG : v*w=G) (hH : a^2*w+b^2*v=H) (hK : a*w+b*v=K)
  (hd : 1+s^3+G+(v+w)+s*r+(r^2+s)*K+r*s*(v+w)=h15)
  (hm : x*y=M) (hn : v^2*y+w^2*x=N) (ht : a^5*y+b^5*x=T) (hrr : v*y+w*x=R) :
  let Fn := H+r*K
  let Jn := s*N+Fn*R
  let U := r^4+r^2*s+s^2
  K^2*s+r*Fn*K+Fn^2+r^2*G*s=0 ∧
  (1+s^3+G+s*r+(r^2+s)*K+h15)*s+(1+r*s)*Fn=0 ∧
  Fn*T*s*G+U*(r*R*s^2*G+K*Jn*s)+r^3*Fn*Jn*s=0 ∧
  R^2*s^2*G+Fn*Jn*R+Jn^2+Fn^2*M*G=0 := by
  subst s; subst r; subst G; subst H; subst K; subst M; subst N; subst T; subst R; subst h15
  dsimp
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind (ringSteps := 1000000)
  · grind (ringSteps := 1000000)

theorem consequences (l s d a b v w x y : F) (H : MinorEqs l s d a b v w x y) : C l s d = 0 ∧ D l s d = 0 ∧ L l s d = 0 ∧ Q l s d = 0 := by
  exact constraints s (r s d) (leads l s d 9) (leads l s d 11) (leads l s d 13) (leads l s d 17) (leads l s d 19) (leads l s d 21) (leads l s d 25) (leads l s d 15) a b v w x y H.hab H.hasum H.hvw H.hH H.hK H.h15 H.hxy H.hN H.hT H.hR
#print axioms extract
#print axioms consequences
end TwoFat91
