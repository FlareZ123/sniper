
import Std
set_option linter.unusedSimpArgs false
namespace LuckyParking43

structure Car where
  pref : Nat
  slot : Option Nat
  deriving DecidableEq, Repr

def initial (w : List Nat) : List Car := w.map (fun p => ⟨p,none⟩)

def fill (s : Nat) : List Car → List Car
  | [] => []
  | c::cs => if c.slot=none ∧ c.pref≤s then ⟨c.pref,some s⟩::cs else c::fill s cs

def run : Nat → List Car → List Car
  | 0,xs => xs
  | s+1,xs => fill (s+1) (run s xs)

def addSlot (used : List Nat) (c : Car) : List Nat :=
  match c.slot with
  | none => used
  | some q => q::used

def carGreedy (s : Nat) (used : List Nat) (c : Car) : Prop :=
  match c.slot with
  | none => ∀ t, c.pref≤t → t≤s → t∈used
  | some q => c.pref≤q ∧ q∉used ∧ q≤s ∧ ∀ t, c.pref≤t → t<q → t∈used

def PrefixGreedy (s : Nat) (used : List Nat) : List Car → Prop
  | [] => True
  | c::cs => carGreedy s used c ∧ PrefixGreedy s (addSlot used c) cs

def Chronological (used : List Nat) : List Car → Prop
  | [] => True
  | c::cs => ∃ q, c.slot=some q ∧ c.pref≤q ∧ q∉used ∧
      (∀ t, c.pref≤t → t<q → t∈used) ∧ Chronological (q::used) cs

@[simp] theorem initial_prefs (w : List Nat) : (initial w).map Car.pref=w := by
  induction w with
  | nil => rfl
  | cons p w ih => simp [initial] at *; exact ih

@[simp] theorem fill_prefs (s : Nat) (xs : List Car) : (fill s xs).map Car.pref=xs.map Car.pref := by
  induction xs with
  | nil => rfl
  | cons c cs ih => simp only [fill]; split <;> simp [ih]

@[simp] theorem run_prefs (s : Nat) (xs : List Car) : (run s xs).map Car.pref=xs.map Car.pref := by
  induction s with
  | zero => rfl
  | succ s ih => simp [run,ih]

theorem raiseGreedy (s : Nat) (used used' : List Nat) (xs : List Car)
    (hu : ∀ t, t∈used' ↔ t=s+1 ∨ t∈used)
    (hg : PrefixGreedy s used xs) : PrefixGreedy (s+1) used' xs := by
  induction xs generalizing used used' with
  | nil => trivial
  | cons c cs ih =>
    obtain ⟨hc,ht⟩ := hg
    constructor
    · cases hs : c.slot with
      | none =>
        simp only [carGreedy,hs] at hc ⊢
        intro t hp ht'
        apply (hu t).2
        by_cases he : t=s+1
        · exact Or.inl he
        · exact Or.inr (hc t hp (by omega))
      | some q =>
        simp only [carGreedy,hs] at hc ⊢
        refine ⟨hc.1,?_,by omega,?_⟩
        · intro hmem
          rcases (hu q).1 hmem with he|hm
          · omega
          · exact hc.2.1 hm
        · intro t h1 h2
          exact (hu t).2 (Or.inr (hc.2.2.2 t h1 h2))
    · apply ih (addSlot used c) (addSlot used' c) _ ht
      intro t
      cases hs : c.slot <;> simp [addSlot,hs,hu,or_assoc,or_left_comm,or_comm]

theorem fill_greedy (s : Nat) (used : List Nat) (xs : List Car)
    (hu : ∀ t∈used, t≤s) (hg : PrefixGreedy s used xs) :
    PrefixGreedy (s+1) used (fill (s+1) xs) := by
  induction xs generalizing used with
  | nil => trivial
  | cons c cs ih =>
    obtain ⟨hc,ht⟩ := hg
    cases hs : c.slot with
    | some q =>
      simp only [carGreedy,hs] at hc
      simp only [fill,hs,Option.some_ne_none,false_and,ite_false,PrefixGreedy]
      constructor
      · simpa only [carGreedy,hs] using
          (show c.pref≤q ∧ q∉used ∧ q≤s+1 ∧ ∀ t,c.pref≤t→t<q→t∈used from
            ⟨hc.1,hc.2.1,by omega,hc.2.2.2⟩)
      · apply ih (addSlot used c) _ ht
        intro t hm
        simp [addSlot,hs] at hm
        rcases hm with he|hm
        · omega
        · exact hu t hm
    | none =>
      simp only [carGreedy,hs] at hc
      have ht' : PrefixGreedy s used cs := by simpa [addSlot,hs] using ht
      by_cases hp : c.pref≤s+1
      · simp only [fill,hs,hp,and_self,ite_true,PrefixGreedy]
        constructor
        · simp only [carGreedy]
          refine ⟨hp,?_,Nat.le_refl _,?_⟩
          · intro hm
            have := hu (s+1) hm
            omega
          · intro t h1 h2
            exact hc t h1 (by omega)
        · apply raiseGreedy s used ((s+1)::used) cs _ ht'
          intro t
          simp
      · simp only [fill,hs,true_and,hp,ite_false,PrefixGreedy]
        constructor
        · simp only [carGreedy,hs]
          intro t h1 h2
          omega
        · simpa [addSlot,hs] using ih used hu ht'

theorem initial_greedy (w : List Nat) (hp : ∀ p∈w, 0<p) :
    PrefixGreedy 0 [] (initial w) := by
  induction w with
  | nil => trivial
  | cons p w ih =>
    have hpos := hp p (by simp)
    constructor
    · change ∀ t : Nat, p≤t → t≤0 → t∈([] : List Nat)
      intro t h1 h2
      omega
    · apply ih
      intro q hq
      exact hp q (by simp [hq])

theorem run_greedy (s : Nat) (w : List Nat) (hp : ∀ p∈w, 0<p) :
    PrefixGreedy s [] (run s (initial w)) := by
  induction s with
  | zero => exact initial_greedy w hp
  | succ s ih =>
    exact fill_greedy s [] _ (by simp) ih

theorem assigned_bound {s : Nat} {used : List Nat} {xs : List Car}
    (hg : PrefixGreedy s used xs) : ∀ c∈xs, ∀ q, c.slot=some q → q≤s := by
  induction xs generalizing used with
  | nil => simp
  | cons c cs ih =>
    obtain ⟨hc,ht⟩ := hg
    intro d hd q hq
    simp only [List.mem_cons] at hd
    rcases hd with he|hm
    · subst d
      simp [carGreedy,hq] at hc
      omega
    · exact ih ht d hm q hq

theorem chronological_of_complete {s : Nat} {used : List Nat} {xs : List Car}
    (hg : PrefixGreedy s used xs) (hc : ∀ c∈xs,c.slot≠none) :
    Chronological used xs := by
  induction xs generalizing used with
  | nil => trivial
  | cons c cs ih =>
    obtain ⟨h,ht⟩ := hg
    cases hs : c.slot with
    | none => exact False.elim (hc c (by simp) hs)
    | some q =>
      simp only [carGreedy,hs] at h
      refine ⟨q,hs,h.1,h.2.1,h.2.2.2,?_⟩
      apply ih (used:=q::used) (by simpa [addSlot,hs] using ht)
      intro d hd
      exact hc d (by simp [hd])

theorem chronological_unique (used : List Nat) (xs ys : List Car)
    (hp : xs.map Car.pref=ys.map Car.pref)
    (hx : Chronological used xs) (hy : Chronological used ys) : xs=ys := by
  induction xs generalizing ys used with
  | nil => simpa using hp
  | cons x xs ih =>
    cases ys with
    | nil => simp at hp
    | cons y ys =>
      obtain ⟨q,hq,hxp,hqu,hxgap,hxt⟩ := hx
      obtain ⟨r,hr,hyp,hru,hygap,hyt⟩ := hy
      simp only [List.map_cons,List.cons.injEq] at hp
      have he : q=r := by
        rcases Nat.lt_trichotomy q r with h|h|h
        · exact False.elim (hqu (hygap q (by omega) h))
        · exact h
        · exact False.elim (hru (hxgap r (by omega) h))
      subst r
      have hxy : x=y := by
        cases x; cases y
        simp_all
      subst y
      exact congrArg (List.cons x) (ih (q::used) ys hp.2 hxt hyt)

end LuckyParking43
