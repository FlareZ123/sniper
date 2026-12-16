import Std
namespace PathMatching85

/-- A vertex is unmatched, or the left/right endpoint of a selected path edge. -/
inductive VState where
  | free | left | right
  deriving DecidableEq, Repr
open VState

/-- A matching of a literal path: singleton free vertices and adjacent
    left-right pairs form the vertex word. -/
inductive Matching : List VState → Prop where
  | nil : Matching []
  | freeCons {w} : Matching w → Matching (free :: w)
  | edgeCons {w} : Matching w → Matching (left :: right :: w)

/-- Every path edge has a covered endpoint (maximality). -/
def Dominates : List VState → Prop
  | [] => True
  | [_] => True
  | a :: b :: w => (a ≠ free ∨ b ≠ free) ∧ Dominates (b :: w)

/-- Unique left-to-right grammar for inclusion-maximal matchings.
    Edge counts correspond to the edge and gapEdge constructors. -/
inductive MaxWord : List VState → Prop where
  | nil : MaxWord []
  | singleton : MaxWord [free]
  | edge {w} : MaxWord w → MaxWord (left :: right :: w)
  | gapEdge {w} : MaxWord w → MaxWord (free :: left :: right :: w)

theorem dom_prepend_edge (w : List VState) :
    Dominates (left :: right :: w) ↔ Dominates w := by
  cases w <;> simp [Dominates]

theorem dom_prepend_gapEdge (w : List VState) :
    Dominates (free :: left :: right :: w) ↔ Dominates w := by
  cases w <;> simp [Dominates]

theorem MaxWord.valid {w : List VState} (h : MaxWord w) : Matching w ∧ Dominates w := by
  induction h with
  | nil => exact ⟨.nil, trivial⟩
  | singleton => exact ⟨.freeCons .nil, trivial⟩
  | edge _ ih => exact ⟨.edgeCons ih.1, (dom_prepend_edge _).mpr ih.2⟩
  | gapEdge _ ih => exact ⟨.freeCons (.edgeCons ih.1), (dom_prepend_gapEdge _).mpr ih.2⟩

theorem valid_maxWord {w : List VState} (hm : Matching w) (hd : Dominates w) : MaxWord w := by
  induction hm with
  | nil => exact .nil
  | edgeCons hm ih => exact .edge (ih ((dom_prepend_edge _).mp hd))
  | @freeCons w hm ih =>
    cases hm with
    | nil => exact .singleton
    | @freeCons tail h =>
      have hn : False := by simpa [Dominates] using hd.1
      exact hn.elim
    | @edgeCons tail h =>
      have hh : MaxWord (left :: right :: tail) := ih (by
        exact (dom_prepend_edge _).mpr ((dom_prepend_gapEdge _).mp hd))
      cases hh with
      | edge h => exact .gapEdge h

theorem exact_semantics (w : List VState) : MaxWord w ↔ Matching w ∧ Dominates w :=
  ⟨MaxWord.valid, fun h => valid_maxWord h.1 h.2⟩

/-- A recursive exact enumeration (not a sample). The two prefix branches
    are disjoint, and the optional singleton free vertex is the terminal case. -/
def enum : Nat → List (List VState)
  | 0 => [[]]
  | 1 => [[free]]
  | 2 => [[left,right]]
  | n+3 => (enum (n+1)).map (fun w => left :: right :: w) ++
      (enum n).map (fun w => free :: left :: right :: w)

theorem enum_exact (n : Nat) (w : List VState) :
    w ∈ enum n ↔ w.length = n ∧ MaxWord w := by
  induction n using Nat.strongRecOn generalizing w with
  | ind n ih =>
    cases n with
    | zero =>
      constructor
      · intro h; simp [enum] at h; subst w; exact ⟨rfl,.nil⟩
      · intro h; have hw : w = [] := List.length_eq_zero_iff.mp h.1
        simp [enum,hw]
    | succ n =>
      cases n with
      | zero =>
        constructor
        · intro h; simp [enum] at h; subst w; exact ⟨rfl,.singleton⟩
        · intro h; obtain ⟨hl,hm⟩ := h; cases hm <;> simp_all [enum] <;> omega
      | succ n =>
        cases n with
        | zero =>
          constructor
          · intro h; simp [enum] at h; subst w; exact ⟨rfl,.edge .nil⟩
          · intro h; obtain ⟨hl,hm⟩ := h
            cases hm with
            | nil => simp at hl
            | singleton => simp at hl
            | @edge t ht =>
              have ht0 : t.length = 0 := by simp at hl; simp [hl]
              have hnil := List.length_eq_zero_iff.mp ht0
              simp [enum,hnil]
            | gapEdge ht => simp at hl
        | succ k =>
          simp only [enum, List.mem_append, List.mem_map]
          constructor
          · intro h
            rcases h with ⟨u,hu,rfl⟩ | ⟨u,hu,rfl⟩
            · have hh := (ih (k+1) (by omega) u).mp hu
              exact ⟨by simp; omega, .edge hh.2⟩
            · have hh := (ih k (by omega) u).mp hu
              exact ⟨by simp; omega, .gapEdge hh.2⟩
          · rintro ⟨hl,hm⟩
            cases hm with
            | nil => simp at hl
            | singleton => simp at hl
            | @edge u hu =>
              exact Or.inl ⟨u,(ih (k+1) (by omega) u).mpr ⟨by simp at hl; omega,hu⟩,rfl⟩
            | @gapEdge u hu =>
              exact Or.inr ⟨u,(ih k (by omega) u).mpr ⟨by simp at hl; omega,hu⟩,rfl⟩

/-- Counting selected edges of a matching is the number of left endpoints. -/
def weight (w : List VState) : Nat := w.count left

def countAndSum (ws : List (List VState)) : Nat × Nat :=
  (ws.length, (ws.map weight).sum)

def recurrence : Nat → Nat × Nat
  | 0 => (1,0)
  | 1 => (1,0)
  | 2 => (1,1)
  | n+3 =>
    let x := recurrence (n+1); let y := recurrence n
    (x.1+y.1, x.2+y.2+x.1+y.1)

theorem nodup_map_injective {α β : Type} (f : α → β)
    (inj : ∀ a b, f a = f b → a = b) (xs : List α) (h : xs.Nodup) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons, List.mem_map]
    refine ⟨?_,ih h.2⟩
    rintro ⟨b,hb,he⟩
    have he' := inj b a he
    subst b
    exact h.1 hb

theorem enum_nodup (n : Nat) : (enum n).Nodup := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [enum]
    | succ n =>
      cases n with
      | zero => simp [enum]
      | succ n =>
        cases n with
        | zero => simp [enum]
        | succ k =>
          simp only [enum, List.nodup_append]
          refine ⟨nodup_map_injective _ (by intro a b h; simpa using h) _ (ih _ (by omega)),
            nodup_map_injective _ (by intro a b h; simpa using h) _ (ih _ (by omega)), ?_⟩
          intro a ha b hb
          simp only [List.mem_map] at ha hb
          rcases ha with ⟨u,hu,rfl⟩
          rcases hb with ⟨v,hv,rfl⟩
          simp

theorem weight_edge (w : List VState) : weight (left :: right :: w) = weight w + 1 := by
  unfold weight
  rw [List.count_cons_self, List.count_cons_of_ne (by decide : right ≠ left)]

theorem weight_gapEdge (w : List VState) : weight (free :: left :: right :: w) = weight w + 1 := by
  unfold weight
  rw [List.count_cons_of_ne (by decide : free ≠ left), List.count_cons_self,
      List.count_cons_of_ne (by decide : right ≠ left)]

theorem sum_map_weight_inc (f : List VState → List VState)
    (hf : ∀ w, weight (f w) = weight w + 1) (xs : List (List VState)) :
    ((xs.map f).map weight).sum = (xs.map weight).sum + xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons, List.sum_cons, List.length_cons, hf, ih]; omega

theorem countAndSum_enum (n : Nat) : countAndSum (enum n) = recurrence n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      cases n with
      | zero => rfl
      | succ n =>
        cases n with
        | zero => rfl
        | succ k =>
          have h1 := ih (k+1) (by omega)
          have h2 := ih k (by omega)
          have h1a := congrArg Prod.fst h1
          have h1b := congrArg Prod.snd h1
          have h2a := congrArg Prod.fst h2
          have h2b := congrArg Prod.snd h2
          simp only [countAndSum] at h1a h1b h2a h2b
          simp only [enum, countAndSum, recurrence, List.length_append, List.length_map,
            List.map_append, List.sum_append, sum_map_weight_inc _ weight_edge,
            sum_map_weight_inc _ weight_gapEdge]
          rw [h1a,h2a,h1b,h2b]
          congr 1 <;> omega

/-- Linear-time recurrence with three consecutive values. -/
def triple : Nat → (Nat × Nat) × (Nat × Nat) × (Nat × Nat)
  | 0 => ((1,0),(1,0),(1,1))
  | n+1 => let (x,y,z) := triple n
           (y,z,(x.1+y.1,x.2+y.2+x.1+y.1))

theorem triple_exact (n : Nat) : triple n =
    (recurrence n, recurrence (n+1), recurrence (n+2)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [triple, ih, recurrence]
    congr 3 <;> omega

def fast (n : Nat) : Nat × Nat := (triple n).1

theorem fast_exact (n : Nat) : fast n = recurrence n := by simp [fast, triple_exact]

/-- Cached exact values, independently checked against the all-order
    recurrence to keep kernel reduction of finite checks small. -/
def table : Array (Nat × Nat) :=
  #[ (1,0), (1,0), (1,1), (2,2), (2,3),
  (3,6), (4,9), (5,14), (7,22), (9,32),
  (12,48), (16,70), (21,101), (28,146), (37,208),
  (49,296), (65,419), (86,590), (114,829), (151,1160),
  (200,1619), (265,2254), (351,3130), (465,4338), (616,6000),
  (816,8284), (1081,11419), (1432,15716), (1897,21600), (2513,29648),
  (3329,40645), (4410,55658), (5842,76135), (7739,104042), (10252,142045),
  (13581,193758), (17991,264078), (23833,359636), (31572,489408), (41824,665538),
  (55405,904449), (73396,1228342), (97229,1667216), (128801,2261592), (170625,3066183),
  (226030,4154838), (299426,5627201), (396655,7617676), (525456,10307495), (696081,13940958) ]
def P (n : Nat) : Nat × Nat := table[n]?.getD (0,0)

theorem table_checked : (List.range 50).all (fun n => P n == fast n) = true := by decide

theorem P_exact (n : Nat) (hn : n < 50) : P n = countAndSum (enum n) := by
  have h := List.all_eq_true.mp table_checked n (List.mem_range.mpr hn)
  exact (beq_iff_eq.mp h).trans ((fast_exact n).trans (countAndSum_enum n).symm)

abbrev CD := Nat × Nat

def mul (x y : CD) : CD := (x.1*y.1,x.2*y.1+x.1*y.2)
def add (x y : CD) : CD := (x.1+y.1,x.2+y.2)
def shift (t : Nat) (x : CD) : CD := (x.1,x.2+t*x.1)
def scale (t : Nat) (x : CD) : CD := (t*x.1,t*x.2)

def joinCheck (a b : Nat) : Bool :=
  let x := P a; let y := P b; let z := P (a+b+1)
  let l := z.2*x.1*y.1; let r := z.1*(x.2*y.1+x.1*y.2)
  l >= r && (l == r) == ((a == 0 && (b == 0 || b == 2)) || (a == 2 && (b == 0 || b == 2)))
def twoCheck (a b : Nat) : Bool :=
  let x := P a; let y := P b; let z := P (a+b-2)
  (z.1+z.2)*x.1*y.1 > z.1*(x.2*y.1+x.1*y.2)

theorem finite_join : (List.range 14).all (fun a => (List.range 14).all (joinCheck a)) = true := by decide
theorem finite_two : (List.range 11).all (fun a => (List.range 11).all (fun b => twoCheck (a+3) (b+3))) = true := by decide

/-- Terms for two leaves at the same center, from its three possible
    types of incident selected edge. -/
def same (l r : Nat) : CD := shift 1 (add (scale 2 (mul (P l) (P r)))
  (add (mul (P (l-1)) (P r)) (mul (P l) (P (r-1)))))

/-- Terms for distinct centers; adjacency of the two centers is special.
    a,b=0,1,2 designate left neighbor, leaf, right neighbor. -/
def distinct (l m r : Nat) : CD :=
  if m == 0 then
    (List.range 2).foldl (fun acc a => (List.range 2).foldl
      (fun acc b => add acc (shift 2 (mul (P (l-a)) (P (r-b))))) acc)
      (shift 1 (mul (P l) (P r)))
  else
    (List.range 3).foldl (fun acc a => (List.range 3).foldl (fun acc b =>
      let d := (if a == 2 then 1 else 0) + (if b == 0 then 1 else 0)
      if d > m then acc else add acc (shift 2 (mul (mul (P (l-(if a == 0 then 1 else 0)))
        (P (m-d))) (P (r-(if b == 2 then 1 else 0)))))) acc) (0,0)

def boundCheck (m : Nat) (x : CD) : Bool :=
  if m < 6 then true else
    let z := P (m-3)
    x.2*z.1 <= x.1*(2*z.1+z.2)

def leafRow (l : Nat) : Bool := (List.range 15).all fun r0 =>
  let r := r0+1
  boundCheck (l+r+1) (same l r) &&
    (List.range 16).all (fun m => boundCheck (l+m+r+2) (distinct l m r))

set_option maxRecDepth 10000
set_option maxHeartbeats 0
theorem row_1 : leafRow 1 = true := by decide
theorem row_2 : leafRow 2 = true := by decide
theorem row_3 : leafRow 3 = true := by decide
theorem row_4 : leafRow 4 = true := by decide
theorem row_5 : leafRow 5 = true := by decide
theorem row_6 : leafRow 6 = true := by decide
theorem row_7 : leafRow 7 = true := by decide
theorem row_8 : leafRow 8 = true := by decide
theorem row_9 : leafRow 9 = true := by decide
theorem row_10 : leafRow 10 = true := by decide
theorem row_11 : leafRow 11 = true := by decide
theorem row_12 : leafRow 12 = true := by decide
theorem row_13 : leafRow 13 = true := by decide
theorem row_14 : leafRow 14 = true := by decide
theorem row_15 : leafRow 15 = true := by decide

theorem finite_leaf_rows : (List.range 15).all (fun l => leafRow (l+1)) = true := by
  simp [List.range_succ, row_1, row_2, row_3, row_4, row_5, row_6, row_7, row_8,
    row_9, row_10, row_11, row_12, row_13, row_14, row_15]

-- All lengths in this finite rectangle are in the verified cache.
theorem cache_bounds (l m r : Nat) (hl : l ≤ 15) (hm : m ≤ 15) (hr : r ≤ 15) :
  l + m + r + 2 - 3 < 50 := by omega

-- Concrete path semantics, with no imported mathematical axioms.
#print axioms exact_semantics
#print axioms enum_exact
#print axioms enum_nodup
#print axioms countAndSum_enum
#print axioms fast_exact
#print axioms P_exact
#print axioms finite_join
#print axioms finite_two
#print axioms finite_leaf_rows
#print axioms cache_bounds
end PathMatching85

namespace PathMatching85
/-- Exact rational margins used to finish the unrestricted leaf bound. -/
-- Clearing the common positive denominator 3000.
theorem leaf_residual_margins :
  402 + 5*231 > 1410 ∧
  1000-510 ≥ 231 ∧
  402 + 3*(1000-510) > 1410 ∧
  402 + 231 + 2*(1000-510) > 1410 ∧
  402 + 2*231 + 1000 > 1410 ∧
  402 + 231 + 960 > 1410 ∧
  402 + 231 + 2*420 > 1410 := by decide
#print axioms leaf_residual_margins
end PathMatching85
