import Std

namespace Boundary74
abbrev Cell := Int × Int
abbrev Occupancy := Cell → Prop

def Adj (p q : Cell) : Prop :=
  q = (p.1 + 1, p.2) ∨ q = (p.1 - 1, p.2) ∨
  q = (p.1, p.2 + 1) ∨ q = (p.1, p.2 - 1)

def InBlock (p q : Cell) : Prop :=
  q = p ∨ q = (p.1 + 1,p.2) ∨ q = (p.1,p.2 + 1) ∨ q = (p.1 + 1,p.2 + 1)

def Fill (S : Occupancy) (p : Cell) : Prop :=
  S p ∧ S (p.1+1,p.2) ∧ S (p.1,p.2+1) ∧ S (p.1+1,p.2+1)

def Add (S : Occupancy) (x y : Cell) : Occupancy := fun p => S p ∨ p = x ∨ p = y

def New (S : Occupancy) (x y : Cell) (p : Cell) : Prop :=
  Fill (Add S x y) p ∧ ¬Fill S p

def HasNew (S : Occupancy) (x y : Cell) : Prop := ∃ p, New S x y p

def Align (P C : Occupancy) : Prop :=
  ∀ p, C p → (¬ ∃ q, P q) ∨ ∃ q, P q ∧ p.1 ≠ q.1 ∧ p.2 ≠ q.2

def Basic (S : Occupancy) (h : Cell) (oldHor : Prop) (P : Occupancy) (x y : Cell) : Prop :=
  Adj h x ∧ Adj x y ∧ ¬ S x ∧ ¬ S y ∧ Align P (New S x y) ∧
  (¬ HasNew S x y → ((x.1 = y.1) ↔ ¬oldHor))

def Legal (S : Occupancy) (h : Cell) (oldHor : Prop) (P : Occupancy) (x y : Cell) : Prop :=
  Basic S h oldHor P x y ∧
  ((∃ a b, Basic S h oldHor P a b ∧ HasNew S a b) → HasNew S x y)

def HalfPlane (S : Occupancy) : Prop := ∀ p, S p → 0 ≤ p.1

theorem new_incident {S : Occupancy} {x y p : Cell} (hn : New S x y p) :
    InBlock p x ∨ InBlock p y := by
  apply Classical.byContradiction
  intro h
  simp only [not_or, InBlock, not_or] at h
  rcases h with ⟨⟨hx0,hx1,hx2,hx3⟩,⟨hy0,hy1,hy2,hy3⟩⟩
  apply hn.2
  rcases hn.1 with ⟨h0,h1,h2,h3⟩
  exact ⟨h0.resolve_right (fun k => k.elim (fun e => hx0 e.symm) (fun e => hy0 e.symm)),
    h1.resolve_right (fun k => k.elim (fun e => hx1 e.symm) (fun e => hy1 e.symm)),
    h2.resolve_right (fun k => k.elim (fun e => hx2 e.symm) (fun e => hy2 e.symm)),
    h3.resolve_right (fun k => k.elim (fun e => hx3 e.symm) (fun e => hy3 e.symm))⟩

theorem new_row_nonneg {S : Occupancy} {x y p : Cell} (hs : HalfPlane S)
    (hx : 0 ≤ x.1) (hy : 0 ≤ y.1) (hn : New S x y p) : 0 ≤ p.1 := by
  rcases hn.1.1 with hp|hp|hp
  · exact hs p hp
  · simpa [hp] using hx
  · simpa [hp] using hy

theorem new_boundary_row {S : Occupancy} {x y p : Cell} (hs : HalfPlane S)
    (hx : x.1 = 0) (hy : y.1 = 0) (hn : New S x y p) : p.1 = 0 := by
  have hp := new_row_nonneg hs (by omega : 0 ≤ x.1) (by omega : 0 ≤ y.1) hn
  rcases new_incident hn with hi|hi
  · rcases hi with h|h|h|h <;> have he := congrArg Prod.fst h <;> (try simp at he) <;> omega
  · rcases hi with h|h|h|h <;> have he := congrArg Prod.fst h <;> (try simp at he) <;> omega

theorem align_row_impossible {P C : Occupancy} {p q0 : Cell} (hq0 : P q0)
    (hrow : ∀ q, P q → q.1 = p.1) (hc : C p) : ¬ Align P C := by
  intro ha
  rcases ha p hc with he | ⟨q,hq,hn,_⟩
  · exact he ⟨q0,hq0⟩
  · exact hn (hrow q hq).symm

theorem align_col_impossible {P C : Occupancy} {p q0 : Cell} (hq0 : P q0)
    (hcol : ∀ q, P q → q.2 = p.2) (hc : C p) : ¬ Align P C := by
  intro ha
  rcases ha p hc with he | ⟨q,hq,_,hn⟩
  · exact he ⟨q0,hq0⟩
  · exact hn (hcol q hq).symm

-- Only the square directly above two fresh exterior cells can complete.
theorem exterior_exact {S : Occupancy} (hs : HalfPlane S) (c : Int)
    (h0 : S (0,c)) (h1 : S (0,c+1)) (p : Cell) :
    New S (-1,c+1) (-1,c) p ↔ p = (-1,c) := by
  constructor
  · intro hn
    have hi := new_incident hn
    rcases p with ⟨r,s⟩
    simp [InBlock] at hi
    have hr : r = -1 ∨ r = -2 := by omega
    have hsn : ∀ q : Cell, q.1 < 0 → ¬ S q := fun q hq hocc => by have := hs q hocc; omega
    rcases hr with hr|hr
    · subst r
      have hc : s = c-1 ∨ s = c ∨ s = c+1 := by omega
      rcases hc with hc|hc|hc
      · subst s
        have hh := hn.1.1
        simp [Add, hsn (-1,c-1) (by decide : (-1 : Int) < 0)] at hh
        omega
      · subst s; rfl
      · subst s
        have hh := hn.1.2.2.1
        simp [Add, hsn (-1,c+1+1) (by decide : (-1 : Int) < 0)] at hh
        omega
    · subst r
      have hh := hn.1.1
      simp [Add, hsn (-2,s) (by decide : (-2 : Int) < 0)] at hh
  · intro hp; subst p
    have he : ¬ S (-1,c) := fun h => by have := hs (-1,c) h; omega
    refine ⟨?_, fun hh => he hh.1⟩
    simp [Fill, Add, h0, h1]

theorem exterior_forcing {S P : Occupancy} (hs : HalfPlane S) (c : Int)
    (h0 : S (0,c)) (h1 : S (0,c+1)) (oldHor : Prop)
    (ha : (¬ ∃ q, P q) ∨ ∃ q, P q ∧ (-1 : Int) ≠ q.1 ∧ c ≠ q.2) :
    Basic S (0,c+1) oldHor P (-1,c+1) (-1,c) ∧ HasNew S (-1,c+1) (-1,c) := by
  have hnew : New S (-1,c+1) (-1,c) (-1,c) := (exterior_exact hs c h0 h1 _).2 rfl
  have hn : HasNew S (-1,c+1) (-1,c) := ⟨_,hnew⟩
  refine ⟨⟨?_,?_,?_,?_,?_,fun h => False.elim (h hn)⟩,hn⟩
  · simp [Adj]
  · simp [Adj]
  · intro h; have := hs (-1,c+1) h; omega
  · intro h; have := hs (-1,c) h; omega
  · intro p hp
    have he := (exterior_exact hs c h0 h1 p).1 hp
    subst p; exact ha

-- The two-cell boundary extension creates a nonempty memory confined to row 0.
theorem extension_memory {S : Occupancy} (hs : HalfPlane S)
    (hv : S (0,-1)) (hz : S (1,-1)) (hu : S (1,0)) (hw : ¬ S (0,0)) :
    New S (0,0) (0,1) (0,-1) ∧ ∀ p, New S (0,0) (0,1) p → p.1 = 0 := by
  constructor
  · simp [New, Fill, Add, hv, hz, hu, hw]
  · intro p hp
    exact new_boundary_row hs rfl rfl hp

-- Any completing move at the escape (0,2),(1,2) has exactly this possible block.
theorem escape_new_unique {S : Occupancy} (hs : HalfPlane S)
    (h11 : ¬ S (1,1)) (h03 : ¬ S (0,3)) {p : Cell}
    (hn : New S (0,2) (1,2) p) : p = (1,2) := by
  have hi := new_incident hn
  have hr := new_row_nonneg hs (by decide : 0 ≤ (0 : Int)) (by decide : 0 ≤ (1 : Int)) hn
  rcases p with ⟨r,c⟩
  simp [InBlock] at hi
  have hcases : (r=0 ∧ c=1) ∨ (r=0 ∧ c=2) ∨ (r=1 ∧ c=1) ∨ (r=1 ∧ c=2) := by omega
  rcases hcases with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · have hh := hn.1.2.1
    simp [Add, h11] at hh
  · have hh := hn.1.2.2.1
    simp [Add, h03] at hh
  · have hh := hn.1.1
    simp [Add, h11] at hh
  · rfl

-- Exact local classification after a two-cell extension of an already filled side.
theorem extension_next {S P : Occupancy} (hs : HalfPlane S)
    (h00 : S (0,0)) (h01 : S (0,1)) (h10 : S (1,0))
    (h02 : ¬ S (0,2)) (h03 : ¬ S (0,3))
    (hp0 : P (0,-1)) (hP : ∀ p, P p → p.1 = 0)
    {x y : Cell} (hx : 0 ≤ x.1) (hy : 0 ≤ y.1)
    (hl : Legal S (0,1) True P x y) :
    x = (0,2) ∧ y = (1,2) ∧ ¬ S (1,1) ∧
      New S (0,2) (1,2) (1,2) ∧
      (∀ p, New S (0,2) (1,2) p → p = (1,2)) ∧ S (2,2) := by
  obtain ⟨⟨hxa,hya,hxf,hyf,ha,hperp⟩,hf⟩ := hl
  simp [Adj] at hxa
  have hxo : x = (0,2) := by
    rcases hxa with h|h|h|h
    · subst x
      exfalso
      have hn : New S (1,1) y (0,0) := by
        refine ⟨?_, fun k => hxf k.2.2.2⟩
        simp [Fill, Add, h00, h01, h10]
      exact align_row_impossible hp0 (fun q hq => hP q hq) hn ha
    · subst x; simp at hx
    · exact h
    · subst x; exact False.elim (hxf h00)
  subst x
  simp [Adj] at hya
  have hyo : y = (1,2) := by
    rcases hya with h|h|h|h
    · exact h
    · subst y; simp at hy
    · subst y
      exfalso
      have hn : ¬ HasNew S (0,2) (0,3) := by
        rintro ⟨p,hp⟩
        have hr := new_boundary_row hs rfl rfl hp
        exact align_row_impossible hp0 (fun q hq => (hP q hq).trans hr.symm) hp ha
      have hk := (hperp hn).1 (by rfl : (0 : Int) = 0)
      exact hk True.intro
    · subst y; exact False.elim (hyf h01)
  subst y
  have h11 : ¬ S (1,1) := by
    intro h
    have hn : New S (0,2) (1,2) (0,1) := by
      refine ⟨?_, fun k => h02 k.2.2.1⟩
      simp [Fill, Add, h01, h]
    exact align_row_impossible hp0 (fun q hq => hP q hq) hn ha
  have hext := exterior_forcing hs 0 h00 h01 True (Or.inr ⟨(0,-1),hp0,by decide,by decide⟩)
  have hn : HasNew S (0,2) (1,2) := hf ⟨_,_,hext⟩
  obtain ⟨p,hp⟩ := hn
  have huniq := escape_new_unique hs h11 h03 hp
  subst p
  have h22 := hp.1.2.1
  simp [Add] at h22
  exact ⟨rfl,rfl,h11,hp,fun p hn => escape_new_unique hs h11 h03 hn,h22⟩

-- If the residual-path leaf is next, its compulsory move violates alignment.
theorem leaf_move_illegal {S P : Occupancy} (h11 : ¬ S (1,1))
    (h12 : S (1,2)) (h22 : S (2,2)) (hp : P (1,2))
    (hP : ∀ p, P p → p = (1,2)) (oldHor : Prop) :
    ¬ Basic S (1,2) oldHor P (1,1) (2,1) := by
  intro hb
  have hn : New S (1,1) (2,1) (1,1) := by
    refine ⟨?_, fun h => h11 h.1⟩
    simp [Fill, Add, h12, h22]
  exact align_row_impossible hp (fun p h => by rw [hP p h]) hn hb.2.2.2.2.1

-- An internal vertex of an injective path has two different path neighbours.
theorem internal_two_neighbors (f : Nat → Cell) (n i : Nat)
    (hi : 0 < i) (hn : i+1 < n)
    (ha : ∀ j, j+1 < n → Adj (f j) (f (j+1)))
    (hinj : ∀ a b, a < n → b < n → f a = f b → a = b) :
    ∃ a b, a ≠ b ∧ Adj a (f i) ∧ Adj (f i) b ∧
      (∃ j, j < n ∧ a = f j) ∧ (∃ j, j < n ∧ b = f j) := by
  refine ⟨f (i-1), f (i+1), ?_, ?_, ha i hn, ⟨i-1, by omega,rfl⟩,⟨i+1,hn,rfl⟩⟩
  · intro h; have := hinj (i-1) (i+1) (by omega) hn h; omega
  · have h := ha (i-1) (by omega)
    have he : i-1+1=i := by omega
    rwa [he] at h

def Parity (p : Cell) : Int := (p.1+p.2)%2

theorem adjacent_parity {p q : Cell} (h : Adj p q) :
    Parity q = (Parity p+1)%2 := by
  rcases h with h|h|h|h <;> subst q <;> simp [Parity] <;> omega

theorem path_parity (f : Nat → Cell) (ha : ∀ j, Adj (f j) (f (j+1))) (i : Nat) :
    Parity (f i) = (Parity (f 0) + (i : Int))%2 := by
  induction i with
  | zero => simp [Parity]
  | succ i ih => rw [adjacent_parity (ha i), ih]; omega

#print axioms new_incident
#print axioms new_boundary_row
#print axioms exterior_exact
#print axioms exterior_forcing
#print axioms extension_memory
#print axioms escape_new_unique
#print axioms extension_next
#print axioms leaf_move_illegal
#print axioms internal_two_neighbors
#print axioms path_parity
end Boundary74
