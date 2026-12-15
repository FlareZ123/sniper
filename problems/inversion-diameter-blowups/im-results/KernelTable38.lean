import Std

/-! Exact 23-vertex cactus witness: kernel-only finite certificate.
Every finite check is ordinary `decide`, including validation of the four
precomputed local feasibility bitsets. The final theorem includes all
27 original graph edges and the eight pendent rank-forcing edges. -/
namespace KernelTable38
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def dot2 (x y : BitVec 2) : Bool :=
  ((x &&& y).getLsbD 0) ^^ ((x &&& y).getLsbD 1)
def dot4 (x y : BitVec 4) : Bool :=
  let z := x &&& y
  z.getLsbD 0 ^^ z.getLsbD 1 ^^ z.getLsbD 2 ^^ z.getLsbD 3
abbrev Vec := BitVec 4
abbrev Frame := Vec × Vec
abbrev Label := Bool × Bool × Bool × Bool

def gram (x y : Frame) : Label :=
  (dot4 x.1 y.1, dot4 x.2 y.1, dot4 x.1 y.2, dot4 x.2 y.2)
def Z : Label := (false,false,false,false)
def I : Label := (true,false,false,true)
def N1 : Label := (true,false,false,false)
def N8 : Label := (false,false,false,true)
def N15 : Label := (true,true,true,true)
def full (x : Frame) : Bool := x.1 != (0 : Vec) && x.2 != (0 : Vec) && x.1 != x.2
def orthVec (u : Frame) (x : Vec) : Bool := !(dot4 u.1 x) && !(dot4 u.2 x)
def vecs : List Vec := (List.finRange 16).map BitVec.ofFin
def pairs (xs ys : List Vec) : List Frame :=
  xs.flatMap (fun x => ys.map (fun y => (x,y)))
def orthFrames (u : Frame) : List Frame :=
  let xs := vecs.filter (orthVec u)
  (pairs xs xs).filter full
def bridgeFrames (v : Frame) : List Frame :=
  let xs := vecs.filter (fun x => dot4 v.1 x && !(dot4 v.2 x))
  let ys := vecs.filter (fun y => !(dot4 v.1 y) && dot4 v.2 y)
  pairs xs ys
def coreOK (v : Frame) : Bool :=
  (orthFrames v).any fun a => (orthFrames v).any fun b => gram a b == I
def leafOK (u : Frame) (n : Label) : Bool :=
  (orthFrames u).any fun x => (orthFrames x).any fun y => gram u y == n

def code (u : Frame) : Nat := u.1.toNat + 16*u.2.toNat
def mask (n : Label) : Nat :=
  if n == Z then 10134634763569018252776321436095978608594459823552518807022165599117220249600
  else if n == N1 then 154303714886240320551012271367670939818660746544668697186795520
  else if n == N8 then 139762272307795557180382399533671753425367507552741428002222149304582144
  else if n == N15 then 7441057997195778180556465467396156713499609303811677403469313705246720
  else 0
def allowed (u : Frame) (n : Label) : Bool := (mask n).testBit (code u)
def tableCheck (u : Frame) : Bool :=
  if full u then
    (leafOK u Z == allowed u Z) && (leafOK u N1 == allowed u N1) &&
    (leafOK u N8 == allowed u N8) && (leafOK u N15 == allowed u N15)
  else true

def attachmentOK (v : Frame) (n : Label) : Bool :=
  (bridgeFrames v).any fun u => allowed u n
def globalOK (v : Frame) : Bool :=
  full v && coreOK v && attachmentOK v Z && attachmentOK v N1 &&
  attachmentOK v N8 && attachmentOK v N15

-- Split the closed computation into 16 short reductions to avoid large
-- kernel terms. The finite cases cover every 4-bit first column.
theorem vec_cases : ∀ x : Vec, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 ∨ x = 9 ∨ x = 10 ∨ x = 11 ∨ x = 12 ∨ x = 13 ∨ x = 14 ∨ x = 15 := by
  decide
private theorem table_row_0 : ∀ x : Vec, tableCheck (0,x) = true := by
  decide
private theorem table_row_1 : ∀ x : Vec, tableCheck (1,x) = true := by
  decide
private theorem table_row_2 : ∀ x : Vec, tableCheck (2,x) = true := by
  decide
private theorem table_row_3 : ∀ x : Vec, tableCheck (3,x) = true := by
  decide
private theorem table_row_4 : ∀ x : Vec, tableCheck (4,x) = true := by
  decide
private theorem table_row_5 : ∀ x : Vec, tableCheck (5,x) = true := by
  decide
private theorem table_row_6 : ∀ x : Vec, tableCheck (6,x) = true := by
  decide
private theorem table_row_7 : ∀ x : Vec, tableCheck (7,x) = true := by
  decide
private theorem table_row_8 : ∀ x : Vec, tableCheck (8,x) = true := by
  decide
private theorem table_row_9 : ∀ x : Vec, tableCheck (9,x) = true := by
  decide
private theorem table_row_10 : ∀ x : Vec, tableCheck (10,x) = true := by
  decide
private theorem table_row_11 : ∀ x : Vec, tableCheck (11,x) = true := by
  decide
private theorem table_row_12 : ∀ x : Vec, tableCheck (12,x) = true := by
  decide
private theorem table_row_13 : ∀ x : Vec, tableCheck (13,x) = true := by
  decide
private theorem table_row_14 : ∀ x : Vec, tableCheck (14,x) = true := by
  decide
private theorem table_row_15 : ∀ x : Vec, tableCheck (15,x) = true := by
  decide
theorem table_valid (a b : Vec) : tableCheck (a,b) = true := by
  rcases vec_cases a with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15
  · subst a; exact table_row_0 b
  · subst a; exact table_row_1 b
  · subst a; exact table_row_2 b
  · subst a; exact table_row_3 b
  · subst a; exact table_row_4 b
  · subst a; exact table_row_5 b
  · subst a; exact table_row_6 b
  · subst a; exact table_row_7 b
  · subst a; exact table_row_8 b
  · subst a; exact table_row_9 b
  · subst a; exact table_row_10 b
  · subst a; exact table_row_11 b
  · subst a; exact table_row_12 b
  · subst a; exact table_row_13 b
  · subst a; exact table_row_14 b
  · subst a; exact table_row_15 b
private theorem center_row_0 : ∀ x : Vec, globalOK (0,x) = false := by
  decide
private theorem center_row_1 : ∀ x : Vec, globalOK (1,x) = false := by
  decide
private theorem center_row_2 : ∀ x : Vec, globalOK (2,x) = false := by
  decide
private theorem center_row_3 : ∀ x : Vec, globalOK (3,x) = false := by
  decide
private theorem center_row_4 : ∀ x : Vec, globalOK (4,x) = false := by
  decide
private theorem center_row_5 : ∀ x : Vec, globalOK (5,x) = false := by
  decide
private theorem center_row_6 : ∀ x : Vec, globalOK (6,x) = false := by
  decide
private theorem center_row_7 : ∀ x : Vec, globalOK (7,x) = false := by
  decide
private theorem center_row_8 : ∀ x : Vec, globalOK (8,x) = false := by
  decide
private theorem center_row_9 : ∀ x : Vec, globalOK (9,x) = false := by
  decide
private theorem center_row_10 : ∀ x : Vec, globalOK (10,x) = false := by
  decide
private theorem center_row_11 : ∀ x : Vec, globalOK (11,x) = false := by
  decide
private theorem center_row_12 : ∀ x : Vec, globalOK (12,x) = false := by
  decide
private theorem center_row_13 : ∀ x : Vec, globalOK (13,x) = false := by
  decide
private theorem center_row_14 : ∀ x : Vec, globalOK (14,x) = false := by
  decide
private theorem center_row_15 : ∀ x : Vec, globalOK (15,x) = false := by
  decide
theorem no_center (a b : Vec) : globalOK (a,b) = false := by
  rcases vec_cases a with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15
  · subst a; exact center_row_0 b
  · subst a; exact center_row_1 b
  · subst a; exact center_row_2 b
  · subst a; exact center_row_3 b
  · subst a; exact center_row_4 b
  · subst a; exact center_row_5 b
  · subst a; exact center_row_6 b
  · subst a; exact center_row_7 b
  · subst a; exact center_row_8 b
  · subst a; exact center_row_9 b
  · subst a; exact center_row_10 b
  · subst a; exact center_row_11 b
  · subst a; exact center_row_12 b
  · subst a; exact center_row_13 b
  · subst a; exact center_row_14 b
  · subst a; exact center_row_15 b

theorem table_sound (u : Frame) (n : Label) (hn : n=Z ∨ n=N1 ∨ n=N8 ∨ n=N15)
    (f : full u = true) (h : leafOK u n = true) : allowed u n = true := by
  have t := table_valid u.1 u.2
  simp only [tableCheck, f, ite_true, Bool.and_eq_true, beq_iff_eq] at t
  obtain ⟨⟨⟨h0,h1⟩,h8⟩,h15⟩ := t
  rcases hn with rfl | rfl | rfl | rfl
  · rwa [← h0]
  · rwa [← h1]
  · rwa [← h8]
  · rwa [← h15]

theorem mem_vecs (x : Vec) : x ∈ vecs := by
  exact List.mem_map.mpr ⟨x.toFin, List.mem_finRange x.toFin, rfl⟩
theorem mem_pairs {x y : Vec} {xs ys : List Vec}
    (hx : x ∈ xs) (hy : y ∈ ys) : (x,y) ∈ pairs xs ys := by
  exact List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hy,rfl⟩⟩
theorem gram_zero_orth (a b c d : Vec)
    (h : gram (a,b) (c,d) = Z) :
    orthVec (a,b) c = true ∧ orthVec (a,b) d = true := by
  simp [gram,Z] at h
  obtain ⟨h0,h1,h2,h3⟩ := h
  simp [orthVec,h0,h1,h2,h3]
theorem gram_id_bridge (a b c d : Vec)
    (h : gram (a,b) (c,d) = I) :
    (dot4 a c && !(dot4 b c)) = true ∧
    (!(dot4 a d) && dot4 b d) = true := by
  simp [gram,I] at h
  obtain ⟨h0,h1,h2,h3⟩ := h
  simp [h0,h1,h2,h3]
theorem gram_id_full (a b c d : Vec)
    (h : gram (a,b) (c,d) = I) : full (a,b) = true ∧ full (c,d) = true := by
  simp [gram,I] at h
  obtain ⟨h0,h1,h2,h3⟩ := h
  have ha : a ≠ (0 : Vec) := by intro e; subst a; simp [dot4] at h0
  have hb : b ≠ (0 : Vec) := by intro e; subst b; simp [dot4] at h3
  have hc : c ≠ (0 : Vec) := by intro e; subst c; simp [dot4] at h0
  have hd : d ≠ (0 : Vec) := by intro e; subst d; simp [dot4] at h3
  have hab : a ≠ b := by intro e; subst b; rw [h0] at h1; contradiction
  have hcd : c ≠ d := by intro e; subst d; rw [h0] at h2; contradiction
  simp [full, hab, hcd]
  exact ⟨⟨ha,hb⟩,hc,hd⟩
theorem mem_orth (u x : Frame) (h : gram u x = Z) (f : full x = true) :
    x ∈ orthFrames u := by
  rcases u with ⟨a,b⟩
  rcases x with ⟨c,d⟩
  obtain ⟨hc,hd⟩ := gram_zero_orth a b c d h
  apply List.mem_filter.mpr
  exact ⟨mem_pairs (List.mem_filter.mpr ⟨mem_vecs c,hc⟩)
    (List.mem_filter.mpr ⟨mem_vecs d,hd⟩), f⟩
theorem mem_bridge (v u : Frame) (h : gram v u = I) : u ∈ bridgeFrames v := by
  rcases v with ⟨a,b⟩
  rcases u with ⟨c,d⟩
  obtain ⟨hc,hd⟩ := gram_id_bridge a b c d h
  exact mem_pairs (List.mem_filter.mpr ⟨mem_vecs c,hc⟩)
    (List.mem_filter.mpr ⟨mem_vecs d,hd⟩)
theorem id_full (u v : Frame) (h : gram u v = I) :
    full u = true ∧ full v = true :=
  gram_id_full u.1 u.2 v.1 v.2 h
theorem core_sound (v a b : Frame) (h1 : gram v a = Z)
    (h2 : gram v b = Z) (h3 : gram a b = I) : coreOK v = true := by
  obtain ⟨fa,fb⟩ := id_full a b h3
  apply List.any_eq_true.mpr
  refine ⟨a,mem_orth v a h1 fa,?_⟩
  exact List.any_eq_true.mpr ⟨b,mem_orth v b h2 fb,beq_iff_eq.mpr h3⟩
def attachment (v u x y p q : Frame) (n : Label) : Prop :=
  gram v u = I ∧ gram u x = Z ∧ gram u y = n ∧
  gram x y = Z ∧ gram x p = I ∧ gram y q = I
theorem attachment_sound (v u x y p q : Frame) (n : Label)
    (hn : n=Z ∨ n=N1 ∨ n=N8 ∨ n=N15)
    (h : attachment v u x y p q n) : attachmentOK v n = true := by
  obtain ⟨hv,hu,hN,hxy,hp,hq⟩ := h
  have fu := (id_full v u hv).2
  have fx := (id_full x p hp).1
  have fy := (id_full y q hq).1
  apply List.any_eq_true.mpr
  refine ⟨u,mem_bridge v u hv,?_⟩
  apply table_sound u n hn fu
  apply List.any_eq_true.mpr
  refine ⟨x,mem_orth u x hu fx,?_⟩
  exact List.any_eq_true.mpr ⟨y,mem_orth x y hxy fy,beq_iff_eq.mpr hN⟩
theorem block_obstruction (v a b : Frame)
    (u0 x0 y0 p0 q0 : Frame) (u1 x1 y1 p1 q1 : Frame)
    (u2 x2 y2 p2 q2 : Frame) (u3 x3 y3 p3 q3 : Frame) :
    ¬ (gram v a = Z ∧ gram v b = Z ∧ gram a b = I ∧
       attachment v u0 x0 y0 p0 q0 Z ∧
       attachment v u1 x1 y1 p1 q1 N1 ∧
       attachment v u2 x2 y2 p2 q2 N8 ∧
       attachment v u3 x3 y3 p3 q3 N15) := by
  intro h
  obtain ⟨ha,hb,hab,h0,h1,h2,h3⟩ := h
  have hv := (id_full v u0 h0.1).1
  have hc := core_sound v a b ha hb hab
  have h0' := attachment_sound v u0 x0 y0 p0 q0 Z (Or.inl rfl) h0
  have h1' := attachment_sound v u1 x1 y1 p1 q1 N1 (Or.inr (Or.inl rfl)) h1
  have h2' := attachment_sound v u2 x2 y2 p2 q2 N8 (Or.inr (Or.inr (Or.inl rfl))) h2
  have h3' := attachment_sound v u3 x3 y3 p3 q3 N15 (Or.inr (Or.inr (Or.inr rfl))) h3
  have hg : globalOK v = true := by
    simp only [globalOK,hv,hc,h0',h1',h2',h3',Bool.and_self]
  have hf := no_center v.1 v.2
  rw [hf] at hg
  contradiction
theorem scalar_attachment : ∀ m c n h : Bool,
    ∃ u x y : BitVec 2,
      x ≠ 0 ∧ y ≠ 0 ∧ dot2 1 u = m ∧ dot2 u x = c ∧
      dot2 u y = n ∧ dot2 x y = h := by
  decide
theorem scalar_core : ∀ a b h : Bool,
    ∃ x y : BitVec 2, dot2 1 x = a ∧ dot2 1 y = b ∧ dot2 x y = h := by
  decide
theorem scalar_pendant : ∀ x : BitVec 2, x ≠ 0 → ∀ e : Bool,
    ∃ y : BitVec 2, dot2 x y = e := by
  decide
theorem scalar_lower : ¬ ∃ x y z : Bool, (x && y) = true ∧
    (x && z) = true ∧ (y && z) = false := by
  decide
#print axioms table_valid
#print axioms no_center
#print axioms block_obstruction
#print axioms scalar_attachment
#print axioms scalar_core
#print axioms scalar_pendant
#print axioms scalar_lower
end KernelTable38
