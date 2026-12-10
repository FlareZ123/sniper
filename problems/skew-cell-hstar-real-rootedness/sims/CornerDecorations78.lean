import Std
namespace CornerDecorations78

/- The coordinatewise order on skew cells. Top decoration has all its columns
   at least L (the last A column), bottom decoration has all columns at most x
   (the first B column). r is the A row. -/
abbrev Cell := Nat × Nat
def cle (p q : Cell) : Prop := p.1 ≤ q.1 ∧ p.2 ≤ q.2
def inc (p q : Cell) : Prop := ¬ cle p q ∧ ¬ cle q p

theorem northEastToA (p : Cell) (r L a : Nat)
    (hr : p.1 < r) (hc : L ≤ p.2) (ha : a ≤ L) :
    cle p (r,a) ↔ p.2 = L ∧ a = L := by
  simp [cle]; omega

theorem bToSouthWest (p : Cell) (r x b : Nat)
    (hr : r+1 < p.1) (hc : p.2 ≤ x) (hb : x ≤ b) :
    cle (r+1,b) p ↔ p.2 = x ∧ b = x := by
  simp [cle]; omega

theorem farCorners (p q : Cell) (r x L : Nat)
    (hp : p.1 < r ∧ L ≤ p.2) (hq : r+1 < q.1 ∧ q.2 ≤ x)
    (hx : x < L) : inc p q := by
  rcases hp with ⟨hp1,hp2⟩
  rcases hq with ⟨hq1,hq2⟩
  simp [inc,cle]; omega

theorem northEastNotB (p : Cell) (r L b : Nat)
    (hr : p.1 < r) (hc : L ≤ p.2) (hb : b < L) : inc p (r+1,b) := by
  simp [inc,cle]; omega

theorem aNotSouthWest (p : Cell) (r x a : Nat)
    (hr : r+1 < p.1) (hc : p.2 ≤ x) (ha : x < a) : inc (r,a) p := by
  simp [inc,cle]; omega

/- The chosen cells A=(r,L-1), B=(r+1,x+1) augment any antichains
   of the two decorations. The theorem explicitly supplies all cross pairs. -/
theorem augmentAntichain (p q : Cell) (r x L : Nat)
    (hp : p.1 < r ∧ L ≤ p.2) (hq : r+1 < q.1 ∧ q.2 ≤ x)
    (hgap : x+2 < L) :
    inc p (r,L-1) ∧ inc p (r+1,x+1) ∧
    inc (r,L-1) (r+1,x+1) ∧ inc (r,L-1) q ∧
    inc (r+1,x+1) q ∧ inc p q := by
  rcases hp with ⟨hp1,hp2⟩
  rcases hq with ⟨hq1,hq2⟩
  simp [inc,cle]; omega

/- Inserting one naturally labeled vertex into a linear extension can increase
   the number of descents by at most one. For an extreme label in an interior
   gap, the increment is exactly one minus the old descent indicator. -/
def d (a b : Nat) : Nat := if b < a then 1 else 0

theorem dLeOne (a b : Nat) : d a b ≤ 1 := by
  unfold d; split <;> omega

theorem insertionLocal (a b z : Nat) : d a z + d z b ≤ d a b + 1 := by
  unfold d; split <;> split <;> split <;> omega

theorem lowInsertion (a b z : Nat) (h1 : z < a) (h2 : z < b) :
    d a z + d z b = 1 := by simp [d,h1,show ¬ b < z by omega]

theorem highInsertion (a b z : Nat) (h1 : a < z) (h2 : b < z) :
    d a z + d z b = 1 := by simp [d,h2,show ¬ z < a by omega]

def descs : List Nat → Nat
  | a :: b :: xs => d a b + descs (b::xs)
  | _ => 0

def insert (z : Nat) : Nat → List Nat → List Nat
  | 0, xs => z::xs
  | _+1, [] => [z]
  | i+1, a::xs => a :: insert z i xs

theorem insertBound (z : Nat) (i : Nat) (xs : List Nat) :
    descs (insert z i xs) ≤ descs xs + 1 := by
  induction xs generalizing i with
  | nil => cases i <;> simp [insert,descs]
  | cons a xs ih =>
    cases i with
    | zero =>
      cases xs with
      | nil => simp [insert,descs]; exact dLeOne z a
      | cons b ys =>
        simp [insert,descs]; have := dLeOne z a; omega
    | succ i =>
      cases xs with
      | nil =>
        cases i <;> simp [insert,descs] <;> exact dLeOne a z
      | cons b ys =>
        cases i with
        | zero =>
          simp [insert,descs]; have := insertionLocal a b z; omega
        | succ k =>
          have h := ih (k+1)
          simp [insert] at h ⊢
          cases ys with
          | nil =>
            simp [descs] at h ⊢
            omega
          | cons c zs =>
            simp [descs] at h ⊢
            omega

/- Inserting the same fixed list of labels one at a time gives the degree bound
   for arbitrary finite decorations, without requiring the labels to be extreme. -/
def insertAll : List (Nat × Nat) → List Nat → List Nat
  | [], xs => xs
  | (z,i)::zs, xs => insertAll zs (insert z i xs)

theorem insertAllBound (zs : List (Nat × Nat)) (xs : List Nat) :
    descs (insertAll zs xs) ≤ descs xs + zs.length := by
  induction zs generalizing xs with
  | nil => simp [insertAll]
  | cons p zs ih =>
    simp [insertAll]
    have h := ih (insert p.1 p.2 xs)
    have h' := insertBound p.1 p.2 xs
    omega

/- The binary BA pairs are disjoint. Greedily deleting the matched pair never
   loses another BA pair, since a B cannot also be its A endpoint. -/
def numA : List Bool → Nat
  | [] => 0
  | a::xs => (if a then 0 else 1) + numA xs
def numB : List Bool → Nat
  | [] => 0
  | a::xs => (if a then 1 else 0) + numB xs

def ba : List Bool → Nat
  | true::false::xs => 1 + ba xs
  | _::xs => ba xs
  | [] => 0

theorem baCounts (xs : List Bool) : ba xs ≤ numA xs ∧ ba xs ≤ numB xs := by
  induction xs using ba.induct with
  | case1 xs ih =>
    simp [ba,numA,numB]; omega
  | case2 a xs h ih =>
    simp [ba,numA,numB]; split <;> omega
  | case3 => simp [ba,numA,numB]

theorem leadingA (k : Nat) (xs : List Bool) :
    ba (List.replicate k false ++ xs) + k ≤ numA (List.replicate k false ++ xs) := by
  induction k with
  | zero => simpa using (baCounts xs).1
  | succ k ih =>
    simp [List.replicate_succ,ba,numA] at *; omega

theorem baAppendTrue (xs : List Bool) : ba (xs ++ [true]) = ba xs := by
  induction xs using ba.induct with
  | case1 xs ih => simp [ba,ih]
  | case2 a xs h ih =>
    cases a with
    | false => simp [ba,ih]
    | true =>
      cases xs with
      | nil => simp [ba]
      | cons b ys => cases b <;> simp_all [ba]
  | case3 => simp [ba]

theorem numBAppendTrue (xs : List Bool) : numB (xs ++ [true]) = numB xs + 1 := by
  induction xs with
  | nil => simp [numB]
  | cons a xs ih => simp [numB,ih,Nat.add_assoc]

theorem trailingB (k : Nat) (xs : List Bool) :
    ba (xs ++ List.replicate k true) + k ≤ numB (xs ++ List.replicate k true) := by
  induction k with
  | zero => simpa using (baCounts xs).2
  | succ k ih =>
    rw [List.replicate_succ', ← List.append_assoc, baAppendTrue, numBAppendTrue]
    omega

end CornerDecorations78
#print axioms CornerDecorations78.augmentAntichain
#print axioms CornerDecorations78.insertAllBound
#print axioms CornerDecorations78.leadingA
#print axioms CornerDecorations78.trailingB
