import Std

/- Independent proof core for the polar SEP theorem, Lean 4.36.0-rc2.
   No axioms beyond Lean/Std.  All statements quantify over arbitrary sizes
   and dilation parameters, not a finite graph census. -/
namespace Polar78

def EdgeBound (t x y : Int) : Prop := -t <= x - y ∧ x - y <= t

def Residue (q h w : Int) : Prop := 0 <= w ∧ w < q ∧ (q*h+w) % 2 = 0

def Tight (h k w z : Int) : Prop :=
  -1 <= h-k ∧ h-k <= 1 ∧ (h = k+1 → w < z) ∧ (k = h+1 → z < w)

/-- Exact edge condition for arbitrary positive modulus; no divisibility
    or parity assumption is needed for this part. -/
theorem quotient_edge (q h k w z : Int) (hq : 0 < q)
    (hw : 0 <= w ∧ w < q) (hz : 0 <= z ∧ z < q) :
    EdgeBound (q-1) (q*h+w) (q*k+z) ↔ Tight h k w z := by
  have he : (q*h+w)-(q*k+z) = q*(h-k)+w-z := by
    rw [Int.mul_sub]; omega
  unfold EdgeBound Tight
  rw [he]
  constructor
  · intro H
    have H1 : h-k <= 1 := by
      by_cases hn : h-k <= 1
      · exact hn
      · have hm : q*2 <= q*(h-k) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
        omega
    have H2 : -1 <= h-k := by
      by_cases hn : -1 <= h-k
      · exact hn
      · have hm : q*(h-k) <= q*(-2) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
        omega
    refine ⟨H2,H1,?_,?_⟩
    · intro hh
      have hh' : h-k=1 := by omega
      rw [hh', Int.mul_one] at H
      omega
    · intro hh
      have hh' : h-k = -1 := by omega
      rw [hh', Int.mul_neg, Int.mul_one] at H
      omega
  · rintro ⟨hlo,hhi,ha,hb⟩
    have hc : h-k = -1 ∨ h-k = 0 ∨ h-k = 1 := by omega
    rcases hc with hc|hc|hc
    · have hlt := hb (by omega)
      rw [hc, Int.mul_neg, Int.mul_one]
      omega
    · rw [hc, Int.mul_zero]
      omega
    · have hlt := ha (by omega)
      rw [hc, Int.mul_one]
      omega

/-- A remainder of a doubled integer has the same parity as its quotient
    for an odd modulus. The modulus may be 1 and the quotient negative. -/
theorem odd_modulus_parity (t h w : Int) :
    ((2*t+1)*h+w) % 2 = 0 ↔ w % 2 = h % 2 := by
  rw [Int.add_mul, Int.one_mul, Int.mul_assoc]
  omega

/-- The root edge has exactly the two allowed quotient heights. -/
theorem root_edge (h w : Int) (hw : 0 <= w) (hp : w % 2 = h % 2) :
    Tight h 0 w 0 ↔ h = -1 ∨ h = 0 := by
  unfold Tight
  omega

/-- Half-remainder range: odd residues have the genuinely strict terminal
    cap, including t=0. -/
theorem half_remainder_range (t u p : Int) (hp : p=0 ∨ p=1) :
    (0 <= 2*u+p ∧ 2*u+p < 2*t+1) ↔ (0 <= u ∧ u+p <= t) := by
  rcases hp with hp|hp <;> omega

/-- Strict comparison of opposite-parity remainders. -/
theorem half_remainder_order (u v p : Int) (hp : p=0 ∨ p=1) :
    2*u+p < 2*v+(1-p) ↔ u+p <= v := by
  rcases hp with hp|hp <;> omega

/-- An explicit graph model on an arbitrary vertex type, with the original
    undirected edge inequalities. No graph-size assumption is needed for
    the exact encoding; connectedness is used only to make the sets finite. -/
def Potential {V : Type} (E : V → V → Prop) (r : V) (t : Int) (f : V → Int) : Prop :=
  f r = 0 ∧ ∀ a b, E a b → EdgeBound t (f a) (f b)

def Heights {V : Type} (E : V → V → Prop) (r : V) (h : V → Int) : Prop :=
  h r = 0 ∧ (∀ a b, E a b → EdgeBound 1 (h a) (h b)) ∧
  ∀ a, E a r ∨ E r a → h a = -1 ∨ h a = 0

def HalfResidues {V : Type} (E : V → V → Prop) (r : V) (t : Int)
    (h u : V → Int) : Prop :=
  Heights E r h ∧ u r = 0 ∧
  (∀ a, 0 <= u a ∧ u a + h a % 2 <= t) ∧
  ∀ a b, E a b ∨ E b a → h a = h b + 1 → u a + h a % 2 <= u b

/-- The literal quotient and half-residue, using Euclidean division on Int. -/
def encodeHeight {V : Type} (t : Int) (f : V → Int) (v : V) : Int := (2*f v)/(2*t+1)
def encodeHalf {V : Type} (t : Int) (f : V → Int) (v : V) : Int := ((2*f v)%(2*t+1))/2

def decode {V : Type} (t : Int) (h u : V → Int) (v : V) : Int :=
  ((2*t+1)*h v + 2*u v + h v % 2)/2

/-- Per-vertex round trip with negative integers allowed. -/
theorem euclidean_encode (t f : Int) (ht : 0 <= t) :
    let q := 2*t+1
    let h := (2*f)/q
    let w := (2*f)%q
    0 <= w ∧ w < q ∧ w % 2 = h % 2 ∧
      q*h + 2*(w/2) + h%2 = 2*f := by
  dsimp
  have hq : 0 < 2*t+1 := by omega
  have he := Int.mul_ediv_add_emod (2*f) (2*t+1)
  have hp := (odd_modulus_parity t ((2*f)/(2*t+1)) ((2*f)%(2*t+1))).mp (by omega)
  have hw0 := Int.emod_nonneg (2*f) (by omega : (2*t+1) ≠ 0)
  have hw1 := Int.emod_lt_of_pos (2*f) hq
  exact ⟨hw0,hw1,hp,by omega⟩


def decodeScalar (t h u : Int) : Int := ((2*t+1)*h+2*u+h%2)/2

theorem decode_twice (t h u : Int) :
    2*decodeScalar t h u = (2*t+1)*h+2*u+h%2 := by
  unfold decodeScalar
  have hp := (odd_modulus_parity t h (2*u+h%2)).mpr (by omega)
  omega

theorem scalar_roundtrip (t h u : Int) (ht : 0 <= t)
    (hu : 0 <= u ∧ u+h%2 <= t) :
    (2*decodeScalar t h u)/(2*t+1)=h ∧
      ((2*decodeScalar t h u)%(2*t+1))/2=u := by
  have hw := (half_remainder_range t u (h%2) (by omega)).mpr hu
  have hh := (Int.ediv_emod_unique (a:=2*decodeScalar t h u)
    (b:=2*t+1) (r:=2*u+h%2) (q:=h) (by omega)).mpr
    ⟨by rw [decode_twice]; omega,hw.1,hw.2⟩
  refine ⟨hh.1,?_⟩
  rw [hh.2]
  omega

theorem scalar_inverse (t f : Int) (ht : 0 <= t) :
    decodeScalar t ((2*f)/(2*t+1)) (((2*f)%(2*t+1))/2) = f := by
  have he := euclidean_encode t f ht
  dsimp at he
  unfold decodeScalar
  rw [he.2.2.2]
  omega

theorem scalar_bounds (t f : Int) (ht : 0 <= t) :
    0 <= ((2*f)%(2*t+1))/2 ∧
      ((2*f)%(2*t+1))/2+((2*f)/(2*t+1))%2 <= t := by
  have he := euclidean_encode t f ht
  dsimp at he
  have hr : 2*(((2*f)%(2*t+1))/2)+((2*f)/(2*t+1))%2 = (2*f)%(2*t+1) := by omega
  apply (half_remainder_range t _ _ (by omega)).mp
  rw [hr]
  exact ⟨he.1,he.2.1⟩

/-- Exact edge constraints after division, with both orientations of
    the strict edge encoded as half-remainder inequalities. -/
theorem half_edge (t h k u v : Int) (ht : 0 <= t)
    (hu : 0 <= u ∧ u+h%2 <= t) (hv : 0 <= v ∧ v+k%2 <= t) :
    EdgeBound t (decodeScalar t h u) (decodeScalar t k v) ↔
    EdgeBound 1 h k ∧ (h=k+1 → u+h%2<=v) ∧ (k=h+1 → v+k%2<=u) := by
  have hw := (half_remainder_range t u (h%2) (by omega)).mpr hu
  have hz := (half_remainder_range t v (k%2) (by omega)).mpr hv
  have he : EdgeBound t (decodeScalar t h u) (decodeScalar t k v) ↔
      EdgeBound ((2*t+1)-1) ((2*t+1)*h+(2*u+h%2)) ((2*t+1)*k+(2*v+k%2)) := by
    have H := decode_twice t h u
    have K := decode_twice t k v
    unfold EdgeBound
    omega
  rw [he, quotient_edge (2*t+1) h k (2*u+h%2) (2*v+k%2) (by omega) hw hz]
  unfold Tight EdgeBound
  constructor
  · rintro ⟨ha,hb,hc,hd⟩
    refine ⟨⟨ha,hb⟩,?_,?_⟩
    · intro heq
      have H := hc heq
      have hp : k%2=1-h%2 := by omega
      rw [hp] at H
      exact (half_remainder_order u v (h%2) (by omega)).mp H
    · intro heq
      have H := hd heq
      have hp : h%2=1-k%2 := by omega
      rw [hp] at H
      exact (half_remainder_order v u (k%2) (by omega)).mp H
  · rintro ⟨⟨ha,hb⟩,hc,hd⟩
    refine ⟨ha,hb,?_,?_⟩
    · intro heq
      have hp : k%2=1-h%2 := by omega
      rw [hp]
      exact (half_remainder_order u v (h%2) (by omega)).mpr (hc heq)
    · intro heq
      have hp : h%2=1-k%2 := by omega
      rw [hp]
      exact (half_remainder_order v u (k%2) (by omega)).mpr (hd heq)

/-- The actual root-normalized graph potential maps to the stated finite
    height/half-residue system, with no restriction on the graph size. -/
theorem encode_graph {V : Type} (E : V → V → Prop) (r : V) (t : Int)
    (ht : 0 <= t) (f : V → Int) (hf : Potential E r t f) :
    HalfResidues E r t (encodeHeight t f) (encodeHalf t f) := by
  let h := encodeHeight t f
  let u := encodeHalf t f
  have hr : h r=0 := by simp [h,encodeHeight,hf.1]
  have ur : u r=0 := by simp [u,encodeHalf,hf.1]
  have bounds (a : V) : 0<=u a ∧ u a+h a%2<=t := scalar_bounds t (f a) ht
  have inv (a : V) : decodeScalar t (h a) (u a)=f a := scalar_inverse t (f a) ht
  have edge (a b : V) (he : E a b) :=
    (half_edge t (h a) (h b) (u a) (u b) ht (bounds a) (bounds b)).mp
      (by rw [inv a,inv b]; exact hf.2 a b he)
  change HalfResidues E r t h u
  refine ⟨⟨hr,fun a b he => (edge a b he).1,?_⟩,ur,bounds,?_⟩
  · intro a ha
    rcases ha with ha|ha
    · have he := edge a r ha
      have hn := he.1
      unfold EdgeBound at hn
      rw [hr] at hn
      have nh : h a ≠ 1 := by
        intro hh
        have hs := he.2.1 (by omega)
        have hb := bounds a
        omega
      omega
    · have he := edge r a ha
      have hn := he.1
      unfold EdgeBound at hn
      rw [hr] at hn
      have nh : h a ≠ 1 := by
        intro hh
        have hs := he.2.2 (by omega)
        have hb := bounds a
        omega
      omega
  · intro a b hab heq
    rcases hab with hab|hab
    · exact (edge a b hab).2.1 heq
    · exact (edge b a hab).2.2 heq

/-- Converse, including the original Lipschitz bound in its original
    undoubled integer-potential formulation. -/
theorem decode_graph {V : Type} (E : V → V → Prop) (r : V) (t : Int)
    (ht : 0 <= t) (h u : V → Int) (H : HalfResidues E r t h u) :
    Potential E r t (decode t h u) := by
  refine ⟨?_,?_⟩
  · simp [decode,H.1.1,H.2.1]
  · intro a b he
    exact (half_edge t (h a) (h b) (u a) (u b) ht (H.2.2.1 a) (H.2.2.1 b)).mpr
      ⟨H.1.2.1 a b he, H.2.2.2 a b (Or.inl he), H.2.2.2 b a (Or.inr he)⟩

/-- The maps are mutually inverse on the exact domains, not merely a
    surjection or an injection. -/
theorem decode_encode_graph {V : Type} (t : Int) (ht : 0 <= t) (f : V → Int) :
    decode t (encodeHeight t f) (encodeHalf t f) = f := by
  funext a
  exact scalar_inverse t (f a) ht

theorem encode_decode_graph {V : Type} (E : V → V → Prop) (r : V) (t : Int)
    (ht : 0 <= t) (h u : V → Int) (H : HalfResidues E r t h u) :
    encodeHeight t (decode t h u)=h ∧ encodeHalf t (decode t h u)=u := by
  constructor
  · funext a
    exact (scalar_roundtrip t (h a) (u a) ht (H.2.2.1 a)).1
  · funext a
    exact (scalar_roundtrip t (h a) (u a) ht (H.2.2.1 a)).2

structure Bijection (A B : Type) where
  toFun : A → B
  invFun : B → A
  left_inv : Function.LeftInverse invFun toFun
  right_inv : Function.RightInverse invFun toFun

/-- Full literal equivalence of the two graph models, packaged as an
    actual equivalence of subtype domains. -/
def potentialEquiv {V : Type} (E : V → V → Prop) (r : V) (t : Int)
    (ht : 0 <= t) :
    Bijection {f : V → Int // Potential E r t f}
    {hu : (V → Int) × (V → Int) // HalfResidues E r t hu.1 hu.2} where
  toFun f := ⟨(encodeHeight t f.1,encodeHalf t f.1),encode_graph E r t ht f.1 f.2⟩
  invFun hu := ⟨decode t hu.1.1 hu.1.2,decode_graph E r t ht hu.1.1 hu.1.2 hu.2⟩
  left_inv f := Subtype.ext (decode_encode_graph t ht f.1)
  right_inv hu := by
    apply Subtype.ext
    exact Prod.ext (encode_decode_graph E r t ht hu.1.1 hu.1.2 hu.2).1
      (encode_decode_graph E r t ht hu.1.1 hu.1.2 hu.2).2

end Polar78
