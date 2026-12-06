import Std

namespace NowhereZeroStarTilesAgent62

/-- The ordinary additive Abelian group laws needed here. -/
class Ag (G : Type) extends Add G, Neg G, OfNat G 0 where
  assoc : ∀ a b c : G, (a+b)+c = a+(b+c)
  comm : ∀ a b : G, a+b=b+a
  zadd : ∀ a : G, 0+a=a
  azero : ∀ a : G, a+0=a
  aneg : ∀ a : G, a+ -a=0
  negadd : ∀ a b : G, -(a+b)= -a + -b
  nneg : ∀ a : G, - -a=a
  nz : -(0:G)=0

variable {G : Type} [Ag G]
instance : Std.Associative (fun a b : G => a+b) := ⟨Ag.assoc⟩
instance : Std.Commutative (fun a b : G => a+b) := ⟨Ag.comm⟩
attribute [simp] Ag.zadd Ag.azero Ag.aneg Ag.negadd Ag.nneg Ag.nz

def Atom := Fin 4 × Bool × Fin 3
instance : DecidableEq Atom := inferInstanceAs (DecidableEq (Fin 4 × Bool × Fin 3))

def pos (i : Fin 4) (t : Fin 3) : Atom := (i,true,t)
def neg (i : Fin 4) (t : Fin 3) : Atom := (i,false,t)

def offset (h : G) (t : Fin 3) : G :=
  if t.val = 0 then 0 else if t.val = 1 then h else h+h

def value (x : Fin 4 → G) (h : G) (a : Atom) : G :=
  let y := x a.1 + offset h a.2.2
  if a.2.1 then y else -y

/-- Each row is center, then three leaf weights. -/
def rows : List (Atom × Atom × Atom × Atom) :=
  [(pos 1 0, pos 1 1, pos 0 0, neg 0 1),
   (pos 2 0, pos 2 1, pos 0 1, neg 0 2),
   (pos 3 0, pos 3 1, pos 0 2, neg 0 0),
   (neg 1 2, neg 1 0, neg 1 1, pos 1 2),
   (neg 2 2, neg 2 0, neg 2 1, pos 2 2),
   (neg 3 2, neg 3 0, neg 3 1, pos 3 2)]

def flatten : List Atom := rows.flatMap (fun (c,a,b,d) => [c,a,b,d])

theorem row_atoms_nodup : flatten.Nodup := by decide

theorem row_atoms_cover (a : Atom) : a ∈ flatten := by
  obtain ⟨i,s,t⟩ := a
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
    have hh : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
    rcases hh with hh|hh|hh|hh
    · exact Or.inl (Fin.ext hh)
    · exact Or.inr (Or.inl (Fin.ext hh))
    · exact Or.inr (Or.inr (Or.inl (Fin.ext hh)))
    · exact Or.inr (Or.inr (Or.inr (Fin.ext hh)))
  have ht : t = 0 ∨ t = 1 ∨ t = 2 := by
    have hh : t.val = 0 ∨ t.val = 1 ∨ t.val = 2 := by omega
    rcases hh with hh|hh|hh
    · exact Or.inl (Fin.ext hh)
    · exact Or.inr (Or.inl (Fin.ext hh))
    · exact Or.inr (Or.inr (Fin.ext hh))
  rcases hi with rfl|rfl|rfl|rfl <;> rcases ht with rfl|rfl|rfl <;> cases s <;>
    first | (change (pos _ _) ∈ flatten; decide) | (change (neg _ _) ∈ flatten; decide)

theorem cross0 (a b h : G) : b+h+a + -(a+h)=b := by
  simp only [Ag.negadd]
  calc
    b + h + a + (-a + -h) = b + (a + -a) + (h + -h) := by ac_rfl
    _ = b := by simp

theorem cross1 (a b h : G) : (b+h)+(a+h) + -(a+(h+h))=b := by
  simp only [Ag.negadd]
  calc
    (b+h)+(a+h)+(-a+(-h + -h)) = b + (a + -a) + (h + -h) + (h + -h) := by ac_rfl
    _ = b := by simp

theorem cross2 (a b h : G) (h3 : h+h+h=0) : (b+h)+(a+(h+h)) + -a=b := by
  calc
    (b+h)+(a+(h+h))+ -a = b + (a+ -a) + (h+h+h) := by ac_rfl
    _ = b := by simp [h3]

theorem two_h (h : G) (h3 : h+h+h=0) : h+h = -h := by
  have eq := congrArg (fun y : G => y + -h) h3
  rw [Ag.assoc (h+h) h (-h), Ag.aneg, Ag.azero, Ag.zadd] at eq
  exact eq

theorem inner (b h : G) (h3 : h+h+h=0) :
    -b + -(b+h) + (b+(h+h)) = -(b+(h+h)) := by
  have hh : -(h+h) = h := by rw [two_h h h3, Ag.nneg]
  calc
    -b + -(b+h) + (b+(h+h)) = -b + h := by
      simp only [Ag.negadd]
      calc
        -b+(-b+ -h)+(b+(h+h)) = -b + (b + -b) + (h + -h) + h := by ac_rfl
        _ = -b+h := by simp
    _ = -(b+(h+h)) := by rw [Ag.negadd, hh]

/-- All six center/leaf relations hold in any Abelian group. -/
theorem row_sums (x : Fin 4 → G) (h : G) (h3 : h+h+h=0)
    (r : Atom × Atom × Atom × Atom) (hr : r ∈ rows) :
    value x h r.2.1 + value x h r.2.2.1 + value x h r.2.2.2 = value x h r.1 := by
  simp only [rows, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with hr|hr|hr|hr|hr|hr <;> subst r
  · simpa [value, pos, neg, offset] using cross0 (x 0) (x 1) h
  · simpa [value, pos, neg, offset] using cross1 (x 0) (x 2) h
  · simpa [value, pos, neg, offset] using cross2 (x 0) (x 3) h h3
  · simpa [value, pos, neg, offset] using inner (x 1) h h3
  · simpa [value, pos, neg, offset] using inner (x 2) h h3
  · simpa [value, pos, neg, offset] using inner (x 3) h h3

theorem map_nodup {A B : Type} (f : A → B) (hf : Function.Injective f)
    (l : List A) (hl : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨ha,ht⟩ := List.nodup_cons.mp hl
    apply List.nodup_cons.mpr
    refine ⟨?_,ih ht⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact ha ((hf he) ▸ hb)

/-- Actual group labels are all distinct, nonzero, cover the four inverse
coset-pairs, and give the weight relation for every star. The injectivity
and nonzero assumptions are exactly the disjoint nonzero quotient cosets
and order-three subgroup hypothesis (verified analytically). -/
theorem star_tile (x : Fin 4 → G) (h : G) (h3 : h+h+h=0)
    (hi : Function.Injective (value x h)) (hn : ∀ a, value x h a ≠ 0) :
    (flatten.map (value x h)).Nodup ∧
    (∀ y : G, y ∈ flatten.map (value x h) ↔ ∃ a : Atom, value x h a = y) ∧
    (∀ y ∈ flatten.map (value x h), y ≠ 0) ∧
    (∀ r ∈ rows, value x h r.2.1 + value x h r.2.2.1 + value x h r.2.2.2 = value x h r.1) := by
  refine ⟨?_, ?_, ?_, row_sums x h h3⟩
  · exact map_nodup _ hi _ row_atoms_nodup
  · intro y
    constructor
    · intro hy
      obtain ⟨a,_,he⟩ := List.mem_map.mp hy
      exact ⟨a,he⟩
    · rintro ⟨a,ha⟩
      exact List.mem_map.mpr ⟨a,row_atoms_cover a,ha⟩
  · intro y hy
    obtain ⟨a,_,ha⟩ := List.mem_map.mp hy
    rw [← ha]
    exact hn a

/-- Reserve packets of four inverse coset pairs (six four-stars each),
round the quotient sextuple count up to a whole block, and reserve two
triples of each type at a time. At most 38 extra labels are used. -/
theorem budget (e a z p n : Nat) (heq : n=4*e+3*a+3*z+2*p) :
    18*((4*((e+5)/6)+2)/3) + 6*((a+1)/2) + 6*((z+1)/2) + 2*p ≤ n+38 := by omega

/-- For any order m divisible by 3 and odd, q=m/3 is odd and the lifted
Skolem sextuples cover all but at most 15 labels. -/
theorem lifted_capacity (m q : Nat) (hm : m=3*q) (hq : q%2=1) :
    m ≤ 18*((q-1)/6)+15 := by omega

/-- A suitable group order lies within 58 of the vertex count. -/
theorem choose_order (n : Nat) : ∃ m : Nat, m%6=3 ∧ n+53≤m ∧ m≤n+58 := by
  refine ⟨6*((n+55)/6)+3, ?_, ?_, ?_⟩ <;> omega

#print axioms row_sums
#print axioms star_tile
#print axioms budget
#print axioms lifted_capacity
#print axioms choose_order

end NowhereZeroStarTilesAgent62
