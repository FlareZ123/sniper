import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace TreeStateAgent57

abbrev F := Fin 3
abbrev C := Fin 7 -- nonempty subset of F, mask c.val+1

structure Summary where
  n : F  -- truncated number of children: 0,1,>=2
  z : F  -- truncated number of zero singletons
  m : F  -- truncated number of multi-element states
  a : F  -- number of +1 singletons minus number of -1 singletons mod 3
  deriving DecidableEq, Repr

def cap (v : Nat) : F := ⟨min v 2, by omega⟩
def zero : Summary := ⟨0,0,0,0⟩
def bump (c : C) (s : Summary) : Summary :=
  let x := c.val+1
  ⟨cap (s.n.val+1), cap (s.z.val+(if x == 1 then 1 else 0)),
   cap (s.m.val+(if x == 1 || x == 2 || x == 4 then 0 else 1)),
   s.a + (if x == 2 then 1 else if x == 4 then 2 else 0)⟩

-- A mask is a subset of {0,1,2}; multiplication by a sign is mod 3.
def elems (m : Nat) : List Nat := (List.range 3).filter m.testBit
def toMask (l : List Nat) : Nat := l.foldl (fun x y => x ||| 2^y) 0
def translate (m a : Nat) : Nat := toMask ((elems m).map fun x => (x+a)%3)
def addMask (m n : Nat) : Nat := toMask ((elems m).flatMap fun x => (elems n).map fun y => (x+y)%3)

-- Given proposed root weight w, a sign x is allowed exactly when
-- some +1-boundary child state multiplied by x differs from w.
def allowed (c : C) (w : F) : Nat :=
  toMask ([1,2].filter fun x => (elems (c.val+1)).any fun t => (t*x)%3 != w.val)

def freeMask (n : F) : Nat := if n == 0 then 1 else if n == 1 then 6 else 7

def predicted (s : Summary) (w : F) : Nat :=
  if w == 0 then if s.z == 0 then freeMask s.n else 0
  else if w == 1 then translate (freeMask (cap (s.z.val+s.m.val))) ((3-s.a.val)%3)
  else translate (freeMask (cap (s.z.val+s.m.val))) s.a.val

def states : List Summary :=
  (List.finRange 3).flatMap fun n => (List.finRange 3).flatMap fun z =>
  (List.finRange 3).flatMap fun m => (List.finRange 3).map fun a => ⟨n,z,m,a⟩

-- Literal finite closure of all abstract states, including unreachable ones.
def closure : Bool := states.all fun s => (List.finRange 7).all fun c =>
  (List.finRange 3).all fun w =>
    predicted (bump c s) w == addMask (allowed c w) (predicted s w)

theorem closure_checked : closure = true := by decide

theorem mem_states (s : Summary) : s ∈ states := by
  cases s with
  | mk n z m a =>
    unfold states
    apply List.mem_flatMap.mpr
    refine ⟨n,List.mem_finRange n,?_⟩
    apply List.mem_flatMap.mpr
    refine ⟨z,List.mem_finRange z,?_⟩
    apply List.mem_flatMap.mpr
    refine ⟨m,List.mem_finRange m,?_⟩
    exact List.mem_map.mpr ⟨a,List.mem_finRange a,rfl⟩

theorem step_correct (s : Summary) (c : C) (w : F) :
    predicted (bump c s) w = addMask (allowed c w) (predicted s w) := by
  have h := List.all_eq_true.mp closure_checked s (mem_states s)
  have h' := List.all_eq_true.mp h c (List.mem_finRange c)
  have h'' := List.all_eq_true.mp h' w (List.mem_finRange w)
  exact of_decide_eq_true h''

def summary : List C → Summary
  | [] => zero
  | c::cs => bump c (summary cs)

def reach (w : F) : List C → Nat
  | [] => 1
  | c::cs => addMask (allowed c w) (reach w cs)

-- Exact reachable partial sums for an arbitrary number of children.
theorem all_children (cs : List C) (w : F) : reach w cs = predicted (summary cs) w := by
  induction cs with
  | nil =>
    have hb : (List.finRange 3).all (fun u => predicted zero u == 1) = true := by decide
    have he := List.all_eq_true.mp hb w (List.mem_finRange w)
    exact (of_decide_eq_true he).symm
  | cons c cs ih =>
    rw [reach,summary,ih,step_correct]

def rootMaskOf (f : F → Nat) : Nat :=
  (if (f 0).testBit 2 then 1 else 0) +
  (if (f 1).testBit 0 then 2 else 0) +
  (if (f 2).testBit 1 then 4 else 0)

def rootMask (cs : List C) : Nat := rootMaskOf (fun w => reach w cs)
def predictedRoot (s : Summary) : Nat := rootMaskOf (predicted s)

theorem root_correct (cs : List C) : rootMask cs = predictedRoot (summary cs) := by
  unfold rootMask predictedRoot
  congr 1
  funext w
  exact all_children cs w

-- Singleton masks: 1 = {0}, 2 = {1}, 4 = {-1}.
def tableCheck (s : Summary) : Bool :=
  if s.n == 0 then true else
    let r := predictedRoot s
    r != 0 &&
    ((r == 1) == (s.z == 0 && s.m == 0 && s.a == 2)) &&
    ((r == 2) == (s.z == 1 && s.m == 0 && s.a == 1)) &&
    ((r == 4) == (s.z == 1 && s.m == 0 && s.a == 0))

theorem table_checked : states.all tableCheck = true := by decide

theorem arbitrary_table (cs : List C) : tableCheck (summary cs) = true :=
  List.all_eq_true.mp table_checked _ (mem_states _)

theorem leaf_state : rootMask [] = 2 := by decide

-- Semantic interpretation of the masks and arbitrary lists of child choices.
abbrev In (m : Nat) (x : F) : Prop := m.testBit x.val = true

theorem addMask_exact : ∀ m n : Fin 8, ∀ s : F,
    In (addMask m.val n.val) s ↔ ∃ x y : F, In m.val x ∧ In n.val y ∧ x+y=s := by decide

theorem allowed_exact : ∀ c : C, ∀ w x : F,
    In (allowed c w) x ↔ x ≠ 0 ∧ ∃ t : F, In (c.val+1) t ∧ t*x ≠ w := by decide

theorem addMask_bound : ∀ m n : Fin 8, addMask m.val n.val < 8 := by decide
theorem allowed_bound : ∀ c : C, ∀ w : F, allowed c w < 8 := by decide
theorem nil_mask : ∀ s : F, In 1 s ↔ s=0 := by decide

theorem reach_bound (w : F) (cs : List C) : reach w cs < 8 := by
  induction cs with
  | nil => simp [reach]
  | cons c cs ih => exact addMask_bound ⟨allowed c w,allowed_bound c w⟩ ⟨reach w cs,ih⟩

-- A normalized child state t is scaled by the actual nonzero edge sign x.
inductive Choices (w : F) : List C → F → Prop where
  | nil : Choices w [] 0
  | cons {c cs x s t} : x ≠ 0 → In (c.val+1) t → t*x ≠ w →
      Choices w cs s → Choices w (c::cs) (x+s)

theorem reach_exact (w : F) (cs : List C) (s : F) :
    In (reach w cs) s ↔ Choices w cs s := by
  induction cs generalizing s with
  | nil =>
    change In 1 s ↔ Choices w [] s
    rw [nil_mask]
    constructor
    · intro e; subst s; exact Choices.nil
    · intro h; cases h; rfl
  | cons c cs ih =>
    let m : Fin 8 := ⟨allowed c w,allowed_bound c w⟩
    let n : Fin 8 := ⟨reach w cs,reach_bound w cs⟩
    change In (addMask m.val n.val) s ↔ Choices w (c::cs) s
    rw [addMask_exact]
    constructor
    · rintro ⟨x,y,hx,hy,rfl⟩
      obtain ⟨hx0,t,ht,hne⟩ := (allowed_exact c w x).mp hx
      exact Choices.cons hx0 ht hne ((ih y).mp hy)
    · intro h
      cases h with
      | cons hx0 ht hne hy =>
        exact ⟨_,_,(allowed_exact c w _).mpr ⟨hx0,_,ht,hne⟩,(ih _).mpr hy,rfl⟩

-- The root state tests the root weight minus the fixed boundary label 1.
theorem rootMaskOf_exact (f : F → Nat) (w : F) :
    In (rootMaskOf f) w ↔ In (f w) (w-1) := by
  have hw : w = 0 ∨ w = 1 ∨ w = 2 := by
    have hb := w.isLt
    rcases w with ⟨v,hv⟩
    rcases (show v=0 ∨ v=1 ∨ v=2 by omega) with h|h|h <;> subst v <;> simp
  rcases hw with rfl|rfl|rfl <;>
    unfold In rootMaskOf <;>
    cases h0 : (f 0).testBit 2 <;> cases h1 : (f 1).testBit 0 <;> cases h2 : (f 2).testBit 1 <;>
    simp [h0,h1,h2] <;> decide

theorem root_exact (cs : List C) (w : F) :
    In (rootMask cs) w ↔ Choices w cs (w-1) := by
  exact (rootMaskOf_exact (fun w => reach w cs) w).trans (reach_exact w cs (w-1))

theorem bump_pos (c : C) (s : Summary) : (bump c s).n ≠ 0 := by
  intro h
  have hv := congrArg Fin.val h
  change min (s.n.val+1) 2 = 0 at hv
  omega

theorem root_bound (cs : List C) : rootMask cs < 8 := by
  unfold rootMask rootMaskOf
  split <;> split <;> split <;> decide

theorem root_pos (cs : List C) : rootMask cs > 0 := by
  cases cs with
  | nil => rw [leaf_state]; decide
  | cons c cs =>
    rw [root_correct]
    have hp : (summary (c::cs)).n ≠ 0 := bump_pos c (summary cs)
    have ht := arbitrary_table (c::cs)
    simp [tableCheck,hp] at ht
    omega

def code (cs : List C) : C := ⟨rootMask cs-1, by have h := root_bound cs; omega⟩
theorem code_val (cs : List C) : (code cs).val+1 = rootMask cs := by
  have h := root_pos cs
  change rootMask cs-1+1 = rootMask cs
  omega

-- A finite rooted half-tree has a single boundary edge, not part of its shape.
mutual
  inductive Half where
    | node (children : Children)
  inductive Children where
    | nil
    | cons (child : Half) (rest : Children)
end

-- Actual unsigned sums: q is the nonzero boundary label, w the root weight,
-- and s the sum of edges from the root to its children.  Every child subtree
-- has its own actual edge label and actual root weight, distinct from w.
mutual
  inductive Labelled : Half → F → F → Prop where
    | node {cs q w s} : q ≠ 0 → LabelledChildren cs w s → w = q+s → Labelled (.node cs) q w
  inductive LabelledChildren : Children → F → F → Prop where
    | nil {w} : LabelledChildren .nil w 0
    | cons {t cs w x y s} : x ≠ 0 → Labelled t x y → y ≠ w →
        LabelledChildren cs w s → LabelledChildren (.cons t cs) w (x+s)
end

theorem mul_ne_zero : ∀ a b : F, a ≠ 0 → b ≠ 0 → a*b ≠ 0 := by decide
theorem mul_cancel_ne : ∀ a b q : F, q ≠ 0 → a ≠ b → a*q ≠ b*q := by decide
theorem mul_distrib : ∀ a b q : F, (a+b)*q = a*q+b*q := by decide
theorem mul_square : ∀ q : F, q ≠ 0 → q*q=1 := by decide
theorem mul_invol : ∀ a q : F, q ≠ 0 → (a*q)*q=a := by decide
theorem one_mul : ∀ q : F, 1*q=q := by decide
theorem zero_mul : ∀ q : F, 0*q=0 := by decide
theorem add_sub_one : ∀ w s : F, w=1+s ↔ s=w-1 := by decide

-- Scaling actual labels by a nonzero group automorphism preserves validity.
mutual
  theorem label_scale {t : Half} {x y : F} (h : Labelled t x y) (q : F) (hq : q ≠ 0) :
      Labelled t (x*q) (y*q) := by
    cases h with
    | node hx hc he =>
      apply Labelled.node (mul_ne_zero _ _ hx hq) (children_scale hc q hq)
      rw [he,mul_distrib]
  theorem children_scale {cs : Children} {w s : F} (h : LabelledChildren cs w s) (q : F) (hq : q ≠ 0) :
      LabelledChildren cs (w*q) (s*q) := by
    cases h with
    | nil => rw [zero_mul]; exact LabelledChildren.nil
    | cons hx ht hn hr =>
      rw [mul_distrib]
      exact LabelledChildren.cons (mul_ne_zero _ _ hx hq) (label_scale ht q hq)
        (mul_cancel_ne _ _ _ hq hn) (children_scale hr q hq)
end

mutual
  def halfCode : Half → C
    | .node cs => code (childCodes cs)
  def childCodes : Children → List C
    | .nil => []
    | .cons t cs => halfCode t :: childCodes cs
end

mutual
  theorem half_exact (t : Half) (w : F) : In ((halfCode t).val+1) w ↔ Labelled t 1 w := by
    cases t with
    | node cs =>
      change In ((code (childCodes cs)).val+1) w ↔ Labelled (.node cs) 1 w
      rw [code_val,root_exact,children_exact]
      constructor
      · intro h
        exact Labelled.node (by decide) h ((add_sub_one w (w-1)).mpr rfl)
      · intro h
        cases h with
        | node hq hc he =>
          have e := (add_sub_one _ _).mp he
          rw [← e]
          exact hc
  theorem children_exact (cs : Children) (w s : F) :
      Choices w (childCodes cs) s ↔ LabelledChildren cs w s := by
    cases cs with
    | nil =>
      constructor
      · intro h; cases h; exact LabelledChildren.nil
      · intro h; cases h; exact Choices.nil
    | cons t cs =>
      change Choices w (halfCode t :: childCodes cs) s ↔ LabelledChildren (.cons t cs) w s
      constructor
      · intro h
        cases h with
        | cons hx hn hne hr =>
          have ht := (half_exact t _).mp hn
          have hs := label_scale ht _ hx
          rw [one_mul] at hs
          exact LabelledChildren.cons hx hs hne ((children_exact cs _ _).mp hr)
      · intro h
        cases h with
        | cons hx ht hne hr =>
          have hs := label_scale ht _ hx
          rw [mul_square _ hx] at hs
          have hh := (half_exact t _).mpr hs
          apply Choices.cons hx hh
          · simpa [mul_invol _ _ hx] using hne
          · exact (children_exact cs _ _).mpr hr
end

-- Joining any two rooted halves along the boundary edge of label +1.
def Joinable (t u : Half) : Prop := ∃ x y : F, Labelled t 1 x ∧ Labelled u 1 y ∧ x ≠ y

theorem masks_cut : ∀ c d : C,
    (¬ ∃ x y : F, In (c.val+1) x ∧ In (d.val+1) y ∧ x ≠ y) ↔
    c=d ∧ (c.val+1=1 ∨ c.val+1=2 ∨ c.val+1=4) := by decide

theorem join_obstruction (t u : Half) : ¬ Joinable t u ↔
    halfCode t=halfCode u ∧
    ((halfCode t).val+1=1 ∨ (halfCode t).val+1=2 ∨ (halfCode t).val+1=4) := by
  have he : Joinable t u ↔ ∃ x y : F, In ((halfCode t).val+1) x ∧ In ((halfCode u).val+1) y ∧ x ≠ y := by
    simp only [Joinable,half_exact]
  rw [he,masks_cut]

-- Obstruction certificate: these states are not actual edge labels.
-- At a leaf the boundary state is 1.  At an internal node exactly one
-- incident state is zero and their total is -1 in F_3.
def singleton (q : F) : C := ⟨2^q.val-1, (show ∀ x : F, 2^x.val-1 < 7 by decide) q⟩

def countZeros (qs : List F) : Nat := qs.count 0

def stateSum (qs : List F) : F := qs.foldr (·+·) 0

def localCert (q : F) (qs : List F) : Prop :=
  if qs.isEmpty then q = 1 else countZeros (q::qs) = 1 ∧ stateSum (q::qs) = 2

-- Prove that the compressed summary retains the exact information needed
-- for this certificate on an arbitrary number of singleton child states.
theorem singleton_mask : ∀ q : F, (singleton q).val+1 = 2^q.val := by decide

theorem singleton_inj : ∀ a b : F, singleton a = singleton b ↔ a=b := by decide

theorem singleton_code : ∀ c : C,
    (c.val+1=1 ∨ c.val+1=2 ∨ c.val+1=4) ↔ ∃ q : F, c=singleton q := by decide

def bumpSingleton (q : F) (s : Summary) : Prop :=
    (bump (singleton q) s).z = cap (s.z.val + if q=0 then 1 else 0) ∧
    (bump (singleton q) s).m = s.m ∧
    (bump (singleton q) s).a = s.a+q
instance (q : F) (s : Summary) : Decidable (bumpSingleton q s) := by unfold bumpSingleton; infer_instance
theorem bump_singleton (q : F) (s : Summary) : bumpSingleton q s := by
  have h : ∀ q : F, states.all (fun s => decide (bumpSingleton q s)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp (h q) s (mem_states s))

theorem cap_add (a b : Nat) : cap ((cap a).val+b) = cap (a+b) := by
  apply Fin.ext
  change min (min a 2+b) 2 = min (a+b) 2
  omega

theorem countZeros_cons (q : F) (qs : List F) :
    countZeros (q::qs) = countZeros qs + if q=0 then 1 else 0 := by
  unfold countZeros
  by_cases h : q=0 <;> simp [h,Nat.add_comm]

theorem singleton_summary (qs : List F) :
    (summary (qs.map singleton)).z = cap (countZeros qs) ∧
    (summary (qs.map singleton)).m = 0 ∧
    (summary (qs.map singleton)).a = stateSum qs := by
  induction qs with
  | nil => decide
  | cons q qs ih =>
    obtain ⟨hz,hm,ha⟩ := ih
    change (bump (singleton q) (summary (qs.map singleton))).z = cap (countZeros (q::qs)) ∧
      (bump (singleton q) (summary (qs.map singleton))).m = 0 ∧
      (bump (singleton q) (summary (qs.map singleton))).a = stateSum (q::qs)
    obtain ⟨h1,h2,h3⟩ := bump_singleton q (summary (qs.map singleton))
    rw [h1,h2,h3,hz,hm,ha,cap_add,countZeros_cons]
    have he : ∀ a b : F, a+b=b+a := by decide
    simp [stateSum,he]

theorem m_zero_child (c : C) (s : Summary) :
    (bump c s).m = 0 ↔ s.m = 0 ∧ ∃ q : F, c=singleton q := by
  have h : ∀ c : C, states.all (fun s => decide ((bump c s).m=0 ↔ s.m=0 ∧ ∃ q : F, c=singleton q)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp (h c) s (mem_states s))

theorem all_singletons (cs : List C) : (summary cs).m = 0 ↔ ∃ qs : List F, cs=qs.map singleton := by
  induction cs with
  | nil => exact ⟨fun _ => ⟨[],rfl⟩,fun _ => rfl⟩
  | cons c cs ih =>
    rw [summary,m_zero_child,ih]
    constructor
    · rintro ⟨⟨qs,rfl⟩,q,rfl⟩
      exact ⟨q::qs,rfl⟩
    · rintro ⟨qs,h⟩
      cases qs with
      | nil => simp at h
      | cons q qs =>
        simp only [List.map_cons,List.cons.injEq] at h
        exact ⟨⟨qs,h.2⟩,q,h.1⟩

-- Convert the finite table to a literal local certificate. The capped
-- zero-count distinguishes zero, one, and at least two without loss.
def tableLocal (s : Summary) (q : F) : Prop :=
  s.m=0 ∧ (cap (s.z.val+(if q=0 then 1 else 0)))=1 ∧ q+s.a=2

instance (s : Summary) (q : F) : Decidable (tableLocal s q) := by unfold tableLocal; infer_instance

theorem tableLocal_checked : ∀ q : F, states.all (fun s =>
    if s.n=0 then true else decide (predictedRoot s=2^q.val ↔ tableLocal s q)) = true := by decide

theorem tableLocal_exact (s : Summary) (q : F) (hn : s.n≠0) :
    predictedRoot s=2^q.val ↔ tableLocal s q := by
  have h := List.all_eq_true.mp (tableLocal_checked q) s (mem_states s)
  exact of_decide_eq_true (by simpa [hn] using h)

theorem cap_one (a : Nat) : cap a=1 ↔ a=1 := by
  constructor
  · intro h
    have hv := congrArg Fin.val h
    change min a 2=1 at hv
    omega
  · intro h; subst a; decide

theorem singleton_local (q : F) (cs : List C) :
    rootMask cs = 2^q.val ↔ ∃ qs : List F, cs=qs.map singleton ∧ localCert q qs := by
  cases cs with
  | nil =>
    rw [leaf_state]
    have he : ∀ q : F, 2=2^q.val ↔ q=1 := by decide
    rw [he]
    constructor
    · intro h; exact ⟨[],rfl,h⟩
    · rintro ⟨qs,h,hc⟩
      cases qs <;> simp_all [localCert]
  | cons c cs =>
    have hn : (summary (c::cs)).n ≠ 0 := bump_pos c (summary cs)
    rw [root_correct,tableLocal_exact _ _ hn]
    constructor
    · intro h
      obtain ⟨qs,hqs⟩ := (all_singletons (c::cs)).mp h.1
      refine ⟨qs,hqs,?_⟩
      rw [hqs] at h
      obtain ⟨hz,hm,ha⟩ := singleton_summary qs
      unfold tableLocal at h
      rw [hz,hm,ha,cap_add,cap_one] at h
      cases qs with
      | nil => simp at hqs
      | cons a as =>
        change countZeros (q::a::as)=1 ∧ q+stateSum (a::as)=2
        rw [countZeros_cons]
        exact ⟨h.2.1,h.2.2⟩
    · rintro ⟨qs,hqs,hc⟩
      rw [hqs]
      obtain ⟨hz,hm,ha⟩ := singleton_summary qs
      unfold tableLocal
      rw [hz,hm,ha,cap_add,cap_one]
      cases qs with
      | nil => simp at hqs
      | cons a as =>
        change countZeros (q::a::as)=1 ∧ q+stateSum (a::as)=2 at hc
        rw [countZeros_cons] at hc
        exact ⟨rfl,hc.1,hc.2⟩

mutual
  inductive Certified : Half → F → Prop where
    | node {cs q qs} : CertifiedChildren cs qs → localCert q qs → Certified (.node cs) q
  inductive CertifiedChildren : Children → List F → Prop where
    | nil : CertifiedChildren .nil []
    | cons {t cs q qs} : Certified t q → CertifiedChildren cs qs → CertifiedChildren (.cons t cs) (q::qs)
end

mutual
  theorem certified_exact (t : Half) (q : F) : halfCode t=singleton q ↔ Certified t q := by
    cases t with
    | node cs =>
      have he : halfCode (.node cs)=singleton q ↔ rootMask (childCodes cs)=2^q.val := by
        constructor
        · intro h
          have hv := congrArg (fun c : C => c.val+1) h
          simpa only [halfCode,code_val,singleton_mask] using hv
        · intro h
          apply Fin.ext
          have h1 := code_val (childCodes cs)
          have h2 := singleton_mask q
          change (code (childCodes cs)).val=(singleton q).val
          omega
      rw [he,singleton_local]
      constructor
      · rintro ⟨qs,h,hc⟩
        exact Certified.node ((certified_children cs qs).mp h) hc
      · intro h
        cases h with
        | node hcs hc => exact ⟨_,(certified_children cs _).mpr hcs,hc⟩
  theorem certified_children (cs : Children) (qs : List F) :
      childCodes cs = qs.map singleton ↔ CertifiedChildren cs qs := by
    cases cs with
    | nil =>
      cases qs with
      | nil => exact ⟨fun _ => CertifiedChildren.nil,fun _ => rfl⟩
      | cons q qs =>
        constructor
        · intro h; simp [childCodes] at h
        · intro h; cases h
    | cons t cs =>
      cases qs with
      | nil =>
        constructor
        · intro h; simp [childCodes] at h
        · intro h; cases h
      | cons q qs =>
        change halfCode t :: childCodes cs = singleton q :: qs.map singleton ↔ _
        rw [List.cons.injEq,certified_exact,certified_children]
        constructor
        · rintro ⟨ht,hcs⟩; exact CertifiedChildren.cons ht hcs
        · intro h; cases h with | cons ht hcs => exact ⟨ht,hcs⟩
end

-- Full obstruction certificate for a tree presented as two halves joined
-- across any chosen edge.  All state-zero edges form a matching covering
-- exactly the nonleaves; the local sum equation is the residual condition.
theorem certified_join (t u : Half) : ¬ Joinable t u ↔ ∃ q : F, Certified t q ∧ Certified u q := by
  rw [join_obstruction]
  constructor
  · rintro ⟨he,h⟩
    obtain ⟨q,hq⟩ := (singleton_code (halfCode t)).mp h
    exact ⟨q,(certified_exact t q).mp hq,(certified_exact u q).mp (he.symm.trans hq)⟩
  · rintro ⟨q,ht,hu⟩
    have h1 := (certified_exact t q).mpr ht
    have h2 := (certified_exact u q).mpr hu
    exact ⟨h1.trans h2.symm,(singleton_code (halfCode t)).mpr ⟨q,h1⟩⟩

#print axioms singleton_local
#print axioms certified_exact
#print axioms certified_join

#print axioms closure_checked
#print axioms all_children
#print axioms root_correct
#print axioms table_checked
#print axioms arbitrary_table
#print axioms leaf_state
#print axioms reach_exact
#print axioms root_exact
#print axioms label_scale
#print axioms half_exact
#print axioms join_obstruction
end TreeStateAgent57
