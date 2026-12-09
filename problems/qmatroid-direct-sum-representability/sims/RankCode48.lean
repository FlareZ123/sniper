import Std

/-! Scalar arithmetic and a kernel-only Chevalley-Warning certificate for
    first-odd product-span rigidity. The matrix-code theorem of Schmidt and
    the linear-algebra trace bridge in the manuscript are external to this
    file. The finite-field common-zero result below is proved for arbitrary
    ternary polynomial coefficient lists, not by testing selected pairs. -/
namespace RankCode48

-- The rank loss on deletion of d columns is at most d; the first inequality
-- is the dimension form of the rectangular rank >= s-1 condition.
theorem self_rank_lower (n s d r : Nat)
    (hd : s + d = n + 1) (hr : s - 1 ≤ r + d) :
    2*s ≤ n + 2 + r := by omega

theorem equal_bound_conflict (n r exponent : Nat)
    (_hn : 3 ≤ n) (hr : r + 2 = n)
    (hbound : 2*exponent = n*4)
    (hdim : 2*n+1 ≤ exponent) : False := by omega

theorem adjacent_bound_conflict (n s r exponent : Nat)
    (_hn : 5 ≤ n) (hs : s+1=n) (hr : r+3=s)
    (hbound : 2*exponent=(s+1)*4)
    (hdim : 2*n+1 ≤ exponent) : False := by omega

-- The rank-one trace exclusion is equivalent to an (n-1)-dimensional
-- radical. The theorem on full product span for adjacent heights rules it out.
theorem rank_one_radical (n r k : Nat) (hdim : r+k=n)
    (hno : k+1<n) : 2 ≤ r := by omega

-- Natural-number polynomial arithmetic; reduction mod 3 is postponed.
def monEval : List Nat → List Nat → Nat
  | [], _ => 1
  | a::as, [] => 0^a * monEval as []
  | a::as, x::xs => x^a * monEval as xs

def addExp : List Nat → List Nat → List Nat
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::addExp as bs

abbrev Term := Nat × List Nat
abbrev Poly := List Term

def eval (p : Poly) (xs : List Nat) : Nat :=
  (p.map fun t => t.1 * monEval t.2 xs).sum

def good (n d : Nat) (p : Poly) : Prop :=
  ∀ t ∈ p, t.2.length = n ∧ t.2.sum ≤ d

def vars : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => [0,1,2].flatMap fun x => (vars n).map (x::·)

def polySum (n : Nat) (p : Poly) : Nat :=
  ((vars n).map (eval p)).sum

def monoSum (e : List Nat) : Nat :=
  ((vars e.length).map (monEval e)).sum

def mul (p q : Poly) : Poly :=
  p.flatMap fun a => q.map fun b => (a.1*b.1, addExp a.2 b.2)

def scale (c : Nat) (p : Poly) : Poly :=
  p.map fun a => (c*a.1,a.2)

def const (n c : Nat) : Poly := [(c,List.replicate n 0)]

private theorem sum_map_mul (xs : List α) (c : Nat) (f : α → Nat) :
    (xs.map fun x => c*f x).sum = c*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

private theorem sum_map_add (xs : List α) (f g : α → Nat) :
    (xs.map fun x => f x + g x).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

private theorem sum_flatMap (xs : List α) (f : α → List Nat) :
    (xs.flatMap f).sum = (xs.map fun x => (f x).sum).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, List.sum_append]

private theorem addExp_length (a b : List Nat) (h : a.length = b.length) :
    (addExp a b).length = a.length := by
  induction a generalizing b with
  | nil => cases b <;> simp_all [addExp]
  | cons x xs ih =>
      cases b with
      | nil => simp at h
      | cons y ys => simp_all [addExp]

private theorem addExp_sum (a b : List Nat) :
    (addExp a b).sum = a.sum+b.sum := by
  induction a generalizing b with
  | nil => simp [addExp]
  | cons x xs ih => cases b <;> simp [addExp, ih] <;> omega

private theorem monEval_addExp (a b xs : List Nat) (h : a.length = b.length) :
    monEval (addExp a b) xs = monEval a xs * monEval b xs := by
  induction a generalizing b xs with
  | nil => cases b <;> simp_all [addExp, monEval]
  | cons x as ih =>
      cases b with
      | nil => simp at h
      | cons y bs =>
          have hl : as.length=bs.length := by simpa using h
          cases xs <;> simp [addExp, monEval, Nat.pow_add, ih _ _ hl] <;> ac_rfl

private theorem eval_append (p q : Poly) (xs : List Nat) :
    eval (p++q) xs=eval p xs+eval q xs := by
  simp [eval,List.sum_append]

private theorem eval_scale (c : Nat) (p : Poly) (xs : List Nat) :
    eval (scale c p) xs=c*eval p xs := by
  simp only [scale,eval,List.map_map,Function.comp_def,Nat.mul_assoc]
  exact sum_map_mul p c (fun t => t.1*monEval t.2 xs)

private theorem monoConst_eval (n : Nat) (xs : List Nat) :
    monEval (List.replicate n 0) xs=1 := by
  induction n generalizing xs with
  | zero => simp [monEval]
  | succ n ih => cases xs <;> simp [monEval,List.replicate_succ,ih]

private theorem eval_const (n c : Nat) (xs : List Nat) :
    eval (const n c) xs=c := by simp [const,eval,monoConst_eval]

private theorem eval_mul (p q : Poly) (xs : List Nat) (n : Nat)
    (hp : ∀ a ∈ p, a.2.length=n) (hq : ∀ b ∈ q, b.2.length=n) :
    eval (mul p q) xs=eval p xs*eval q xs := by
  induction p with
  | nil => simp [mul,eval]
  | cons a p ih =>
      have ha := hp a (by simp)
      have hp' : ∀ z ∈ p, z.2.length=n := fun z hz => hp z (by simp [hz])
      have hrow : eval (q.map fun b => (a.1*b.1,addExp a.2 b.2)) xs =
          (a.1*monEval a.2 xs)*eval q xs := by
        simp only [eval,List.map_map,Function.comp_def]
        calc
          _ = (q.map fun b => (a.1*monEval a.2 xs)*(b.1*monEval b.2 xs)).sum := by
            congr 1
            apply List.map_congr_left
            intro b hb
            have hab : a.2.length=b.2.length := ha.trans (hq b hb).symm
            rw [monEval_addExp _ _ _ hab]
            ac_rfl
          _ = _ := sum_map_mul q _ _
      simp only [mul,List.flatMap_cons,eval_append]
      change _ + eval (mul p q) xs = eval (a::p) xs * eval q xs
      rw [hrow,ih hp']
      simp only [eval,List.map_cons,List.sum_cons,Nat.add_mul]

private theorem good_const (n c : Nat) : good n 0 (const n c) := by
  intro t ht
  simp [const] at ht
  subst t
  simp

private theorem good_scale (n d c : Nat) (p : Poly) (h : good n d p) :
    good n d (scale c p) := by
  intro t ht
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp ht
  exact h a ha

private theorem good_append (n d : Nat) (p q : Poly)
    (hp : good n d p) (hq : good n d q) : good n d (p++q) := by
  intro t ht
  rcases List.mem_append.mp ht with h|h
  · exact hp t h
  · exact hq t h

private theorem good_le (n d D : Nat) (p : Poly) (h : good n d p) (hle : d≤D) :
    good n D p := fun t ht => ⟨(h t ht).1,Nat.le_trans (h t ht).2 hle⟩

private theorem good_mul (n d e : Nat) (p q : Poly)
    (hp : good n d p) (hq : good n e q) : good n (d+e) (mul p q) := by
  intro t ht
  obtain ⟨a,ha,ht'⟩ := List.mem_flatMap.mp ht
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ht'
  have al := (hp a ha).1
  have bl := (hq b hb).1
  exact ⟨(addExp_length a.2 b.2 (al.trans bl.symm)).trans al,
    by rw [addExp_sum]; exact Nat.add_le_add (hp a ha).2 (hq b hb).2⟩

private theorem monoSum_cons (a : Nat) (es : List Nat) :
    monoSum (a::es) = (0^a+1^a+2^a)*monoSum es := by
  simp only [monoSum,List.length_cons,vars,List.map_flatMap,sum_flatMap]
  simp only [List.map_map,Function.comp_def,monEval]
  simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  rw [sum_map_mul,sum_map_mul,sum_map_mul]
  simp only [Nat.add_zero,Nat.add_mul]
  ac_rfl

private theorem monoSum_mod (es : List Nat) (h : es.sum < 2*es.length) :
    monoSum es % 3 = 0 := by
  induction es with
  | nil => simp at h
  | cons a es ih =>
      rw [monoSum_cons]
      by_cases ha : a<2
      · have hv : a=0 ∨ a=1 := by omega
        rcases hv with rfl|rfl <;> simp
      · have he : es.sum<2*es.length := by
          simp only [List.sum_cons,List.length_cons] at h
          omega
        rw [Nat.mul_mod,ih he]
        simp

private theorem polySum_cons (n : Nat) (t : Term) (p : Poly) :
    polySum n (t::p) = t.1*((vars n).map (monEval t.2)).sum + polySum n p := by
  unfold polySum
  change ((vars n).map fun x => t.1*monEval t.2 x + eval p x).sum = _
  rw [sum_map_add,sum_map_mul]

private theorem polySum_mod (n d : Nat) (p : Poly) (hp : good n d p)
    (hd : d<2*n) : polySum n p %3=0 := by
  induction p with
  | nil =>
      unfold polySum
      change ((vars n).map fun _ => 0).sum % 3 = 0
      have hsum : ∀ l : List (List Nat), (l.map (fun _ => 0)).sum = 0 := by
        intro l
        induction l with
        | nil => rfl
        | cons a l ih => simp [ih]
      rw [hsum]
  | cons t p ih =>
      have ht := hp t (by simp)
      have hp' : good n d p := fun x hx => hp x (by simp [hx])
      rw [polySum_cons,Nat.add_mod,ih hp',Nat.mul_mod]
      have hm : t.2.sum<2*t.2.length := by rw [ht.1]; omega
      have hm' := monoSum_mod t.2 hm
      unfold monoSum at hm'
      rw [ht.1] at hm'
      rw [hm']
      simp

-- This polynomial evaluates to 1 mod 3 iff f vanishes mod 3, and to 0
-- otherwise. All operations are polynomial operations, not native reflection.
def indicator (n : Nat) (f : Poly) : Poly := const n 1 ++ scale 2 (mul f f)

private theorem good_indicator (n d : Nat) (f : Poly) (hf : good n d f) :
    good n (2*d) (indicator n f) := by
  have h : d+d=2*d := by omega
  apply good_append
  · exact good_le n 0 (2*d) _ (good_const n 1) (Nat.zero_le _)
  · rw [← h]
    exact good_scale n (d+d) 2 _ (good_mul n d d f f hf hf)

private theorem indicator_mod (n d : Nat) (f : Poly) (xs : List Nat) (hf : good n d f) :
    eval (indicator n f) xs % 3 = if eval f xs % 3 = 0 then 1 else 0 := by
  rw [indicator,eval_append,eval_const,eval_scale,
    eval_mul f f xs n (fun a ha => (hf a ha).1) (fun a ha => (hf a ha).1)]
  have hx : eval f xs %3 < 3 := Nat.mod_lt _ (by decide)
  rw [Nat.add_mod,Nat.mul_mod,Nat.mul_mod (eval f xs) (eval f xs) 3]
  have h : eval f xs % 3 = 0 ∨ eval f xs % 3 = 1 ∨ eval f xs % 3 = 2 := by omega
  rcases h with h|h|h <;> rw [h] <;> decide

private theorem sum_mod_map (xs : List α) (f : α → Nat) :
    ((xs.map f).sum)%3 = ((xs.map fun x => f x %3).sum)%3 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      simp only [List.map_cons,List.sum_cons]
      rw [Nat.add_mod,ih]
      rw [← Nat.add_mod]
      -- The first summand may be reduced without changing its residue.
      rw [Nat.add_mod (f x % 3)]
      simp

private theorem vars_length (n : Nat) (xs : List Nat) (h : xs∈vars n) :
    xs.length=n := by
  induction n generalizing xs with
  | zero => simp [vars] at h; simp [h]
  | succ n ih =>
      obtain ⟨x,hx,h'⟩ := List.mem_flatMap.mp h
      obtain ⟨ys,hy,rfl⟩ := List.mem_map.mp h'
      simp [ih ys hy]

private theorem vars_zero_once (n : Nat) : (vars n).count (List.replicate n 0) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [vars,List.flatMap_cons,List.flatMap_nil,List.replicate_succ]
      simp only [List.count_append,List.append_nil]
      have h0 : ((vars n).map (0::·)).count (0::List.replicate n 0) =
          (vars n).count (List.replicate n 0) := by
        induction vars n with
        | nil => rfl
        | cons a l ih' => simp [List.count_cons,ih']
      have h1 (x : Nat) (hx : x≠0) :
          ((vars n).map (x::·)).count (0::List.replicate n 0) = 0 := by
        induction vars n with
        | nil => rfl
        | cons a l ih' => simp [hx,ih']
      rw [h0,h1 1 (by decide),h1 2 (by decide),ih]

private theorem sum_indicator_eq_count (xs : List α) [BEq α] [LawfulBEq α] (z : α) :
    (xs.map fun x => if x==z then 1 else 0).sum=xs.count z := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.count_cons,ih]; omega

-- All assignments are represented, exactly as ordinary coefficient vectors.
theorem vars_spec (n : Nat) (xs : List Nat) :
    xs ∈ vars n ↔ xs.length=n ∧ ∀ x∈xs, x<3 := by
  induction n generalizing xs with
  | zero =>
      cases xs <;> simp [vars]
  | succ n ih =>
      cases xs with
      | nil => simp [vars]
      | cons x xs =>
          constructor
          · intro h
            obtain ⟨y,hy,hy'⟩ := List.mem_flatMap.mp h
            obtain ⟨ys,hys,heq⟩ := List.mem_map.mp hy'
            simp only [List.cons.injEq] at heq
            obtain ⟨rfl,rfl⟩ := heq
            have ht := (ih ys).1 hys
            constructor
            · simp [ht.1]
            · intro z hz
              rcases List.mem_cons.mp hz with rfl|hz
              · simp at hy; omega
              · exact ht.2 z hz
          · intro h
            have hl : xs.length=n := by simpa using h.1
            have hx : x<3 := h.2 x (by simp)
            have ht : ∀ z∈xs,z<3 := fun z hz => h.2 z (by simp [hz])
            apply List.mem_flatMap.mpr
            refine ⟨x,?_,List.mem_map.mpr ⟨xs,(ih xs).2 ⟨hl,ht⟩,rfl⟩⟩
            simp; omega

-- A list of polynomials together with their individual degree budgets.
abbrev System := List (Nat × Poly)

def budget (ps : System) : Nat := (ps.map Prod.fst).sum

def systemGood (n : Nat) (ps : System) : Prop :=
  ∀ t∈ps, good n t.1 t.2

def zeroAt (ps : System) (xs : List Nat) : Prop :=
  ∀ t∈ps, eval t.2 xs%3=0

noncomputable local instance (ps : System) (xs : List Nat) : Decidable (zeroAt ps xs) := Classical.propDecidable _

def indProd (n : Nat) : System → Poly
  | [] => const n 1
  | t::ts => mul (indicator n t.2) (indProd n ts)

private theorem good_indProd (n : Nat) (ps : System) (hp : systemGood n ps) :
    good n (2*budget ps) (indProd n ps) := by
  induction ps with
  | nil => exact good_const n 1
  | cons t ts ih =>
      have ht := hp t (by simp)
      have hts : systemGood n ts := fun a ha => hp a (by simp [ha])
      have hh := good_mul n (2*t.1) (2*budget ts) _ _ (good_indicator n t.1 t.2 ht) (ih hts)
      have he : 2*budget (t::ts)=2*t.1+2*budget ts := by simp [budget,Nat.mul_add]
      rw [he]
      exact hh

private theorem zeroAt_cons (t : Nat × Poly) (ts : System) (xs : List Nat) :
    zeroAt (t::ts) xs ↔ eval t.2 xs%3=0 ∧ zeroAt ts xs := by
  constructor
  · intro h
    exact ⟨h t (by simp),fun a ha => h a (by simp [ha])⟩
  · intro h a ha
    rcases List.mem_cons.mp ha with rfl|ha
    · exact h.1
    · exact h.2 a ha

private theorem eval_indProd_mod (n : Nat) (ps : System) (xs : List Nat)
    (hp : systemGood n ps) :
    eval (indProd n ps) xs %3 = if zeroAt ps xs then 1 else 0 := by
  classical
  induction ps with
  | nil => simp [indProd,eval_const,zeroAt]
  | cons t ts ih =>
      have ht := hp t (by simp)
      have hts : systemGood n ts := fun a ha => hp a (by simp [ha])
      simp only [indProd]
      rw [eval_mul _ _ xs n
        (fun a ha => (good_indicator n t.1 t.2 ht a ha).1)
        (fun a ha => (good_indProd n ts hts a ha).1),Nat.mul_mod,
          indicator_mod n t.1 t.2 xs ht,ih hts]
      by_cases h1 : eval t.2 xs%3=0 <;> by_cases h2 : zeroAt ts xs <;>
        simp [h1,h2,zeroAt_cons]

-- Fully symbolic Chevalley-Warning in F_3: the number of simultaneous
-- zeros of any finite polynomial system of sum of degrees < n is a
-- multiple of three. Degree budgets need not be tight.
theorem ternary_warning_count (n : Nat) (ps : System)
    (hp : systemGood n ps) (hd : budget ps<n) :
    ((vars n).map fun xs => if zeroAt ps xs then 1 else 0).sum %3=0 := by
  classical
  have hs : polySum n (indProd n ps)%3=0 :=
    polySum_mod n (2*budget ps) _ (good_indProd n ps hp) (by omega)
  unfold polySum at hs
  rw [sum_mod_map] at hs
  have he : ((vars n).map fun x => eval (indProd n ps) x%3) =
      ((vars n).map fun x => if zeroAt ps x then 1 else 0) := by
    apply List.map_congr_left
    intro xs hx
    exact eval_indProd_mod n ps xs hp
  rw [he] at hs
  exact hs

-- If zero is one solution, it cannot be the only one.
theorem ternary_warning_nonzero (n : Nat) (ps : System)
    (hp : systemGood n ps) (hd : budget ps<n)
    (h0 : zeroAt ps (List.replicate n 0)) :
    ∃ xs∈vars n, xs≠List.replicate n 0 ∧ zeroAt ps xs := by
  classical
  have hs := ternary_warning_count n ps hp hd
  apply Classical.byContradiction
  intro h
  have he : ((vars n).map fun x => if zeroAt ps x then 1 else 0) =
      ((vars n).map fun x => if x==List.replicate n 0 then 1 else 0) := by
    apply List.map_congr_left
    intro x hx
    by_cases hz : x=List.replicate n 0
    · subst x
      simp only [h0,ite_true,BEq.refl]
    · have hnot : ¬ zeroAt ps x := fun ht => h ⟨x,hx,hz,ht⟩
      simp only [hnot,ite_false,beq_iff_eq,hz]
  rw [he,sum_indicator_eq_count,vars_zero_once] at hs
  contradiction

-- The degree-thirteen obstruction's two arbitrary ternary quadratics.
theorem ternary_two_quadratics_common_zero (f g : Poly)
    (hf : good 5 2 f) (hg : good 5 2 g)
    (h0f : eval f (List.replicate 5 0)%3=0)
    (h0g : eval g (List.replicate 5 0)%3=0) :
    ∃ xs ∈ vars 5, xs ≠ List.replicate 5 0 ∧
       eval f xs %3=0 ∧ eval g xs %3=0 := by
  let ps : System := [(2,f),(2,g)]
  have hp : systemGood 5 ps := by
    intro t ht
    simp [ps] at ht
    rcases ht with rfl|rfl <;> assumption
  have hd : budget ps<5 := by change 4<5; decide
  have h0 : zeroAt ps (List.replicate 5 0) := by
    rw [show ps=[(2,f),(2,g)] from rfl,zeroAt_cons,zeroAt_cons]
    exact ⟨h0f,h0g,fun a ha => by simp at ha⟩
  obtain ⟨xs,hxs,hne,hz⟩ := ternary_warning_nonzero 5 ps hp hd h0
  exact ⟨xs,hxs,hne,hz (2,f) (by simp [ps]),hz (2,g) (by simp [ps])⟩

#print axioms self_rank_lower
#print axioms equal_bound_conflict
#print axioms adjacent_bound_conflict
#print axioms rank_one_radical
#print axioms vars_spec
#print axioms ternary_warning_count
#print axioms ternary_warning_nonzero
#print axioms ternary_two_quadratics_common_zero
end RankCode48
