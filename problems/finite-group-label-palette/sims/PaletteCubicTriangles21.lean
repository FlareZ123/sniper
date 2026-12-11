import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace PaletteCubicTriangles21
abbrev Ty := Fin 4
abbrev St := Fin 3

def b (t : Ty) : Bool := t.val / 2 == 1
def c (t : Ty) : Bool := t.val % 2 == 1
def rel (u v : Ty) : Ty := ⟨(if b u != b v then 2 else 0) + (if c u != c v then 1 else 0), by split <;> split <;> decide⟩
def sel (q : St) : Nat := if q.val == 0 then 0 else 1
def w0 (a : Bool) : Int := if a then 3 else 1
def alpha (a : Bool) (t : Ty) : Bool := (a != b t) != c t
def w (a : Bool) (t : Ty) : Int := w0 (alpha a t)
def corr (v : Int) (q : St) : Int := if q.val == 0 then 0 else if q.val == 1 then -v else v
def side0 (a : Bool) (q : St) : Bool := (!a) != (q.val == 2)
def side (a : Bool) (t : Ty) (q : St) : Bool := (c t != alpha a t) != (q.val == 2)
def edge (existsEdge : Bool) (q r : St) : Nat := if existsEdge then sel q * sel r else 0
def credit (existsEdge : Bool) (q r : St) (s t : Bool) : Int := if existsEdge && q.val != 0 && r.val != 0 && s == t then 1 else 0

def stats (a : Bool) (t1 t2 t3 : Ty) (e12 e13 e23 : Bool) (q0 q1 q2 q3 : St) : Int × Int × Nat × Nat :=
  let C := corr (w0 a) q0 + corr (w a t1) q1 + corr (w a t2) q2 + corr (w a t3) q3
  let s0 := side0 a q0
  let s1 := side a t1 q1
  let s2 := side a t2 q2
  let s3 := side a t3 q3
  let g := credit true q0 q1 s0 s1 + credit true q0 q2 s0 s2 + credit true q0 q3 s0 s3 + credit e12 q1 q2 s1 s2 + credit e13 q1 q3 s1 s3 + credit e23 q2 q3 s2 s3
  let z := sel q0 + sel q1 + sel q2 + sel q3
  let e := edge true q0 q1 + edge true q0 q2 + edge true q0 q3 + edge e12 q1 q2 + edge e13 q1 q3 + edge e23 q2 q3
  (C,g,z,3*z-2*e)

def slack (z D : Nat) : Int :=
  if z%2 == 1 then (if D <= 5 then 3 else 5)
  else (if D <= 4 then 2 else 4)

theorem slack_lower (z D d t : Nat) (hd : 4<=d) (hD : D<=d) (ht : 4*t<=d) (hp : d%2=z%2) :
  slack z D <= (d:Int)-2*(t:Int) := by
  unfold slack
  split <;> split <;> simp_all <;> omega

def badState (full a : Bool) (t1 t2 t3 : Ty) (e12 e13 e23 : Bool) (q0 q1 q2 q3 : St) : Bool :=
  let (C,g,z,D) := stats a t1 t2 t3 e12 e13 e23 q0 q1 q2 q3
  decide (C+2*g+slack z D<= -4 ∨ (full=true ∧ z=4 ∧ C+2*g<= -4))

def states : List St := [0,1,2]

theorem states_complete : ∀ q : St, q ∈ states := by decide
def badPhase (full a : Bool) (t1 t2 t3 : Ty) (e12 e13 e23 : Bool) : Bool :=
  states.any fun q0 => states.any fun q1 => states.any fun q2 => states.any fun q3 =>
    badState full a t1 t2 t3 e12 e13 e23 q0 q1 q2 q3

def eligible (a : Bool) (t1 t2 t3 : Ty) : Bool := decide (w0 a+w a t1+w a t2+w a t3<=8)
def badCenter (full : Bool) (t1 t2 t3 : Ty) (e12 e13 e23 : Bool) : Bool :=
  (!eligible false t1 t2 t3 || badPhase full false t1 t2 t3 e12 e13 e23) &&
  (!eligible true t1 t2 t3 || badPhase full true t1 t2 t3 e12 e13 e23)

def triTable : List (Ty × Ty × Ty) := [(0,1,1),(0,2,1),(1,0,1),(1,1,0),(1,2,0),(1,3,1),(2,0,1),(2,1,0),(3,1,1)]
def diamondTable : List (Ty × Ty × Ty) := [(0,1,1),(0,2,2),(1,0,2),(1,2,0),(2,0,1),(2,1,0),(3,1,1)]
def k4Table : List (Ty × Ty × Ty) := [(0,1,2),(0,2,1),(1,0,2),(1,1,3),(1,2,0),(1,3,1),(2,0,1),(2,1,0),(3,1,1)]

theorem tri_local : ∀ t1 t2 t3 : Ty,
  badCenter false t1 t2 t3 true false false = true → (t1,t2,t3) ∈ triTable := by decide

theorem diamond_local : ∀ t1 t2 t3 : Ty,
  badCenter false t1 t2 t3 true true false = true → (t1,t2,t3) ∈ diamondTable := by decide

theorem k4_local : ∀ t1 t2 t3 : Ty,
  badCenter true t1 t2 t3 true true true = true → (t1,t2,t3) ∈ k4Table := by decide

def T (v u w x : Ty) : Bool := triTable.contains (rel v u,rel v w,rel v x)
def Dm (v u w x : Ty) : Bool := diamondTable.contains (rel v u,rel v w,rel v x)
def K (v u w x : Ty) : Bool := k4Table.contains (rel v u,rel v w,rel v x)

-- Triangle vertices 0,u,v; exterior neighbors x,y,z respectively.
-- Three patterns are equivalent to the majority/minority color description.
theorem tri_compatible : ∀ u v x y z : Ty,
  T 0 u v x = true ∧ T u 0 v y = true ∧ T v 0 u z = true →
  (u=0 ∧ v=1 ∧ x=1 ∧ y=1 ∧ z=1) ∨
  (u=1 ∧ v=0 ∧ x=1 ∧ y=1 ∧ z=1) ∨
  (u=1 ∧ v=1 ∧ x=0 ∧ y=0 ∧ z=0) := by decide

-- Diamond: central vertices 0,u, endpoints v,w, exterior neighbors x,y.
-- The exterior neighbors may coincide; no extra independence assumed.
theorem diamond_compatible : ∀ u v w x y : Ty,
  Dm 0 u v w = true ∧ Dm u 0 v w = true ∧ T v 0 u x = true ∧ T w 0 u y = true →
  u=0 ∧ v=1 ∧ w=1 ∧ x=1 ∧ y=1 := by decide

theorem k4_impossible : ∀ u v w : Ty, ¬(K 0 u v w = true ∧ K u 0 v w = true ∧ K v 0 u w = true ∧ K w 0 u v = true) := by decide

-- Exact residual proper profile, including d and number of counted components.
def badExact (a : Bool) (t1 t2 t3 : Ty) (e12 e13 e23 : Bool) (q0 q1 q2 q3 : St) (d : Fin 9) (t : Fin 3) : Bool :=
  let (C,g,z,D) := stats a t1 t2 t3 e12 e13 e23 q0 q1 q2 q3
  decide (4<=d.val ∧ D<=d.val ∧ 4*t.val<=d.val ∧ d.val%2=z%2 ∧ C+2*g+(d.val:Int)-2*(t.val:Int)<= -4)

abbrev triple (q0 q1 q2 q3 : St) : Prop := q0=1 ∧ q1=0 ∧ q2=1 ∧ q3=1
abbrev allAdverse (q0 q1 q2 q3 : St) : Prop := q0=1 ∧ q1=1 ∧ q2=1 ∧ q3=1

theorem triangle_majority_phase0 : ∀ (q0 q1 q2 q3 : St) (d : Fin 9) (t : Fin 3),
  badExact false 0 1 1 true false false q0 q1 q2 q3 d t = true →
  (triple q0 q1 q2 q3 ∧ d.val=5 ∧ t.val=1) ∨
  (allAdverse q0 q1 q2 q3 ∧ d.val=4 ∧ t.val=1) := by decide

theorem triangle_minority_phase0 : ∀ (q0 q1 q2 q3 : St) (d : Fin 9) (t : Fin 3),
  badExact false 1 1 0 true false false q0 q1 q2 q3 d t = true →
  allAdverse q0 q1 q2 q3 ∧ d.val=4 ∧ t.val=1 := by decide

theorem diamond_central_phase0 : ∀ (q0 q1 q2 q3 : St) (d : Fin 9) (t : Fin 3),
  badExact false 0 1 1 true true false q0 q1 q2 q3 d t = true →
  triple q0 q1 q2 q3 ∧ d.val=5 ∧ t.val=1 := by decide

-- Reserve adjacency is a symmetric relation: two distinct roots are
-- adjacent here when some reserve normal meets both. A zero-reserve cut
-- is closed under this relation. A singleton Boolean cell of closed sets
-- cannot contain a root with any nonprivate reserve incidence.
abbrev Closed {V : Type} (R : V → V → Prop) (Z : V → Prop) : Prop :=
  ∀ u v, Z u → R u v → Z v

theorem closed_union {V : Type} {R : V → V → Prop} {A B : V → Prop}
    (ha : Closed R A) (hb : Closed R B) : Closed R (fun v => A v ∨ B v) := by
  intro u v h hr
  exact h.elim (fun h => Or.inl (ha u v h hr)) (fun h => Or.inr (hb u v h hr))

theorem isolated_closed_difference {V : Type} {R : V → V → Prop} {A B : V → Prop}
    (sym : ∀ u v, R u v → R v u) (ha : Closed R A) (hb : Closed R B)
    (u : V) (hu : A u) (hnot : ¬ B u)
    (single : ∀ v, A v → ¬ B v → v = u) : ∀ v, R u v → v = u := by
  intro v hr
  apply single v (ha u v hu hr)
  intro hv
  exact hnot (hb v u hv (sym u v hr))

#print axioms states_complete
#print axioms closed_union
#print axioms isolated_closed_difference
#print axioms slack_lower
#print axioms tri_local
#print axioms diamond_local
#print axioms k4_local
#print axioms tri_compatible
#print axioms diamond_compatible
#print axioms k4_impossible
#print axioms triangle_majority_phase0
#print axioms triangle_minority_phase0
#print axioms diamond_central_phase0
end PaletteCubicTriangles21
