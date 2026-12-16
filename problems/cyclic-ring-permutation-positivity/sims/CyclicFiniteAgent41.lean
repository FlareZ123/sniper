import Std

namespace CyclicFinite
abbrev Point (n : Nat) := Fin n × Fin n
abbrev Opt (n : Nat) := Fin n × List (Fin n)
def zval {n : Nat} (x : Fin n) : Int := Int.ofNat x.val

def det {n : Nat} (p q r : Point n) : Int :=
  (zval q.1-zval p.1)*(zval r.2-zval p.2) -
  (zval r.1-zval p.1)*(zval q.2-zval p.2)

def good {n : Nat} (p q r : Point n) : Bool :=
  decide (p.1=q.1 ∨ p.1=r.1 ∨ q.1=r.1 ∨ det p q r % (n : Int) ≠ 0)

def Arc {n : Nat} (f : Fin n → Fin n) : Prop :=
  ∀ x y z, good (x,f x) (y,f y) (z,f z) = true

theorem arc_iff {n : Nat} (f : Fin n → Fin n) : Arc f ↔
    ∀ x y z : Fin n, x ≠ y → x ≠ z → y ≠ z →
      det (x,f x) (y,f y) (z,f z) % (n : Int) ≠ 0 := by
  constructor
  · intro h x y z hxy hxz hyz
    have H := h x y z
    simp [good,hxy,hxz,hyz] at H
    exact H
  · intro h x y z
    by_cases hxy : x=y
    · simp [good,hxy]
    by_cases hxz : x=z
    · simp [good,hxz]
    by_cases hyz : y=z
    · simp [good,hyz]
    simp [good,hxy,hxz,hyz,h x y z hxy hxz hyz]

def prune {n : Nat} (p : Point n) (ps : List (Point n)) (o : Opt n) : Opt n :=
  (o.1, o.2.filter fun y => ps.all fun q => good q p (o.1,y))

def insertOpt {n : Nat} (o : Opt n) : List (Opt n) → List (Opt n)
  | [] => [o]
  | a::as => if o.2.length ≤ a.2.length then o::a::as else a::insertOpt o as

theorem insert_perm {n : Nat} (o : Opt n) (os : List (Opt n)) :
    (insertOpt o os).Perm (o::os) := by
  induction os with
  | nil => simp [insertOpt]
  | cons a as ih =>
    simp only [insertOpt]
    split
    · exact List.Perm.refl _
    · exact (List.Perm.cons a ih).trans (List.Perm.swap o a as)

def ordered {n : Nat} : List (Opt n) → List (Opt n)
  | [] => []
  | o::os => insertOpt o (ordered os)

theorem ordered_perm {n : Nat} (os : List (Opt n)) : (ordered os).Perm os := by
  induction os with
  | nil => exact List.Perm.nil
  | cons o os ih => exact (insert_perm o (ordered os)).trans (List.Perm.cons o ih)

def search {n : Nat} : Nat → List (Point n) → List (Opt n) → Bool
  | 0, _, os => os.isEmpty
  | k+1, ps, os => match ordered os with
    | [] => true
    | (x,ys)::rest => ys.any fun y =>
      let p := (x,y)
      let os' := rest.map (prune p ps)
      if os'.any (fun o => o.2.isEmpty) then false
      else search k (p::ps) os' 

theorem search_complete {n : Nat} (f : Fin n → Fin n) (h : Arc f) :
    ∀ k (ps : List (Point n)) (os : List (Opt n)),
      os.length ≤ k → (∀ p ∈ ps, p.2=f p.1) →
      (∀ o ∈ os, f o.1 ∈ o.2) → search k ps os = true := by
  intro k
  induction k with
  | zero =>
    intro ps os hk _ _
    have he : os = [] := List.length_eq_zero_iff.mp (by omega)
    simp [he,search]
  | succ k ih =>
    intro ps os hk hp ho
    have H := ordered_perm os
    cases hs : ordered os with
    | nil => simp [search,hs]
    | cons o rest =>
      rcases o with ⟨x,ys⟩
      have H' : ((x,ys)::rest).Perm os := hs ▸ H
      have ho0 : ∀ o ∈ ((x,ys)::rest), f o.1 ∈ o.2 := by
        intro o hm
        exact ho o (H'.mem_iff.mp hm)
      have hy : f x ∈ ys := ho0 (x,ys) (by simp)
      let p : Point n := (x,f x)
      let os' := rest.map (prune p ps)
      have ho' : ∀ o ∈ os', f o.1 ∈ o.2 := by
        intro o hm
        obtain ⟨old,hold,rfl⟩ := List.mem_map.mp hm
        have hv : f old.1 ∈ old.2 := ho0 old (by simp [hold])
        simp only [prune,List.mem_filter]
        refine ⟨hv, List.all_eq_true.mpr ?_⟩
        intro q hq
        obtain ⟨u,v⟩ := q
        have he : v = f u := hp (u,v) hq
        simpa [he,p] using h u x old.1
      have he : os'.any (fun o => o.2.isEmpty) = false := by
        apply List.any_eq_false.mpr
        intro o hm hn
        have hmem := ho' o hm
        have hz := List.isEmpty_iff.mp hn
        simp [hz] at hmem
      have hp' : ∀ q ∈ p::ps, q.2=f q.1 := by
        intro q hq
        rcases List.mem_cons.mp hq with heq | hm
        · subst q; rfl
        · exact hp q hm
      have hlen := H'.length_eq
      simp at hlen
      have hl : os'.length ≤ k := by simp [os']; omega
      simp only [search,hs]
      apply List.any_eq_true.mpr
      refine ⟨f x,hy,?_⟩
      change (if os'.any (fun o => o.2.isEmpty) then false else search k (p::ps) os') = true
      simp [he, ih (p::ps) os' hl hp' ho']

def initial {n : Nat} (ps : List (Point n)) (xs : List (Fin n)) : List (Opt n) :=
  xs.map fun x => (x, (List.finRange n).filter fun y =>
    ps.all fun p => ps.all fun q => good p q (x,y))

theorem initial_complete {n : Nat} (f : Fin n → Fin n) (h : Arc f)
    (ps : List (Point n)) (xs : List (Fin n)) (hp : ∀ p ∈ ps, p.2=f p.1) :
    ∀ o ∈ initial ps xs, f o.1 ∈ o.2 := by
  intro o ho
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ho
  apply List.mem_filter.mpr
  refine ⟨List.mem_finRange _,List.all_eq_true.mpr ?_⟩
  intro p hpm
  apply List.all_eq_true.mpr
  intro q hqm
  obtain ⟨u,v⟩ := p
  obtain ⟨w,z⟩ := q
  have hv : v=f u := hp (u,v) hpm
  have hz : z=f w := hp (w,z) hqm
  simpa [hv,hz] using h u w x

def test {n : Nat} (ps : List (Point n)) (xs : List (Fin n)) : Bool :=
  search xs.length ps (initial ps xs)

theorem test_complete {n : Nat} (f : Fin n → Fin n) (h : Arc f)
    (ps : List (Point n)) (xs : List (Fin n)) (hp : ∀ p ∈ ps, p.2=f p.1) :
    test ps xs = true := by
  apply search_complete f h
  · simp [initial]
  · exact hp
  · exact initial_complete f h ps xs hp


-- Canonical representative of an integer residue.
def residue {n : Nat} (hn : 0 < n) (a : Int) : Fin n :=
  ⟨(a % (n : Int)).toNat, (Int.toNat_lt (Int.emod_nonneg a (by omega))).mpr (Int.emod_lt_of_pos a (by omega))⟩

theorem residue_val {n : Nat} (hn : 0 < n) (a : Int) :
    zval (residue hn a) = a % (n : Int) := by
  exact Int.toNat_of_nonneg (Int.emod_nonneg a (by omega))

def norm {n : Nat} (hn : 1 < n) (f : Fin n → Fin n) (x : Fin n) : Fin n :=
  residue (by omega) (zval (f x) - zval (f ⟨0,by omega⟩) -
    (zval (f ⟨1,by omega⟩) - zval (f ⟨0,by omega⟩)) * zval x)

theorem norm_zero {n : Nat} (hn : 1 < n) (f : Fin n → Fin n) :
    norm hn f ⟨0,by omega⟩ = ⟨0,by omega⟩ := by
  apply Fin.ext
  simp [norm,residue,zval]

theorem norm_one {n : Nat} (hn : 1 < n) (f : Fin n → Fin n) :
    norm hn f ⟨1,by omega⟩ = ⟨0,by omega⟩ := by
  apply Fin.ext
  simp [norm,residue,zval]

theorem det_mod_reduce (n : Int) (x y z a b c : Int) :
    ((y-x)*(c%n-a%n)-(z-x)*(b%n-a%n))%n = ((y-x)*(c-a)-(z-x)*(b-a))%n := by
  have h1 : (c%n-a%n)%n = (c-a)%n := (Int.sub_emod c a n).symm
  have h2 : (b%n-a%n)%n = (b-a)%n := (Int.sub_emod b a n).symm
  have h3 : ((y-x)*(c%n-a%n))%n = ((y-x)*(c-a))%n := by
    rw [Int.mul_emod (y-x) (c%n-a%n) n, Int.mul_emod (y-x) (c-a) n, h1]
  have h4 : ((z-x)*(b%n-a%n))%n = ((z-x)*(b-a))%n := by
    rw [Int.mul_emod (z-x) (b%n-a%n) n, Int.mul_emod (z-x) (b-a) n, h2]
  rw [Int.sub_emod ((y-x)*(c%n-a%n)) ((z-x)*(b%n-a%n)) n,
    Int.sub_emod ((y-x)*(c-a)) ((z-x)*(b-a)) n,h3,h4]

theorem det_shear (x y z a b c u v : Int) :
    (y-x)*((c-u-v*z)-(a-u-v*x))-(z-x)*((b-u-v*y)-(a-u-v*x)) =
    (y-x)*(c-a)-(z-x)*(b-a) := by grind

theorem norm_det {n : Nat} (hn : 1 < n) (f : Fin n → Fin n) (x y z : Fin n) :
    det (x,norm hn f x) (y,norm hn f y) (z,norm hn f z) % (n : Int) =
    det (x,f x) (y,f y) (z,f z) % (n : Int) := by
  simp only [det,norm,residue_val]
  rw [det_mod_reduce,det_shear]

theorem norm_arc {n : Nat} (hn : 1 < n) (f : Fin n → Fin n) (hf : Arc f) :
    Arc (norm hn f) := by
  apply (arc_iff _).mpr
  intro x y z hxy hxz hyz
  rw [norm_det]
  exact (arc_iff f).mp hf x y z hxy hxz hyz

-- A normalized search with points (0,0) and (1,0) fixed.
def normTest (n : Nat) (hn : 1 < n) : Bool :=
  test [(⟨0,by omega⟩,⟨0,by omega⟩),(⟨1,by omega⟩,⟨0,by omega⟩)]
    ((List.finRange n).filter fun x => x.val ≥ 2)

theorem normTest_complete {n : Nat} (hn : 1 < n) (f : Fin n → Fin n) (hf : Arc f) :
    normTest n hn = true := by
  apply test_complete (norm hn f) (norm_arc hn f hf)
  intro p hp
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with h | h <;> subst p
  · exact (norm_zero hn f).symm
  · exact (norm_one hn f).symm


-- Divisor restriction, with a precise full-function graph statement.
def embedSlice {d m : Nat} (hm : 0 < m) (a : Fin m) (x : Fin d) : Fin (m*d) :=
  ⟨a.val+m*x.val, by
    have h := Nat.mul_le_mul_left m (Nat.succ_le_of_lt x.isLt)
    rw [Nat.mul_succ] at h
    have ha := a.isLt
    omega⟩

theorem embedSlice_inj {d m : Nat} (hm : 0 < m) (a : Fin m) :
    Function.Injective (embedSlice (d:=d) hm a) := by
  intro x y he
  have h := congrArg Fin.val he
  simp only [embedSlice] at h
  have h' : m*x.val = m*y.val := by omega
  exact Fin.ext (Nat.eq_of_mul_eq_mul_left hm h')

def restrictSlice {d m : Nat} (hd : 0 < d) (hm : 0 < m) (a : Fin m)
    (f : Fin (m*d) → Fin (m*d)) (x : Fin d) : Fin d :=
  residue hd (zval (f (embedSlice hm a x)))

theorem det_embedSlice {d m : Nat} (hm : 0 < m) (a : Fin m)
    (x y z : Fin d) (u v w : Fin (m*d)) :
    det (embedSlice hm a x,u) (embedSlice hm a y,v) (embedSlice hm a z,w) =
      (m:Int)*((zval y-zval x)*(zval w-zval u)-(zval z-zval x)*(zval v-zval u)) := by
  simp only [det,embedSlice,zval]
  push_cast
  grind

theorem restrictSlice_arc {d m : Nat} (hd : 0 < d) (hm : 0 < m) (a : Fin m)
    (f : Fin (m*d) → Fin (m*d)) (hf : Arc f) : Arc (restrictSlice hd hm a f) := by
  apply (arc_iff _).mpr
  intro x y z hxy hxz hyz hzero
  have h := (arc_iff f).mp hf (embedSlice hm a x) (embedSlice hm a y) (embedSlice hm a z)
    (fun he => hxy (embedSlice_inj hm a he)) (fun he => hxz (embedSlice_inj hm a he))
    (fun he => hyz (embedSlice_inj hm a he))
  apply h
  simp only [restrictSlice,det,residue_val] at hzero
  rw [det_mod_reduce] at hzero
  rw [det_embedSlice]
  push_cast
  rw [Int.mul_emod_mul_of_pos _ _ (by omega : (0:Int)<m),hzero,Int.mul_zero]

theorem divisor_obstruction {d m : Nat} (hd : 0 < d) (hm : 0 < m)
    (h : ¬ ∃ f : Fin d → Fin d, Arc f) : ¬ ∃ f : Fin (m*d) → Fin (m*d), Arc f := by
  rintro ⟨f,hf⟩
  exact h ⟨restrictSlice hd hm ⟨0,hm⟩ f,restrictSlice_arc hd hm ⟨0,hm⟩ f hf⟩

-- A second exact search using packed masks and a small precomputed congruence table.
def maskOf {n : Nat} (xs : List (Fin n)) : Nat :=
  xs.foldr (fun y m => (2^y.val) ||| m) 0

theorem maskOf_spec {n : Nat} (xs : List (Fin n)) (y : Fin n) :
    (maskOf xs).testBit y.val = true ↔ y ∈ xs := by
  induction xs with
  | nil => simp [maskOf]
  | cons a as ih =>
    simp only [maskOf,List.foldr_cons,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq,List.mem_cons]
    change (a.val = y.val ∨ (maskOf as).testBit y.val = true) ↔ y=a ∨ y∈as
    rw [ih]
    simp [Fin.ext_iff,eq_comm]

def fullMask (n : Nat) : Nat := maskOf (List.finRange n)
theorem fullMask_spec {n : Nat} (y : Fin n) : (fullMask n).testBit y.val = true :=
  (maskOf_spec _ _).mpr (List.mem_finRange _)

abbrev MaskTable (n : Nat) := Vector (Vector (Vector Nat n) n) n

def congAllowed {n : Nat} (d r b y : Fin n) : Bool :=
  decide ((zval d * (zval y-zval b)) % (n:Int) ≠ zval r)

def buildTable (n : Nat) : MaskTable n :=
  Vector.ofFn fun d => Vector.ofFn fun r => Vector.ofFn fun b =>
    maskOf ((List.finRange n).filter (congAllowed d r b))

theorem table_spec {n : Nat} (d r b y : Fin n) :
    ((buildTable n)[d.val][r.val][b.val]).testBit y.val = true ↔
      congAllowed d r b y = true := by
  simp [buildTable,Vector.getElem_ofFn,maskOf_spec]

def goodMask {n : Nat} (hn : 0 < n) (T : MaskTable n) (p q : Point n) (x : Fin n) : Nat :=
  if p.1=q.1 ∨ p.1=x ∨ q.1=x then fullMask n else
    let d := residue hn (zval q.1-zval p.1)
    let r := residue hn ((zval x-zval p.1)*(zval q.2-zval p.2))
    T[d.val][r.val][p.2.val]

theorem goodMask_spec {n : Nat} (hn : 0 < n) (p q : Point n) (x y : Fin n)
    (h : good p q (x,y) = true) :
    (goodMask hn (buildTable n) p q x).testBit y.val = true := by
  by_cases H : p.1=q.1 ∨ p.1=x ∨ q.1=x
  · simp [goodMask,H,fullMask_spec]
  · simp only [goodMask,H,if_false]
    apply (table_spec _ _ _ _).mpr
    simp only [congAllowed,residue_val,decide_eq_true_eq]
    have he : ¬ p.1=q.1 ∧ ¬ p.1=x ∧ ¬ q.1=x := by
      simpa only [not_or] using H
    simp only [good,he.1,he.2.1,he.2.2,false_or,decide_eq_true_eq] at h
    simp only [det] at h
    intro eq
    apply h
    have H1 : ((zval q.1-zval p.1)*(zval y-zval p.2)) % (n:Int) =
        (((zval q.1-zval p.1)%(n:Int))*(zval y-zval p.2)) % (n:Int) := by
      rw [Int.mul_emod (zval q.1-zval p.1) (zval y-zval p.2),
          Int.mul_emod ((zval q.1-zval p.1)%(n:Int)) (zval y-zval p.2),Int.emod_emod]
    rw [Int.sub_emod,H1,eq,Int.sub_self,Int.zero_emod]

abbrev MaskOpt (n : Nat) := Fin n × Nat

def pruneBits {n : Nat} (hn : 0 < n) (T : MaskTable n) (p : Point n) (x : Fin n) :
    List (Point n) → Nat → Nat
  | [], m => m
  | q::qs,m => if m==0 then 0 else pruneBits hn T p x qs (m &&& goodMask hn T q p x)

def pruneMask {n : Nat} (hn : 0 < n) (T : MaskTable n) (p : Point n) (ps : List (Point n))
    (o : MaskOpt n) : MaskOpt n :=
  (o.1, pruneBits hn T p o.1 ps o.2)

theorem pruneMask_complete {n : Nat} (hn : 0 < n) (p : Point n) (ps : List (Point n))
    (x y : Fin n) (m : Nat) (hm : m.testBit y.val = true)
    (h : ∀ q ∈ ps, good q p (x,y) = true) :
    (pruneMask hn (buildTable n) p ps (x,m)).2.testBit y.val = true := by
  induction ps generalizing m with
  | nil => exact hm
  | cons a as ih =>
    have hz : m ≠ 0 := by intro H; simp [H] at hm
    simp only [pruneMask,pruneBits,beq_iff_eq,hz,if_false]
    apply ih (m &&& goodMask hn (buildTable n) a p x)
    · rw [Nat.testBit_and,hm,goodMask_spec hn a p x y (h a (by simp))];rfl
    · intro q hq;exact h q (by simp [hq])

def pruneAll {n : Nat} (hn : 0 < n) (T : MaskTable n) (p : Point n) (ps : List (Point n)) :
    List (MaskOpt n) → Option (List (MaskOpt n))
  | [] => some []
  | o::os =>
    let o' := pruneMask hn T p ps o
    if o'.2 == 0 then none else (pruneAll hn T p ps os).map (o'::·)

theorem pruneAll_eq {n : Nat} (hn : 0 < n) (T : MaskTable n) (p : Point n) (ps : List (Point n))
    (os : List (MaskOpt n)) (h : ∀ o ∈ os.map (pruneMask hn T p ps), o.2 ≠ 0) :
    pruneAll hn T p ps os = some (os.map (pruneMask hn T p ps)) := by
  induction os with
  | nil => rfl
  | cons o os ih =>
    have hz := h (pruneMask hn T p ps o) (by simp)
    have H := ih (fun o ho => h o (by simp [ho]))
    simp [pruneAll,hz,H]

-- Size heuristic only; no accuracy assumption is used in the proof.
def maskSize (x : Nat) : Nat :=
  let y := x - ((x >>> 1) &&& 1431655765)
  let z := (y &&& 858993459) + ((y >>> 2) &&& 858993459)
  let w := (z+(z>>>4)) &&& 252645135
  ((w*16843009)>>>24) &&& 255

def pick {n : Nat} : List (MaskOpt n) → List (MaskOpt n)
  | [] => []
  | a::as => match pick as with
    | [] => [a]
    | b::bs => if maskSize a.2 ≤ maskSize b.2 then a::b::bs else b::a::bs

theorem pick_perm {n : Nat} (os : List (MaskOpt n)) : (pick os).Perm os := by
  induction os with
  | nil => exact List.Perm.nil
  | cons a as ih =>
    cases H : pick as with
    | nil =>
      have H' := H ▸ ih
      simpa only [pick,H] using List.Perm.cons a H'
    | cons b bs =>
      have H' := H ▸ ih
      simp only [pick,H]
      split
      · exact List.Perm.cons a H'
      · exact (List.Perm.swap a b bs).trans (List.Perm.cons a H')

def maskSearch {n : Nat} (hn : 0 < n) (T : MaskTable n) :
    Nat → List (Point n) → List (MaskOpt n) → Bool
  | 0, _, os => os.isEmpty
  | k+1, ps, os => match pick os with
    | [] => true
    | (x,m)::rest => (List.finRange n).any fun y =>
      if m.testBit y.val then
        let p := (x,y)
        match pruneAll hn T p ps rest with
        | none => false
        | some os' => maskSearch hn T k (p::ps) os'
      else false

theorem maskSearch_complete {n : Nat} (hn : 0 < n) (f : Fin n → Fin n) (h : Arc f) :
    ∀ k (ps : List (Point n)) (os : List (MaskOpt n)),
      os.length ≤ k → (∀ p ∈ ps, p.2=f p.1) →
      (∀ o ∈ os, o.2.testBit (f o.1).val = true) → maskSearch hn (buildTable n) k ps os = true := by
  intro k
  induction k with
  | zero =>
    intro ps os hk _ _
    have he : os = [] := List.length_eq_zero_iff.mp (by omega)
    simp [he,maskSearch]
  | succ k ih =>
    intro ps os hk hp ho
    have H := pick_perm os
    cases hs : pick os with
    | nil => simp [maskSearch,hs]
    | cons o rest =>
      rcases o with ⟨x,m⟩
      have H' : ((x,m)::rest).Perm os := hs ▸ H
      have ho0 : ∀ o ∈ ((x,m)::rest), o.2.testBit (f o.1).val = true := by
        intro o hm
        exact ho o (H'.mem_iff.mp hm)
      have hy : m.testBit (f x).val = true := ho0 (x,m) (by simp)
      let p : Point n := (x,f x)
      let os' := rest.map (pruneMask hn (buildTable n) p ps)
      have ho' : ∀ o ∈ os', o.2.testBit (f o.1).val = true := by
        intro o hm
        obtain ⟨old,hold,rfl⟩ := List.mem_map.mp hm
        have hv : old.2.testBit (f old.1).val = true := ho0 old (by simp [hold])
        apply pruneMask_complete hn p ps old.1 (f old.1) old.2 hv
        intro q hq
        obtain ⟨u,v⟩ := q
        have he : v = f u := hp (u,v) hq
        simpa [he,p] using h u x old.1
      have he : pruneAll hn (buildTable n) p ps rest = some os' := by
        apply pruneAll_eq
        intro o hm hz
        have hmem := ho' o hm
        simp [hz] at hmem
      have hp' : ∀ q ∈ p::ps, q.2=f q.1 := by
        intro q hq
        rcases List.mem_cons.mp hq with heq | hm
        · subst q; rfl
        · exact hp q hm
      have hlen := H'.length_eq
      simp at hlen
      have hl : os'.length ≤ k := by simp [os']; omega
      simp only [maskSearch,hs]
      apply List.any_eq_true.mpr
      refine ⟨f x,List.mem_finRange _,?_⟩
      change (if m.testBit (f x).val then (match pruneAll hn (buildTable n) p ps rest with
        | none => false
        | some os' => maskSearch hn (buildTable n) k (p::ps) os') else false) = true
      simp [hy,he,ih (p::ps) os' hl hp' ho']

-- Initial domains are computed by the already verified finite predicate.
def maskInitial {n : Nat} (ps : List (Point n)) (xs : List (Fin n)) : List (MaskOpt n) :=
  (initial ps xs).map fun o => (o.1,maskOf o.2)

def maskTest {n : Nat} (hn : 0 < n) (ps : List (Point n)) (xs : List (Fin n)) : Bool :=
  maskSearch hn (buildTable n) xs.length ps (maskInitial ps xs)

theorem maskTest_complete {n : Nat} (hn : 0 < n) (f : Fin n → Fin n) (h : Arc f)
    (ps : List (Point n)) (xs : List (Fin n)) (hp : ∀ p ∈ ps, p.2=f p.1) :
    maskTest hn ps xs = true := by
  apply maskSearch_complete hn f h
  · simp [maskInitial,initial]
  · exact hp
  · intro o ho
    obtain ⟨old,hold,rfl⟩ := List.mem_map.mp ho
    exact (maskOf_spec _ _).mpr (initial_complete f h ps xs hp old hold)

def normMaskTest (n : Nat) (hn : 1 < n) : Bool :=
  maskTest (by omega) [(⟨0,by omega⟩,⟨0,by omega⟩),(⟨1,by omega⟩,⟨0,by omega⟩)]
    ((List.finRange n).filter fun x => x.val ≥ 2)

theorem normMaskTest_complete {n : Nat} (hn : 1 < n) (f : Fin n → Fin n) (hf : Arc f) :
    normMaskTest n hn = true := by
  apply maskTest_complete _ (norm hn f) (norm_arc hn f hf)
  intro p hp
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with h | h <;> subst p
  · exact (norm_zero hn f).symm
  · exact (norm_one hn f).symm

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noNorm9 : normTest 9 (by decide) = false := by decide

theorem noArc9 : ¬ ∃ f : Fin 9 → Fin 9, Arc f := by
  rintro ⟨f,h⟩
  have H := normTest_complete (n:=9) (by decide) f h
  rw [noNorm9] at H
  contradiction
#print axioms noArc9
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noNorm10 : normMaskTest 10 (by decide) = false := by native_decide

theorem noArc10 : ¬ ∃ f : Fin 10 → Fin 10, Arc f := by
  rintro ⟨f,h⟩
  have H := normMaskTest_complete (n:=10) (by decide) f h
  rw [noNorm10] at H
  contradiction
#print axioms noArc10
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noNorm14 : normMaskTest 14 (by decide) = false := by native_decide

theorem noArc14 : ¬ ∃ f : Fin 14 → Fin 14, Arc f := by
  rintro ⟨f,h⟩
  have H := normMaskTest_complete (n:=14) (by decide) f h
  rw [noNorm14] at H
  contradiction
#print axioms noArc14
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noNorm16 : normMaskTest 16 (by decide) = false := by native_decide

theorem noArc16 : ¬ ∃ f : Fin 16 → Fin 16, Arc f := by
  rintro ⟨f,h⟩
  have H := normMaskTest_complete (n:=16) (by decide) f h
  rw [noNorm16] at H
  contradiction
#print axioms noArc16
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noNorm24 : normMaskTest 24 (by decide) = false := by native_decide

theorem noArc24 : ¬ ∃ f : Fin 24 → Fin 24, Arc f := by
  rintro ⟨f,h⟩
  have H := normMaskTest_complete (n:=24) (by decide) f h
  rw [noNorm24] at H
  contradiction
#print axioms noArc24
#print axioms divisor_obstruction
#print axioms norm_det
#print axioms maskSearch_complete
end CyclicFinite
