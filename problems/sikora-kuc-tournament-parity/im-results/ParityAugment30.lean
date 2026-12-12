import ParityInfo36

open ParityCode36
namespace ParityAugment30

-- Adjoin the all-ones word: the exterior target becomes a free code bit.
def augCode (l : List α) (A : α → α → Bool) : ((Bool × α) → Bool) → Prop :=
  fun z => ∃ (x : α → Bool) (c : Bool), xsum l x = false ∧ z = word l A x c

theorem word_xor (l : List α) (A : α → α → Bool) (x y : α → Bool) (c d : Bool)
    (q : Bool × α) :
    (word l A x c q ^^ word l A y d q) = word l A (fun i => x i ^^ y i) (c ^^ d) q := by
  rcases q with ⟨b,i⟩
  cases b <;> simp only [word, Bool.false_eq_true, if_false, if_true, left, right, row_add] <;>
    cases row l A x i <;> cases row l A y i <;> cases x i <;> cases y i <;> cases c <;> cases d <;> decide

theorem aug_linear (l : List α) (A : α → α → Bool) : Linear (augCode l A) := by
  constructor
  · refine ⟨fun _ => false, false, by simp, ?_⟩
    funext q
    rcases q with ⟨b,i⟩
    cases b <;> simp [word,left,right,row]
  · intro z w hz hw
    obtain ⟨x,c,hx,rfl⟩ := hz
    obtain ⟨y,d,hy,rfl⟩ := hw
    refine ⟨fun i => x i ^^ y i, c ^^ d, by simp [xsum_xor,hx,hy], ?_⟩
    funext q
    exact word_xor l A x y c d q

theorem shifted_local (a b x y c d : Bool) :
    (((a ^^ c) && (b ^^ d)) ^^ (((a ^^ c) ^^ x) && ((b ^^ d) ^^ y))) =
      (((a && b) ^^ ((a ^^ x) && (b ^^ y))) ^^ ((c && y) ^^ (d && x))) := by
  cases a <;> cases b <;> cases x <;> cases y <;> cases c <;> cases d <;> decide

theorem word_dot_shift [DecidableEq α] (l : List α) (A : α → α → Bool)
    (x y : α → Bool) (c d : Bool) (nd : l.Nodup)
    (hd : ∀ i ∈ l, A i i = false)
    (hs : ∀ i ∈ l, ∀ j ∈ l, i ≠ j → (A i j ^^ A j i) = true) :
    dot (coords l) (word l A x c) (word l A y d) =
      ((xsum l x && xsum l y) ^^ ((c && xsum l y) ^^ (d && xsum l x))) := by
  have h := code_dot l A x y nd hd hs
  have eq : dot (coords l) (word l A x c) (word l A y d) =
      ((dot l (left l A x false) (left l A y false) ^^
        dot l (right l A x false) (right l A y false)) ^^ ((c && xsum l y) ^^ (d && xsum l x))) := by
    unfold dot coords
    simp only [xsum_append, xsum_map, word, Bool.false_eq_true, if_false, if_true]
    rw [← xsum_and, ← xsum_and]
    repeat' rw [← xsum_xor]
    apply xsum_congr
    intro i hi
    simp only [left,right,Bool.xor_false]
    exact shifted_local _ _ _ _ _ _
  rw [eq,h]

theorem aug_orthogonal [DecidableEq α] (l : List α) (A : α → α → Bool)
    (nd : l.Nodup) (hd : ∀ i ∈ l, A i i = false)
    (hs : ∀ i ∈ l, ∀ j ∈ l, i ≠ j → (A i j ^^ A j i) = true) :
    ∀ z w, augCode l A z → augCode l A w → dot (coords l) z w = false := by
  intro z w hz hw
  obtain ⟨x,c,hx,rfl⟩ := hz
  obtain ⟨y,d,hy,rfl⟩ := hw
  simp [word_dot_shift l A x y c d nd hd hs,hx,hy]

theorem aug_detect [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool)
    (I : List (Bool × α)) (det : Detect (augCode (a::l) A) I (coords (a::l)))
    (x y : α → Bool) (c d : Bool) (hp : xsum (a::l) x = xsum (a::l) y)
    (he : ∀ i ∈ I, word (a::l) A x c i = word (a::l) A y d i) :
    c = d ∧ ∀ i ∈ a::l, x i = y i := by
  let z := fun i => x i ^^ y i
  have hz : augCode (a::l) A (word (a::l) A z (c^^d)) := ⟨z,c^^d,same_parity_difference (a::l) x y hp,rfl⟩
  have hz0 : ∀ i ∈ I, word (a::l) A z (c^^d) i = false := by
    intro i hi
    rw [← word_xor (a::l) A x y c d i, he i hi]
    cases word (a::l) A y d i <;> rfl
  have hzero := det _ hz hz0
  have hzv : ∀ i ∈ a::l, z i = false := by
    intro i hi
    have hl := hzero (false,i) ((coords_mem (a::l) (false,i)).2 hi)
    have hr := hzero (true,i) ((coords_mem (a::l) (true,i)).2 hi)
    have hrec := recover (a::l) A z (c^^d) i
    change left (a::l) A z (c^^d) i = false at hl
    change right (a::l) A z (c^^d) i = false at hr
    rw [hl,hr] at hrec
    exact hrec.symm
  have hrow : row (a::l) A z a = false := by
    unfold row
    calc
      xsum (a::l) (fun j => A a j && z j) = xsum (a::l) (fun _ => false) := by
        apply xsum_congr
        intro j hj
        simp [hzv j hj]
      _ = false := by simp
  have hleft := hzero (false,a) ((coords_mem (a::l) (false,a)).2 (by simp))
  change (row (a::l) A z a ^^ (c^^d)) = false at hleft
  rw [hrow] at hleft
  constructor
  · cases c <;> cases d <;> simp_all
  · intro i hi
    have h := hzv i hi
    change (x i ^^ y i) = false at h
    cases hx : x i <;> cases hy : y i <;> simp_all

theorem aug_onto_size [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool)
    (nd : (a::l).Nodup) (I : List (Bool × α)) (sub : I.Sublist (coords (a::l)))
    (onto : Onto (augCode (a::l) A) I) : I.length ≤ l.length+1 := by
  let f := fun w : List Bool => I.map (word (a::l) A (parityDecode a l false w.tail) (w.headD false))
  have cov : cube I.length ⊆ (cube (l.length+1)).map f := by
    intro w hw
    have hl := (mem_cube I.length w).mp hw
    have ndI := sub.nodup (coords_nodup (a::l) nd)
    obtain ⟨z,hz,hzI⟩ := onto (decode I w)
    obtain ⟨x,c,hx,rfl⟩ := hz
    refine List.mem_map.mpr ⟨c::l.map x, (mem_cube (l.length+1) _).mpr (by simp), ?_⟩
    unfold f
    simp only [List.tail_cons,List.headD_cons]
    have hd := parityDecode_agree a l x nd false hx
    have hc := word_congr (a::l) A (parityDecode a l false (l.map x)) x c hd
    calc
      I.map (word (a::l) A (parityDecode a l false (l.map x)) c) = I.map (word (a::l) A x c) :=
        List.map_inj_left.mpr (fun i hi => hc i (sub.subset hi))
      _ = I.map (decode I w) := List.map_inj_left.mpr hzI
      _ = w := decode_map I w ndI hl
  have hc := (cube_nodup I.length).length_le_of_subset cov
  rw [List.length_map,cube_length,cube_length] at hc
  by_cases h : I.length ≤ l.length+1
  · exact h
  · have hlt : l.length+1 < I.length := by omega
    have hp := Nat.pow_lt_pow_right (a:=2) (by decide) hlt
    omega

theorem aug_information_sets [DecidableEq α] (a : α) (l : List α) (A : α → α → Bool)
    (nd : (a::l).Nodup) (hd : ∀ i ∈ a::l, A i i = false)
    (hs : ∀ i ∈ a::l, ∀ j ∈ a::l, i ≠ j → (A i j ^^ A j i) = true) :
    ∃ I J : List (Bool × α), I.Sublist (coords (a::l)) ∧ J.Sublist (coords (a::l)) ∧
      (∀ i ∈ I, i ∉ J) ∧ I.length ≤ l.length+1 ∧ J.length ≤ l.length+1 ∧
      (∀ (x y : α → Bool) (c d : Bool), xsum (a::l) x = xsum (a::l) y →
        (∀ i ∈ I, word (a::l) A x c i = word (a::l) A y d i) → c=d ∧ ∀ i ∈ a::l, x i = y i) ∧
      (∀ (x y : α → Bool) (c d : Bool), xsum (a::l) x = xsum (a::l) y →
        (∀ i ∈ J, word (a::l) A x c i = word (a::l) A y d i) → c=d ∧ ∀ i ∈ a::l, x i = y i) := by
  obtain ⟨I,J,sI,sJ,dis,oI,oJ,dI,dJ⟩ := disjoint_information_sets (augCode (a::l) A)
    (aug_linear (a::l) A) (coords (a::l)) (coords_nodup (a::l) nd) (aug_orthogonal (a::l) A nd hd hs)
  exact ⟨I,J,sI,sJ,dis,aug_onto_size a l A nd I sI oI,aug_onto_size a l A nd J sJ oJ,
    fun x y c d hp he => aug_detect a l A I dI x y c d hp he,
    fun x y c d hp he => aug_detect a l A J dJ x y c d hp he⟩

#print axioms word_xor
#print axioms aug_linear
#print axioms word_dot_shift
#print axioms aug_orthogonal
#print axioms aug_detect
#print axioms aug_onto_size
#print axioms aug_information_sets
end ParityAugment30
