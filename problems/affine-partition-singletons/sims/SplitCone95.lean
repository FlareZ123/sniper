import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev F := Fin 13
abbrev Point := F × F × F

def sq : List F := [1,3,4,9,10,12]
def nsq : List F := [2,5,6,7,8,11]
def zero : Point := (0,0,0)
def smul (s : F) (v : Point) : Point := (s*v.1,s*v.2.1,s*v.2.2)
def dot (u v : Point) : F := u.1*v.1+u.2.1*v.2.1+u.2.2*v.2.2

-- Each ray is given by a normalized projective vector and a sign.
def rays : List (Point × Bool) :=
  nsq.flatMap (fun t => [((1,t,5),true),((1,t,9),false)]) ++
  [((1,0,5),true),((1,0,6),true),((1,0,8),true),
   ((1,0,3),false),((1,0,7),false),((1,0,11),false),((0,0,1),true)]

def punctured : List Point := rays.flatMap fun (v,e) => (if e then sq else nsq).map (fun s => smul s v)
def massCopies : List Point := [zero,zero,zero] ++ punctured
def support : List Point := zero :: punctured

theorem rayCount : rays.length = 19 := by decide
theorem massCount : massCopies.length = 117 := by decide
theorem supportCount : support.length = 115 := by decide
theorem distinctSupport : support.Nodup := by decide

-- All copies at nonzero support have multiplicity one, and the origin has
-- multiplicity three. The ordered collision sum is therefore six.
def orderedCollision : Nat := massCopies.foldl (fun n x => n + (massCopies.count x - 1)) 0

theorem collisionCount : orderedCollision = 6 := by decide

def weight (u : Point) (t : F) : Nat := massCopies.countP (fun v => dot u v == t)

def chi (x : F) : Int := if x=0 then 0 else if sq.contains x then 1 else -1

def rayWeight (a t : F) (e : Bool) : Nat :=
  if a=0 then (if t=0 then 6 else 0)
  else if t=0 then 0
  else if chi a * chi t = (if e then 1 else -1) then 1 else 0

theorem dist13 : ∀ s a b : F, s*(a+b)=s*a+s*b := by decide

theorem mulSwap13 (a s b : F) : a*(s*b)=s*(a*b) := by
  rw [← Fin.mul_assoc, Fin.mul_comm a s, Fin.mul_assoc]

theorem dotScale (u v : Point) (s : F) : dot u (smul s v) = s * dot u v := by
  change u.1*(s*v.1)+u.2.1*(s*v.2.1)+u.2.2*(s*v.2.2) = s*(u.1*v.1+u.2.1*v.2.1+u.2.2*v.2.2)
  rw [mulSwap13 u.1 s v.1, mulSwap13 u.2.1 s v.2.1, mulSwap13 u.2.2 s v.2.2, dist13, dist13]

theorem rayWeightExact : ∀ a t : F, ∀ e : Bool,
    (if e then sq else nsq).countP (fun s => s*a == t) = rayWeight a t e := by decide

def weightFast (u : Point) (t : F) : Nat :=
  (if t=0 then 3 else 0) + (rays.map fun (v,e) => rayWeight (dot u v) t e).sum

theorem weightExact (u : Point) (t : F) : weight u t = weightFast u t := by
  unfold weight massCopies punctured weightFast
  rw [List.countP_append, List.countP_flatMap]
  have hz : dot u zero = 0 := by
    change u.1*0+u.2.1*0+u.2.2*0 = 0
    have H : ∀ a : F, a*0 = 0 := by decide
    rw [H,H,H]
    decide
  have hzero : ([zero,zero,zero] : List Point).countP (fun v => dot u v == t) = (if t=0 then 3 else 0) := by
    simp only [List.countP_cons, List.countP_nil, hz]
    have H : ∀ t : F, (if (0 : F)==t then 1 else 0)+(if (0 : F)==t then 1 else 0)+(if (0 : F)==t then 1 else 0) = (if t=0 then (3 : Nat) else 0) := by decide
    -- the count expression is the same finite sum of three Booleans
    simpa only [Nat.zero_add] using H t
  rw [hzero]
  apply congrArg (fun n : Nat => (if t=0 then 3 else 0)+n)
  apply congrArg List.sum
  apply List.map_congr_left
  intro ve _
  rcases ve with ⟨v,e⟩
  simp only [Function.comp_apply, List.countP_map]
  change (if e then sq else nsq).countP (fun s => dot u (smul s v) == t) = rayWeight (dot u v) t e
  simp only [dotScale]
  exact rayWeightExact (dot u v) t e

def classRep (t : F) : F := if t=0 then 0 else if sq.contains t then 1 else 2

theorem rayWeightClass : ∀ a t : F, ∀ e : Bool,
    rayWeight a t e = rayWeight a (classRep t) e := by decide

theorem originClass : ∀ t : F, (if t=0 then (3 : Nat) else 0) = (if classRep t=0 then 3 else 0) := by decide

theorem weightClass (u : Point) (t : F) : weightFast u t = weightFast u (classRep t) := by
  unfold weightFast
  rw [← originClass t]
  apply congrArg (fun n : Nat => (if t=0 then 3 else 0)+n)
  apply congrArg List.sum
  apply List.map_congr_left
  intro ve _
  exact rayWeightClass (dot u ve.1) t ve.2

def congruent (u : Point) : Bool :=
  (weightFast u 1 % 13 == weightFast u 0 % 13) && (weightFast u 2 % 13 == weightFast u 0 % 13)

theorem classRepCases : ∀ t : F, classRep t=0 ∨ classRep t=1 ∨ classRep t=2 := by decide

theorem congruentExact (u : Point) (h : congruent u = true) (t : F) :
    weight u t % 13 = weight u 0 % 13 := by
  rw [weightExact, weightExact, weightClass u t]
  have h' : ((weightFast u 1 % 13 == weightFast u 0 % 13) && (weightFast u 2 % 13 == weightFast u 0 % 13)) = true := h
  have h1 := (Bool.and_eq_true_iff.mp h').1
  have h2 := (Bool.and_eq_true_iff.mp h').2
  rcases classRepCases t with ht | ht | ht
  · rw [ht]
  · rw [ht]; exact beq_iff_eq.mp h1
  · rw [ht]; exact beq_iff_eq.mp h2

-- Direct mass counts on every normalized projective normal, not only the
-- signed transform. The geometric rescaling to arbitrary nonzero normals is
-- analytic (every nonzero normal has a unique projective representative).
theorem chartC : ∀ a b : F, congruent (a,b,1) = true := by decide
theorem infinityC : ∀ b : F, congruent (1,b,0) = true := by decide
theorem lastC : congruent (0,1,0) = true := by decide

def secant (u : Point) : Nat := (rays.filter (fun ve => dot u ve.1 = 0)).length

theorem chartSecant : ∀ a b : F, secant (a,b,1) ≤ 7 := by decide
theorem infinitySecant : ∀ b : F, secant (1,b,0) ≤ 7 := by decide
theorem lastSecant : secant (0,1,0) ≤ 7 := by decide

#print axioms rayCount
#print axioms massCount
#print axioms supportCount
#print axioms distinctSupport
#print axioms collisionCount
#print axioms dist13
#print axioms dotScale
#print axioms rayWeightExact
#print axioms weightExact
#print axioms weightClass
#print axioms congruentExact
#print axioms chartC
#print axioms infinityC
#print axioms lastC
#print axioms chartSecant
#print axioms infinitySecant
#print axioms lastSecant
