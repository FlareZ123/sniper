import Std

/-! Kernel-checked monomial support bounds for the all-rank Frobenius
representation-count q-difference operator. The finite-field count,
formal series derivation, and q-adic Gauss norm argument are analytic.
All degrees and shift indices are integers. The list records paths before
cancellation, so upper bounds apply to the actual operator. -/
namespace FrobeniusSlope34

structure Mono where
  j : Int
  a : Int
  deriving DecidableEq, Repr

def shifted (s : Int) (m : Mono) : Mono := ⟨m.j+1,m.a+s⟩
def left0 (r : Int) : List Mono := [⟨0,0⟩,⟨0,1⟩,⟨2,r⟩]
def right0 (r : Int) : List Mono := [⟨-1,0⟩,⟨-1,1⟩,⟨1,r⟩]
def step (r : Int) (i : Nat) (p : List Mono × List Mono) : List Mono × List Mono :=
  let b := p.2 ++ p.1.map (shifted (r-(i:Int)))
  (p.1 ++ b.map (shifted (i:Int)), b)
def stages (r : Int) : Nat → List Mono × List Mono
  | 0 => (left0 r,right0 r)
  | i+1 => step r (i+1) (stages r i)

def w (r : Int) (m : Mono) : Int := 2*m.a-r*m.j
def u (r : Int) (m : Mono) : Int := (r+2)*m.a-r*m.j

def leftBound (r i : Int) (m : Mono) : Prop :=
  0 ≤ m.a ∧ -1 ≤ m.j ∧ m.a ≤ (i+1)*r ∧
  0 ≤ w r m ∧ u r m ≤ (i+1)*r*r

def rightBound (r i : Int) (m : Mono) : Prop :=
  0 ≤ m.a ∧ -1 ≤ m.j ∧ m.a ≤ (i+1)*r-i ∧
  r-2*i ≤ w r m ∧ u r m ≤ (i+1)*r*r+r-(r+2)*i

theorem sq_ge_d (r : Int) (hr : 2 ≤ r) : r+2 ≤ r*r := by
  have h := Int.mul_nonneg (by omega : 0 ≤ r-2) (by omega : 0 ≤ r+1)
  grind

theorem base_left (r : Int) (hr : 2 ≤ r) (m : Mono) (hm : m ∈ left0 r) :
    leftBound r 0 m := by
  simp [left0] at hm
  rcases hm with h | h | h <;> subst m <;> unfold leftBound w u <;> simp
  all_goals have hs := sq_ge_d r hr
  all_goals have h0 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ r)
  all_goals grind

theorem base_right (r : Int) (hr : 2 ≤ r) (m : Mono) (hm : m ∈ right0 r) :
    rightBound r 0 m := by
  simp [right0] at hm
  rcases hm with h | h | h <;> subst m <;> unfold rightBound w u <;> simp
  all_goals have hs := sq_ge_d r hr
  all_goals have h0 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ r)
  all_goals grind

theorem retain_right (r i : Int) (hr : 2 ≤ r) (m : Mono)
    (hm : rightBound r i m) : rightBound r (i+1) m := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  have hs := sq_ge_d r hr
  unfold rightBound
  refine ⟨ha,hj,?_,?_,?_⟩ <;> grind

theorem new_right (r i : Int) (hr : 2 ≤ r) (hi : 0 ≤ i)
    (ht : 2*(i+1) < r) (m : Mono) (hm : leftBound r i m) :
    rightBound r (i+1) (shifted (r-(i+1)) m) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  unfold rightBound shifted w u at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> grind

theorem retain_left (r i : Int) (hr : 2 ≤ r) (m : Mono)
    (hm : leftBound r i m) : leftBound r (i+1) m := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  have h0 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ r)
  unfold leftBound
  refine ⟨ha,hj,?_,hW,?_⟩ <;> grind

theorem new_left (r i : Int) (hr : 2 ≤ r) (hi : 0 ≤ i) (m : Mono)
    (hm : rightBound r (i+1) m) :
    leftBound r (i+1) (shifted (i+1) m) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  unfold leftBound shifted w u at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> grind

-- All stages, with the exact two lists of monomial-construction paths.
theorem stages_bound (r : Int) (hr : 2 ≤ r) (i : Nat) (hi : 2*(i:Int) < r) :
    (∀ m ∈ (stages r i).1, leftBound r (i:Int) m) ∧
    (∀ m ∈ (stages r i).2, rightBound r (i:Int) m) := by
  induction i with
  | zero =>
    exact ⟨fun m hm => base_left r hr m hm, fun m hm => base_right r hr m hm⟩
  | succ i ih =>
    have hp : 2*(i:Int) < r := by omega
    obtain ⟨hl, hb⟩ := ih hp
    let b := (stages r i).2 ++ (stages r i).1.map (shifted (r-((i+1:Nat):Int)))
    have hbb : ∀ m ∈ b, rightBound r ((i:Int)+1) m := by
      intro m hm
      dsimp [b] at hm
      rw [List.mem_append] at hm
      rcases hm with hm|hm
      · exact retain_right r (i:Int) hr m (hb m hm)
      · rw [List.mem_map] at hm
        obtain ⟨n,hn,rfl⟩ := hm
        simpa using new_right r (i:Int) hr (by omega) (by omega) n (hl n hn)
    constructor
    · intro m hm
      change m ∈ (stages r i).1 ++ b.map (shifted ((i+1:Nat):Int)) at hm
      rw [List.mem_append] at hm
      rcases hm with hm|hm
      · simpa using retain_left r (i:Int) hr m (hl m hm)
      · rw [List.mem_map] at hm
        obtain ⟨n,hn,rfl⟩ := hm
        simpa using new_left r (i:Int) hr (by omega) n (hbb n hn)
    · intro m hm
      change m ∈ b at hm
      simpa using hbb m hm

-- Finishing z*(right-left+z*T^k*left) for even r=2k.
def endMono (j a : Int) (m : Mono) : Mono := ⟨m.j+j,m.a+a⟩
def evenPaths (r : Int) (k : Nat) : List Mono :=
  let p := stages r (k-1)
  p.2.map (endMono 1 0) ++ p.1.map (endMono 1 0) ++ p.1.map (endMono 2 (k:Int))
def oddPaths (r : Int) (k : Nat) : List Mono :=
  let p := stages r k
  p.2.map (endMono 1 0) ++ p.1.map (endMono 1 0)

-- Amax=(r*(r+1))/2 and Umax=(r+2)*(Amax-r), written
-- without division by using doubled inequalities.
def finalBound (r : Int) (m : Mono) : Prop :=
  0 ≤ m.a ∧ 0 ≤ m.j ∧ 2*m.a ≤ r*(r+1) ∧
  -r ≤ w r m ∧ 2*u r m ≤ (r+2)*r*(r-1)

theorem even_right_finish (r k : Int) (hr : 2 ≤ r) (hk : r = 2*k)
    (m : Mono) (hm : rightBound r (k-1) m) :
    finalBound r (endMono 1 0 m) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  have h0 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ k-1)
  subst r
  unfold finalBound endMono w u at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> grind

theorem even_left_finish (r k : Int) (hr : 2 ≤ r) (hk : r = 2*k)
    (m : Mono) (hm : leftBound r (k-1) m) :
    finalBound r (endMono 1 0 m) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  have h0 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ k-1)
  subst r
  unfold finalBound endMono w u at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> grind

theorem even_middle_finish (r k : Int) (hr : 2 ≤ r) (hk : r = 2*k)
    (m : Mono) (hm : leftBound r (k-1) m) :
    finalBound r (endMono 2 k m) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  subst r
  unfold finalBound endMono w u at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> grind

theorem odd_right_finish (r k : Int) (hr : 3 ≤ r) (hk : r = 2*k+1)
    (m : Mono) (hm : rightBound r k m) :
    finalBound r (endMono 1 0 m) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  have h0 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ k)
  have h1 := Int.mul_nonneg (by omega : 0 ≤ r+2) (by omega : 0 ≤ k)
  have h2 := Int.mul_nonneg (by omega : 0 ≤ r+2) (by omega : 0 ≤ k-1)
  subst r
  unfold finalBound endMono w u at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> grind

theorem odd_left_finish (r k : Int) (hr : 3 ≤ r) (hk : r = 2*k+1)
    (m : Mono) (hm : leftBound r k m) :
    finalBound r (endMono 1 0 m) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  subst r
  unfold finalBound endMono w u at *
  refine ⟨?_,?_,?_,?_,?_⟩ <;> grind

theorem even_paths_bound (k : Nat) (hk : 1 ≤ k) (m : Mono)
    (hm : m ∈ evenPaths (2*(k:Int)) k) : finalBound (2*(k:Int)) m := by
  let r := 2*(k:Int)
  have hr : 2 ≤ r := by dsimp [r]; omega
  obtain ⟨hl,hb⟩ := stages_bound r hr (k-1) (by dsimp [r]; omega)
  simp only [evenPaths, List.mem_append, List.mem_map] at hm
  rcases hm with (⟨n,hn,rfl⟩|⟨n,hn,rfl⟩)|⟨n,hn,rfl⟩
  · apply even_right_finish r (k:Int) hr rfl
    have h := hb n hn
    have he : ((k-1:Nat):Int) = (k:Int)-1 := by omega
    rw [he] at h
    exact h
  · apply even_left_finish r (k:Int) hr rfl
    have h := hl n hn
    have he : ((k-1:Nat):Int) = (k:Int)-1 := by omega
    rw [he] at h
    exact h
  · apply even_middle_finish r (k:Int) hr rfl
    have h := hl n hn
    have he : ((k-1:Nat):Int) = (k:Int)-1 := by omega
    rw [he] at h
    exact h

theorem odd_paths_bound (k : Nat) (hk : 1 ≤ k) (m : Mono)
    (hm : m ∈ oddPaths (2*(k:Int)+1) k) : finalBound (2*(k:Int)+1) m := by
  let r := 2*(k:Int)+1
  have hr : 3 ≤ r := by dsimp [r]; omega
  obtain ⟨hl,hb⟩ := stages_bound r (by omega) k (by dsimp [r]; omega)
  simp only [oddPaths,List.mem_append,List.mem_map] at hm
  rcases hm with ⟨n,hn,rfl⟩|⟨n,hn,rfl⟩
  · exact odd_right_finish r (k:Int) hr rfl n (hb n hn)
  · exact odd_left_finish r (k:Int) hr rfl n (hl n hn)

-- Exact top path, not merely an upper bound: retaining old paths cannot
-- attain the new maximal shift, so the final extreme coefficient is nonzero.
def topFilter (a : Int) (xs : List Mono) : List Mono := xs.filter (fun m => m.a == a)

theorem filter_empty_of_lt (a : Int) (xs : List Mono)
    (h : ∀ m ∈ xs, m.a < a) : topFilter a xs = [] := by
  unfold topFilter
  rw [List.filter_eq_nil_iff]
  intro m hm he
  have he' := beq_iff_eq.mp he
  have hl := h m hm
  omega

theorem filter_end (a j s : Int) (xs : List Mono) :
    topFilter a (xs.map (endMono j s)) = (topFilter (a-s) xs).map (endMono j s) := by
  unfold topFilter
  rw [List.filter_map]
  congr 1
  apply List.filter_congr
  intro m hm
  simp only [Function.comp_apply, endMono]
  apply Bool.eq_iff_iff.mpr
  simp only [beq_iff_eq]
  omega

theorem filter_append34 (a : Int) (xs ys : List Mono) :
    topFilter a (xs++ys) = topFilter a xs ++ topFilter a ys := by
  exact List.filter_append xs ys

theorem stages_top (r : Int) (hr : 2 ≤ r) (i : Nat) (hi : 2*(i:Int) < r) :
    topFilter (((i+1:Nat):Int)*r) (stages r i).1 = [⟨2+2*(i:Int),((i+1:Nat):Int)*r⟩] ∧
    topFilter (((i+1:Nat):Int)*r-(i:Int)) (stages r i).2 = [⟨1+2*(i:Int),((i+1:Nat):Int)*r-(i:Int)⟩] := by
  induction i with
  | zero =>
    have h0 : r ≠ 0 := by omega
    have h1 : (1:Int) ≠ r := by omega
    simp [stages,left0,right0,topFilter,h0,h0.symm,h1]
  | succ i ih =>
    have hp : 2*(i:Int) < r := by omega
    obtain ⟨hl,hb⟩ := ih hp
    obtain ⟨hL,hB⟩ := stages_bound r hr i hp
    let I : Int := (i:Int)+1
    let Lmax : Int := (I+1)*r
    let Rmax : Int := Lmax-I
    let b := (stages r i).2 ++ (stages r i).1.map (shifted (r-I))
    have heL : ((i+1:Nat):Int)*r = I*r := by simp [I]
    have hbtop : topFilter Rmax b = [⟨1+2*I,Rmax⟩] := by
      dsimp [b]
      rw [filter_append34]
      have hn : topFilter Rmax (stages r i).2 = [] := by
        apply filter_empty_of_lt
        intro m hm
        have ha := (hB m hm).2.2.1
        dsimp [Rmax,Lmax,I] at *
        grind
      rw [hn]
      change [] ++ topFilter Rmax (List.map (endMono 1 (r-I)) (stages r i).1) = _
      rw [filter_end]
      have he : Rmax-(r-I) = ((i+1:Nat):Int)*r := by dsimp [Rmax,Lmax,I]; grind
      rw [he,hl]
      simp only [List.nil_append,List.map_cons,List.map_nil,endMono]
      congr 2 <;> dsimp [I,Rmax,Lmax] <;> grind
    constructor
    · change topFilter Lmax ((stages r i).1 ++ b.map (shifted I)) = [⟨2+2*I,Lmax⟩]
      rw [filter_append34]
      have hn : topFilter Lmax (stages r i).1 = [] := by
        apply filter_empty_of_lt
        intro m hm
        have ha := (hL m hm).2.2.1
        dsimp [Lmax,I] at *
        grind
      rw [hn]
      change [] ++ topFilter Lmax (List.map (endMono 1 I) b) = _
      rw [filter_end]
      have he : Lmax-I = Rmax := rfl
      rw [he,hbtop]
      simp only [List.nil_append,List.map_cons,List.map_nil,endMono]
      congr 2 <;> dsimp [Lmax,Rmax,I] <;> grind
    · exact hbtop

theorem even_top (k : Nat) (hk : 1 ≤ k) :
    let r : Int := 2*(k:Int)
    let A : Int := (k:Int)*r+(k:Int)
    topFilter A (evenPaths r k) = [⟨r+2,A⟩] := by
  dsimp only
  let r : Int := 2*(k:Int)
  let A : Int := (k:Int)*r+(k:Int)
  have hr : 2 ≤ r := by dsimp [r]; omega
  have hi : 2*((k-1:Nat):Int) < r := by dsimp [r]; omega
  have hki : ((k-1:Nat):Int) = (k:Int)-1 := by omega
  obtain ⟨hl,hb⟩ := stages_bound r hr (k-1) hi
  obtain ⟨htl,htb⟩ := stages_top r hr (k-1) hi
  change topFilter A (evenPaths r k) = [⟨r+2,A⟩]
  simp only [evenPaths,filter_append34,filter_end]
  have hL : topFilter (A-0) (stages r (k-1)).1 = [] := by
    apply filter_empty_of_lt
    intro m hm
    have h := (hl m hm).2.2.1
    rw [hki] at h
    dsimp [A]
    grind
  have hB : topFilter (A-0) (stages r (k-1)).2 = [] := by
    apply filter_empty_of_lt
    intro m hm
    have h := (hb m hm).2.2.1
    rw [hki] at h
    dsimp [A]
    grind
  rw [hB,hL]
  have htop : A-(k:Int) = (((k-1+1:Nat):Int)*r) := by
    dsimp [A]
    rw [hki]
    grind
  rw [htop,htl]
  simp only [List.map_nil,List.nil_append,List.map_cons,endMono]
  congr 2 <;> dsimp [A,r] <;> grind

theorem odd_top (k : Nat) (hk : 1 ≤ k) :
    let r : Int := 2*(k:Int)+1
    let A : Int := ((k:Int)+1)*r
    topFilter A (oddPaths r k) = [⟨r+2,A⟩] := by
  dsimp only
  let r : Int := 2*(k:Int)+1
  let A : Int := ((k:Int)+1)*r
  have hr : 2 ≤ r := by dsimp [r]; omega
  obtain ⟨hl,hb⟩ := stages_bound r hr k (by dsimp [r]; omega)
  obtain ⟨htl,htb⟩ := stages_top r hr k (by dsimp [r]; omega)
  change topFilter A (oddPaths r k) = [⟨r+2,A⟩]
  simp only [oddPaths,filter_append34,filter_end]
  have hB : topFilter (A-0) (stages r k).2 = [] := by
    apply filter_empty_of_lt
    intro m hm
    have h := (hb m hm).2.2.1
    dsimp [A]
    grind
  rw [hB]
  have htop : A-0 = (((k+1:Nat):Int)*r) := by dsimp [A]; grind
  rw [htop,htl]
  simp only [List.map_nil,List.nil_append,List.map_cons,endMono]
  congr 2 <;> dsimp [A,r] <;> grind

-- The B operator multiplies each nonzero shift a by a product of a-1
-- linear factors in z. Its possible added degree is t between 0 and a-1.
theorem twist_support (r : Int) (hr : 2 ≤ r) (m : Mono) (hm : finalBound r m)
    (t : Int) (ht : 0 ≤ t) (ht' : t ≤ m.a-1) :
    let n := endMono t 0 m
    0 ≤ u r n ∧ 2*u r n ≤ (r+2)*r*(r-1) ∧
    2*r*n.j+2*u r n ≤ (r+2)*r*(r+1) := by
  rcases hm with ⟨ha,hj,hA,hW,hU⟩
  have h0 := Int.mul_nonneg (by omega : 0 ≤ r) ht
  have h1 := Int.mul_nonneg (by omega : 0 ≤ r) (by omega : 0 ≤ m.a-1-t)
  have h2 := Int.mul_nonneg (by omega : 0 ≤ r+2) (by omega : 0 ≤ r*(r+1)-2*m.a)
  simp only [endMono]
  unfold w u at *
  refine ⟨?_,?_,?_⟩ <;> grind

-- After multiplication by P(z^d)/P(q^u z^d), the added degree is d*u.
-- This is exactly the degree-slope inequality used in the Gauss proof.
theorem conjugated_degree (r j U D : Int) (hr : 1 ≤ r)
    (h : 2*r*j+2*U ≤ (r+2)*r*(r+1))
    (hd : 2*D = (r+2)*(r+1)) :
    r*(j+(r+2)*U-D) ≤ (r*(r+2)-1)*U := by
  have he : (r+2)*r*(r+1) = 2*r*D := by
    calc
      (r+2)*r*(r+1) = r*((r+2)*(r+1)) := by grind
      _ = r*(2*D) := by rw [← hd]
      _ = 2*r*D := by grind
  rw [he] at h
  grind

-- Twisted coefficient quadratic: regular summand f contributes binom(f,2).
theorem split_twist_identity (r m f : Int) :
    (r+2)*(2*r*f*m+(r+1)*(r+1)*f*f-(r+1)*f) +
      r*(m*(m-1)-(m+(r+2)*f)*(m+(r+2)*f-1)) = (r+2)*f*(f-1) := by
  grind

-- Reciprocal conversion of the Gauss slope to the final exponent.
theorem coefficient_identity (r : Int) :
    r*(r*(r+2)-1)+r = r*r*(r+2) := by grind

-- Scalar kernel of the discrete Gauss-norm barrier. Here H is an
-- integer-scaled log norm, with integer grid and shifts. The analytic
-- multiplicativity and recurrence provide the hypotheses, not a Lean axiom.
theorem quadratic_upper_step (a b c t u g0 g1 e : Int)
    (hp : 2*g0 ≤ a*(t-u)*(t-u)+b*(t-u)+c)
    (hr : g1 ≤ g0+a*u*t+e) (he : a*u*u+2*e ≤ b*u) :
    2*g1 ≤ a*t*t+b*t+c := by grind

theorem quadratic_upper_induction (H : Nat → Int) (a b c : Int) (T : Nat)
    (base : ∀ t < T, 2*H t ≤ a*(t:Int)*(t:Int)+b*(t:Int)+c)
    (recurrence : ∀ t ≥ T, ∃ u : Nat, 1 ≤ u ∧ u ≤ t ∧ ∃ e : Int,
      H t ≤ H (t-u)+a*(u:Int)*(t:Int)+e ∧ a*(u:Int)*(u:Int)+2*e ≤ b*(u:Int)) :
    ∀ t : Nat, 2*H t ≤ a*(t:Int)*(t:Int)+b*(t:Int)+c := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : t < T
    · exact base t h
    · obtain ⟨u,hu,hut,e,hr,he⟩ := recurrence t (by omega)
      have hp := ih (t-u) (by omega)
      have hcast : ((t-u:Nat):Int) = (t:Int)-(u:Int) := by omega
      rw [hcast] at hp
      exact quadratic_upper_step a b c (t:Int) (u:Int) (H (t-u)) (H t) e hp hr he

-- If the extreme shift is not uniquely dominant, the maximizing index
-- must be at least slope*t minus a bounded constant.
theorem max_shift_index (s t U u n C DU Du G0 G1 cU cu : Int)
    (ht : 0 ≤ t) (hU : u < U) (hC : 0 ≤ C)
    (hd : s*(U-u) ≤ DU-Du)
    (hinc : G1-G0 ≤ (U-u)*n)
    (hconst : cu-cU ≤ C)
    (hnondom : G0+DU*t+cU ≤ G1+Du*t+cu) :
    s*t-C ≤ n := by
  have h1 := Int.mul_nonneg (by omega : 0 ≤ DU-Du-s*(U-u)) ht
  by_cases h : s*t-C ≤ n
  · exact h
  · have h2 := Int.mul_nonneg (by omega : 0 ≤ U-u-1) (by omega : 0 ≤ s*t-n)
    grind

-- Lower quadratic growth from the now-forced index at every grid point.
theorem lower_step (s C t H0 H1 : Int) (h : H1-H0 ≥ s*t-C) :
    2*H1-s*(t+1)*t+2*C*(t+1) ≥ 2*H0-s*t*(t-1)+2*C*t := by grind

#print axioms sq_ge_d
#print axioms base_left
#print axioms base_right
#print axioms retain_right
#print axioms new_right
#print axioms retain_left
#print axioms new_left
#print axioms stages_bound
#print axioms even_right_finish
#print axioms even_left_finish
#print axioms even_middle_finish
#print axioms odd_right_finish
#print axioms odd_left_finish
#print axioms even_paths_bound
#print axioms odd_paths_bound
#print axioms filter_empty_of_lt
#print axioms filter_end
#print axioms filter_append34
#print axioms stages_top
#print axioms even_top
#print axioms odd_top
#print axioms twist_support
#print axioms conjugated_degree
#print axioms split_twist_identity
#print axioms coefficient_identity
#print axioms quadratic_upper_step
#print axioms quadratic_upper_induction
#print axioms max_shift_index
#print axioms lower_step
end FrobeniusSlope34
