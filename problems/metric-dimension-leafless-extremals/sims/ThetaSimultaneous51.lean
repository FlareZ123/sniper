import Std
namespace ThetaSimultaneous51

/-- Integer coordinate i denotes [i,i+t], t=0 for vertices and t=1
    for edges. On the first arm endpoints are represented once. -/
abbrev firstValid (p t i : Nat) : Prop := t <= 1 /\ i+t <= p
abbrev otherValid (l t i : Nat) : Prop := t <= 1 /\ 0 < i+t /\ i < l /\ i+t <= l

def gap (s i t : Nat) : Nat := max (i-s) (s-(i+t))
def ext (a b l i t : Nat) : Nat := min (a+i) (b+l-i-t)

-- Long-arm regime: landmarks at b_floor(q/2) and c_1.
def longA (p q h i t : Nat) : Nat × Nat := (ext h (q-h) p i t, ext 1 (p+1) p i t)
def longB (p q h i t : Nat) : Nat × Nat := (gap h i t, ext 1 (p+1) q i t)
def longC (p q r h i t : Nat) : Nat × Nat :=
  (ext h (q-h) r i t, min (gap 1 i t) (ext 1 (p+1) r i t))

-- Direct distance on B is geodesic from its midpoint to every B item.
theorem midpoint_arm (p q h i t : Nat) (_hp : 1 <= p) (hq : 2*h <= q /\ q <= 2*h+1)
    (hi : i+t <= q) :
    min (gap h i t) (ext h (q-h) q i t) = gap h i t := by
  unfold gap ext
  omega

set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem longAA (p q r h t i j : Nat)
    (hp : 1 <= p) (hq2 : 2 <= q) (hpq : p <= q) (hqr : q <= r) (hr : p+3 <= r)
    (hh : 2*h <= q /\ q <= 2*h+1)
    (hi : firstValid p t i) (hj : firstValid p t j)
    (he : longA p q h i t = longA p q h j t) : i=j := by
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [longA,ext] at ha hb
  omega

theorem longBB (p q r h t i j : Nat)
    (hp : 1 <= p) (hq2 : 2 <= q) (hpq : p <= q) (hqr : q <= r) (hr : p+3 <= r)
    (hh : 2*h <= q /\ q <= 2*h+1)
    (hi : otherValid q t i) (hj : otherValid q t j)
    (he : longB p q h i t = longB p q h j t) : i=j := by
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [longB,ext,gap] at ha hb
  omega

theorem longCC (p q r h t i j : Nat)
    (hp : 1 <= p) (hq2 : 2 <= q) (hpq : p <= q) (hqr : q <= r) (hr : p+3 <= r)
    (hh : 2*h <= q /\ q <= 2*h+1)
    (hi : otherValid r t i) (hj : otherValid r t j)
    (he : longC p q r h i t = longC p q r h j t) : i=j := by
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [longC,ext,gap] at ha hb
  omega

theorem longAB (p q r h t i j : Nat)
    (hp : 1 <= p) (hq2 : 2 <= q) (hpq : p <= q) (hqr : q <= r) (hr : p+3 <= r)
    (hh : 2*h <= q /\ q <= 2*h+1)
    (hi : firstValid p t i) (hj : otherValid q t j) :
    longA p q h i t ≠ longB p q h j t := by
  intro he
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [longA,longB,ext,gap] at ha hb
  omega

theorem longAC (p q r h t i j : Nat)
    (hp : 1 <= p) (hq2 : 2 <= q) (hpq : p <= q) (hqr : q <= r) (hr : p+3 <= r)
    (hh : 2*h <= q /\ q <= 2*h+1)
    (hi : firstValid p t i) (hj : otherValid r t j) :
    longA p q h i t ≠ longC p q r h j t := by
  intro he
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [longA,longC,ext,gap] at ha hb
  omega

theorem longBC (p q r h t i j : Nat)
    (hp : 1 <= p) (hq2 : 2 <= q) (hpq : p <= q) (hqr : q <= r) (hr : p+3 <= r)
    (hh : 2*h <= q /\ q <= 2*h+1)
    (hi : otherValid q t i) (hj : otherValid r t j) :
    longB p q h i t ≠ longC p q r h j t := by
  intro he
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [longB,longC,ext,gap] at ha hb
  omega


-- Intermediate regime r=p+2 and p<q: the two near-endpoints on C.
def shortA (p l i t : Nat) : Nat × Nat :=
  (ext 1 (p+1) l i t, ext (p+1) 1 l i t)
def shortC (r i t : Nat) : Nat × Nat := (gap 1 i t, gap (r-1) i t)

theorem near_end_direct (r i t : Nat) (hr : 3 <= r) (ht : t<=1) (hi : i+t <= r) :
  min (gap 1 i t) (ext 1 (r-1) r i t) = gap 1 i t /\
  min (gap (r-1) i t) (ext (r-1) 1 r i t) = gap (r-1) i t := by
  unfold gap ext
  omega

theorem shortAA (p q r t i j : Nat)
    (hp : 1 <= p) (hpq : p < q) (hqr : q <= r) (hr : r = p+2)
    (hi : firstValid p t i) (hj : firstValid p t j)
    (he : shortA p p i t = shortA p p j t) : i=j := by
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [shortA,shortC,ext,gap] at ha hb
  omega

theorem shortBB (p q r t i j : Nat)
    (hp : 1 <= p) (hpq : p < q) (hqr : q <= r) (hr : r = p+2)
    (hi : otherValid q t i) (hj : otherValid q t j)
    (he : shortA p q i t = shortA p q j t) : i=j := by
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [shortA,shortC,ext,gap] at ha hb
  omega

theorem shortCC (p q r t i j : Nat)
    (hp : 1 <= p) (hpq : p < q) (hqr : q <= r) (hr : r = p+2)
    (hi : otherValid r t i) (hj : otherValid r t j)
    (he : shortC r i t = shortC r j t) : i=j := by
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [shortA,shortC,ext,gap] at ha hb
  omega

theorem shortAB (p q r t i j : Nat)
    (hp : 1 <= p) (hpq : p < q) (hqr : q <= r) (hr : r = p+2)
    (hi : firstValid p t i) (hj : otherValid q t j) :
    shortA p p i t ≠ shortA p q j t := by
  intro he
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [shortA,shortC,ext,gap] at ha hb
  omega

theorem shortAC (p q r t i j : Nat)
    (hp : 1 <= p) (hpq : p < q) (hqr : q <= r) (hr : r = p+2)
    (hi : firstValid p t i) (hj : otherValid r t j) :
    shortA p p i t ≠ shortC r j t := by
  intro he
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [shortA,shortC,ext,gap] at ha hb
  omega

theorem shortBC (p q r t i j : Nat)
    (hp : 1 <= p) (hpq : p < q) (hqr : q <= r) (hr : r = p+2)
    (hi : otherValid q t i) (hj : otherValid r t j) :
    shortA p q i t ≠ shortC r j t := by
  intro he
  have ha := congrArg Prod.fst he
  have hb := congrArg Prod.snd he
  simp only [shortA,shortC,ext,gap] at ha hb
  omega


-- Balanced theta: any two markers on distinct interiors have a collision
-- of vertices or edges (the width is the parity of the sum of their arms).
theorem choose_orientation (a b i j : Nat)
    (hi : i <= a) (hj : j <= b) :
    2*(i+j) <= a+b \/ 2*((a-i)+(b-j)) <= a+b := by omega

theorem choose_arm_order (a b i j : Nat) :
    2*i+b+(a+b)%2 <= 2*j+a \/ 2*j+a+(a+b)%2 <= 2*i+b := by omega

theorem balanced_endpoint (p a i : Nat) (hp : 1 <= p) (ha : p <= a /\ a <= p+1)
    (hi : 0 < i /\ i < a) :
    min i (p+a-i) = i /\ min (a-i) (p+i) = a-i /\
    i < a-i+p /\ a-i < i+p := by omega

theorem balanced_direct (p a i x t : Nat) (hp : 1 <= p) (ha : p <= a /\ a <= p+1)
    (hi : 0 < i /\ i < a) (hx : x+t <= a) :
    min (gap i x t) (ext i (a-i) a x t) = gap i x t := by
  unfold gap ext
  omega

theorem balanced_collision (p a b c i j : Nat)
    (hp : 1 <= p) (ha : p <= a /\ a <= p+1) (hb : p <= b /\ b <= p+1)
    (hc : p <= c /\ c <= p+1)
    (hi : 0 < i /\ i < a) (hj : 0 < j /\ j < b)
    (hor : 2*(i+j) <= a+b)
    (horder : 2*i+b+(a+b)%2 <= 2*j+a) :
    let t := (a+b)%2
    let z := (a+b-2*(i+j))/2
    let x := 2*i+z
    t <= 1 /\ 0 < x /\ x+t <= a /\ z+t <= c /\ z < c /\
    gap i x t = ext i (a-i) c z t /\
    ext j (b-j) a x t = ext j (b-j) c z t := by
  dsimp
  unfold gap ext
  omega

-- If the short and long unmarked arms have length p and p+1,
-- first edges at u are indistinguishable unless an endpoint-distance gap
-- equals p. The last-edge assertion is the same after reversing endpoints.
theorem first_edge_no_gap (p a b : Nat) (hp : 1 <= p) (h : a < b+p) :
    ext a b p 0 1 = ext a b (p+1) 0 1 := by
  unfold ext
  omega

theorem first_edge_equal_lengths (a b l : Nat) :
    ext a b l 0 1 = ext a b l 0 1 := rfl

-- A proof that the two explicitly constructed coordinates are valid
-- landmarks, even when p=1 and one arm is the direct endpoint edge.
theorem long_landmarks_valid (p q r h : Nat) (hp : 1 <= p) (hq : 2 <= q)
    (hr : p+3 <= r) (hh : 2*h <= q /\ q <= 2*h+1) : 0<h /\ h<q /\ 1<r := by omega

theorem short_landmarks_valid (p r : Nat) (hp : 1 <= p) (hr : r=p+2) :
    1<r-1 /\ r-1<r := by omega

-- Endpoint-distance semantics for the specified landmarks.
theorem long_endpoint_distances (p q r h : Nat) (hp : 1 <= p) (hq : 2 <= q)
    (hr : p+3 <= r) (hh : 2*h <= q /\ q <= 2*h+1) :
    min h (q-h+p) = h /\ min (q-h) (h+p) = q-h /\
    min 1 (r-1+p) = 1 /\ min (r-1) (1+p) = p+1 := by omega

theorem short_endpoint_distances (p r : Nat) (hp : 1 <= p) (hr : r = p+2) :
    min 1 (r-1+p) = 1 /\ min (r-1) (1+p) = p+1 /\
    min (r-1) (1+p) = p+1 /\ min 1 (r-1+p) = 1 := by omega

-- The three-arm disjoint item domain: all vertices for t=0 (endpoints
-- represented only on arm A), or all literal edges for t=1.
def ThetaItem (p q r t : Nat) :=
  Sum {i : Nat // firstValid p t i}
    (Sum {i : Nat // otherValid q t i} {i : Nat // otherValid r t i})

def longCode {p q r t : Nat} (h : Nat) : ThetaItem p q r t -> Nat × Nat
  | .inl i => longA p q h i.val t
  | .inr (.inl i) => longB p q h i.val t
  | .inr (.inr i) => longC p q r h i.val t

def shortCode {p q r t : Nat} : ThetaItem p q r t -> Nat × Nat
  | .inl i => shortA p p i.val t
  | .inr (.inl i) => shortA p q i.val t
  | .inr (.inr i) => shortC r i.val t

theorem long_injective (p q r t h : Nat)
    (hp : 1 <= p) (hq2 : 2 <= q) (hpq : p <= q) (hqr : q <= r)
    (hr : p+3 <= r) (hh : 2*h <= q /\ q <= 2*h+1)
    (x y : ThetaItem p q r t) (he : longCode h x = longCode h y) : x=y := by
  rcases x with i | (i | i) <;> rcases y with j | (j | j)
  · have hval := longAA p q r h t i.val j.val hp hq2 hpq hqr hr hh i.property j.property he
    have heq : i=j := Subtype.ext hval
    rw [heq]
  · exact False.elim (longAB p q r h t i.val j.val hp hq2 hpq hqr hr hh i.property j.property he)
  · exact False.elim (longAC p q r h t i.val j.val hp hq2 hpq hqr hr hh i.property j.property he)
  · exact False.elim (longAB p q r h t j.val i.val hp hq2 hpq hqr hr hh j.property i.property he.symm)
  · have hval := longBB p q r h t i.val j.val hp hq2 hpq hqr hr hh i.property j.property he
    have heq : i=j := Subtype.ext hval
    rw [heq]
  · exact False.elim (longBC p q r h t i.val j.val hp hq2 hpq hqr hr hh i.property j.property he)
  · exact False.elim (longAC p q r h t j.val i.val hp hq2 hpq hqr hr hh j.property i.property he.symm)
  · exact False.elim (longBC p q r h t j.val i.val hp hq2 hpq hqr hr hh j.property i.property he.symm)
  · have hval := longCC p q r h t i.val j.val hp hq2 hpq hqr hr hh i.property j.property he
    have heq : i=j := Subtype.ext hval
    rw [heq]

theorem short_injective (p q r t : Nat)
    (hp : 1 <= p) (hpq : p < q) (hqr : q <= r) (hr : r=p+2)
    (x y : ThetaItem p q r t) (he : shortCode x = shortCode y) : x=y := by
  rcases x with i | (i | i) <;> rcases y with j | (j | j)
  · have hval := shortAA p q r t i.val j.val hp hpq hqr hr i.property j.property he
    have heq : i=j := Subtype.ext hval
    rw [heq]
  · exact False.elim (shortAB p q r t i.val j.val hp hpq hqr hr i.property j.property he)
  · exact False.elim (shortAC p q r t i.val j.val hp hpq hqr hr i.property j.property he)
  · exact False.elim (shortAB p q r t j.val i.val hp hpq hqr hr j.property i.property he.symm)
  · have hval := shortBB p q r t i.val j.val hp hpq hqr hr i.property j.property he
    have heq : i=j := Subtype.ext hval
    rw [heq]
  · exact False.elim (shortBC p q r t i.val j.val hp hpq hqr hr i.property j.property he)
  · exact False.elim (shortAC p q r t j.val i.val hp hpq hqr hr j.property i.property he.symm)
  · exact False.elim (shortBC p q r t j.val i.val hp hpq hqr hr j.property i.property he.symm)
  · have hval := shortCC p q r t i.val j.val hp hpq hqr hr i.property j.property he
    have heq : i=j := Subtype.ext hval
    rw [heq]

#print axioms midpoint_arm
#print axioms longAA
#print axioms longBB
#print axioms longCC
#print axioms longAB
#print axioms longAC
#print axioms longBC
#print axioms near_end_direct
#print axioms shortAA
#print axioms shortBB
#print axioms shortCC
#print axioms shortAB
#print axioms shortAC
#print axioms shortBC
#print axioms choose_orientation
#print axioms choose_arm_order
#print axioms balanced_endpoint
#print axioms balanced_direct
#print axioms balanced_collision
#print axioms first_edge_no_gap
#print axioms long_landmarks_valid
#print axioms short_landmarks_valid

#print axioms long_endpoint_distances
#print axioms short_endpoint_distances
#print axioms long_injective
#print axioms short_injective

end ThetaSimultaneous51
