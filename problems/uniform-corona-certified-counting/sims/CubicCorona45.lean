import Std

/-! Agent45: connected cubic completion for uniform one-leaf subdivided
coronas. The cost is literally 2|X| + |E(H-X)| on a finite vertex/edge list.
The seven-vertex cap is a triangular prism with one vertical edge subdivided.
The attachment theorem works for any finite graph and any finite list of caps.
Only the finite graph cost and extension mathematics are formalized here;
the literal certified-domination bridge and port-block construction are in
cubic-approximation-agent45.md and UniformCorona98.lean. -/
namespace CubicCorona45

set_option linter.unusedSimpArgs false
set_option linter.constructorNameAsVariable false

def sumBy (l : List α) (f : α → Nat) : Nat := (l.map f).sum

def bit (b : Bool) : Nat := if b then 1 else 0

@[simp] theorem sum_nil (f : α → Nat) : sumBy [] f = 0 := rfl
@[simp] theorem sum_cons (a : α) (l : List α) (f : α → Nat) :
    sumBy (a :: l) f = f a + sumBy l f := rfl

theorem sum_append (l r : List α) (f : α → Nat) :
    sumBy (l ++ r) f = sumBy l f + sumBy r f := by
  simp [sumBy, List.sum_append]

theorem sum_map (l : List α) (f : α → β) (g : β → Nat) :
    sumBy (l.map f) g = sumBy l (fun a => g (f a)) := by
  simp [sumBy, List.map_map, Function.comp_def]

theorem sum_flatMap (l : List α) (f : α → List β) (g : β → Nat) :
    sumBy (l.flatMap f) g = sumBy l (fun a => sumBy (f a) g) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.flatMap_cons, sum_append, ih]

theorem sum_add (l : List α) (f g : α → Nat) :
    sumBy l (fun a => f a + g a) = sumBy l f + sumBy l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [sum_cons, ih]; omega

theorem sum_mul (l : List α) (k : Nat) (f : α → Nat) :
    sumBy l (fun a => k * f a) = k * sumBy l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.mul_add]

theorem sum_const (l : List α) (k : Nat) : sumBy l (fun _ => k) = l.length * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem sum_congr (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a = g a) : sumBy l f = sumBy l g := by
  unfold sumBy
  rw [List.map_congr_left h]

theorem sum_le (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : sumBy l f ≤ sumBy l g := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [sum_cons]
    exact Nat.add_le_add (h a (by simp)) (ih fun b hb => h b (by simp [hb]))

theorem sum_eq_iff (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) :
    sumBy l f = sumBy l g ↔ ∀ a ∈ l, f a = g a := by
  constructor
  · intro hs
    induction l with
    | nil => simp
    | cons a l ih =>
      have ha := h a (by simp)
      have hl : ∀ b ∈ l, f b ≤ g b := fun b hb => h b (by simp [hb])
      have hs' := sum_le l f g hl
      simp only [sum_cons] at hs
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · omega
      · exact ih hl (by omega) b hb
  · exact sum_congr l f g

theorem sum_point [DecidableEq α] (l : List α) (a : α) (k : Nat)
    (hn : l.Nodup) : sumBy l (fun b => if b = a then k else 0) =
      if a ∈ l then k else 0 := by
  induction l with
  | nil => simp
  | cons b l ih =>
    obtain ⟨hb, hl⟩ := List.nodup_cons.mp hn
    simp only [sum_cons, ih hl, List.mem_cons]
    by_cases h : b = a
    · subst b; simp [hb]
    · have h' : a ≠ b := Ne.symm h
      simp [h, h']

abbrev Edge (α : Type) := α × α

def uncovered (x : α → Bool) (e : Edge α) : Nat := bit (!x e.1 && !x e.2)

def cost (V : List α) (E : List (Edge α)) (x : α → Bool) : Nat :=
    2 * sumBy V (fun v => bit (x v)) + sumBy E (uncovered x)

def minimizes (V : List α) (E : List (Edge α)) (x : α → Bool) : Prop :=
    ∀ y, cost V E x ≤ cost V E y

def incidence [DecidableEq α] (e : Edge α) (v : α) : Nat :=
    (if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0)

def deg [DecidableEq α] (E : List (Edge α)) (v : α) : Nat :=
    sumBy E (fun e => incidence e v)

inductive CapV where
  | a | b | c | d | e | f | p
  deriving DecidableEq, Repr

def capV : List CapV := [.a,.b,.c,.d,.e,.f,.p]
def capE : List (Edge CapV) :=
  [(.a,.b),(.a,.c),(.b,.c),(.d,.e),(.d,.f),(.e,.f),
   (.b,.e),(.c,.f),(.a,.p),(.d,.p)]

def capA : CapV → Bool
  | .c | .e | .p => true
  | _ => false

def capB : CapV → Bool
  | .b | .f | .p => true
  | _ => false

def capCost (x : Bool) (s : CapV → Bool) : Nat :=
  cost capV capE s + bit (!x && !s .p)

theorem cap_bound (x : Bool) (s : CapV → Bool) : 8 ≤ capCost x s := by
  cases x <;> cases ha : s .a <;> cases hb : s .b <;> cases hc : s .c <;>
    cases hd : s .d <;> cases he : s .e <;> cases hf : s .f <;> cases hp : s .p <;>
    simp [capCost, cost, capV, capE, sumBy, uncovered, bit, ha,hb,hc,hd,he,hf,hp]

theorem capA_opt (x : Bool) : capCost x capA = 8 := by
  cases x <;> decide

theorem capB_opt (x : Bool) : capCost x capB = 8 := by
  cases x <;> decide

theorem capV_all (c : CapV) : c ∈ capV := by cases c <;> decide

theorem capV_nodup : capV.Nodup := by decide

theorem capE_loopless : ∀ e ∈ capE, e.1 ≠ e.2 := by decide

theorem cap_degree (c : CapV) : deg capE c + (if c = .p then 1 else 0) = 3 := by
  cases c <;> decide

theorem cap_false_exact (s : CapV → Bool) :
    capCost false s = 8 ↔ s = capA ∨ s = capB := by
  constructor
  · intro hs
    cases ha : s .a <;> cases hb : s .b <;> cases hc : s .c <;>
      cases hd : s .d <;> cases he : s .e <;> cases hf : s .f <;> cases hp : s .p <;>
      simp [capCost, cost, capV, capE, sumBy, uncovered, bit, ha,hb,hc,hd,he,hf,hp] at hs
    · left; funext v; cases v <;> simp [capA,ha,hb,hc,hd,he,hf,hp]
    · right; funext v; cases v <;> simp [capB,ha,hb,hc,hd,he,hf,hp]
  · rintro (rfl | rfl)
    · exact capA_opt false
    · exact capB_opt false

def encodeCap (b : Bool) : CapV → Bool := if b then capB else capA

theorem encode_opt (x b : Bool) : capCost x (encodeCap b) = 8 := by
  cases b <;> simp [encodeCap, capA_opt, capB_opt]

theorem decode_encode (b : Bool) : encodeCap b .b = b := by cases b <;> rfl

theorem encode_decode (s : CapV → Bool) (h : capCost false s = 8) :
    encodeCap (s .b) = s := by
  rcases (cap_false_exact s).1 h with rfl | rfl <;> rfl

/-! Actual attachment graph: old vertices and a separately tagged copy of
    the seven cap vertices for each attachment index. The map attach is
    the specified old vertex at the end of each bridge. -/
abbrev NewV (α β : Type) := Sum α (β × CapV)

def oldEdge (e : Edge α) : Edge (NewV α β) := (.inl e.1, .inl e.2)
def capEdge (w : β) (e : Edge CapV) : Edge (NewV α β) :=
    (.inr (w,e.1), .inr (w,e.2))
def linkEdge (attach : β → α) (w : β) : Edge (NewV α β) :=
    (.inl (attach w), .inr (w,.p))

def newV (V : List α) (W : List β) : List (NewV α β) :=
    V.map Sum.inl ++ W.flatMap (fun w => capV.map (fun c => Sum.inr (w,c)))
def newE (E : List (Edge α)) (W : List β) (attach : β → α) : List (Edge (NewV α β)) :=
    E.map oldEdge ++ W.flatMap (fun w => capE.map (capEdge w)) ++ W.map (linkEdge attach)

def oldBits (S : NewV α β → Bool) : α → Bool := fun a => S (.inl a)
def capBits (S : NewV α β → Bool) (w : β) : CapV → Bool := fun c => S (.inr (w,c))
def lift (x : α → Bool) (s : β → CapV → Bool) : NewV α β → Bool
  | .inl a => x a
  | .inr (w,c) => s w c

@[simp] theorem old_lift (x : α → Bool) (s : β → CapV → Bool) : oldBits (lift x s) = x := rfl
@[simp] theorem cap_lift (x : α → Bool) (s : β → CapV → Bool) (w : β) : capBits (lift x s) w = s w := rfl

theorem cost_split (V : List α) (E : List (Edge α)) (W : List β) (attach : β → α)
    (S : NewV α β → Bool) :
    cost (newV V W) (newE E W attach) S = cost V E (oldBits S) +
      sumBy W (fun w => capCost (oldBits S (attach w)) (capBits S w)) := by
  simp only [cost, capCost, newV, newE, sum_append, sum_flatMap, sum_map, oldEdge, capEdge, linkEdge, oldBits, capBits, uncovered, sum_add, sum_mul, Nat.mul_add]
  change 2 * sumBy V (fun a => bit (S (.inl a))) + 2 * sumBy W (fun w => sumBy capV (fun c => bit (S (.inr (w,c))))) + ((sumBy E (fun e => bit (!S (.inl e.1) && !S (.inl e.2))) + sumBy W (fun w => sumBy capE (fun e => bit (!S (.inr (w,e.1)) && !S (.inr (w,e.2)))))) + sumBy W (fun w => bit (!S (.inl (attach w)) && !S (.inr (w,.p))))) = 2 * sumBy V (fun a => bit (S (.inl a))) + sumBy E (fun e => bit (!S (.inl e.1) && !S (.inl e.2))) + ((2 * sumBy W (fun w => sumBy capV (fun c => bit (S (.inr (w,c))))) + sumBy W (fun w => sumBy capE (fun e => bit (!S (.inr (w,e.1)) && !S (.inr (w,e.2)))))) + sumBy W (fun w => bit (!S (.inl (attach w)) && !S (.inr (w,.p)))))
  omega

theorem all_caps_lower (W : List β) (attach : β → α) (S : NewV α β → Bool) :
    W.length * 8 ≤ sumBy W (fun w => capCost (oldBits S (attach w)) (capBits S w)) := by
  rw [← sum_const W 8]
  apply sum_le
  intro w _
  exact cap_bound _ _

theorem all_caps_exact (W : List β) (attach : β → α) (S : NewV α β → Bool) :
    sumBy W (fun w => capCost (oldBits S (attach w)) (capBits S w)) = W.length * 8 ↔
    ∀ w ∈ W, capCost (oldBits S (attach w)) (capBits S w) = 8 := by
  rw [← sum_const W 8, eq_comm]
  constructor
  · intro h w hw
    exact ((sum_eq_iff W (fun _ => 8) _ (fun w _ => cap_bound _ _)).1 h w hw).symm
  · intro h
    exact (sum_eq_iff W (fun _ => 8) _ (fun w _ => cap_bound _ _)).2 (fun w hw => (h w hw).symm)

theorem lift_cost (V : List α) (E : List (Edge α)) (W : List β) (attach : β → α)
    (x : α → Bool) (b : β → Bool) :
    cost (newV V W) (newE E W attach) (lift x (fun w => encodeCap (b w))) =
      cost V E x + W.length * 8 := by
  rw [cost_split]
  simp only [old_lift, cap_lift, encode_opt, sum_const]

theorem min_extension_iff (V : List α) (E : List (Edge α)) (W : List β)
    (attach : β → α) (S : NewV α β → Bool) :
    minimizes (newV V W) (newE E W attach) S ↔
    minimizes V E (oldBits S) ∧
      ∀ w ∈ W, capCost (oldBits S (attach w)) (capBits S w) = 8 := by
  have hl := all_caps_lower W attach S
  have hs := cost_split V E W attach S
  constructor
  · intro hm
    have hsame := hm (lift (oldBits S) (fun w => encodeCap false))
    rw [lift_cost] at hsame
    have hex : sumBy W (fun w => capCost (oldBits S (attach w)) (capBits S w)) = W.length * 8 := by omega
    refine ⟨?_,(all_caps_exact W attach S).1 hex⟩
    intro y
    have hy := hm (lift y (fun w => encodeCap false))
    rw [lift_cost] at hy
    omega
  · rintro ⟨hm,hcaps⟩ T
    have hex := (all_caps_exact W attach S).2 hcaps
    have ht := cost_split V E W attach T
    have hlt := all_caps_lower W attach T
    have hbase := hm (oldBits T)
    omega

/-! The degree claims refer to the same explicit edge list as cost_split. -/
theorem degree_old [DecidableEq α] [DecidableEq β] (E : List (Edge α)) (W : List β)
    (attach : β → α) (v : α) :
    deg (newE E W attach) (.inl v) = deg E v +
      sumBy W (fun w => if v = attach w then 1 else 0) := by
  simp only [deg, newE, sum_append, sum_flatMap, sum_map, incidence, oldEdge,
    capEdge, linkEdge, Sum.inl.injEq, Sum.inl_ne_inr, ite_false, Nat.add_zero]
  simp only [sum_const, Nat.mul_zero, Nat.add_zero]

theorem cap_incidence [DecidableEq α] [DecidableEq β] (w z : β) (c : CapV)
    (e : Edge CapV) : incidence (capEdge (α := α) z e) (.inr (w,c)) =
      if z = w then incidence e c else 0 := by
  by_cases h : z = w
  · subst z; simp [incidence, capEdge]
  · have hn : w ≠ z := Ne.symm h
    simp [incidence, capEdge, h, hn]

theorem degree_cap [DecidableEq α] [DecidableEq β] (E : List (Edge α)) (W : List β)
    (attach : β → α) (w : β) (c : CapV) (hn : W.Nodup) (hw : w ∈ W) :
    deg (newE E W attach) (.inr (w,c)) = 3 := by
  unfold deg newE
  rw [sum_append, sum_append, sum_map, sum_flatMap, sum_map]
  have ho : sumBy E (fun e => incidence (oldEdge (β := β) e) (.inr (w,c))) = 0 := by
    calc
      _ = sumBy E (fun _ => 0) := by
        apply sum_congr; intro e _; simp [oldEdge, incidence]
      _ = 0 := by rw [sum_const, Nat.mul_zero]
  have hc : sumBy W (fun z => sumBy (capE.map (capEdge (α := α) z))
        (fun e => incidence e (.inr (w,c)))) = deg capE c := by
    calc
      _ = sumBy W (fun z => if z = w then deg capE c else 0) := by
        apply sum_congr; intro z _
        rw [sum_map]
        by_cases h : z = w
        · subst z; simp [cap_incidence, deg]
        · simp only [cap_incidence, h, ite_false, sum_const, Nat.mul_zero]
      _ = _ := by rw [sum_point W w _ hn]; simp [hw]
  have hl : sumBy W (fun z => incidence (linkEdge attach z) (.inr (w,c))) =
      if c = .p then 1 else 0 := by
    calc
      _ = sumBy W (fun z => if z = w then (if c = .p then 1 else 0) else 0) := by
        apply sum_congr; intro z _
        by_cases h : z = w
        · subst z; simp [incidence, linkEdge]
        · have hn' : w ≠ z := Ne.symm h
          simp [incidence, linkEdge, h, hn']
      _ = _ := by rw [sum_point W w _ hn]; simp [hw]
  rw [ho,hc,hl]
  simpa using cap_degree c

theorem cubic_degrees [DecidableEq α] [DecidableEq β] (E : List (Edge α)) (W : List β)
    (attach : β → α) (hn : W.Nodup) (hall : ∀ w, w ∈ W)
    (hattach : ∀ v, deg E v + sumBy W (fun w => if v = attach w then 1 else 0) = 3)
    (v : NewV α β) : deg (newE E W attach) v = 3 := by
  cases v with
  | inl v => rw [degree_old, hattach]
  | inr wc => exact degree_cap E W attach wc.1 wc.2 hn (hall wc.1)

theorem newE_loopless (E : List (Edge α)) (W : List β) (attach : β → α)
    (h : ∀ e ∈ E, e.1 ≠ e.2) : ∀ e ∈ newE E W attach, e.1 ≠ e.2 := by
  intro e he
  simp only [newE, List.mem_append, List.mem_map, List.mem_flatMap] at he
  rcases he with (⟨e,hem,rfl⟩ | ⟨w,_,e,hem,rfl⟩) | ⟨w,_,rfl⟩
  · simpa [oldEdge] using h e hem
  · simpa [capEdge] using capE_loopless e hem
  · simp [linkEdge]

theorem newV_all (V : List α) (W : List β) (hv : ∀ a, a ∈ V) (hw : ∀ w, w ∈ W)
    (v : NewV α β) : v ∈ newV V W := by
  cases v with
  | inl a => simp [newV, hv]
  | inr wc =>
    obtain ⟨w,c⟩ := wc
    apply List.mem_append_right
    exact List.mem_flatMap.mpr ⟨w,hw w,List.mem_map.mpr ⟨c,capV_all c,rfl⟩⟩

/-! Exact product correspondence, when every old optimum leaves all attached
    degree-two vertices outside. No assumption of existence of an optimum is
    needed for the iff or the explicit inverse. -/
theorem exact_extension (V : List α) (E : List (Edge α)) (W : List β) (attach : β → α)
    (hall : ∀ w, w ∈ W)
    (hzero : ∀ x, minimizes V E x → ∀ w, x (attach w) = false)
    (S : NewV α β → Bool) :
    minimizes (newV V W) (newE E W attach) S ↔
    minimizes V E (oldBits S) ∧
      S = lift (oldBits S) (fun w => encodeCap (S (.inr (w,.b)))) := by
  rw [min_extension_iff]
  constructor
  · rintro ⟨hm,hcap⟩
    refine ⟨hm,?_⟩
    funext v
    cases v with
    | inl a => rfl
    | inr wc =>
      obtain ⟨w,c⟩ := wc
      have hc := hcap w (hall w)
      rw [hzero _ hm w] at hc
      have he := encode_decode (capBits S w) hc
      exact congrFun he c |>.symm
  · rintro ⟨hm,he⟩
    refine ⟨hm,?_⟩
    intro w _
    have hb : capBits S w = encodeCap (S (.inr (w,.b))) := by
      funext c
      exact congrFun he (.inr (w,c))
    rw [hb, encode_opt]

theorem lift_minimum_iff (V : List α) (E : List (Edge α)) (W : List β) (attach : β → α)
    (x : α → Bool) (b : β → Bool) :
    minimizes (newV V W) (newE E W attach) (lift x (fun w => encodeCap (b w))) ↔
      minimizes V E x := by
  rw [min_extension_iff]
  simp [encode_opt]

theorem lift_inverse (x : α → Bool) (b : β → Bool) :
    oldBits (lift x (fun w => encodeCap (b w))) = x ∧
    (fun w => lift x (fun u => encodeCap (b u)) (.inr (w,.b))) = b := by
  constructor
  · rfl
  · funext w
    exact decode_encode (b w)

#print axioms cap_bound
#print axioms cap_false_exact
#print axioms cap_degree
#print axioms cost_split
#print axioms min_extension_iff
#print axioms cubic_degrees
#print axioms newE_loopless
#print axioms newV_all
#print axioms exact_extension
#print axioms lift_minimum_iff
#print axioms lift_inverse

end CubicCorona45
