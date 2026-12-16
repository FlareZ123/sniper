import Std

/-! Literal integral capped-core presentation. The mixed radix code
 t + 3*p + 9*s + 36*a + 108*b + 324*c ranges from 0 to 1943.
The first five axes have lengths 3,3,4,3,3. c=0,1,2,3,4,5
means v0,v1,w0,v2,w1,w2 of X3; xv2=2*w2. -/
namespace CactusWitnessOrder72
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Vec := List (Nat × Int)

def degree (v : Nat) : Nat := v%3+(v/3)%3+(v/9)%4+(v/36)%3+(v/108)%3+
  ([0,1,1,2,2,3] : List Nat)[v/324]!

def x (i v : Nat) : Option (Nat × Int) :=
  match i with
  | 0 => if v%3<2 then some (v+1,1) else none
  | 1 => if (v/3)%3<2 then some (v+3,1) else none
  | 2 => if (v/9)%4<3 then some (v+9,1) else none
  | 3 => if (v/36)%3<2 then some (v+36,1) else none
  | 4 => if (v/108)%3<2 then some (v+108,1) else none
  | 5 => match v/324 with
      | 0 => some (v+324,1)
      | 1 => some (v+648,1)
      | 2 => some (v+648,1)
      | 3 => some (v+648,2)
      | 4 => some (v+324,1)
      | _ => none
  | _ => none

def powX (i : Nat) : Nat → Nat → Option (Nat × Int)
  | 0, v => some (v,1)
  | k+1, v => do
      let (w,b) ← x i v
      let (u,c) ← powX i k w
      pure (u,b*c)

def hcol (i j v : Nat) : Vec :=
  (List.range 4).filterMap fun k => do
    let (w,b) ← powX i k v
    let (u,c) ← powX j (3-k) w
    pure (u,b*c)

def edges : List (Nat × Nat) := [(0,1),(1,2),(2,0),(2,3),(3,4),(4,5),(5,2)]
def basis4 := (List.range 1944).filter (fun v => degree v == 4)
def basis7 := (List.range 1944).filter (fun v => degree v == 7)
def cols : List Vec := edges.flatMap fun (i,j) => basis4.map (hcol i j)

def coeff (v : Nat) (s : Vec) : Int :=
  (s.map (fun (w,b) => if v=w then b else 0)).sum

def eval (f s : Vec) : Int :=
  (s.map (fun (v,c) => c * coeff v f)).sum

def u : Vec := [(878, -1),
  (1346, 1)]

def f : Vec := [(1747, 2),
  (1741, 1),
  (1739, 2),
  (1735, 1),
  (1733, 3),
  (1531, 2),
  (1201, 2),
  (1525, 3),
  (1523, 2),
  (1195, 2),
  (1519, 3),
  (1193, 2),
  (1517, 1),
  (1459, 2),
  (1451, 2),
  (1432, 2),
  (1102, 2),
  (1426, 3),
  (1424, 2),
  (1096, 2),
  (1420, 3),
  (1094, 2),
  (1418, 1),
  (919, 2),
  (913, 3),
  (911, 2),
  (892, 2),
  (562, 2),
  (886, 1),
  (884, 2),
  (556, 2),
  (880, 1),
  (554, 2),
  (878, 3),
  (847, 2),
  (841, 1),
  (839, 2),
  (820, 2),
  (814, 3),
  (812, 2),
  (808, 3),
  (806, 1)]

def combination : List (Nat × Nat × Nat × Int) := [(2, 3, 1081, 1),
  (2, 3, 1083, -1),
  (3, 4, 28, 1),
  (3, 4, 30, -1),
  (2, 3, 226, -1),
  (2, 3, 228, 1),
  (3, 4, 47, -1),
  (3, 4, 51, 1),
  (2, 0, 288, 1),
  (1, 2, 288, -1),
  (3, 4, 343, 1),
  (3, 4, 345, -1),
  (0, 1, 873, -2),
  (2, 0, 867, -2),
  (1, 2, 865, 2),
  (4, 5, 55, -1),
  (4, 5, 57, 1),
  (0, 1, 1341, 2),
  (1, 2, 1333, -2),
  (2, 0, 1335, 2),
  (5, 2, 694, 2),
  (5, 2, 696, -2),
  (5, 2, 127, -1),
  (5, 2, 129, 1),
  (5, 2, 181, -1),
  (5, 2, 183, 1),
  (4, 5, 667, 2),
  (4, 5, 669, -2),
  (5, 2, 865, -2),
  (5, 2, 867, 2),
  (3, 4, 1621, 2),
  (3, 4, 1623, -2),
  (4, 5, 766, 2),
  (4, 5, 768, -2),
  (4, 5, 793, -2),
  (4, 5, 795, 2)]

def rhs : Vec := combination.flatMap fun (i,j,v,a) =>
  (hcol i j v).map fun (w,b) => (w,a*b)

def scale (k : Int) (s : Vec) : Vec := s.map fun (v,b) => (v,k*b)

def addTerm (v : Nat) (b : Int) : Vec → Vec
  | [] => if b=0 then [] else [(v,b)]
  | (w,c)::s => if v=w then (if b+c=0 then s else (w,b+c)::s)
                else (w,c)::addTerm v b s

def normalize (s : Vec) : Vec := s.foldl (fun r (v,b) => addTerm v b r) []

theorem basis_sizes : basis4.length = 146 ∧ basis7.length = 342 := by decide

theorem combo_valid : combination.all (fun (i,j,v,_) =>
    edges.contains (i,j) && v<1944 && degree v == 4) = true := by decide

theorem exact_relation : normalize (rhs ++ scale (-4) u) = [] := by decide

theorem supports_grade7 : (u ++ f ++ rhs).all (fun (v,_) => v<1944 && degree v == 7) = true := by decide

theorem functional_unit : eval u f % 4 = 1 := by decide

theorem edge0 : basis4.all (fun v => eval (hcol 0 1 v) f % 4 == 0) = true := by decide

theorem edge1 : basis4.all (fun v => eval (hcol 1 2 v) f % 4 == 0) = true := by decide

theorem edge2 : basis4.all (fun v => eval (hcol 2 0 v) f % 4 == 0) = true := by decide

theorem edge3 : basis4.all (fun v => eval (hcol 2 3 v) f % 4 == 0) = true := by decide

theorem edge4 : basis4.all (fun v => eval (hcol 3 4 v) f % 4 == 0) = true := by decide

theorem edge5 : basis4.all (fun v => eval (hcol 4 5 v) f % 4 == 0) = true := by decide

theorem edge6 : basis4.all (fun v => eval (hcol 5 2 v) f % 4 == 0) = true := by decide

-- Lattice semantics: a vector is represented by its full coefficient
-- function. Membership is an arbitrary finite integer linear combination
-- of actual homogeneous relation columns.
def EqVec (s t : Vec) : Prop := ∀ v, coeff v s = coeff v t

def sumComb (ls : List (Int × Vec)) : Vec :=
  ls.flatMap fun (k,c) => scale k c

def Rel (s : Vec) : Prop := ∃ ls : List (Int × Vec),
  (∀ a ∈ ls, a.2 ∈ cols) ∧ EqVec s (sumComb ls)

theorem coeff_nil (v : Nat) : coeff v [] = 0 := rfl

theorem coeff_cons (v w : Nat) (a : Int) (s : Vec) :
    coeff v ((w,a)::s) = (if v=w then a else 0) + coeff v s := by
  simp [coeff]

theorem coeff_append (v : Nat) (s t : Vec) :
    coeff v (s ++ t) = coeff v s + coeff v t := by
  simp [coeff, List.sum_append]

theorem coeff_scale (v : Nat) (k : Int) (s : Vec) :
    coeff v (scale k s) = k * coeff v s := by
  induction s with
  | nil => simp [scale,coeff]
  | cons a s ih =>
    rcases a with ⟨w,b⟩
    simp only [scale,List.map_cons,coeff_cons]
    change (if v=w then k*b else 0) + coeff v (scale k s) =
      k*((if v=w then b else 0)+coeff v s)
    rw [ih,Int.mul_add]
    split <;> simp_all

theorem coeff_addTerm (w v : Nat) (b : Int) (s : Vec) :
    coeff w (addTerm v b s) = coeff w s + (if w=v then b else 0) := by
  induction s with
  | nil =>
    simp only [addTerm, coeff_nil]
    split <;> simp_all [coeff]
  | cons a s ih =>
    rcases a with ⟨z,c⟩
    simp only [addTerm]
    by_cases h : v=z
    · subst z
      simp only [if_pos rfl]
      by_cases hbc : b+c=0
      · simp only [hbc,if_pos,coeff_cons]
        by_cases hw : w=v <;> simp [coeff_cons, hw] <;> omega
      · simp only [hbc,if_false,coeff_cons]
        by_cases hw : w=v <;> simp [coeff_cons, hw] <;> omega
    · simp only [h,if_false,coeff_cons,ih]
      omega

theorem fold_coeff (w : Nat) (s init : Vec) :
    coeff w (s.foldl (fun r (v,b) => addTerm v b r) init) =
      coeff w init + coeff w s := by
  induction s generalizing init with
  | nil => simp [coeff]
  | cons a s ih =>
    rcases a with ⟨v,b⟩
    simp only [List.foldl_cons,ih,coeff_addTerm,coeff_cons]
    omega

theorem normalize_coeff (w : Nat) (s : Vec) :
    coeff w (normalize s) = coeff w s := by
  simp [normalize,fold_coeff,coeff_nil]

theorem exact_coeff_relation : EqVec (scale 4 u) rhs := by
  intro v
  have h := normalize_coeff v (rhs ++ scale (-4) u)
  rw [exact_relation, coeff_nil,coeff_append,coeff_scale] at h
  rw [coeff_scale]
  omega

def chosen : List (Int × Vec) := combination.map fun (i,j,v,a) => (a,hcol i j v)

theorem chosen_sum : sumComb chosen = rhs := by
  unfold chosen sumComb rhs scale
  rw [List.flatMap_map]

theorem chosen_valid : ∀ a ∈ chosen, a.2 ∈ cols := by
  intro a ha
  rw [chosen,List.mem_map] at ha
  obtain ⟨q,hq,rfl⟩ := ha
  rcases q with ⟨i,j,v,k⟩
  have h := (List.all_eq_true.mp combo_valid) _ hq
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  have he : (i,j) ∈ edges := by simpa using h.1.1
  have hv : v ∈ basis4 := by
    simp [basis4,h.1.2,h.2]
  exact List.mem_flatMap.mpr ⟨(i,j),he,List.mem_map.mpr ⟨v,hv,rfl⟩⟩

theorem four_in_span : Rel (scale 4 u) :=
  ⟨chosen, chosen_valid, by rw [chosen_sum]; exact exact_coeff_relation⟩

theorem eval_equiv (s t f : Vec) (h : EqVec s t) : eval s f = eval t f := by
  unfold eval
  congr 1
  apply List.map_congr_left
  intro x hx
  rcases x with ⟨v,b⟩
  change b * coeff v s = b * coeff v t
  rw [h v]

theorem eval_append (s t f : Vec) : eval (s++t) f = eval s f + eval t f := by
  induction f with
  | nil => simp [eval]
  | cons a f ih =>
    rcases a with ⟨v,b⟩
    simp only [eval,List.map_cons,List.sum_cons,coeff_append,Int.mul_add] at *
    omega

theorem eval_scale (k : Int) (s f : Vec) : eval (scale k s) f = k * eval s f := by
  induction f with
  | nil => simp [eval]
  | cons a f ih =>
    rcases a with ⟨v,b⟩
    simp only [eval,List.map_cons,List.sum_cons,coeff_scale] at *
    rw [ih,Int.mul_add]
    rw [Int.mul_left_comm b k]

theorem col_annihilated (c : Vec) (hc : c ∈ cols) : eval c f % 4 = 0 := by
  rw [cols,List.mem_flatMap] at hc
  obtain ⟨e,he,hc⟩ := hc
  rcases e with ⟨i,j⟩
  rw [List.mem_map] at hc
  obtain ⟨v,hv,rfl⟩ := hc
  have H0 := List.all_eq_true.mp edge0 v hv
  have H1 := List.all_eq_true.mp edge1 v hv
  have H2 := List.all_eq_true.mp edge2 v hv
  have H3 := List.all_eq_true.mp edge3 v hv
  have H4 := List.all_eq_true.mp edge4 v hv
  have H5 := List.all_eq_true.mp edge5 v hv
  have H6 := List.all_eq_true.mp edge6 v hv
  simp only [edges,List.mem_cons,List.mem_nil_iff,or_false] at he
  rcases he with h|h|h|h|h|h|h <;> cases h <;> simp_all

theorem comb_annihilated (ls : List (Int × Vec)) (h : ∀ a ∈ ls, a.2 ∈ cols) :
    eval (sumComb ls) f % 4 = 0 := by
  induction ls with
  | nil => change eval [] f % 4 = 0
           have hzero : ∀ g : Vec, eval [] g = 0 := by
             intro g; induction g with
             | nil => rfl
             | cons a g ih => simp only [eval,List.map_cons,List.sum_cons,coeff_nil,Int.mul_zero] at *; omega
           rw [hzero]; decide
  | cons a ls ih =>
    rcases a with ⟨k,c⟩
    have hc := col_annihilated c (h (k,c) (List.mem_cons_self ..))
    have ht := ih (fun a ha => h a (List.mem_cons_of_mem _ ha))
    simp only [sumComb,List.flatMap_cons,eval_append,eval_scale]
    change (k * eval c f + eval (sumComb ls) f) % 4 = 0
    rw [Int.add_emod,Int.mul_emod, hc,ht]
    simp

theorem rel_annihilated (s : Vec) (h : Rel s) : eval s f % 4 = 0 := by
  obtain ⟨ls,hl,he⟩ := h
  rw [eval_equiv s (sumComb ls) f he]
  exact comb_annihilated ls hl

theorem exact_order_four : Rel (scale 4 u) ∧
    ∀ k : Int, 0 < k → k < 4 → ¬ Rel (scale k u) := by
  refine ⟨four_in_span, ?_⟩
  intro k hk hk4 h
  have z := rel_annihilated _ h
  rw [eval_scale,Int.mul_emod,functional_unit,Int.mul_one] at z
  omega

#print axioms exact_order_four
#print axioms rel_annihilated
#print axioms four_in_span
#print axioms basis_sizes
#print axioms combo_valid
#print axioms exact_relation
#print axioms supports_grade7
#print axioms functional_unit
#print axioms edge0
#print axioms edge1
#print axioms edge2
#print axioms edge3
#print axioms edge4
#print axioms edge5
#print axioms edge6
end CactusWitnessOrder72
