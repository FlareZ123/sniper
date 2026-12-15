import Std

/-! Finite support endgame for the six-primary scalar-C3 argument.
The Fourier/residue input is expressed as `NoOverlap`: every cover containing
one foreign private triple must leave that triple entirely private.
Normalize the two gap primes to bits 0,1 and the two distinct omitted foreign
coordinates to bits 2,3. The other foreign coordinates are bits 4,5.
This file does not formalize the graph/Fourier bridge. -/
namespace ForeignTriple50

abbrev Mask := Fin 64

abbrev cover (r a b : Mask) : Prop := (r.val ||| a.val ||| b.val) = 63

def overlap (r a b : Mask) : Nat := r.val &&& (a.val ||| b.val)

def NoOverlap (F : Mask -> Prop) (r : Mask) : Prop :=
  forall a b : Mask, F a -> F b -> cover r a b -> overlap r a b = 0

abbrev Has (m : Mask) (bit : Nat) : Prop := m.val &&& bit = bit

def count (m : Mask) : Nat :=
  ((List.range 6).filter (fun k => m.val.testBit k)).length

def p0 (b : Bool) : Mask := if b then 5 else 1
def q0 (b : Bool) : Mask := if b then 6 else 2
def p1 (b : Bool) : Mask := if b then 9 else 1
def q1 (b : Bool) : Mask := if b then 10 else 2

-- At least one of the two gap-prime witnesses contains the omitted foreign
-- coordinate on each sheet. Cross-attachments would shrink a private triple.
theorem orientationBits : forall a b c d : Bool,
    (a = true \/ b = true) -> (c = true \/ d = true) ->
    Not (a = true /\ d = true) -> Not (b = true /\ c = true) ->
    ((a = true /\ c = true /\ b = false /\ d = false) \/
     (b = true /\ d = true /\ a = false /\ c = false)) := by decide

theorem attachmentOrientation (F : Mask -> Prop)
    (h : NoOverlap F 52) (a b c d : Bool)
    (h0 : a = true \/ b = true) (h1 : c = true \/ d = true)
    (hp0 : F (p0 a)) (hq0 : F (q0 b))
    (hp1 : F (p1 c)) (hq1 : F (q1 d)) :
    ((a = true /\ c = true /\ b = false /\ d = false) \/
     (b = true /\ d = true /\ a = false /\ c = false)) := by
  apply orientationBits a b c d h0 h1
  · intro hn
    have h5 : F 5 := by simpa [p0, hn.1] using hp0
    have h10 : F 10 := by simpa [q1, hn.2] using hq1
    have z := h 5 10 h5 h10 (by decide)
    exact (by decide : Not (overlap 52 5 10 = 0)) z
  · intro hn
    have h6 : F 6 := by simpa [q0, hn.1] using hq0
    have h9 : F 9 := by simpa [p1, hn.2] using hp1
    have z := h 6 9 h6 h9 (by decide)
    exact (by decide : Not (overlap 52 6 9 = 0)) z

-- The exact literal mask gates; every quantified object is a 6-bit mask.
theorem qCover0 : forall m : Mask, Has m 2 -> cover 56 5 m := by decide
theorem qCover1 : forall m : Mask, Has m 2 -> cover 52 9 m := by decide
theorem pCover0 : forall m : Mask, Has m 1 -> cover 56 6 m := by decide
theorem pCover1 : forall m : Mask, Has m 1 -> cover 52 10 m := by decide

theorem qCases0 : forall m : Mask,
    Has m 2 -> Not (Has m 1) -> overlap 56 5 m = 0 -> m = 2 \/ m = 6 := by decide
theorem qCases1 : forall m : Mask,
    Has m 2 -> Not (Has m 1) -> overlap 52 9 m = 0 -> m = 2 \/ m = 10 := by decide
theorem pCases0 : forall m : Mask,
    Has m 1 -> Not (Has m 2) -> overlap 56 6 m = 0 -> m = 1 \/ m = 5 := by decide
theorem pCases1 : forall m : Mask,
    Has m 1 -> Not (Has m 2) -> overlap 52 10 m = 0 -> m = 1 \/ m = 9 := by decide

def NoPQ (F : Mask -> Prop) : Prop := forall m : Mask, F m -> Not (Has m 1 /\ Has m 2)

theorem isolateQ0 (F : Mask -> Prop) (ho : NoOverlap F 56) (hn : NoPQ F)
    (h5 : F 5) (h9 : F 9) : forall m, F m -> Has m 2 -> m = 2 := by
  intro m hm hq
  have hp : Not (Has m 1) := fun h => hn m hm (And.intro h hq)
  have z := ho 5 m h5 hm (qCover0 m hq)
  rcases qCases0 m hq hp z with he | he
  · exact he
  · have h6 : F 6 := he ▸ hm
    have bad := ho 9 6 h9 h6 (by decide)
    exact False.elim ((by decide : Not (overlap 56 9 6 = 0)) bad)

theorem isolateQ1 (F : Mask -> Prop) (ho : NoOverlap F 52) (hn : NoPQ F)
    (h5 : F 5) (h9 : F 9) : forall m, F m -> Has m 2 -> m = 2 := by
  intro m hm hq
  have hp : Not (Has m 1) := fun h => hn m hm (And.intro h hq)
  have z := ho 9 m h9 hm (qCover1 m hq)
  rcases qCases1 m hq hp z with he | he
  · exact he
  · have h10 : F 10 := he ▸ hm
    have bad := ho 5 10 h5 h10 (by decide)
    exact False.elim ((by decide : Not (overlap 52 5 10 = 0)) bad)

theorem isolateP0 (F : Mask -> Prop) (ho : NoOverlap F 56) (hn : NoPQ F)
    (h6 : F 6) (h10 : F 10) : forall m, F m -> Has m 1 -> m = 1 := by
  intro m hm hp
  have hq : Not (Has m 2) := fun h => hn m hm (And.intro hp h)
  have z := ho 6 m h6 hm (pCover0 m hp)
  rcases pCases0 m hp hq z with he | he
  · exact he
  · have h5 : F 5 := he ▸ hm
    have bad := ho 10 5 h10 h5 (by decide)
    exact False.elim ((by decide : Not (overlap 56 10 5 = 0)) bad)

theorem isolateP1 (F : Mask -> Prop) (ho : NoOverlap F 52) (hn : NoPQ F)
    (h6 : F 6) (h10 : F 10) : forall m, F m -> Has m 1 -> m = 1 := by
  intro m hm hp
  have hq : Not (Has m 2) := fun h => hn m hm (And.intro hp h)
  have z := ho 10 m h10 hm (pCover1 m hp)
  rcases pCases1 m hp hq z with he | he
  · exact he
  · have h9 : F 9 := he ▸ hm
    have bad := ho 6 9 h6 h9 (by decide)
    exact False.elim ((by decide : Not (overlap 52 6 9 = 0)) bad)

-- If q is isolated, no two <=3 masks can cover the complement of p;
-- the symmetric statement holds after exchanging p and q.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem missingPHasQ : forall a b : Mask,
    a.val ||| b.val = 62 -> Has a 2 \/ Has b 2 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem missingQHasP : forall a b : Mask,
    a.val ||| b.val = 61 -> Has a 1 \/ Has b 1 := by decide

theorem qWithSmall : forall m : Mask, count m <= 3 ->
    Not (2 ||| m.val = 62) /\ Not (m.val ||| 2 = 62) := by decide
theorem pWithSmall : forall m : Mask, count m <= 3 ->
    Not (1 ||| m.val = 61) /\ Not (m.val ||| 1 = 61) := by decide

def Isolated (F : Mask -> Prop) (bit : Nat) (singleton : Mask) : Prop :=
  forall m : Mask, F m -> Has m bit -> m = singleton

def Small (F : Mask -> Prop) : Prop := forall m : Mask, F m -> count m <= 3

def MissingCover (F : Mask -> Prop) (target : Nat) : Prop :=
  Exists fun a : Mask => Exists fun b : Mask => F a /\ F b /\ a.val ||| b.val = target

theorem noMissingP (F : Mask -> Prop) (hs : Small F) (hi : Isolated F 2 2) :
    Not (MissingCover F 62) := by
  intro h
  rcases h with ⟨a, b, ha, hb, hab⟩
  rcases missingPHasQ a b hab with hqa | hqb
  · have e := hi a ha hqa
    have bad := (qWithSmall b (hs b hb)).1
    exact bad (by simpa [e] using hab)
  · have e := hi b hb hqb
    have bad := (qWithSmall a (hs a ha)).2
    exact bad (by simpa [e] using hab)

theorem noMissingQ (F : Mask -> Prop) (hs : Small F) (hi : Isolated F 1 1) :
    Not (MissingCover F 61) := by
  intro h
  rcases h with ⟨a, b, ha, hb, hab⟩
  rcases missingQHasP a b hab with hpa | hpb
  · have e := hi a ha hpa
    have bad := (pWithSmall b (hs b hb)).1
    exact bad (by simpa [e] using hab)
  · have e := hi b hb hpb
    have bad := (pWithSmall a (hs a ha)).2
    exact bad (by simpa [e] using hab)

-- Full normalized two-sheet endgame, both possible attachment orientations.
theorem twoSheetIsolation (F G : Mask -> Prop)
    (hF : NoOverlap F 56) (hG : NoOverlap G 52)
    (nF : NoPQ F) (nG : NoPQ G) (sF : Small F) (sG : Small G)
    (a b c d : Bool) (hc0 : a = true \/ b = true) (hc1 : c = true \/ d = true)
    (p0F : F (p0 a)) (q0F : F (q0 b)) (p1F : F (p1 c)) (q1F : F (q1 d))
    (p0G : G (p0 a)) (q0G : G (q0 b)) (p1G : G (p1 c)) (q1G : G (q1 d)) :
    ((Isolated F 2 2 /\ Isolated G 2 2 /\
      Not (MissingCover F 62) /\ Not (MissingCover G 62)) \/
     (Isolated F 1 1 /\ Isolated G 1 1 /\
      Not (MissingCover F 61) /\ Not (MissingCover G 61))) := by
  rcases attachmentOrientation G hG a b c d hc0 hc1 p0G q0G p1G q1G with hp | hq
  · have f5 : F 5 := by simpa [p0, hp.1] using p0F
    have f9 : F 9 := by simpa [p1, hp.2.1] using p1F
    have g5 : G 5 := by simpa [p0, hp.1] using p0G
    have g9 : G 9 := by simpa [p1, hp.2.1] using p1G
    have iF := isolateQ0 F hF nF f5 f9
    have iG := isolateQ1 G hG nG g5 g9
    exact Or.inl ⟨iF, iG, noMissingP F sF iF, noMissingP G sG iG⟩
  · have f6 : F 6 := by simpa [q0, hq.1] using q0F
    have f10 : F 10 := by simpa [q1, hq.2.1] using q1F
    have g6 : G 6 := by simpa [q0, hq.1] using q0G
    have g10 : G 10 := by simpa [q1, hq.2.1] using q1G
    have iF := isolateP0 F hF nF f6 f10
    have iG := isolateP1 G hG nG g6 g10
    exact Or.inr ⟨iF, iG, noMissingQ F sF iF, noMissingQ G sG iG⟩

-- Two Y singleton-private primes cannot have a third foreign gap prime:
-- q*r and p*r must both be <=16 by the binary digit bound.
theorem distinctOddProducts (p q r : Nat)
    (hp : 3 <= p) (hq : 3 <= q) (hr : 3 <= r)
    (op : p % 2 = 1) (oq : q % 2 = 1) (orr : r % 2 = 1)
    (hpq : Not (p = q)) (hpr : Not (p = r)) (hqr : Not (q = r))
    (h1 : p*r <= 16) (h2 : q*r <= 16) : False := by
  have rle : r <= 5 := by
    have h := Nat.mul_le_mul_right r hp
    omega
  have ple : p <= 5 := by
    have h := Nat.mul_le_mul_left p hr
    omega
  have qle : q <= 5 := by
    have h := Nat.mul_le_mul_left q hr
    omega
  omega

#print axioms orientationBits
#print axioms attachmentOrientation
#print axioms isolateQ0
#print axioms isolateQ1
#print axioms isolateP0
#print axioms isolateP1
#print axioms twoSheetIsolation
#print axioms distinctOddProducts

end ForeignTriple50
