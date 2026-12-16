import Std

namespace ZhaoNecklace

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def mul (M N : Mat) : Mat :=
  ⟨M.a*N.a+M.b*N.c, M.a*N.b+M.b*N.d,
   M.c*N.a+M.d*N.c, M.c*N.b+M.d*N.d⟩

def eye : Mat := ⟨1,0,0,1⟩
def trace (M : Mat) : Int := M.a+M.d
def det (M : Mat) : Int := M.a*M.d-M.b*M.c

def pow (M : Mat) : Nat → Mat
  | 0 => eye
  | n+1 => mul (pow M n) M

theorem mul_assoc (A B C : Mat) : mul (mul A B) C = mul A (mul B C) := by
  cases A; cases B; cases C
  simp [mul]
  all_goals grind

theorem mul_eye (A : Mat) : mul A eye = A := by
  cases A; simp [mul, eye]

theorem eye_mul (A : Mat) : mul eye A = A := by
  cases A; simp [mul, eye]

theorem det_mul (A B : Mat) : det (mul A B) = det A * det B := by
  cases A; cases B
  simp [det, mul]
  grind

theorem det_pow (A : Mat) (n : Nat) : det (pow A n) = det A ^ n := by
  induction n with
  | zero => simp [pow, det, eye]
  | succ n ih => simp [pow, det_mul, ih, Int.pow_succ]

theorem pow_add (A : Mat) (m n : Nat) : pow A (m+n) = mul (pow A m) (pow A n) := by
  induction n with
  | zero => simp [pow, mul_eye]
  | succ n ih =>
    change mul (pow A (m+n)) A = mul (pow A m) (mul (pow A n) A)
    rw [ih, mul_assoc]

theorem trace_square (A : Mat) : trace (mul A A) = trace A ^ 2 - 2*det A := by
  cases A
  simp [trace, det, mul, Int.pow_succ]
  grind

def T : Mat := ⟨10,6,4,4⟩
def count (m : Nat) : Int := trace (pow T m)

theorem Tdet : det T = 16 := by decide

theorem count_double (m : Nat) : count (m+m) = count m ^ 2 - 2*16^m := by
  unfold count
  rw [pow_add, trace_square, det_pow, Tdet]

theorem count_double_strict (m : Nat) : count (m+m) < count m ^ 2 := by
  rw [count_double]
  have hp : (0:Int) < 16^m := Int.pow_pos (by decide : (0:Int) < 16)
  omega

-- Enumeration directly from the eight internal block edges.
-- bits a,b,c,d,p,q = 0,1,2,3,4,5.
def blockEdges : List (Nat × Nat) := [(0,2),(0,3),(1,2),(1,3),(2,3),(0,4),(1,5),(4,5)]
def valid (s : Nat) : Bool := blockEdges.all fun (u,v) => !(s.testBit u && s.testBit v)
def W (x y : Bool) : Nat := ((List.range 64).filter fun s => valid s && (s.testBit 4 == x) && (s.testBit 5 == y)).length

theorem block_weights : W false false = 6 ∧ W false true = 4 ∧ W true false = 4 ∧ W true true = 0 := by decide

def compat (x y : Bool) : Nat := if x && y then 0 else 1

def transfer (x z : Bool) : Nat := W x false * compat false z + W x true * compat true z

theorem block_transfer : transfer false false = 10 ∧ transfer false true = 6 ∧ transfer true false = 4 ∧ transfer true true = 4 := by decide

-- Explicit lists of masks for a sequence of blocks with prescribed p-state
-- of its first block and prescribed p-state of the next block.
def options (x z : Bool) : List Nat := (List.range 64).filter fun s =>
  valid s && (s.testBit 4 == x) && !(s.testBit 5 && z)

def prepend (ss : List Nat) (ls : List (List Nat)) : List (List Nat) :=
  ss.flatMap fun s => ls.map fun l => s::l

def paths : Nat → Bool → Bool → List (List Nat)
  | 0, x, z => if x = z then [[]] else []
  | n+1, x, z => prepend (options x false) (paths n false z) ++
                  prepend (options x true) (paths n true z)

theorem prepend_length (ss : List Nat) (ls : List (List Nat)) :
    (prepend ss ls).length = ss.length * ls.length := by
  induction ss with
  | nil => simp [prepend]
  | cons s ss ih =>
    simp only [prepend, List.flatMap_cons, List.length_append, List.length_map,
      List.length_cons]
    change ls.length + (prepend ss ls).length = (ss.length+1)*ls.length
    rw [ih]
    grind

def entry (A : Mat) (x z : Bool) : Int :=
  match x,z with
  | false,false => A.a
  | false,true => A.b
  | true,false => A.c
  | true,true => A.d

theorem options_length (x z : Bool) : (options x z).length = (entry T x z).toNat := by
  cases x <;> cases z <;> decide

theorem options_length_int (x z : Bool) : ((options x z).length : Int) = entry T x z := by
  cases x <;> cases z <;> decide

theorem pow_succ_left (A : Mat) (n : Nat) : pow A (n+1) = mul A (pow A n) := by
  induction n with
  | zero => simp [pow, mul_eye, eye_mul]
  | succ n ih =>
    change mul (pow A (n+1)) A = mul A (mul (pow A n) A)
    rw [ih, mul_assoc]

theorem entry_mul (A B : Mat) (x z : Bool) :
    entry (mul A B) x z = entry A x false * entry B false z + entry A x true * entry B true z := by
  cases x <;> cases z <;> rfl

theorem paths_length (n : Nat) (x z : Bool) : ((paths n x z).length : Int) = entry (pow T n) x z := by
  induction n generalizing x z with
  | zero => cases x <;> cases z <;> decide
  | succ n ih =>
    simp only [paths, List.length_append, prepend_length, Int.natCast_add, Int.natCast_mul]
    rw [options_length_int, options_length_int, ih, ih, pow_succ_left, entry_mul]

theorem options_nodup (x z : Bool) : (options x z).Nodup := by
  unfold options
  exact List.Nodup.sublist List.filter_sublist List.nodup_range

theorem prepend_mem {ss : List Nat} {ls : List (List Nat)} {l : List Nat} :
    l ∈ prepend ss ls ↔ ∃ s ∈ ss, ∃ t ∈ ls, s::t = l := by
  simp [prepend, List.mem_flatMap, List.mem_map]

theorem prepend_nodup (ss : List Nat) (ls : List (List Nat))
    (hs : ss.Nodup) (hl : ls.Nodup) : (prepend ss ls).Nodup := by
  induction ss with
  | nil => simp [prepend]
  | cons s ss ih =>
    obtain ⟨hs1,hs2⟩ := List.nodup_cons.mp hs
    change ((ls.map fun l => s::l) ++ prepend ss ls).Nodup
    rw [List.nodup_append]
    refine ⟨?_,ih hs2,?_⟩
    · unfold List.Nodup at *
      rw [List.pairwise_map]
      apply hl.imp
      simp
    · intro a ha b hb heq
      obtain ⟨l,hl',rfl⟩ := List.mem_map.mp ha
      obtain ⟨t,ht,u,hu,rfl⟩ := prepend_mem.mp hb
      have : s = t := (List.cons.inj heq).1
      exact hs1 (this ▸ ht)

-- A path is a word of actual block masks, with every adjacency constraint.
def admissible : List Nat → Bool → Bool → Prop
  | [], x, z => x = z
  | s::ls, x, z => ∃ y : Bool, s ∈ options x y ∧ admissible ls y z

theorem paths_mem (n : Nat) (x z : Bool) (l : List Nat) :
    l ∈ paths n x z ↔ l.length = n ∧ admissible l x z := by
  induction n generalizing x z l with
  | zero =>
    cases l <;> simp [paths, admissible]
  | succ n ih =>
    cases l with
    | nil => simp [paths, prepend_mem]
    | cons s ls =>
      simp only [paths, List.mem_append, prepend_mem, List.cons.injEq,
        List.length_cons, Nat.succ.injEq, admissible]
      constructor
      · intro h
        rcases h with ⟨t,ht,u,hu,heq1,heq2⟩|⟨t,ht,u,hu,heq1,heq2⟩
        · subst t; subst u
          have ⟨h1,h2⟩ := (ih false z ls).mp hu
          exact ⟨h1, false, ht, h2⟩
        · subst t; subst u
          have ⟨h1,h2⟩ := (ih true z ls).mp hu
          exact ⟨h1, true, ht, h2⟩
      · intro ⟨h,y,hs,hl⟩
        cases y
        · exact Or.inl ⟨s,hs,ls,(ih false z ls).mpr ⟨h,hl⟩,rfl,rfl⟩
        · exact Or.inr ⟨s,hs,ls,(ih true z ls).mpr ⟨h,hl⟩,rfl,rfl⟩

theorem admissible_start_unique (l : List Nat) (x y z : Bool)
    (hx : admissible l x z) (hy : admissible l y z) : x = y := by
  cases l with
  | nil => exact hx.trans hy.symm
  | cons s ls =>
    obtain ⟨u,hu,_⟩ := hx
    obtain ⟨v,hv,_⟩ := hy
    simp [options] at hu hv
    grind

theorem paths_nodup (n : Nat) (x z : Bool) : (paths n x z).Nodup := by
  induction n generalizing x z with
  | zero => cases x <;> cases z <;> decide
  | succ n ih =>
    rw [paths, List.nodup_append]
    refine ⟨prepend_nodup _ _ (options_nodup _ _) (ih _ _),
            prepend_nodup _ _ (options_nodup _ _) (ih _ _), ?_⟩
    intro a ha b hb hab
    obtain ⟨s,hs,l,hl,rfl⟩ := prepend_mem.mp ha
    obtain ⟨t,ht,k,hk,rfl⟩ := prepend_mem.mp hb
    have heq : l=k := (List.cons.inj hab).2
    subst k
    have hfalse := ((paths_mem n false z l).mp hl).2
    have htrue := ((paths_mem n true z l).mp hk).2
    have he : false = true := admissible_start_unique l false true z hfalse htrue
    contradiction

def rings (m : Nat) : List (List Nat) := paths m false false ++ paths m true true

theorem rings_count (m : Nat) : ((rings m).length : Int) = count m := by
  simp only [rings, List.length_append, Int.natCast_add, paths_length, count, trace, entry]

theorem rings_mem (m : Nat) (l : List Nat) :
    l ∈ rings m ↔ l.length = m ∧ ∃ x : Bool, admissible l x x := by
  simp only [rings, List.mem_append, paths_mem]
  constructor
  · intro h
    rcases h with ⟨h,ha⟩|⟨h,ha⟩
    · exact ⟨h,false,ha⟩
    · exact ⟨h,true,ha⟩
  · intro ⟨h,x,ha⟩
    cases x
    · exact Or.inl ⟨h,ha⟩
    · exact Or.inr ⟨h,ha⟩

-- For positive m the initial p-bit determines the endpoint state uniquely.
theorem rings_nodup (m : Nat) (hm : 0 < m) : (rings m).Nodup := by
  rw [rings, List.nodup_append]
  refine ⟨paths_nodup _ _ _, paths_nodup _ _ _, ?_⟩
  intro l hl k hk heq
  subst k
  obtain ⟨h1,h2⟩ := (paths_mem m false false l).mp hl
  obtain ⟨_,h3⟩ := (paths_mem m true true l).mp hk
  cases l with
  | nil => simp at h1; omega
  | cons s ls =>
    obtain ⟨u,hu,_⟩ := h2
    obtain ⟨v,hv,_⟩ := h3
    simp [options] at hu hv
    grind

theorem rings_double_strict (m : Nat) : ((rings (m+m)).length : Int) < ((rings m).length : Int)^2 := by
  rw [rings_count, rings_count]
  exact count_double_strict m

-- The strict improvement applies to every nonempty disjoint union by
-- componentwise doubling. Counts are positive because empty masks are valid.
theorem paths_empty_masks (n : Nat) : List.replicate n 0 ∈ paths n false false := by
  induction n with
  | zero => simp [paths]
  | succ n ih =>
    rw [paths, List.mem_append]
    left
    apply prepend_mem.mpr
    refine ⟨0, ?_, List.replicate n 0, ih, ?_⟩
    · decide
    · rfl

theorem count_pos (m : Nat) : 0 < count m := by
  have h : List.replicate m 0 ∈ rings m := by
    simp only [rings, List.mem_append]
    exact Or.inl (paths_empty_masks m)
  have hn := List.length_pos_of_mem h
  rw [← rings_count]
  omega

def unionCount : List Nat → Int
  | [] => 1
  | m::ms => count m * unionCount ms

def doubled : List Nat → List Nat := List.map fun m => m+m

theorem unionCount_pos (ms : List Nat) : 0 < unionCount ms := by
  induction ms with
  | nil => decide
  | cons m ms ih =>
    simp only [unionCount]
    exact Int.mul_pos (count_pos m) ih

theorem doubled_le (ms : List Nat) : unionCount (doubled ms) ≤ unionCount ms ^ 2 := by
  induction ms with
  | nil => decide
  | cons m ms ih =>
    have hp := unionCount_pos ms
    have hq := count_pos (m+m)
    have hlt := count_double_strict m
    have hc := count_pos m
    change count (m+m) * unionCount (doubled ms) ≤ (count m * unionCount ms)^2
    have h1 := Int.mul_le_mul_of_nonneg_left ih (Int.le_of_lt hq)
    have h2 := Int.mul_le_mul_of_nonneg_right (Int.le_of_lt hlt) (Int.le_of_lt (Int.mul_pos hp hp))
    rw [show (unionCount ms)^2 = unionCount ms*unionCount ms by grind] at h1
    have h3 := Int.le_trans h1 h2
    calc
      _ ≤ count m ^ 2 * (unionCount ms*unionCount ms) := h3
      _ = _ := by grind

theorem doubled_strict (ms : List Nat) (hne : ms ≠ []) :
    unionCount (doubled ms) < unionCount ms ^ 2 := by
  cases ms with
  | nil => contradiction
  | cons m ms =>
    have ih := doubled_le ms
    have hp := unionCount_pos ms
    have hq := count_pos (m+m)
    have hlt := count_double_strict m
    change count (m+m) * unionCount (doubled ms) < (count m * unionCount ms)^2
    have h1 := Int.mul_le_mul_of_nonneg_left ih (Int.le_of_lt hq)
    have h2 := Int.mul_lt_mul_of_pos_right hlt (Int.mul_pos hp hp)
    rw [show (unionCount ms)^2 = unionCount ms*unionCount ms by grind] at h1
    have h3 := Int.lt_of_le_of_lt h1 h2
    calc
      _ < count m ^ 2 * (unionCount ms*unionCount ms) := h3
      _ = _ := by grind

end ZhaoNecklace
