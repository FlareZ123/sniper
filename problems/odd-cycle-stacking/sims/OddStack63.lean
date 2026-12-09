import Std

/-
Independent kernel audit of the two-mark obstruction for odd-cycle stacking.
A=2*a, so a=2^(n-2) for n>=3. All affine coefficients are integral.
-/
namespace OddStack63
set_option linter.unusedSimpArgs false

structure Aff where
  ca : Int
  cw : Int
  c0 : Int
  deriving DecidableEq, Repr

def Aff.eval (f : Aff) (a w : Int) : Int := f.ca*a + f.cw*w + f.c0
def Aff.lin (f : Aff) (a w : Int) : Int := f.ca*a + f.cw*w
def Aff.add (f g : Aff) : Aff := ⟨f.ca+g.ca,f.cw+g.cw,f.c0+g.c0⟩
def Aff.sub (f g : Aff) : Aff := ⟨f.ca-g.ca,f.cw-g.cw,f.c0-g.c0⟩
def Aff.weight (f : Aff) (ca cw : Int) : Aff := ⟨f.ca+f.cw*ca,f.cw*cw,f.c0⟩
instance : Add Aff := ⟨Aff.add⟩
instance : Sub Aff := ⟨Aff.sub⟩

@[simp] theorem eval_add (f g : Aff) (a w : Int) : (f+g).eval a w = f.eval a w+g.eval a w := by
  change (f.add g).eval a w = _
  simp [Aff.add, Aff.eval, Int.add_mul]
  omega
@[simp] theorem eval_sub (f g : Aff) (a w : Int) : (f-g).eval a w = f.eval a w-g.eval a w := by
  change (f.sub g).eval a w = _
  simp [Aff.sub, Aff.eval, Int.sub_mul]
  omega
@[simp] theorem eval_weight (f : Aff) (a w ca cw : Int) : (f.weight ca cw).eval a w = f.eval a (ca*a+cw*w) := by
  simp [Aff.weight, Aff.eval, Int.add_mul, Int.mul_add, Int.mul_assoc]
  omega

def Z : Aff := ⟨0,0,0⟩

def comb (x y : Int) : Aff := ⟨x,y,0⟩
def con (x y z : Int) : Aff := ⟨x,y,z⟩

inductive Side | L | R deriving DecidableEq, Repr
inductive Region | inner | near | top deriving DecidableEq, Repr

-- Use a finite enumeration as a proof checker, not a numerical experiment.
def Side.all : List Side := [.L,.R]
def Region.all : List Region := [.inner,.near,.top]

theorem side_mem (s : Side) : s ∈ Side.all := by cases s <;> decide

def tab (side : Side) (region : Region) (mask : Fin 4) (h : Fin 3) : Aff :=
  match mask.val, h.val with
  | 0, 0 => con 0 1 0
  | 0, 1 => con 16 (-2) 0
  | 0, _ => con 20 (-2) 0
  | 1, 0 => match region, side with
    | .top, .L => con 2 0 0
    | .top, .R => con 8 0 (-3)
    | _, .L => con 4 (-2) 0
    | _, .R => con 4 1 (-3)
  | 1, 1 => match region, side with
    | .top, .L => con 12 0 (-3)
    | .top, .R => con 6 0 0
    | _, _ => con 14 (-2) 0
  | 1, _ => match region with
    | .top => con 10 0 0
    | _ => con 18 (-2) 0
  | 2, 0 => match region, side with
    | .top, .L => con 12 0 (-3)
    | .top, .R => Z
    | _, .L => con 8 1 (-3)
    | _, .R => con 8 (-2) 0
  | 2, 1 => match region, side with
    | .top, .L => con 4 0 0
    | .top, .R => con 10 0 0
    | _, _ => con 12 (-2) 0
  | 2, _ => match region with
    | .top => con 8 0 0
    | _ => con 16 (-2) 0
  | _, 0 => match region, side with
    | .inner, _ => con 12 (-2) (-3)
    | .near, .L => con 11 0 (-3)
    | .near, .R => con 8 0 (-3)
    | .top, _ => con 10 0 (-3)
  | _, 1 => match region, side with
    | .inner, _ => con 10 (-2) 0
    | .near, _ => con 6 0 0
    | .top, .L => con 8 0 (-3)
    | .top, .R => con 8 0 0
  | _, _ => match region with
    | .inner => con 14 (-2) 0
    | .near => con 10 0 0
    | .top => con 6 0 0

-- Mask pair (i,j) may be merged only if their two marked subsets are disjoint.
def disjoint (i j : Fin 4) : Prop :=
  i.val = 0 ∨ j.val = 0 ∨ (i.val = 1 ∧ j.val = 2) ∨ (i.val = 2 ∧ j.val = 1)
instance (i j : Fin 4) : Decidable (disjoint i j) := by unfold disjoint; infer_instance

def merged (i j : Fin 4) : Fin 4 := i+j

def residue (h k : Fin 3) (seam : Bool) : Fin 3 := h+k+(if seam then 1 else 0)

inductive EdgeKind | inner | near | top | seam deriving DecidableEq, Repr

def EdgeKind.all : List EdgeKind := [.inner,.near,.top,.seam]
theorem kind_mem (e : EdgeKind) : e ∈ EdgeKind.all := by cases e <;> decide

def edgeEnds (e : EdgeKind) (s : Side) : (Side × Region × Int × Int) × (Side × Region × Int × Int) :=
  match e with
  | .inner => ((s,.inner,0,1),(s,.inner,0,2))
  | .near => ((s,.inner,1,0),(s,.near,2,0))
  | .top => ((s,.near,2,0),(s,.top,4,0))
  | .seam => ((.L,.top,4,0),(.R,.top,4,0))

def endpointTab (p : Side × Region × Int × Int) (i : Fin 4) (h : Fin 3) : Aff :=
  (tab p.1 p.2.1 i h).weight p.2.2.1 p.2.2.2

def edgeGap (e : EdgeKind) (s : Side) (rev : Bool) (i j : Fin 4) (h k : Fin 3) : Aff :=
  let (p,q) := edgeEnds e s
  let (u,v) := if rev then (q,p) else (p,q)
  (endpointTab u i h).add (endpointTab u j k) |>.sub (endpointTab v (merged i j) (residue h k (e == .seam)))

-- All affine edge inequalities, including both orientations, checked by decide.
def edgeCert : Prop := ∀ e ∈ EdgeKind.all, ∀ s ∈ Side.all, ∀ rev : Bool,
  ∀ i j : Fin 4, ∀ h k : Fin 3, disjoint i j →
  let f := edgeGap e s rev i j h k
  0 ≤ f.eval 2 1 ∧ 0 ≤ f.lin 1 0 ∧ (e = .inner → 0 ≤ f.lin 2 1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem edge_checked : edgeCert := by unfold edgeCert; decide

-- Domain decomposition: (a,w)=(2,1)+(w-1)*(2,1)+(a-2w)*(1,0).
theorem edge_domain (f : Aff) (a w : Int) (hw : 1 ≤ w) (ha : 2*w ≤ a)
    (hb : 0 ≤ f.eval 2 1) (hr : 0 ≤ f.lin 2 1) (hs : 0 ≤ f.lin 1 0) : 0 ≤ f.eval a w := by
  have e : f.eval a w = f.eval 2 1 + (w-1)*f.lin 2 1 + (a-2*w)*f.lin 1 0 := by
    simp [Aff.eval, Aff.lin, Int.mul_add, Int.add_mul, Int.sub_mul, Int.mul_sub]
    simp only [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul]
    omega
  rw [e]
  exact Int.add_nonneg (Int.add_nonneg hb (Int.mul_nonneg (by omega) hr)) (Int.mul_nonneg (by omega) hs)

theorem fixed_domain (f : Aff) (a w : Int) (ha : 2 ≤ a)
    (hw : f.cw = 0) (hb : 0 ≤ f.eval 2 1) (hs : 0 ≤ f.lin 1 0) : 0 ≤ f.eval a w := by
  have e : f.eval a w = f.eval 2 1 + (a-2)*f.lin 1 0 := by
    simp [Aff.eval, Aff.lin, hw, Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm a f.ca]
    omega
  rw [e]
  exact Int.add_nonneg hb (Int.mul_nonneg (by omega) hs)

theorem edgeGap_fixed (e : EdgeKind) (s : Side) (rev : Bool) (i j : Fin 4) (h k : Fin 3)
    (he : e ≠ .inner) : (edgeGap e s rev i j h k).cw = 0 := by
  cases e <;> cases rev <;> (try contradiction) <;>
    simp [edgeGap, edgeEnds, endpointTab, Aff.weight, Aff.add, Aff.sub] <;> rfl

theorem edge_general (e : EdgeKind) (s : Side) (rev : Bool) (i j : Fin 4) (h k : Fin 3)
    (hd : disjoint i j) (a w : Int) (ha : 2 ≤ a) (hw : 1 ≤ w) (he : e = .inner → 2*w ≤ a) :
    0 ≤ (edgeGap e s rev i j h k).eval a w := by
  have cert := edge_checked e (kind_mem e) s (side_mem s) rev i j h k hd
  by_cases z : e = .inner
  · exact edge_domain _ _ _ hw (he z) cert.1 (cert.2.2 z) cert.2.1
  · exact fixed_domain _ _ _ ha (edgeGap_fixed e s rev i j h k z) cert.1 cert.2.1

-- Terminal forest with the two marks joined or separated, plus up to two root-only trees.
def threshold (r : Fin 3) : Aff :=
  match r.val with | 0 => con 6 0 0 | 1 => con 8 0 (-3) | _ => con 10 0 (-3)

def forestTab (s : Side) (rg : Region) (m : Fin 4) (h : Fin 3) : Aff :=
  let f := tab s rg m h
  match rg with | .inner => f | .near => f.weight 2 0 | .top => f.weight 4 0

def optResidue (h : Fin 4) : Fin 3 := ⟨(h.val-1)%3, by omega⟩
def extraCost (s : Side) (rg : Region) (h : Fin 4) : Aff :=
  if h.val = 0 then Z else forestTab s rg 0 (optResidue h)

def extraRes (z : Fin 3) (h : Fin 4) : Fin 3 :=
  if h.val = 0 then 0 else z+optResidue h+optResidue h

def forestCost (s : Side) (rg : Region) (split : Bool) (h k : Fin 3) (p q : Fin 4) : Aff :=
  let f := if split then (forestTab s rg 1 h).add (forestTab s rg 2 k) else forestTab s rg 3 h
  (f.add (extraCost s rg p)).add (extraCost s rg q)

def forestRes (z : Fin 3) (split : Bool) (h k : Fin 3) (p q : Fin 4) : Fin 3 :=
  (if split then z+z+h+h+k+k else z+h+h) + extraRes z p + extraRes z q

def forestGap (s : Side) (rg : Region) (z : Fin 3) (split : Bool) (h k : Fin 3) (p q : Fin 4) : Aff :=
  (forestCost s rg split h k p q).sub (threshold (forestRes z split h k p q))

def validResidue (rg : Region) (z : Fin 3) : Prop :=
  match rg with | .inner => z ≠ 0 | .near => z = 1 | .top => z = 2
instance (rg : Region) (z : Fin 3) : Decidable (validResidue rg z) := by cases rg <;> unfold validResidue <;> infer_instance

theorem region_mem (rg : Region) : rg ∈ Region.all := by cases rg <;> decide

def forestCert : Prop := ∀ s ∈ Side.all, ∀ rg ∈ Region.all, ∀ z : Fin 3, validResidue rg z →
  ∀ split : Bool, ∀ h k : Fin 3, ∀ p q : Fin 4,
  let f := forestGap s rg z split h k p q
  0 ≤ f.eval 2 1 ∧ 0 ≤ f.lin 1 0 ∧ (rg = .inner → 0 ≤ f.eval 2 2 ∧ 0 ≤ f.lin 1 1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem forest_checked : forestCert := by unfold forestCert; decide

theorem forest_domain (f : Aff) (a w : Int) (ha : 2 ≤ a) (hw : 1 ≤ w) (hwi : w ≤ a)
    (hb : 0 ≤ f.eval 2 1) (hb2 : 0 ≤ f.eval 2 2) (hr : 0 ≤ f.lin 1 0) (hs : 0 ≤ f.lin 1 1) : 0 ≤ f.eval a w := by
  by_cases z : w = 1
  · subst w
    have e : f.eval a 1 = f.eval 2 1 + (a-2)*f.lin 1 0 := by
      simp [Aff.eval, Aff.lin, Int.sub_mul, Int.mul_sub]
      rw [Int.mul_comm a f.ca]
      omega
    rw [e]
    exact Int.add_nonneg hb (Int.mul_nonneg (by omega) hr)
  · have e : f.eval a w = f.eval 2 2 + (w-2)*f.lin 1 1 + (a-w)*f.lin 1 0 := by
      simp [Aff.eval, Aff.lin, Int.mul_add, Int.add_mul, Int.sub_mul, Int.mul_sub]
      simp only [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul]
      omega
    rw [e]
    exact Int.add_nonneg (Int.add_nonneg hb2 (Int.mul_nonneg (by omega) hs)) (Int.mul_nonneg (by omega) hr)

theorem forestGap_fixed (s : Side) (rg : Region) (z : Fin 3) (split : Bool) (h k : Fin 3) (p q : Fin 4)
    (hr : rg ≠ .inner) : (forestGap s rg z split h k p q).cw = 0 := by
  have tzero : ∀ i, (threshold i).cw = 0 := by intro i; simp [threshold, con]; split <;> rfl
  cases rg <;> (try contradiction) <;> cases split <;>
    by_cases hp : p.val = 0 <;> by_cases hq : q.val = 0 <;>
    simp [forestGap, forestCost, extraCost, forestTab, Aff.weight, Aff.add, Aff.sub, Z, tzero, hp, hq]

theorem forest_general (s : Side) (rg : Region) (z : Fin 3) (split : Bool) (h k : Fin 3) (p q : Fin 4)
    (hz : validResidue rg z) (a w : Int) (ha : 2 ≤ a) (hw : 1 ≤ w) (hwi : rg = .inner → w ≤ a) :
    0 ≤ (forestGap s rg z split h k p q).eval a w := by
  have cert := forest_checked s (side_mem s) rg (region_mem rg) z hz split h k p q
  by_cases t : rg = .inner
  · exact forest_domain _ _ _ ha hw (hwi t) cert.1 (cert.2.2 t).1 cert.2.1 (cert.2.2 t).2
  · exact fixed_domain _ _ _ ha (forestGap_fixed s rg z split h k p q t) cert.1 cert.2.1

-- Geometry of the literal (2*n+1)-cycle; n=k+3 below.
inductive Vertex (n : Nat) where
  | root : Vertex n
  | arm : Side → Fin n → Vertex n
  deriving DecidableEq, Repr

def Vertex.depth {n : Nat} : Vertex n → Nat
  | .root => 0
  | .arm _ i => i.val+1

def Vertex.side {n : Nat} : Vertex n → Side
  | .root => .L
  | .arm s _ => s

def rgn (n d : Nat) : Region := if d = n then .top else if d+1 = n then .near else .inner

def pow2 (d : Nat) : Int := (2 : Nat)^d

def half (k : Nat) : Int := pow2 (k+1)
def A (k : Nat) : Int := 2*half k

theorem pow2_succ (d : Nat) : pow2 (d+1) = 2*pow2 d := by
  unfold pow2
  rw [Int.pow_succ]
  omega

theorem pow2_pos (d : Nat) : 1 ≤ pow2 d := by
  have h : 0 < (2 : Nat)^d := Nat.pow_pos (by decide)
  unfold pow2
  omega

theorem pow2_le {d e : Nat} (h : d ≤ e) : pow2 d ≤ pow2 e := by
  have t := Nat.pow_le_pow_right (n:=2) (by decide) h
  unfold pow2
  omega

theorem half_ge (k : Nat) : 2 ≤ half k := by
  have t := pow2_le (d:=1) (e:=k+1) (by omega)
  exact t

theorem A_eq (k : Nat) : A k = pow2 (k+2) := by
  exact (pow2_succ (k+1)).symm

def boundAtDepth (k : Nat) (s : Side) (d : Nat) (m : Fin 4) (h : Fin 3) : Int :=
  (tab s (rgn (k+3) d) m h).eval (half k) (pow2 d)

def boundAt (k : Nat) (v : Vertex (k+3)) (m : Fin 4) (h : Fin 3) : Int :=
  boundAtDepth k v.side v.depth m h

theorem root_tab_cert : ∀ i : Fin 4, ∀ h : Fin 3,
    (tab .L .inner i h).ca = (tab .R .inner i h).ca ∧
    (tab .L .inner i h).cw+(tab .L .inner i h).c0 = (tab .R .inner i h).cw+(tab .R .inner i h).c0 := by decide

theorem root_bound (k : Nat) (s : Side) (m : Fin 4) (h : Fin 3) :
    boundAt k .root m h = boundAtDepth k s 0 m h := by
  cases s
  · rfl
  · have hh := root_tab_cert m h
    have hr : rgn (k+3) 0 = .inner := by simp [rgn, show 0 ≠ k+3 by omega, show 0+1 ≠ k+3 by omega]
    change boundAtDepth k .L 0 m h = boundAtDepth k .R 0 m h
    unfold boundAtDepth
    rw [hr]
    simp [Aff.eval, pow2, hh.1]
    omega

theorem edgeGap_eval (e : EdgeKind) (s : Side) (rev : Bool) (i j : Fin 4) (h l : Fin 3) (a w : Int) :
    (edgeGap e s rev i j h l).eval a w =
      let (p,q) := edgeEnds e s
      let (u,v) := if rev then (q,p) else (p,q)
      (tab u.1 u.2.1 i h).eval a (u.2.2.1*a+u.2.2.2*w) +
      (tab u.1 u.2.1 j l).eval a (u.2.2.1*a+u.2.2.2*w) -
      (tab v.1 v.2.1 (merged i j) (residue h l (e == .seam))).eval a (v.2.2.1*a+v.2.2.2*w) := by
  cases e <;> cases rev <;>
    simp only [edgeGap,edgeEnds,endpointTab,Bool.false_eq_true,ite_false,ite_true] <;>
    change ((_:Aff)+(_ : Aff)-(_ : Aff)).eval a w = _ <;>
    rw [eval_sub,eval_add,eval_weight,eval_weight,eval_weight]

@[simp] theorem inner_flag : (EdgeKind.inner == EdgeKind.seam) = false := rfl
@[simp] theorem near_flag : (EdgeKind.near == EdgeKind.seam) = false := rfl
@[simp] theorem top_flag : (EdgeKind.top == EdgeKind.seam) = false := rfl
@[simp] theorem seam_flag : (EdgeKind.seam == EdgeKind.seam) = true := rfl

theorem arm_transition (k : Nat) (s : Side) (d : Nat) (hd : d+1 ≤ k+3) (rev : Bool)
    (i j : Fin 4) (h l : Fin 3) (hm : disjoint i j) :
    let u := if rev then d+1 else d
    let v := if rev then d else d+1
    boundAtDepth k s v (merged i j) (residue h l false) ≤ boundAtDepth k s u i h+boundAtDepth k s u j l := by
  have a := half_ge k
  have w := pow2_pos d
  by_cases z : d+1 ≤ k+1
  · have b : 2*pow2 d ≤ half k := by
      rw [←pow2_succ]
      exact pow2_le z
    have t := edge_general .inner s rev i j h l hm (half k) (pow2 d) a w (by intro; exact b)
    rw [edgeGap_eval] at t
    have r0 : rgn (k+3) d = .inner := by simp [rgn, show d ≠ k+3 by omega, show d+1 ≠ k+3 by omega, show d ≠ k+2 by omega, show d ≠ k+1 by omega]
    have r1 : rgn (k+3) (d+1) = .inner := by simp [rgn, show d+1 ≠ k+3 by omega, show d+1+1 ≠ k+3 by omega, show d ≠ k+2 by omega, show d ≠ k+1 by omega]
    cases rev <;> simp [edgeEnds, boundAtDepth, r0,r1,pow2_succ, Int.mul_comm] at * <;> omega
  · by_cases z1 : d=k+1
    · subst d
      have t := edge_general .near s rev i j h l hm (half k) (pow2 (k+1)) a (pow2_pos _) (by intro h; contradiction)
      rw [edgeGap_eval] at t
      have r0 : rgn (k+3) (k+1) = .inner := by simp [rgn, show k+1 ≠ k+3 by omega, show k+1+1 ≠ k+3 by omega]
      have r1 : rgn (k+3) (k+1+1) = .near := by simp [rgn, show k+1+1 ≠ k+3 by omega, show k+1+1+1 = k+3 by omega]
      cases rev <;> simp [edgeEnds,boundAtDepth,r0,r1,pow2_succ,half,Int.mul_comm] at * <;> omega
    · have dd : d=k+2 := by omega
      subst d
      have t := edge_general .top s rev i j h l hm (half k) (pow2 (k+2)) a (pow2_pos _) (by intro h; contradiction)
      rw [edgeGap_eval] at t
      have r0 : rgn (k+3) (k+2) = .near := by simp [rgn, show k+2 ≠ k+3 by omega, show k+2+1 = k+3 by omega]
      have r1 : rgn (k+3) (k+2+1) = .top := by simp [rgn, show k+2+1 = k+3 by omega]
      have p0 : pow2 (k+2) = 2*half k := (A_eq k).symm
      have p1 : pow2 (k+2+1) = 4*half k := by rw [pow2_succ,p0]; omega
      cases rev <;> simp [edgeEnds,boundAtDepth,r0,r1,p0,p1,Int.mul_comm] at * <;> omega

theorem seam_transition (k : Nat) (rev : Bool) (i j : Fin 4) (h l : Fin 3) (hm : disjoint i j) :
    let u := if rev then Side.R else Side.L
    let v := if rev then Side.L else Side.R
    boundAtDepth k v (k+3) (merged i j) (residue h l true) ≤
      boundAtDepth k u (k+3) i h + boundAtDepth k u (k+3) j l := by
  have a := half_ge k
  have t := edge_general .seam .L rev i j h l hm (half k) 1 a (by omega) (by intro h; contradiction)
  rw [edgeGap_eval] at t
  have r : rgn (k+3) (k+3) = .top := by simp [rgn]
  have p : pow2 (k+3) = 4*half k := by
    rw [show k+3=k+2+1 by omega,pow2_succ,←A_eq]; unfold A; omega
  cases rev <;> simp [edgeEnds,boundAtDepth,r,p,Int.mul_comm] at * <;> omega

-- Directed edges, with a Boolean flag for the unique odd seam.
inductive Edge (n : Nat) : Vertex n → Vertex n → Bool → Prop where
  | rootArm (s : Side) (i : Fin n) (hi : i.val=0) : Edge n .root (.arm s i) false
  | armRoot (s : Side) (i : Fin n) (hi : i.val=0) : Edge n (.arm s i) .root false
  | up (s : Side) (i j : Fin n) (h : i.val+1=j.val) : Edge n (.arm s i) (.arm s j) false
  | down (s : Side) (i j : Fin n) (h : i.val+1=j.val) : Edge n (.arm s j) (.arm s i) false
  | seamLR (i j : Fin n) (hi : i.val+1=n) (hj : j.val+1=n) : Edge n (.arm .L i) (.arm .R j) true
  | seamRL (i j : Fin n) (hi : i.val+1=n) (hj : j.val+1=n) : Edge n (.arm .R i) (.arm .L j) true

theorem edge_transition (k : Nat) (u v : Vertex (k+3)) (e : Bool) (he : Edge (k+3) u v e)
    (i j : Fin 4) (h l : Fin 3) (hm : disjoint i j) :
    boundAt k v (merged i j) (residue h l e) ≤ boundAt k u i h + boundAt k u j l := by
  cases he with
  | rootArm s p hp =>
    rw [root_bound k s, root_bound k s]
    have t := arm_transition k s 0 (by omega) false i j h l hm
    simpa [boundAt,Vertex.depth,Vertex.side,hp] using t
  | armRoot s p hp =>
    rw [root_bound k s]
    have t := arm_transition k s 0 (by omega) true i j h l hm
    simpa [boundAt,Vertex.depth,Vertex.side,hp] using t
  | up s p q hp =>
    have t := arm_transition k s (p.val+1) (by omega) false i j h l hm
    simpa [boundAt,Vertex.depth,Vertex.side,←hp] using t
  | down s p q hp =>
    have t := arm_transition k s (p.val+1) (by omega) true i j h l hm
    simpa [boundAt,Vertex.depth,Vertex.side,←hp] using t
  | seamLR p q hp hq =>
    have t := seam_transition k false i j h l hm
    simpa [boundAt,Vertex.depth,Vertex.side,hp,hq] using t
  | seamRL p q hp hq =>
    have t := seam_transition k true i j h l hm
    simpa [boundAt,Vertex.depth,Vertex.side,hp,hq] using t

-- Explicit identification with the standard cyclic vertex indices 0,...,2n.
def vertexIndex {n : Nat} : Vertex n → Nat
  | .root => 0
  | .arm .L i => i.val+1
  | .arm .R i => 2*n-i.val

theorem index_lt {n : Nat} (v : Vertex n) : vertexIndex v < 2*n+1 := by
  cases v with
  | root => simp [vertexIndex]
  | arm s i => cases s <;> simp [vertexIndex] <;> omega

def cycleIndex {n : Nat} (v : Vertex n) : Fin (2*n+1) := ⟨vertexIndex v,index_lt v⟩

def vertexOfIndex {n : Nat} (j : Fin (2*n+1)) : Vertex n :=
  if h : j.val=0 then .root else if h' : j.val≤n then .arm .L ⟨j.val-1, by omega⟩
  else .arm .R ⟨2*n-j.val, by omega⟩

theorem cycle_left_inverse {n : Nat} (v : Vertex n) : vertexOfIndex (cycleIndex v) = v := by
  cases v with
  | root => simp [vertexOfIndex,cycleIndex,vertexIndex]
  | arm s i =>
    cases s
    · have hp : i.val+1≤n := by omega
      simp [vertexOfIndex,cycleIndex,vertexIndex,hp]
    · have hp : 2*n-i.val ≠ 0 := by omega
      have hq : ¬2*n-i.val≤n := by omega
      simp [vertexOfIndex,cycleIndex,vertexIndex,hp,hq]
      apply Fin.ext
      simp
      omega

theorem cycle_right_inverse {n : Nat} (j : Fin (2*n+1)) : cycleIndex (vertexOfIndex j) = j := by
  unfold vertexOfIndex
  split
  · apply Fin.ext; simp [cycleIndex,vertexIndex]; omega
  · split
    · apply Fin.ext; simp [cycleIndex,vertexIndex]; omega
    · apply Fin.ext; simp [cycleIndex,vertexIndex]; omega

def cycleAdj {n : Nat} (u v : Fin (2*n+1)) : Prop :=
  u.val+1=v.val ∨ v.val+1=u.val ∨ (u.val=0 ∧ v.val=2*n) ∨ (v.val=0 ∧ u.val=2*n)

theorem edge_index {n : Nat} (u v : Vertex n) (e : Bool) (h : Edge n u v e) : cycleAdj (n:=n) (cycleIndex u) (cycleIndex v) := by
  cases h with
  | rootArm s i hi => cases s <;> simp [cycleAdj,cycleIndex,vertexIndex,hi]
  | armRoot s i hi => cases s <;> simp [cycleAdj,cycleIndex,vertexIndex,hi]
  | up s i j h => cases s <;> simp [cycleAdj,cycleIndex,vertexIndex] <;> omega
  | down s i j h => cases s <;> simp [cycleAdj,cycleIndex,vertexIndex] <;> omega
  | seamLR i j hi hj => simp [cycleAdj,cycleIndex,vertexIndex]; omega
  | seamRL i j hi hj => simp [cycleAdj,cycleIndex,vertexIndex]; omega

theorem index_edge {n : Nat} (hn : 1≤n) (u v : Vertex n) (h : cycleAdj (n:=n) (cycleIndex u) (cycleIndex v)) : ∃ e, Edge n u v e := by
  cases u with
  | root =>
    cases v with
    | root => simp [cycleAdj,cycleIndex,vertexIndex] at h; omega
    | arm s i =>
      have hi : i.val=0 := by cases s <;> simp [cycleAdj,cycleIndex,vertexIndex] at h <;> omega
      exact ⟨false,.rootArm s i hi⟩
  | arm s i =>
    cases v with
    | root =>
      have hi : i.val=0 := by cases s <;> simp [cycleAdj,cycleIndex,vertexIndex] at h <;> omega
      exact ⟨false,.armRoot s i hi⟩
    | arm t j =>
      cases s <;> cases t
      · have d : i.val+1=j.val ∨ j.val+1=i.val := by simp [cycleAdj,cycleIndex,vertexIndex] at h; omega
        rcases d with d|d
        · exact ⟨false,.up .L i j d⟩
        · exact ⟨false,.down .L j i d⟩
      · have d : i.val+1=n ∧ j.val+1=n := by simp [cycleAdj,cycleIndex,vertexIndex] at h; omega
        exact ⟨true,.seamLR i j d.1 d.2⟩
      · have d : i.val+1=n ∧ j.val+1=n := by simp [cycleAdj,cycleIndex,vertexIndex] at h; omega
        exact ⟨true,.seamRL i j d.1 d.2⟩
      · have d : i.val+1=j.val ∨ j.val+1=i.val := by simp [cycleAdj,cycleIndex,vertexIndex] at h; omega
        rcases d with d|d
        · exact ⟨false,.up .R i j d⟩
        · exact ⟨false,.down .R j i d⟩

-- Work modulo three in the literal finite additive group.
def mod3 (x : Int) : Fin 3 := ⟨(x%3).toNat, by have p := Int.emod_nonneg x (by decide : (3:Int) ≠ 0); have q := Int.emod_lt_of_pos x (by decide : 0 < (3:Int)); omega⟩

theorem mod3_val (x : Int) : ((mod3 x).val : Int) = x%3 := by
  change ((x%3).toNat : Int) = x%3
  exact Int.toNat_of_nonneg (Int.emod_nonneg x (by decide))

@[simp] theorem mod3_zero : mod3 0=0 := by decide
@[simp] theorem mod3_one : mod3 1=1 := by decide
@[simp] theorem mod3_two : mod3 2=2 := by decide

theorem mod3_add (x y : Int) : mod3 (x+y) = mod3 x+mod3 y := by
  apply Fin.ext
  have px := mod3_val x
  have py := mod3_val y
  have pxy := mod3_val (x+y)
  simp only [Fin.val_add]
  omega

theorem fin_add_assoc (a b c : Fin 3) : a+b+c = a+(b+c) := by apply Fin.ext; simp only [Fin.val_add]; omega

theorem fin_add_comm (a b : Fin 3) : a+b=b+a := by apply Fin.ext; simp only [Fin.val_add]; omega

theorem pow2_mod (d : Nat) : pow2 d%3 = 1 ∨ pow2 d%3=2 := by
  induction d with
  | zero => decide
  | succ d ih => rw [pow2_succ]; omega

theorem A_mod (k : Nat) : A k%3=1 ∨ A k%3=2 := by rw [A_eq]; exact pow2_mod _

theorem A_square (k : Nat) : A k*A k%3=1 := by
  rw [Int.mul_emod]
  rcases A_mod k with h|h <;> rw [h] <;> decide

def zDepth (k d : Nat) : Fin 3 := mod3 (A k*pow2 d)
def zAt (k : Nat) (v : Vertex (k+3)) : Fin 3 := zDepth k v.depth

theorem zDepth_succ (k d : Nat) : zDepth k (d+1) = zDepth k d+zDepth k d := by
  unfold zDepth
  rw [pow2_succ]
  have t : A k*(2*pow2 d)=A k*pow2 d+A k*pow2 d := by rw [show 2*pow2 d=pow2 d+pow2 d by omega, Int.mul_add]
  rw [t,mod3_add]

theorem zDepth_nonzero (k d : Nat) : zDepth k d ≠ 0 := by
  intro h
  have t := mod3_val (A k*pow2 d)
  change ((zDepth k d).val:Int) = _ at t
  rw [h] at t
  rw [Int.mul_emod] at t
  rcases A_mod k with ha|ha <;> rcases pow2_mod d with hw|hw <;> rw [ha,hw] at t <;> contradiction

theorem zDepth_near (k : Nat) : zDepth k (k+2)=1 := by
  apply Fin.ext
  have t := mod3_val (A k*pow2 (k+2))
  change ((zDepth k (k+2)).val:Int)=A k*pow2 (k+2)%3 at t
  rw [←A_eq,A_square] at t
  omega

theorem zDepth_top (k : Nat) : zDepth k (k+3)=2 := by
  rw [show k+3=k+2+1 by omega,zDepth_succ,zDepth_near]
  decide

theorem zDoubleDouble (z : Fin 3) : z+z+(z+z)=z := by apply Fin.ext; simp only [Fin.val_add]; omega

theorem edge_z (k : Nat) (u v : Vertex (k+3)) (e : Bool) (he : Edge (k+3) u v e) :
    if e then zAt k u=2 ∧ zAt k v=2 else zAt k v=zAt k u+zAt k u := by
  cases he with
  | rootArm s i hi => simp [zAt,Vertex.depth,hi,zDepth_succ]
  | armRoot s i hi => simp [zAt,Vertex.depth,hi,zDepth_succ,zDoubleDouble]
  | up s i j h => simp [zAt,Vertex.depth,←h,zDepth_succ]
  | down s i j h => simp [zAt,Vertex.depth,←h,zDepth_succ,zDoubleDouble]
  | seamLR i j hi hj => simp [zAt,Vertex.depth,hi,hj,zDepth_top]
  | seamRL i j hi hj => simp [zAt,Vertex.depth,hi,hj,zDepth_top]

theorem depth_le {n : Nat} (v : Vertex n) : v.depth≤n := by cases v <;> simp [Vertex.depth] <;> omega

theorem rgn_inner_depth (k d : Nat) (hd : d≤k+3) (h : rgn (k+3) d = .inner) : d≤k+1 := by
  unfold rgn at h
  by_cases t : d=k+3
  · simp [t] at h
  · by_cases s : d+1=k+3
    · simp [t,s] at h
    · omega

theorem rgn_near_depth (k d : Nat) (h : rgn (k+3) d = .near) : d=k+2 := by
  unfold rgn at h
  by_cases t : d=k+3
  · simp [t] at h
  · by_cases s : d+1=k+3
    · omega
    · simp [t,s] at h; exact h

theorem rgn_top_depth (k d : Nat) (h : rgn (k+3) d = .top) : d=k+3 := by
  unfold rgn at h
  by_cases t : d=k+3
  · exact t
  · by_cases s : d=k+2 <;> simp [t,s] at h

theorem z_valid (k : Nat) (v : Vertex (k+3)) : validResidue (rgn (k+3) v.depth) (zAt k v) := by
  cases h : rgn (k+3) v.depth with
  | inner => exact zDepth_nonzero k v.depth
  | near => unfold validResidue zAt; rw [rgn_near_depth _ _ h,zDepth_near]
  | top => unfold validResidue zAt; rw [rgn_top_depth _ _ h,zDepth_top]

theorem forestTab_matches (k : Nat) (v : Vertex (k+3)) (m : Fin 4) (h : Fin 3) :
    (forestTab v.side (rgn (k+3) v.depth) m h).eval (half k) (pow2 v.depth) = boundAt k v m h := by
  cases r : rgn (k+3) v.depth with
  | inner => simp [forestTab,boundAt,boundAtDepth,r]
  | near =>
    have w : pow2 v.depth=2*half k := by rw [rgn_near_depth _ _ r,←A_eq]; rfl
    simp [forestTab,boundAt,boundAtDepth,r,w]
  | top =>
    have w : pow2 v.depth=4*half k := by rw [rgn_top_depth _ _ r,show k+3=k+2+1 by omega,pow2_succ,←A_eq]; unfold A; omega
    simp [forestTab,boundAt,boundAtDepth,r,w]

-- Token-level invariant: a token represents the ancestry of one current pebble.
def bitA (m : Fin 4) : Nat := m.val%2
def bitB (m : Fin 4) : Nat := m.val/2

theorem mask_bits (m : Fin 4) : m.val=bitA m+2*bitB m := by unfold bitA bitB; omega

theorem bit_disjoint : ∀ i j : Fin 4, bitA i+bitA j≤1 → bitB i+bitB j≤1 → disjoint i j := by decide

theorem merged_bits : ∀ i j : Fin 4, disjoint i j →
    bitA (merged i j)=bitA i+bitA j ∧ bitB (merged i j)=bitB i+bitB j ∧ (merged i j).val=i.val+j.val := by decide

def maskRes (m : Fin 4) : Fin 3 := mod3 m.val

theorem merge_maskRes (i j : Fin 4) (h : disjoint i j) : maskRes (merged i j)=maskRes i+maskRes j := by
  unfold maskRes
  rw [(merged_bits i j h).2.2]
  change mod3 ((i.val+j.val:Nat):Int)=_
  rw [Int.natCast_add,mod3_add]

theorem merge_residues (a b mi mj zu zv h l : Fin 3) (e : Bool)
    (ha : a+mi=zu+h+h) (hb : b+mj=zu+l+l)
    (hz : if e then zu=2 ∧ zv=2 else zv=zu+zu) :
    a+b+(mi+mj)=zv+residue h l e+residue h l e := by
  apply Fin.ext
  have p := congrArg Fin.val ha
  have q := congrArg Fin.val hb
  cases e
  · have z := congrArg Fin.val hz
    simp only [Fin.val_add, residue, Bool.false_eq_true, ite_false, Fin.val_zero] at p q z ⊢
    omega
  · obtain ⟨hzu,hzv⟩ := hz
    simp only [hzu,hzv,Fin.val_add,residue,ite_true,Fin.val_one] at p q ⊢
    omega

structure Token (k : Nat) where
  pos : Vertex (k+3)
  mass : Int
  mask : Fin 4
  h : Fin 3
  deriving DecidableEq, Repr

def Token.good {k : Nat} (t : Token k) : Prop :=
  0≤t.mass ∧ boundAt k t.pos t.mask t.h≤t.mass ∧
  mod3 (A k*t.mass)+maskRes t.mask=zAt k t.pos+t.h+t.h

def mergeToken {k : Nat} (v : Vertex (k+3)) (e : Bool) (x y : Token k) : Token k :=
  ⟨v,x.mass+y.mass,merged x.mask y.mask,residue x.h y.h e⟩

theorem merge_good {k : Nat} (x y : Token k) (v : Vertex (k+3)) (e : Bool)
    (hx : x.good) (hy : y.good) (hp : x.pos=y.pos) (he : Edge (k+3) x.pos v e)
    (hd : disjoint x.mask y.mask) : (mergeToken v e x y).good := by
  rcases hx with ⟨hxn,hxb,hxr⟩
  rcases hy with ⟨hyn,hyb,hyr⟩
  have t := edge_transition k x.pos v e he x.mask y.mask x.h y.h hd
  rw [←hp] at hyb hyr
  change 0≤x.mass+y.mass ∧ boundAt k v (merged x.mask y.mask) (residue x.h y.h e)≤x.mass+y.mass ∧
    mod3 (A k*(x.mass+y.mass))+maskRes (merged x.mask y.mask)=zAt k v+residue x.h y.h e+residue x.h y.h e
  refine ⟨by omega,by omega,?_⟩
  rw [Int.mul_add,mod3_add,merge_maskRes _ _ hd]
  exact merge_residues _ _ _ _ _ _ _ _ e hxr hyr (edge_z k x.pos v e he)

-- Compression of arbitrary unmarked terminal pebbles: all reductions retain
-- a submultiset of the previous three codes and preserve the residue.
def code (h : Fin 3) : Fin 4 := ⟨h.val+1,by omega⟩
theorem code_ne_zero (h : Fin 3) : (code h).val≠0 := by simp [code]
theorem code_not_zero (h : Fin 3) : code h≠0 := by intro z; exact code_ne_zero h (congrArg Fin.val z)
theorem code_residue (h : Fin 3) : optResidue (code h)=h := by apply Fin.ext; simp [code,optResidue]

def reductions (h p q : Fin 4) : List (Fin 4 × Fin 4) := [(0,0),(h,0),(p,0),(q,0),(h,p),(h,q),(p,q)]

theorem reduction_checked : ∀ z : Fin 3, ∀ h p q : Fin 4,
    ∃ t ∈ reductions h p q, extraRes z t.1+extraRes z t.2=extraRes z h+extraRes z p+extraRes z q := by decide

theorem reduction_cost (C : Fin 4→Int) (hn : ∀ i, 0≤C i) (h0 : C 0=0)
    (h p q : Fin 4) (t : Fin 4×Fin 4) (ht : t∈reductions h p q) :
    C t.1+C t.2≤C h+C p+C q := by
  have hh := hn h; have hp := hn p; have hq := hn q
  simp [reductions] at ht
  rcases ht with ht|ht|ht|ht|ht|ht|ht <;> subst t <;> simp [h0] <;> omega

def extraC (k : Nat) (v : Vertex (k+3)) (i : Fin 4) : Int :=
  (extraCost v.side (rgn (k+3) v.depth) i).eval (half k) (pow2 v.depth)

theorem extraC_zero (k : Nat) (v : Vertex (k+3)) : extraC k v 0=0 := by simp [extraC,extraCost,Z,Aff.eval]

theorem extraC_code (k : Nat) (v : Vertex (k+3)) (h : Fin 3) : extraC k v (code h)=boundAt k v 0 h := by
  simp [extraC,extraCost,code_ne_zero,code_not_zero,code_residue,forestTab_matches]

theorem extraRes_code (z h : Fin 3) : extraRes z (code h)=z+h+h := by simp [extraRes,code_ne_zero,code_not_zero,code_residue]

theorem tab0_cert : ∀ s ∈ Side.all, ∀ rg ∈ Region.all, ∀ h : Fin 3,
    tab s rg 0 h = (if h=0 then con 0 1 0 else if h=1 then con 16 (-2) 0 else con 20 (-2) 0) := by decide

theorem bound0_nonneg (k : Nat) (v : Vertex (k+3)) (h : Fin 3) : 0≤boundAt k v 0 h := by
  have hp := pow2_pos v.depth
  have hm := half_ge k
  have hw : pow2 v.depth≤4*half k := by
    have hh := pow2_le (depth_le v)
    have tt : pow2 (k+3)=4*half k := by rw [show k+3=k+2+1 by omega,pow2_succ,←A_eq]; unfold A; omega
    omega
  unfold boundAt boundAtDepth
  rw [tab0_cert _ (side_mem _) _ (region_mem _)]
  by_cases z : h=0
  · simp [z,con,Aff.eval]; omega
  · by_cases z1 : h=1 <;> simp [z,z1,con,Aff.eval] <;> omega

theorem extraC_nonneg (k : Nat) (v : Vertex (k+3)) (i : Fin 4) : 0≤extraC k v i := by
  by_cases z : i.val=0
  · have h : i=0 := Fin.ext z
    rw [h,extraC_zero]; omega
  · simp [extraC,extraCost,z,forestTab_matches]
    exact bound0_nonneg k v _

def massSum {k : Nat} (l : List (Token k)) : Int := (l.map Token.mass).sum
def sumA {k : Nat} (l : List (Token k)) : Nat := (l.map (fun x => bitA x.mask)).sum
def sumB {k : Nat} (l : List (Token k)) : Nat := (l.map (fun x => bitB x.mask)).sum
def maskSum {k : Nat} (l : List (Token k)) : Int := (l.map (fun x => (x.mask.val:Int))).sum

def resSum {k : Nat} (l : List (Token k)) : Fin 3 :=
  l.foldr (fun x s => zAt k x.pos+x.h+x.h+s) 0

theorem compress_extras {k : Nat} (v : Vertex (k+3)) (l : List (Token k))
    (hv : ∀ x∈l, x.pos=v) (hm : ∀ x∈l, x.mask=0) (hg : ∀ x∈l, x.good) :
    ∃ p q : Fin 4, extraRes (zAt k v) p+extraRes (zAt k v) q=resSum l ∧
      extraC k v p+extraC k v q≤massSum l := by
  induction l with
  | nil => exact ⟨0,0,by simp [extraRes,resSum],by simp [extraC_zero,massSum]⟩
  | cons x l ih =>
    obtain ⟨p,q,hr,hc⟩ := ih (fun y hy => hv y (List.mem_cons_of_mem _ hy))
      (fun y hy => hm y (List.mem_cons_of_mem _ hy)) (fun y hy => hg y (List.mem_cons_of_mem _ hy))
    obtain ⟨t,ht,htres⟩ := reduction_checked (zAt k v) (code x.h) p q
    have htc := reduction_cost (extraC k v) (extraC_nonneg k v) (extraC_zero k v) (code x.h) p q t ht
    have hxb := (hg x (by simp)).2.1
    have hxv := hv x (by simp)
    have hxm := hm x (by simp)
    rw [hxv,hxm] at hxb
    refine ⟨t.1,t.2,?_,?_⟩
    · rw [htres,extraRes_code,fin_add_assoc,hr]
      simp [resSum,hxv]
    · rw [extraC_code] at htc
      simp [massSum] at hc ⊢
      omega

@[simp] theorem massSum_cons {k : Nat} (x : Token k) (l : List (Token k)) : massSum (x::l)=x.mass+massSum l := rfl
@[simp] theorem sumA_cons {k : Nat} (x : Token k) (l : List (Token k)) : sumA (x::l)=bitA x.mask+sumA l := rfl
@[simp] theorem sumB_cons {k : Nat} (x : Token k) (l : List (Token k)) : sumB (x::l)=bitB x.mask+sumB l := rfl
@[simp] theorem maskSum_cons {k : Nat} (x : Token k) (l : List (Token k)) : maskSum (x::l)=(x.mask.val:Int)+maskSum l := rfl
@[simp] theorem resSum_cons {k : Nat} (x : Token k) (l : List (Token k)) : resSum (x::l)=zAt k x.pos+x.h+x.h+resSum l := rfl

theorem int_sum_perm {l r : List Int} (p : l.Perm r) : l.sum=r.sum := by induction p <;> (try simp only [List.sum_cons] at *) <;> omega

theorem nat_sum_perm {l r : List Nat} (p : l.Perm r) : l.sum=r.sum := by induction p <;> (try simp only [List.sum_cons] at *) <;> omega

theorem mass_perm {k : Nat} {l r : List (Token k)} (p : l.Perm r) : massSum l=massSum r := int_sum_perm (p.map Token.mass)
theorem sumA_perm {k : Nat} {l r : List (Token k)} (p : l.Perm r) : sumA l=sumA r := nat_sum_perm (p.map _)
theorem sumB_perm {k : Nat} {l r : List (Token k)} (p : l.Perm r) : sumB l=sumB r := nat_sum_perm (p.map _)

theorem maskSum_bits {k : Nat} (l : List (Token k)) : maskSum l=(sumA l:Int)+2*(sumB l:Int) := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    have hb := mask_bits x.mask
    simp only [maskSum_cons,sumA_cons,sumB_cons,Int.natCast_add]
    omega

theorem sum_congruence {k : Nat} (l : List (Token k)) (hg : ∀ x∈l, x.good) :
    mod3 (A k*massSum l)+mod3 (maskSum l)=resSum l := by
  induction l with
  | nil => simp [massSum,maskSum,resSum,mod3]
  | cons x l ih =>
    have h := ih (fun y hy => hg y (List.mem_cons_of_mem _ hy))
    have p := (hg x (by simp)).2.2
    simp only [massSum_cons,maskSum_cons,resSum_cons,Int.mul_add,mod3_add]
    change mod3 (A k*x.mass)+mod3 (A k*massSum l)+(maskRes x.mask+mod3 (maskSum l)) = _
    apply Fin.ext
    have hp := congrArg Fin.val p
    have hh := congrArg Fin.val h
    simp only [Fin.val_add] at hp hh ⊢
    omega

structure Valid {k : Nat} (m : Int) (l : List (Token k)) : Prop where
  good : ∀ x∈l, x.good
  mass : massSum l=m
  a : sumA l=1
  b : sumB l=1

theorem valid_perm {k : Nat} {m : Int} {l r : List (Token k)} (h : Valid m l) (p : l.Perm r) : Valid m r := by
  exact ⟨fun x hx=>h.good x (p.mem_iff.mpr hx),(mass_perm p).symm.trans h.mass,(sumA_perm p).symm.trans h.a,(sumB_perm p).symm.trans h.b⟩

theorem valid_res {k : Nat} {m : Int} {l : List (Token k)} (h : Valid m l) :
    mod3 (A k*m)=resSum l := by
  have t := sum_congruence l h.good
  rw [h.mass,maskSum_bits,h.a,h.b] at t
  change mod3 (A k*m)+0=resSum l at t
  simpa using t

theorem member_le_sum {α : Type} (f : α→Nat) (l : List α) (x : α) (hx : x∈l) : f x≤(l.map f).sum := by
  induction l with
  | nil => simp at hx
  | cons y l ih =>
    simp only [List.mem_cons] at hx
    rcases hx with rfl|hx
    · simp
    · have h := ih hx; simp; omega

theorem find_sum_one {α : Type} (f : α→Nat) (l : List α) (h : (l.map f).sum=1) : ∃ x∈l, f x=1 := by
  induction l with
  | nil => simp at h
  | cons x l ih =>
    simp at h
    by_cases q : f x=1
    · exact ⟨x,by simp,q⟩
    · obtain ⟨y,hy,hy1⟩ := ih (by omega)
      exact ⟨y,by simp [hy],hy1⟩

theorem zero_masks {k : Nat} (l : List (Token k)) (ha : sumA l=0) (hb : sumB l=0) : ∀ x∈l, x.mask=0 := by
  intro x hx
  have a := member_le_sum (fun t : Token k => bitA t.mask) l x hx
  have b := member_le_sum (fun t : Token k => bitB t.mask) l x hx
  change bitA x.mask≤sumA l at a
  change bitB x.mask≤sumB l at b
  apply Fin.ext
  have h := mask_bits x.mask
  omega

theorem marked_decompose {k : Nat} (l : List (Token k)) (ha : sumA l=1) (hb : sumB l=1) :
    (∃ x r, l.Perm (x::r) ∧ x.mask=3 ∧ ∀ t∈r, t.mask=0) ∨
    (∃ x y r, l.Perm (x::y::r) ∧ x.mask=1 ∧ y.mask=2 ∧ ∀ t∈r, t.mask=0) := by
  obtain ⟨x,hx,hxa⟩ := find_sum_one (fun t : Token k=>bitA t.mask) l ha
  let r := l.erase x
  have p : l.Perm (x::r) := List.perm_cons_erase hx
  have pa := sumA_perm p; have pb := sumB_perm p
  simp only [sumA_cons,sumB_cons] at pa pb
  have hma : x.mask=1 ∨ x.mask=3 := by
    have q : x.mask.val%2=1 := hxa
    have z : x.mask.val=1 ∨ x.mask.val=3 := by omega
    rcases z with z|z
    · exact Or.inl (Fin.ext z)
    · exact Or.inr (Fin.ext z)
  rcases hma with hma|hma
  · have ar : sumA r=0 := by omega
    have br : sumB r=1 := by rw [hma] at pb; change sumB l=0+sumB r at pb; omega
    obtain ⟨y,hy,hyb⟩ := find_sum_one (fun t : Token k=>bitB t.mask) r br
    let r' := r.erase y
    have p' : r.Perm (y::r') := List.perm_cons_erase hy
    have pa' := sumA_perm p'; have pb' := sumB_perm p'
    simp only [sumA_cons,sumB_cons] at pa' pb'
    have hmy : y.mask=2 := by
      apply Fin.ext
      have z := mask_bits y.mask
      omega
    exact Or.inr ⟨x,y,r',p.trans (p'.cons x),hma,hmy,zero_masks r' (by omega) (by omega)⟩
  · have ar : sumA r=0 := by omega
    have br : sumB r=0 := by rw [hma] at pb; change sumB l=1+sumB r at pb; omega
    exact Or.inl ⟨x,r,p,hma,zero_masks r ar br⟩

@[simp] theorem eval_add' (f g : Aff) (a w : Int) : (f.add g).eval a w=f.eval a w+g.eval a w := eval_add f g a w
@[simp] theorem eval_sub' (f g : Aff) (a w : Int) : (f.sub g).eval a w=f.eval a w-g.eval a w := eval_sub f g a w

def thresholdAt (k : Nat) (r : Fin 3) : Int := (threshold r).eval (half k) 1

theorem threshold_eval (k : Nat) (r : Fin 3) (w : Int) : (threshold r).eval (half k) w=thresholdAt k r := by
  unfold thresholdAt threshold
  split <;> simp [con,Aff.eval]

theorem terminal_certificate (k : Nat) (v : Vertex (k+3)) (split : Bool) (h l : Fin 3) (p q : Fin 4) :
    thresholdAt k (forestRes (zAt k v) split h l p q) ≤
      (if split then boundAt k v 1 h+boundAt k v 2 l else boundAt k v 3 h)+extraC k v p+extraC k v q := by
  have c := forest_general v.side (rgn (k+3) v.depth) (zAt k v) split h l p q (z_valid k v) (half k) (pow2 v.depth)
    (half_ge k) (pow2_pos _) (fun hr=>pow2_le (rgn_inner_depth k _ (depth_le v) hr))
  cases split <;> simp [forestGap,forestCost,forestTab_matches,threshold_eval,extraC] at c ⊢ <;> omega

theorem terminal_bound {k : Nat} {m : Int} (v : Vertex (k+3)) (l : List (Token k)) (hv : Valid m l)
    (hs : ∀ t∈l, t.pos=v) : thresholdAt k (mod3 (A k*m))≤m := by
  rcases marked_decompose l hv.a hv.b with ⟨x,r,p,hx,hr⟩|⟨x,y,r,p,hx,hy,hr⟩
  · have vv := valid_perm hv p
    have ps : ∀ t∈x::r, t.pos=v := fun t ht=>hs t (p.mem_iff.mpr ht)
    have xs := ps x (by simp)
    obtain ⟨i,j,hres,hcost⟩ := compress_extras v r (fun t ht=>ps t (by simp [ht])) hr (fun t ht=>vv.good t (by simp [ht]))
    have hxb := (vv.good x (by simp)).2.1
    rw [xs,hx] at hxb
    have hmass := vv.mass
    simp only [massSum_cons] at hmass
    have vr := valid_res vv
    simp only [resSum_cons,xs] at vr
    have cert := terminal_certificate k v false x.h 0 i j
    have rr : forestRes (zAt k v) false x.h 0 i j=mod3 (A k*m) := by
      unfold forestRes
      simp only [Bool.false_eq_true,ite_false]
      rw [fin_add_assoc,hres,←vr]
    rw [rr] at cert
    simp at cert
    omega
  · have vv := valid_perm hv p
    have ps : ∀ t∈x::y::r, t.pos=v := fun t ht=>hs t (p.mem_iff.mpr ht)
    have xs := ps x (by simp)
    have ys := ps y (by simp)
    obtain ⟨i,j,hres,hcost⟩ := compress_extras v r (fun t ht=>ps t (by simp [ht])) hr (fun t ht=>vv.good t (by simp [ht]))
    have hxb := (vv.good x (by simp)).2.1
    have hyb := (vv.good y (by simp)).2.1
    rw [xs,hx] at hxb; rw [ys,hy] at hyb
    have hmass := vv.mass
    simp only [massSum_cons] at hmass
    have vr := valid_res vv
    simp only [resSum_cons,xs,ys] at vr
    have cert := terminal_certificate k v true x.h y.h i j
    have rr : forestRes (zAt k v) true x.h y.h i j=mod3 (A k*m) := by
      unfold forestRes
      simp only [ite_true]
      apply Fin.ext
      have r1 := congrArg Fin.val hres
      have r2 := congrArg Fin.val vr
      simp only [Fin.val_add] at r1 r2 ⊢
      omega
    rw [rr] at cert
    simp at cert
    omega

-- Literal unlabeled configurations and legal pebbling moves.
def Configuration (n : Nat) := Vertex n → Nat

def CountStep {n : Nat} (c d : Configuration n) : Prop :=
  ∃ u v e, Edge n u v e ∧ 2≤c u ∧
    ∀ x, d x = if x=u then c x-2 else if x=v then c x+1 else c x

inductive Reach {n : Nat} : Configuration n → Configuration n → Prop where
  | refl (c) : Reach c c
  | tail {c d f} : Reach c d → CountStep d f → Reach c f

def Stacked {n : Nat} (c : Configuration n) : Prop := ∃ v, 0<c v ∧ ∀ u, u≠v → c u=0

def tokenCount {k : Nat} (l : List (Token k)) (v : Vertex (k+3)) : Nat := (l.map Token.pos).count v

theorem tokenCount_perm {k : Nat} {l r : List (Token k)} (p : l.Perm r) (v : Vertex (k+3)) : tokenCount l v=tokenCount r v := (p.map Token.pos).count_eq v

theorem tokenCount_cons {k : Nat} (t : Token k) (l : List (Token k)) (v : Vertex (k+3)) :
    tokenCount (t::l) v = tokenCount l v+(if t.pos=v then 1 else 0) := by
  unfold tokenCount
  simp [List.count_cons]

theorem edge_ne {n : Nat} (u v : Vertex n) (e : Bool) (h : Edge n u v e) : u≠v := by
  intro q; subst v
  have t := edge_index u u e h
  have hn : 0<n := by cases h <;> omega
  unfold cycleAdj at t
  omega

theorem extract_token {k : Nat} (l : List (Token k)) (u : Vertex (k+3)) (hu : 0<tokenCount l u) :
    ∃ x r, l.Perm (x::r) ∧ x.pos=u := by
  have h := List.count_pos_iff.mp hu
  obtain ⟨x,hx,hxu⟩ := List.mem_map.mp h
  exact ⟨x,l.erase x,List.perm_cons_erase hx,hxu⟩

theorem count_step_valid {k : Nat} {m : Int} {c d : Configuration (k+3)} (h : CountStep c d)
    (l : List (Token k)) (hl : Valid m l) (hc : ∀ u, c u=tokenCount l u) :
    ∃ l', Valid m l' ∧ ∀ u, d u=tokenCount l' u := by
  obtain ⟨u,v,e,he,hu,hd⟩ := h
  have huv := edge_ne u v e he
  have hcu := hc u
  obtain ⟨x,r,p,hxu⟩ := extract_token l u (by omega)
  have t := tokenCount_perm p u
  rw [tokenCount_cons,hxu] at t
  simp at t
  obtain ⟨y,r',q,hyu⟩ := extract_token r u (by omega)
  let p' := p.trans (q.cons x)
  have vl := valid_perm hl p'
  have ha := vl.a; have hb := vl.b; have hm := vl.mass
  simp only [sumA_cons,sumB_cons,massSum_cons] at ha hb hm
  have dis := bit_disjoint x.mask y.mask (by omega) (by omega)
  let z := mergeToken v e x y
  have zg : z.good := merge_good x y v e (vl.good x (by simp)) (vl.good y (by simp)) (hxu.trans hyu.symm) (by rw [hxu]; exact he) dis
  have bb := merged_bits x.mask y.mask dis
  refine ⟨z::r',⟨?_,?_,?_,?_⟩,?_⟩
  · intro w hw
    simp only [List.mem_cons] at hw
    rcases hw with rfl|hw
    · exact zg
    · exact vl.good w (by simp [hw])
  · change x.mass+y.mass+massSum r'=m
    omega
  · change bitA (merged x.mask y.mask)+sumA r'=1
    omega
  · change bitB (merged x.mask y.mask)+sumB r'=1
    omega
  · intro w
    have H := tokenCount_perm p' w
    simp only [tokenCount_cons,hxu,hyu] at H
    rw [hd,hc]
    simp only [tokenCount_cons]
    change (if w=u then tokenCount l w-2 else if w=v then tokenCount l w+1 else tokenCount l w)=
      tokenCount r' w+(if v=w then 1 else 0)
    by_cases wu : w=u
    · subst w; simp [huv,Ne.symm huv] at H ⊢; omega
    · by_cases wv : w=v
      · subst w; simp [wu,huv,Ne.symm huv] at H ⊢; omega
      · simp [wu,wv,Ne.symm wu,Ne.symm wv] at H ⊢; omega

theorem reach_valid {k : Nat} {m : Int} {c d : Configuration (k+3)} (h : Reach c d)
    (l : List (Token k)) (hl : Valid m l) (hc : ∀ u, c u=tokenCount l u) :
    ∃ l', Valid m l' ∧ ∀ u, d u=tokenCount l' u := by
  induction h with
  | refl => exact ⟨l,hl,hc⟩
  | tail r s ih =>
    obtain ⟨l',hl',hc'⟩ := ih
    exact count_step_valid s l' hl' hc'

theorem stacked_tokens {k : Nat} {m : Int} {c : Configuration (k+3)} (h : Stacked c)
    (l : List (Token k)) (hl : Valid m l) (hc : ∀ u, c u=tokenCount l u) : thresholdAt k (mod3 (A k*m))≤m := by
  obtain ⟨v,hv,hs⟩ := h
  apply terminal_bound v l hl
  intro t ht
  by_cases hn : t.pos=v
  · exact hn
  · have q : t.pos ∈ l.map Token.pos := List.mem_map.mpr ⟨t,ht,rfl⟩
    have p := List.count_pos_iff.mpr q
    have r := hs t.pos hn
    have j := hc t.pos
    unfold tokenCount at j
    omega

-- The two marked pebbles are at cyclic indices n-1 and n+1.
def leftMark (k : Nat) : Vertex (k+3) := .arm .L ⟨k+1,by omega⟩
def rightMark (k : Nat) : Vertex (k+3) := .arm .R ⟨k+2,by omega⟩
def rootToken (k : Nat) : Token k := ⟨.root,1,0,0⟩
def leftToken (k : Nat) : Token k := ⟨leftMark k,0,1,0⟩
def rightToken (k : Nat) : Token k := ⟨rightMark k,0,2,0⟩

theorem root_good (k : Nat) : (rootToken k).good := by
  change 0≤(1:Int) ∧ boundAt k .root 0 0≤1 ∧ mod3 (A k*1)+maskRes 0=zAt k .root+0+0
  have r : rgn (k+3) 0=.inner := by simp [rgn]
  have b : boundAt k .root 0 0=1 := by
    change (tab .L (rgn (k+3) 0) 0 0).eval (half k) (pow2 0)=1
    rw [r]
    change (con 0 1 0).eval (half k) (pow2 0)=1
    simp [con,Aff.eval,pow2]
  simp [b,maskRes,zAt,Vertex.depth,zDepth,pow2]

theorem left_good (k : Nat) : (leftToken k).good := by
  have r : rgn (k+3) (k+2)=.near := by simp [rgn]
  change 0≤(0:Int) ∧ boundAt k (leftMark k) 1 0≤0 ∧ mod3 (A k*0)+maskRes 1=zAt k (leftMark k)+0+0
  have b : boundAt k (leftMark k) 1 0=0 := by
    change (tab .L (rgn (k+3) (k+2)) 1 0).eval (half k) (pow2 (k+2))=0
    rw [r]
    change (con 4 (-2) 0).eval (half k) (pow2 (k+2))=0
    rw [←A_eq]
    simp [con,Aff.eval,A]; omega
  have h : zAt k (leftMark k)=1 := zDepth_near k
  rw [b,h]
  simp [maskRes]

theorem right_good (k : Nat) : (rightToken k).good := by
  change 0≤(0:Int) ∧ boundAt k (rightMark k) 2 0≤0 ∧ mod3 (A k*0)+maskRes 2=zAt k (rightMark k)+0+0
  have b : boundAt k (rightMark k) 2 0=0 := by
    change (tab .R (rgn (k+3) (k+3)) 2 0).eval (half k) (pow2 (k+3))=0
    rw [show rgn (k+3) (k+3)=.top by simp [rgn]]
    change Z.eval _ _=0
    simp [Z,Aff.eval]
  have h : zAt k (rightMark k)=2 := zDepth_top k
  rw [b,h]
  simp [maskRes]

def initialTokens (k m : Nat) : List (Token k) := List.replicate m (rootToken k)++[leftToken k,rightToken k]

theorem initial_valid (k m : Nat) : Valid (m:Int) (initialTokens k m) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x hx
    simp [initialTokens] at hx
    rcases hx with ⟨_,rfl⟩|rfl|rfl
    · exact root_good k
    · exact left_good k
    · exact right_good k
  · simp [initialTokens,massSum,List.map_replicate,List.sum_replicate_int,rootToken,leftToken,rightToken]
  · simp [initialTokens,sumA,List.map_replicate,List.sum_replicate_nat,rootToken,leftToken,rightToken,bitA]
  · simp [initialTokens,sumB,List.map_replicate,List.sum_replicate_nat,rootToken,leftToken,rightToken,bitB]

def initial (k m : Nat) : Configuration (k+3) := fun v=>
  if v=.root then m else if v=leftMark k ∨ v=rightMark k then 1 else 0

theorem initial_counts (k m : Nat) (v : Vertex (k+3)) : initial k m v=tokenCount (initialTokens k m) v := by
  have h : leftMark k≠rightMark k := by simp [leftMark,rightMark]
  unfold initial tokenCount initialTokens
  simp only [List.map_append,List.map_replicate,List.map_cons,List.map_nil,List.count_append,rootToken,leftToken,rightToken,List.count_replicate,List.count_cons,List.count_nil,beq_iff_eq]
  by_cases q : v=.root
  · subst v; simp [leftMark,rightMark]
  · by_cases r : v=leftMark k
    · subst v; simp [leftMark,rightMark]
    · by_cases s : v=rightMark k
      · subst v; simp [leftMark,rightMark]
      · simp [q,r,s,Ne.symm q,Ne.symm r,Ne.symm s]

-- Full all-length lower theorem: every actual stacked descendant of the
-- two-mark configuration satisfies the exact residue threshold.
theorem two_mark_necessary (k m : Nat) (d : Configuration (k+3))
    (h : Reach (initial k m) d) (hs : Stacked d) : thresholdAt k (mod3 (A k*(m:Int)))≤(m:Int) := by
  obtain ⟨l,hl,hc⟩ := reach_valid h (initialTokens k m) (initial_valid k m) (initial_counts k m)
  exact stacked_tokens hs l hl hc

theorem obstruction_mod (k : Nat) : mod3 (A k*(5*A k-6))=2 := by
  apply Fin.ext
  have t := mod3_val (A k*(5*A k-6))
  have tt : A k*(5*A k-6)=5*(A k*A k)-6*A k := by
    rw [Int.mul_sub,Int.mul_left_comm (A k) 5,Int.mul_comm (A k) 6]
  rw [tt,Int.sub_emod,Int.mul_emod 5, A_square] at t
  have p := Int.mul_emod 6 (A k) 3
  simp at p
  rw [p] at t
  rw [←tt] at t
  omega

theorem threshold_two (k : Nat) : thresholdAt k 2=5*A k-3 := by
  change (con 10 0 (-3)).eval (half k) 1=5*A k-3
  simp [con,Aff.eval,A]; omega

def badMass (k : Nat) : Nat := (5*A k-6).toNat

theorem badMass_int (k : Nat) : (badMass k:Int)=5*A k-6 := by
  unfold badMass
  apply Int.toNat_of_nonneg
  have h := half_ge k
  unfold A
  omega

-- Literal count-vector result, without any restriction on the sequence of moves.
theorem odd_cycle_obstruction (k : Nat) : ¬∃ d : Configuration (k+3), Reach (initial k (badMass k)) d ∧ Stacked d := by
  rintro ⟨d,h,hs⟩
  have t := two_mark_necessary k (badMass k) d h hs
  rw [badMass_int,obstruction_mod,threshold_two] at t
  omega

-- Standard source statement, with vertices Fin(2*n+1), not ancestry labels.
abbrev StdConfiguration (n : Nat) := Fin (2*n+1) → Nat

def StdStep {n : Nat} (c d : StdConfiguration n) : Prop :=
  ∃ u v, cycleAdj (n:=n) u v ∧ 2≤c u ∧
    ∀ x, d x = if x=u then c x-2 else if x=v then c x+1 else c x

inductive StdReach {n : Nat} : StdConfiguration n → StdConfiguration n → Prop where
  | refl (c) : StdReach c c
  | tail {c d f} : StdReach c d → StdStep d f → StdReach c f

def StdStacked {n : Nat} (c : StdConfiguration n) : Prop := ∃ v, 0<c v ∧ ∀ u, u≠v → c u=0

def CanStack {n : Nat} (c : StdConfiguration n) : Prop := ∃ d, StdReach c d ∧ StdStacked d

def pullback {n : Nat} (c : StdConfiguration n) : Configuration n := fun v=>c (cycleIndex v)

theorem cycleIndex_inj {n : Nat} {u v : Vertex n} (h : cycleIndex u=cycleIndex v) : u=v := by
  have t := congrArg vertexOfIndex h
  simpa only [cycle_left_inverse] using t

theorem pull_step {n : Nat} (hn : 1≤n) {c d : StdConfiguration n} (h : StdStep c d) : CountStep (pullback c) (pullback d) := by
  obtain ⟨u,v,ha,hu,hd⟩ := h
  let p := vertexOfIndex u
  let q := vertexOfIndex v
  have ip : cycleIndex p=u := cycle_right_inverse u
  have iq : cycleIndex q=v := cycle_right_inverse v
  obtain ⟨e,he⟩ := index_edge hn p q (by rw [ip,iq]; exact ha)
  refine ⟨p,q,e,he,?_,?_⟩
  · unfold pullback; rw [ip]; exact hu
  · intro x
    have xp : cycleIndex x=u ↔ x=p := by
      constructor
      · intro h; exact cycleIndex_inj (h.trans ip.symm)
      · intro h; rw [h,ip]
    have xq : cycleIndex x=v ↔ x=q := by
      constructor
      · intro h; exact cycleIndex_inj (h.trans iq.symm)
      · intro h; rw [h,iq]
    unfold pullback
    rw [hd]
    simp only [xp,xq]

theorem pull_reach {n : Nat} (hn : 1≤n) {c d : StdConfiguration n} (h : StdReach c d) : Reach (pullback c) (pullback d) := by
  induction h with
  | refl => exact Reach.refl _
  | tail _ s ih => exact Reach.tail ih (pull_step hn s)

theorem pull_stacked {n : Nat} {c : StdConfiguration n} (h : StdStacked c) : Stacked (pullback c) := by
  obtain ⟨v,hv,hs⟩ := h
  refine ⟨vertexOfIndex v,?_,?_⟩
  · simp [pullback,cycle_right_inverse,hv]
  · intro u hu
    unfold pullback
    apply hs
    intro h
    apply hu
    exact cycleIndex_inj (h.trans (cycle_right_inverse v).symm)

def stdInitial (k m : Nat) : StdConfiguration (k+3) := fun j=>
  if j.val=0 then m else if j.val=k+2 ∨ j.val=k+4 then 1 else 0

theorem pull_initial (k m : Nat) : pullback (stdInitial k m)=initial k m := by
  funext v
  cases v with
  | root => simp [pullback,stdInitial,cycleIndex,vertexIndex,initial]
  | arm s i =>
    cases s
    · have h : i.val+1≠k+4 := by omega
      have q : (Vertex.arm .L i : Vertex (k+3))=leftMark k ↔ i.val=k+1 := by
        simp [leftMark,Fin.ext_iff]
      have h' : i.val≠k+3 := by omega
      simp [pullback,stdInitial,cycleIndex,vertexIndex,initial,rightMark,q,h,h']
    · have h : 2*(k+3)-i.val≠0 := by omega
      have q : 2*(k+3)-i.val≠k+2 := by omega
      have z : 2*(k+3)-i.val=k+4 ↔ i.val=k+2 := by omega
      have r : (Vertex.arm .R i : Vertex (k+3))=rightMark k ↔ i.val=k+2 := by simp [rightMark,Fin.ext_iff]
      simp [pullback,stdInitial,cycleIndex,vertexIndex,initial,leftMark,r,h,q,z]

theorem literal_two_mark_necessary (k m : Nat) (d : StdConfiguration (k+3)) (h : StdReach (stdInitial k m) d)
    (hs : StdStacked d) : thresholdAt k (mod3 (A k*(m:Int)))≤(m:Int) := by
  have t := pull_reach (n:=k+3) (by omega) h
  rw [pull_initial] at t
  exact two_mark_necessary k m (pullback d) t (pull_stacked hs)

theorem literal_odd_cycle_obstruction (k : Nat) : ¬CanStack (stdInitial k (badMass k)) := by
  intro h
  obtain ⟨d,r,s⟩ := h
  have t := literal_two_mark_necessary k (badMass k) d r s
  rw [badMass_int,obstruction_mod,threshold_two] at t
  omega

-- Exact least-universal-size lower bound, including all smaller sizes.
def stdSize {n : Nat} (c : StdConfiguration n) : Nat := ((List.finRange (2*n+1)).map c).sum

theorem count_one_nodup {α : Type} [DecidableEq α] (l : List α) (x : α) (hn : l.Nodup) (hx : x∈l) : l.count x=1 := by
  induction l with
  | nil => simp at hx
  | cons y l ih =>
    have hd := List.nodup_cons.mp hn
    by_cases h : y=x
    · subst y
      rw [List.count_cons_self,List.count_eq_zero.mpr hd.1]
    · have hxl : x∈l := by simpa [Ne.symm h] using hx
      rw [List.count_cons_of_ne h,ih hd.2 hxl]

theorem finRange_count (N : Nat) (x : Fin N) : (List.finRange N).count x=1 := count_one_nodup _ _ (List.nodup_finRange _) (List.mem_finRange _)

theorem weighted_indicators {α : Type} [DecidableEq α] (l : List α) (u v w : α) (m : Nat)
    (huv : u≠v) (huw : u≠w) (hvw : v≠w) :
    (l.map (fun x=>if x=u then m else if x=v ∨ x=w then 1 else 0)).sum=m*l.count u+l.count v+l.count w := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons,List.sum_cons,List.count_cons,beq_iff_eq]
    by_cases hu : x=u
    · subst x; simp [huv,huw,ih,Nat.mul_add]; omega
    · by_cases hv : x=v
      · subst x; simp [hu,hvw,ih,Nat.mul_add]; omega
      · by_cases hw : x=w
        · subst x; simp [hu,hv,ih,Nat.mul_add]; omega
        · simp [hu,hv,hw,ih,Nat.mul_add]

theorem stdInitial_size (k m : Nat) : stdSize (stdInitial k m)=m+2 := by
  let u : Fin (2*(k+3)+1) := ⟨0,by omega⟩
  let v : Fin (2*(k+3)+1) := ⟨k+2,by omega⟩
  let w : Fin (2*(k+3)+1) := ⟨k+4,by omega⟩
  have huv : u≠v := by intro h; have p := congrArg Fin.val h; simp [u,v] at p
  have huw : u≠w := by intro h; have p := congrArg Fin.val h; simp [u,w] at p
  have hvw : v≠w := by intro h; have p := congrArg Fin.val h; simp [v,w] at p
  have e : stdInitial k m=(fun x=>if x=u then m else if x=v ∨ x=w then 1 else 0) := by
    funext x
    have hu : x=u ↔ x.val=0 := Fin.ext_iff
    have hv : x=v ↔ x.val=k+2 := Fin.ext_iff
    have hw : x=w ↔ x.val=k+4 := Fin.ext_iff
    simp only [stdInitial,hu,hv,hw]
  unfold stdSize
  rw [e,weighted_indicators _ u v w m huv huw hvw]
  simp [finRange_count]

theorem cycleAdj_ne {n : Nat} (hn : 1≤n) {u v : Fin (2*n+1)} (ha : cycleAdj (n:=n) u v) : u≠v := by
  intro z; subst v; unfold cycleAdj at ha; omega

theorem sum_delta_list {α : Type} [DecidableEq α] (l : List α) (f g : α→Nat) (u v : α)
    (h : ∀ x∈l, (g x:Int)=(f x:Int)-2*(if x=u then 1 else 0)+(if x=v then 1 else 0)) :
    ((l.map f).sum:Int)-((l.map g).sum:Int)=2*(l.count u:Int)-(l.count v:Int) := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have ht := ih (fun y hy=>h y (List.mem_cons_of_mem _ hy))
    have hx := h x (by simp)
    simp only [List.map_cons,List.sum_cons,List.count_cons,beq_iff_eq,Int.natCast_add]
    by_cases hu : x=u
    · subst x
      by_cases hv : u=v
      · subst v; simp only [ite_true] at hx ⊢; simp at hx ⊢; omega
      · simp only [hv,ite_true,ite_false] at hx ⊢; omega
    · by_cases hv : x=v
      · subst x; simp only [hu,ite_true,ite_false] at hx ⊢; omega
      · simp only [hu,hv,ite_false] at hx ⊢; omega

theorem stdStep_size {n : Nat} (hn : 1≤n) {c d : StdConfiguration n} (s : StdStep c d) : stdSize c=stdSize d+1 := by
  obtain ⟨u,v,ha,hu,hd⟩ := s
  have hnuv := cycleAdj_ne hn ha
  have q : ∀ x, (d x:Int)=(c x:Int)-2*(if x=u then 1 else 0)+(if x=v then 1 else 0) := by
    intro x; rw [hd]
    by_cases a : x=u
    · subst x; simp [hnuv]; omega
    · by_cases b : x=v <;> simp [a,b,Ne.symm hnuv] <;> omega
  have p := sum_delta_list (List.finRange (2*n+1)) c d u v (fun x _=>q x)
  rw [finRange_count,finRange_count] at p
  unfold stdSize
  omega

theorem sum_le_length {α : Type} (l : List α) (f : α→Nat) (h : ∀ x∈l, f x≤1) : (l.map f).sum≤l.length := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have a := h x (by simp)
    have b := ih (fun y hy=>h y (List.mem_cons_of_mem _ hy))
    simp; omega

theorem next_move {n : Nat} (hn : 1≤n) (c : StdConfiguration n) (h : 2*n+1<stdSize c) : ∃ d, StdStep c d := by
  have ex : ∃ u, 2≤c u := by
    by_cases t : ∃ u, 2≤c u
    · exact t
    · have b : ∀ u, c u≤1 := by intro u; by_cases q : 2≤c u; exact False.elim (t ⟨u,q⟩); omega
      have z := sum_le_length (List.finRange (2*n+1)) c (fun x _=>b x)
      rw [List.length_finRange] at z
      unfold stdSize at h
      omega
  obtain ⟨u,hu⟩ := ex
  let v : Fin (2*n+1) := if t : u.val=2*n then ⟨0,by omega⟩ else ⟨u.val+1,by omega⟩
  have a : cycleAdj (n:=n) u v := by
    unfold v cycleAdj
    split <;> simp_all <;> omega
  exact ⟨fun x=>if x=u then c x-2 else if x=v then c x+1 else c x, u,v,a,hu,fun _=>rfl⟩

theorem stdReach_trans {n : Nat} {c d f : StdConfiguration n} (r : StdReach c d) (s : StdReach d f) : StdReach c f := by
  induction s with
  | refl => exact r
  | tail _ step ih => exact StdReach.tail ih step

theorem bad_descendant {n : Nat} {c d : StdConfiguration n} (r : StdReach c d) (h : ¬CanStack c) : ¬CanStack d := by
  intro q; obtain ⟨f,s,hf⟩ := q
  exact h ⟨f,stdReach_trans r s,hf⟩

theorem descend_to_size {n : Nat} (hn : 1≤n) (t extra : Nat) (ht : 2*n+1<t)
    (c : StdConfiguration n) (hs : stdSize c=t+extra) (hb : ¬CanStack c) : ∃ d : StdConfiguration n, stdSize d=t ∧ ¬CanStack d := by
  induction extra generalizing c with
  | zero => exact ⟨c,by omega,hb⟩
  | succ e ih =>
    obtain ⟨d,s⟩ := next_move hn c (by omega)
    have sd := stdStep_size hn s
    exact ih d (by omega) (bad_descendant (StdReach.tail (StdReach.refl c) s) hb)

theorem prefix_sum (N t : Nat) (ht : t≤N) : ((List.finRange N).map (fun i=>if i.val<t then 1 else 0)).sum=t := by
  induction N generalizing t with
  | zero =>
    have z : t=0 := by omega
    subst t
    rfl
  | succ N ih =>
    cases t with
    | zero =>
      have e : (fun i : Fin (N+1)=>if i.val<0 then (1:Nat) else 0)=(fun _=>0) := by funext i; simp
      rw [e]
      generalize List.finRange (N+1)=l
      induction l <;> simp_all
    | succ t =>
      rw [List.finRange_succ]
      simp only [List.map_cons,List.sum_cons,List.map_map]
      have eq : (fun i : Fin N=>if (Fin.succ i).val<t+1 then (1:Nat) else 0)=(fun i : Fin N=>if i.val<t then 1 else 0) := by
        funext i; simp
      simp [Function.comp_def,eq]
      have h := ih t (by omega)
      omega

theorem frozen_reach {n : Nat} {c d : StdConfiguration n} (hf : ∀ u, c u≤1) (r : StdReach c d) : d=c := by
  induction r with
  | refl => rfl
  | tail _ s ih =>
    obtain ⟨u,v,a,hu,hd⟩ := s
    have h := hf u
    rw [ih] at hu
    omega

theorem frozen_bad (n t : Nat) (hn : 1≤n) (ht : 2≤t) (htN : t≤2*n+1) : ∃ c : StdConfiguration n, stdSize c=t ∧ ¬CanStack c := by
  let c : StdConfiguration n := fun i=>if i.val<t then 1 else 0
  refine ⟨c,prefix_sum _ _ htN,?_⟩
  intro h; obtain ⟨d,r,s⟩ := h
  have hf : ∀ u, c u≤1 := by intro u; unfold c; split <;> omega
  have eq := frozen_reach hf r
  rw [eq] at s
  obtain ⟨v,hv,hs⟩ := s
  let x : Fin (2*n+1) := ⟨0,by omega⟩
  let y : Fin (2*n+1) := ⟨1,by omega⟩
  have cx : c x=1 := by simp [c,x,show 0<t by omega]
  have cy : c y=1 := by simp [c,y,show 1<t by omega]
  have xy : x≠y := by intro h; have p := congrArg Fin.val h; simp [x,y] at p
  by_cases a : x=v
  · have b : y≠v := by intro h; exact xy (a.trans h.symm)
    have z := hs y b; omega
  · have z := hs x a; omega

-- Every size t>=2 strictly below the proposed answer has a counterexample.
-- Thus this is a lower bound for the paper's least universal size, not merely
-- the existence of one large nonstackable configuration.
theorem literal_odd_cycle_lower (k t : Nat) (ht : 2≤t) (hlt : (t:Int)<5*A k-3) :
    ∃ c : StdConfiguration (k+3), stdSize c=t ∧ ¬CanStack c := by
  by_cases h : t≤2*(k+3)+1
  · exact frozen_bad (k+3) t (by omega) ht h
  · let c := stdInitial k (badMass k)
    have hc : stdSize c=badMass k+2 := stdInitial_size _ _
    have hm := badMass_int k
    have le : t≤stdSize c := by omega
    exact descend_to_size (n:=k+3) (by omega) t (stdSize c-t) (by omega) c (by omega) (literal_odd_cycle_obstruction k)

#print axioms edge_checked
#print axioms forest_checked
#print axioms edge_transition
#print axioms cycle_left_inverse
#print axioms cycle_right_inverse
#print axioms edge_index
#print axioms index_edge
#print axioms terminal_bound
#print axioms count_step_valid
#print axioms two_mark_necessary
#print axioms odd_cycle_obstruction
#print axioms literal_odd_cycle_obstruction
#print axioms literal_odd_cycle_lower

end OddStack63
