import CoherentDeck

namespace DeckCount

/-- Padded vertex-deletion card, with deleted vertex left as an isolate. -/
def padded (G : Matrix n) (i : Fin n) : Matrix n := fun x y => (x != i) && (y != i) && G x y

def outMatrix (M : Mask n) : Matrix n := fun x y => decide (countAt M x y = n - 2)

def omitted (M : Mask n) (x y : Fin n) : List (Fin n) := (List.finRange n).filter (fun i => !(M x y i))

theorem count_partition (l : List A) (p : A → Bool) :
    l.countP p + (l.filter (fun a => !p a)).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => cases ha : p a <;> simp [ha] <;> omega

theorem omitted_two {n : Nat} (hn : 3 ≤ n) (M : Profiles n) (x y : Fin n)
    (h : outMatrix M.val x y = true) : (omitted M.val x y).length = 2 := by
  have hcount : countAt M.val x y = n - 2 := of_decide_eq_true h
  have hs := count_partition (List.finRange n) (M.val x y)
  simp [countAt] at hcount
  rw [hcount,List.length_finRange] at hs
  unfold omitted
  omega

theorem omitted_nodup (M : Mask n) (x y : Fin n) : (omitted M x y).Nodup := by
  exact List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)

theorem count_output {n : Nat} (_hn : 3 ≤ n) (M : Profiles n) (x y : Fin n) :
    countAt M.val x y = if outMatrix M.val x y then n - 2 else 0 := by
  cases h : outMatrix M.val x y with
  | false =>
    have hne : countAt M.val x y ≠ n-2 := of_decide_eq_false h
    rcases M.property x y with h0 | h1
    · simp [h0]
    · exact False.elim (hne h1)
  | true => simpa [h] using of_decide_eq_true h

def Simple (G : Matrix n) : Prop := (∀ x, G x x = false) ∧ (∀ x y, G x y = G y x)

theorem simple_padded (G : Matrix n) (hG : Simple G) (i : Fin n) : Simple (padded G i) := by
  constructor
  · intro x
    simp [padded,hG.1 x]
  · intro x y
    simp only [padded]
    rw [hG.2 x y,Bool.and_comm (x != i) (y != i)]

theorem simple_relabel (G : Matrix n) (hG : Simple G) (p : Perm n) : Simple (relabel p G) :=
  ⟨fun x => hG.1 (p.toFun x),fun x y => hG.2 (p.toFun x) (p.toFun y)⟩

theorem feasible_simple (A : Cards n) (hA : ∀ i, Simple (A i)) (M : Profiles n)
    (hM : Feasible A M) : ∀ i, Simple (image M.val i) := by
  intro i
  obtain ⟨r⟩ := hM i
  rw [← r.property]
  exact simple_relabel (A i) (hA i) r.val

theorem simple_output {n : Nat} (hn : 3 ≤ n) (M : Mask n) (h : ∀ i, Simple (image M i)) :
    Simple (outMatrix M) := by
  constructor
  · intro x
    have hz : M x x = fun _ => false := by funext i; exact (h i).1 x
    unfold outMatrix countAt
    rw [hz]
    simp
    omega
  · intro x y
    have he : M x y = M y x := by funext i; exact (h i).2 x y
    unfold outMatrix countAt
    rw [he]

def matching4 : Matrix 4 := fun x y => (x != y) && (x.val / 2 == y.val / 2)
def path4 : Matrix 4 := fun x y => (x == 0 && y == 1) || (x == 1 && y == 0) || (x == 1 && y == 2) || (x == 2 && y == 1)
def deck4 : Cards 4 := padded matching4

def swapHalves (x : Fin 4) : Fin 4 := if x = 0 then 2 else if x = 1 then 3 else if x = 2 then 0 else 1

def pA : Perm 4 := ⟨swapHalves,swapHalves,by decide,by decide⟩

def cycleF (x : Fin 4) : Fin 4 := if x = 0 then 2 else if x = 1 then 0 else if x = 2 then 1 else 3

def cycleG (x : Fin 4) : Fin 4 := if x = 0 then 1 else if x = 1 then 2 else if x = 2 then 0 else 3

def pB : Perm 4 := ⟨cycleF,cycleG,by decide,by decide⟩

def trueAlign : Align 4 := fun _ => Bij.refl (Fin 4)
def falseAlign : Align 4 := fun i => if i.val < 2 then pA else pB

theorem matching_valid : Valid (profileOf deck4 trueAlign) := by unfold Valid; decide

theorem path_valid : Valid (profileOf deck4 falseAlign) := by unfold Valid; decide

theorem true_output : outMatrix (profileOf deck4 trueAlign) = matching4 := by
  have h : ∀ x y : Fin 4, outMatrix (profileOf deck4 trueAlign) x y = matching4 x y := by decide
  funext x y
  exact h x y

theorem false_output : outMatrix (profileOf deck4 falseAlign) = path4 := by
  have h : ∀ x y : Fin 4, outMatrix (profileOf deck4 falseAlign) x y = path4 x y := by decide
  funext x y
  exact h x y

theorem matching_no_isolate : ∀ x : Fin 4, ∃ y : Fin 4, matching4 x y = true := by decide

theorem path_has_isolate : ∀ y : Fin 4, path4 3 y = false := by decide

theorem not_iso : ¬ Nonempty (Match matching4 path4) := by
  intro ⟨p⟩
  obtain ⟨y,hy⟩ := matching_no_isolate (p.val.toFun 3)
  have he := congrFun (congrFun p.property 3) (p.val.invFun y)
  change matching4 (p.val.toFun 3) (p.val.toFun (p.val.invFun y)) = path4 3 (p.val.invFun y) at he
  rw [p.val.right_inv,hy,path_has_isolate] at he
  contradiction

/-- Literal counterexample: two coherent alignments of one genuine padded
    deletion deck give nonisomorphic output graphs. This does not refute GRC. -/
theorem spurious_reconstruction : ∃ G : Matrix 4, (∀ x, G x x = false) ∧ (∀ x y, G x y = G y x) ∧
    ∃ S T : Coherent (padded G), ¬ Nonempty (Match (outMatrix (profileOf (padded G) S.val))
      (outMatrix (profileOf (padded G) T.val))) := by
  refine ⟨matching4,by decide,by decide,⟨trueAlign,matching_valid⟩,⟨falseAlign,path_valid⟩,?_⟩
  change ¬ Nonempty (Match (outMatrix (profileOf deck4 trueAlign)) (outMatrix (profileOf deck4 falseAlign)))
  rw [true_output,false_output]
  exact not_iso

#print axioms DeckCount.spurious_reconstruction
#print axioms DeckCount.omitted_two
#print axioms DeckCount.simple_output

end DeckCount
