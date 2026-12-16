import Std
namespace EarInjective51

/-- Item [i,i+t] is a vertex when t=0, an edge when t=1.
    Old endpoints are excluded from the new vertex set, and all ear edges
    are included. The two width restrictions also exclude negative lengths. -/
abbrev Valid (L t i : Nat) : Prop := t <= 1 /\ 0 < i+t /\ i < L /\ i+t <= L

def mid (m i t : Nat) : Nat := max (i-m) (m-(i+t))
def fromOld (A B L i t : Nat) : Nat := min (A+i) (B+L-i-t)
def oldMid (m L a b : Nat) : Nat := min (m+a) (L-m+b)

theorem edge_from_endpoint_min (A B L i : Nat) (hi : i < L) :
    min (fromOld A B L i 0) (fromOld A B L (i+1) 0) = fromOld A B L i 1 := by
  unfold fromOld
  omega

theorem edge_mid_from_endpoints (m i : Nat) :
    min (mid m i 0) (mid m (i+1) 0) = mid m i 1 := by
  unfold mid
  omega

theorem mirror (m i j t : Nat) (ht : t <= 1) (hij : i < j)
    (heq : mid m i t = mid m j t) : i+j+t = 2*m := by
  unfold mid at heq
  omega

theorem new_new (L m t A B i j : Nat) (hab : B < A) (hm : L <= 2*m)
    (hi : Valid L t i) (hj : Valid L t j) (hij : i < j)
    (heq : mid m i t = mid m j t) :
    fromOld A B L j t < fromOld A B L i t := by
  have h := mirror m i j t hi.1 hij heq
  rcases hi with ⟨hit,h1,h2,h3⟩
  rcases hj with ⟨hjt,h4,h5,h6⟩
  unfold fromOld
  omega

theorem mid_bound (L m t i : Nat) (hm : 2*m = L ∨ 2*m = L+1)
    (hi : Valid L t i) :
    mid m i t < min m (L-m) ∨
    (2*m = L+1 ∧ i+t = 1 ∧ mid m i t = L-m) := by
  rcases hi with ⟨ht,h1,h2,h3⟩
  unfold mid
  omega

theorem new_old (L m t i A B a b d : Nat)
    (hL : 2 <= L) (hm : 2*m = L ∨ 2*m = L+1)
    (hi : Valid L t i) (hab : B < A) (hd : d <= B+b) :
    mid m i t = oldMid m L a b -> d < fromOld A B L i t := by
  intro heq
  rcases mid_bound L m t i hm hi with hlt | ⟨hm', hit, hh⟩
  · unfold oldMid at heq; omega
  · unfold oldMid at heq
    unfold fromOld
    rcases hi with ⟨ht,h1,h2,h3⟩
    omega

/-- The two-coordinate extension theorem. X is an arbitrary type of old
    items (all vertices or all edges), R is any old landmark index type.
    d is the original old-item signature; u and v are its two endpoint
    distance functions, A and B the old markers' distances to endpoints.
    The hypothesis tri is the ordinary triangle inequality to the nearer
    endpoint. The caller must establish the exact ear distance formulas. -/
def Item (X : Type) (L t : Nat) := Sum X {i : Nat // Valid L t i}

def middleCode {X : Type} {L t : Nat} (m : Nat) (u v : X -> Nat) : Item X L t -> Nat
  | .inl x => oldMid m L (u x) (v x)
  | .inr i => mid m i.val t

def landmarkCode {X R : Type} {L t : Nat} (d : R -> X -> Nat) (A B : R -> Nat)
    (r : R) : Item X L t -> Nat
  | .inl x => d r x
  | .inr i => fromOld (A r) (B r) L i.val t

theorem extend_injective {X R : Type} (L m t : Nat)
    (hL : 2 <= L) (hm : 2*m = L ∨ 2*m = L+1)
    (d : R -> X -> Nat) (u v : X -> Nat) (A B : R -> Nat) (r0 : R)
    (orient : B r0 < A r0)
    (tri : forall x, d r0 x <= B r0 + v x)
    (oldResolving : forall x y, (forall r, d r x = d r y) -> x=y)
    (x y : Item X L t)
    (he : middleCode m u v x = middleCode m u v y)
    (hs : forall r, landmarkCode d A B r x = landmarkCode d A B r y) :
    x = y := by
  cases x with
  | inl x =>
    cases y with
    | inl y =>
      have h := oldResolving x y (fun r => hs r)
      rw [h]
    | inr j =>
      have h := new_old L m t j.val (A r0) (B r0) (u x) (v x) (d r0 x)
        hL hm j.property orient (tri x) he.symm
      have hh := hs r0
      change d r0 x = fromOld (A r0) (B r0) L j.val t at hh
      omega
  | inr i =>
    cases y with
    | inl y =>
      have h := new_old L m t i.val (A r0) (B r0) (u y) (v y) (d r0 y)
        hL hm i.property orient (tri y) he
      have hh := hs r0
      change fromOld (A r0) (B r0) L i.val t = d r0 y at hh
      omega
    | inr j =>
      change mid m i.val t = mid m j.val t at he
      have hh := hs r0
      change fromOld (A r0) (B r0) L i.val t = fromOld (A r0) (B r0) L j.val t at hh
      have hle : L <= 2*m := by omega
      rcases Nat.lt_trichotomy i.val j.val with hlt | heq | hgt
      · have h := new_new L m t (A r0) (B r0) i.val j.val orient hle i.property j.property hlt he
        omega
      · have h : i = j := Subtype.ext heq
        rw [h]
      · have h := new_new L m t (A r0) (B r0) j.val i.val orient hle j.property i.property hgt he.symm
        omega

#print axioms edge_from_endpoint_min
#print axioms edge_mid_from_endpoints
#print axioms mirror
#print axioms new_new
#print axioms mid_bound
#print axioms new_old
#print axioms extend_injective

end EarInjective51
