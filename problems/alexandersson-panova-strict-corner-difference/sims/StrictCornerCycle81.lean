import Std

namespace StrictCornerCycle81

-- Vertices are 0,...,n-1. Regular arcs are i -> next i;
-- marked corners are i -> next (next i), and do not carry q-weight.
def next (n i : Nat) : Nat := if i+1<n then i+1 else 0
def rot (n s i : Nat) : Nat := if i+s<n then i+s else i+s-n
def unrot (n s j : Nat) : Nat := if s<=j then j-s else n-s+j

def count (n : Nat) (p : Nat → Bool) : Nat := (List.range n).countP p
def asc (n : Nat) (f : Nat → Nat) : Nat := count n (fun i => decide (f i < f (next n i)))
def feasible (n : Nat) (S : Nat → Bool) (f : Nat → Nat) : Prop :=
  ∀ i < n, S i = true → f i < f (next n (next n i))

theorem next_lt {n i : Nat} (hn : 0<n) (hi : i<n) : next n i<n := by
  unfold next; split <;> omega

theorem rot_lt {n s i : Nat} (hs : s<n) (hi : i<n) : rot n s i<n := by
  unfold rot; split <;> omega

theorem unrot_lt {n s j : Nat} (hs : s<n) (hj : j<n) : unrot n s j<n := by
  unfold unrot; split <;> omega

theorem rot_unrot {n s j : Nat} (hs : s<n) (hj : j<n) : rot n s (unrot n s j)=j := by
  unfold rot unrot; split <;> split <;> omega

theorem unrot_rot {n s i : Nat} (hs : s<n) (hi : i<n) : unrot n s (rot n s i)=i := by
  unfold unrot rot; split <;> split <;> omega

theorem rot_next {n s i : Nat} (hs : s<n) (hi : i<n) : rot n s (next n i) = next n (rot n s i) := by
  unfold rot next
  by_cases h1 : i+1<n <;> simp only [h1,ite_true,ite_false]
  all_goals by_cases h2 : i+s<n <;> simp only [h2,ite_true,ite_false]
  all_goals try split
  all_goals try split
  all_goals omega

theorem rot_perm {n s : Nat} (hs : s<n) : ((List.range n).map (rot n s)).Perm (List.range n) := by
  have hn : ((List.range n).map (rot n s)).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    apply List.Pairwise.imp_of_mem (l := List.range n) (R := fun a b => a ≠ b) (S := fun a b => rot n s a ≠ rot n s b) _ List.nodup_range
    intro a b ha hb hab heq
    have ha' := List.mem_range.mp ha
    have hb' := List.mem_range.mp hb
    have he := congrArg (unrot n s) heq
    rw [unrot_rot hs ha', unrot_rot hs hb'] at he
    exact hab he
  apply (List.perm_ext_iff_of_nodup hn List.nodup_range).2
  intro j
  simp only [List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i,hi,rfl⟩; exact rot_lt hs hi
  · intro hj; exact ⟨unrot n s j,unrot_lt hs hj,rot_unrot hs hj⟩

theorem count_rot {n s : Nat} (hs : s<n) (p : Nat → Bool) : count n (fun i => p (rot n s i)) = count n p := by
  unfold count
  simpa only [List.countP_map,Function.comp_def] using (rot_perm hs).countP_eq p

theorem count_or_le (p q : Nat → Bool) (l : List Nat) : l.countP (fun i => p i || q i) ≤ l.countP p + l.countP q := by
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.countP_cons]
    cases hp : p i <;> cases hq : q i <;> simp [hp,hq] <;> omega

theorem count_eq_of_all {n : Nat} {p : Nat → Bool} (h : ∀ i<n, p i=true) : count n p=n := by
  unfold count
  have he := (List.countP_eq_length (l:=List.range n) (p:=p)).2 (fun i hi => h i (List.mem_range.mp hi))
  simpa using he

theorem count_le (n : Nat) (p : Nat → Bool) : count n p≤n := by
  unfold count
  simpa using (List.countP_le_length (p:=p) (l:=List.range n))

theorem covered_bound {n : Nat} (hn : 3≤n) (S : Nat → Bool)
    (h : ∀ i<n, (S i || S (next n i)) = true) : n≤2*count n S := by
  have h1 := count_eq_of_all h
  have h2 := count_or_le S (fun i => S (next n i)) (List.range n)
  have he : count n (fun i => S (next n i)) = count n S := by
    calc
      _ = count n (fun i => S (rot n 1 i)) := by
        unfold count; apply List.countP_congr
        intro i hi; have hi' := List.mem_range.mp hi
        have hr : next n i = rot n 1 i := by unfold next rot; split <;> omega
        rw [hr]
      _ = _ := count_rot (by omega) S
  change count n (fun i => S i || S (next n i)) ≤ count n S + count n (fun i => S (next n i)) at h2
  omega

theorem exists_max {n : Nat} (hn : 0<n) (f : Nat → Nat) : ∃ j<n, ∀ i<n, f i≤f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n=0
    · subst n
      refine ⟨0,by omega,?_⟩
      intro i hi
      have he : i=0 := by omega
      simpa [he]
    · obtain ⟨j,hj,hmax⟩ := ih (by omega)
      by_cases h : f n ≤ f j
      · refine ⟨j,by omega,?_⟩; intro i hi; by_cases h' : i=n
        · simpa [h'] using h
        · exact hmax i (by omega)
      · refine ⟨n,by omega,?_⟩; intro i hi; by_cases h' : i=n
        · simp [h']
        · have := hmax i (by omega); omega

theorem exists_bound {n : Nat} (hn : 0<n) (f : Nat → Nat) : ∃ B, 0<B ∧ ∀ i<n, f i<B := by
  obtain ⟨j,hj,hmax⟩ := exists_max hn f
  exact ⟨f j+1,by omega,fun i hi => by have := hmax i hi; omega⟩

theorem cycle_bound {n : Nat} (hn : 0<n) (f : Nat → Nat) : asc n f < n := by
  have hle := count_le n (fun i => decide (f i < f (next n i)))
  by_cases h : asc n f < n
  · exact h
  have heq : asc n f = n := by unfold asc at *; omega
  obtain ⟨j,hj,hmax⟩ := exists_max hn f
  have hbad := hmax (next n j) (next_lt hn hj)
  have hall := (List.countP_eq_length (l:=List.range n) (p:=fun i => decide (f i < f (next n i)))).1 (by simpa [asc,count] using heq)
  have hgood := hall j (List.mem_range.mpr hj)
  simp at hgood
  omega

theorem exists_unmarked {n : Nat} (hn : 0<n) {S : Nat → Bool} {f : Nat → Nat} (hf : feasible n S f) : ∃ j<n, S j=false := by
  obtain ⟨j,hj,hmax⟩ := exists_max hn f
  refine ⟨j,hj,?_⟩
  cases hs : S j with
  | false => rfl
  | true => have h1 := hf j hj hs; have h2 := hmax (next n (next n j)) (next_lt hn (next_lt hn hj)); omega

theorem rotate_back {n s : Nat} (hs : s<n) (S : Nat → Bool) (F : Nat → Nat)
    (h : feasible n (fun i => S (rot n s i)) F) :
    ∃ f, feasible n S f ∧ asc n f = asc n F := by
  let f := fun j => F (unrot n s j)
  have hval (i : Nat) (hi : i<n) : f (rot n s i)=F i := by simp [f,unrot_rot hs hi]
  have hn : 0<n := by omega
  refine ⟨f,?_,?_⟩
  · intro j hj hjS
    let i := unrot n s j
    have hi : i<n := unrot_lt hs hj
    have hji : rot n s i=j := rot_unrot hs hj
    have hgood := h i hi (by simpa [hji] using hjS)
    have hnext : rot n s (next n (next n i)) = next n (next n j) := by
      rw [rot_next hs (next_lt hn hi), rot_next hs hi, hji]
    calc
      f j = F i := by rw [← hji,hval i hi]
      _ < F (next n (next n i)) := hgood
      _ = f (next n (next n j)) := by rw [← hnext,hval _ (next_lt hn (next_lt hn hi))]
  · unfold asc
    rw [← count_rot hs (fun j => decide (f j < f (next n j)))]
    unfold count; apply List.countP_congr
    intro i hi; have hi' := List.mem_range.mp hi
    rw [← rot_next hs hi', hval i hi', hval _ (next_lt hn hi')]

-- If the two corners that cross the break are absent, monotone colors work.
theorem low_witness {n : Nat} (hn : 3≤n) (S : Nat → Bool) (h1 : S (n-2)=false) (h2 : S (n-1)=false) :
    feasible n S id ∧ asc n id=n-1 := by
  constructor
  · intro i hi hS
    have hi' : i+2<n := by
      by_cases h : i+2<n
      · exact h
      · have he : i=n-2 ∨ i=n-1 := by omega
        rcases he with he | he <;> rw [he] at hS <;> simp_all
    simp [next,show i+1<n by omega,hi'] <;> omega
  · unfold asc count
    have h : n=(n-1)+1 := by omega
    have hr : List.range n = List.range (n-1) ++ [n-1] := by
      conv => lhs; rw [h,List.range_succ]
    rw [hr,List.countP_append]
    have ha : ((List.range (n-1)).countP (fun i => decide (id i < id (next n i)))) = n-1 := by
      apply count_eq_of_all
      intro i hi
      simp [next,show i+1<n by omega]
    rw [ha]
    simp [next,show ¬(n-1)+1<n by omega]

theorem even_count (m : Nat) : (List.range m).countP (fun i => decide (i%2=0))=(m+1)/2 := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [List.range_succ,List.countP_append,ih,List.countP_singleton]
    split <;> simp_all <;> omega

theorem parity_ascent_bound {n : Nat} (hn : 0<n) (F : Nat → Nat)
    (h : ∀ i, i+1<n → i%2=0 → F i < F (i+1)) : n/2≤asc n F := by
  have hEq : n=(n-1)+1 := by omega
  have hmono : (List.range (n-1)).countP (fun i => decide (i%2=0)) ≤ (List.range (n-1)).countP (fun i => decide (F i < F (next n i))) := by
    apply List.countP_mono_left
    intro i hi he
    have hi' := List.mem_range.mp hi
    simp at he
    simp [next,show i+1<n by omega,h i (by omega) he]
  have hcnt := even_count (n-1)
  unfold asc count
  have hr : List.range n = List.range (n-1) ++ [n-1] := by
    conv => lhs; rw [hEq,List.range_succ]
  rw [hr,List.countP_append]
  omega

-- Parity-separated coloring: only the odd-to-even distance-two wrap
-- can fail. For odd n it is exactly the corner with tail n-2.
theorem parity_witness {n : Nat} (hn : 3≤n) (S : Nat → Bool) (f0 : Nat → Nat)
    (hf0 : feasible n S f0) (hm : S (n-2)=false) : ∃ F, feasible n S F ∧ n/2≤asc n F := by
  obtain ⟨B,hB,hbound⟩ := exists_bound (by omega) f0 (n:=n)
  let F : Nat → Nat := fun i => if i%2=0 then f0 i else B+f0 i
  refine ⟨F,?_,?_⟩
  · intro i hi hSi
    have hs := hf0 i hi hSi
    by_cases h : i+2<n
    · have hnext : next n (next n i)=i+2 := by simp [next,show i+1<n by omega,h]
      rw [hnext] at hs ⊢
      have hp : (i+2)%2=i%2 := by omega
      simp only [F,hp]; split <;> omega
    · have hi' : i=n-2 ∨ i=n-1 := by omega
      rcases hi' with he | he
      · rw [he,hm] at hSi; contradiction
      · have hnext : next n (next n i)=1 := by simp [next,show ¬i+1<n by omega,show 0+1<n by omega]
        rw [hnext] at hs ⊢
        unfold F
        have hib := hbound i hi
        split <;> split <;> omega
  · apply parity_ascent_bound (by omega)
    intro i hi he
    simp [F,he,show (i+1)%2≠0 by omega]
    have := hbound i (by omega)
    omega

-- Find a rotation whose penultimate vertex is the chosen missing corner.
theorem rotate_penultimate {n j : Nat} (hn : 3≤n) (hj : j<n) :
    ∃ s<n, rot n s (n-2)=j := by
  let s := next n (next n j)
  refine ⟨s,next_lt (by omega) (next_lt (by omega) hj),?_⟩
  unfold s next rot; split <;> split <;> split <;> omega

-- Uniform combinatorial theorem underlying the counterexample classification.
theorem marked_witness {n : Nat} (hn : 3≤n) (S : Nat → Bool) (hk : 0<count n S)
    (hex : ∃ f, feasible n S f) : ∃ f, feasible n S f ∧ n≤count n S+asc n f := by
  obtain ⟨f0,hf0⟩ := hex
  by_cases hgap : ∃ j<n, S j=false ∧ S (next n j)=false
  · obtain ⟨j,hj,hj0,hj1⟩ := hgap
    obtain ⟨s,hs,hsj⟩ := rotate_penultimate hn hj
    have hrot1 : rot n s (n-1)=next n j := by
      have he : next n (n-2)=n-1 := by simp [next,show n-2+1<n by omega]; omega
      rw [← he,rot_next hs (by omega),hsj]
    obtain ⟨hF,hA⟩ := low_witness hn (fun i => S (rot n s i)) (by simp [hsj,hj0]) (by simp [hrot1,hj1])
    obtain ⟨f,hf,ha⟩ := rotate_back hs S id hF
    exact ⟨f,hf,by omega⟩
  · have hc : ∀ i<n, (S i || S (next n i)) = true := by
      intro i hi; cases he : S i <;> cases he' : S (next n i) <;> simp [he,he']
      exact False.elim (hgap ⟨i,hi,he,he'⟩)
    have hK := covered_bound hn S hc
    obtain ⟨j,hj,hjm⟩ := exists_unmarked (by omega) hf0
    obtain ⟨s,hs,hsj⟩ := rotate_penultimate hn hj
    let f0' := fun i => f0 (rot n s i)
    have hf0' : feasible n (fun i => S (rot n s i)) f0' := by
      intro i hi hSi
      unfold f0'
      rw [rot_next hs (next_lt (by omega) hi),rot_next hs hi]
      exact hf0 _ (rot_lt hs hi) hSi
    obtain ⟨F,hF,hA⟩ := parity_witness hn (fun i => S (rot n s i)) f0' hf0' (by simp [hsj,hjm])
    obtain ⟨f,hf,ha⟩ := rotate_back hs S F hF
    exact ⟨f,hf,by omega⟩

-- Pascal coefficients of (1+q)^a; the recursion is the exact coefficient
-- recurrence for multiplication by 1+q, including zero outside the degree.
def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | a+1, d+1 => binom a d + binom a (d+1)

theorem binom_above {a d : Nat} (h : a<d) : binom a d=0 := by
  induction a generalizing d with
  | zero => cases d <;> simp_all [binom]
  | succ a ih => cases d with
    | zero => omega
    | succ d => simp [binom,ih (by omega : a<d),ih (by omega : a<d+1)]

theorem binom_top (a : Nat) : binom a a=1 := by
  induction a with
  | zero => rfl
  | succ a ih => simp [binom,ih,binom_above (by omega : a<a+1)]

-- All words of length n in the finite alphabet 0,...,B-1. A word w
-- represents the coloring i |-> w.getD i 0 (only in-range i are used).
def words : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, B => (List.range B).flatMap (fun x => (words n B).map (fun w => x::w))

def wordFun (w : List Nat) (i : Nat) : Nat := w.getD i 0

theorem words_complete {n B : Nat} (f : Nat → Nat) (h : ∀ i<n, f i<B) :
    ∃ w ∈ words n B, ∀ i<n, wordFun w i=f i := by
  induction n generalizing f with
  | zero => exact ⟨[],by simp [words],by omega⟩
  | succ n ih =>
    obtain ⟨w,hw,hf⟩ := ih (fun i => f (i+1)) (fun i hi => h (i+1) (by omega))
    refine ⟨f 0::w,?_,?_⟩
    · simp only [words,List.mem_flatMap,List.mem_range,List.mem_map]
      exact ⟨f 0,h 0 (by omega),w,hw,rfl⟩
    · intro i hi; cases i with
      | zero => simp [wordFun]
      | succ i => simpa [wordFun] using hf i (by omega)

theorem words_sound {n B : Nat} {w : List Nat} (hw : w∈words n B) :
    w.length=n ∧ ∀ i<n, wordFun w i<B := by
  induction n generalizing w with
  | zero =>
    simp [words] at hw
    subst w
    simp
  | succ n ih =>
    simp only [words,List.mem_flatMap,List.mem_range,List.mem_map] at hw
    obtain ⟨x,hx,v,hv,rfl⟩ := hw
    obtain ⟨hlen,hcolors⟩ := ih hv
    refine ⟨by simp [hlen],?_⟩
    intro i hi
    cases i with
    | zero => simpa [wordFun] using hx
    | succ i => simpa [wordFun] using hcolors i (by omega)

theorem words_nodup (n B : Nat) : (words n B).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    simp only [words,List.nodup_iff_pairwise_ne,List.pairwise_flatMap,List.pairwise_map]
    constructor
    · intro a ha
      exact List.Pairwise.imp (fun h he => h (List.cons.inj he).2) ih
    · apply List.Pairwise.imp _ List.nodup_range
      intro a b hab x hx y hy he
      have ⟨v,hv,he1⟩ := List.mem_map.mp hx
      have ⟨w,hw,he2⟩ := List.mem_map.mp hy
      rw [← he1,← he2] at he
      exact hab (List.cons.inj he).1

-- The strict-corner test is exactly the source's conjunction of strict
-- color inequalities. Marked arcs themselves carry no ascent weight.
def good (n : Nat) (S : Nat → Bool) (w : List Nat) : Bool :=
  (List.range n).all (fun i => !S i || decide (wordFun w i < wordFun w (next n (next n i))))

theorem good_iff (n : Nat) (S : Nat → Bool) (w : List Nat) : good n S w = true ↔ feasible n S (wordFun w) := by
  unfold good feasible
  rw [List.all_eq_true]
  constructor
  · intro h i hi hs
    have he := h i (List.mem_range.mpr hi)
    simpa [hs] using he
  · intro h i hi
    cases hs : S i with
    | false => simp [hs]
    | true => simp [hs,h i (List.mem_range.mp hi) hs]

theorem asc_congr {n : Nat} (hn : 0<n) {f g : Nat → Nat} (h : ∀ i<n, f i=g i) : asc n f=asc n g := by
  unfold asc count
  apply List.countP_congr
  intro i hi
  have hi' := List.mem_range.mp hi
  rw [h i hi',h _ (next_lt hn hi')]

theorem feasible_congr {n : Nat} (hn : 0<n) {S : Nat → Bool} {f g : Nat → Nat} (h : ∀ i<n, f i=g i) (hf : feasible n S f) : feasible n S g := by
  intro i hi hs
  rw [← h i hi,← h _ (next_lt hn (next_lt hn hi))]
  exact hf i hi hs

-- Coefficient of q^d in G_Cn(1^B;1+q).
def unmarkedCoeff (n B d : Nat) : Nat :=
  ((words n B).map (fun w => binom (asc n (wordFun w)) d)).sum

-- Coefficient of q^d in q^|S| G_(Cn,S)(1^B;1+q).
def shiftedCoeff (n B : Nat) (S : Nat → Bool) (d : Nat) : Nat :=
  if d<count n S then 0 else
    ((words n B).map (fun w => if good n S w then binom (asc n (wordFun w)) (d-count n S) else 0)).sum

theorem sum_map_zero {α : Type} (l : List α) (F : α → Nat) (h : ∀ x∈l, F x=0) : (l.map F).sum=0 := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [hx,ht]

theorem sum_map_ge_member {α : Type} (l : List α) (F : α → Nat) (w : α) (hw : w∈l) : F w≤(l.map F).sum := by
  induction l with
  | nil => simp at hw
  | cons x l ih =>
    rw [List.map_cons,List.sum_cons]
    rcases List.mem_cons.mp hw with he | ht
    · subst x; omega
    · have h := ih ht; omega

theorem unmarked_zero {n B d : Nat} (hn : 0<n) (hd : n≤d) : unmarkedCoeff n B d=0 := by
  unfold unmarkedCoeff
  apply sum_map_zero
  intro w hw
  exact binom_above (by have := cycle_bound hn (wordFun w); omega)

-- This is the actual negative q-coefficient after finite specialization:
-- not merely a bound on ascent counts, and not a bounded n experiment.
theorem strict_corner_negative {n : Nat} (hn : 3≤n) (S : Nat → Bool) (hk : 0<count n S)
    (hex : ∃ f, feasible n S f) :
    ∃ B d, 0<B ∧ n≤d ∧ unmarkedCoeff n B d < shiftedCoeff n B S d := by
  obtain ⟨f,hf,ha⟩ := marked_witness hn S hk hex
  obtain ⟨B,hB,hfb⟩ := exists_bound (by omega) f (n:=n)
  obtain ⟨w,hw,hwf⟩ := words_complete f hfb
  let d := count n S + asc n f
  have hd : n≤d := ha
  have hfeas := feasible_congr (by omega) (fun i hi => (hwf i hi).symm) hf
  have hg := (good_iff n S w).2 hfeas
  have he := asc_congr (by omega) hwf
  refine ⟨B,d,hB,hd,?_⟩
  rw [unmarked_zero (by omega) hd]
  unfold shiftedCoeff
  have hd1 : ¬d<count n S := by unfold d; omega
  rw [if_neg hd1]
  let W : List Nat → Nat := fun w => if good n S w then binom (asc n (wordFun w)) (d-count n S) else 0
  have hsum := sum_map_ge_member (words n B) W w hw
  have hW : W w=1 := by
    simp only [W,hg,ite_true,he,d,Nat.add_sub_cancel_left,binom_top]
  rw [hW] at hsum
  exact hsum

#print axioms marked_witness
#print axioms cycle_bound
#print axioms strict_corner_negative
#print axioms words_sound
#print axioms words_nodup
#print axioms words_complete
end StrictCornerCycle81
