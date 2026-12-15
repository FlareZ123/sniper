import Std

namespace RankEightSidon100

abbrev Word (n : Nat) := Fin n → Int

def zeroWord (n : Nat) : Word n := fun _ => 0
def addWord {n : Nat} (a b : Word n) : Word n := fun i => a i + b i
def subWord {n : Nat} (a b : Word n) : Word n := fun i => a i - b i

def binary {n : Nat} (a : Word n) : Prop := ∀ i, a i = 0 ∨ a i = 1
def ternary {n : Nat} (a : Word n) : Prop := ∀ i, a i = -1 ∨ a i = 0 ∨ a i = 1
def disjoint {n : Nat} (a b : Word n) : Prop := ∀ i, a i = 0 ∨ b i = 0

def v1 {n : Nat} (a b c d : Word n) := subWord (addWord a b) (addWord c d)
def v2 {n : Nat} (a b c d : Word n) := subWord (addWord a c) (addWord b d)
def v3 {n : Nat} (a b c d : Word n) := subWord (addWord a d) (addWord b c)

/-- The three opposite-pair sums of four binary coordinates with even sum
    have pairwise disjoint nonzero supports. -/
theorem evenCoordinate (a b c d : Int)
    (ha : a = 0 ∨ a = 1) (hb : b = 0 ∨ b = 1)
    (hc : c = 0 ∨ c = 1) (hd : d = 0 ∨ d = 1)
    (h : (a+b+c+d)%2 = 0) :
    ((a+b-(c+d) = 0 ∨ a+c-(b+d) = 0) ∧
     (a+b-(c+d) = 0 ∨ a+d-(b+c) = 0) ∧
     (a+c-(b+d) = 0 ∨ a+d-(b+c) = 0)) := by
  rcases ha with ha|ha <;> rcases hb with hb|hb <;>
  rcases hc with hc|hc <;> rcases hd with hd|hd <;> omega

/-- Four distinct binary vectors whose parity sum vanishes force two
    nonzero disjoint-support vectors among their three opposite-pair sums.
    The hypothesis a differs from b,c,d suffices. -/
theorem evenFourDisjoint {n : Nat} (a b c d : Word n)
    (ha : binary a) (hb : binary b) (hc : binary c) (hd : binary d)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (h : ∀ i, (a i+b i+c i+d i)%2 = 0) :
    (v1 a b c d ≠ zeroWord n ∧ v2 a b c d ≠ zeroWord n ∧ disjoint (v1 a b c d) (v2 a b c d)) ∨
    (v1 a b c d ≠ zeroWord n ∧ v3 a b c d ≠ zeroWord n ∧ disjoint (v1 a b c d) (v3 a b c d)) ∨
    (v2 a b c d ≠ zeroWord n ∧ v3 a b c d ≠ zeroWord n ∧ disjoint (v2 a b c d) (v3 a b c d)) := by
  have p12 : disjoint (v1 a b c d) (v2 a b c d) := fun i =>
    (evenCoordinate (a i) (b i) (c i) (d i) (ha i) (hb i) (hc i) (hd i) (h i)).1
  have p13 : disjoint (v1 a b c d) (v3 a b c d) := fun i =>
    (evenCoordinate (a i) (b i) (c i) (d i) (ha i) (hb i) (hc i) (hd i) (h i)).2.1
  have p23 : disjoint (v2 a b c d) (v3 a b c d) := fun i =>
    (evenCoordinate (a i) (b i) (c i) (d i) (ha i) (hb i) (hc i) (hd i) (h i)).2.2
  have z12 : ¬ (v1 a b c d = zeroWord n ∧ v2 a b c d = zeroWord n) := by
    intro h0
    apply had
    funext i
    have h1 := congrFun h0.1 i
    have h2 := congrFun h0.2 i
    simp [v1,v2,subWord,addWord,zeroWord] at h1 h2
    omega
  have z13 : ¬ (v1 a b c d = zeroWord n ∧ v3 a b c d = zeroWord n) := by
    intro h0
    apply hac
    funext i
    have h1 := congrFun h0.1 i
    have h2 := congrFun h0.2 i
    simp [v1,v3,subWord,addWord,zeroWord] at h1 h2
    omega
  have z23 : ¬ (v2 a b c d = zeroWord n ∧ v3 a b c d = zeroWord n) := by
    intro h0
    apply hab
    funext i
    have h1 := congrFun h0.1 i
    have h2 := congrFun h0.2 i
    simp [v2,v3,subWord,addWord,zeroWord] at h1 h2
    omega
  by_cases h1 : v1 a b c d = zeroWord n
  · right; right
    exact ⟨fun h2 => z12 ⟨h1,h2⟩, fun h3 => z13 ⟨h1,h3⟩, p23⟩
  · by_cases h2 : v2 a b c d = zeroWord n
    · right; left
      exact ⟨h1, fun h3 => z23 ⟨h2,h3⟩, p13⟩
    · exact Or.inl ⟨h1,h2,p12⟩

/-- Actual semantic Sidon reduction for the integer points of a real
    subspace: closure under addition/subtraction and no disjoint nonzero
    support vectors imply the forbidden four-word parity relation. -/
theorem binarySidon {n : Nat} (W : Word n → Prop)
    (hadd : ∀ x y, W x → W y → W (addWord x y))
    (hsub : ∀ x y, W x → W y → W (subWord x y))
    (hinter : ∀ x y, W x → W y → x ≠ zeroWord n → y ≠ zeroWord n → ¬ disjoint x y)
    (a b c d : Word n) (wa : W a) (wb : W b) (wc : W c) (wd : W d)
    (ha : binary a) (hb : binary b) (hc : binary c) (hd : binary d)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) :
    ¬ (∀ i, (a i+b i+c i+d i)%2 = 0) := by
  intro h
  have w1 : W (v1 a b c d) := hsub _ _ (hadd _ _ wa wb) (hadd _ _ wc wd)
  have w2 : W (v2 a b c d) := hsub _ _ (hadd _ _ wa wc) (hadd _ _ wb wd)
  have w3 : W (v3 a b c d) := hsub _ _ (hadd _ _ wa wd) (hadd _ _ wb wc)
  rcases evenFourDisjoint a b c d ha hb hc hd hab hac had h with q|q|q
  · exact hinter _ _ w1 w2 q.1 q.2.1 q.2.2
  · exact hinter _ _ w1 w3 q.1 q.2.1 q.2.2
  · exact hinter _ _ w2 w3 q.1 q.2.1 q.2.2

/-- Distinct ternary directions with identical coordinate parities also
    contradict the intersecting property. This is the local lattice lemma. -/
theorem ternaryParityCoordinate (x y : Int)
    (hx : x = -1 ∨ x = 0 ∨ x = 1) (hy : y = -1 ∨ y = 0 ∨ y = 1)
    (h : x%2 = y%2) : x+y = 0 ∨ x-y = 0 := by
  rcases hx with hx|hx|hx <;> rcases hy with hy|hy|hy <;> omega

theorem ternaryParityDisjoint {n : Nat} (a b : Word n)
    (ha : ternary a) (hb : ternary b) (h : ∀ i, a i%2 = b i%2) :
    disjoint (addWord a b) (subWord a b) := fun i =>
  ternaryParityCoordinate (a i) (b i) (ha i) (hb i) (h i)

/-- Values of the first four nontrivial Walsh moments after removing the
    trivial character and dividing the Walsh sums by 2. -/
theorem momentConstants :
    ((256 : Int)-18)/2 = 119 ∧
    (256*18-18^2 : Int)/4 = 1071 ∧
    (256*(1+3*17)-18^3 : Int)/8 = 935 ∧
    (256*(18+6*153)-18^4 : Int)/16 = 8415 := by decide

/-- p_i and n_i count positive and negative scaled Walsh values of size i.
    These four moments force at most 60 absolute-two and 36 negative-three
    nontrivial characters, without assuming uniqueness of the maximal cap. -/
theorem histogramBounds (p1 n1 p2 n2 p3 n3 : Int)
    (hp1 : 0 ≤ p1) (hn1 : 0 ≤ n1) (_hp2 : 0 ≤ p2) (hn2 : 0 ≤ n2)
    (_hp3 : 0 ≤ p3) (hn3 : 0 ≤ n3)
    (h1 : p1-n1+2*(p2-n2)+3*(p3-n3) = 119)
    (h2 : p1+n1+4*(p2+n2)+9*(p3+n3) = 1071)
    (h3 : p1-n1+8*(p2-n2)+27*(p3-n3) = 935)
    (h4 : p1+n1+16*(p2+n2)+81*(p3+n3) = 8415) :
    p2+n2 ≤ 60 ∧ n3 ≤ 36 := by omega

/-- E_i count the absolute values on the 153 distinct pair-sum characters.
    The minimum Hamming distance excludes positive 2 and 3. Gram trace
    Cauchy-Schwarz for rank <= 9 gives the last hypothesis. -/
theorem gramContradiction (e0 e1 e2 e3 : Int)
    (he0 : 0 ≤ e0) (_he1 : 0 ≤ e1) (he2 : 0 ≤ e2) (he3 : 0 ≤ e3)
    (hs : e0+e1+e2+e3 = 153) (h2 : e2 ≤ 60) (h3 : e3 ≤ 36)
    (hgram : 26244 ≤ 9*(1458+2*(e1+4*e2+9*e3))) : False := by omega

#print axioms evenCoordinate
#print axioms evenFourDisjoint
#print axioms binarySidon
#print axioms ternaryParityCoordinate
#print axioms ternaryParityDisjoint
#print axioms momentConstants
#print axioms histogramBounds
#print axioms gramContradiction

end RankEightSidon100
