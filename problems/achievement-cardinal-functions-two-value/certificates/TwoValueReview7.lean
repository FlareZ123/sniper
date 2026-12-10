import Std

namespace TwoValueReview7

/-- A deletion count path can be propagated backwards from its zero endpoint. -/
theorem closedWalk (P : Nat → Prop) (S : Nat → Prop) (g : Nat → Nat)
    (hz : P 0) (hstep : ∀ a b, S (a+b) → P b → P a)
    (hs : ∀ n, S (g n + g (n+1))) (h : g N = 0) : P (g 0) := by
  have aux : ∀ n, n ≤ N → P (g (N-n)) := by
    intro n
    induction n with
    | zero => intro _; simpa [h] using hz
    | succ n ih =>
      intro hn
      have hp := ih (by omega : n ≤ N)
      have he : N - (n+1) + 1 = N-n := by omega
      exact hstep _ _ (hs (N-(n+1))) (he ▸ hp)
  simpa using aux N (Nat.le_refl N)

/-- The deletion graph for {0,1,k} is closed on these four vertices. -/
theorem twoClosed (k a b : Nat) (h : a+b=0 ∨ a+b=1 ∨ a+b=k)
    (hb : b=0 ∨ b=1 ∨ b=k-1 ∨ b=k) : a=0 ∨ a=1 ∨ a=k-1 ∨ a=k := by
  omega

theorem twoWalk (k : Nat) (g : Nat → Nat)
    (hs : ∀ n, g n+g (n+1)=0 ∨ g n+g (n+1)=1 ∨ g n+g (n+1)=k)
    (hz : ∃ N, g N=0) : g 0=0 ∨ g 0=1 ∨ g 0=k-1 ∨ g 0=k := by
  obtain ⟨N,hN⟩ := hz
  exact closedWalk (fun b => b=0 ∨ b=1 ∨ b=k-1 ∨ b=k)
    (fun s => s=0 ∨ s=1 ∨ s=k) g (Or.inl rfl) (twoClosed k) hs hN

/-- An independent endpoint-closed graph for the first genuinely broader family. -/
def wideVertices (k L v : Nat) : Prop :=
  v=0 ∨ v=1 ∨ v=k-1 ∨ v=k ∨ v=L-k ∨ v=L-k+1 ∨ v=L-1 ∨ v=L

theorem wideClosed (k L a b : Nat) (hk : k≥4) (hL : L≥2*k-1)
    (h : a+b=0 ∨ a+b=1 ∨ a+b=k ∨ a+b=L)
    (hb : wideVertices k L b) : wideVertices k L a := by
  unfold wideVertices at *
  omega

theorem wideSmall (k L v : Nat) (hk : k≥4) (hL : L≥2*k-1) (hv : v≤k)
    (h : wideVertices k L v) : v=0 ∨ v=1 ∨ v=k-1 ∨ v=k := by
  unfold wideVertices at h
  omega

/-- A filter containing two distinct elements has at least two elements. -/
theorem twoMembers {α : Type} (xs : List α) (a b : α) (ha : a ∈ xs) (hb : b ∈ xs)
    (hne : a ≠ b) : 2 ≤ xs.length := by
  have hnd : [a,b].Nodup := by simp [hne]
  have hsub : [a,b] ⊆ xs := by
    intro c hc
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hc
    rcases hc with h|h
    · simpa [h] using ha
    · simpa [h] using hb
  exact hnd.length_le_of_subset hsub

/-- At most one row can be opposite the selected majority bit. -/
theorem minorityFromSplit {α : Type} (xs : List α) (bit : α → Bool) (k : Nat)
    (hlen : xs.length=k)
    (hcount : (xs.filter (fun v => !bit v)).length=0 ∨
      (xs.filter (fun v => !bit v)).length=1 ∨
      (xs.filter (fun v => !bit v)).length=k-1 ∨
      (xs.filter (fun v => !bit v)).length=k)
    (hk : k≥4) :
    ∃ m : Bool, ∀ a b, a∈xs → b∈xs → a≠b → bit a=m ∨ bit b=m := by
  let n0 := (xs.filter (fun v => !bit v)).length
  let n1 := (xs.filter bit).length
  have hsum : n0+n1=k := by
    have H : ∀ ys : List α, (ys.filter (fun v => !bit v)).length + (ys.filter bit).length=ys.length := by
      intro ys
      induction ys with
      | nil => simp
      | cons x ys ih => cases h : bit x <;> simp [h, ih] <;> omega
    simpa [n0,n1,hlen] using H xs
  have hsmall : n0≤1 ∨ n1≤1 := by
    change n0=0 ∨ n0=1 ∨ n0=k-1 ∨ n0=k at hcount
    omega
  rcases hsmall with h0|h1
  · refine ⟨true, ?_⟩
    intro a b ha hb hne
    cases hA : bit a <;> cases hB : bit b <;> simp_all only [Bool.false_eq_true, or_false, true_or, or_true]
    have ha' : a ∈ xs.filter (fun v => !bit v) := by simp [ha,hA]
    have hb' : b ∈ xs.filter (fun v => !bit v) := by simp [hb,hB]
    have hh := twoMembers _ a b ha' hb' hne
    change 2 ≤ n0 at hh
    omega
  · refine ⟨false, ?_⟩
    intro a b ha hb hne
    cases hA : bit a <;> cases hB : bit b <;> simp_all only [Bool.true_eq_false, false_or, true_or, or_true]
    have ha' : a ∈ xs.filter bit := by simp [ha,hA]
    have hb' : b ∈ xs.filter bit := by simp [hb,hB]
    have hh := twoMembers _ a b ha' hb' hne
    change 2 ≤ n1 at hh
    omega

/-- Combine two minority supports, never requiring that the support is finite. -/
def combine {α : Type} (m u v : α → Bool) : α → Bool :=
  fun c => if u c=m c then v c else u c

theorem combineAdd {α : Type} (m u v : α → Bool)
    (h : ∀ c, u c=m c ∨ v c=m c) :
    ∀ c, (combine m u v c).toNat + (m c).toNat = (u c).toNat + (v c).toNat := by
  intro c
  rcases h c with hu|hv
  · simp [combine,hu,Nat.add_comm]
  · by_cases he : u c=m c
    · simp [combine,he,hv]
    · simp [combine,he,hv]

theorem pairDiff {i j r s : Nat} (hij : i<j) (hrs : r<s)
    (hne : i≠r ∨ j≠s) :
    (∃ a, (a=i ∨ a=j) ∧ a≠r ∧ a≠s) ∧ (∃ b, (b=r ∨ b=s) ∧ b≠i ∧ b≠j) := by
  constructor
  · by_cases hi : i=r ∨ i=s
    · refine ⟨j,Or.inr rfl,?_,?_⟩ <;> omega
    · exact ⟨i,Or.inl rfl,by omega,by omega⟩
  · by_cases hr : r=i ∨ r=j
    · refine ⟨s,Or.inr rfl,?_,?_⟩ <;> omega
    · exact ⟨r,Or.inl rfl,by omega,by omega⟩

/-- Two distinct unordered pairs cannot have the same combined vector.
    Uses only actual row injectivity, not nonempty deviation of every row. -/
theorem pairInjective {α : Type} (row : Nat → α → Bool) (m : α → Bool)
    (k i j r s : Nat) (hij : i<j) (hrs : r<s) (hj : j<k) (hs : s<k)
    (hinj : ∀ a b, a<k → b<k → row a=row b → a=b)
    (hmin : ∀ a b, a<k → b<k → a≠b → ∀ c, row a c=m c ∨ row b c=m c)
    (he : combine m (row i) (row j)=combine m (row r) (row s)) : i=r ∧ j=s := by
  apply Classical.byContradiction
  intro hn
  have hd : i≠r ∨ j≠s := by omega
  obtain ⟨⟨a,ha,har,has⟩,⟨b,hb,hbi,hbj⟩⟩ := pairDiff hij hrs hd
  have hak : a<k := by omega
  have hbk : b<k := by omega
  have hab : a≠b := by omega
  have haM : row a=m := by
    funext c
    apply Classical.byContradiction
    intro hne
    have hrM : row r c=m c := (hmin a r hak (by omega) har c).resolve_left hne
    have hsM : row s c=m c := (hmin a s hak hs has c).resolve_left hne
    have hc := congrFun he c
    rcases ha with ha|ha
    · subst a
      simp [combine,hne,hrM,hsM] at hc
    · subst a
      have hiM : row i c=m c := (hmin j i hj (by omega) (by omega) c).resolve_left hne
      simp [combine,hiM,hrM,hsM] at hc
      exact hne hc
  have hbM : row b=m := by
    funext c
    apply Classical.byContradiction
    intro hne
    have hiM : row i c=m c := (hmin b i hbk (by omega) hbi c).resolve_left hne
    have hjM : row j c=m c := (hmin b j hbk hj hbj c).resolve_left hne
    have hc := congrFun he.symm c
    rcases hb with hb|hb
    · subst b
      simp [combine,hne,hiM,hjM] at hc
    · subst b
      have hrM : row r c=m c := (hmin s r hs (by omega) (by omega) c).resolve_left hne
      simp [combine,hrM,hiM,hjM] at hc
      exact hne hc
  exact hab (hinj a b hak hbk (haM.trans hbM.symm))

/-- k+1 different unordered pairs, avoiding any combinatorial library. -/
def pairCode (k n : Nat) : Nat × Nat :=
  if n<k-1 then (0,n+1) else if n=k-1 then (1,2) else (1,3)

theorem pairCodeBounds (k n : Nat) (hk : k≥4) (hn : n<k+1) :
    (pairCode k n).1 < (pairCode k n).2 ∧ (pairCode k n).2<k := by
  by_cases h : n<k-1
  · simp [pairCode,h]; omega
  · by_cases h' : n=k-1
    · simp [pairCode,h,h']; omega
    · simp [pairCode,h,h']; omega

theorem pairCodeInjective (k a b : Nat) (hk : k≥4) (ha : a<k+1) (hb : b<k+1)
    (h : pairCode k a=pairCode k b) : a=b := by
  have hfst := congrArg Prod.fst h
  have hsnd := congrArg Prod.snd h
  by_cases hA : a<k-1 <;> by_cases hB : b<k-1 <;>
    by_cases hA' : a=k-1 <;> by_cases hB' : b=k-1 <;>
    simp [pairCode,hA,hB,hA',hB'] at hfst hsnd <;> omega

/-- Actual list-based fiber theorem: no finite-coordinate assumption on α.
    `sum2` is the pair-total operation on values; `linear2` is its exact
    compatibility with coordinatewise bit addition. This is the only additive
    interface needed for the amplification. -/
theorem minorityAmplifies {α β : Type} (eval : (α → Bool) → β)
    (sum2 : β → β → β) (F : β → List (α → Bool))
    (linear2 : ∀ a b c d : α → Bool,
      (∀ i, (a i).toNat+(b i).toNat=(c i).toNat+(d i).toNat) →
      sum2 (eval a) (eval b)=sum2 (eval c) (eval d))
    (cancel2 : ∀ x y z, sum2 x z=sum2 y z → x=y)
    (complete : ∀ t v, v∈F t ↔ eval v=t)
    (nodup : ∀ t, (F t).Nodup)
    (t : β) (k : Nat) (hk : k≥4) (hlen : (F t).length=k)
    (hsplit : ∀ c : α,
      let n := ((F t).filter (fun v => !v c)).length
      n=0 ∨ n=1 ∨ n=k-1 ∨ n=k) : ∃ t', (F t').length ≥ k+1 := by
  classical
  let row : Nat → α → Bool := fun i => (F t).getD i (fun _ => false)
  have hrow : ∀ i, i<k → row i ∈ F t := by
    intro i hi
    have hi' : i<(F t).length := by omega
    rw [show row i = (F t)[i] from (List.getElem_eq_getD _).symm]
    exact List.getElem_mem _
  have hinj : ∀ a b, a<k → b<k → row a=row b → a=b := by
    intro a b ha hb he
    exact (List.Nodup.getD_inj (i:=a) (j:=b) (by omega) (by omega) (nodup t)).mp he
  have hval : ∀ i, i<k → eval (row i)=t := fun i hi => (complete t _).mp (hrow i hi)
  have hmajor : ∀ c : α, ∃ b : Bool, ∀ i j, i<k → j<k → i≠j → row i c=b ∨ row j c=b := by
    intro c
    obtain ⟨b,hb⟩ := minorityFromSplit (F t) (fun v => v c) k hlen (hsplit c) hk
    refine ⟨b,?_⟩
    intro i j hi hj hne
    exact hb (row i) (row j) (hrow i hi) (hrow j hj) (fun he => hne (hinj i j hi hj he))
  let m : α → Bool := fun c => Classical.choose (hmajor c)
  have hm : ∀ i j, i<k → j<k → i≠j → ∀ c, row i c=m c ∨ row j c=m c :=
    fun i j hi hj hne c => Classical.choose_spec (hmajor c) i j hi hj hne
  let v : Nat → α → Bool := fun n => combine m (row (pairCode k n).1) (row (pairCode k n).2)
  have hv : ∀ n, n<k+1 → sum2 (eval (v n)) (eval m)=sum2 t t := by
    intro n hn
    obtain ⟨hp,hq⟩ := pairCodeBounds k n hk hn
    have h1 := linear2 (v n) m (row (pairCode k n).1) (row (pairCode k n).2)
      (combineAdd _ _ _ (hm _ _ (by omega) hq (by omega)))
    rw [hval _ (by omega),hval _ hq] at h1
    exact h1
  have hvInj : ∀ a b, a<k+1 → b<k+1 → v a=v b → a=b := by
    intro a b ha hb he
    obtain ⟨ha1,ha2⟩ := pairCodeBounds k a hk ha
    obtain ⟨hb1,hb2⟩ := pairCodeBounds k b hk hb
    obtain ⟨he1,he2⟩ := pairInjective row m k _ _ _ _ ha1 hb1 ha2 hb2 hinj hm he
    exact pairCodeInjective k a b hk ha hb (Prod.ext he1 he2)
  let target := eval (v 0)
  let V := (List.finRange (k+1)).map (fun n => v n.val)
  have hV : V.Nodup := by
    exact List.Pairwise.map (R := fun a b : Fin (k+1) => a ≠ b) (fun n => v n.val)
      (fun a b hne he => hne (Fin.ext (hvInj _ _ a.isLt b.isLt he))) (List.nodup_finRange _)
  have hsub : V ⊆ F target := by
    intro w hw
    obtain ⟨n,_,he⟩ := List.mem_map.mp hw
    subst w
    apply (complete target _).mpr
    exact cancel2 _ _ _ ((hv n.val n.isLt).trans (hv 0 (by omega)).symm)
  refine ⟨target,?_⟩
  have hbound := hV.length_le_of_subset hsub
  simpa [V] using hbound

/-- Source-complete combinatorial contradiction, parameterized only by the
    analytic deletion-chain and coordinatewise sum interfaces. -/
theorem twoValueImpossible {α β : Type} (eval : (α → Bool) → β)
    (sum2 : β → β → β) (F : β → List (α → Bool))
    (linear2 : ∀ a b c d : α → Bool,
      (∀ i, (a i).toNat+(b i).toNat=(c i).toNat+(d i).toNat) →
      sum2 (eval a) (eval b)=sum2 (eval c) (eval d))
    (cancel2 : ∀ x y z, sum2 x z=sum2 y z → x=y)
    (complete : ∀ t v, v∈F t ↔ eval v=t)
    (nodup : ∀ t, (F t).Nodup)
    (t : β) (k : Nat) (hk : k≥4) (hlen : (F t).length=k)
    (hbound : ∀ t', (F t').length ≤ k)
    (chain : ∀ c : α, ∃ g : Nat → Nat,
      g 0=((F t).filter (fun v => !v c)).length ∧
      (∀ n, g n+g (n+1)=0 ∨ g n+g (n+1)=1 ∨ g n+g (n+1)=k) ∧
      (∃ N, g N=0)) : False := by
  have hs : ∀ c : α, let n := ((F t).filter (fun v => !v c)).length
      n=0 ∨ n=1 ∨ n=k-1 ∨ n=k := by
    intro c
    obtain ⟨g,hg,hwalk,hz⟩ := chain c
    rw [← hg]
    exact twoWalk k g hwalk hz
  obtain ⟨t',ht'⟩ := minorityAmplifies eval sum2 F linear2 cancel2 complete nodup t k hk hlen hs
  have h := hbound t'
  omega

end TwoValueReview7
#print axioms TwoValueReview7.closedWalk
#print axioms TwoValueReview7.twoWalk
#print axioms TwoValueReview7.wideClosed
#print axioms TwoValueReview7.wideSmall
#print axioms TwoValueReview7.minorityFromSplit
#print axioms TwoValueReview7.combineAdd
#print axioms TwoValueReview7.pairInjective
#print axioms TwoValueReview7.pairCodeBounds
#print axioms TwoValueReview7.pairCodeInjective
#print axioms TwoValueReview7.minorityAmplifies
#print axioms TwoValueReview7.twoValueImpossible
