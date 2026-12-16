import Centroid118

namespace PackedLift118
set_option linter.unusedSectionVars false
set_option linter.unnecessarySimpa false
open Centroid118 (xorSum xorSum_congr xorSum_and xorSum_xor xorSum_comm
  xorSum_count oddMember_contains countTrue)

structure Graph (V E : Type) where
  src : E → V
  dst : E → V

variable {V E : Type} [BEq V] [LawfulBEq V] [BEq E] [LawfulBEq E]

def incidence (g : Graph V E) (e : E) (x : V) : Bool :=
  (x == g.src e) ^^ (x == g.dst e)

def boundary (g : Graph V E) (es : List E) (mask : E → Bool) (x : V) : Bool :=
  xorSum (fun e => mask e && incidence g e x) es

theorem and_xor_left (a b c : Bool) : ((a ^^ b) && c) = ((a && c) ^^ (b && c)) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem and_comm' (a b : Bool) : (a && b) = (b && a) := by cases a <;> cases b <;> rfl

theorem xor_cancel_mid (a b c : Bool) : ((a ^^ b) ^^ (b ^^ c)) = (a ^^ c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem boundary_xor (g : Graph V E) (es : List E) (a b : E → Bool) (x : V) :
    boundary g es (fun e => a e ^^ b e) x = (boundary g es a x ^^ boundary g es b x) := by
  unfold boundary
  rw [← xorSum_xor]
  apply xorSum_congr
  intro e
  exact and_xor_left _ _ _

theorem xorSum_eq_singleton (xs : List V) (hn : xs.Nodup) (x : V) (hx : x ∈ xs) (b : V → Bool) :
    xorSum (fun y => (y == x) && b y) xs = b x := by
  calc
    _ = xorSum (fun y => b x && (y == x)) xs := by
      apply xorSum_congr
      intro y
      by_cases hy : y = x
      · subst y; simp
      · simp [show (y == x) = false by simp [hy]]
    _ = (b x && xorSum (fun y => y == x) xs) := xorSum_and _ _ _
    _ = b x := by
      change (b x && Centroid118.oddMember x xs) = b x
      rw [oddMember_contains _ _ hn]
      simp [hx]

theorem boundary_singleton (g : Graph V E) (es : List E) (hn : es.Nodup)
    (e : E) (he : e ∈ es) (x : V) :
    boundary g es (fun d => d == e) x = incidence g e x :=
  xorSum_eq_singleton es hn e he (fun d => incidence g d x)

/-- Undirected walks of indexed edges in a prescribed connected subgraph.
    Repeated vertices/edges are permitted; XOR cancellation is exact. -/
inductive Walk (g : Graph V E) (allow : E → Prop) : V → V → Type where
  | nil (x : V) : Walk g allow x x
  | step {x y z : V} (e : E) (ha : allow e)
      (h : (g.src e = x ∧ g.dst e = y) ∨ (g.src e = y ∧ g.dst e = x))
      (tail : Walk g allow y z) : Walk g allow x z

def walkMask {g : Graph V E} {allow : E → Prop} {x y : V} : Walk g allow x y → E → Bool
  | .nil _ => fun _ => false
  | .step e _ _ p => fun d => (d == e) ^^ walkMask p d

theorem xorSum_false (xs : List V) : xorSum (fun _ => false) xs = false := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [xorSum, ih]

theorem boundary_zero (g : Graph V E) (es : List E) (v : V) :
    boundary g es (fun _ => false) v = false := by
  unfold boundary
  simpa only [Bool.false_and] using (xorSum_false es)

theorem walk_boundary (g : Graph V E) (es : List E) (hn : es.Nodup)
    (hall : ∀ e : E, e ∈ es) {allow : E → Prop} {x y : V}
    (p : Walk g allow x y) (v : V) :
    boundary g es (walkMask p) v = ((v == x) ^^ (v == y)) := by
  induction p with
  | nil x => rw [show walkMask (Walk.nil (g:=g) (allow:=allow) x) = (fun _ => false) by rfl, boundary_zero]; simp
  | @step x y z e ha h p ih =>
    rw [show walkMask (Walk.step e ha h p) = (fun d => (d == e) ^^ walkMask p d) by rfl,
      boundary_xor, boundary_singleton g es hn e (hall e), ih]
    have he : incidence g e v = ((v == x) ^^ (v == y)) := by
      rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · simp [incidence, h1, h2]
      · simp [incidence, h1, h2, Bool.xor_comm]
    rw [he, xor_cancel_mid]

theorem walk_support {g : Graph V E} {allow : E → Prop} {x y : V}
    (p : Walk g allow x y) (e : E) (he : ¬ allow e) : walkMask p e = false := by
  induction p with
  | nil => rfl
  | @step x y z d hd h p ih =>
    have hne : e ≠ d := by intro h; exact he (h ▸ hd)
    simp [walkMask, hne, ih]

/-- Route each odd vertex to a common root on the allowed subgraph. -/
def routingMask {g : Graph V E} {allow : E → Prop} {r : V}
    (vs : List V) (b : V → Bool) (paths : ∀ v, Walk g allow r v) (e : E) : Bool :=
  xorSum (fun v => b v && walkMask (paths v) e) vs

theorem routing_support {g : Graph V E} {allow : E → Prop} {r : V}
    (vs : List V) (b : V → Bool) (paths : ∀ v, Walk g allow r v) (e : E)
    (he : ¬ allow e) : routingMask vs b paths e = false := by
  unfold routingMask
  rw [xorSum_congr vs _ (fun _ => false) (fun v => by simp [walk_support (paths v) e he])]
  exact xorSum_false _

theorem routing_boundary {g : Graph V E} {allow : E → Prop} {r : V}
    (vs : List V) (es : List E) (hvn : vs.Nodup) (hen : es.Nodup)
    (hva : ∀ v : V, v ∈ vs) (hea : ∀ e : E, e ∈ es)
    (b : V → Bool) (hb : xorSum b vs = false)
    (paths : ∀ v, Walk g allow r v) (x : V) :
    boundary g es (routingMask vs b paths) x = b x := by
  unfold boundary routingMask
  calc
    _ = xorSum (fun e => xorSum (fun v => b v && (walkMask (paths v) e && incidence g e x)) vs) es := by
      apply xorSum_congr
      intro e
      rw [and_comm', ← xorSum_and]
      apply xorSum_congr
      intro v
      cases b v <;> cases walkMask (paths v) e <;> cases incidence g e x <;> rfl
    _ = xorSum (fun v => xorSum (fun e => b v && (walkMask (paths v) e && incidence g e x)) es) vs := xorSum_comm _ _ _
    _ = xorSum (fun v => b v && ((x == r) ^^ (x == v))) vs := by
      apply xorSum_congr
      intro v
      rw [xorSum_and]
      change (b v && boundary g es (walkMask (paths v)) x) = _
      rw [walk_boundary g es hen hea]
    _ = xorSum (fun v => (b v && (x == r)) ^^ (b v && (x == v))) vs := by
      apply xorSum_congr
      intro v
      cases b v <;> cases (x == r) <;> cases (x == v) <;> rfl
    _ = (xorSum (fun v => b v && (x == r)) vs ^^ xorSum (fun v => b v && (x == v)) vs) := xorSum_xor _ _ _
    _ = b x := by
      rw [xorSum_congr vs _ (fun v => (x == r) && b v) (fun v => and_comm' _ _), xorSum_and, hb]
      simp only [Bool.and_false, Bool.false_xor]
      rw [xorSum_congr vs _ (fun v => (v == x) && b v) (fun v => by rw [and_comm', BEq.comm])]
      exact xorSum_eq_singleton vs hvn x (hva x) b

abbrev Label := Bool × Bool × Bool

def l4 (c : Fin 4) : Label := (c == 1, c == 2, c == 3)
def c4 (a b c : Bool) : Fin 4 := if a then 1 else if b then 2 else if c then 3 else 0

theorem encode4 (a b c : Bool) (hab : ¬(a = true ∧ b = true))
    (hac : ¬(a = true ∧ c = true)) (hbc : ¬(b = true ∧ c = true)) :
    l4 (c4 a b c) = (a,b,c) := by
  cases a <;> cases b <;> cases c <;> simp_all [l4,c4] <;> decide

def l5 (c : Fin 5) : Label := ((c == 1) || (c == 3), (c == 2) || (c == 3), c == 4)
def c5 (a b c : Bool) : Fin 5 := if c then 4 else if a then (if b then 3 else 1) else if b then 2 else 0

theorem encode5 (a b c : Bool) (hac : ¬(a = true ∧ c = true))
    (hbc : ¬(b = true ∧ c = true)) : l5 (c5 a b c) = (a,b,c) := by
  cases a <;> cases b <;> cases c <;> simp_all [l5,c5] <;> decide

def Balanced (g : Graph V E) (es : List E) (lab : E → Label) (b : V → Label) : Prop :=
  ∀ v, (boundary g es (fun e => (lab e).1) v,
    boundary g es (fun e => (lab e).2.1) v,
    boundary g es (fun e => (lab e).2.2) v) = b v

/-- Three edge-disjoint connected spanning subgraphs lift every zero-sum
    three-coordinate vertex imbalance to an actual four-color edge labeling. -/
theorem packed_three_lift (g : Graph V E) (vs : List V) (es : List E)
    (hvn : vs.Nodup) (hen : es.Nodup) (hva : ∀ v : V, v ∈ vs) (hea : ∀ e : E, e ∈ es)
    (r : V) (b : V → Label)
    (hb1 : xorSum (fun v => (b v).1) vs = false)
    (hb2 : xorSum (fun v => (b v).2.1) vs = false)
    (hb3 : xorSum (fun v => (b v).2.2) vs = false)
    (a1 a2 a3 : E → Prop)
    (h12 : ∀ e, ¬(a1 e ∧ a2 e)) (h13 : ∀ e, ¬(a1 e ∧ a3 e)) (h23 : ∀ e, ¬(a2 e ∧ a3 e))
    (p1 : ∀ v, Walk g a1 r v) (p2 : ∀ v, Walk g a2 r v) (p3 : ∀ v, Walk g a3 r v) :
    ∃ col : E → Fin 4, Balanced g es (fun e => l4 (col e)) b := by
  classical
  let m1 := routingMask vs (fun v => (b v).1) p1
  let m2 := routingMask vs (fun v => (b v).2.1) p2
  let m3 := routingMask vs (fun v => (b v).2.2) p3
  have s1 (e : E) (h : m1 e = true) : a1 e := by
    by_cases hn : a1 e
    · exact hn
    · have hfalse := routing_support vs (fun v => (b v).1) p1 e hn
      exact False.elim (by simpa [m1, h] using hfalse)
  have s2 (e : E) (h : m2 e = true) : a2 e := by
    by_cases hn : a2 e
    · exact hn
    · have hfalse := routing_support vs (fun v => (b v).2.1) p2 e hn
      exact False.elim (by simpa [m2, h] using hfalse)
  have s3 (e : E) (h : m3 e = true) : a3 e := by
    by_cases hn : a3 e
    · exact hn
    · have hfalse := routing_support vs (fun v => (b v).2.2) p3 e hn
      exact False.elim (by simpa [m3, h] using hfalse)
  let col e := c4 (m1 e) (m2 e) (m3 e)
  have enc (e : E) : l4 (col e) = (m1 e,m2 e,m3 e) :=
    encode4 _ _ _ (fun ⟨h,h'⟩ => h12 e ⟨s1 e h,s2 e h'⟩)
      (fun ⟨h,h'⟩ => h13 e ⟨s1 e h,s3 e h'⟩) (fun ⟨h,h'⟩ => h23 e ⟨s2 e h,s3 e h'⟩)
  refine ⟨col, ?_⟩
  intro v
  simp only [enc]
  change (boundary g es m1 v, boundary g es m2 v, boundary g es m3 v) = b v
  rw [routing_boundary vs es hvn hen hva hea _ hb1 p1,
      routing_boundary vs es hvn hen hva hea _ hb2 p2,
      routing_boundary vs es hvn hen hva hea _ hb3 p3]

/-- Two edge-disjoint connected spanning subgraphs lift every zero-sum
    three-coordinate imbalance using the five labels 0,e1,e2,e1+e2,e3. -/
theorem packed_two_lift (g : Graph V E) (vs : List V) (es : List E)
    (hvn : vs.Nodup) (hen : es.Nodup) (hva : ∀ v : V, v ∈ vs) (hea : ∀ e : E, e ∈ es)
    (r : V) (b : V → Label)
    (hb1 : xorSum (fun v => (b v).1) vs = false)
    (hb2 : xorSum (fun v => (b v).2.1) vs = false)
    (hb3 : xorSum (fun v => (b v).2.2) vs = false)
    (a1 a2 : E → Prop) (h12 : ∀ e, ¬(a1 e ∧ a2 e))
    (p1 : ∀ v, Walk g a1 r v) (p2 : ∀ v, Walk g a2 r v) :
    ∃ col : E → Fin 5, Balanced g es (fun e => l5 (col e)) b := by
  classical
  let m1 := routingMask vs (fun v => (b v).1) p1
  let m2 := routingMask vs (fun v => (b v).2.1) p1
  let m3 := routingMask vs (fun v => (b v).2.2) p2
  have s1 (e : E) (h : m1 e = true) : a1 e := by
    by_cases hn : a1 e
    · exact hn
    · have hfalse := routing_support vs (fun v => (b v).1) p1 e hn
      exact False.elim (by simpa [m1, h] using hfalse)
  have s2 (e : E) (h : m2 e = true) : a1 e := by
    by_cases hn : a1 e
    · exact hn
    · have hfalse := routing_support vs (fun v => (b v).2.1) p1 e hn
      exact False.elim (by simpa [m2, h] using hfalse)
  have s3 (e : E) (h : m3 e = true) : a2 e := by
    by_cases hn : a2 e
    · exact hn
    · have hfalse := routing_support vs (fun v => (b v).2.2) p2 e hn
      exact False.elim (by simpa [m3, h] using hfalse)
  let col e := c5 (m1 e) (m2 e) (m3 e)
  have enc (e : E) : l5 (col e) = (m1 e,m2 e,m3 e) :=
    encode5 _ _ _ (fun ⟨h,h'⟩ => h12 e ⟨s1 e h,s3 e h'⟩)
      (fun ⟨h,h'⟩ => h12 e ⟨s2 e h,s3 e h'⟩)
  refine ⟨col, ?_⟩
  intro v
  simp only [enc]
  change (boundary g es m1 v, boundary g es m2 v, boundary g es m3 v) = b v
  rw [routing_boundary vs es hvn hen hva hea _ hb1 p1,
      routing_boundary vs es hvn hen hva hea _ hb2 p1,
      routing_boundary vs es hvn hen hva hea _ hb3 p2]

/-- The XOR of imbalances over a genuine vertex set is the XOR of labels on
    exactly the crossing edge occurrences. Loops and parallel edges are literal. -/
theorem boundary_cut (g : Graph V E) (es : List E) (vs : List V) (hn : vs.Nodup)
    (mask : E → Bool) :
    xorSum (boundary g es mask) vs =
      xorSum (fun e => mask e && (vs.contains (g.src e) ^^ vs.contains (g.dst e))) es := by
  unfold boundary
  rw [xorSum_comm]
  apply xorSum_congr
  intro e
  rw [xorSum_and]
  unfold incidence
  rw [xorSum_xor]
  change (mask e && (Centroid118.oddMember (g.src e) vs ^^ Centroid118.oddMember (g.dst e) vs)) = _
  rw [oddMember_contains _ _ hn, oddMember_contains _ _ hn]

/-- A nonzero binary coordinate of the XOR of colored crossing edges forces
    an actual color to occur oddly, for any finite palette. -/
theorem coordinate_odd {k : Nat} (es : List E) (col : E → Fin k)
    (f : Fin k → Bool) (cut : E → Bool)
    (h : xorSum (fun e => f (col e) && cut e) es = true) :
    ∃ c : Fin k, countTrue (fun e => (col e == c) && cut e) es % 2 = 1 := by
  classical
  by_cases hex : ∃ c : Fin k, countTrue (fun e => (col e == c) && cut e) es % 2 = 1
  · exact hex
  · exfalso
    have hz (c : Fin k) : xorSum (fun e => (col e == c) && cut e) es = false := by
      cases hh : xorSum (fun e => (col e == c) && cut e) es
      · rfl
      · exact False.elim (hex ⟨c,(xorSum_count _ _).1 hh⟩)
    have heq : xorSum (fun e => f (col e) && cut e) es =
      xorSum (fun c => f c && xorSum (fun e => (col e == c) && cut e) es) (List.finRange k) := by
      calc
        _ = xorSum (fun e => xorSum (fun c => f c && ((col e == c) && cut e)) (List.finRange k)) es := by
          apply xorSum_congr
          intro e
          symm
          calc
            _ = xorSum (fun c => cut e && ((c == col e) && f c)) (List.finRange k) := by
              apply xorSum_congr
              intro c
              rw [show (col e == c) = (c == col e) from BEq.comm]
              cases f c <;> cases (c == col e) <;> cases cut e <;> rfl
            _ = (cut e && xorSum (fun c => (c == col e) && f c) (List.finRange k)) := xorSum_and _ _ _
            _ = (f (col e) && cut e) := by
              rw [xorSum_eq_singleton _ (List.nodup_finRange k) _ (List.mem_finRange _) f, and_comm']
        _ = xorSum (fun c => xorSum (fun e => f c && ((col e == c) && cut e)) es) (List.finRange k) := xorSum_comm _ _ _
        _ = _ := by
          apply xorSum_congr
          intro c
          exact xorSum_and _ _ _
    rw [heq] at h
    have hh : xorSum (fun c => f c && xorSum (fun e => (col e == c) && cut e) es) (List.finRange k) = false := by
      rw [xorSum_congr _ _ (fun _ => false) (fun c => by simp [hz c])]
      exact xorSum_false _
    rw [hh] at h
    contradiction

/-- A prescribed imbalance with nonzero sum across a vertex cut certifies
    odd multiplicity of some actual color on that cut. -/
theorem cut_of_lift {k : Nat} (g : Graph V E) (es : List E) (vs : List V) (hn : vs.Nodup)
    (col : E → Fin k) (f : Fin k → Bool) (b : V → Bool)
    (hb : ∀ v, boundary g es (fun e => f (col e)) v = b v)
    (h : xorSum b vs = true) :
    ∃ c : Fin k, countTrue (fun e => (col e == c) &&
      (vs.contains (g.src e) ^^ vs.contains (g.dst e))) es % 2 = 1 := by
  have h' := (boundary_cut g es vs hn (fun e => f (col e)))
  rw [xorSum_congr vs _ b hb,h] at h'
  exact coordinate_odd es col f _ h'.symm

#print axioms walk_boundary
#print axioms routing_support
#print axioms routing_boundary
#print axioms packed_three_lift
#print axioms packed_two_lift
#print axioms boundary_cut
#print axioms coordinate_odd
#print axioms cut_of_lift
end PackedLift118
