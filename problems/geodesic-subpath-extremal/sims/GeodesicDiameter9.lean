import Std

/-! Literal counting bridge for the alternating-layer diameter certificate.
A metric is the shortest-path distance of the connected graph when instantiated.
GeoPair stores finite arms (extended by the root outside their valid lengths),
unit consecutive distances, and the actual cross-arm distance identities.
The canonical equal-length ordering removes the one reversal ambiguity.
No arithmetic enumeration is assumed by the statements below. -/
namespace GeodesicDiameter9

abbrev Vertex (n : Nat) := Fin n
abbrev Choice (n : Nat) := Vertex n × Vertex n
abbrev Dist (n : Nat) := Vertex n → Vertex n → Nat

def pairCode {n} (a b : Vertex n) : Choice n :=
  if a.val ≤ b.val then (a,b) else (b,a)

theorem pairCode_eq {n} (a b c e : Vertex n) :
    pairCode a b = pairCode c e ↔
    (a = c ∧ b = e) ∨ (a = e ∧ b = c) := by
  constructor
  · intro h
    unfold pairCode at h
    split at h <;> split at h <;> simp only [Prod.mk.injEq] at h
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inr ⟨h.2,h.1⟩
    · exact Or.inl ⟨h.2,h.1⟩
  · intro h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · rfl
    · unfold pairCode
      split <;> split
      · congr 1 <;> apply Fin.ext <;> omega
      · rfl
      · rfl
      · omega

theorem pairCode_symm {n} (a b : Vertex n) : pairCode a b = pairCode b a :=
  (pairCode_eq a b b a).2 (Or.inr ⟨rfl,rfl⟩)

structure GeoPair {n : Nat} (d : Dist n) (v : Vertex n) (i j : Nat) where
  left : Nat → Vertex n
  right : Nat → Vertex n
  leftRoot : left 0 = v
  rightRoot : right 0 = v
  leftTail : ∀ k, i < k → left k = v
  rightTail : ∀ k, j < k → right k = v
  leftEdge : ∀ k, k < i → d (left k) (left (k+1)) = 1
  rightEdge : ∀ k, k < j → d (right k) (right (k+1)) = 1
  cross : ∀ k l, k ≤ i → l ≤ j → d (left k) (right l) = k+l
  equalOrder : i = j → 0 < i → (left 1).val < (right 1).val

variable {n : Nat} {d : Dist n} {v : Vertex n} {i j : Nat}

def GeoPair.layerCode (g : GeoPair d v i j) (k : Nat) : Choice n :=
  if k ≤ i then pairCode (g.left k) (g.right k) else (g.right k,g.right k)

def GeoPair.code (g : GeoPair d v i j) : List (Choice n) :=
  (List.range j).map (fun k => g.layerCode (k+1))

theorem GeoPair.layer_eq_of_code_eq {g h : GeoPair d v i j}
    (hc : g.code = h.code) {k : Nat} (hk : 0 < k) (hkj : k ≤ j) :
    g.layerCode k = h.layerCode k := by
  unfold GeoPair.code at hc
  have e := (List.map_inj_left.mp hc) (k-1) (by simp; omega)
  have t : k-1+1=k := by omega
  simpa only [t] using e

def Straight (g h : GeoPair d v i j) (k : Nat) : Prop :=
  g.left k = h.left k ∧ g.right k = h.right k

def Swapped (g h : GeoPair d v i j) (k : Nat) : Prop :=
  g.left k = h.right k ∧ g.right k = h.left k

theorem GeoPair.doubled_orientation {g h : GeoPair d v i j}
    (hc : g.code = h.code) (hij : i ≤ j) {k : Nat} (hk : 0 < k) (hki : k ≤ i) :
    Straight g h k ∨ Swapped g h k := by
  have e := GeoPair.layer_eq_of_code_eq hc hk (Nat.le_trans hki hij)
  simp only [GeoPair.layerCode, ite_eq_left hki] at e
  exact (pairCode_eq _ _ _ _).1 e

theorem GeoPair.straight_step {g h : GeoPair d v i j}
    (hc : g.code = h.code) (hij : i ≤ j) {k : Nat} (hk : 0 < k) (hki : k < i)
    (hs : Straight g h k) : Straight g h (k+1) := by
  rcases GeoPair.doubled_orientation hc hij (k:=k+1) (by omega) (by omega) with hs' | hw
  · exact hs'
  · have he := h.leftEdge k hki
    rw [← hs.1, ← hw.2] at he
    have hx := g.cross k (k+1) (by omega) (by omega)
    omega

theorem GeoPair.swapped_step {g h : GeoPair d v i j}
    (hc : g.code = h.code) (hij : i ≤ j) {k : Nat} (hk : 0 < k) (hki : k < i)
    (hs : Swapped g h k) : Swapped g h (k+1) := by
  rcases GeoPair.doubled_orientation hc hij (k:=k+1) (by omega) (by omega) with hw | hs'
  · have he := h.rightEdge k (by omega)
    rw [← hs.1, ← hw.2] at he
    have hx := g.cross k (k+1) (by omega) (by omega)
    omega
  · exact hs'

theorem GeoPair.straight_all {g h : GeoPair d v i j}
    (hc : g.code = h.code) (hij : i ≤ j) (hs : Straight g h 1) :
    ∀ k, 0 < k → k ≤ i → Straight g h k := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro hk hi
    by_cases hz : k=0
    · simpa [hz] using hs
    · exact GeoPair.straight_step hc hij (by omega) (by omega) (ih (by omega) (by omega))

theorem GeoPair.swapped_all {g h : GeoPair d v i j}
    (hc : g.code = h.code) (hij : i ≤ j) (hs : Swapped g h 1) :
    ∀ k, 0 < k → k ≤ i → Swapped g h k := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro hk hi
    by_cases hz : k=0
    · simpa [hz] using hs
    · exact GeoPair.swapped_step hc hij (by omega) (by omega) (ih (by omega) (by omega))

theorem GeoPair.single_eq {g h : GeoPair d v i j}
    (hc : g.code = h.code) {k : Nat} (hk : i < k) (hj : k ≤ j) :
    g.right k = h.right k := by
  have e := GeoPair.layer_eq_of_code_eq hc (by omega) hj
  simpa [GeoPair.layerCode, show ¬k≤i by omega] using congrArg Prod.fst e

theorem GeoPair.no_swapped_start {g h : GeoPair d v i j}
    (hc : g.code = h.code) (hij : i ≤ j) (hi : 0 < i) : ¬Swapped g h 1 := by
  intro hs
  by_cases he : i=j
  · have a := g.equalOrder he hi
    have b := h.equalOrder he hi
    rw [← hs.2, ← hs.1] at b
    omega
  · have e := GeoPair.swapped_all hc hij hs i hi (by omega)
    have ee := GeoPair.single_eq hc (k:=i+1) (by omega) (by omega)
    have hd := h.rightEdge i (by omega)
    rw [← e.1, ← ee] at hd
    have hx := g.cross i (i+1) (by omega) (by omega)
    omega

theorem GeoPair.code_injective (hij : i ≤ j) {g h : GeoPair d v i j}
    (hc : g.code = h.code) : g = h := by
  have hs : ∀ k, 0 < k → k ≤ i → Straight g h k := by
    by_cases hi : 0 < i
    · rcases GeoPair.doubled_orientation hc hij (k:=1) (by omega) (by omega) with e | e
      · exact GeoPair.straight_all hc hij e
      · exact False.elim (GeoPair.no_swapped_start hc hij hi e)
    · omega
  have hl : g.left = h.left := by
    funext k
    by_cases h0 : k=0
    · simp [h0,g.leftRoot,h.leftRoot]
    by_cases hk : k≤i
    · exact (hs k (by omega) hk).1
    · rw [g.leftTail k (by omega), h.leftTail k (by omega)]
  have hr : g.right = h.right := by
    funext k
    by_cases h0 : k=0
    · simp [h0,g.rightRoot,h.rightRoot]
    by_cases hk : k≤i
    · exact (hs k (by omega) hk).2
    by_cases hj : k≤j
    · exact GeoPair.single_eq hc (by omega) hj
    · rw [g.rightTail k (by omega), h.rightTail k (by omega)]
  cases g
  cases h
  simp_all

-- All unordered pairs of different positions, in canonical vertex order.
def allPairs {n} : List (Vertex n) → List (Choice n)
  | [] => []
  | a::xs => xs.map (pairCode a) ++ allPairs xs

theorem allPairs_mem {n} {xs : List (Vertex n)} {a b : Vertex n}
    (ha : a ∈ xs) (hb : b ∈ xs) (hne : a ≠ b) : pairCode a b ∈ allPairs xs := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    simp only [List.mem_cons] at ha hb
    simp only [allPairs,List.mem_append]
    rcases ha with rfl | ha
    · rcases hb with rfl | hb
      · exact False.elim (hne rfl)
      · exact Or.inl (List.mem_map.mpr ⟨b,hb,rfl⟩)
    · rcases hb with rfl | hb
      · exact Or.inl (List.mem_map.mpr ⟨a,ha,pairCode_symm _ _⟩)
      · exact Or.inr (ih ha hb)

def triangular : Nat → Nat
  | 0 => 0
  | m+1 => triangular m + m

theorem length_allPairs {n} (xs : List (Vertex n)) :
    (allPairs xs).length = triangular xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [allPairs,triangular,ih,Nat.add_comm]

theorem triangular_twice (m : Nat) : 2 * triangular m = m*(m-1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    cases m with
    | zero => rfl
    | succ k =>
      simp only [triangular, Nat.mul_add, Nat.succ_sub_one] at *
      rw [ih]
      simp only [Nat.succ_mul, Nat.mul_succ]
      omega

theorem triangular_choose2 (m : Nat) : triangular m = m*(m-1)/2 := by
  have h := triangular_twice m
  omega

def layer (d : Dist n) (v : Vertex n) (k : Nat) : List (Vertex n) :=
  (List.finRange n).filter (fun a => d v a == k)

def layerOptions (d : Dist n) (v : Vertex n) (i k : Nat) : List (Choice n) :=
  if k≤i then allPairs (layer d v k) else (layer d v k).map (fun a => (a,a))

theorem layerOptions_length (d : Dist n) (v : Vertex n) (i k : Nat) :
    (layerOptions d v i k).length =
      if k≤i then triangular (layer d v k).length else (layer d v k).length := by
  by_cases h : k≤i <;> simp [layerOptions,h,length_allPairs]

theorem GeoPair.layerCode_mem (g : GeoPair d v i j)
    (hsym : ∀ a b, d a b = d b a) (hzero : ∀ a, d a a=0)
    (_hij : i≤j) {k : Nat} (hk : 0<k) (hj : k≤j) :
    g.layerCode k ∈ layerOptions d v i k := by
  have hr := g.cross 0 k (by omega) hj
  rw [g.leftRoot, Nat.zero_add] at hr
  have hmr : g.right k ∈ layer d v k := by
    simp [layer,hr,List.mem_finRange]
  by_cases hi : k≤i
  · have hl := g.cross k 0 hi (by omega)
    rw [g.rightRoot,Nat.add_zero,hsym] at hl
    have hml : g.left k ∈ layer d v k := by simp [layer,hl,List.mem_finRange]
    have hne : g.left k ≠ g.right k := by
      intro e
      have hx := g.cross k k hi hj
      rw [e,hzero] at hx
      omega
    simp only [GeoPair.layerCode,layerOptions,ite_eq_left hi]
    exact allPairs_mem hml hmr hne
  · simp only [GeoPair.layerCode,layerOptions,ite_eq_right hi]
    exact List.mem_map.mpr ⟨g.right k,hmr,rfl⟩

-- Finite product of lists of possibilities; count exactly, no independence assumption on paths.
def words {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | xs::xss => xs.flatMap (fun x => (words xss).map (List.cons x))

theorem length_flatMap_const {α β : Type} (xs : List α) (f : α → List β) (m : Nat)
    (hf : ∀ a ∈ xs, (f a).length=m) : (xs.flatMap f).length=xs.length*m := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.flatMap_cons,List.length_append,List.length_cons]
    rw [hf a (by simp), ih (fun x hx => hf x (by simp [hx]))]
    simp [Nat.add_mul,Nat.add_comm]

theorem length_words {α : Type} (xss : List (List α)) :
    (words xss).length = (xss.map List.length).prod := by
  induction xss with
  | nil => rfl
  | cons xs xss ih =>
    simp only [words,List.map_cons,List.prod_cons]
    rw [length_flatMap_const xs _ (words xss).length (by simp),ih]

theorem code_mem_words (g : GeoPair d v i j) (hsym : ∀ a b, d a b=d b a)
    (hzero : ∀ a, d a a=0) (hij : i≤j) (ks : List Nat)
    (hb : ∀ k ∈ ks, 0<k ∧ k≤j) :
    ks.map g.layerCode ∈ words (ks.map (layerOptions d v i)) := by
  induction ks with
  | nil => simp [words]
  | cons k ks ih =>
    simp only [List.map_cons,words,List.mem_flatMap]
    refine ⟨g.layerCode k,?_,?_⟩
    · have h := hb k (by simp)
      exact GeoPair.layerCode_mem g hsym hzero hij h.1 h.2
    · exact List.mem_map.mpr ⟨ks.map g.layerCode,ih (fun x hx => hb x (by simp [hx])),rfl⟩

theorem fixed_arm_count (hsym : ∀ a b, d a b=d b a) (hzero : ∀ a, d a a=0)
    (hij : i≤j) (gs : List (GeoPair d v i j)) (hn : gs.Nodup) :
    gs.length ≤ (((List.range j).map (fun k => layerOptions d v i (k+1))).map List.length).prod := by
  let choices := (List.range j).map (fun k => layerOptions d v i (k+1))
  have hn' : (gs.map GeoPair.code).Nodup := by
    unfold List.Nodup at *
    rw [List.pairwise_map]
    exact hn.imp (fun hneq eq => hneq (GeoPair.code_injective hij eq))
  have hsub : gs.map GeoPair.code ⊆ words choices := by
    intro word hw
    obtain ⟨g,_,rfl⟩ := List.mem_map.mp hw
    have hm := code_mem_words g hsym hzero hij ((List.range j).map (·+1)) (by simp; omega)
    simpa [GeoPair.code,choices,List.map_map,Function.comp_def] using hm
  have h := hn'.length_le_of_subset hsub
  simpa [choices,length_words] using h

-- Actual separate-color ball counts; uses only the metric triangle inequality.
def colorClass (c : Vertex n → Bool) (b : Bool) : List (Vertex n) :=
  (List.finRange n).filter (fun z => c z == b)

def colorBall (d : Dist n) (c : Vertex n → Bool) (x : Vertex n) (t : Nat) (b : Bool) : List (Vertex n) :=
  (colorClass c b).filter (fun z => decide (d x z ≤ t))

theorem disjoint_colored_balls (d : Dist n) (c : Vertex n → Bool)
    (hsym : ∀ a b, d a b = d b a) (htri : ∀ a b z, d a b ≤ d a z+d z b)
    (x y : Vertex n) (D t : Nat) (hD : d x y=D) (ht : t<D) (b : Bool) :
    (colorBall d c x t b).length + (colorBall d c y (D-1-t) b).length ≤ (colorClass c b).length := by
  have hc : (colorClass c b).Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)
  have hn : (colorBall d c x t b ++ colorBall d c y (D-1-t) b).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨List.Nodup.sublist List.filter_sublist hc, List.Nodup.sublist List.filter_sublist hc, ?_⟩
    intro a ha z hz eq
    subst z
    simp [colorBall] at ha hz
    have h := htri x y a
    rw [hD,hsym a y] at h
    omega
  have hh : colorBall d c x t b ++ colorBall d c y (D-1-t) b ⊆ colorClass c b := by
    intro z hz
    simp [List.mem_append,colorBall] at hz
    exact hz.elim And.left And.left
  simpa using hn.length_le_of_subset hh

-- Literal Boolean transition test on two consecutive layer selections.
def transitionOK (d : Dist n) (x y : Choice n) : Bool :=
  if x.1=x.2 then
    decide (y.1=y.2 ∧ d x.1 y.1=1)
  else if y.1=y.2 then
    decide ((d x.1 y.1=1 ∧ d x.2 y.1≠1) ∨ (d x.2 y.1=1 ∧ d x.1 y.1≠1))
  else
    decide ((d x.1 y.1=1 ∧ d x.2 y.2=1 ∧ d x.1 y.2≠1 ∧ d x.2 y.1≠1) ∨
            (d x.1 y.2=1 ∧ d x.2 y.1=1 ∧ d x.1 y.1≠1 ∧ d x.2 y.2≠1))

theorem GeoPair.doubled_distinct (g : GeoPair d v i j) (hzero : ∀ a, d a a=0)
    (hij : i≤j) {k : Nat} (hk : 0<k) (hi : k≤i) : g.left k ≠ g.right k := by
  intro e
  have h := g.cross k k hi (by omega)
  rw [e,hzero] at h
  omega

theorem GeoPair.transition_ok (g : GeoPair d v i j)
    (hsym : ∀ a b, d a b=d b a) (hzero : ∀ a, d a a=0) (hij : i≤j)
    {k : Nat} (hk : 0<k) (hj : k<j) :
    transitionOK d (g.layerCode k) (g.layerCode (k+1)) = true := by
  have er := g.rightEdge k hj
  by_cases hi : k+1≤i
  · have h0 : k≤i := by omega
    have hl := g.leftEdge k (by omega)
    have hx := g.cross k (k+1) h0 (by omega)
    have hy := g.cross (k+1) k hi (by omega)
    rw [hsym] at hy
    have nx : d (g.left k) (g.right (k+1)) ≠ 1 := by omega
    have ny : d (g.right k) (g.left (k+1)) ≠ 1 := by omega
    have n0 := g.doubled_distinct hzero hij hk h0
    have n1 := g.doubled_distinct hzero hij (k:=k+1) (by omega) hi
    simp only [GeoPair.layerCode,ite_eq_left h0,ite_eq_left hi,pairCode]
    split <;> split <;> simp [transitionOK,n0,Ne.symm n0,n1,Ne.symm n1,hl,er,nx,ny]
  · by_cases h0 : k≤i
    · have hx := g.cross k (k+1) h0 (by omega)
      have nx : d (g.left k) (g.right (k+1)) ≠ 1 := by omega
      have n0 := g.doubled_distinct hzero hij hk h0
      simp only [GeoPair.layerCode,ite_eq_left h0,ite_eq_right hi,pairCode]
      split <;> simp [transitionOK,n0,Ne.symm n0,er,nx]
    · simp [GeoPair.layerCode,h0,hi,transitionOK,er]

def pairsProduct {α β : Type} (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap (fun x => ys.map (Prod.mk x))

theorem mem_pairsProduct {α β : Type} {xs : List α} {ys : List β} {x : α} {y : β}
    (hx : x∈xs) (hy : y∈ys) : (x,y) ∈ pairsProduct xs ys := by
  exact List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hy,rfl⟩⟩

def transitions (d : Dist n) (v : Vertex n) (i t : Nat) : List (Choice n × Choice n) :=
  (pairsProduct (layerOptions d v i t) (layerOptions d v i (t+1))).filter
    (fun z => transitionOK d z.1 z.2)

theorem GeoPair.transition_mem (g : GeoPair d v i j)
    (hsym : ∀ a b, d a b=d b a) (hzero : ∀ a, d a a=0) (hij : i≤j)
    {t : Nat} (ht : 0<t) (hj : t<j) :
    (g.layerCode t,g.layerCode (t+1)) ∈ transitions d v i t := by
  apply List.mem_filter.mpr
  exact ⟨mem_pairsProduct (g.layerCode_mem hsym hzero hij ht (by omega))
      (g.layerCode_mem hsym hzero hij (by omega) (by omega)),g.transition_ok hsym hzero hij ht hj⟩

-- The three factors before, at, and after the chosen transition.
def preIndices (t : Nat) := List.range' 1 (t-1)
def postIndices (j t : Nat) := List.range' (t+2) (j-t-1)

def GeoPair.transitionCode (g : GeoPair d v i j) (t : Nat) :
    List (Choice n) × (Choice n × Choice n) × List (Choice n) :=
  ((preIndices t).map g.layerCode,(g.layerCode t,g.layerCode (t+1)),
    (postIndices j t).map g.layerCode)

theorem GeoPair.transitionCode_injective (hij : i≤j) {g h : GeoPair d v i j}
    {t : Nat} (ht : 0<t) (hj : t<j) (he : g.transitionCode t=h.transitionCode t) : g=h := by
  have hp := congrArg Prod.fst he
  have hm := congrArg (fun z => z.2.1) he
  have hs := congrArg (fun z => z.2.2) he
  change (preIndices t).map g.layerCode = (preIndices t).map h.layerCode at hp
  change (g.layerCode t,g.layerCode (t+1)) = (h.layerCode t,h.layerCode (t+1)) at hm
  change (postIndices j t).map g.layerCode = (postIndices j t).map h.layerCode at hs
  apply GeoPair.code_injective hij
  unfold GeoPair.code
  apply List.map_inj_left.mpr
  intro k hk
  have hkj := List.mem_range.mp hk
  by_cases hb : k+1<t
  · apply (List.map_inj_left.mp hp) (k+1)
    exact List.mem_range'.mpr ⟨k,by omega,by omega⟩
  by_cases ht0 : k+1=t
  · simpa only [ht0] using congrArg Prod.fst hm
  by_cases ht1 : k+1=t+1
  · simpa only [ht1] using congrArg Prod.snd hm
  · apply (List.map_inj_left.mp hs) (k+1)
    exact List.mem_range'.mpr ⟨k+1-(t+2),by omega,by omega⟩

def transitionCandidates (d : Dist n) (v : Vertex n) (i j t : Nat) :
    List (List (Choice n) × (Choice n × Choice n) × List (Choice n)) :=
  let pre := words ((preIndices t).map (layerOptions d v i))
  let post := words ((postIndices j t).map (layerOptions d v i))
  pre.flatMap (fun a => (transitions d v i t).flatMap (fun z => post.map (fun b => (a,z,b))))

theorem length_transitionCandidates (d : Dist n) (v : Vertex n) (i j t : Nat) :
    (transitionCandidates d v i j t).length =
      (((preIndices t).map (layerOptions d v i)).map List.length).prod *
      ((transitions d v i t).length *
       (((postIndices j t).map (layerOptions d v i)).map List.length).prod) := by
  unfold transitionCandidates
  simp only
  rw [length_flatMap_const _ _ ((transitions d v i t).length * (words ((postIndices j t).map (layerOptions d v i))).length)]
  · simp [length_words]
  · intro a _
    apply length_flatMap_const
    simp

theorem fixed_arm_transition_count (hsym : ∀ a b, d a b=d b a) (hzero : ∀ a, d a a=0)
    (hij : i≤j) (gs : List (GeoPair d v i j)) (hn : gs.Nodup)
    {t : Nat} (ht : 0<t) (hj : t<j) :
    gs.length ≤ (((preIndices t).map (layerOptions d v i)).map List.length).prod *
      ((transitions d v i t).length *
       (((postIndices j t).map (layerOptions d v i)).map List.length).prod) := by
  let f := fun g : GeoPair d v i j => g.transitionCode t
  have hn' : (gs.map f).Nodup := by
    unfold List.Nodup at *
    rw [List.pairwise_map]
    exact hn.imp (fun ne eq => ne (GeoPair.transitionCode_injective hij ht hj eq))
  have hsub : gs.map f ⊆ transitionCandidates d v i j t := by
    intro word hw
    obtain ⟨g,_,rfl⟩ := List.mem_map.mp hw
    unfold f GeoPair.transitionCode transitionCandidates
    simp only [List.mem_flatMap]
    refine ⟨_,code_mem_words g hsym hzero hij _ ?_,_,g.transition_mem hsym hzero hij ht hj,?_⟩
    · intro k hk
      obtain ⟨a,ha,e⟩ := List.mem_range'.mp hk
      omega
    · apply List.mem_map.mpr
      refine ⟨_,code_mem_words g hsym hzero hij _ ?_,rfl⟩
      intro k hk
      obtain ⟨a,ha,e⟩ := List.mem_range'.mp hk
      omega
  have h := hn'.length_le_of_subset hsub
  simpa [length_transitionCandidates] using h

-- Distinct choices: ensures the transition list counts the actual E/X/M events once.
theorem allPairs_witness {n} {xs : List (Vertex n)} {p : Choice n}
    (hp : p∈allPairs xs) : ∃ a∈xs, ∃ b∈xs, pairCode a b=p := by
  induction xs with
  | nil => simp [allPairs] at hp
  | cons a xs ih =>
    simp only [allPairs,List.mem_append] at hp
    rcases hp with hp | hp
    · obtain ⟨b,hb,e⟩ := List.mem_map.mp hp
      exact ⟨a,by simp,b,by simp [hb],e⟩
    · obtain ⟨a',ha,b,hb,e⟩ := ih hp
      exact ⟨a',by simp [ha],b,by simp [hb],e⟩

theorem allPairs_nodup {n} {xs : List (Vertex n)} (hn : xs.Nodup) : (allPairs xs).Nodup := by
  induction xs with
  | nil => simp [allPairs]
  | cons a xs ih =>
    obtain ⟨ha,hxs⟩ := List.nodup_cons.mp hn
    simp only [allPairs,List.nodup_append]
    refine ⟨?_,ih hxs,?_⟩
    · unfold List.Nodup at *
      rw [List.pairwise_map]
      apply hxs.imp
      intro b c hne he
      rcases (pairCode_eq a b a c).mp he with he | he
      · exact hne he.2
      · exact hne (he.2.trans he.1)
    · intro p hp q hq he
      obtain ⟨b,hb,ep⟩ := List.mem_map.mp hp
      obtain ⟨c,hc,e,hee,eq⟩ := allPairs_witness hq
      have h := (pairCode_eq a b c e).mp (ep.trans (he.trans eq.symm))
      rcases h with h | h
      · exact ha (h.1.symm ▸ hc)
      · exact ha (h.1.symm ▸ hee)

theorem layerOptions_nodup (d : Dist n) (v : Vertex n) (i k : Nat) :
    (layerOptions d v i k).Nodup := by
  have hn : (layer d v k).Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)
  by_cases h : k≤i
  · simpa [layerOptions,h] using allPairs_nodup hn
  · simp only [layerOptions,ite_eq_right h]
    unfold List.Nodup at *
    rw [List.pairwise_map]
    exact hn.imp (fun ne eq => ne (congrArg Prod.fst eq))

theorem pairsProduct_nodup {α β : Type} {xs : List α} {ys : List β}
    (hx : xs.Nodup) (hy : ys.Nodup) : (pairsProduct xs ys).Nodup := by
  induction xs with
  | nil => simp [pairsProduct]
  | cons a xs ih =>
    obtain ⟨ha,hxs⟩ := List.nodup_cons.mp hx
    simp only [pairsProduct,List.flatMap_cons,List.nodup_append]
    refine ⟨?_,ih hxs,?_⟩
    · unfold List.Nodup at *
      rw [List.pairwise_map]
      exact hy.imp (fun ne eq => ne (congrArg Prod.snd eq))
    · intro p hp q hq he
      obtain ⟨b,_,rfl⟩ := List.mem_map.mp hp
      obtain ⟨c,hc,hq⟩ := List.mem_flatMap.mp hq
      obtain ⟨e,_,rfl⟩ := List.mem_map.mp hq
      have eq : a=c := congrArg Prod.fst he
      exact ha (eq.symm ▸ hc)

theorem transitions_nodup (d : Dist n) (v : Vertex n) (i t : Nat) :
    (transitions d v i t).Nodup :=
  List.Nodup.sublist List.filter_sublist (pairsProduct_nodup (layerOptions_nodup d v i t) (layerOptions_nodup d v i (t+1)))

#print axioms GeoPair.code_injective
#print axioms triangular_choose2
#print axioms fixed_arm_count
#print axioms disjoint_colored_balls
#print axioms GeoPair.transition_ok
#print axioms fixed_arm_transition_count
#print axioms transitions_nodup
end GeodesicDiameter9
