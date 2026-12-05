import Std

/-
Exact arithmetic of the final-stage 3-block Kneser construction.
The five singleton atoms are u,v,p,q,r, encoded with bits 0..4.
Old points are divided into S,C,E of sizes j-1,j+1,j-2.
All coordinates are integers, with nonnegativity imposed by the boxes.
-/
namespace KneserRound67

structure Box where
  ls : Int
  us : Int
  lc : Int
  uc : Int
  le : Int
  ue : Int

def Inside (b : Box) (s c e : Int) : Prop :=
  b.ls ≤ s ∧ s ≤ b.us ∧ b.lc ≤ c ∧ c ≤ b.uc ∧ b.le ≤ e ∧ e ≤ b.ue

def pc (m : Nat) : Int := Int.ofNat (m%2 + (m/2)%2 + (m/4)%2 + (m/8)%2 + (m/16)%2)
def size (j : Int) (m : Nat) : Int := j+1-pc m

def compat (m a b : Nat) : Prop := m<32 ∧ a<32 ∧ b<32 ∧ m &&& a = 0 ∧ m &&& b = 0 ∧ a &&& b = 0 ∧ m+a+b=31

-- A state records that all literal representatives of the profile are burned.
abbrev State := Nat → Nat → Int → Int → Int → Prop

def Fiber (j : Int) (P : State) (t m : Nat) (B : Box) : Prop :=
  ∀ s c e, Inside B s c e → s+c+e=size j m → P t m s c e

def Nonnegative (b : Box) : Prop := 0 ≤ b.ls ∧ 0 ≤ b.lc ∧ 0 ≤ b.le

def Rule (j : Int) (P : State) : Prop :=
  ∀ t m a b s c e x y z x' y' z',
    compat m a b →
    0≤x → 0≤y → 0≤z → 0≤x' → 0≤y' → 0≤z' →
    x+y+z=size j a → x'+y'+z'=size j b →
    s+x+x'=j-1 → c+y+y'=j+1 → e+z+z'=j-2 →
    P t a x y z → P t b x' y' z' → P (t+1) m s c e

def Persistent (P : State) : Prop := ∀ t m s c e, P t m s c e → P (t+1) m s c e

theorem persist {P : State} (h : Persistent P) {j : Int} {t m : Nat} {B : Box}
    (f : Fiber j P t m B) : Fiber j P (t+1) m B := by
  intro s c e hb hs
  exact h _ _ _ _ _ (f _ _ _ hb hs)

def full (j : Int) : Box := ⟨0,j-1,0,j+1,0,j-2⟩
def noS (j : Int) : Box := ⟨0,0,0,j+1,0,j-2⟩
def noC (j : Int) : Box := ⟨0,j-1,0,0,0,j-2⟩
def noE (j : Int) : Box := ⟨0,j-1,0,j+1,0,0⟩
def meetSC (j : Int) : Box := ⟨1,j-1,1,j+1,0,j-2⟩
def meetC (j : Int) : Box := ⟨0,j-1,1,j+1,0,j-2⟩
def twoC (j : Int) : Box := ⟨0,j-1,2,j+1,0,j-2⟩
def onlyS (j : Int) : Box := ⟨j-1,j-1,0,0,0,0⟩
def onlyC (j : Int) : Box := ⟨0,0,j+1,j+1,0,0⟩
def onlyE (j : Int) : Box := ⟨0,0,0,0,j-2,j-2⟩

-- Intersect the interval constraints for the first witness with those for
-- the complementary second witness.  This is an exact box calculation.
def intersect (a b : Box) (s c e : Int) : Box :=
  ⟨max a.ls (s-b.us), min a.us (s-b.ls),
   max a.lc (c-b.uc), min a.uc (c-b.lc),
   max a.le (e-b.ue), min a.ue (e-b.le)⟩

def Feasible (b : Box) (n : Int) : Prop :=
  b.ls ≤ b.us ∧ b.lc ≤ b.uc ∧ b.le ≤ b.ue ∧
  b.ls+b.lc+b.le ≤ n ∧ n ≤ b.us+b.uc+b.ue

theorem allocate (b : Box) (n : Int) (h : Feasible b n) :
    ∃ x y z, Inside b x y z ∧ x+y+z=n := by
  rcases h with ⟨h1,h2,h3,h4,h5⟩
  let x := min b.us (n-b.lc-b.le)
  let y := min b.uc (n-x-b.le)
  refine ⟨x,y,n-x-y, ?_, by omega⟩
  dsimp [Inside,x,y]
  omega

theorem split_box (a b : Box) (s c e n : Int)
    (h : Feasible (intersect a b s c e) n) :
    ∃ x y z, Inside a x y z ∧ Inside b (s-x) (c-y) (e-z) ∧ x+y+z=n := by
  obtain ⟨x,y,z,hx,hs⟩ := allocate _ _ h
  refine ⟨x,y,z,?_,?_,hs⟩ <;>
    simp only [Inside,intersect] at hx ⊢ <;> omega

theorem forceFiber {j : Int} {P : State} {t m a b : Nat} {A B D : Box}
    (rule : Rule j P) (ha : Fiber j P t a A) (hb : Fiber j P t b B)
    (hm : compat m a b) (hsize : size j m+size j a+size j b=3*j-2)
    (hA : Nonnegative A) (hB : Nonnegative B)
    (h : ∀ s c e, Inside D s c e → s+c+e=size j m →
      Feasible (intersect A B (j-1-s) (j+1-c) (j-2-e)) (size j a)) :
    Fiber j P (t+1) m D := by
  intro s c e hd hn
  obtain ⟨x,y,z,hx,hy,hxy⟩ := split_box _ _ _ _ _ _ (h _ _ _ hd hn)
  have hxy' : (j-1-s-x)+(j+1-c-y)+(j-2-e-z)=size j b := by omega
  have hx0 : 0≤x ∧ 0≤y ∧ 0≤z := by
    simp only [Nonnegative] at hA
    simp only [Inside] at hx
    omega
  have hy0 : 0≤j-1-s-x ∧ 0≤j+1-c-y ∧ 0≤j-2-e-z := by
    simp only [Nonnegative] at hB
    simp only [Inside] at hy
    omega
  exact rule t m a b s c e x y z (j-1-s-x) (j+1-c-y) (j-2-e-z) hm
    hx0.1 hx0.2.1 hx0.2.2 hy0.1 hy0.2.1 hy0.2.2 hxy hxy'
    (by omega) (by omega) (by omega) (ha _ _ _ hx hxy) (hb _ _ _ hy hxy')

-- A one-cell literal witness allocation, for arbitrary point types, not
-- an assumption about abstract profile feasibility.
theorem literal_cell_split {α : Type} (remaining : List α) (a b : Nat)
    (h : remaining.length = a+b) :
    ∃ X Y : List α, X.length=a ∧ Y.length=b ∧ X++Y=remaining := by
  refine ⟨remaining.take a, remaining.drop a, ?_, ?_, List.take_append_drop _ _⟩
  · rw [List.length_take,h]; omega
  · rw [List.length_drop,h]; omega

-- If the ground cell is the disjoint concatenation of the target and its
-- complement, a profile split realizes a literal partition of that cell.
theorem literal_cell_partition {α : Type} (ground target remaining : List α)
    (a b : Nat) (hp : (target++remaining).Perm ground)
    (hn : ground.Nodup) (h : remaining.length=a+b) :
    ∃ X Y : List α, X.length=a ∧ Y.length=b ∧
      (target++X++Y).Perm ground ∧ (target++X++Y).Nodup := by
  obtain ⟨X,Y,hx,hy,he⟩ := literal_cell_split remaining a b h
  refine ⟨X,Y,hx,hy,?_,?_⟩
  · rw [List.append_assoc,he]; exact hp
  · rw [List.append_assoc,he]; exact hp.nodup_iff.mpr hn

-- This tactic only discharges explicit integer box feasibility and concrete
-- singleton masks; it does not search for an unproved mathematical premise.
macro "box_fire" rule:ident ha:ident hb:ident : tactic =>
  `(tactic| (apply forceFiber $rule $ha $hb <;> first
      | (unfold compat; decide)
      | (simp [size,pc]; omega)
      | (simp [Nonnegative,full,noS,noC,noE,meetSC,meetC,twoC,onlyS,onlyC,onlyE] <;> omega)
      | (intro s c e hbox hsum
         simp only [Inside,full,noS,noC,noE,meetSC,meetC,twoC,onlyS,onlyC,onlyE] at hbox
         simp [size,pc] at hsum
         simp only [Feasible,intersect,full,noS,noC,noE,meetSC,meetC,twoC,onlyS,onlyC,onlyE]
         simp [size,pc]
         omega)))

-- Initial t=0 fibers and manual sources for the final three rounds.
section Final
variable {j : Int} (hj : 3≤j) {P : State} (rule : Rule j P) (mono : Persistent P)

include hj rule mono

-- u=1, v=2, p=4, q=8, r=16.
theorem final_three_rounds
    (U_p : Fiber j P 0 5 (full j))
    (V_r : Fiber j P 0 18 (full j))
    (N_q : Fiber j P 0 8 (full j))
    (U_qS : Fiber j P 0 9 (onlyS j))
    (V_qS : Fiber j P 0 10 (onlyS j))
    (N_eC : Fiber j P 0 0 (onlyC j))
    (B_eS : Fiber j P 1 3 (onlyS j)) : ∀ m, m<32 → Fiber j P 3 m (full j) := by
  have N_p1 : Fiber j P 1 4 (noS j) := by box_fire rule U_qS V_r
  have N_r1 : Fiber j P 1 16 (noS j) := by box_fire rule V_qS U_p
  have U_pq1 : Fiber j P 1 13 (noC j) := by box_fire rule N_eC V_r
  have V_qr1 : Fiber j P 1 26 (noC j) := by box_fire rule N_eC U_p
  have U_prE : Fiber j P 1 21 (onlyE j) := by box_fire rule N_eC V_qS
  have V_prE : Fiber j P 1 22 (onlyE j) := by box_fire rule N_eC U_qS
  have B_pr1 : Fiber j P 1 23 (noC j) := by box_fire rule N_eC N_q
  have U_p1 := persist mono U_p
  have V_r1 := persist mono V_r
  have N_q1 := persist mono N_q
  have U_qS1 := persist mono U_qS
  have V_qS1 := persist mono V_qS
  have U_q2 : Fiber j P 2 9 (full j) := by box_fire rule N_p1 V_r1
  have V_q2 : Fiber j P 2 10 (full j) := by box_fire rule N_r1 U_p1
  have U_r2s : Fiber j P 2 17 (noS j) := by box_fire rule V_qS1 N_p1
  have V_p2s : Fiber j P 2 6 (noS j) := by box_fire rule U_qS1 N_r1
  have U_e2sc : Fiber j P 2 1 (meetSC j) := by box_fire rule N_p1 V_qr1
  have V_e2sc : Fiber j P 2 2 (meetSC j) := by box_fire rule N_r1 U_pq1
  have U_e2e : Fiber j P 2 1 (noE j) := by box_fire rule N_q1 V_prE
  have V_e2e : Fiber j P 2 2 (noE j) := by box_fire rule N_q1 U_prE
  have N_e2c : Fiber j P 2 0 (twoC j) := by box_fire rule U_p1 V_qr1
  have N_pq2 : Fiber j P 2 12 (noS j) := by box_fire rule B_eS N_r1
  have N_qr2 : Fiber j P 2 24 (noS j) := by box_fire rule B_eS N_p1
  have N_pr2 : Fiber j P 2 20 (noS j) := by box_fire rule B_eS N_q1
  have B_p2 : Fiber j P 2 7 (full j) := by box_fire rule N_q1 N_r1
  have B_r2 : Fiber j P 2 19 (full j) := by box_fire rule N_q1 N_p1
  have U_p12 := persist mono U_p1
  have V_r12 := persist mono V_r1
  have N_q12 := persist mono N_q1
  have N_p12 := persist mono N_p1
  have N_r12 := persist mono N_r1
  have B_pr12 := persist mono B_pr1
  have U_p3 := persist mono U_p12
  have U_q3 := persist mono U_q2
  have V_r3 := persist mono V_r12
  have V_q3 := persist mono V_q2
  have N_q3 := persist mono N_q12
  have B_p3 := persist mono B_p2
  have B_r3 := persist mono B_r2
  have U_e3 : Fiber j P 3 1 (full j) := by box_fire rule N_pq2 V_r12
  have U_r3 : Fiber j P 3 17 (full j) := by box_fire rule N_p12 V_q2
  have U_pq3 : Fiber j P 3 13 (full j) := by box_fire rule N_e2c V_r12
  have U_pr3 : Fiber j P 3 21 (full j) := by box_fire rule N_e2c V_q2
  have U_qr3 : Fiber j P 3 25 (full j) := by box_fire rule N_p12 V_e2sc
  have U_pqr3 : Fiber j P 3 29 (full j) := by box_fire rule N_e2c V_e2sc
  have V_e3 : Fiber j P 3 2 (full j) := by box_fire rule N_qr2 U_p12
  have V_p3 : Fiber j P 3 6 (full j) := by box_fire rule N_r12 U_q2
  have V_qr3 : Fiber j P 3 26 (full j) := by box_fire rule N_e2c U_p12
  have V_pr3 : Fiber j P 3 22 (full j) := by box_fire rule N_e2c U_q2
  have V_pq3 : Fiber j P 3 14 (full j) := by box_fire rule N_r12 U_e2sc
  have V_pqr3 : Fiber j P 3 30 (full j) := by box_fire rule N_e2c U_e2sc
  have N_p3 : Fiber j P 3 4 (full j) := by box_fire rule U_q2 V_r12
  have N_r3 : Fiber j P 3 16 (full j) := by box_fire rule U_p12 V_q2
  have N_pq3 : Fiber j P 3 12 (full j) := by box_fire rule B_r2 N_e2c
  have N_qr3 : Fiber j P 3 24 (full j) := by box_fire rule B_p2 N_e2c
  have N_pr3 : Fiber j P 3 20 (full j) := by box_fire rule U_q2 V_e2e
  have N_pqr3 : Fiber j P 3 28 (full j) := by box_fire rule U_e2e V_e2sc
  have B_e3 : Fiber j P 3 3 (full j) := by box_fire rule N_q12 N_pr2
  have B_q3 : Fiber j P 3 11 (full j) := by box_fire rule N_e2c N_pr2
  have B_pq3 : Fiber j P 3 15 (full j) := by box_fire rule N_e2c N_r12
  have B_qr3 : Fiber j P 3 27 (full j) := by box_fire rule N_e2c N_p12
  have B_pr3 : Fiber j P 3 23 (full j) := by box_fire rule N_e2c N_q12
  have B_pqr3 : Fiber j P 3 31 (full j) := by box_fire rule N_e2c N_e2c
  have N_e3c : Fiber j P 3 0 (meetC j) := by box_fire rule B_pr12 N_q12
  have N_e3nc : Fiber j P 3 0 (noC j) := by box_fire rule B_p2 N_qr2
  have N_e3 : Fiber j P 3 0 (full j) := by
    intro s c e hb hs
    by_cases hc : c=0
    · exact N_e3nc s c e (by simp only [Inside,full,noC] at hb ⊢; omega) hs
    · exact N_e3c s c e (by simp only [Inside,full,meetC] at hb ⊢; omega) hs
  intro m hm
  have hcases : m=0 ∨ m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 ∨ m=9 ∨ m=10 ∨ m=11 ∨ m=12 ∨ m=13 ∨ m=14 ∨ m=15 ∨ m=16 ∨ m=17 ∨ m=18 ∨ m=19 ∨ m=20 ∨ m=21 ∨ m=22 ∨ m=23 ∨ m=24 ∨ m=25 ∨ m=26 ∨ m=27 ∨ m=28 ∨ m=29 ∨ m=30 ∨ m=31 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact N_e3
  · exact U_e3
  · exact V_e3
  · exact B_e3
  · exact N_p3
  · exact U_p3
  · exact V_p3
  · exact B_p3
  · exact N_q3
  · exact U_q3
  · exact V_q3
  · exact B_q3
  · exact N_pq3
  · exact U_pq3
  · exact V_pq3
  · exact B_pq3
  · exact N_r3
  · exact U_r3
  · exact V_r3
  · exact B_r3
  · exact N_pr3
  · exact U_pr3
  · exact V_pr3
  · exact B_pr3
  · exact N_qr3
  · exact U_qr3
  · exact V_qr3
  · exact B_qr3
  · exact N_pqr3
  · exact U_pqr3
  · exact V_pqr3
  · exact B_pqr3
end Final
#print axioms final_three_rounds
#print axioms literal_cell_partition


-- Literal point-set bridge.  The three old cells are separately tagged
-- copies of a point type; the five remaining points are singleton labels.
-- Thus an edge is exactly a disjoint partition of the whole ground.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem singleton_partition : ∀ m a b : Fin 32,
  m.val &&& a.val = 0 → m.val &&& b.val = 0 → a.val &&& b.val = 0 → m.val+a.val+b.val=31 →
  (((List.finRange 5).filter (fun i => m.val.testBit i.val)) ++
   ((List.finRange 5).filter (fun i => a.val.testBit i.val)) ++
   ((List.finRange 5).filter (fun i => b.val.testBit i.val))).Perm (List.finRange 5) := by decide

def singletonList (m : Nat) : List (Fin 5) := (List.finRange 5).filter (fun i => m.testBit i.val)
theorem singleton_count : ∀ m : Fin 32, (singletonList m.val).length = (pc m.val).toNat := by decide

def Part {α : Type} (x g : List α) : Prop := ∃ rest : List α, (x++rest).Perm g

theorem part_bound {α : Type} {x g : List α} (h : Part x g) : x.length ≤ g.length := by
  obtain ⟨r,hp⟩ := h
  have := hp.length_eq
  simp at this
  omega

theorem literal_split_int {α : Type} (g t : List α) (a b : Int)
    (ht : Part t g) (ha : 0≤a) (hb : 0≤b) (h : (t.length : Int)+a+b=g.length) :
    ∃ x y : List α, (x.length : Int)=a ∧ (y.length : Int)=b ∧
      (t++x++y).Perm g ∧ Part x g ∧ Part y g := by
  obtain ⟨r,hp⟩ := ht
  have hr := hp.length_eq
  simp only [List.length_append] at hr
  have hlen : r.length=a.toNat+b.toNat := by omega
  obtain ⟨x,y,hx,hy,hxy⟩ := literal_cell_split r a.toNat b.toNat hlen
  have hperm : (t++x++y).Perm g := by rw [List.append_assoc,hxy]; exact hp
  refine ⟨x,y,by omega,by omega,hperm,?_,?_⟩
  · refine ⟨t++y,?_⟩
    have hswap : ((x++t)++y).Perm ((t++x)++y) := List.perm_append_comm.append_right y
    rw [List.append_assoc] at hswap
    exact hswap.trans hperm
  · refine ⟨t++x,?_⟩
    exact List.perm_append_comm.trans hperm

structure Vertex (α : Type) where
  m : Nat
  s : List α
  c : List α
  e : List α

def Valid {α : Type} (j : Int) (S C E : List α) (v : Vertex α) : Prop :=
  v.m<32 ∧ Part v.s S ∧ Part v.c C ∧ Part v.e E ∧
  (v.s.length : Int)+v.c.length+v.e.length=size j v.m

def Partition {α : Type} (S C E : List α) (t x y : Vertex α) : Prop :=
  (singletonList t.m ++ singletonList x.m ++ singletonList y.m).Perm (List.finRange 5) ∧
  (t.s++x.s++y.s).Perm S ∧ (t.c++x.c++y.c).Perm C ∧ (t.e++x.e++y.e).Perm E

-- The tagged representation's profile size agrees with the literal k=j+1.
theorem valid_cardinality {α : Type} {j : Int} {S C E : List α} {v : Vertex α}
    (h : Valid j S C E v) :
    ((singletonList v.m).length : Int)+v.s.length+v.c.length+v.e.length=j+1 := by
  have hp := singleton_count ⟨v.m,h.1⟩
  have hpc : 0≤pc v.m := by unfold pc; exact Int.natCast_nonneg _
  have hs := h.2.2.2.2
  unfold size at hs
  simp only at hp
  omega

-- P means ALL literal representatives, not merely one representative.
def Profiles {α : Type} (j : Int) (S C E : List α) (burn : Nat → Vertex α → Prop) : State :=
  fun t m s c e => ∀ v, Valid j S C E v → v.m=m →
    (v.s.length : Int)=s → (v.c.length : Int)=c → (v.e.length : Int)=e → burn t v

theorem profiles_rule {α : Type} {j : Int} {S C E : List α} {burn : Nat → Vertex α → Prop}
    (hs : (S.length : Int)=j-1) (hc : (C.length : Int)=j+1) (he : (E.length : Int)=j-2)
    (step : ∀ t v x y, Valid j S C E x → Valid j S C E y → Partition S C E v x y →
       burn t x → burn t y → burn (t+1) v) : Rule j (Profiles j S C E burn) := by
  intro t m a b s c e x y z x' y' z' hm hx hy hz hx' hy' hz' hsum hsum' hs' hc' he' p q
  intro v hv hvm hvs hvc hve
  obtain ⟨xs,ys,hxs,hys,hps,pxs,pys⟩ := literal_split_int S v.s x x' hv.2.1 hx hx' (by omega)
  obtain ⟨xc,yc,hxc,hyc,hpc,pxc,pyc⟩ := literal_split_int C v.c y y' hv.2.2.1 hy hy' (by omega)
  obtain ⟨xe,ye,hxe,hye,hpe,pxe,pye⟩ := literal_split_int E v.e z z' hv.2.2.2.1 hz hz' (by omega)
  let X : Vertex α := ⟨a,xs,xc,xe⟩
  let Y : Vertex α := ⟨b,ys,yc,ye⟩
  have hX : Valid j S C E X := ⟨hm.2.1,pxs,pxc,pxe,by dsimp [X]; omega⟩
  have hY : Valid j S C E Y := ⟨hm.2.2.1,pys,pyc,pye,by dsimp [Y]; omega⟩
  have hpart : Partition S C E v X Y := by
    refine ⟨?_,hps,hpc,hpe⟩
    dsimp [singletonList,X,Y]
    rw [hvm]
    exact singleton_partition ⟨m,hm.1⟩ ⟨a,hm.2.1⟩ ⟨b,hm.2.2.1⟩ hm.2.2.2.1 hm.2.2.2.2.1 hm.2.2.2.2.2.1 hm.2.2.2.2.2.2
  exact step t v X Y hX hY hpart (p X hX rfl hxs hxc hxe) (q Y hY rfl hys hyc hye)

theorem final_literal {α : Type} {j : Int} {S C E : List α} {burn : Nat → Vertex α → Prop}
    (hj : 3≤j) (hs : (S.length : Int)=j-1) (hc : (C.length : Int)=j+1) (he : (E.length : Int)=j-2)
    (step : ∀ t v x y, Valid j S C E x → Valid j S C E y → Partition S C E v x y →
       burn t x → burn t y → burn (t+1) v)
    (mono : ∀ t v, burn t v → burn (t+1) v)
    (U_p : Fiber j (Profiles j S C E burn) 0 5 (full j))
    (V_r : Fiber j (Profiles j S C E burn) 0 18 (full j))
    (N_q : Fiber j (Profiles j S C E burn) 0 8 (full j))
    (U_qS : Fiber j (Profiles j S C E burn) 0 9 (onlyS j))
    (V_qS : Fiber j (Profiles j S C E burn) 0 10 (onlyS j))
    (N_eC : Fiber j (Profiles j S C E burn) 0 0 (onlyC j))
    (B_eS : Fiber j (Profiles j S C E burn) 1 3 (onlyS j)) :
    ∀ v, Valid j S C E v → burn 3 v := by
  have hp : Persistent (Profiles j S C E burn) := by
    intro t m s c e p v hv hm hs hc he
    exact mono t v (p v hv hm hs hc he)
  have hall := final_three_rounds hj (profiles_rule hs hc he step) hp U_p V_r N_q U_qS V_qS N_eC B_eS
  intro v hv
  have hsb := part_bound hv.2.1
  have hcb := part_bound hv.2.2.1
  have heb := part_bound hv.2.2.2.1
  have hi : Inside (full j) (v.s.length : Int) (v.c.length : Int) (v.e.length : Int) := by
    simp only [Inside,full]; omega
  exact hall v.m hv.1 _ _ _ hi hv.2.2.2.2 v hv rfl rfl rfl rfl

#print axioms singleton_partition
#print axioms valid_cardinality
#print axioms final_literal
end KneserRound67
