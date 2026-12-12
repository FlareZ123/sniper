import Std

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0

namespace TriangleBuffer39

structure Slot (α : Type) where
  src : Nat
  dst : Nat
  lab : α

variable {α β : Type} [DecidableEq α]

abbrev Allocation (α : Type) := List (Slot α)

def mass (side : Bool) : Allocation α → α → Nat
  | [], _ => 0
  | s :: ss, i => (if s.lab = i then if side then s.dst else s.src else 0) + mass side ss i

def stock : Allocation α → (Nat × Nat) → Nat
  | [], _ => 0
  | s :: ss, w => (if (s.src, s.dst) = w then 1 else 0) + stock ss w

@[simp] theorem mass_append (side : Bool) (xs ys : Allocation α) (i : α) :
    mass side (xs ++ ys) i = mass side xs i + mass side ys i := by
  induction xs with
  | nil => simp [mass]
  | cons s ss ih => simp [mass, ih, Nat.add_assoc]

@[simp] theorem stock_append (xs ys : Allocation α) (w : Nat × Nat) :
    stock (xs ++ ys) w = stock xs w + stock ys w := by
  induction xs with
  | nil => simp [stock]
  | cons s ss ih => simp [stock, ih, Nat.add_assoc]

-- A move is between legal assignments of exactly the same weight-pair multiset;
-- it preserves the entire content on at least one shore.
def Link (xs ys : Allocation α) : Prop :=
  stock xs = stock ys ∧
  (mass false xs = mass false ys ∨ mass true xs = mass true ys)

inductive Reach : Allocation α → Allocation α → Prop
  | refl (xs) : Reach xs xs
  | step {xs ys} : Link xs ys → Reach xs ys
  | trans {xs ys zs} : Reach xs ys → Reach ys zs → Reach xs zs

theorem Reach.stock_eq {xs ys : Allocation α} (h : Reach xs ys) : stock xs = stock ys := by
  induction h with
  | refl => rfl
  | step h => exact h.1
  | trans _ _ h1 h2 => exact h1.trans h2

theorem Reach.appendRight {xs ys : Allocation α} (h : Reach xs ys) (zs : Allocation α) :
    Reach (xs ++ zs) (ys ++ zs) := by
  induction h with
  | refl => exact Reach.refl _
  | step h =>
    apply Reach.step
    refine ⟨?_, ?_⟩
    · funext w
      simp only [stock_append, h.1]
    · rcases h.2 with he | he
      · left; funext i; simp only [mass_append, he]
      · right; funext i; simp only [mass_append, he]
  | trans _ _ h1 h2 => exact Reach.trans h1 h2

theorem Reach.appendLeft {xs ys : Allocation α} (h : Reach xs ys) (zs : Allocation α) :
    Reach (zs ++ xs) (zs ++ ys) := by
  induction h with
  | refl => exact Reach.refl _
  | step h =>
    apply Reach.step
    refine ⟨?_, ?_⟩
    · funext w
      simp only [stock_append, h.1]
    · rcases h.2 with he | he
      · left; funext i; simp only [mass_append, he]
      · right; funext i; simp only [mass_append, he]
  | trans _ _ h1 h2 => exact Reach.trans h1 h2

theorem reorder (xs ys : Allocation α) : Reach (xs ++ ys) (ys ++ xs) := by
  apply Reach.step
  constructor
  · funext w; simp only [stock_append, Nat.add_comm]
  · left; funext i; simp only [mass_append, Nat.add_comm]

-- Equalities along literal edges imply that every same-stock path preserves
-- the values of both functions on its left and right endpoint contents.
theorem Reach.values {xs ys base : Allocation α} (h : Reach xs ys)
    (hs : stock xs = stock base) (F G : (α → Nat) → β)
    (hedge : ∀ zs, stock zs = stock base → F (mass false zs) = G (mass true zs)) :
    F (mass false xs) = F (mass false ys) ∧ G (mass true xs) = G (mass true ys) := by
  induction h with
  | refl => exact ⟨rfl, rfl⟩
  | @step xs ys hl =>
    have ex := hedge xs hs
    have ey := hedge ys (hl.1.symm.trans hs)
    rcases hl.2 with hL | hR
    · have hF := congrArg F hL
      exact ⟨hF, ex.symm.trans (hF.trans ey)⟩
    · have hG := congrArg G hR
      exact ⟨ex.trans (hG.trans ey.symm), hG⟩
  | @trans xs ys zs hxy hyz ihxy ihyz =>
    have a := ihxy hs
    have b := ihyz (hxy.stock_eq.symm.trans hs)
    exact ⟨a.1.trans b.1, a.2.trans b.2⟩

structure Triple (α : Type) where
  a : α
  b : α
  c : α

def Triple.rot (t : Triple α) : Triple α := ⟨t.c, t.a, t.b⟩

def unit (u : α) : Slot α := ⟨1,1,u⟩
def aSlot (a : α) : Slot α := ⟨2,3,a⟩
def bSlot (b : α) : Slot α := ⟨3,4,b⟩
def cSlot (c : α) : Slot α := ⟨4,2,c⟩

def buffer (u : α) : Allocation α := [unit u, unit u, unit u]
def tri (t : Triple α) : Allocation α := [aSlot t.a,bSlot t.b,cSlot t.c]
def tris : List (Triple α) → Allocation α
  | [] => []
  | t :: ts => tri t ++ tris ts

-- The six slots are in the fixed order U,U,U,A,B,C.
def cfg (u v w a b c : α) : Allocation α :=
  [unit u,unit v,unit w,aSlot a,bSlot b,cSlot c]

-- Each of the following five moves is symbolic, with arbitrary (even
-- coincident) labels. No finite alphabet enumeration or native reflection.
theorem step1 (u a b c : α) : Link (cfg u u u a b c) (cfg b b b a u c) := by
  constructor
  · rfl
  · left; funext i
    by_cases hu : u = i <;> by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, hu, ha, hb, hc]

theorem step2 (u a b c : α) : Link (cfg b b b a u c) (cfg a a a b u c) := by
  constructor
  · rfl
  · right; funext i
    by_cases hu : u = i <;> by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, hu, ha, hb, hc]

theorem step3 (u a b c : α) : Link (cfg a a a b u c) (cfg u b b u a c) := by
  constructor
  · rfl
  · left; funext i
    by_cases hu : u = i <;> by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, hu, ha, hb, hc]

theorem step4 (u a b c : α) : Link (cfg u b b u a c) (cfg u c c u a b) := by
  constructor
  · rfl
  · right; funext i
    by_cases hu : u = i <;> by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, hu, ha, hb, hc]

theorem step5 (u a b c : α) : Link (cfg u c c u a b) (cfg u u u c a b) := by
  constructor
  · rfl
  · left; funext i
    by_cases hu : u = i <;> by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, hu, ha, hb, hc]

theorem rotate_one (u : α) (t : Triple α) :
    Reach (buffer u ++ tri t) (buffer u ++ tri t.rot) := by
  exact Reach.trans (Reach.step (step1 u t.a t.b t.c))
    (Reach.trans (Reach.step (step2 u t.a t.b t.c))
      (Reach.trans (Reach.step (step3 u t.a t.b t.c))
        (Reach.trans (Reach.step (step4 u t.a t.b t.c)) (Reach.step (step5 u t.a t.b t.c)))))

-- The same three units are reusable: the buffer is restored exactly at the
-- endpoint, so no division of unit stock between triples is needed.
theorem rotate_all (u : α) (ts : List (Triple α)) :
    Reach (buffer u ++ tris ts) (buffer u ++ tris (ts.map Triple.rot)) := by
  induction ts with
  | nil => exact Reach.refl _
  | cons t ts ih =>
    have h1 := (rotate_one u t).appendRight (tris ts)
    have h2 := (reorder (tri t.rot) (tris ts)).appendLeft (buffer u)
    have h3 := ih.appendRight (tri t.rot)
    have h4 := (reorder (tris (ts.map Triple.rot)) (tri t.rot)).appendLeft (buffer u)
    simp only [List.append_assoc] at h1 h2 h3 h4
    simp only [tris, List.map_cons]
    exact Reach.trans h1 (Reach.trans h2 (Reach.trans h3 h4))

theorem rot_twice_mass (t : Triple α) : mass true (tri t.rot.rot) = mass false (tri t) := by
  funext i
  by_cases ha : t.a = i <;> by_cases hb : t.b = i <;> by_cases hc : t.c = i <;>
    simp [tri, Triple.rot, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem rot_all_twice_mass (ts : List (Triple α)) :
    mass true (tris ((ts.map Triple.rot).map Triple.rot)) = mass false (tris ts) := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    funext i
    simp only [List.map_cons, tris, mass_append, rot_twice_mass, ih]

theorem buffer_mass (u : α) : mass true (buffer u) = mass false (buffer u) := by
  rfl

-- Exact semantic result: for any codomain and legal-edge equality hypothesis,
-- the content at a buffered allocation agrees on the two shores. The remaining
-- context has equal content on both shores (e.g. any extra common units).
theorem buffered_alignment (u : α) (ts : List (Triple α)) (ctx : Allocation α)
    (hctx : mass true ctx = mass false ctx) (F G : (α → Nat) → β)
    (hedge : ∀ zs, stock zs = stock (buffer u ++ tris ts ++ ctx) →
      F (mass false zs) = G (mass true zs)) :
    F (mass false (buffer u ++ tris ts ++ ctx)) =
      G (mass false (buffer u ++ tris ts ++ ctx)) := by
  let base := buffer u ++ tris ts ++ ctx
  let endp := buffer u ++ tris ((ts.map Triple.rot).map Triple.rot) ++ ctx
  have h := Reach.trans ((rotate_all u ts).appendRight ctx)
    ((rotate_all u (ts.map Triple.rot)).appendRight ctx)
  have hv := (h.values (base := base) rfl F G hedge).2
  have hm : mass true endp = mass false base := by
    funext i
    simp only [endp, base, mass_append, buffer_mass, rot_all_twice_mass, hctx]
  exact (hedge base rfl).trans (hv.trans (congrArg G hm))

-- Arithmetic alternatives in the no-three-unit-buffer argument.
theorem no_zero_two (k m t n0 n1 : Nat)
    (hk : k ≥ 7) (hs : k = n0+n1) (hm : m=n1) (vis : m+1≥k)
    (small : 2*t≤k) (singleColor : n1≤t) : False := by omega

theorem no_one_two (k m t n0 n1 : Nat)
    (hk : k≥7) (hs : k=n0+n1+1) (hm : m=n1+2) (vis : m+1≥k)
    (small : 2*t≤k) (onlyB : n1≤t) : False := by omega

theorem no_locked (k m t n1 n2 bBins : Nat)
    (ht : t≥1) (hb : bBins≥1) (hu : n1≤bBins)
    (hs : k=2*t+bBins+n2) (hm : m=n1+2*n2)
    (vis : m+2*t+2≥2*k) : False := by omega

-- A split buffer of two units at one heavy label and one at the next
-- also rotates a single triangle, with no distinctness assumption.
theorem splitAB_0 (a b c : α) : Link (cfg a a b a b c) (cfg a a c a c b) := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitAB_1 (a b c : α) : Link (cfg a a c a c b) (cfg b b c a c a) := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitAB_2 (a b c : α) : Link (cfg b b c a c a) (cfg a a a b a c) := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitAB_3 (a b c : α) : Link (cfg a a a b a c) (cfg b c c a a b) := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitAB_4 (a b c : α) : Link (cfg b c c a a b) (cfg a a b c a b) := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitAB (a b c : α) : Reach (cfg a a b a b c) (cfg a a b c a b) := by
  exact Reach.trans (Reach.step (splitAB_0 a b c)) (Reach.trans (Reach.step (splitAB_1 a b c)) (Reach.trans (Reach.step (splitAB_2 a b c)) (Reach.trans (Reach.step (splitAB_3 a b c)) (Reach.step (splitAB_4 a b c)))))

theorem splitBC_0 (a b c : α) : Link (cfg b b c a b c) (cfg a a a c b b) := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitBC_1 (a b c : α) : Link (cfg a a a c b b) (cfg b b b c a b) := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitBC_2 (a b c : α) : Link (cfg b b b c a b) (cfg c c c b a b) := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitBC_3 (a b c : α) : Link (cfg c c c b a b) (cfg b b c c a b) := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitBC (a b c : α) : Reach (cfg b b c a b c) (cfg b b c c a b) := by
  exact Reach.trans (Reach.step (splitBC_0 a b c)) (Reach.trans (Reach.step (splitBC_1 a b c)) (Reach.trans (Reach.step (splitBC_2 a b c)) (Reach.step (splitBC_3 a b c))))

theorem splitCA_0 (a b c : α) : Link (cfg a c c a b c) (cfg b b b c a c) := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitCA_1 (a b c : α) : Link (cfg b b b c a c) (cfg a a c b c a) := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitCA_2 (a b c : α) : Link (cfg a a c b c a) (cfg b b c a c a) := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitCA_3 (a b c : α) : Link (cfg b b c a c a) (cfg a c c c a b) := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> by_cases hc : c = i <;>
      simp [cfg, unit, aSlot, bSlot, cSlot, mass, ha, hb, hc]

theorem splitCA (a b c : α) : Reach (cfg a c c a b c) (cfg a c c c a b) := by
  exact Reach.trans (Reach.step (splitCA_0 a b c)) (Reach.trans (Reach.step (splitCA_1 a b c)) (Reach.trans (Reach.step (splitCA_2 a b c)) (Reach.step (splitCA_3 a b c))))

-- Local moves for the combinatorial connectivity proof. All are literal,
-- valid with arbitrary coincident labels and arbitrary unchanged context.
theorem swapA2U (a b : α) : Link [aSlot a,unit b,unit b] [aSlot b,unit a,unit a] := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [unit,aSlot,mass,ha,hb]

theorem swapC2U (a b : α) : Link [cSlot a,unit b,unit b] [cSlot b,unit a,unit a] := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [unit,cSlot,mass,ha,hb]

theorem swapB3U (a b : α) : Link [bSlot a,unit b,unit b,unit b] [bSlot b,unit a,unit a,unit a] := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [unit,bSlot,mass,ha,hb]

theorem swapAU_B (a b : α) : Link [aSlot a,unit a,bSlot b] [aSlot b,unit b,bSlot a] := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [unit,aSlot,bSlot,mass,ha,hb]

theorem swapBU_C (a b : α) : Link [bSlot a,unit a,cSlot b] [bSlot b,unit b,cSlot a] := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [unit,bSlot,cSlot,mass,ha,hb]

theorem swapCU_A (a b : α) : Link [cSlot a,unit a,aSlot b] [cSlot b,unit b,aSlot a] := by
  constructor
  · rfl
  · right; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [unit,cSlot,aSlot,mass,ha,hb]

theorem swapAA_C (a b : α) : Link [aSlot a,aSlot a,cSlot b] [aSlot b,aSlot b,cSlot a] := by
  constructor
  · rfl
  · left; funext i
    by_cases ha : a = i <;> by_cases hb : b = i <;> simp [aSlot,cSlot,mass,ha,hb]

-- If all heavy slots are in distinct labels, at most one unit is on
-- a heavy label, and the total units on pure labels is at most 3P+1,
-- visibility contradicts t >= 2.
theorem no_pure_buffer (k m t P : Nat) (ht : t ≥ 2)
    (hk : k = 3*t+P) (upper : m≤3*P+2) (vis : m+5*t+3≥3*k) : False := by omega

theorem reservoir_units (k m t P : Nat) (ht : t≥2) (hk : k≥8)
    (hp : P = k-3*t) (v1 : m+1≥k) (v2 : m+2*t+2≥2*k) : m≥2*P+6 := by omega

theorem t_one_buffer (k m : Nat) (hk : k≥9) (vis : m+8≥3*k) : m>2*k := by omega

#print axioms splitAB
#print axioms splitBC
#print axioms splitCA
#print axioms swapA2U
#print axioms swapC2U
#print axioms swapB3U
#print axioms swapAU_B
#print axioms swapBU_C
#print axioms swapCU_A
#print axioms swapAA_C
#print axioms no_pure_buffer
#print axioms reservoir_units
#print axioms t_one_buffer

#print axioms Reach.values
#print axioms rotate_one
#print axioms rotate_all
#print axioms buffered_alignment
#print axioms no_zero_two
#print axioms no_one_two
#print axioms no_locked

end TriangleBuffer39
