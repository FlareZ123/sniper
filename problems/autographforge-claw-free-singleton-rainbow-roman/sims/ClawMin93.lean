import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option synthInstance.maxHeartbeats 0
set_option synthInstance.maxSize 100000

namespace ClawMin93
abbrev V := Fin 10
abbrev L := Fin 3
abbrev D := Fin 4

def cliques : List (List Nat) := [[0,1,2],[0,3,4],[5,6,7],[5,8,9]]
def adj (ring : Bool) (u v : V) : Bool :=
  u != v && (cliques.any (fun C => C.contains u.val && C.contains v.val) ||
    ((u == 4 && v == 9) || (u == 9 && v == 4)) ||
    (ring && ((u == 2 && v == 7) || (u == 7 && v == 2))))
def bit (x : L) : Nat := if x = 0 then 0 else 1

def sum10 (f : V → Nat) : Nat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9

def rainbowOK (ring : Bool) (f : V → L) : Prop := ∀ v, f v = 0 →
  (∃ u, adj ring v u = true ∧ f u = 1) ∧ (∃ u, adj ring v u = true ∧ f u = 2)
def romanOK (ring : Bool) (f : V → L) : Prop := ∀ v, f v = 0 →
  ∃ u, adj ring v u = true ∧ f u = 2
def drOK (ring : Bool) (f : V → D) : Prop := ∀ v,
  (f v = 0 → (∃ u, adj ring v u = true ∧ f u = 3) ∨
    (∃ u w, u ≠ w ∧ adj ring v u = true ∧ adj ring v w = true ∧ f u = 2 ∧ f w = 2)) ∧
  (f v = 1 → ∃ u, adj ring v u = true ∧ (f u = 2 ∨ f u = 3))

def rweight (f : V → L) : Nat := sum10 (fun v => bit (f v))
def romweight (f : V → L) : Nat := sum10 (fun v => (f v).val)
def drweight (f : V → D) : Nat := sum10 (fun v => (f v).val)

theorem symmetric : ∀ r u v, adj r u v = adj r v u := by decide
theorem irreflexive : ∀ r v, adj r v v = false := by decide
theorem clawFree : ∀ (r : Bool) (c a b d : V), a ≠ b → a ≠ d → b ≠ d →
    adj r c a = true → adj r c b = true → adj r c d = true →
    adj r a b = false → adj r a d = false → adj r b d = false → False := by decide

def treeEdges : List (V × V) := [(1,0),(2,0),(3,0),(4,0),(9,4),(5,9),(6,5),(7,5),(8,5)]
theorem spanningTreeEdges : ∀ r, treeEdges.all (fun e => adj r e.1 e.2) = true := by decide

-- Four private vertices remain private even when the second bridge is added.
theorem priv (r : Bool) :
  (∀ u : V, adj r 1 u = true → u = 0 ∨ u = 2) ∧
  (∀ u : V, adj r 3 u = true → u = 0 ∨ u = 4) ∧
  (∀ u : V, adj r 6 u = true → u = 5 ∨ u = 7) ∧
  (∀ u : V, adj r 8 u = true → u = 5 ∨ u = 9) := by cases r <;> decide

theorem bridgePriv :
  (∀ u : V, adj false 2 u = true → u = 0 ∨ u = 1) ∧
  (∀ u : V, adj false 7 u = true → u = 5 ∨ u = 6) := by decide

def Both (a b : L) : Prop := (a = 1 ∧ b = 2) ∨ (a = 2 ∧ b = 1)
def Both3 (a b c : L) : Prop := (a = 1 ∨ b = 1 ∨ c = 1) ∧ (a = 2 ∨ b = 2 ∨ c = 2)

theorem pairColors (a b : L) : ((a = 1 ∨ b = 1) ∧ (a = 2 ∨ b = 2)) → Both a b := by
  revert a b
  unfold Both
  decide

theorem rainbowPair {r : Bool} (f : V → L) (h : rainbowOK r f) (a c b : V)
    (n : ∀ u, adj r a u = true → u = c ∨ u = b) : f a = 0 → Both (f c) (f b) := by
  intro hz
  obtain ⟨⟨u,hu,hr⟩,⟨v,hv,hb⟩⟩ := h a hz
  apply pairColors
  constructor
  · rcases n u hu with he|he <;> simp_all
  · rcases n v hv with he|he <;> simp_all

theorem rainbowTriple {r : Bool} (f : V → L) (h : rainbowOK r f) (a c b e : V)
    (n : ∀ u, adj r a u = true → u = c ∨ u = b ∨ u = e) : f a = 0 → Both3 (f c) (f b) (f e) := by
  intro hz
  obtain ⟨⟨u,hu,hr⟩,⟨v,hv,hb⟩⟩ := h a hz
  constructor
  · rcases n u hu with he|he|he <;> simp_all
  · rcases n v hv with he|he|he <;> simp_all

theorem bridgeBlock : ∀ c a b u v : L,
  (a = 0 → Both c b) → (b = 0 → Both c a) → (u = 0 → Both c v) →
  bit c + bit a + bit b + bit u + bit v ≥ 3 := by unfold Both; decide

theorem bridgeLower (f : V → L) (h : rainbowOK false f) : rweight f ≥ 6 := by
  obtain ⟨n1,n3,n6,n8⟩ := priv false
  obtain ⟨n2,n7⟩ := bridgePriv
  have ha := bridgeBlock (f 0) (f 1) (f 2) (f 3) (f 4)
    (rainbowPair f h 1 0 2 n1) (rainbowPair f h 2 0 1 n2) (rainbowPair f h 3 0 4 n3)
  have hb := bridgeBlock (f 5) (f 6) (f 7) (f 8) (f 9)
    (rainbowPair f h 6 5 7 n6) (rainbowPair f h 7 5 6 n7) (rainbowPair f h 8 5 9 n8)
  simp only [rweight, sum10]
  omega

-- Local finite model of one arm: private u has exactly c,v as neighbors.
theorem ringBlock : ∀ c a b u v : L,
  (a = 0 → Both c b) → (u = 0 → Both c v) →
  bit c + bit a + bit b + bit u + bit v ≥ 2 + bit c := by unfold Both; decide

theorem zeroBlock : ∀ c a b u v : L,
  (a = 0 → Both c b) → (u = 0 → Both c v) → c = 0 →
  bit c + bit a + bit b + bit u + bit v ≤ 2 →
  a ≠ 0 ∧ u ≠ 0 ∧ b = 0 ∧ v = 0 := by unfold Both; decide

theorem zeroPriv : ∀ c a b : L, (a = 0 → Both c b) → c = 0 → a ≠ 0 := by unfold Both; decide

theorem bitPos : ∀ a : L, a ≠ 0 → bit a = 1 := by decide

theorem ringNeighbors :
  (∀ x : V, adj true 2 x = true → x = 0 ∨ x = 1 ∨ x = 7) ∧
  (∀ x : V, adj true 4 x = true → x = 0 ∨ x = 3 ∨ x = 9) ∧
  (∀ x : V, adj true 7 x = true → x = 5 ∨ x = 6 ∨ x = 2) ∧
  (∀ x : V, adj true 9 x = true → x = 5 ∨ x = 8 ∨ x = 4) := by decide

def Both4 (a b c d : L) : Prop := (a = 1 ∨ b = 1 ∨ c = 1 ∨ d = 1) ∧ (a = 2 ∨ b = 2 ∨ c = 2 ∨ d = 2)

theorem rainbowFour (f : V → L) (h : rainbowOK true f) (a b c d e : V)
    (n : ∀ u, adj true a u = true → u = b ∨ u = c ∨ u = d ∨ u = e) : f a = 0 → Both4 (f b) (f c) (f d) (f e) := by
  intro hz
  obtain ⟨⟨u,hu,hr⟩,⟨v,hv,hb⟩⟩ := h a hz
  constructor
  · rcases n u hu with he|he|he|he <;> simp_all
  · rcases n v hv with he|he|he|he <;> simp_all

theorem centerNeighbors :
  (∀ u : V, adj true 0 u = true → u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4) ∧
  (∀ u : V, adj true 5 u = true → u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9) := by decide

-- If the left center is zero and its block has only two colored vertices,
-- the two external connectors are forced, making a weight-five solution impossible.
theorem ringObstruction : ∀ a u C A B U W : L,
    Both3 0 a B → Both3 0 u W → Both4 a 0 u 0 →
    (A = 0 → Both C B) → (U = 0 → Both C W) →
    bit C + bit A + bit B + bit U + bit W ≥ 4 := by
  unfold Both Both3 Both4
  decide

theorem ringLower (f : V → L) (h : rainbowOK true f) : rweight f ≥ 6 := by
  obtain ⟨n1,n3,n6,n8⟩ := priv true
  obtain ⟨n2,n4,n7,n9⟩ := ringNeighbors
  obtain ⟨nc0,nc5⟩ := centerNeighbors
  have a1 := rainbowPair f h 1 0 2 n1
  have a3 := rainbowPair f h 3 0 4 n3
  have a6 := rainbowPair f h 6 5 7 n6
  have a8 := rainbowPair f h 8 5 9 n8
  have la := ringBlock (f 0) (f 1) (f 2) (f 3) (f 4) a1 a3
  have lb := ringBlock (f 5) (f 6) (f 7) (f 8) (f 9) a6 a8
  simp only [rweight, sum10]
  apply Classical.byContradiction
  intro ht
  have hx : bit (f 0) + bit (f 1) + bit (f 2) + bit (f 3) + bit (f 4) ≤ 2 ∨
      bit (f 5) + bit (f 6) + bit (f 7) + bit (f 8) + bit (f 9) ≤ 2 := by omega
  rcases hx with ha | hb
  · have c0 : f 0 = 0 := by apply Classical.byContradiction; intro hn; have := bitPos (f 0) hn; omega
    obtain ⟨_,_,z2,z4⟩ := zeroBlock (f 0) (f 1) (f 2) (f 3) (f 4) a1 a3 c0 ha
    have hb2 := rainbowTriple f h 2 0 1 7 n2 z2
    have hb4 := rainbowTriple f h 4 0 3 9 n4 z4
    have hc := rainbowFour f h 0 1 2 3 4 nc0 c0
    rw [c0] at hb2 hb4
    rw [z2,z4] at hc
    have obs := ringObstruction (f 1) (f 3) (f 5) (f 6) (f 7) (f 8) (f 9) hb2 hb4 hc a6 a8
    omega
  · have c5 : f 5 = 0 := by apply Classical.byContradiction; intro hn; have := bitPos (f 5) hn; omega
    obtain ⟨_,_,z7,z9⟩ := zeroBlock (f 5) (f 6) (f 7) (f 8) (f 9) a6 a8 c5 hb
    have hb7 := rainbowTriple f h 7 5 6 2 n7 z7
    have hb9 := rainbowTriple f h 9 5 8 4 n9 z9
    have hc := rainbowFour f h 5 6 7 8 9 nc5 c5
    rw [c5] at hb7 hb9
    rw [z7,z9] at hc
    have obs := ringObstruction (f 6) (f 8) (f 0) (f 1) (f 2) (f 3) (f 4) hb7 hb9 hc a1 a3
    omega

theorem romanPair {r : Bool} (f : V → L) (h : romanOK r f) (a c b : V)
    (n : ∀ u, adj r a u = true → u = c ∨ u = b) : f a = 0 → f c = 2 ∨ f b = 2 := by
  intro hz
  obtain ⟨u,hu,hr⟩ := h a hz
  rcases n u hu with he|he <;> simp_all

theorem romBlock : ∀ c a b u v : L,
    (a = 0 → c = 2 ∨ b = 2) → (u = 0 → c = 2 ∨ v = 2) →
    c.val + a.val + b.val + u.val + v.val ≥ 2 := by decide

theorem romanLower (r : Bool) (f : V → L) (h : romanOK r f) : romweight f ≥ 4 := by
  obtain ⟨n1,n3,n6,n8⟩ := priv r
  have a := romBlock (f 0) (f 1) (f 2) (f 3) (f 4) (romanPair f h 1 0 2 n1) (romanPair f h 3 0 4 n3)
  have b := romBlock (f 5) (f 6) (f 7) (f 8) (f 9) (romanPair f h 6 5 7 n6) (romanPair f h 8 5 9 n8)
  simp only [romweight, sum10]
  omega

def DRPair (c b : D) : Prop := c = 3 ∨ b = 3 ∨ (c = 2 ∧ b = 2)

theorem drPair {r : Bool} (f : V → D) (h : drOK r f) (a c b : V)
    (n : ∀ u, adj r a u = true → u = c ∨ u = b) : f a = 0 → DRPair (f c) (f b) := by
  intro hz
  rcases (h a).1 hz with ⟨u,hu,h3⟩ | ⟨u,w,hd,hu,hw,h2,h2'⟩
  · rcases n u hu with he|he
    · left; simpa [he] using h3
    · right; left; simpa [he] using h3
  · right; right
    rcases n u hu with he|he <;> rcases n w hw with hf|hf <;> simp_all

theorem drOnePair {r : Bool} (f : V → D) (h : drOK r f) (a c b : V)
    (n : ∀ u, adj r a u = true → u = c ∨ u = b) : f a = 1 → f c = 2 ∨ f c = 3 ∨ f b = 2 ∨ f b = 3 := by
  intro hz
  obtain ⟨u,hu,hr⟩ := (h a).2 hz
  rcases n u hu with he|he <;> rcases hr with hf|hf <;> simp_all

theorem drBlock : ∀ c a b u v : D,
    (a = 0 → DRPair c b) → (u = 0 → DRPair c v) →
    (a = 1 → c = 2 ∨ c = 3 ∨ b = 2 ∨ b = 3) →
    (u = 1 → c = 2 ∨ c = 3 ∨ v = 2 ∨ v = 3) →
    c.val + a.val + b.val + u.val + v.val ≥ 3 := by unfold DRPair; decide

theorem drLower (r : Bool) (f : V → D) (h : drOK r f) : drweight f ≥ 6 := by
  obtain ⟨n1,n3,n6,n8⟩ := priv r
  have a := drBlock (f 0) (f 1) (f 2) (f 3) (f 4) (drPair f h 1 0 2 n1) (drPair f h 3 0 4 n3)
    (drOnePair f h 1 0 2 n1) (drOnePair f h 3 0 4 n3)
  have b := drBlock (f 5) (f 6) (f 7) (f 8) (f 9) (drPair f h 6 5 7 n6) (drPair f h 8 5 9 n8)
    (drOnePair f h 6 5 7 n6) (drOnePair f h 8 5 9 n8)
  simp only [drweight, sum10]
  omega

def rwitness (v : V) : L := if v = 0 ∨ v = 5 then 1 else if v = 1 ∨ v = 3 ∨ v = 6 ∨ v = 8 then 2 else 0
def romwitness (v : V) : L := if v = 0 ∨ v = 5 then 2 else 0
def drwitness (v : V) : D := if v = 0 ∨ v = 5 then 3 else 0

theorem rainbowUpper : ∀ r, rainbowOK r rwitness ∧ rweight rwitness = 6 := by unfold rainbowOK; decide
theorem romanUpper : ∀ r, romanOK r romwitness ∧ romweight romwitness = 4 := by unfold romanOK; decide
theorem drUpper : ∀ r, drOK r drwitness ∧ drweight drwitness = 6 := by unfold drOK; decide

theorem rainbowLower (r : Bool) (f : V → L) (h : rainbowOK r f) : rweight f ≥ 6 := by
  cases r
  · exact bridgeLower f h
  · exact ringLower f h

theorem touch191_false (r : Bool) (f : V → L) (h : rainbowOK r f) : rweight f > romweight romwitness + 1 := by
  have := rainbowLower r f h
  have := (romanUpper r).2
  omega

theorem touch64_false (r : Bool) (f : V → L) (h : rainbowOK r f) : 7 * rweight f > 5 * drweight drwitness + 6 := by
  have := rainbowLower r f h
  have := (drUpper r).2
  omega

#print axioms symmetric
#print axioms irreflexive
#print axioms clawFree
#print axioms spanningTreeEdges
#print axioms bridgeLower
#print axioms ringLower
#print axioms rainbowLower
#print axioms romanLower
#print axioms drLower
#print axioms rainbowUpper
#print axioms romanUpper
#print axioms drUpper
#print axioms touch191_false
#print axioms touch64_false
end ClawMin93
