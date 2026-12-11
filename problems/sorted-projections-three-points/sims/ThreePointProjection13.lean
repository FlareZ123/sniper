import Std

namespace ThreePointProjection13

-- The exact six permutations of a scalar triple.  No distinctness assumption.
inductive Perm3 where
  | id | rot | rot2 | swap12 | swap23 | swap13
  deriving DecidableEq, Repr

def even : Perm3 -> Bool
  | .id | .rot | .rot2 => true
  | _ => false

def act3 (p : Perm3) (a b c : Rat) : Prod Rat (Prod Rat Rat) :=
  match p with
  | .id => (a,b,c)
  | .rot => (b,c,a)
  | .rot2 => (c,a,b)
  | .swap12 => (b,a,c)
  | .swap23 => (a,c,b)
  | .swap13 => (c,b,a)

-- Coordinates for a centered triple (a,b,-a-b).
def act (p : Perm3) (a b : Rat) : Prod Rat Rat :=
  match p with
  | .id => (a,b)
  | .rot => (b,-a-b)
  | .rot2 => (-a-b,a)
  | .swap12 => (b,a)
  | .swap23 => (a,-a-b)
  | .swap13 => (-a-b,b)

def norm (a b : Rat) : Rat := a*a+a*b+b*b

theorem centered_permutation (p : Perm3) (a b : Rat) :
    act3 p a b (-a-b) = ((act p a b).1,(act p a b).2,-(act p a b).1-(act p a b).2) := by
  cases p <;> simp [act3,act] <;> grind

theorem norm_invariant (p : Perm3) (a b : Rat) :
    norm (act p a b).1 (act p a b).2 = norm a b := by
  cases p <;> simp [norm,act] <;> grind

theorem same_parity_distinct (p q : Perm3) (a b : Rat)
    (hpq : p != q) (he : even p = even q)
    (h : act p a b = act q a b) : a = 0 /\ b = 0 := by
  cases p <;> cases q <;> simp [even,act] at hpq he h <;> grind

-- A difference between opposite parity permutations imposes exactly one
-- nontrivial homogeneous linear equation on centered coordinates.
theorem opposite_parity_line (p q : Perm3) (he : even p != even q) :
    exists A B : Rat, (A != 0 \/ B != 0) /\
      forall a b : Rat, act p a b = act q a b <-> A*a+B*b=0 := by
  cases p <;> cases q <;> simp_all [even,act] <;>
    first
    | exact by refine Exists.intro 1 (Exists.intro (-1) ?_); constructor; decide; intro a b; grind
    | exact by refine Exists.intro 2 (Exists.intro 1 ?_); constructor; decide; intro a b; grind
    | exact by refine Exists.intro 1 (Exists.intro 2 ?_); constructor; decide; intro a b; grind

-- Rational split form: two centered triples become a 2 by 2 matrix.
structure Mat2 where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  deriving DecidableEq, Repr

def det (M : Mat2) : Rat := M.a*M.d-M.b*M.c

def split (x y u v : Rat) : Mat2 :=
  {a := x-u, b := y-v, c := -(x+u+2*(y+v)), d := 2*(x+u)+y+v}

theorem split_det (x y u v : Rat) :
    det (split x y u v)=2*(norm x y-norm u v) := by
  simp [split,det,norm]; grind

theorem split_injective (x y u v x' y' u' v' : Rat)
    (h : split x y u v = split x' y' u' v') :
    x=x' /\ y=y' /\ u=u' /\ v=v' := by
  simp [split] at h
  grind

def outer (a b c d : Rat) : Mat2 := {a:=a*c,b:=a*d,c:=b*c,d:=b*d}
def addM (M N : Mat2) : Mat2 := {a:=M.a+N.a,b:=M.b+N.b,c:=M.c+N.c,d:=M.d+N.d}

theorem rank_one_ruling_identity (a b c d e f g h : Rat) :
    det (addM (outer a b c d) (outer e f g h)) = (a*f-b*e)*(c*h-d*g) := by
  simp [det,addM,outer]; grind

-- The only parity obstruction to pairing is the six-color 3D block.
-- At basis directions its even matrices are [[x,y],[0,0]],
-- [[0,0],[z,w]], [[u,v],[u,v]].  Odd directions are (1,1,1),
-- (1,1,2), (1,2,1) and enforce second column zero, first column
-- zero, and equality of the columns respectively.
theorem six_color_block (x y z w u v : Rat)
    (h1 : y+v=0) (h2 : w+v=0)
    (h3 : x+2*u=0) (h4 : z+2*u=0)
    (h5 : x-y+u-v=0) (h6 : 2*(z-w)+u-v=0) :
    x=0 /\ y=0 /\ z=0 /\ w=0 /\ u=0 /\ v=0 := by grind

-- An equivalent six-permutation block directly in the centered-triple
-- representation.  This is the witness used by the rank proof.
def lin3 (r s t : Rat) (u v w : Prod Rat Rat) : Prod Rat Rat :=
  (r*u.1+s*v.1+t*w.1,r*u.2+s*v.2+t*w.2)

theorem direct_six_permutation_block (a b c d e f : Rat)
    (h4 : lin3 1 1 1 (act .id a b) (act .rot c d) (act .rot2 e f) =
      act .swap12 (lin3 1 1 1 (a,b) (c,d) (e,f)).1 (lin3 1 1 1 (a,b) (c,d) (e,f)).2)
    (h5 : lin3 1 1 2 (act .id a b) (act .rot c d) (act .rot2 e f) =
      act .swap23 (lin3 1 1 2 (a,b) (c,d) (e,f)).1 (lin3 1 1 2 (a,b) (c,d) (e,f)).2)
    (h6 : lin3 1 2 1 (act .id a b) (act .rot c d) (act .rot2 e f) =
      act .swap13 (lin3 1 2 1 (a,b) (c,d) (e,f)).1 (lin3 1 2 1 (a,b) (c,d) (e,f)).2) :
    a=0 /\ b=0 /\ c=0 /\ d=0 /\ e=0 /\ f=0 := by
  simp [lin3,act] at h4 h5 h6
  grind

-- The multiset semantics: equality of unordered triples, including ties,
-- means precisely one of the six permutations, not an ordered equality or
-- an assertion about sets that discards multiplicities.
def permList {T : Type} (p : Perm3) (a b c : T) : List T :=
  match p with
  | .id => [a,b,c]
  | .rot => [b,c,a]
  | .rot2 => [c,a,b]
  | .swap12 => [b,a,c]
  | .swap23 => [a,c,b]
  | .swap13 => [c,b,a]

theorem pair_permutation {T : Type} (a b x y : T) (h : List.Perm [a,b] [x,y]) :
    (a=x /\ b=y) \/ (a=y /\ b=x) := by
  have ha : a = x \/ a = y := by simpa using h.mem_iff.mp (show a ∈ [a,b] by simp)
  rcases ha with ha | ha
  · subst x
    have hb := List.Perm.cons_inv h
    have hb' : b=y := by simpa using hb.mem_iff.mp (show b ∈ [b] by simp)
    exact Or.inl ⟨rfl,hb'⟩
  · subst y
    have h' : List.Perm [a,b] [a,x] := h.trans (List.Perm.swap a x [])
    have hb := List.Perm.cons_inv h'
    have hb' : b=x := by simpa using hb.mem_iff.mp (show b ∈ [b] by simp)
    exact Or.inr ⟨rfl,hb'⟩

theorem triple_permutation_iff {T : Type} (a b c x y z : T) :
    List.Perm [a,b,c] [x,y,z] <-> exists p : Perm3, [x,y,z] = permList p a b c := by
  constructor
  · intro h
    have ha : a=x \/ a=y \/ a=z := by simpa using h.mem_iff.mp (show a ∈ [a,b,c] by simp)
    rcases ha with ha | ha | ha
    · subst x
      rcases pair_permutation b c y z (List.Perm.cons_inv h) with h' | h'
      · exact ⟨.id,by simp [permList,h'.1,h'.2]⟩
      · exact ⟨.swap23,by simp [permList,h'.1,h'.2]⟩
    · subst y
      have h' : List.Perm [a,b,c] [a,x,z] := h.trans (List.Perm.swap a x [z])
      rcases pair_permutation b c x z (List.Perm.cons_inv h') with hb | hb
      · exact ⟨.swap12,by simp [permList,hb.1,hb.2]⟩
      · exact ⟨.rot2,by simp [permList,hb.1,hb.2]⟩
    · subst z
      have h' : List.Perm [a,b,c] [a,x,y] := h.trans ((List.Perm.cons x (List.Perm.swap a y [])).trans (List.Perm.swap a x [y]))
      rcases pair_permutation b c x y (List.Perm.cons_inv h') with hb | hb
      · exact ⟨.rot,by simp [permList,hb.1,hb.2]⟩
      · exact ⟨.swap13,by simp [permList,hb.1,hb.2]⟩
  · rintro ⟨p,h⟩
    rw [h]
    cases p <;> simp only [permList]
    · exact List.Perm.refl _
    · exact (List.Perm.swap b a [c]).trans (List.Perm.cons b (List.Perm.swap c a []))
    · exact (List.Perm.cons a (List.Perm.swap c b [])).trans (List.Perm.swap c a [b])
    · exact List.Perm.swap b a [c]
    · exact List.Perm.cons a (List.Perm.swap c b [])
    · exact (List.Perm.swap b a [c]).trans ((List.Perm.cons b (List.Perm.swap c a [])).trans (List.Perm.swap c b [a]))

-- Counts of cross-label pairs for three types in a balanced even class.
theorem balanced_even_pairing (a b c : Nat)
    (ha : a <= b+c) (hb : b <= a+c) (hc : c <= a+b)
    (he : (a+b+c)%2=0) :
    exists ab ac bc : Nat, ab+ac=a /\ ab+bc=b /\ ac+bc=c := by
  refine Exists.intro ((a+b-c)/2) (Exists.intro ((a+c-b)/2) (Exists.intro ((b+c-a)/2) ?_))
  omega

-- Odd balanced totals require all three colors; removing one of each
-- leaves a balanced even total, which is exactly the special block.
theorem balanced_odd_remove_three (a b c : Nat)
    (ha : a <= b+c) (hb : b <= a+c) (hc : c <= a+b)
    (ho : (a+b+c)%2=1) :
    0<a /\ 0<b /\ 0<c /\
    a-1 <= (b-1)+(c-1) /\ b-1 <= (a-1)+(c-1) /\
    c-1 <= (a-1)+(b-1) /\ ((a-1)+(b-1)+(c-1))%2=0 := by omega

-- A complete within-parity pairing plan.  Leftover vertices are all one
-- label and their number equals max(dominance defect,total parity).
def defect (a b c : Nat) : Nat := 2 * max a (max b c) - (a+b+c)
def remainder (a b c : Nat) : Nat := max (defect a b c) ((a+b+c)%2)

theorem one_parity_plan (a b c : Nat) :
    exists ab ac bc ra rb rc : Nat,
      ab+ac+ra=a /\ ab+bc+rb=b /\ ac+bc+rc=c /\
      (ra=0 \/ (rb=0 /\ rc=0)) /\ (rb=0 \/ rc=0) /\
      ra+rb+rc=remainder a b c := by
  by_cases ha : b+c <= a
  · refine Exists.intro b (Exists.intro c (Exists.intro 0 (Exists.intro (a-b-c) (Exists.intro 0 (Exists.intro 0 ?_)))))
    have hmax : max a (max b c) = a := by omega
    simp [remainder,defect,hmax]
    omega
  by_cases hb : a+c <= b
  · refine Exists.intro a (Exists.intro 0 (Exists.intro c (Exists.intro 0 (Exists.intro (b-a-c) (Exists.intro 0 ?_)))))
    have hmax : max a (max b c) = b := by omega
    simp [remainder,defect,hmax]
    omega
  by_cases hc : a+b <= c
  · refine Exists.intro 0 (Exists.intro a (Exists.intro b (Exists.intro 0 (Exists.intro 0 (Exists.intro (c-a-b) ?_)))))
    have hmax : max a (max b c) = c := by omega
    simp [remainder,defect,hmax]
    omega
  have hd : defect a b c = 0 := by unfold defect; omega
  by_cases he : (a+b+c)%2=0
  · obtain ⟨ab,ac,bc,h1,h2,h3⟩ := balanced_even_pairing a b c (by omega) (by omega) (by omega) he
    exact ⟨ab,ac,bc,0,0,0,by simp [h1,h2,h3,remainder,hd,he]⟩
  · have ho : (a+b+c)%2=1 := by omega
    obtain ⟨ab,ac,bc,h1,h2,h3⟩ := balanced_even_pairing (a-1) b c (by omega) (by omega) (by omega) (by omega)
    refine ⟨ab,ac,bc,1,0,0,?_⟩
    simp [h1,h2,h3,remainder,hd,ho]
    omega

-- The number of dimensions left by a pair specialization: cross-parity
-- pairs cost one; leftover same-label pairs cost two.  If re and ro
-- have equal parity, the remainder is even.
theorem pairing_nullity (re ro : Nat) (hpar : re%2=ro%2) :
    min re ro + 2*((max re ro-min re ro)/2) = max re ro := by omega

-- For a pattern with a dominant label in a parity class of total E,
-- the space of globally equal triples starts at 2k dimensions, and
-- receives at most 2*(E-m)+(2k-E) independent scalar constraints.
theorem dominant_lower_nullity (k E m : Nat)
    (hE : E<=2*k) (hm : m<=E) (hdom : E<=2*m) :
    2*k-(2*(E-m)+(2*k-E)) = 2*m-E := by omega

-- If at least one class has positive defect, parity remainders cost
-- exactly the maximum defect, because both totals have the same parity.
theorem dominant_pair_cost (de do' pe po : Nat)
    (hpe : pe<2) (hpo : po=pe) (hdom : 0<max de do') :
    max (max de pe) (max do' po)=max de do' := by omega

end ThreePointProjection13

#print axioms ThreePointProjection13.centered_permutation
#print axioms ThreePointProjection13.norm_invariant
#print axioms ThreePointProjection13.same_parity_distinct
#print axioms ThreePointProjection13.opposite_parity_line
#print axioms ThreePointProjection13.split_det
#print axioms ThreePointProjection13.split_injective
#print axioms ThreePointProjection13.rank_one_ruling_identity
#print axioms ThreePointProjection13.six_color_block
#print axioms ThreePointProjection13.balanced_even_pairing
#print axioms ThreePointProjection13.balanced_odd_remove_three
#print axioms ThreePointProjection13.one_parity_plan
#print axioms ThreePointProjection13.pairing_nullity
#print axioms ThreePointProjection13.dominant_lower_nullity
#print axioms ThreePointProjection13.dominant_pair_cost

#print axioms ThreePointProjection13.direct_six_permutation_block
#print axioms ThreePointProjection13.pair_permutation
#print axioms ThreePointProjection13.triple_permutation_iff
