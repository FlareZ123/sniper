import FastMask65

/-! Incremental bitset search. In addition to ordinary sums A, maintain
-A and F-A. On adding a, the last two sets update by union with their
translate by -a. Thus leaf joins need only two bit intersections. -/
namespace FastMeet65
open MeetPairs79 SortedMeet65 FastMask65

theorem f_neg_add : ∀ a b : F, -(a+b) = (-a)+(-b) := by decide
theorem f_neg_neg : ∀ a : F, -(-a) = a := by decide

theorem neg_add (a b : V) : neg (add a b) = add (neg a) (neg b) := by
  simp [neg,add,f_neg_add]
theorem neg_neg (a : V) : neg (neg a) = a := by
  rcases a with ⟨a,b,c,d⟩; simp [neg,f_neg_neg]
theorem neg_zero : neg zero = zero := by decide
theorem add_neg (a : V) : add a (neg a) = zero := (add_eq_zero _ _).2 rfl

theorem add_neg_left (a : V) : add (neg a) a = zero := by rw [add_comm,add_neg]

theorem translate_iff (x y z : V) : add (neg x) z = y ↔ add x y = z := by
  constructor
  · intro h; rw [←h,←add_assoc,add_neg,zero_add]
  · intro h; rw [←h,←add_assoc,add_neg_left,zero_add]

def forbiddenList (f : V → Bool) : List V := allV.filter f

theorem mem_forbidden (f : V → Bool) (x : V) : x ∈ forbiddenList f ↔ f x = true := by
  simp [forbiddenList,mem_allV]

def halfForbidden (f : V → Bool) (S : V) : List V := zero :: S :: forbiddenList f

theorem mem_halfForbidden (f : V → Bool) (S x : V) :
    x ∈ halfForbidden f S ↔ x = zero ∨ x = S ∨ f x = true := by
  simp [halfForbidden,mem_forbidden]

def negSums (l : List V) : List V := (sums l).map neg

def badList (f : V → Bool) (l : List V) : List V :=
  (sums l).flatMap (fun x => (forbiddenList f).map (add (neg x)))

theorem mem_badList (f : V → Bool) (l : List V) (y : V) :
    y ∈ badList f l ↔ ∃ x ∈ sums l, f (add x y) = true := by
  simp only [badList,List.mem_flatMap,List.mem_map,mem_forbidden,translate_iff]
  constructor
  · rintro ⟨x,hx,z,hz,hxy⟩
    exact ⟨x,hx,by rw [hxy]; exact hz⟩
  · rintro ⟨x,hx,h⟩; exact ⟨x,hx,add x y,h,rfl⟩

theorem mask_sums_perm {l r : List V} (h : l.Perm r) :
    maskOf (sums l) = maskOf (sums r) := mask_ext (sums_perm h)
theorem mask_neg_perm {l r : List V} (h : l.Perm r) :
    maskOf (negSums l) = maskOf (negSums r) := by
  apply mask_ext; intro v; simp only [negSums,List.mem_map,sums_perm h]
theorem mask_bad_perm {l r : List V} (h : l.Perm r) (f : V → Bool) :
    maskOf (badList f l) = maskOf (badList f r) := by
  apply mask_ext; intro v; simp only [mem_badList,sums_perm h]

theorem snoc_perm (l : List V) (a : V) : (l++[a]).Perm (a::l) := by
  simp

theorem sums_update (l : List V) (a : V) :
    maskOf (sums (l++[a])) = maskOf (sums l) ||| translate a (maskOf (sums l)) := by
  rw [mask_sums_perm (snoc_perm l a),sums,mask_append,translate_correct]

theorem neg_update (l : List V) (a : V) :
    maskOf (negSums (l++[a])) = maskOf (negSums l) ||| translate (neg a) (maskOf (negSums l)) := by
  rw [mask_neg_perm (snoc_perm l a),translate_correct]
  simp only [negSums,sums,List.map_append,mask_append,List.map_map,Function.comp_def,neg_add]

theorem bad_update (f : V → Bool) (l : List V) (a : V) :
    maskOf (badList f (l++[a])) = maskOf (badList f l) ||| translate (neg a) (maskOf (badList f l)) := by
  rw [mask_bad_perm (snoc_perm l a) f,translate_correct]
  have h (x : V) : add (add (neg a) (neg x)) = fun y => add (neg a) (add (neg x) y) := by
    funext y; exact add_assoc _ _ _
  simp only [badList,sums,List.flatMap_append,List.flatMap_map,mask_append,List.map_flatMap,
    List.map_map,Function.comp_def,neg_add,h]

theorem code_zero : code zero = 0 := rfl

theorem code_eq_zero (v : V) : code v = 0 ↔ v = zero := by
  constructor
  · intro h; exact code_inj (h.trans code_zero.symm)
  · rintro rfl; exact code_zero

-- The one bit at zero must be removed exactly, not by forbidding the
-- empty/empty pair. This lemma assumes the empty subset is present.
theorem clear_zero (l : List V) (h0 : zero ∈ l) :
    maskOf l ^^^ 1 = maskOf (l.filter (fun x => x ≠ zero)) := by
  apply Nat.eq_of_testBit_eq; intro n
  have hone : (1 : Nat).testBit n = decide (0 = n) := Nat.testBit_two_pow (n := 0)
  rw [Nat.testBit_xor,hone]
  by_cases hn : n = 0
  · subst n
    have hb : (maskOf l).testBit 0 = true := by simpa [code_zero] using (bit_code l zero).2 h0
    simp only [hb,decide_true,Bool.true_xor]
    symm
    apply Bool.eq_false_iff.mpr
    intro h
    obtain ⟨v,hv,hc⟩ := (bit_maskOf _ 0).1 h
    have he := (code_eq_zero v).1 hc
    simp [he] at hv
  · have hb : decide (0 = n) = false := by simp [Ne.symm hn]
    rw [hb,Bool.xor_false]
    apply Bool.eq_iff_iff.mpr
    simp only [bit_maskOf,List.mem_filter,decide_eq_true_eq]
    constructor
    · rintro ⟨v,hv,hc⟩
      exact ⟨v,⟨hv,by intro h; rw [h,code_zero] at hc; exact hn hc.symm⟩,hc⟩
    · rintro ⟨v,⟨hv,_⟩,hc⟩; exact ⟨v,hv,hc⟩

theorem bad_disjoint (f : V → Bool) (l r : List V) :
    disjoint (maskOf (badList f l)) (maskOf (sums r)) = true ↔
    ∀ x y, x ∈ sums l → y ∈ sums r → ¬(f (add x y) = true) := by
  rw [disjoint_correct]
  constructor
  · intro h x y hx hy hf
    exact h y ((mem_badList f l y).2 ⟨x,hx,hf⟩) hy
  · intro h y hy hr
    obtain ⟨x,hx,hf⟩ := (mem_badList f l y).1 hy
    exact h x y hx hr hf

theorem neg_disjoint (l r : List V) :
    disjoint (maskOf (negSums l)) (maskOf (sums r) ^^^ 1) = true ↔
    ∀ x y, x ∈ sums l → y ∈ sums r → x ≠ zero → add x y ≠ zero := by
  rw [clear_zero _ (zero_mem_sums r),disjoint_correct]
  simp only [negSums,List.mem_map,List.mem_filter,decide_eq_true_eq]
  constructor
  · intro h x y hx hy hne hsum
    have hy' := (add_eq_zero x y).1 hsum
    have hyn : y ≠ zero := by intro hz; rw [hz,add_zero] at hsum; exact hne hsum
    exact h y ⟨x,hx,hy'.symm⟩ ⟨hy,hyn⟩
  · intro h y hy hr
    obtain ⟨x,hx,hxy⟩ := hy
    have hne : x ≠ zero := by intro hz; rw [hz,neg_zero] at hxy; exact hr.2 hxy.symm
    exact h x y hx hr.1 hne ((add_eq_zero x y).2 hxy.symm)

theorem extendMask_correct (f : V → Bool) (S : V) (l : List V) (a : V) :
    disjoint (translate a (maskOf (sums l))) (maskOf (halfForbidden f S)) = extendOK f S l a := by
  apply Bool.eq_iff_iff.mpr
  rw [translate_correct,disjoint_correct]
  simp only [extendOK,List.all_eq_true,safe_iff,List.mem_map,mem_halfForbidden]
  constructor
  · intro h x hx
    have hh := h (add a x) ⟨x,hx,rfl⟩
    exact ⟨fun h => hh (Or.inl h),fun h => hh (Or.inr (Or.inl h)),fun h => hh (Or.inr (Or.inr h))⟩
  · rintro h v ⟨x,hx,rfl⟩ (h0|hs|hf)
    · exact (h x hx).1 h0
    · exact (h x hx).2.1 hs
    · exact (h x hx).2.2 hf

structure State where
  first : Option Nat
  last : Option Nat
  tot : V
  bits : Mask
  negBits : Mask
  bad : Mask
  deriving Repr

def stateOf (D : List V) (f : V → Bool) (p : List Nat) : State :=
  let l := p.map (value D)
  ⟨p.head?,p.getLast?,total l,maskOf (sums l),maskOf (negSums l),maskOf (badList f l)⟩

def initial (f : V → Bool) : State := ⟨none,none,zero,1,1,maskOf (forbiddenList f)⟩

theorem initial_correct (D : List V) (f : V → Bool) : initial f = stateOf D f [] := by
  have h : add zero = id := funext zero_add
  simp [initial,stateOf,total,sums,negSums,badList,neg_zero,h,maskOf,code_zero]

def step (s : State) (i : Nat) (a : V) (translated : Mask) : State :=
  ⟨s.first.or (some i),some i,add s.tot a,s.bits ||| translated,
    s.negBits ||| translate (neg a) s.negBits,s.bad ||| translate (neg a) s.bad⟩

theorem step_correct (D : List V) (f : V → Bool) (p : List Nat) (i : Nat) :
    step (stateOf D f p) i (value D i) (translate (value D i) (stateOf D f p).bits) =
      stateOf D f (p++[i]) := by
  simp [step,stateOf,List.head?_append,List.getLast?_append,List.map_append,total_append,total,add_zero,
    sums_update,neg_update,bad_update]

-- Keep only the sufficient state, not the actual prefix sequence.
def enumerateStates (D : List V) (halfMask : Mask) : Nat → Nat → State → List State
  | 0, _, s => [s]
  | k+1, lower, s => (choices D lower).flatMap fun i =>
      let a := value D i
      let t := translate a s.bits
      if disjoint t halfMask then enumerateStates D halfMask k i (step s i a t) else []

theorem enumerateStates_correct (D : List V) (f : V → Bool) (S : V)
    (k lower : Nat) (p : List Nat) :
    enumerateStates D (maskOf (halfForbidden f S)) k lower (stateOf D f p) =
      (enumerate D f S k lower p).map (stateOf D f) := by
  induction k generalizing lower p with
  | zero => rfl
  | succ k ih =>
    simp only [enumerateStates,enumerate,List.map_flatMap]
    congr 1
    funext i
    have he := extendMask_correct f S (p.map (value D)) (value D i)
    change (if disjoint (translate (value D i) (maskOf (sums (p.map (value D)))))
      (maskOf (halfForbidden f S)) then enumerateStates D (maskOf (halfForbidden f S)) k i
        (step (stateOf D f p) i (value D i) (translate (value D i) (stateOf D f p).bits)) else []) = _
    rw [he,step_correct]
    by_cases h : extendOK f S (p.map (value D)) (value D i) = true
    · simp [h,ih]
    · simp [h]

def crossFast (l r : State) : Bool := disjoint l.bad r.bits && disjoint l.negBits (r.bits ^^^ 1)

theorem crossFast_correct (D : List V) (f : V → Bool) (l r : List Nat) :
    crossFast (stateOf D f l) (stateOf D f r) = crossOK f (l.map (value D)) (r.map (value D)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [crossFast,stateOf,Bool.and_eq_true,bad_disjoint,neg_disjoint,crossOK_iff,CrossGood]
  constructor
  · rintro ⟨hF,hz⟩ x y hx hy; exact ⟨hF x y hx hy,hz x y hx hy⟩
  · intro h; exact ⟨fun x y hx hy => (h x y hx hy).1,fun x y hx hy => (h x y hx hy).2⟩

def joinFast (S : V) (l r : State) : Bool :=
  decide (add l.tot r.tot = S) && decide (l.last.getD 0 ≤ r.first.getD 0) && crossFast l r

theorem joinFast_correct (D : List V) (f : V → Bool) (S : V) (l r : List Nat) :
    joinFast S (stateOf D f l) (stateOf D f r) = joinOK D f S l r := by
  unfold joinFast joinOK orderOK
  rw [crossFast_correct]
  rfl

#print axioms sums_update
#print axioms neg_update
#print axioms bad_update
#print axioms clear_zero
#print axioms bad_disjoint
#print axioms neg_disjoint
#print axioms extendMask_correct
#print axioms step_correct
#print axioms enumerateStates_correct
#print axioms crossFast_correct
#print axioms joinFast_correct
end FastMeet65
