import Std

/-! Weighted path near-half terminal cover: reusable certified selection,
    literal local departure walks, and exact budget inequalities. -/
namespace NearHalfTerminalAgent46

set_option maxHeartbeats 1000000
set_option linter.unusedVariables false

-- The vertex weight is paid on departure.  The path is 0,...,n-1.
inductive Walk (n : Nat) (w : Nat -> Nat) : Nat -> Nat -> Nat -> Prop where
  | nil (s : Nat) (hs : s < n) : Walk n w s s 0
  | step {s u t d : Nat} (hs : s < n) (ha : s+1=u ∨ u+1=s)
      (tail : Walk n w u t d) : Walk n w s t (w s+d)

def Reaches (n : Nat) (w : Nat -> Nat) (r s t : Nat) : Prop :=
  ∃ d, d <= r ∧ Walk n w s t d

theorem self (n : Nat) (w : Nat -> Nat) (r s : Nat) (hs : s<n) :
    Reaches n w r s s := ⟨0, Nat.zero_le _, Walk.nil s hs⟩

theorem next (n : Nat) (w : Nat -> Nat) (r s t : Nat)
    (hs : s<n) (ht : t<n) (ha : s+1=t ∨ t+1=s) (hr : w s<=r) :
    Reaches n w r s t := by
  refine ⟨w s, hr, ?_⟩
  simpa using Walk.step hs ha (Walk.nil t ht : Walk n w t t 0)

theorem two (n : Nat) (w : Nat -> Nat) (r s u t : Nat)
    (hs : s<n) (hu : u<n) (ht : t<n) (ha : s+1=u ∨ u+1=s)
    (hb : u+1=t ∨ t+1=u) (hr : w s+w u<=r) : Reaches n w r s t := by
  refine ⟨w s+w u, hr, ?_⟩
  simpa using Walk.step hs ha (Walk.step hu hb (Walk.nil t ht : Walk n w t t 0))

theorem triple (n : Nat) (w : Nat -> Nat) (r k v : Nat)
    (hn : k+3<=n) (hr : w (k+1)<=r) (hv : k<=v ∧ v<k+3) :
    Reaches n w r (k+1) v := by
  by_cases h : v=k+1
  · subst v; exact self n w r (k+1) (by omega)
  · exact next n w r (k+1) v (by omega) (by omega) (by omega) hr

theorem quad (n : Nat) (w : Nat -> Nat) (r k v : Nat)
    (hn : k+4<=n) (hr : w (k+1)+w (k+2)<=r) (hv : k<=v ∧ v<k+4) :
    Reaches n w r (k+1) v := by
  by_cases h : v=k+3
  · subst v
    exact two n w r (k+1) (k+2) (k+3) (by omega) (by omega) (by omega)
      (Or.inl rfl) (Or.inl rfl) hr
  · exact triple n w r k v (by omega) (by omega) (by omega)

theorem quint (n : Nat) (w : Nat -> Nat) (r k v : Nat)
    (hn : k+5<=n) (hl : w (k+1)+w (k+2)<=r)
    (hr : w (k+2)+w (k+3)<=r) (hv : k<=v ∧ v<k+5) :
    Reaches n w r (k+2) v := by
  by_cases h : v=k
  · subst v
    exact two n w r (k+2) (k+1) k (by omega) (by omega) (by omega)
      (Or.inr (by omega)) (Or.inr rfl) (by omega)
  by_cases h' : v=k+4
  · subst v
    exact two n w r (k+2) (k+3) (k+4) (by omega) (by omega) (by omega)
      (Or.inl rfl) (Or.inl rfl) hr
  · have hcost : w (k+1+1)<=r := by rw [show k+1+1=k+2 by omega]; omega
    exact triple n w r (k+1) v (by omega) hcost (by omega)

-- Ordered candidate starts have at least the separation of their indices.
theorem ordered_gap {xs : List Nat} (hs : xs.Pairwise (· < ·))
    (i j : Nat) (hi : i<xs.length) (hj : j<xs.length) (hij : i<=j) :
    xs[i]+(j-i)<=xs[j] := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i
    simp
  | succ j ih =>
    by_cases h : i=j+1
    · subst i; simp
    · have hprev : j<xs.length := by omega
      have hgap := ih hprev (by omega)
      have hn := List.pairwise_iff_getElem.mp hs j (j+1) hprev hj (by omega)
      omega

-- Take every h-th start; no conflict is possible. Count bound is sharp.
theorem pack {xs : List Nat} (hs : xs.Pairwise (· < ·)) (h q : Nat)
    (hh : 0<h) (hq : 0<q) (hc : h*(q-1)<xs.length) :
    ∃ f : Nat -> Nat, (∀ i, i<q -> f i ∈ xs) ∧
      (∀ i j, i<j -> j<q -> f i+h<=f j) := by
  have hidx : ∀ i, i<q -> h*i<xs.length := by
    intro i hi
    have hb := Nat.mul_le_mul_left h (show i<=q-1 by omega)
    omega
  let f := fun i => if hi : h*i<xs.length then xs[h*i] else 0
  refine ⟨f, ?_, ?_⟩
  · intro i hi
    simp only [f, dite_eq_left (hidx i hi)]
    exact List.getElem_mem (hidx i hi)
  · intro i j hij hj
    have hi := hidx i (by omega)
    have hj' := hidx j hj
    have hm := Nat.mul_le_mul_left h (show i+1<=j by omega)
    rw [Nat.mul_add, Nat.mul_one] at hm
    have hg := ordered_gap hs (h*i) (h*j) hi hj' (by omega)
    simp only [f, dite_eq_left hi, dite_eq_left hj']
    omega

-- Sum of adjacent internal excess-pairs is no more than twice vertex excess.
def pairs : List Nat -> List Nat
  | [] => []
  | [_] => []
  | a::b::xs => (a+b)::pairs (b::xs)

theorem pairs_length (xs : List Nat) : (pairs xs).length=xs.length-1 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => rfl
    | cons b ys => simp [pairs] at *; omega

theorem pairs_bound (a : Nat) (xs : List Nat) :
    (pairs (a::xs)).sum+a<=2*(a::xs).sum := by
  induction xs generalizing a with
  | nil => simp [pairs]; omega
  | cons b xs ih =>
    have h := ih b
    simp only [pairs, List.sum_cons] at *
    omega

theorem pairs_mass (xs : List Nat) : (pairs xs).sum<=2*xs.sum := by
  cases xs with
  | nil => simp [pairs]
  | cons a xs => have h := pairs_bound a xs; omega

-- Count the excess cost of missing the low threshold and the high threshold.
def countLE (u : Nat) (xs : List Nat) : Nat := xs.countP (fun p => p<=u)
def countLT (u : Nat) (xs : List Nat) : Nat := xs.countP (fun p => p<u)
def countGT (u : Nat) (xs : List Nat) : Nat := xs.countP (fun p => u<p)

theorem low_deficit (u : Nat) (xs : List Nat) :
    (u+1)*xs.length<=xs.sum+(u+1)*countLE u xs := by
  induction xs with
  | nil => simp [countLE]
  | cons a xs ih =>
    simp only [countLE, List.countP_cons, List.length_cons, List.sum_cons,
      Nat.mul_add, Nat.mul_one] at *
    by_cases h : a<=u
    · simp [h]; omega
    · simp [h]; omega

theorem high_deficit (u : Nat) (xs : List Nat) :
    u*xs.length+countGT u xs<=xs.sum+u*countLT u xs := by
  induction xs with
  | nil => simp [countLT,countGT]
  | cons a xs ih =>
    simp only [countLT,countGT,List.countP_cons,List.length_cons,List.sum_cons,
      Nat.mul_add,Nat.mul_one] at *
    by_cases h : a<u
    · have hh : ¬u<a := by omega
      simp [h,hh]; omega
    · by_cases hh : u<a
      · simp [h,hh]; omega
      · simp [h,hh]; omega

-- At most two consecutive-pair windows can be spoiled by one bad pair.
def adjGood (u : Nat) : List Nat -> Nat
  | [] => 0
  | [_] => 0
  | a::b::xs => (if a<=u ∧ b<=u then 1 else 0)+adjGood u (b::xs)

theorem adjacent_strong (u a : Nat) (xs : List Nat) :
    (a::xs).length+(if u<a then 1 else 0)<=adjGood u (a::xs)+2*countGT u (a::xs)+1 := by
  induction xs generalizing a with
  | nil => by_cases ha : u<a <;> simp [adjGood,countGT,ha] <;> omega
  | cons b xs ih =>
    have h := ih b
    by_cases ha : u<a <;> by_cases hb : u<b <;>
      simp [adjGood,countGT,ha,hb,show a<=u ↔ ¬ u<a by omega,
        show b<=u ↔ ¬ u<b by omega] at h ⊢ <;> omega

theorem adjacent_good (u : Nat) (xs : List Nat) :
    xs.length <= adjGood u xs+2*countGT u xs+1 := by
  cases xs with
  | nil => simp [adjGood,countGT]
  | cons a xs => have h := adjacent_strong u a xs; omega

-- Hall obstruction of sorted candidate costs, assuming m>=T.
theorem sum_lower (xs : List Nat) (a : Nat) (h : ∀ x ∈ xs, a<=x) :
    a*xs.length<=xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp [Nat.mul_succ]; omega

theorem sorted_failure (xs : List Nat) (b T i : Nat)
    (hs : xs.Pairwise (· <= ·)) (hm : T<=xs.length) (_ht : T<=b)
    (hi : i<T) (hf : b-T+i<xs[i]'(by omega)) :
    (xs.length-i)*(b-T+i+1)<=xs.sum := by
  have hlo : ∀ x ∈ xs.drop i, b-T+i+1<=x := by
    intro x hx
    obtain ⟨j,hj,he⟩ := List.getElem_of_mem hx
    have hj' : i+j<xs.length := by rw [List.length_drop] at hj; omega
    rw [List.getElem_drop] at he
    subst x
    by_cases h : j=0
    · subst j; simp only [Nat.add_zero]; omega
    · have hh := List.pairwise_iff_getElem.mp hs i (i+j) (by omega) hj' (by omega)
      omega
  have h := sum_lower (xs.drop i) (b-T+i+1) hlo
  have hadd := List.sum_append (l₁:=xs.take i) (l₂:=xs.drop i)
  rw [List.take_append_drop] at hadd
  rw [List.length_drop, Nat.mul_comm] at h
  omega

-- All algebra below is exact, with signed integers to avoid truncated subtraction.
theorem hall_left (m b t j : Int) (hm : m<=b) (hj : 1<=j) (hjt : j<=t) :
    (m-t+1)*b <= (m-t+j)*(b-j+1) := by
  have h : 0<=(j-1)*(b-m+t-j) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem hall_right (m b t j : Int) (hm : b<=m) (hj : 1<=j) (hjt : j<=t) :
    m*(b-t+1) <= (m-t+j)*(b-j+1) := by
  have h : 0<=(t-j)*(m-b+j-1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- A sorted phase either admits its t cheapest centers or pays a Hall deficit.
theorem phase_or_mass (xs : List Nat) (b t : Nat)
    (hs : xs.Pairwise (· <= ·)) (hm : t<=xs.length) (ht : t<=b) :
    (∀ i, i<t -> xs[i]!<=b-t+i) ∨
    (if xs.length<=b then (xs.length-t+1)*b else xs.length*(b-t+1))<=xs.sum := by
  by_cases h : ∀ i, i<t -> xs[i]!<=b-t+i
  · exact Or.inl h
  · right
    obtain ⟨i,hi0⟩ := Classical.not_forall.mp h
    obtain ⟨hi,hbad0⟩ := Classical.not_imp.mp hi0
    have hidx : i<xs.length := by omega
    rw [getElem!_pos xs i hidx] at hbad0
    have hbad := Nat.lt_of_not_ge hbad0
    have hb := sorted_failure xs b t i hs hm ht hi hbad
    have hmi : i<=xs.length := by omega
    have hti : i<=t := by omega
    have hb' : (↑(xs.length-i):Int)*(↑(b-t+i+1):Int) <= ↑xs.sum := by
      simpa using (Int.ofNat_le.mpr hb)
    simp only [Int.natCast_add, Int.ofNat_sub hmi, Int.ofNat_sub ht] at hb'
    have hb'' : ((xs.length:Int)-i)*((b:Int)-t+i+1)<=↑xs.sum := by
      simpa [Int.natCast_sub ht] using hb'
    split
    · rename_i hle
      have hh := hall_left (xs.length : Int) b t (t-i : Nat) (by omega) (by omega) (by omega)
      rw [Int.ofNat_sub hti] at hh
      have he : ((xs.length:Int)-t+1)*b<=↑xs.sum := by grind
      have he' : (↑((xs.length-t+1)*b):Int)<=↑xs.sum := by
        simpa [Int.ofNat_sub hm] using he
      exact Int.ofNat_le.mp he'
    · rename_i hle
      have hh := hall_right (xs.length : Int) b t (t-i : Nat) (by omega) (by omega) (by omega)
      rw [Int.ofNat_sub hti] at hh
      have he : (xs.length:Int)*((b:Int)-t+1)<=↑xs.sum := by grind
      have he' : (↑(xs.length*(b-t+1)):Int)<=↑xs.sum := by
        simpa [Int.ofNat_sub ht] using he
      exact Int.ofNat_le.mp he'

-- L>=2(c+2)^2 implies all the weaker inequalities used below.
theorem scale (L c : Int) (hc : 1<=c) (hL : 2*(c+2)*(c+2)<=L) :
    c*c+1<=L ∧ 4*c+4<=L ∧ 2*c+4<=L ∧ c*c+(c+2)*(c+2)<=L := by
  have h1 : 0<=c*c := Int.mul_nonneg (by omega) (by omega)
  grind

theorem order_limit (L c x E : Int) (hc : 1<=c) (hL : 2*(c+2)*(c+2)<=L)
    (hE : 0<=E) (hMass : L*(4*L+2*c+x-1)+E<=(2*L+c)*(2*L+c)-1) : x<=2*c+1 := by
  obtain ⟨h1,_,_,_⟩ := scale L c hc hL
  by_cases hn : x<=2*c+1
  · exact hn
  · have hh : 0<=L*(x-2*c-2) := Int.mul_nonneg (by omega) (by omega)
    grind

theorem even_pack (L c q u E : Int) (hc : 1<=c) (hL : 2*(c+2)*(c+2)<=L)
    (hq : 1<=q) (hu : 0<=u) (hcu : c=q+u)
    (hE : E<=L*(2*u+1)+c*c-1)
    (hFail : (u+1)*(4*L+2*u+1)<=2*E) : False := by
  obtain ⟨h1,_,_,_⟩ := scale L c hc hL
  have hp : 0<=(u+1)*(2*u+1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem odd_bad_bound (L c q u E h : Int) (hc : 1<=c)
    (hq : 1<=q) (hu : 0<=u) (hcu : c=q+u)
    (hE : E<=2*L*u+c*c-1) (hFail : u*(4*L+2*u-2)+h<=2*E) : h<=2*c*c := by
  have hp : 0<=u*(2*u-2) := by
    by_cases hz : u=0
    · simp [hz]
    · exact Int.mul_nonneg hu (by omega)
  grind

theorem odd_quint_count (L c q u h : Int) (hc : 1<=c) (hL : 2*(c+2)*(c+2)<=L)
    (hq : 1<=q) (hu : 0<=u) (hcu : c=q+u) (hh : h<=2*c*c) :
    5*q<=4*L+2*c+2*q-3-2*h := by
  obtain ⟨h1,_,_,h2⟩ := scale L c hc hL
  have hp : 0<=c*c := Int.mul_nonneg (by omega) (by omega)
  grind

-- Arithmetic after the four/five-vertex blocks are removed. m is their count,
-- s is the residual deficit from order 2B', a=ceil((u-s)/2), and e is parity.
theorem residual_count (L c m u s a e N : Int)
    (hc : 1<=c) (hL : 2*(c+2)*(c+2)<=L)
    (hm : 0<=m) (hu : 0<=u) (hcu : c=m+u)
    (hs : 0<=s ∧ s<=1) (ha : 0<=a) (he : 0<=e ∧ e<=1)
    (hpar : 2*a=u-s+e)
    (hN : 4*L+2*u-s-2*m-2+e<=N) :
    3*(L+a)<=N ∧ L-2*c-1<=N-3*(L+a)+3 := by
  obtain ⟨_,_,h1,_⟩ := scale L c hc hL
  have ha' : 3*a<=2*u+1 := by omega
  omega

theorem residual_hall_A (L c m u s a e N E : Int)
    (hc : 1<=c) (hL : 2*(c+2)*(c+2)<=L)
    (hm : 0<=m) (hu : 0<=u) (hcu : c=m+u)
    (hs : 0<=s ∧ s<=1) (ha : 0<=a) (he : 0<=e ∧ e<=1)
    (hpar : 2*a=u-s+e)
    (hN : 4*L+2*u-s-2*m-2+e<=N)
    (hE : E<=L*(2*u+1+s)+c*c-1) :
    E<(L+u)*(N-3*(L+a)+3) := by
  obtain ⟨h1,h2,_,_⟩ := scale L c hc hL
  obtain ⟨_,hN'⟩ := residual_count L c m u s a e N hc hL hm hu hcu hs ha he hpar hN
  have hpos : 0<=L-2*c-1 := by omega
  have h0 := Int.mul_nonneg hu hpos
  have h1' := Int.mul_nonneg (by omega : 0<=L+u) (by omega : 0<=(N-3*(L+a)+3)-(L-2*c-1))
  have h2' := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=L-4*c-4)
  have h3' := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=2*c+2-(2*u+1+s))
  grind

theorem residual_hall_C (L c m u s a e N E : Int)
    (hc : 1<=c) (hL : 2*(c+2)*(c+2)<=L)
    (hm : 0<=m) (hu : 0<=u) (hcu : c=m+u)
    (hs : 0<=s ∧ s<=1) (ha : 0<=a) (he : 0<=e ∧ e<=1)
    (hpar : 2*a=u-s+e)
    (hN : 4*L+2*u-s-2*m-2+e<=N)
    (hE : E<=L*(2*u+1+s)+c*c-1) :
    E<(u-a+1)*N := by
  obtain ⟨_,_,_,hscale⟩ := scale L c hc hL
  let p := u-a+1
  have hp : 1<=p := by dsimp [p]; omega
  have hp2 : 2*p<=u+3 := by dsimp [p]; omega
  have hp4 : 2*u+2*s+2<=4*p := by dsimp [p]; omega
  have hN' : 4*L-2*m-3<=N := by omega
  have hmul := Int.mul_nonneg (by omega : 0<=p) (by omega : 0<=N-(4*L-2*m-3))
  have hmul2 := Int.mul_nonneg (by omega : 0<=L) (by omega : 0<=4*p-(2*u+2*s+2))
  have hmul3 := Int.mul_nonneg (by omega : 0<=p) (by omega : 0<=2*(m+2)-(2*m+3))
  have hmul4 := Int.mul_nonneg (by omega : 0<=m+2) (by omega : 0<=u+3-2*p)
  have hsquare : 0<=((u+3)-(m+2))*((u+3)-(m+2)) := by
    simpa [Int.pow_succ,Int.pow_zero] using Int.sq_nonneg ((u+3)-(m+2))
  have hsum : 0<= (2*(c+2)-(u+m+5))*(2*(c+2)+(u+m+5)) :=
    Int.mul_nonneg (by omega) (by omega)
  have hAM : 4*(u+3)*(m+2)<=(u+m+5)*(u+m+5) := by grind
  have hsq : (u+m+5)*(u+m+5)<=4*(c+2)*(c+2) := by grind
  have hprod : (u+3)*(m+2)<=(c+2)*(c+2) := by grind
  have hpProd : p*(2*m+3)<=(c+2)*(c+2) := by
    have h1 := Int.mul_le_mul_of_nonneg_right hp2 (by omega : 0<=m+2)
    have h2 := Int.mul_le_mul_of_nonneg_left (show 2*m+3<=2*(m+2) by omega) (by omega : 0<=p)
    dsimp [p] at *
    grind
  have hNprod : p*N>=4*L*p-p*(2*m+3) := by
    dsimp [p] at *
    grind
  have hLprod : 4*L*p>=L*(2*u+2*s+2) := by
    dsimp [p] at *
    grind
  have hspos := Int.mul_nonneg (by omega : 0<=L) hs.1
  change E<p*N
  dsimp [p] at *
  grind

-- Lift the numerical matching criterion to actual distinct candidate labels.
theorem labelled_phase (xs : List (Nat × Nat)) (b t : Nat)
    (hm : t<=xs.length) (ht : t<=b) (hn : (xs.map Prod.snd).Nodup) :
    (∃ ys : List (Nat × Nat), ys.length=t ∧ (ys.map Prod.snd).Nodup ∧
      (∀ y ∈ ys, y∈xs) ∧ (∀ i, i<t -> (ys[i]!).1<=b-t+i)) ∨
    (if xs.length<=b then (xs.length-t+1)*b else xs.length*(b-t+1))<=(xs.map Prod.fst).sum := by
  let le : Nat × Nat -> Nat × Nat -> Bool := fun x y => decide (x.1<=y.1)
  let zs := xs.mergeSort le
  have hp : zs.Perm xs := List.mergeSort_perm xs le
  have hlen : zs.length=xs.length := hp.length_eq
  have hs : zs.Pairwise (fun x y => x.1<=y.1) := by
    have hh := List.pairwise_mergeSort (le:=le) (by intro x y z h1 h2; simp [le] at *; omega)
      (by intro x y; simp [le]; omega) xs
    simpa [zs,le] using hh
  have hf : (zs.map Prod.fst).Pairwise (· <= ·) := List.pairwise_map.mpr hs
  have ht' : t<=(zs.map Prod.fst).length := by simpa [hlen] using hm
  rcases phase_or_mass (zs.map Prod.fst) b t hf ht' ht with h | h
  · left
    let ys := zs.take t
    have hy : ys.length=t := by simp [ys,List.length_take,hlen,Nat.min_eq_left hm]
    have hnd : (zs.map Prod.snd).Nodup := (hp.map Prod.snd).nodup_iff.mpr hn
    refine ⟨ys,hy,List.Nodup.sublist ((List.take_sublist t zs).map Prod.snd) hnd,?_,?_⟩
    · intro y hy'; exact hp.mem_iff.mp (List.mem_of_mem_take hy')
    · intro i hi
      have hz : i<zs.length := by omega
      have hmap : i<(zs.map Prod.fst).length := by simp; omega
      have hys : i<ys.length := by omega
      have hfit := h i hi
      rw [getElem!_pos (zs.map Prod.fst) i hmap,List.getElem_map] at hfit
      rw [getElem!_pos ys i hys]
      simpa [ys,List.getElem_take] using hfit
  · right
    have hsum := (hp.map Prod.fst).sum_nat
    simpa [hlen,hsum] using h

-- Balanced three-phase aggregation, including a phase exactly at b.
theorem aggregate (m0 m1 m2 b t E0 E1 E2 : Int)
    (hbal : m2<=m1 ∧ m1<=m0 ∧ m0<=m2+1)
    (h0 : (if m0<=b then (m0-t+1)*b else m0*(b-t+1))<=E0)
    (h1 : (if m1<=b then (m1-t+1)*b else m1*(b-t+1))<=E1)
    (h2 : (if m2<=b then (m2-t+1)*b else m2*(b-t+1))<=E2) :
    (m0+m1+m2-3*t+3)*b<=E0+E1+E2 ∨
    (m0+m1+m2)*(b-t+1)<=E0+E1+E2 := by
  by_cases hh : m0<=b
  · left
    have h1' : m1<=b := by omega
    have h2' : m2<=b := by omega
    simp [hh,h1',h2'] at h0 h1 h2
    grind
  · right
    have hm : b<=m2 := by omega
    have h00 : m0*(b-t+1)<=E0 := by simpa [hh] using h0
    have h11 : m1*(b-t+1)<=E1 := by
      by_cases h : m1<=b
      · have he : m1=b := by omega
        simp [he] at h1
        rw [he]; grind
      · simpa [h] using h1
    have h22 : m2*(b-t+1)<=E2 := by
      by_cases h : m2<=b
      · have he : m2=b := by omega
        simp [he] at h2
        rw [he]; grind
      · simpa [h] using h2
    grind

-- Medium-window terminal arithmetic. Unlike ordinary mass, the final
-- vertex is not charged, so the contradiction target is exactly B^2.
theorem medium_terminal_A (L b t e : Int)
    (hL : 0<=L) (hb : L<=b ∧ b<=2*L) (ht : 1<=t)
    (he : e=0 ∨ e=1) (ht2 : e=1 -> 2<=t) :
    (L+b)*(L+b)<=L*(L+b+2*t-e-1)+b*(L+b-t+1) := by
  rcases he with rfl | rfl
  · have h := Int.mul_nonneg (by omega : 0<=2*L-b) (by omega : 0<=t)
    grind
  · have h := Int.mul_nonneg (by omega : 0<=2*L-b) (by omega : 0<=t-2)
    grind

theorem medium_terminal_C (L b t e : Int)
    (hL : 0<=L) (ht : 1<=t) (he : e=0 ∨ e=1)
    (hsize : 2*t<=L+b+2) :
    (L+b)*(L+b)<=L*(L+b+2*t-e-1)+(b-t+1)*(L+b+2*t-2) := by
  have h := Int.mul_nonneg (by omega : 0<=L+b-2*t+2) (by omega : 0<=t-1)
  rcases he with rfl | rfl <;> grind

#print axioms ordered_gap
#print axioms pack
#print axioms quad
#print axioms quint
#print axioms pairs_mass
#print axioms adjacent_good
#print axioms low_deficit
#print axioms high_deficit
#print axioms phase_or_mass
#print axioms order_limit
#print axioms even_pack
#print axioms odd_bad_bound
#print axioms odd_quint_count
#print axioms residual_count
#print axioms residual_hall_A
#print axioms residual_hall_C
#print axioms labelled_phase
#print axioms aggregate
#print axioms medium_terminal_A
#print axioms medium_terminal_C

end NearHalfTerminalAgent46
