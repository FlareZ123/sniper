import Lean

namespace CellChain108
abbrev Bit := Fin 2
abbrev Res := Fin 4

def mod4 (n : Nat) : Res := ⟨n % 4, Nat.mod_lt _ (by decide)⟩
def x (l a p i : Bit) : Res := mod4 (a.val + 1 + p.val + i.val + 2*l.val)
def y (r b p i : Bit) : Res := mod4 (b.val + 1 + p.val + (1-i.val) + 2*r.val)
def bad (l a : Bit) : Res := mod4 (a.val + 2 + 2*l.val)

structure Cell where
  l : Bit
  r : Bit
  deriving DecidableEq

abbrev step (c : Cell) (a : Bit) (U : Res) (b : Bit) (Y : Res) : Prop :=
  ∃ p i : Bit, x c.l a p i ≠ U ∧ x c.l a p i ≠ y c.r b p i ∧ y c.r b p i = Y

abbrev pair (c : Cell) (a b : Bit) (X Y : Res) : Prop :=
  ∃ p i : Bit, x c.l a p i = X ∧ y c.r b p i = Y ∧ X ≠ Y

abbrev two (P : Res → Prop) : Prop := ∃ Y Z, Y ≠ Z ∧ P Y ∧ P Z

abbrev resp (c : Cell) (a : Bit) (U : Res) (b : Bit) (V : Res) : Prop :=
  ∃ Y, step c a U b Y ∧ Y ≠ V

theorem step_total : ∀ l r a b : Bit, ∀ U : Res, ∃ Y : Res, step ⟨l,r⟩ a U b Y := by decide

theorem bad_forces : ∀ l r a b : Bit, ∀ Y : Res,
    step ⟨l,r⟩ a (bad l a) b Y → Y = bad r b := by decide

theorem nonbad_same : ∀ l r a : Bit, ∀ U : Res,
    U ≠ bad l a → two (step ⟨l,r⟩ a U a) := by decide

theorem pair_two : ∀ l r a b : Bit,
    ∃ Y Z : Res, Y ≠ Z ∧ (∃ X, pair ⟨l,r⟩ a b X Y) ∧ (∃ X, pair ⟨l,r⟩ a b X Z) := by decide

theorem bad_distinct : ∀ l r a : Bit, l ≠ r → bad l a ≠ bad r a := by decide

theorem singleton_anti_escape : ∀ l r a b : Bit, ∀ U V : Res,
    U.val % 2 ≠ a.val → V.val % 2 ≠ b.val →
      resp ⟨l,r⟩ a U b V ∨ resp ⟨l,r⟩ a (mod4 (U.val+2)) b (mod4 (V.val+2)) := by decide

theorem same_bits_anti : ∀ l r a : Bit, ∀ U V : Res,
    U.val % 2 ≠ a.val → V.val % 2 ≠ a.val → resp ⟨l,r⟩ a U a V := by decide

def run : List Cell → Bit → Res → Bit → Res → Prop
  | [], a,U,b,Y => a=b ∧ U=Y
  | c::cs, a,U,b,Y => ∃ t : Bit, ∃ T : Res, step c a U t T ∧ run cs t T b Y

theorem append_run (xs ys : List Cell) (a : Bit) (U : Res) (b : Bit) (Y : Res) :
  run (xs++ys) a U b Y ↔ ∃ t : Bit, ∃ T : Res, run xs a U t T ∧ run ys t T b Y := by
  induction xs generalizing a U with
  | nil =>
    constructor
    · intro h
      exact ⟨a,U,⟨rfl,rfl⟩,h⟩
    · rintro ⟨t,T,⟨rfl,rfl⟩,h⟩
      exact h
  | cons c cs ih =>
    simp only [List.cons_append, run]
    constructor
    · rintro ⟨t,T,h,h'⟩
      rcases (ih t T).mp h' with ⟨t',T',h1,h2⟩
      exact ⟨t',T',⟨t,T,h,h1⟩,h2⟩
    · rintro ⟨t,T,⟨t',T',h,h1⟩,h2⟩
      exact ⟨t',T',h,(ih t' T').mpr ⟨t,T,h1,h2⟩⟩

theorem singleton_run (c : Cell) : run [c] a U b Y ↔ step c a U b Y := by
  constructor
  · rintro ⟨t,T,h,⟨rfl,rfl⟩⟩
    exact h
  · intro h
    exact ⟨b,Y,h,⟨rfl,rfl⟩⟩

def wide (cs : List Cell) (a : Bit) (U : Res) : Prop :=
  ∀ b : Bit, two (run cs a U b)

def narrow (cs : List Cell) (a : Bit) (U : Res) (r : Bit) : Prop :=
  ∀ b : Bit, ∀ Y : Res, run cs a U b Y ↔ Y = bad r b

-- Two distinct incoming exterior residues allow every internal proper pair.
theorem combine_two (c : Cell) (t b : Bit) (P : Res → Prop) (h : two P) :
    two (fun Y => ∃ T, P T ∧ step c t T b Y) := by
  rcases h with ⟨T,T',hneq,hT,hT'⟩
  rcases pair_two c.l c.r t b with ⟨Y,Z,hYZ,⟨X,p,i,hX,hY,hXY⟩,⟨X',p',i',hX',hZ,hX'Z⟩⟩
  have get : ∀ X : Res, ∃ Q, P Q ∧ X ≠ Q := by
    intro X
    by_cases h : X=T
    · exact ⟨T',hT',h ▸ hneq⟩
    · exact ⟨T,hT,h⟩
  rcases get X with ⟨Q,hQ,hXQ⟩
  rcases get X' with ⟨Q',hQ',hX'Q'⟩
  exact ⟨Y,Z,hYZ,⟨Q,hQ,p,i,hX ▸ hXQ,hX ▸ hY ▸ hXY,hY⟩,⟨Q',hQ',p',i',hX' ▸ hX'Q',hX' ▸ hZ ▸ hX'Z,hZ⟩⟩

theorem wide_append (cs : List Cell) (c : Cell) (a : Bit) (U : Res) (h : wide cs a U) : wide (cs++[c]) a U := by
  intro b
  rcases combine_two c b b (run cs a U b) (h b) with ⟨Y,Z,hYZ,⟨T,hT,hY⟩,⟨T',hT',hZ⟩⟩
  exact ⟨Y,Z,hYZ,(append_run cs [c] a U b Y).mpr ⟨b,T,hT,(singleton_run c).mpr hY⟩,
    (append_run cs [c] a U b Z).mpr ⟨b,T',hT',(singleton_run c).mpr hZ⟩⟩

theorem narrow_append_match (cs : List Cell) (c : Cell) (a : Bit) (U : Res) (r : Bit)
    (h : narrow cs a U r) (hm : r=c.l) : narrow (cs++[c]) a U c.r := by
  intro b Y
  constructor
  · intro hrun
    rcases (append_run cs [c] a U b Y).mp hrun with ⟨t,T,hT,hs⟩
    have he := (h t T).mp hT
    have hb : T=bad c.l t := hm ▸ he
    rw [hb] at hs
    exact bad_forces c.l c.r t b Y ((singleton_run c).mp hs)
  · intro he
    rcases step_total c.l c.r b b (bad c.l b) with ⟨Z,hZ⟩
    have hz := bad_forces c.l c.r b b Z hZ
    have hzy : Z=Y := hz.trans he.symm
    rw [hzy] at hZ
    exact (append_run cs [c] a U b Y).mpr ⟨b,bad c.l b,(h b _).mpr (hm ▸ rfl),(singleton_run c).mpr hZ⟩

theorem narrow_append_mismatch (cs : List Cell) (c : Cell) (a : Bit) (U : Res) (r : Bit)
    (h : narrow cs a U r) (hm : r≠c.l) : wide (cs++[c]) a U := by
  intro b
  rcases nonbad_same c.l c.r b (bad r b) (bad_distinct r c.l b hm) with ⟨Y,Z,hYZ,hY,hZ⟩
  exact ⟨Y,Z,hYZ,(append_run cs [c] a U b Y).mpr ⟨b,bad r b,(h b _).mpr rfl,(singleton_run c).mpr hY⟩,
    (append_run cs [c] a U b Z).mpr ⟨b,bad r b,(h b _).mpr rfl,(singleton_run c).mpr hZ⟩⟩

theorem singleton_bad_narrow (c : Cell) (a : Bit) : narrow [c] a (bad c.l a) c.r := by
  intro b Y
  constructor
  · intro h
    exact bad_forces c.l c.r a b Y ((singleton_run c).mp h)
  · intro h
    rcases step_total c.l c.r a b (bad c.l a) with ⟨Z,hZ⟩
    have e : Z=Y := (bad_forces c.l c.r a b Z hZ).trans h.symm
    subst Z
    exact (singleton_run c).mpr hZ

theorem two_cell_nonbad (c d : Cell) (a : Bit) (U : Res) (h : U≠bad c.l a) : wide [c,d] a U := by
  intro b
  rcases combine_two d a b (step c a U a) (nonbad_same c.l c.r a U h) with ⟨Y,Z,hYZ,⟨T,hT,hY⟩,⟨T',hT',hZ⟩⟩
  exact ⟨Y,Z,hYZ,⟨a,T,hT,(singleton_run d).mpr hY⟩,⟨a,T',hT',(singleton_run d).mpr hZ⟩⟩

def joins (cs : List Cell) : Bool := match cs with
  | [] => true
  | [_] => true
  | c::d::rest => decide (c.r=d.l) && joins (d::rest)

-- Stronger inductive invariant: a matched chain started in its bad state is narrow;
-- all other chains of length at least two are wide.
def chain (c : Cell) (cs : List Cell) : List Cell := c::cs

def matchingFrom : Bit → List Cell → Prop
  | _, [] => True
  | r, c::cs => r=c.l ∧ matchingFrom c.r cs

def lastRight (r : Bit) : List Cell → Bit
  | [] => r
  | c::cs => lastRight c.r cs

theorem matching_snoc (r : Bit) (cs : List Cell) (c : Cell) :
    matchingFrom r (cs++[c]) ↔ matchingFrom r cs ∧ lastRight r cs = c.l := by
  induction cs generalizing r with
  | nil => simp [matchingFrom,lastRight]
  | cons d ds ih =>
    simp only [List.cons_append, matchingFrom,lastRight, ih]
    exact and_assoc.symm

theorem last_snoc (r : Bit) (cs : List Cell) (c : Cell) : lastRight r (cs++[c]) = c.r := by
  induction cs generalizing r with
  | nil => rfl
  | cons d ds ih => exact ih d.r

-- Right-to-left induction derived from ordinary list recursion on reverse.
theorem snocInduct {α : Type} (P : List α → Prop) (h0 : P [])
    (hs : ∀ xs x, P xs → P (xs++[x])) (xs : List α) : P xs := by
  have h : ∀ ys : List α, P ys.reverse := by
    intro ys
    induction ys with
    | nil => exact h0
    | cons y ys ih =>
      rw [List.reverse_cons]
      exact hs ys.reverse y ih
  simpa using h xs.reverse

-- This theorem covers arbitrarily long basic-cell branches, not a length-bounded census.
theorem basic_chain_bad (c : Cell) (cs : List Cell) (a : Bit) :
  (matchingFrom c.r cs → narrow (c::cs) a (bad c.l a) (lastRight c.r cs)) ∧
  (¬matchingFrom c.r cs → wide (c::cs) a (bad c.l a)) := by
  induction cs using snocInduct with
  | h0 => exact ⟨fun _ => singleton_bad_narrow c a,fun h => False.elim (h trivial)⟩
  | hs ds d ih =>
    rw [last_snoc]
    constructor
    · intro h
      rcases (matching_snoc c.r ds d).mp h with ⟨h1,h2⟩
      exact narrow_append_match (c::ds) d a _ _ (ih.1 h1) h2
    · intro h
      by_cases h1 : matchingFrom c.r ds
      · have h2 : lastRight c.r ds ≠ d.l := fun he => h ((matching_snoc c.r ds d).mpr ⟨h1,he⟩)
        exact narrow_append_mismatch (c::ds) d a _ _ (ih.1 h1) h2
      · exact wide_append (c::ds) d a _ (ih.2 h1)

theorem basic_chain_nonbad (c d : Cell) (cs : List Cell) (a : Bit) (U : Res) (h : U≠bad c.l a) :
  wide (c::d::cs) a U := by
  induction cs using snocInduct with
  | h0 => exact two_cell_nonbad c d a U h
  | hs ds e ih => exact wide_append (c::d::ds) e a U ih

def branch (cs : List Cell) (a : Bit) (U : Res) (b : Bit) (V : Res) : Prop :=
    ∃ Y, run cs a U b Y ∧ Y≠V

theorem wide_branch (cs : List Cell) (a : Bit) (U : Res) (h : wide cs a U) (b : Bit) (V : Res) : branch cs a U b V := by
  rcases h b with ⟨Y,Z,hYZ,hY,hZ⟩
  by_cases he : Y=V
  · exact ⟨Z,hZ,fun hz => hYZ (he.trans hz.symm)⟩
  · exact ⟨Y,hY,he⟩

theorem basic_chain_exact (c d : Cell) (cs : List Cell) (a b : Bit) (U V : Res) :
    branch (c::d::cs) a U b V ↔
    ¬(U=bad c.l a ∧ matchingFrom c.r (d::cs) ∧ V=bad (lastRight c.r (d::cs)) b) := by
  by_cases hU : U=bad c.l a
  · subst U
    rcases basic_chain_bad c (d::cs) a with ⟨hn,hw⟩
    by_cases hm : matchingFrom c.r (d::cs)
    · have h := hn hm
      constructor
      · rintro ⟨Y,hY,he⟩ ⟨_,_,hV⟩
        exact he (((h b Y).mp hY).trans hV.symm)
      · intro hnot
        have hv : V≠bad (lastRight c.r (d::cs)) b := fun he => hnot ⟨rfl,hm,he⟩
        exact ⟨_,(h b _).mpr rfl,Ne.symm hv⟩
    · exact ⟨fun _ hh => hm hh.2.1,fun _ => wide_branch _ _ _ (hw hm) _ _⟩
  · exact ⟨fun _ hh => hU hh.1,fun _ => wide_branch _ _ _ (basic_chain_nonbad c d cs a U hU) _ _⟩

theorem bad_aligned : ∀ l a : Bit, (bad l a).val % 2=a.val := by decide

theorem any_anti_chain (c d : Cell) (cs : List Cell) (a b : Bit) (U V : Res)
    (h : U.val % 2≠a.val ∨ V.val % 2≠b.val) : branch (c::d::cs) a U b V := by
  apply (basic_chain_exact c d cs a b U V).mpr
  rintro ⟨h1,_,h2⟩
  rcases h with h | h
  · exact h (h1 ▸ bad_aligned c.l a)
  · exact h (h2 ▸ bad_aligned (lastRight c.r (d::cs)) b)

-- Root repair arithmetic in a two-root genuine component. n=2*m+1.
def rootRes (m l q c : Nat) : Nat := (m+q+2*l+1-c)%4

theorem cross_parity_repair (m l : Nat) (c : Bit) (hm : 1≤m) :
  let q := (m+1)%2
  q+2 ≤ 2*m ∧ (rootRes m l q c.val)%2=c.val ∧
  rootRes m l (q+2) c.val = (rootRes m l q c.val+2)%4 := by
  dsimp [rootRes]
  have hc := c.isLt
  omega

theorem opposite_root_repair (m l : Nat) (c : Bit) :
  let q := (m+1)%2
  ((m+q+2*l+c.val)%4)%2=1-c.val ∧
  (m+(q+2)+2*l+c.val)%4=((m+q+2*l+c.val)%4+2)%4 := by
  dsimp
  have hc := c.isLt
  omega

#print axioms step_total
#print axioms bad_forces
#print axioms nonbad_same
#print axioms pair_two
#print axioms singleton_anti_escape
#print axioms same_bits_anti
#print axioms basic_chain_exact
#print axioms any_anti_chain
#print axioms cross_parity_repair
#print axioms opposite_root_repair
end CellChain108
