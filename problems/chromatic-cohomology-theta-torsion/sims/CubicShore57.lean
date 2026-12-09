import Std
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace CubicShore57
open Lean.Grind

abbrev Sparse := List (Nat × Int)
abbrev Spec := Fin 15 × Fin 10 × Fin 10

def edgeAt (e : Fin 15) : Nat × Nat :=
  match e.val with
  | 0 => (0,5) | 1 => (1,5) | 2 => (4,5)
  | 3 => (0,6) | 4 => (2,6) | 5 => (3,6)
  | 6 => (0,7) | 7 => (3,7) | 8 => (4,7)
  | 9 => (1,8) | 10 => (2,8) | 11 => (3,8)
  | 12 => (1,9) | 13 => (2,9) | _ => (4,9)

/-- A four-element sorting network followed by the combinadic rank. -/
def sort4 (a b c d : Nat) : Nat × Nat × Nat × Nat :=
  let ab0 := min a b
  let ab1 := max a b
  let cd0 := min c d
  let cd1 := max c d
  let lo := min ab0 cd0
  let hi := max ab1 cd1
  let p := max ab0 cd0
  let q := min ab1 cd1
  (lo,min p q,max p q,hi)

def code4 (a b c d : Nat) : Nat :=
  let (a,b,c,d) := sort4 a b c d
  a + (b+1)*b/2 + (c+2)*(c+1)*c/6 + (d+3)*(d+2)*(d+1)*d/24

/-- Discard exactly monomials with a variable cubed. -/
def term (a b c d : Nat) : Sparse :=
  let (u,v,w,z) := sort4 a b c d
  if u=w ∨ v=z then [] else [(code4 a b c d,1)]

/-- Literal relation x_i x_j (x_u² + x_u x_v + x_v²). -/
def col (s : Spec) : Sparse :=
  let (u,v) := edgeAt s.1
  let i := s.2.1.val
  let j := s.2.2.val
  term i j u u ++ term i j u v ++ term i j v v

def ev (v : Sparse) (i : Nat) : Int :=
  (v.map (fun p => if p.1=i then p.2 else 0)).sum

def scale (a : Int) (v : Sparse) : Sparse :=
  v.map (fun p => (p.1,a*p.2))

def combine (l : List (Int × Spec)) : Sparse :=
  l.flatMap (fun p => scale p.1 (col p.2))

def InSpan (v : Sparse) : Prop :=
  ∃ l : List (Int × Spec), ∀ i, ev (combine l) i=ev v i

theorem ev_append (v w : Sparse) (i : Nat) :
    ev (v++w) i=ev v i+ev w i := by
  simp [ev,List.sum_append]

theorem ev_scale (a : Int) (v : Sparse) (i : Nat) :
    ev (scale a v) i=a*ev v i := by
  induction v with
  | nil => simp [ev,scale]
  | cons p ps ih =>
    by_cases h : p.1=i
    · simp [ev,scale,h] at ih ⊢
      grind
    · simp [ev,scale,h] at ih ⊢
      exact ih

theorem ev_absent (v : Sparse) (i : Nat) (h : i ∉ v.map Prod.fst) :
    ev v i=0 := by
  induction v with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.map_cons,List.mem_cons,_root_.not_or] at h
    have hh := ih h.2
    have hp : p.1 ≠ i := Ne.symm h.1
    simp [ev,hp,show (ps.map (fun p => if p.1=i then p.2 else 0)).sum=0 from hh]

def addTerm (q : Nat × Int) : Sparse → Sparse
  | [] => [q]
  | p :: ps =>
    if q.1=p.1 then (p.1,p.2+q.2) :: ps else p :: addTerm q ps

def norm : Sparse → Sparse
  | [] => []
  | q :: qs => addTerm q (norm qs)

theorem ev_addTerm (q : Nat × Int) (v : Sparse) (i : Nat) :
    ev (addTerm q v) i = ev v i + (if q.1=i then q.2 else 0) := by
  induction v with
  | nil => simp [addTerm,ev]
  | cons p ps ih =>
    by_cases h : q.1=p.1
    · simp [addTerm,h,ev]
      split <;> grind
    · simp [addTerm,h,ev] at ih ⊢
      grind

theorem ev_norm (v : Sparse) (i : Nat) : ev (norm v) i=ev v i := by
  induction v with
  | nil => rfl
  | cons q qs ih =>
    rw [norm,ev_addTerm,ih]
    simp [ev]
    grind

theorem mem_addTerm (q : Nat × Int) (v : Sparse) (i : Nat) :
    i ∈ (addTerm q v).map Prod.fst ↔ i=q.1 ∨ i ∈ v.map Prod.fst := by
  induction v with
  | nil => simp [addTerm]
  | cons p ps ih =>
    by_cases h : q.1=p.1
    · simp [addTerm,h]
    · simp [addTerm,h,ih]
      grind

theorem nodup_addTerm (q : Nat × Int) (v : Sparse)
    (h : (v.map Prod.fst).Nodup) : ((addTerm q v).map Prod.fst).Nodup := by
  induction v with
  | nil => simp [addTerm]
  | cons p ps ih =>
    simp only [List.map_cons,List.nodup_cons] at h
    by_cases he : q.1=p.1
    · simpa [addTerm,he] using h
    · simp only [addTerm,if_neg he,List.map_cons,List.nodup_cons]
      refine ⟨?_,ih h.2⟩
      rw [mem_addTerm]
      exact fun hp => hp.elim (fun h1 => he h1.symm) h.1

theorem nodup_norm (v : Sparse) : ((norm v).map Prod.fst).Nodup := by
  induction v with
  | nil => simp [norm]
  | cons q qs ih => exact nodup_addTerm q _ ih

def dot (f : Nat → Int) (v : Sparse) : Int :=
  (v.map (fun q => q.2 * f q.1)).sum

theorem dot_append (f : Nat → Int) (v w : Sparse) :
    dot f (v++w)=dot f v+dot f w := by simp [dot,List.sum_append]

theorem dot_scale (f : Nat → Int) (v : Sparse) (a : Int) :
    dot f (scale a v)=a*dot f v := by
  induction v with
  | nil => simp [dot,scale]
  | cons q qs ih =>
    simp [dot,scale] at ih ⊢
    grind

theorem dot_addTerm (f : Nat → Int) (q : Nat × Int) (v : Sparse) :
    dot f (addTerm q v)=dot f v+q.2*f q.1 := by
  induction v with
  | nil => simp [dot,addTerm]
  | cons p ps ih =>
    by_cases h : q.1=p.1
    · simp [addTerm,h,dot]
      grind
    · simp [addTerm,h,dot] at ih ⊢
      grind

theorem dot_norm (f : Nat → Int) (v : Sparse) : dot f (norm v)=dot f v := by
  induction v with
  | nil => rfl
  | cons q qs ih =>
    rw [norm,dot_addTerm,ih]
    simp [dot]
    grind

theorem dot_zero_of_nodup (f : Nat → Int) (v : Sparse)
    (h : (v.map Prod.fst).Nodup) (hz : ∀ i, ev v i=0) :
    dot f v=0 := by
  induction v with
  | nil => rfl
  | cons q qs ih =>
    simp only [List.map_cons,List.nodup_cons] at h
    have hh := hz q.1
    have ha := ev_absent qs q.1 h.1
    have hq : q.2=0 := by
      rw [show q::qs=[q]++qs from rfl,ev_append,ha] at hh
      simpa [ev] using hh
    have htail : ∀ i, ev qs i=0 := by
      intro i
      have hh := hz i
      rw [show q::qs=[q]++qs from rfl,ev_append] at hh
      simp [ev,hq] at hh
      exact hh
    have hd := ih h.2 htail
    simp [dot,hq] at hd ⊢
    exact hd

theorem dot_ext (f : Nat → Int) (v w : Sparse)
    (h : ∀ i, ev v i=ev w i) : dot f v=dot f w := by
  let z := v++scale (-1) w
  have hz : ∀ i, ev (norm z) i=0 := by
    intro i
    rw [ev_norm]
    change ev (v++scale (-1) w) i=0
    rw [ev_append,ev_scale,h]
    grind
  have hd := dot_zero_of_nodup f (norm z) (nodup_norm z) hz
  rw [dot_norm] at hd
  change dot f (v++scale (-1) w)=0 at hd
  rw [dot_append,dot_scale] at hd
  omega

def zeroTest (v : Sparse) : Bool := (norm v).all (fun p => p.2==0)

theorem zeroTest_sound (v : Sparse) (h : zeroTest v=true) :
    ∀ i, ev v i=0 := by
  intro i
  rw [←ev_norm]
  have hz : ∀ p ∈ norm v, p.2=0 := by
    intro p hp
    have hh := List.all_eq_true.mp h p hp
    simpa using hh
  generalize norm v = l at hz ⊢
  clear h v
  induction l with
  | nil => rfl
  | cons p ps ih =>
    have hp := hz p (by simp)
    have htail : ∀ p ∈ ps, p.2=0 := by
      intro p hp
      exact hz p (by simp [hp])
    have hh := ih htail
    simp [ev,hp,show (ps.map (fun p => if p.1=i then p.2 else 0)).sum=0 from hh]


theorem sort4_sorted (a b c d : Nat) :
    let (u,v,w,z) := sort4 a b c d
    u≤v ∧ v≤w ∧ w≤z := by
  simp only [sort4]
  omega

theorem sort4_counts (a b c d i : Nat) :
    let (u,v,w,z) := sort4 a b c d
    ([u,v,w,z] : List Nat).count i = ([a,b,c,d] : List Nat).count i := by
  simp only [sort4,List.count_cons,List.count_nil,Nat.min_def,Nat.max_def]
  split <;> split <;> split <;> split <;> split <;> grind

/-- All 715 sorted multisets of four indices from 0,...,9, enumerated
    in colex order, receive exactly the distinct ranks 0,...,714. -/
def tupleCodes : List Nat :=
  (List.range 10).flatMap (fun d =>
    (List.range (d+1)).flatMap (fun c =>
      (List.range (c+1)).flatMap (fun b =>
        (List.range (b+1)).map (fun a => code4 a b c d))))

theorem code_is_rank : tupleCodes = List.range 715 := by decide

def witness : Sparse := [(174, -1), (159, -1), (199, -1), (177, 1), (189, -1), (252, 1), (165, 1), (109, 1), (78, 2), (246, -1), (72, -1)]
def phi (i : Nat) : Int :=
  if Nat.testBit 5268021773708333671325994128275244359617262897217573219708917254412937434540015220282582491869210664335608911910555213681802330695236002395129264870063216574314759398382680534322667917611191434692778302661331584 i then 1 else if Nat.testBit 23763155167525970427131416197431483094878802504823846615283317461828125623066250219751071788596220662667451107246045739449127182611148960171150307359639055534631960243196274048807750993816478801498604802253258752 i then 2 else 0
def cert : List (Int × Spec) := [(-1, 1, 9, 9), (1, 2, 9, 9), (3, 4, 9, 9), (-3, 5, 9, 9), (3, 7, 9, 9), (-5, 9, 9, 9), (5, 10, 9, 9), (6, 12, 9, 9), (-2, 13, 9, 9), (-1, 14, 9, 9), (-2, 1, 8, 9), (2, 2, 8, 9), (2, 4, 8, 9), (-2, 5, 8, 9), (2, 7, 8, 9), (-2, 8, 8, 9), (-3, 9, 8, 9), (5, 12, 8, 9), (-2, 13, 8, 9), (3, 1, 8, 8), (-3, 2, 8, 8), (-2, 4, 8, 8), (2, 5, 8, 8), (-3, 9, 8, 8), (2, 10, 8, 8), (-2, 11, 8, 8), (1, 0, 7, 9), (-1, 1, 7, 9), (-1, 3, 7, 9), (-1, 4, 7, 9), (2, 5, 7, 9), (1, 9, 7, 9), (1, 10, 7, 9), (-2, 11, 7, 9), (1, 0, 7, 8), (1, 1, 7, 8), (-2, 2, 7, 8), (-1, 3, 7, 8), (1, 4, 7, 8), (-1, 12, 7, 8), (-1, 13, 7, 8), (2, 14, 7, 8), (4, 0, 7, 7), (-1, 2, 7, 7), (-1, 3, 7, 7), (1, 5, 7, 7), (-3, 6, 7, 7), (-1, 7, 7, 7), (1, 8, 7, 7), (-3, 12, 7, 7), (-1, 0, 6, 9), (2, 1, 6, 9), (-1, 2, 6, 9), (1, 6, 6, 9), (-2, 7, 6, 9), (1, 8, 6, 9), (-2, 9, 6, 9), (2, 11, 6, 9), (-1, 0, 6, 8), (1, 1, 6, 8), (1, 6, 6, 8), (-1, 7, 6, 8), (-3, 9, 6, 8), (2, 10, 6, 8), (1, 11, 6, 8), (2, 12, 6, 8), (-2, 13, 6, 8), (-1, 0, 6, 7), (1, 2, 6, 7), (1, 6, 6, 7), (-1, 7, 6, 7), (-1, 10, 6, 7), (1, 11, 6, 7), (1, 13, 6, 7), (-1, 14, 6, 7), (3, 2, 6, 6), (1, 3, 5, 9), (-1, 4, 5, 9), (-1, 6, 5, 9), (1, 8, 5, 9), (-1, 9, 5, 9), (1, 10, 5, 9), (1, 12, 5, 9), (-1, 14, 5, 9), (1, 3, 5, 8), (-2, 4, 5, 8), (1, 5, 5, 8), (-1, 6, 5, 8), (-1, 7, 5, 8), (2, 8, 5, 8), (-3, 9, 5, 8), (3, 10, 5, 8), (3, 12, 5, 8), (-1, 13, 5, 8), (-2, 14, 5, 8), (3, 0, 5, 7), (1, 3, 5, 7), (-1, 5, 5, 7), (-4, 6, 5, 7), (1, 8, 5, 7), (-1, 9, 5, 7), (1, 11, 5, 7), (1, 12, 5, 7), (-1, 14, 5, 7), (3, 1, 5, 6), (-3, 4, 5, 6), (1, 7, 5, 6), (-1, 8, 5, 6), (-1, 9, 5, 6), (2, 10, 5, 6), (-1, 11, 5, 6), (-2, 12, 5, 6), (1, 13, 5, 6), (1, 14, 5, 6), (3, 1, 5, 5), (-3, 4, 5, 5), (-3, 7, 5, 5), (-3, 10, 5, 5), (3, 11, 5, 5), (-3, 5, 4, 5), (3, 11, 4, 5), (-3, 5, 4, 4), (3, 11, 4, 4), (-3, 2, 3, 8), (3, 1, 3, 7), (-3, 12, 3, 7), (-3, 9, 3, 6), (3, 12, 3, 6), (3, 1, 2, 8), (-3, 12, 2, 8), (3, 1, 2, 6), (-3, 12, 2, 6), (3, 1, 2, 5), (-3, 9, 2, 5), (6, 1, 2, 2), (-6, 12, 2, 2), (3, 4, 1, 9), (-3, 5, 1, 9), (3, 7, 1, 9), (3, 10, 1, 9), (-3, 5, 1, 6), (3, 11, 1, 6), (-3, 0, 1, 1), (3, 6, 1, 1), (-3, 1, 0, 7)]

theorem checked_relation : zeroTest (combine cert ++ scale (-3) witness)=true := by
  decide

theorem checked_witness : dot phi witness % 3 = 2 := by decide

theorem checked_col_0 : ∀ i j : Fin 10, dot phi (col (0,i,j)) % 3 = 0 := by decide
theorem checked_col_1 : ∀ i j : Fin 10, dot phi (col (1,i,j)) % 3 = 0 := by decide
theorem checked_col_2 : ∀ i j : Fin 10, dot phi (col (2,i,j)) % 3 = 0 := by decide
theorem checked_col_3 : ∀ i j : Fin 10, dot phi (col (3,i,j)) % 3 = 0 := by decide
theorem checked_col_4 : ∀ i j : Fin 10, dot phi (col (4,i,j)) % 3 = 0 := by decide
theorem checked_col_5 : ∀ i j : Fin 10, dot phi (col (5,i,j)) % 3 = 0 := by decide
theorem checked_col_6 : ∀ i j : Fin 10, dot phi (col (6,i,j)) % 3 = 0 := by decide
theorem checked_col_7 : ∀ i j : Fin 10, dot phi (col (7,i,j)) % 3 = 0 := by decide
theorem checked_col_8 : ∀ i j : Fin 10, dot phi (col (8,i,j)) % 3 = 0 := by decide
theorem checked_col_9 : ∀ i j : Fin 10, dot phi (col (9,i,j)) % 3 = 0 := by decide
theorem checked_col_10 : ∀ i j : Fin 10, dot phi (col (10,i,j)) % 3 = 0 := by decide
theorem checked_col_11 : ∀ i j : Fin 10, dot phi (col (11,i,j)) % 3 = 0 := by decide
theorem checked_col_12 : ∀ i j : Fin 10, dot phi (col (12,i,j)) % 3 = 0 := by decide
theorem checked_col_13 : ∀ i j : Fin 10, dot phi (col (13,i,j)) % 3 = 0 := by decide
theorem checked_col_14 : ∀ i j : Fin 10, dot phi (col (14,i,j)) % 3 = 0 := by decide

theorem checked_cols (s : Spec) : dot phi (col s) % 3=0 := by
  rcases s with ⟨e,i,j⟩
  have he : e=0 ∨ e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 ∨ e=6 ∨ e=7 ∨
      e=8 ∨ e=9 ∨ e=10 ∨ e=11 ∨ e=12 ∨ e=13 ∨ e=14 := by
    omega
  rcases he with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    subst e
  · exact checked_col_0 i j
  · exact checked_col_1 i j
  · exact checked_col_2 i j
  · exact checked_col_3 i j
  · exact checked_col_4 i j
  · exact checked_col_5 i j
  · exact checked_col_6 i j
  · exact checked_col_7 i j
  · exact checked_col_8 i j
  · exact checked_col_9 i j
  · exact checked_col_10 i j
  · exact checked_col_11 i j
  · exact checked_col_12 i j
  · exact checked_col_13 i j
  · exact checked_col_14 i j

theorem dot_combine (l : List (Int × Spec)) :
    dot phi (combine l) % 3=0 := by
  induction l with
  | nil => rfl
  | cons p ps ih =>
    change dot phi (scale p.1 (col p.2) ++ combine ps) % 3 = 0
    rw [dot_append,dot_scale]
    have hh := checked_cols p.2
    have h1 : dot phi (col p.2) = 3 * (dot phi (col p.2) / 3) := by omega
    rw [h1]
    have h2 : p.1 * (3 * (dot phi (col p.2) / 3)) =
        3*(p.1*(dot phi (col p.2) / 3)) := by grind
    rw [h2]
    omega

/-- Literal integral degree-four relation quotient has a nonzero order-three element. -/
theorem torsion_order_three :
    InSpan (scale 3 witness) ∧ ¬ InSpan witness := by
  constructor
  · refine ⟨cert,?_⟩
    intro i
    have h := zeroTest_sound _ checked_relation i
    rw [ev_append,ev_scale] at h
    rw [ev_scale]
    omega
  · rintro ⟨l,h⟩
    have h1 := dot_ext phi (combine l) witness h
    have h2 := dot_combine l
    have h3 := checked_witness
    omega

end CubicShore57
#print axioms CubicShore57.torsion_order_three
#print axioms CubicShore57.sort4_sorted
#print axioms CubicShore57.sort4_counts
#print axioms CubicShore57.code_is_rank
