import Std

/-! Agent 91: soundness of alternating missing-sum patterns and
ordered consecutive-retained separator pruning. The statements are
abstract and apply to literal integer sums, not modular sums. -/
namespace ProfileCuts91

/-- A raw interval of representations cannot be covered by two sets with
no adjacent holes except through one of the two alternating assignments. -/
theorem alternating_from_left {A B : Nat → Prop} {m : Nat}
    (cover : ∀ i, i < m → A i ∨ B i)
    (noA : ∀ i, i + 1 < m → A i → ¬ A (i+1))
    (noB : ∀ i, i + 1 < m → B i → ¬ B (i+1))
    (start : A 0) : ∀ i, i < m →
      (i % 2 = 0 → A i) ∧ (i % 2 = 1 → B i) := by
  intro i
  induction i with
  | zero =>
    intro _
    constructor
    · intro _; exact start
    · intro h; omega
  | succ i ih =>
    intro hi
    have hp : i < m := by omega
    obtain ⟨hea,hob⟩ := ih hp
    constructor
    · intro h
      have hb : B i := hob (by omega)
      rcases cover (i+1) hi with ha|hb'
      · exact ha
      · exact False.elim (noB i hi hb hb')
    · intro h
      have ha : A i := hea (by omega)
      rcases cover (i+1) hi with ha'|hb
      · exact False.elim (noA i hi ha ha')
      · exact hb

theorem alternating_cover {A B : Nat → Prop} {m : Nat}
    (hm : 0 < m) (cover : ∀ i, i < m → A i ∨ B i)
    (noA : ∀ i, i + 1 < m → A i → ¬ A (i+1))
    (noB : ∀ i, i + 1 < m → B i → ¬ B (i+1)) :
    (∀ i, i < m → (i % 2 = 0 → A i) ∧ (i % 2 = 1 → B i)) ∨
    (∀ i, i < m → (i % 2 = 0 → B i) ∧ (i % 2 = 1 → A i)) := by
  rcases cover 0 hm with h|h
  · exact Or.inl (alternating_from_left cover noA noB h)
  · exact Or.inr (alternating_from_left (fun i hi => (cover i hi).symm) noB noA h)

/-- Missing sum z over a raw interval x=l,...,l+m-1 requires one
alternating forced-hole assignment. The opposite coordinate is z-x. -/
theorem missing_sum_alternates {X Y : Int → Prop} {l z : Int} {m : Nat}
    (hm : 0 < m)
    (noX : ∀ i : Nat, i+1 < m → ¬ X (l+i) → X (l+(i+1 : Nat)))
    (noY : ∀ i : Nat, i+1 < m → ¬ Y (z-l-i) → Y (z-l-(i+1 : Nat)))
    (missing : ¬ ∃ i : Nat, i < m ∧ X (l+i) ∧ Y (z-l-i)) :
    (∀ i : Nat, i < m → (i % 2 = 0 → ¬ X (l+i)) ∧ (i % 2 = 1 → ¬ Y (z-l-i))) ∨
    (∀ i : Nat, i < m → (i % 2 = 0 → ¬ Y (z-l-i)) ∧ (i % 2 = 1 → ¬ X (l+i))) := by
  classical
  apply alternating_cover hm
  · intro i hi
    by_cases h : X (l+i)
    · exact Or.inr (fun hy => missing ⟨i,hi,h,hy⟩)
    · exact Or.inl h
  · intro i hi h h'
    exact h' (noX i hi h)
  · intro i hi h h'
    exact h' (noY i hi h)

/-- If neither forced alternation is compatible with the block holes,
the literal integer sum is represented. -/
theorem guaranteed_sum {X Y : Int → Prop} {l z : Int} {m : Nat}
    (hm : 0 < m)
    (noX : ∀ i : Nat, i+1 < m → ¬ X (l+i) → X (l+(i+1 : Nat)))
    (noY : ∀ i : Nat, i+1 < m → ¬ Y (z-l-i) → Y (z-l-(i+1 : Nat)))
    (bad0 : ¬ ∀ i : Nat, i < m → (i % 2 = 0 → ¬ X (l+i)) ∧ (i % 2 = 1 → ¬ Y (z-l-i)))
    (bad1 : ¬ ∀ i : Nat, i < m → (i % 2 = 0 → ¬ Y (z-l-i)) ∧ (i % 2 = 1 → ¬ X (l+i))) :
    ∃ x y : Int, X x ∧ Y y ∧ x+y=z := by
  classical
  by_cases h : ∃ i : Nat, i < m ∧ X (l+i) ∧ Y (z-l-i)
  · obtain ⟨i,_,hx,hy⟩ := h
    exact ⟨l+i,z-l-i,hx,hy,by omega⟩
  · rcases missing_sum_alternates hm noX noY h with h0|h1
    · exact False.elim (bad0 h0)
    · exact False.elim (bad1 h1)

/-- An adjacent pair in an ordered list, including its position. -/
inductive Adjacent {V : Type} : List V → V → V → Prop
  | head (a b : V) (xs : List V) : Adjacent (a::b::xs) a b
  | tail {xs : List V} {a b : V} (x : V) : Adjacent xs a b → Adjacent (x::xs) a b

variable {V : Type}

theorem adjacent_mem {xs : List V} {a b : V} (h : Adjacent xs a b) : a ∈ xs ∧ b ∈ xs := by
  induction h with
  | head a b xs => simp
  | tail x h ih => exact ⟨by simp [ih.1],by simp [ih.2]⟩

/-- If every consecutive pair in a list lies in the same equivalence
class, all listed vertices belong to one equivalence class. -/
theorem adjacent_chain {R : V → V → Prop} (refl : ∀ a, R a a)
    (symm : ∀ a b, R a b → R b a) (trans : ∀ a b c, R a b → R b c → R a c)
    {xs : List V} (h : ∀ a b, Adjacent xs a b → R a b) :
    ∀ a b, a ∈ xs → b ∈ xs → R a b := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht : ∀ a b, Adjacent xs a b → R a b := fun a b ha => h a b (Adjacent.tail x ha)
    have headTo : ∀ a, a ∈ x::xs → R x a := by
      intro a ha
      rcases List.mem_cons.mp ha with hax|ha
      · rw [hax]; exact refl x
      · cases xs with
        | nil => simp at ha
        | cons y ys =>
          exact trans x y a (h x y (Adjacent.head x y ys))
            (ih ht y a (by simp) ha)
    intro a b ha hb
    exact trans a x b (symm x a (headTo a ha)) (headTo b hb)

/-- Any disconnected ordered retained graph has consecutive retained
vertices in different components. R is the graph's component equivalence. -/
theorem disconnected_adjacent {R : V → V → Prop} (refl : ∀ a, R a a)
    (symm : ∀ a b, R a b → R b a) (trans : ∀ a b c, R a b → R b c → R a c)
    {xs : List V} {a b : V} (ha : a ∈ xs) (hb : b ∈ xs) (hn : ¬ R a b) :
    ∃ u v, Adjacent xs u v ∧ ¬ R u v := by
  classical
  by_cases h : ∃ u v, Adjacent xs u v ∧ ¬ R u v
  · exact h
  · exfalso
    apply hn
    apply adjacent_chain refl symm trans _ a b ha hb
    intro u v huv
    by_cases e : R u v
    · exact e
    · exact False.elim (h ⟨u,v,huv,e⟩)

/-- In a strictly increasing list, every integer strictly between
consecutive listed labels is absent. -/
theorem adjacent_no_between {xs : List Int} {u v x : Int}
    (h : Adjacent xs u v) (sorted : xs.Pairwise (· < ·))
    (hu : u < x) (hv : x < v) : x ∉ xs := by
  induction h with
  | head a b ys =>
    intro hx
    rcases List.mem_cons.mp hx with hx|hx
    · omega
    · rcases List.mem_cons.mp hx with hx|hx
      · omega
      · have hb := (List.pairwise_cons.mp (List.pairwise_cons.mp sorted).2).1 x hx
        omega
  | @tail ys a b y h ih =>
    intro hx
    rcases List.mem_cons.mp hx with hx|hx
    · have hya := (List.pairwise_cons.mp sorted).1 a (adjacent_mem h).1
      omega
    · exact ih (List.pairwise_cons.mp sorted).2 hu hv hx

/-- A simple maximal-independent-set count on an available binary path.
If the first available position is selected, the next is forbidden. -/
def greedyCount : List Bool → Nat
  | [] => 0
  | false::xs => greedyCount xs
  | true::[] => 1
  | true::_::xs => 1 + greedyCount xs

def countChosen : List Bool → Nat
  | [] => 0
  | false::xs => countChosen xs
  | true::xs => 1 + countChosen xs

/-- A valid selection chooses only available positions, with no neighbors. -/
inductive Selection : List Bool → List Bool → Prop
  | nil : Selection [] []
  | skip (a : Bool) {xs ys} : Selection xs ys → Selection (a::xs) (false::ys)
  | last : Selection [true] [true]
  | take (a : Bool) {xs ys} : Selection xs ys → Selection (true::a::xs) (true::false::ys)

theorem greedy_cons_bounds (xs : List Bool) : ∀ a,
    greedyCount xs ≤ greedyCount (a::xs) ∧ greedyCount (a::xs) ≤ 1 + greedyCount xs := by
  induction xs with
  | nil => intro a; cases a <;> decide
  | cons b xs ih =>
    intro a
    cases a with
    | false => simp [greedyCount]
    | true =>
      obtain ⟨hl,hu⟩ := ih b
      simp [greedyCount]
      omega

/-- Greedy selection has maximum possible cardinality. -/
theorem greedy_upper {avail chosen : List Bool} (h : Selection avail chosen) :
    countChosen chosen ≤ greedyCount avail := by
  induction h with
  | nil => decide
  | last => decide
  | take a h ih => simp [countChosen,greedyCount]; omega
  | @skip a xs ys h ih =>
    cases a with
    | false => simpa [countChosen,greedyCount] using ih
    | true =>
      cases xs with
      | nil => simp [countChosen,greedyCount] at *; omega
      | cons b xs =>
        have e := (greedy_cons_bounds xs b).2
        simp [countChosen,greedyCount] at *
        omega

theorem greedy_attained (avail : List Bool) :
    ∃ chosen, Selection avail chosen ∧ countChosen chosen = greedyCount avail := by
  match avail with
  | [] => exact ⟨[],Selection.nil,rfl⟩
  | false::xs =>
    obtain ⟨ys,h,e⟩ := greedy_attained xs
    exact ⟨false::ys,Selection.skip false h,by simpa [countChosen,greedyCount] using e⟩
  | [true] => exact ⟨[true],Selection.last,rfl⟩
  | true::a::xs =>
    obtain ⟨ys,h,e⟩ := greedy_attained xs
    exact ⟨true::false::ys,Selection.take a h,by simp [countChosen,greedyCount,e]⟩
termination_by avail.length

#print axioms alternating_cover
#print axioms missing_sum_alternates
#print axioms guaranteed_sum
#print axioms adjacent_chain
#print axioms disconnected_adjacent
#print axioms adjacent_no_between
#print axioms greedy_upper
#print axioms greedy_attained

end ProfileCuts91
