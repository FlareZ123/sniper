import Std

namespace RegionReview145

universe u

-- A reflexive-transitive path with each individual step recorded.
inductive Path {S : Type u} (R : S → S → Prop) : S → S → Prop where
  | nil (s : S) : Path R s s
  | cons {s t v : S} : R s t → Path R t v → Path R s v

namespace Path

theorem trans {S : Type u} {R : S → S → Prop} {a b c : S}
    (h : Path R a b) (g : Path R b c) : Path R a c := by
  induction h with
  | nil => exact g
  | cons s _ ih => exact Path.cons s (ih g)

theorem mono {S : Type u} {R Q : S → S → Prop} {a b : S}
    (h : Path R a b) (le : ∀ x y, R x y → Q x y) : Path Q a b := by
  induction h with
  | nil x => exact Path.nil x
  | cons s _ ih => exact Path.cons (le _ _ s) ih

end Path

section Forward

abbrev Pos := Nat → Int

def inc (k : Nat) (a : Pos) : Prop := ∀ j, j+1<k → a j+1≤a (j+1)
def below (k : Nat) (a b : Pos) : Prop := ∀ j, j<k → a j≤b j
def within (k : Nat) (R : Int→Int) (a : Pos) : Prop := a (k-1)≤R (a 0)
def noBarrier (k : Nat) (R : Int→Int) (a b : Pos) : Prop :=
  ∀ s, a 0≤s → s<b 0 → R s≠s+(k:Int)-1

def bump (a : Pos) (i : Nat) : Pos := fun j => if j=i then a j+1 else a j

def allowed (k : Nat) (R : Int→Int) (a : Pos) (i : Nat) : Prop :=
  i<k ∧ (i+1<k → a i+2≤a (i+1)) ∧ (i=k-1 → a i+1≤R (a 0))

-- If all coordinates that still need to move are blocked, the entire
-- differing suffix is forced consecutive and ends at the right boundary.
theorem propagate_blocked (a b : Pos) (k : Nat)
    (step : ∀ i, i+1<k → a i<b i → a (i+1)=a i+1 ∧ a (i+1)<b (i+1))
    (i : Nat) (hdiff : a i<b i) : ∀ d, i+d<k →
      a (i+d)=a i+(d:Int) ∧ a (i+d)<b (i+d) := by
  intro d
  induction d with
  | zero => intro _; simp [hdiff]
  | succ d ih =>
    intro h
    have ih' := ih (by omega)
    have st := step (i+d) (by omega) ih'.2
    rw [show i+(d+1)=i+d+1 by omega]
    constructor
    · rw [st.1, ih'.1]; omega
    · exact st.2

-- The actual no-deadlock lemma used by the forward reachability algorithm.
-- It is uniform in tuple size and the (arbitrary monotone) right-end map.
theorem exists_bump (k : Nat) (R : Int→Int) (a b : Pos)
    (hk : 2≤k) (ha : inc k a) (hb : inc k b) (hab : below k a b)
    (hwa : within k R a) (hwb : within k R b) (nb : noBarrier k R a b)
    (diff : ∃ i, i<k ∧ a i<b i) :
    ∃ i, a i<b i ∧ allowed k R a i := by
  classical
  apply Classical.byContradiction
  intro hn
  have blocked : ∀ i, i<k → a i<b i → ¬ allowed k R a i := by
    intro i hi hlt hgood; exact hn ⟨i,hlt,hgood⟩
  have next : ∀ i, i+1<k → a i<b i → a (i+1)=a i+1 ∧ a (i+1)<b (i+1) := by
    intro i hi hlt
    have ha' := ha i hi
    have hb' := hb i hi
    have neq : ¬ a i+2≤a (i+1) := by
      intro h; exact blocked i (by omega) hlt ⟨by omega,fun _ => h,fun hh => by omega⟩
    constructor <;> omega
  have last : a (k-1)<b (k-1) → a (k-1)=R (a 0) := by
    intro hlt
    have hwa' := hwa
    unfold within at hwa'
    have neq : ¬ a (k-1)+1≤R (a 0) := by
      intro h
      exact blocked (k-1) (by omega) hlt ⟨by omega,fun hh => by omega,fun _ => h⟩
    omega
  obtain ⟨i,hi,hdiff⟩ := diff
  have hlast := propagate_blocked a b k next i hdiff (k-1-i) (by omega)
  rw [show i+(k-1-i)=k-1 by omega] at hlast
  have endeq := last hlast.2
  have hfirst : a 0<b 0 := by
    have hle := hab 0 (by omega)
    apply Classical.byContradiction
    intro h
    have eq : a 0=b 0 := by omega
    have hend := hwb
    unfold within at hend
    rw [←eq,←endeq] at hend
    omega
  have all := propagate_blocked a b k next 0 hfirst (k-1) (by omega)
  simp only [Nat.zero_add] at all
  have eq : R (a 0)=a 0+(k:Int)-1 := by omega
  exact nb (a 0) (Int.le_refl _) hfirst eq

theorem bump_inc (k : Nat) (a : Pos) (i : Nat) (ha : inc k a)
    (cond : i+1<k → a i+2≤a (i+1)) : inc k (bump a i) := by
  intro j hj
  have hj' := ha j hj
  by_cases h : j=i
  · subst j
    have hc := cond hj
    simp [bump]
    omega
  · by_cases h' : j+1=i
    · rw [← h']
      simp [bump]
      omega
    · simp [bump,h,h',hj']

theorem bump_below (k : Nat) (a b : Pos) (i : Nat) (hab : below k a b)
    (hlt : a i<b i) : below k (bump a i) b := by
  intro j hj; by_cases h : j=i
  · subst j; simp [bump]; omega
  · simpa [bump,h] using hab j hj

theorem bump_mono (a : Pos) (j i : Nat) : a j≤bump a i j := by
  by_cases h : j=i <;> simp [bump,h] <;> omega

theorem bump_within (k : Nat) (R : Int→Int) (a : Pos) (i : Nat)
    (hmono : ∀ x y, x≤y → R x≤R y)
    (hwa : within k R a) (cond : i=k-1 → a i+1≤R (a 0)) :
    within k R (bump a i) := by
  have hR := hmono (a 0) (bump a i 0) (bump_mono a 0 i)
  unfold within at hwa ⊢
  by_cases h : i=k-1
  · have c := cond h
    have hb : bump a i (k-1)=a i+1 := by rw [←h]; simp [bump]
    rw [hb]
    exact Int.le_trans c hR
  · have hn : k-1≠i := Ne.symm h
    have hb : bump a i (k-1)=a (k-1) := by simp [bump,hn]
    rw [hb]
    exact Int.le_trans hwa hR

-- Finite sum of nonnegative coordinate deficits, no Mathlib needed.
def deficit (a b : Pos) : Nat → Nat
  | 0 => 0
  | k+1 => deficit a b k + (b k-a k).toNat

theorem deficit_bump_outside (a b : Pos) (i k : Nat) (hi : k≤i) :
    deficit (bump a i) b k=deficit a b k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hneq : k≠i := by omega
    simp [deficit,bump,hneq,ih (by omega)]

theorem deficit_bump (a b : Pos) (i k : Nat) (hi : i<k)
    (hlt : a i<b i) : deficit (bump a i) b k+1=deficit a b k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : i=k
    · subst k
      have he := deficit_bump_outside a b i i (by omega)
      rw [deficit,deficit,he]
      have hb : bump a i i=a i+1 := by simp [bump]
      rw [hb]
      have h0 : 0≤b i-(a i+1) := by omega
      have h1 : 0≤b i-a i := by omega
      have e0 := Int.toNat_of_nonneg h0
      have e1 := Int.toNat_of_nonneg h1
      omega
    · have hlt' : i<k := by omega
      have hneq : k≠i := Ne.symm h
      have h1 := ih hlt'
      simp [deficit,bump,hneq]
      omega

def ForwardStep (k : Nat) (R : Int→Int) (a b : Pos) : Prop :=
  inc k a ∧ within k R a ∧ inc k b ∧ within k R b ∧
  ∃ i, i<k ∧ b=bump a i

-- Complete greedy forward path, modulo irrelevant coordinates >=k.
-- Each step increments exactly one coordinate and preserves validity.
theorem forward_path (k : Nat) (R : Int→Int) (a b : Pos)
    (hk : 2≤k) (mono : ∀ x y, x≤y → R x≤R y)
    (ha : inc k a) (hb : inc k b) (hab : below k a b)
    (hwa : within k R a) (hwb : within k R b) (nb : noBarrier k R a b) :
    ∃ c, Path (ForwardStep k R) a c ∧ ∀ j, j<k → c j=b j := by
  classical
  let P (d : Nat) : Prop := ∀ a : Pos, deficit a b k=d → inc k a → below k a b →
    within k R a → noBarrier k R a b →
    ∃ c, Path (ForwardStep k R) a c ∧ ∀ j, j<k → c j=b j
  have H : ∀ d, P d := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro x hd hx hxb hw hn
      by_cases h : ∃ i, i<k ∧ x i<b i
      · obtain ⟨i,hlt,hi,hnext,hlast⟩ := exists_bump k R x b hk hx hb hxb hw hwb hn h
        let y := bump x i
        have hy : inc k y := bump_inc k x i hx hnext
        have hyb : below k y b := bump_below k x b i hxb hlt
        have hyw : within k R y := bump_within k R x i mono hw hlast
        have hyn : noBarrier k R y b := by
          intro s hs ht; exact hn s (Int.le_trans (bump_mono x 0 i) hs) ht
        have dd := deficit_bump x b i k hi hlt
        have dlt : deficit y b k<d := by dsimp [y]; omega
        obtain ⟨c,hpath,heq⟩ := ih (deficit y b k) dlt y rfl hy hyb hyw hyn
        exact ⟨c,Path.cons ⟨hx,hw,hy,hyw,i,hi,rfl⟩ hpath,heq⟩
      · refine ⟨x,Path.nil x,?_⟩
        intro j hj
        have hle := hxb j hj
        apply Classical.byContradiction
        intro hh
        exact h ⟨j,hj,by omega⟩
  exact H (deficit a b k) a rfl ha hab hwa nb

end Forward

section WrapIteration

variable {S : Type u} (le wrap : S → S → Prop)
variable (refl : ∀ a, le a a) (tr : ∀ {a b c}, le a b → le b c → le a c)

def One (a b : S) : Prop := ∃ x y, le a x ∧ wrap x y ∧ le y b

def Runs : Nat → S → S → Prop
  | 0, a, b => le a b
  | n+1, a, b => ∃ c, Runs n a c ∧ One le wrap c b

def iterate (F : S → Option S) : Nat → S → Option S
  | 0, a => some a
  | n+1, a => (iterate F n a).bind F

-- The exact one-wrap minimum suffices for arbitrary path lengths.
-- The formula tracks paths with *exactly* n wraps, not just at most n.
include refl tr in
theorem runs_iff (F : S → Option S)
    (spec : ∀ a b, One le wrap a b ↔ ∃ z, F a = some z ∧ le z b)
    (n : Nat) (a b : S) :
    Runs le wrap n a b ↔ ∃ z, iterate F n a = some z ∧ le z b := by
  induction n generalizing b with
  | zero => simp [Runs, iterate]
  | succ n ih =>
    constructor
    · rintro ⟨c, hrun, x, y, hcx, hxy, hyb⟩
      obtain ⟨z, hz, hzc⟩ := (ih c).mp hrun
      obtain ⟨w, hw, hwb⟩ := (spec z b).mp ⟨x,y,tr hzc hcx,hxy,hyb⟩
      exact ⟨w,by simp [iterate,hz,hw],hwb⟩
    · rintro ⟨z,hz,hzb⟩
      cases h : iterate F n a with
      | none => simp [iterate,h] at hz
      | some c =>
        have hc : F c = some z := by simpa [iterate,h] using hz
        exact ⟨c,(ih c).mpr ⟨c,h,refl c⟩,(spec c b).mpr ⟨z,hc,hzb⟩⟩

-- If successive wrapped states descend, a reached terminal minimum
-- captures every nonzero wrap count up to that terminal index. The
-- extra unwrapped upper set is exactly le a b.
include refl tr in
theorem descending_chain (F : S → Option S) (a : S) (m : Nat)
    (chain : ∀ i, 1≤i → i<m → ∀ x y, iterate F i a=some x →
       iterate F (i+1) a=some y → le y x)
    (hm : iterate F m a = some z) (n : Nat) (hn : 1≤n) (hnm : n≤m)
    (hi : iterate F n a = some w) : le z w := by
  induction m generalizing z with
  | zero => omega
  | succ m ih =>
    by_cases h : n=m+1
    · subst n; rw [hi] at hm; cases hm; exact refl _
    · have hnm' : n≤m := by omega
      cases he : iterate F m a with
      | none => simp [iterate,he] at hm
      | some x =>
        exact tr (chain m (by omega) (by omega) x z he hm)
          (ih (fun i h1 h2 => chain i h1 (by omega)) he hnm')

end WrapIteration

section Hereditary

variable {V : Type u} (arc : V → V → Prop) (good : List V → Prop)

-- The order of the list is token identity, not vertex position. A literal
-- slide preserves that order; dropping a token deletes one list entry.
inductive Slide : List V → List V → Prop where
  | mk (p q : List V) (x y : V) : arc x y → y ∉ p++x::q →
      good (p++x::q) → good (p++y::q) → Slide (p++x::q) (p++y::q)

inductive Mixed : List V → List V → Prop where
  | slide {a b} : Slide arc good a b → Mixed a b
  | drop (p q : List V) (x : V) : good (p++x::q) → good (p++q) →
      Mixed (p++x::q) (p++q)

variable (hered : ∀ {a b : List V}, a.Sublist b → good b → good a)
include hered

-- Restrict one mixed step backwards along any sublist of its result.
-- If the slid token is not retained, there is no projected step.
theorem restrict_step {A B C : List V} (h : Mixed arc good A B) (sub : C.Sublist B) :
    ∃ D, D.Sublist A ∧ Path (Slide arc good) D C := by
  cases h with
  | drop p q x ga gb =>
    have hab : (p++q).Sublist (p++x::q) := (List.Sublist.refl p).append (List.sublist_cons_self x q)
    exact ⟨C,sub.trans hab,Path.nil C⟩
  | slide h =>
    cases h with
    | mk p q x y harc hfree ga gb =>
      obtain ⟨p',tail,rfl,hp,ht⟩ := List.sublist_append_iff.mp sub
      rcases List.sublist_cons_iff.mp ht with hq | ⟨q',rfl,hq⟩
      · exact ⟨p'++tail,hp.append (hq.cons x),Path.nil _⟩
      · have sa : (p'++x::q').Sublist (p++x::q) := hp.append (hq.cons_cons x)
        have sb : (p'++y::q').Sublist (p++y::q) := hp.append (hq.cons_cons y)
        have hf : y ∉ p'++x::q' := fun hm => hfree (sa.subset hm)
        exact ⟨p'++x::q',sa,Path.cons (Slide.mk p' q' x y harc hf (hered sa ga) (hered sb gb)) (Path.nil _)⟩

-- All final surviving tokens can be selected at time zero. This argument
-- handles any hereditary configuration constraint and arbitrary digraph.
theorem restrict_path {A B C : List V} (h : Path (Mixed arc good) A B)
    (sub : C.Sublist B) : ∃ D, D.Sublist A ∧ Path (Slide arc good) D C := by
  induction h generalizing C with
  | nil => exact ⟨C,sub,Path.nil C⟩
  | cons h _ ih =>
    obtain ⟨E,he,hp⟩ := ih sub
    obtain ⟨D,hd,hq⟩ := restrict_step arc good hered h he
    exact ⟨D,hd,hq.trans hp⟩

omit hered in
theorem slide_length {A B : List V} (h : Slide arc good A B) : A.length=B.length := by
  cases h <;> simp

omit hered in
theorem pure_length {A B : List V} (h : Path (Slide arc good) A B) : A.length=B.length := by
  induction h with
  | nil => rfl
  | cons h _ ih => exact (slide_length arc good h).trans ih

theorem drop_to_sublist {A B : List V} (h : B.Sublist A) (p : List V)
    (hg : good (p++A)) : Path (Mixed arc good) (p++A) (p++B) := by
  induction h generalizing p with
  | slnil => exact Path.nil _
  | cons x h ih =>
    rename_i a b
    have s := (List.Sublist.refl p).append (List.sublist_cons_self x b)
    have g := hered s hg
    exact Path.cons (Mixed.drop p _ x hg g) (ih p g)
  | cons_cons x h ih =>
    simpa [List.append_assoc] using ih (p++[x]) (by simpa [List.append_assoc] using hg)

-- Exact deletion-first reduction, including converse and cardinality.
theorem deletion_first {A B : List V} (hg : good A) :
    Path (Mixed arc good) A B ↔
    ∃ D, D.Sublist A ∧ D.length=B.length ∧ Path (Slide arc good) D B := by
  constructor
  · intro h
    obtain ⟨D,hs,hp⟩ := restrict_path arc good hered h (List.Sublist.refl B)
    exact ⟨D,hs,pure_length arc good hp,hp⟩
  · rintro ⟨D,hs,_,hp⟩
    have hdrop := drop_to_sublist arc good hered hs [] (by simpa using hg)
    have hdrop' : Path (Mixed arc good) A D := by simpa using hdrop
    exact hdrop'.trans (hp.mono fun _ _ h => Mixed.slide h)

end Hereditary

#print axioms exists_bump
#print axioms bump_inc
#print axioms bump_within
#print axioms deficit_bump
#print axioms forward_path
#print axioms runs_iff
#print axioms descending_chain
#print axioms restrict_step
#print axioms restrict_path
#print axioms deletion_first
end RegionReview145
