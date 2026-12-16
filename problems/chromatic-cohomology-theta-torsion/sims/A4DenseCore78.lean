import Std

namespace A4Dense

-- Exact simple-graph statements. Symmetry and irreflexivity ensure all
-- four vertices in a witness for an existing edge are distinct.
def Witness {V : Type} (A : V → V → Prop) (x y : V) : Prop :=
  ∃ a b, A x a ∧ A y a ∧ A x b ∧ A y b ∧ A a b

def K4Free {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y, A x y → ¬ Witness A x y

def Saturated {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y, x ≠ y → ¬ A x y → Witness A x y

def Delete {V : Type} (A : V → V → Prop) (v : V) : V → V → Prop :=
  fun x y => x ≠ v ∧ y ≠ v ∧ A x y

theorem witness_survives {V : Type} (A : V → V → Prop) (v x y : V)
    (hx : x ≠ v) (hy : y ≠ v) (h : ¬ (A x v ∧ A y v))
    (hw : Witness A x y) : Witness (Delete A v) x y := by
  obtain ⟨a,b,hxa,hya,hxb,hyb,hab⟩ := hw
  have ha : a ≠ v := by intro e; subst a; exact h ⟨hxa,hya⟩
  have hb : b ≠ v := by intro e; subst b; exact h ⟨hxb,hyb⟩
  exact ⟨a,b,⟨hx,ha,hxa⟩,⟨hy,ha,hya⟩,⟨hx,hb,hxb⟩,⟨hy,hb,hyb⟩,⟨ha,hb,hab⟩⟩

-- If H is any K4-free completion of G-v, every newly inserted edge
-- lies inside the original neighborhood of v. This is the census bridge.
theorem completion_inside_link {V : Type} (A H : V → V → Prop) (v x y : V)
    (hs : Saturated A) (hf : K4Free H)
    (hsub : ∀ a b, Delete A v a b → H a b)
    (hx : x ≠ v) (hy : y ≠ v) (hxy : x ≠ y)
    (hh : H x y) (hn : ¬ A x y) : A x v ∧ A y v := by
  classical
  by_cases h : A x v ∧ A y v
  · exact h
  · exfalso
    obtain ⟨a,b,hxa,hya,hxb,hyb,hab⟩ := witness_survives A v x y hx hy h (hs x y hxy hn)
    exact hf x y hh ⟨a,b,hsub _ _ hxa,hsub _ _ hya,hsub _ _ hxb,hsub _ _ hyb,hsub _ _ hab⟩

def TriangleFree {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y z, ¬ (A x y ∧ A y z ∧ A x z)

-- At least one edge in every parent triangle must be removed.
theorem triangle_branch_complete {V : Type} (A : V → V → Prop) (x y z : V)
    (hf : TriangleFree A) : ¬ A x y ∨ ¬ A y z ∨ ¬ A x z := by
  classical
  by_cases hxy : A x y
  · by_cases hyz : A y z
    · exact Or.inr (Or.inr (fun hxz => hf x y z ⟨hxy,hyz,hxz⟩))
    · exact Or.inr (Or.inl hyz)
  · exact Or.inl hxy

-- F2 vectors are literal bit masks. XSpan is the span under XOR.
inductive XSpan (cols : List Nat) : Nat → Prop where
  | zero : XSpan cols 0
  | col {v : Nat} : v ∈ cols → XSpan cols v
  | add {u v : Nat} : XSpan cols u → XSpan cols v → XSpan cols (u ^^^ v)

abbrev Pivot := Nat × Nat

def Triangular : List Pivot → Prop
  | [] => True
  | (p,v)::rest => v.testBit p = true ∧ (∀ q ∈ rest, q.2.testBit p = false) ∧ Triangular rest

def xorLin : List Pivot → List Bool → Nat
  | (_,v)::vs, b::bs => (if b then v else 0) ^^^ xorLin vs bs
  | _, _ => 0

theorem xorLin_zero_bit (bs : List Bool) (vs : List Pivot) (p : Nat)
    (h : ∀ q ∈ vs, q.2.testBit p = false) : (xorLin vs bs).testBit p = false := by
  induction vs generalizing bs with
  | nil => simp [xorLin]
  | cons q qs ih =>
    cases bs with
    | nil => simp [xorLin]
    | cons b bs =>
      have hq := h q (by simp)
      have ht : ∀ r ∈ qs, r.2.testBit p = false := fun r hr => h r (by simp [hr])
      cases b <;> simp [xorLin, Nat.testBit_xor, hq, ih bs ht]

-- A triangular pivot family has no nontrivial F2 dependence.
theorem triangular_independent (vs : List Pivot) (bs : List Bool)
    (ht : Triangular vs) (hl : bs.length = vs.length) (hz : xorLin vs bs = 0) :
    bs.all (fun b => !b) = true := by
  induction vs generalizing bs with
  | nil => cases bs <;> simp_all [xorLin,Triangular]
  | cons q qs ih =>
    cases q with
    | mk p v =>
      rcases ht with ⟨hp,hq,ht⟩
      cases bs with
      | nil => simp at hl
      | cons b bs =>
        have hlen : bs.length = qs.length := by simpa using hl
        cases b with
        | false =>
          have hz' : xorLin qs bs = 0 := by simpa [xorLin] using hz
          simp [ih bs ht hlen hz']
        | true =>
          have hbit := congrArg (fun z : Nat => z.testBit p) hz
          simp [xorLin,Nat.testBit_xor,hp,xorLin_zero_bit bs qs p hq] at hbit

def reduce (v : Nat) (basis : List Pivot) : Nat :=
  basis.foldl (fun x q => if x.testBit q.1 then x ^^^ q.2 else x) v

theorem reduce_zero_bit (basis : List Pivot) (v p : Nat)
    (h : v.testBit p = false) (hb : ∀ q ∈ basis, q.2.testBit p = false) :
    (reduce v basis).testBit p = false := by
  induction basis generalizing v with
  | nil => simpa [reduce] using h
  | cons q qs ih =>
    have hq := hb q (by simp)
    have ht : ∀ r ∈ qs, r.2.testBit p = false := fun r hr => hb r (by simp [hr])
    simp only [reduce, List.foldl_cons]
    apply ih _ _ ht
    split <;> simp_all [Nat.testBit_xor]

theorem reduce_zeros (basis : List Pivot) (v : Nat) (ht : Triangular basis) :
    ∀ q ∈ basis, (reduce v basis).testBit q.1 = false := by
  induction basis generalizing v with
  | nil => simp
  | cons q qs ih =>
    cases q with
    | mk p w =>
      rcases ht with ⟨hp,hq,ht⟩
      intro r hr
      simp only [List.mem_cons] at hr
      simp only [reduce,List.foldl_cons]
      rcases hr with h | h
      · subst r
        apply reduce_zero_bit qs _ p _ hq
        split <;> simp_all [Nat.testBit_xor]
      · exact ih _ ht r h

theorem triangular_append (basis : List Pivot) (q : Pivot)
    (ht : Triangular basis) (hq : q.2.testBit q.1 = true)
    (hz : ∀ r ∈ basis, q.2.testBit r.1 = false) : Triangular (basis ++ [q]) := by
  induction basis with
  | nil => simp [Triangular,hq]
  | cons r rs ih =>
    cases r with
    | mk p v =>
      rcases ht with ⟨hp,hr,ht⟩
      change Triangular ((p,v)::(rs++[q]))
      refine ⟨hp,?_,ih ht (fun s hs => hz s (by simp [hs]))⟩
      intro s hs
      have hs' : s ∈ rs ++ [q] := hs
      simp only [List.mem_append,List.mem_singleton] at hs'
      rcases hs' with h | h
      · exact hr s h
      · subst s; exact hz (p,v) (by simp)

def insertPivot (basis : List Pivot) (v : Nat) : List Pivot :=
  let w := reduce v basis
  if w = 0 then basis else basis ++ [(w.log2,w)]

theorem insert_triangular (basis : List Pivot) (v : Nat) (ht : Triangular basis) :
    Triangular (insertPivot basis v) := by
  simp only [insertPivot]
  split
  · exact ht
  · apply triangular_append basis _ ht (Nat.testBit_log2 (by assumption))
    exact reduce_zeros basis v ht

def pivots (cols : List Nat) : List Pivot := cols.foldl insertPivot []

theorem fold_triangular (cols : List Nat) (basis : List Pivot) (ht : Triangular basis) :
    Triangular (cols.foldl insertPivot basis) := by
  induction cols generalizing basis with
  | nil => exact ht
  | cons c cs ih => exact ih _ (insert_triangular basis c ht)

theorem pivots_independent (cols : List Nat) (bs : List Bool)
    (hl : bs.length = (pivots cols).length) (hz : xorLin (pivots cols) bs = 0) :
    bs.all (fun b => !b) = true := triangular_independent _ _ (fold_triangular _ [] trivial) hl hz

theorem reduce_in_span (cols : List Nat) (basis : List Pivot) (v : Nat)
    (hv : XSpan cols v) (hb : ∀ q ∈ basis, XSpan cols q.2) : XSpan cols (reduce v basis) := by
  induction basis generalizing v with
  | nil => exact hv
  | cons q qs ih =>
    have hq := hb q (by simp)
    have ht : ∀ r ∈ qs, XSpan cols r.2 := fun r hr => hb r (by simp [hr])
    simp only [reduce,List.foldl_cons]
    apply ih _ _ ht
    split
    · exact XSpan.add hv hq
    · exact hv

theorem insert_in_span (cols : List Nat) (basis : List Pivot) (v : Nat)
    (hv : XSpan cols v) (hb : ∀ q ∈ basis, XSpan cols q.2) :
    ∀ q ∈ insertPivot basis v, XSpan cols q.2 := by
  simp only [insertPivot]
  split
  · exact hb
  · intro q hq
    simp only [List.mem_append,List.mem_singleton] at hq
    rcases hq with h | h
    · exact hb q h
    · subst q; exact reduce_in_span cols basis v hv hb

theorem fold_in_span (cols todo : List Nat) (basis : List Pivot)
    (hc : ∀ v ∈ todo, XSpan cols v) (hb : ∀ q ∈ basis, XSpan cols q.2) :
    ∀ q ∈ todo.foldl insertPivot basis, XSpan cols q.2 := by
  induction todo generalizing basis with
  | nil => exact hb
  | cons v vs ih =>
    exact ih _ (fun w hw => hc w (by simp [hw])) (insert_in_span cols basis v (hc v (by simp)) hb)

theorem pivots_in_span (cols : List Nat) : ∀ q ∈ pivots cols, XSpan cols q.2 :=
  fold_in_span cols cols [] (fun v hv => XSpan.col hv) (by simp)

#print axioms completion_inside_link
#print axioms triangle_branch_complete
#print axioms triangular_independent
#print axioms pivots_independent
#print axioms pivots_in_span

end A4Dense

namespace A4Dense

-- Graph data: one adjacency bit mask per vertex. Every column is a literal
-- triangle-bearing four-set, with its nontriangle triples as row bits.
def adj (g : List Nat) (a b : Nat) : Bool := (g[a]?.getD 0).testBit b

def tri (g : List Nat) (a b c : Nat) : Bool := adj g a b && adj g a c && adj g b c

def tripleRow (g : List Nat) (a b c : Nat) : Nat :=
  if tri g a b c then 0 else 1 <<< (a*g.length*g.length+b*g.length+c)

def cols (g : List Nat) : List Nat :=
  let ns := List.range g.length
  ns.flatMap fun a => ns.flatMap fun b =>
    if a < b then ns.flatMap fun c =>
      if b < c then ns.filterMap fun d =>
        if c < d && (tri g a b c || tri g a b d || tri g a c d || tri g b c d) then
          some (tripleRow g a b c ^^^ tripleRow g a b d ^^^
                tripleRow g a c d ^^^ tripleRow g b c d)
        else none
      else []
    else []

def bound (g : List Nat) : Nat :=
  let cs := cols g
  cs.length - (pivots cs).length

def balanced (n : Nat) : Nat := n*(n/3-1)*((n+1)/3-1)*((n+2)/3-1)/2

def belowBalanced (g : List Nat) : Bool := bound g < balanced g.length

end A4Dense
