import Std

namespace MeteredBand18

/-- Positions are offsets from the right boundary. A sentinel at or above the
band is invisible; the state is ordered oldest to newest. -/
def project (L : Nat) (q : List Nat) : List Nat := q.map (fun x => min x L)

def park (q : List Nat) : Nat → Option Nat
  | 0 => if 0 ∈ q then none else some 0
  | p+1 => if p+1 ∈ q then park q p else some (p+1)

def Park (q : List Nat) (p x : Nat) : Prop :=
  x ≤ p ∧ x ∉ q ∧ ∀ y, x < y → y ≤ p → y ∈ q

theorem park_spec (q : List Nat) (p x : Nat) : park q p = some x ↔ Park q p x := by
  induction p with
  | zero =>
    unfold park Park
    by_cases h : 0 ∈ q
    · rw [ite_eq_left h]
      constructor
      · intro hn
        cases hn
      · intro ⟨hxp,hxn,_⟩
        have he : x=0 := by omega
        subst x
        exact False.elim (hxn h)
    · rw [ite_eq_right h]
      constructor
      · intro hsome
        have he : x=0 := by simpa using hsome.symm
        subst x
        exact ⟨by omega,h,by omega⟩
      · intro ⟨hxp,_,_⟩
        have he : x=0 := by omega
        simp [he]
  | succ p ih =>
    simp only [park]
    by_cases h : p+1 ∈ q
    · rw [ite_eq_left h,ih]
      constructor
      · intro ⟨hxp,hxn,hall⟩
        refine ⟨by omega,hxn,?_⟩
        intro y hxy hyp
        by_cases he : y = p+1
        · simpa [he] using h
        · exact hall y hxy (by omega)
      · intro ⟨hxp,hxn,hall⟩
        have hne : x ≠ p+1 := by
          intro he
          exact hxn (he ▸ h)
        exact ⟨by omega,hxn,fun y hxy hyp => hall y hxy (by omega)⟩
    · rw [ite_eq_right h]
      constructor
      · intro hsome
        have he : x = p+1 := by simpa using hsome.symm
        subst x
        exact ⟨by omega,h,by omega⟩
      · intro ⟨hxp,hxn,hall⟩
        have he : x = p+1 := by
          by_cases he : x = p+1
          · exact he
          · exact False.elim (h (hall (p+1) (by omega) (by omega)))
        simp [he]

theorem park_none (q : List Nat) (p : Nat) : park q p = none ↔ ∀ x ≤ p, x ∈ q := by
  induction p with
  | zero =>
    simp only [park]
    by_cases h : 0 ∈ q
    · simp [h]
    · simp [h]
  | succ p ih =>
    simp only [park]
    by_cases h : p+1 ∈ q
    · rw [ite_eq_left h,ih]
      constructor
      · intro hh x hx
        by_cases he : x=p+1
        · simpa [he] using h
        · exact hh x (by omega)
      · intro hh x hx
        exact hh x (by omega)
    · simp [h]
      exact ⟨p+1,by omega,h⟩

theorem park_displacement {q : List Nat} {p x : Nat} (h : park q p = some x) :
    p ≤ x + q.length := by
  obtain ⟨hxp,hxn,hall⟩ := (park_spec q p x).mp h
  let L := List.range' (x+1) (p-x)
  have hd : L.Nodup := List.nodup_range' ..
  have hs : ∀ y ∈ L, y ∈ q := by
    intro y hy
    have hh := List.mem_range'_1.mp hy
    exact hall y (by omega) (by omega)
  have := hd.length_le_of_subset hs
  simp [L] at this
  omega

theorem park_exists {q : List Nat} {p : Nat} (h : q.length ≤ p) : ∃ x, park q p = some x := by
  cases hp : park q p with
  | some x => exact ⟨x,rfl⟩
  | none =>
    have hall := (park_none q p).mp hp
    have hs : ∀ y ∈ List.range (p+1), y ∈ q := by
      intro y hy
      exact hall y (by have := List.mem_range.mp hy; omega)
    have hlen := (List.nodup_range (n:=p+1)).length_le_of_subset hs
    simp at hlen
    omega

theorem mem_project {q : List Nat} {L p : Nat} (hp : p < L) : p ∈ project L q ↔ p ∈ q := by
  simp only [project,List.mem_map]
  constructor
  · intro ⟨x,hx,he⟩
    have : x=p := by omega
    simpa [this] using hx
  · intro h
    exact ⟨p,h,by omega⟩

theorem park_project {q : List Nat} {L p : Nat} (hp : p < L) :
    park (project L q) p = park q p := by
  induction p with
  | zero => simp [park,mem_project hp]
  | succ p ih =>
    simp only [park,mem_project hp]
    rw [ih (by omega)]

theorem project_project {q : List Nat} {L K : Nat} (h : K ≤ L) :
    project K (project L q) = project K q := by
  simp only [project,List.map_map]
  apply List.map_congr_left
  intro x hx
  simp
  omega

theorem project_next (q : List Nat) (x K : Nat) :
    project K (q.tail ++ [x]) = (project K q).tail ++ [min x K] := by
  cases q <;> simp [project]

theorem project_next_twice {q : List Nat} {x L K : Nat} (h : K ≤ L) :
    project K (q.tail ++ [x]) = (project K (project L q)).tail ++ [min x K] := by
  rw [project_project h,project_next]

/-- A low preference never fails and its outcome remains below the next band. -/
theorem low_preference {q : List Nat} {p L K t : Nat}
    (hl : q.length ≤ t) (hL : L = K+t) (hp : L ≤ p) :
    ∃ x, park q p = some x ∧ K ≤ x := by
  obtain ⟨x,hx⟩ := park_exists (q := q) (p := p) (by omega)
  have := park_displacement hx
  exact ⟨x,hx,by omega⟩

def run (q : List Nat) (p : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => if p ∈ q then 1+run q (p+1) k else 0

def tailLen (t : Nat) (q : List Nat) : Nat := run q 0 t

theorem run_project {q : List Nat} {L p k : Nat} (h : p+k ≤ L) :
    run (project L q) p k = run q p k := by
  induction k generalizing p with
  | zero => rfl
  | succ k ih =>
    simp only [run,mem_project (show p<L by omega),ih (p:=p+1) (by omega)]

theorem tail_project {q : List Nat} {L t : Nat} (h : t ≤ L) :
    tailLen t (project L q) = tailLen t q := run_project (by omega)

/-- Integer count of continuations with a terminal weight; failures have zero
weight. This is a literal first-free process, with FIFO departure after parking. -/
def sumRange (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumRange f n + f n

theorem sumRange_congr {f g : Nat → Nat} {n : Nat} (h : ∀ p<n, f p=g p) :
    sumRange f n = sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumRange]
    rw [ih (fun p hp=>h p (by omega)),h n (by omega)]

theorem sumRange_constant_suffix {f : Nat → Nat} {L n c : Nat} (hL : L≤n)
    (h : ∀ p, L≤p → p<n → f p=c) :
    sumRange f n = sumRange f L + (n-L)*c := by
  induction n with
  | zero =>
    have he : L=0 := by omega
    subst L
    simp [sumRange]
  | succ n ih =>
    by_cases he : L=n+1
    · simp [he]
    · have hLn : L≤n := by omega
      simp only [sumRange]
      rw [ih hLn (fun p hp hpn=>h p hp (by omega)),h n hLn (by omega)]
      have hn : n+1-L = (n-L)+1 := by omega
      rw [hn,Nat.add_mul,Nat.one_mul]
      omega

def fullEval (n : Nat) (w : List Nat → Nat) : Nat → List Nat → Nat
  | 0,q => w q
  | k+1,q => sumRange (fun p => match park q p with
      | none => 0
      | some x => fullEval n w k (q.tail++[x])) n

def bandEval (n t : Nat) (w : List Nat → Nat) : Nat → List Nat → Nat
  | 0,q => w q
  | k+1,q =>
    let L := (k+2)*t
    let K := (k+1)*t
    let tail := (project K q).tail
    sumRange (fun p => match park q p with
      | none => 0
      | some x => bandEval n t w k (tail++[min x K])) L +
      (n-L)*bandEval n t w k (tail++[K])

theorem next_length {q : List Nat} {t x : Nat} (h : q.length=t) (ht : 0<t) :
    (q.tail++[x]).length=t := by
  cases q with
  | nil => simp at h; omega
  | cons a q => simp at h ⊢; omega

/-- Exact shrinking-band transfer: all low preferences have the same projected
continuation, while the top band is evaluated individually. -/
theorem band_correct {n t : Nat} (ht : 0<t) (w : List Nat → Nat)
    (hw : ∀ q, w (project t q)=w q) (k : Nat) (q : List Nat)
    (hq : q.length=t) (hn : (k+1)*t≤n) :
    fullEval n w k q = bandEval n t w k (project ((k+1)*t) q) := by
  induction k generalizing q with
  | zero => simpa [fullEval,bandEval] using (hw q).symm
  | succ k ih =>
    let L := (k+2)*t
    let K := (k+1)*t
    let f := fun p => match park q p with
      | none => 0
      | some x => fullEval n w k (q.tail++[x])
    let g := fun p => match park (project L q) p with
      | none => 0
      | some x => bandEval n t w k ((project K (project L q)).tail++[min x K])
    let c := bandEval n t w k ((project K (project L q)).tail++[K])
    have hLK : L=K+t := by simp [L,K,Nat.add_mul]; omega
    have hKL : K≤L := by omega
    have hLn : L≤n := by simpa [L] using hn
    have hKn : K≤n := by omega
    have hfg : ∀ p<L, f p=g p := by
      intro p hp
      dsimp [f,g]
      rw [park_project hp]
      cases hx : park q p with
      | none => rfl
      | some x =>
        simp only
        rw [ih (q.tail++[x]) (next_length hq ht) hKn]
        rw [project_next_twice hKL]
    have hfc : ∀ p, L≤p → p<n → f p=c := by
      intro p hp _
      obtain ⟨x,hx,hKx⟩ := low_preference (q:=q) (p:=p) (L:=L) (K:=K) (t:=t) (by omega) hLK hp
      dsimp [f,c]
      rw [hx]
      simp only
      rw [ih (q.tail++[x]) (next_length hq ht) hKn,project_next_twice hKL]
      simp [Nat.min_eq_right hKx]
    change sumRange f n = sumRange g L+(n-L)*c
    rw [sumRange_constant_suffix hLn hfc,sumRange_congr hfg]

end MeteredBand18

#print axioms MeteredBand18.park_spec
#print axioms MeteredBand18.park_none
#print axioms MeteredBand18.park_displacement
#print axioms MeteredBand18.park_exists
#print axioms MeteredBand18.park_project
#print axioms MeteredBand18.low_preference
#print axioms MeteredBand18.tail_project
#print axioms MeteredBand18.band_correct

namespace MeteredPoly18

def eval (z : Int) : List Int → Int
  | [] => 0
  | a::as => a+z*eval z as

def add : List Int → List Int → List Int
  | [],b => b
  | a,[] => a
  | a::as,b::bs => (a+b)::add as bs

def scale (c : Int) (a : List Int) : List Int := a.map (c*·)

def mul1 (c : Int) (a : List Int) : List Int := add (scale c a) (0::a)

theorem eval_add (z : Int) (a b : List Int) : eval z (add a b)=eval z a+eval z b := by
  induction a generalizing b with
  | nil => simp [add,eval]
  | cons a as ih =>
    cases b with
    | nil => simp [add,eval]
    | cons b bs =>
      simp only [add,eval,ih,Int.mul_add]
      omega

theorem eval_scale (z c : Int) (a : List Int) : eval z (scale c a)=c*eval z a := by
  induction a with
  | nil => simp [scale,eval]
  | cons a as ih =>
    simp only [scale,List.map_cons,eval]
    change c*a+z*eval z (scale c as)=c*(a+z*eval z as)
    rw [ih,Int.mul_add]
    congr 1
    ac_rfl

theorem eval_mul1 (z c : Int) (a : List Int) : eval z (mul1 c a)=(z+c)*eval z a := by
  simp [mul1,eval_add,eval_scale,eval,Int.add_mul]
  omega

theorem eval_nonneg {z : Int} (hz : 0≤z) {a : List Int} (h : ∀ c∈a, 0≤c) : 0≤eval z a := by
  induction a with
  | nil => simp [eval]
  | cons a as ih =>
    have ha := h a (by simp)
    have hs := ih (fun c hc => h c (by simp [hc]))
    exact Int.add_nonneg ha (Int.mul_nonneg hz hs)

theorem eval_nonpos {z : Int} (hz : 0≤z) {a : List Int} (h : ∀ c∈a, c≤0) : eval z a≤0 := by
  induction a with
  | nil => simp [eval]
  | cons a as ih =>
    have ha := h a (by simp)
    have hs := ih (fun c hc => h c (by simp [hc]))
    exact Int.add_nonpos ha (Int.mul_nonpos_of_nonneg_of_nonpos hz hs)

/-- Coefficientwise sandwich certification, valid for every integer z≥0. -/
theorem sandwich {z N t : Int} (hz : 0≤z) (A B : List Int)
    (hu : ∀ c∈add (mul1 (N-t) B) (scale (-t) A), c≤0)
    (hl : ∀ c∈add (mul1 (N-t+1) B) (scale (-t) A), 0≤c) :
    (z+N-t)*eval z B≤t*eval z A ∧ t*eval z A≤(z+N-t+1)*eval z B := by
  have h1 := eval_nonpos hz hu
  have h2 := eval_nonneg hz hl
  simp only [eval_add,eval_mul1,eval_scale,Int.neg_mul] at h1 h2
  have he1 : z+(N-t)=z+N-t := by omega
  have he2 : z+(N-t+1)=z+N-t+1 := by omega
  rw [he1] at h1
  rw [he2] at h2
  omega

end MeteredPoly18
#print axioms MeteredPoly18.eval_add
#print axioms MeteredPoly18.eval_scale
#print axioms MeteredPoly18.eval_mul1
#print axioms MeteredPoly18.eval_nonneg
#print axioms MeteredPoly18.eval_nonpos
#print axioms MeteredPoly18.sandwich

namespace MeteredPoly18
open MeteredBand18

def polySumRange (f : Nat → List Int) : Nat → List Int
  | 0 => []
  | n+1 => add (polySumRange f n) (f n)

theorem eval_sumRange (z : Int) (f : Nat → List Int) (g : Nat → Nat) (n : Nat)
    (h : ∀ p<n, eval z (f p) = (g p : Int)) :
    eval z (polySumRange f n) = (sumRange g n : Int) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [polySumRange,eval_add,sumRange,Int.natCast_add]
    rw [ih (fun p hp=>h p (by omega)),h n (by omega)]

def polyBandEval (N t : Nat) (w : List Nat → Nat) : Nat → List Nat → List Int
  | 0,q => [(w q : Int)]
  | k+1,q =>
    let L := (k+2)*t
    let K := (k+1)*t
    let tail := (project K q).tail
    add (polySumRange (fun p => match park q p with
      | none => []
      | some x => polyBandEval N t w k (tail++[min x K])) L)
      (mul1 (Int.ofNat N-Int.ofNat L) (polyBandEval N t w k (tail++[K])))

/-- The coefficient recursion exactly equals the natural-number band transfer
for all nonnegative integer values of z, assuming N contains the initial band. -/
theorem polyBand_correct (N t z : Nat) (w : List Nat → Nat) (k : Nat) (q : List Nat)
    (hN : (k+1)*t≤N) :
    eval (z : Int) (polyBandEval N t w k q) = (bandEval (N+z) t w k q : Int) := by
  induction k generalizing q with
  | zero => simp [polyBandEval,eval,bandEval]
  | succ k ih =>
    let L := (k+2)*t
    let K := (k+1)*t
    let tail := (project K q).tail
    let f := fun p => match park q p with
      | none => []
      | some x => polyBandEval N t w k (tail++[min x K])
    let g := fun p => match park q p with
      | none => 0
      | some x => bandEval (N+z) t w k (tail++[min x K])
    have hLN : L≤N := hN
    have hLK : L=K+t := by simp [L,K,Nat.add_mul]; omega
    have hKN : K≤N := by omega
    have hfg : ∀ p<L, eval (z : Int) (f p) = (g p : Int) := by
      intro p _
      dsimp [f,g]
      cases hp : park q p with
      | none => rfl
      | some x => exact ih _ hKN
    change eval (z : Int) (add (polySumRange f L) (mul1 ((N : Int)-(L : Int)) (polyBandEval N t w k (tail++[K])))) = (sumRange g L + (N+z-L)*bandEval (N+z) t w k (tail++[K]) : Nat)
    rw [eval_add,eval_sumRange _ _ _ _ hfg,eval_mul1,ih _ hKN]
    simp only [Int.natCast_add,Int.natCast_mul]
    have hcast : ((N+z-L : Nat) : Int) = (z : Int)+((N : Int)-(L : Int)) := by omega
    rw [hcast]

/-- Fully operational coefficient certificate for a given initial state. The
finite all-state coefficient hypotheses are the only computational obligations. -/
theorem operational_sandwich (N t z k : Nat) (ht : 0<t) (q : List Nat)
    (hq : q.length=t) (hN : (k+1)*t≤N)
    (hu : ∀ c∈add (mul1 ((N:Int)-(t:Int)) (polyBandEval N t (tailLen t) k (project ((k+1)*t) q))) (scale (-(t:Int)) (polyBandEval N t (fun _=>1) k (project ((k+1)*t) q))), c≤0)
    (hl : ∀ c∈add (mul1 ((N:Int)-(t:Int)+1) (polyBandEval N t (tailLen t) k (project ((k+1)*t) q))) (scale (-(t:Int)) (polyBandEval N t (fun _=>1) k (project ((k+1)*t) q))), 0≤c) :
    ((N:Int)+(z:Int)-(t:Int))*(fullEval (N+z) (tailLen t) k q : Int) ≤ (t:Int)*(fullEval (N+z) (fun _=>1) k q : Int) ∧
    (t:Int)*(fullEval (N+z) (fun _=>1) k q : Int) ≤ ((N:Int)+(z:Int)-(t:Int)+1)*(fullEval (N+z) (tailLen t) k q : Int) := by
  have h := sandwich (z:=(z:Int)) (by omega) _ _ hu hl
  rw [polyBand_correct N t z (tailLen t) k _ hN,polyBand_correct N t z (fun _=>1) k _ hN] at h
  have hn : (k+1)*t≤N+z := by omega
  rw [←band_correct ht (fun _=>1) (by intros; rfl) k q hq hn,
      ←band_correct ht (tailLen t) (fun q=>tail_project (q:=q) (by omega)) k q hq hn] at h
  have he : (z:Int)+(N:Int)-(t:Int)=(N:Int)+(z:Int)-(t:Int) := by omega
  rw [he] at h
  exact h

end MeteredPoly18
#print axioms MeteredPoly18.polyBand_correct
#print axioms MeteredPoly18.operational_sandwich

namespace MeteredBand18

theorem sumRange_mul (c : Nat) (f : Nat → Nat) (n : Nat) :
    c*sumRange f n = sumRange (fun p=>c*f p) n := by
  induction n with
  | zero => simp [sumRange]
  | succ n ih => simp only [sumRange,Nat.mul_add,ih]

theorem sumRange_le {f g : Nat → Nat} {n : Nat} (h : ∀ p<n, f p≤g p) :
    sumRange f n≤sumRange g n := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih => exact Nat.add_le_add (ih (fun p hp=>h p (by omega))) (h n (by omega))

theorem fullEval_split (n : Nat) (w : List Nat → Nat) (a b : Nat) (q : List Nat) :
    fullEval n w (a+b) q = fullEval n (fullEval n w b) a q := by
  induction a generalizing q with
  | zero => simp [fullEval]
  | succ a ih =>
    have he : a+1+b=(a+b)+1 := by omega
    rw [he]
    simp only [fullEval]
    apply sumRange_congr
    intro p _
    cases hx : park q p with
    | none => rfl
    | some x => exact ih _

/-- A nonnegative transfer preserves any scaled weight inequality on an
invariant state space. -/
theorem fullEval_linear_le (n : Nat) (P : List Nat → Prop)
    (inv : ∀ q p x, P q → p<n → park q p=some x → P (q.tail++[x]))
    (A B : List Nat → Nat) (c d : Nat) (h : ∀ q, P q → c*A q≤d*B q)
    (k : Nat) (q : List Nat) (hq : P q) :
    c*fullEval n A k q≤d*fullEval n B k q := by
  induction k generalizing q with
  | zero => exact h q hq
  | succ k ih =>
    simp only [fullEval,sumRange_mul]
    apply sumRange_le
    intro p hp
    cases hx : park q p with
    | none => simp
    | some x => exact ih _ (inv q p x hq hp hx)

/-- A single certified horizon controls every longer horizon. -/
theorem horizon_sandwich (n t k : Nat) (P : List Nat → Prop)
    (inv : ∀ q p x, P q → p<n → park q p=some x → P (q.tail++[x]))
    (h : ∀ q, P q → (n-t)*fullEval n (tailLen t) k q≤t*fullEval n (fun _=>1) k q ∧
          t*fullEval n (fun _=>1) k q≤(n-t+1)*fullEval n (tailLen t) k q)
    (a : Nat) (q : List Nat) (hq : P q) :
    (n-t)*fullEval n (tailLen t) (a+k) q≤t*fullEval n (fun _=>1) (a+k) q ∧
    t*fullEval n (fun _=>1) (a+k) q≤(n-t+1)*fullEval n (tailLen t) (a+k) q := by
  rw [fullEval_split,fullEval_split]
  exact ⟨fullEval_linear_le n P inv _ _ _ _ (fun q hq=>(h q hq).1) a q hq,
         fullEval_linear_le n P inv _ _ _ _ (fun q hq=>(h q hq).2) a q hq⟩

/-- Full FIFO states have t distinct actual street offsets. -/
def Full (n t : Nat) (q : List Nat) : Prop := q.length=t ∧ q.Nodup ∧ ∀ x∈q, x<n

theorem full_invariant {n t : Nat} (ht : 0<t) (q : List Nat) (p x : Nat)
    (hq : Full n t q) (hp : p<n) (hx : park q p=some x) : Full n t (q.tail++[x]) := by
  obtain ⟨hl,hd,hb⟩ := hq
  obtain ⟨hxp,hxn,_⟩ := (park_spec q p x).mp hx
  have hsub : ∀ y∈q.tail, y∈q := by
    cases q with
    | nil => simp
    | cons a q => intro y hy; exact List.mem_cons_of_mem _ hy
  refine ⟨next_length hl ht, ?_, ?_⟩
  · apply List.nodup_append.mpr
    refine ⟨hd.tail,by simp,?_⟩
    intro y hy z hz
    simp at hz
    subst z
    intro he
    subst y
    exact hxn (hsub x hy)
  · intro y hy
    simp only [List.mem_append,List.mem_singleton] at hy
    rcases hy with hy|rfl
    · exact hb y (hsub y hy)
    · omega

end MeteredBand18
#print axioms MeteredBand18.fullEval_split
#print axioms MeteredBand18.fullEval_linear_le
#print axioms MeteredBand18.horizon_sandwich
#print axioms MeteredBand18.full_invariant
