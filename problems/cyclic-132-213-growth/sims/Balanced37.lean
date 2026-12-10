import Std

namespace Balanced37

/-- Zero-based one-line reverse-layered permutation of a composition.
    Zero-length blocks are allowed as inert blocks, to avoid a separate omission case. -/
def rp : List Nat → Nat → Nat
  | [], i => i
  | a :: p, i => if i < a then p.sum + i else rp p (i-a)

theorem rp_bound (p : List Nat) (i : Nat) (hi : i < p.sum) : rp p i < p.sum := by
  induction p generalizing i with
  | nil => simp at hi
  | cons a p ih =>
    simp only [rp, List.sum_cons] at hi ⊢
    split
    · omega
    · have h : i-a < p.sum := by omega
      have := ih (i-a) h
      omega

theorem rp_surj (p : List Nat) (j : Nat) (hj : j < p.sum) :
    ∃ i, i < p.sum ∧ rp p i = j := by
  induction p generalizing j with
  | nil => simp at hj
  | cons a p ih =>
    simp only [List.sum_cons] at hj ⊢
    by_cases h : j < p.sum
    · obtain ⟨i, hi, he⟩ := ih j h
      refine ⟨a+i, by omega, ?_⟩
      simp only [rp]
      have hn : ¬ a+i < a := by omega
      simp [hn, he]
    · refine ⟨j-p.sum, by omega, ?_⟩
      have hh : j-p.sum < a := by omega
      simp only [rp, ite_eq_left hh]
      omega

theorem rp_inj (p : List Nat) (i j : Nat) (hi : i < p.sum) (hj : j < p.sum)
    (h : rp p i = rp p j) : i = j := by
  induction p generalizing i j with
  | nil => simp at hi
  | cons a p ih =>
    simp only [List.sum_cons] at hi hj
    simp only [rp] at h
    by_cases ha : i < a <;> by_cases hb : j < a
    · simp [ha,hb] at h; omega
    · simp [ha,hb] at h
      have := rp_bound p (j-a) (by omega)
      omega
    · simp [ha,hb] at h
      have := rp_bound p (i-a) (by omega)
      omega
    · simp [ha,hb] at h
      have := ih (i-a) (j-a) (by omega) (by omega) h
      omega

/-- Concatenation formula for the literal permutation. -/
theorem rp_append (p q : List Nat) (i : Nat) :
    rp (p ++ q) i = if i < p.sum then q.sum + rp p i else rp q (i-p.sum) := by
  induction p generalizing i with
  | nil => simp
  | cons a p ih =>
    simp only [List.cons_append, List.sum_cons, rp, List.sum_append]
    by_cases h : i < a
    · have h' : i < a+p.sum := by omega
      simp [h,h']; omega
    · simp only [ite_eq_right h]
      rw [ih]
      by_cases h' : i < a+p.sum
      · have h'' : i-a < p.sum := by omega
        simp [h',h'']
      · have h'' : ¬ i-a < p.sum := by omega
        simp only [ite_eq_right h',ite_eq_right h'']
        congr 1 <;> omega

/-- Formula for all three regions of a composition P,a,Q. -/
theorem rp_middle (p q : List Nat) (a i : Nat) :
    rp (p ++ [a] ++ q) i =
      if i < p.sum then q.sum+a+rp p i
      else if i < p.sum+a then q.sum+(i-p.sum)
      else rp q (i-(p.sum+a)) := by
  rw [List.append_assoc, rp_append]
  simp only [List.singleton_append, List.sum_cons, rp]
  by_cases h : i < p.sum
  · simp [h]; omega
  · simp only [ite_eq_right h]
    by_cases h' : i < p.sum+a
    · have hh : i-p.sum < a := by omega
      simp [h',hh]
    · have hh : ¬ i-p.sum < a := by omega
      simp only [ite_eq_right hh,ite_eq_right h']
      congr 1 <;> omega

/-- Directed reachability. A permutation is one cycle iff all its vertices are reachable
    from all others. -/
inductive Reach (f : Nat → Nat) : Nat → Nat → Prop where
  | refl (x : Nat) : Reach f x x
  | next {x y : Nat} : Reach f x y → Reach f x (f y)

theorem reach_trans {f : Nat → Nat} {x y z : Nat} (h : Reach f x y) (k : Reach f y z) :
    Reach f x z := by
  induction k with
  | refl => exact h
  | next _ ih => exact Reach.next ih

def oneCycle (f : Nat → Nat) (n : Nat) : Prop :=
    ∀ x < n, ∀ y < n, Reach f x y

def cyclic (p : List Nat) : Prop := oneCycle (rp p) p.sum

def deleted (s d x : Nat) : Prop := s ≤ x ∧ x < s+d
instance (s d x : Nat) : Decidable (deleted s d x) := inferInstanceAs (Decidable (_ ∧ _))
def emb (s d i : Nat) : Nat := if i < s then i else i+d

def col (s d x : Nat) : Nat := if x < s then x else x-d

theorem emb_bound {s d n i : Nat} (hs : s+d ≤ n) (hi : i < n-d) : emb s d i < n := by
  unfold emb; split <;> omega

theorem emb_not_deleted (s d i : Nat) : ¬ deleted s d (emb s d i) := by
  unfold emb deleted; split <;> omega

theorem col_emb (s d i : Nat) : col s d (emb s d i) = i := by
  unfold emb col; by_cases h : i<s
  · simp [h]
  · simp only [ite_eq_right h]
    have hn : ¬ i+d<s := by omega
    simp [hn]

theorem emb_col {s d x : Nat} (h : ¬ deleted s d x) : emb s d (col s d x) = x := by
  unfold deleted at h; unfold emb col
  by_cases hx : x<s
  · simp [hx]
  · have hh : ¬ x-d<s := by omega
    simp [hx,hh]; omega

theorem col_bound {s d n x : Nat} (hs : s+d ≤ n) (hx : x<n)
    (h : ¬ deleted s d x) : col s d x < n-d := by
  unfold col deleted at *; split <;> omega

def jump (f : Nat → Nat) (s d x : Nat) : Nat :=
  if deleted s d (f x) then f (f x) else f x

/-- Exact arithmetic verification of the central surgery on the actual one-line
    permutation, not only on a surrogate state graph. -/
theorem central_jump (p q : List Nat) (a : Nat)
    (h : p.sum < q.sum) (ha : q.sum-p.sum ≤ a)
    (i : Nat) (hi : i < p.sum + (a-(q.sum-p.sum)) + q.sum) :
    let d := q.sum-p.sum
    let s := p.sum+a-d
    jump (rp (p ++ [a] ++ q)) s d (emb s d i) =
      emb s d (rp (p ++ [a-d] ++ q) i) := by
  dsimp only
  let d := q.sum-p.sum
  let s := p.sum+a-d
  change jump (rp (p ++ [a] ++ q)) s d (emb s d i) =
    emb s d (rp (p ++ [a-d] ++ q) i)
  have hd : d+ p.sum = q.sum := by dsimp [d]; omega
  have hs : s = p.sum+(a-d) := by dsimp [s]; omega
  have hsd : s+d=p.sum+a := by dsimp [s]; omega
  have hdpos : 0<d := by dsimp [d]; omega
  have ha' : d≤a := ha
  have hsr : q.sum≤p.sum+a := by omega
  have hdq : q.sum+a≥s+d := by omega
  have midStep : ∀ j, deleted s d j → rp (p ++ [a] ++ q) j = j+d := by
    intro j hj
    unfold deleted at hj
    rw [rp_middle]
    have h1 : ¬ j<p.sum := by omega
    have h2 : j<p.sum+a := by omega
    simp [h1,h2]; omega
  unfold jump
  by_cases hleft : i<p.sum
  · have hib : i<s := by omega
    simp only [emb, ite_eq_left hib]
    rw [rp_middle p q a i, rp_middle p q (a-d) i]
    simp only [ite_eq_left hleft]
    have hnew : ¬ q.sum+(a-d)+rp p i<s := by omega
    have hdel : ¬ deleted s d (q.sum+a+rp p i) := by unfold deleted; omega
    simp [hnew,hdel]
    omega
  · by_cases hmid : i<s
    · have hmid' : i<p.sum+a := by omega
      have hmid'' : i<p.sum+(a-d) := by omega
      simp only [emb, ite_eq_left hmid]
      rw [rp_middle p q a i, rp_middle p q (a-d) i]
      simp only [ite_eq_right hleft, ite_eq_left hmid', ite_eq_left hmid'']
      let j := q.sum+(i-p.sum)
      change (if deleted s d j then rp (p ++ [a] ++ q) j else j) = (if j<s then j else j+d)
      have hj : j<s+d := by dsimp [j]; omega
      by_cases hjs : j<s
      · have hn : ¬ deleted s d j := by unfold deleted; omega
        simp [hjs,hn]
      · have hy : deleted s d j := by unfold deleted; omega
        simp only [ite_eq_left hy,ite_eq_right hjs]
        exact midStep j hy
    · simp only [emb,ite_eq_right hmid]
      rw [rp_middle p q a (i+d), rp_middle p q (a-d) i]
      have h1 : ¬ i+d<p.sum := by omega
      have h2 : ¬ i+d<p.sum+a := by omega
      have h3 : ¬ i<p.sum+(a-d) := by omega
      simp only [ite_eq_right h1, ite_eq_right h2,ite_eq_right hleft,ite_eq_right h3]
      have hei : i+d-(p.sum+a) = i-(p.sum+(a-d)) := by omega
      rw [hei]
      let j := rp q (i-(p.sum+(a-d)))
      change (if deleted s d j then rp (p ++ [a] ++ q) j else j) = (if j<s then j else j+d)
      have hj : j<q.sum := by
        dsimp [j]
        apply rp_bound
        omega
      have hj' : j<s+d := by omega
      by_cases hjs : j<s
      · have hn : ¬ deleted s d j := by unfold deleted; omega
        simp [hjs,hn]
      · have hy : deleted s d j := by unfold deleted; omega
        simp only [ite_eq_left hy,ite_eq_right hjs]
        exact midStep j hy


theorem reach_bound {f : Nat → Nat} {n x y : Nat}
    (hf : ∀ i<n, f i<n) (hx : x<n) (h : Reach f x y) : y<n := by
  induction h with
  | refl => exact hx
  | next _ ih => exact hf _ ih

def project (f : Nat → Nat) (s d x : Nat) : Nat :=
  if deleted s d x then col s d (f x) else col s d x

/-- The deletion interval has no internal directed edge. Each old edge
    projects to zero or one edges of the spliced graph. -/
theorem project_step {f g : Nat → Nat} {s d n : Nat}
    (hs : s+d≤n) (_hf : ∀ i<n, f i<n)
    (hd : ∀ i, deleted s d i → ¬ deleted s d (f i))
    (hj : ∀ i<n-d, jump f s d (emb s d i) = emb s d (g i))
    {x : Nat} (hx : x<n) : Reach g (project f s d x) (project f s d (f x)) := by
  by_cases h : deleted s d x
  · simp [project,h,hd x h]
    exact Reach.refl _
  · have hi : col s d x<n-d := col_bound hs hx h
    have he := hj (col s d x) hi
    rw [emb_col h] at he
    have hc := congrArg (col s d) he
    rw [col_emb] at hc
    have hp : project f s d (f x) = col s d (jump f s d x) := by
      unfold project jump
      by_cases hfx : deleted s d (f x) <;> simp [hfx]
    rw [hp,hc]
    simp only [project, ite_eq_right h]
    exact Reach.next (Reach.refl _)

theorem project_path {f g : Nat → Nat} {s d n : Nat}
    (hs : s+d≤n) (hf : ∀ i<n, f i<n)
    (hd : ∀ i, deleted s d i → ¬ deleted s d (f i))
    (hj : ∀ i<n-d, jump f s d (emb s d i) = emb s d (g i))
    {x y : Nat} (hx : x<n) (h : Reach f x y) :
    Reach g (project f s d x) (project f s d y) := by
  induction h with
  | refl => exact Reach.refl _
  | @next y h ih =>
    exact reach_trans ih (project_step hs hf hd hj (reach_bound hf hx h))

theorem reach_jump (f : Nat → Nat) (s d x : Nat) : Reach f x (jump f s d x) := by
  unfold jump
  split
  · exact Reach.next (Reach.next (Reach.refl _))
  · exact Reach.next (Reach.refl _)

theorem lift_path {f g : Nat → Nat} {s d n : Nat}
    (hg : ∀ i<n-d, g i<n-d)
    (hj : ∀ i<n-d, jump f s d (emb s d i) = emb s d (g i))
    {x y : Nat} (hx : x<n-d) (h : Reach g x y) :
    Reach f (emb s d x) (emb s d y) := by
  induction h with
  | refl => exact Reach.refl _
  | @next y h ih =>
    have he := reach_jump f s d (emb s d y)
    rw [hj y (reach_bound hg hx h)] at he
    exact reach_trans ih he

/-- Splicing a deleted interval with no internal edge preserves one-cycle
    status for finite permutations.  This theorem uses actual reachability,
    not a numerical surrogate. -/
theorem splice_cycle_iff (f g : Nat → Nat) (s d n : Nat)
    (hs : s+d≤n) (hf : ∀ i<n, f i<n)
    (hfs : ∀ j<n, ∃ i, i<n ∧ f i=j)
    (hg : ∀ i<n-d, g i<n-d)
    (hd : ∀ i, deleted s d i → ¬ deleted s d (f i))
    (hj : ∀ i<n-d, jump f s d (emb s d i) = emb s d (g i)) :
    oneCycle f n ↔ oneCycle g (n-d) := by
  constructor
  · intro hc x hx y hy
    have hr := hc (emb s d x) (emb_bound hs hx) (emb s d y) (emb_bound hs hy)
    have hp := project_path hs hf hd hj (emb_bound hs hx) hr
    simpa [project,emb_not_deleted,col_emb] using hp
  · intro hc x hx y hy
    have hstart : ∃ u, u<n ∧ ¬deleted s d u ∧ Reach f x u := by
      by_cases h : deleted s d x
      · exact ⟨f x, hf x hx, hd x h, Reach.next (Reach.refl _)⟩
      · exact ⟨x,hx,h,Reach.refl _⟩
    have hend : ∃ v, v<n ∧ ¬deleted s d v ∧ Reach f v y := by
      by_cases h : deleted s d y
      · obtain ⟨v,hv,he⟩ := hfs y hy
        have hvd : ¬deleted s d v := by
          intro hvd
          have hh := hd v hvd
          rw [he] at hh
          exact hh h
        refine ⟨v,hv,hvd,?_⟩
        rw [← he]
        exact Reach.next (Reach.refl _)
      · exact ⟨y,hy,h,Reach.refl _⟩
    obtain ⟨u,hu,hud,hrx⟩ := hstart
    obtain ⟨v,hv,hvd,hry⟩ := hend
    have hui := col_bound hs hu hud
    have hvi := col_bound hs hv hvd
    have hl := lift_path hg hj hui (hc _ hui _ hvi)
    rw [emb_col hud,emb_col hvd] at hl
    exact reach_trans hrx (reach_trans hl hry)

/-- Right-heavy central nose retraction on the literal reverse-layered
    permutation preserves being one cycle. -/
theorem central_subtract (p q : List Nat) (a : Nat)
    (h : p.sum<q.sum) (ha : q.sum-p.sum≤a) :
    cyclic (p ++ [a] ++ q) ↔ cyclic (p ++ [a-(q.sum-p.sum)] ++ q) := by
  let d := q.sum-p.sum
  let s := p.sum+a-d
  let n := p.sum+a+q.sum
  have hd : p.sum+d=q.sum := by dsimp [d]; omega
  have hp : 0<d := by dsimp [d]; omega
  have hs : s+d≤n := by dsimp [s,n]; omega
  have hsum : (p++[a]++q).sum=n := by simp [n]; omega
  have hsum' : (p++[a-d]++q).sum=n-d := by simp [n]; omega
  unfold cyclic
  rw [hsum,hsum']
  apply splice_cycle_iff _ _ s d n hs
  · intro i hi
    rw [← hsum]
    apply rp_bound
    rwa [hsum]
  · intro i hi
    have hi' : i<(p++[a]++q).sum := by rwa [hsum]
    rw [← hsum]
    exact rp_surj (p++[a]++q) i hi'
  · intro i hi
    change rp (p++[a-d]++q) i < n-d
    rw [← hsum']
    apply rp_bound
    rwa [hsum']
  · intro i hi
    have hi' : s≤i ∧ i<s+d := hi
    have h1 : ¬ i<p.sum := by dsimp [s] at hi'; omega
    have h2 : i<p.sum+a := by dsimp [s] at hi'; omega
    rw [rp_middle]
    simp only [ite_eq_right h1, ite_eq_left h2]
    unfold deleted
    omega
  · intro i hi
    apply central_jump p q a h ha i
    dsimp [n] at hi
    omega

#print axioms rp_bound
#print axioms rp_surj
#print axioms rp_inj
#print axioms rp_middle
#print axioms central_jump
#print axioms splice_cycle_iff
#print axioms central_subtract


theorem rp_reverse_inverse (p : List Nat) (i : Nat) (hi : i<p.sum) :
    rp p.reverse (rp p i)=i := by
  induction p generalizing i with
  | nil => simp at hi
  | cons a p ih =>
    simp only [List.sum_cons] at hi
    rw [List.reverse_cons]
    simp only [rp]
    by_cases h : i<a
    · simp only [ite_eq_left h]
      rw [rp_append, List.sum_reverse]
      have hn : ¬ p.sum+i<p.sum := by omega
      simp only [ite_eq_right hn]
      have hh : p.sum+i-p.sum=i := by omega
      rw [hh]
      simp [rp,h]
    · simp only [ite_eq_right h]
      have hi' : i-a<p.sum := by omega
      have hb := rp_bound p (i-a) hi'
      rw [rp_append,List.sum_reverse,ite_eq_left hb,ih _ hi']
      simp
      omega

theorem inverse_reach {f g : Nat → Nat} {n x y : Nat}
    (hf : ∀ i<n, f i<n) (hinv : ∀ i<n, g (f i)=i)
    (hx : x<n) (h : Reach f x y) : Reach g y x := by
  induction h with
  | refl => exact Reach.refl _
  | @next y h ih =>
    have hb := reach_bound hf hx h
    have hs : Reach g (f y) (g (f y)) := Reach.next (Reach.refl _)
    rw [hinv _ hb] at hs
    exact reach_trans hs ih

theorem cyclic_reverse (p : List Nat) : cyclic p.reverse ↔ cyclic p := by
  have forward : ∀ p : List Nat, cyclic p → cyclic p.reverse := by
    intro q hc
    unfold cyclic oneCycle at *
    intro x hx y hy
    rw [List.sum_reverse] at hx hy
    exact inverse_reach (fun i hi => rp_bound q i hi)
      (fun i hi => rp_reverse_inverse q i hi) hy (hc y hy x hx)
  exact ⟨fun h => by simpa using forward p.reverse h,forward p⟩

theorem rp_zero (p q : List Nat) (i : Nat) : rp (p++[0]++q) i=rp (p++q) i := by
  rw [List.append_assoc,rp_append p ([0]++q) i,rp_append p q i]
  simp [rp]

theorem cyclic_zero (p q : List Nat) : cyclic (p++[0]++q) ↔ cyclic (p++q) := by
  unfold cyclic oneCycle
  have hs : (p++[0]++q).sum=(p++q).sum := by simp
  rw [hs]
  have he : rp (p++[0]++q) = rp (p++q) := funext (rp_zero p q)
  rw [he]

/-- All repeated subtractions give exactly the central remainder. -/
theorem central_mod (p q : List Nat) (a : Nat) (h : p.sum<q.sum) :
    cyclic (p++[a]++q) ↔ cyclic (p++[a%(q.sum-p.sum)]++q) := by
  let d := q.sum-p.sum
  change cyclic (p++[a]++q) ↔ cyclic (p++[a%d]++q)
  have hd : 0<d := by dsimp [d]; omega
  induction a using Nat.strongRecOn with
  | ind a ih =>
    by_cases ha : a<d
    · rw [Nat.mod_eq_of_lt ha]
    · have hda : d≤a := by omega
      have hs := central_subtract p q a h hda
      have hsm : a-d<a := by omega
      rw [Nat.mod_eq_sub_mod hda]
      exact hs.trans (ih (a-d) hsm)

/-- Insertion of a compensating layer of the difference preserves cyclicity. -/
theorem equalize (p q : List Nat) (h : p.sum<q.sum) :
    cyclic (p++[q.sum-p.sum]++q) ↔ cyclic (p++q) := by
  have hs := central_subtract p q (q.sum-p.sum) h (Nat.le_refl _)
  rw [Nat.sub_self] at hs
  exact hs.trans (cyclic_zero p q)

/-- Balancing at the cut before Q after reducing the middle layer modulo the
    difference. The theorem permits a zero remainder, removed by cyclic_zero. -/
theorem central_balance_right (p q : List Nat) (a : Nat) (h : p.sum<q.sum)
    (_ha : q.sum-p.sum<a) :
    let d := q.sum-p.sum
    let r := a%d
    cyclic (p++[a]++q) ↔ cyclic (p++[r,d-r]++q) := by
  dsimp only
  let d := q.sum-p.sum
  let r := a%d
  change cyclic (p++[a]++q) ↔ cyclic (p++[r,d-r]++q)
  have hd : 0<d := by dsimp [d]; omega
  have hr : r<d := Nat.mod_lt a hd
  have hp : (p++[r]).sum<q.sum := by simp; omega
  have he : q.sum-(p++[r]).sum=d-r := by simp; omega
  have hin := equalize (p++[r]) q hp
  rw [he] at hin
  have hassoc : (p++[r])++[d-r]++q = p++[r,d-r]++q := by simp [List.append_assoc]
  rw [hassoc] at hin
  exact (central_mod p q a h).trans hin.symm

/-- The compensating layer creates the exact midpoint cut and strictly reduces size. -/
theorem central_balance_size (p q : List Nat) (a : Nat) (h : p.sum<q.sum)
    (ha : q.sum-p.sum<a) :
    let d := q.sum-p.sum
    let r := a%d
    (p++[r,d-r]).sum=q.sum ∧ (p++[r,d-r]++q).sum=2*q.sum ∧
      2*q.sum<(p++[a]++q).sum ∧ 0<d-r := by
  dsimp only
  let d := q.sum-p.sum
  let r := a%d
  have hd : 0<d := by dsimp [d]; omega
  have hr : r<d := Nat.mod_lt a hd
  change (p++[r,d-r]).sum=q.sum ∧ (p++[r,d-r]++q).sum=2*q.sum ∧
      2*q.sum<(p++[a]++q).sum ∧ 0<d-r
  simp
  omega

#print axioms rp_reverse_inverse
#print axioms cyclic_reverse
#print axioms cyclic_zero
#print axioms central_mod
#print axioms equalize
#print axioms central_balance_right
#print axioms central_balance_size

def positive (p : List Nat) : Prop := ∀ x ∈ p, 0<x

theorem positive_sum_eq_zero (p : List Nat) (hp : positive p) (h : p.sum=0) : p=[] := by
  cases p with
  | nil => rfl
  | cons a p =>
    have ha := hp a (by simp)
    simp at h
    omega

/-- A positive composition has a unique split at any prescribed prefix sum. -/
theorem unique_cut (u v u' v' : List Nat) (hp : positive (u++v))
    (he : u++v=u'++v') (hs : u.sum=u'.sum) : u=u' ∧ v=v' := by
  rcases List.append_eq_append_iff.mp he with ⟨w, hu, hv⟩ | ⟨w,hu,hv⟩
  · have hws : w.sum=0 := by rw [hu,List.sum_append] at hs; omega
    have hwp : positive w := by
      intro x hx
      apply hp
      simp [hv,hx]
    have hw := positive_sum_eq_zero w hwp hws
    simp [hw] at hu hv
    exact ⟨hu.symm,hv⟩
  · have hws : w.sum=0 := by rw [hu,List.sum_append] at hs; omega
    have hwp : positive w := by
      intro x hx
      apply hp
      simp [hu,hx]
    have hw := positive_sum_eq_zero w hwp hws
    simp [hw] at hu hv
    exact ⟨hu,hv.symm⟩

/-- The actual positive-list map, omitting the zero remainder when necessary. -/
def smallerRight (p q : List Nat) (a : Nat) : List Nat :=
  let d := q.sum-p.sum
  let r := a%d
  p ++ (if r=0 then [d] else [r,d-r]) ++ q

theorem smallerRight_cyclic (p q : List Nat) (a : Nat) (h : p.sum<q.sum)
    (ha : q.sum-p.sum<a) :
    cyclic (p++[a]++q) ↔ cyclic (smallerRight p q a) := by
  have hh := central_balance_right p q a h ha
  dsimp only at hh
  unfold smallerRight
  let d := q.sum-p.sum
  let r := a%d
  change cyclic (p++[a]++q) ↔ cyclic (p++(if r=0 then [d] else [r,d-r])++q)
  change cyclic (p++[a]++q) ↔ cyclic (p++[r,d-r]++q) at hh
  by_cases hr : r=0
  · simp only [hr,Nat.sub_zero,ite_true] at hh ⊢
    have he : p++[0,d]++q=p++[0]++(d::q) := by simp [List.append_assoc]
    rw [he] at hh
    simpa only [List.append_assoc,List.singleton_append] using hh.trans (cyclic_zero p (d::q))
  · simpa only [ite_eq_right hr] using hh

/-- A right-oriented inverse is possible exactly when the enlargement meets
    the one-block (zero remainder) or two-block (positive remainder) congruence. -/
theorem inverse_one (p q : List Nat) (d k : Nat) (h : p.sum+d=q.sum)
    (hd : 0<d) (_hk : 0<k) (hm : k%d=0) :
    smallerRight p q (d+k)=p++[d]++q := by
  have he : q.sum-p.sum=d := by omega
  unfold smallerRight
  simp [he,Nat.add_mod_left,hm]

theorem inverse_two (p q : List Nat) (r e k : Nat) (h : p.sum+r+e=q.sum)
    (hr : 0<r) (he : 0<e) (_hk : 0<k) (hm : k%(r+e)=r) :
    smallerRight p q (r+e+k)=p++[r,e]++q := by
  have hd : q.sum-p.sum=r+e := by omega
  have hn : r≠0 := by omega
  unfold smallerRight
  simp [hd,Nat.add_mod_left,hm,hn]

/-- A central layer crosses the halfway point strictly iff it exceeds
    the absolute difference of the two surrounding totals. -/
theorem crossing_iff (l r a : Nat) :
    (2*l<l+a+r ∧ l+a+r<2*(l+a)) ↔ (r-l<a ∧ l-r<a) := by omega

theorem fixed_reach {f : Nat → Nat} {x y : Nat} (h : f x=x) (hr : Reach f x y) : y=x := by
  induction hr with
  | refl => rfl
  | next _ ih => rw [ih,h]

theorem fixed_not_cycle (f : Nat → Nat) (n x : Nat) (hn : 1<n) (hx : x<n)
    (hfix : f x=x) : ¬oneCycle f n := by
  intro hc
  by_cases h : x=0
  · have he := fixed_reach hfix (hc x hx 1 hn)
    omega
  · have he := fixed_reach hfix (hc x hx 0 (by omega))
    omega

/-- The excluded equal-sides case of a central layer really cannot be cyclic. -/
theorem central_equal_not_cyclic (p q : List Nat) (a : Nat)
    (h : p.sum=q.sum) (ha : 0<a) (hn : 1<(p++[a]++q).sum) :
    ¬cyclic (p++[a]++q) := by
  apply fixed_not_cycle (rp (p++[a]++q)) (p++[a]++q).sum p.sum hn
  · simp; omega
  · rw [rp_middle]
    have hh : p.sum<p.sum+a := by omega
    simp only [Nat.lt_irrefl,ite_false,ite_eq_left hh,Nat.sub_self,Nat.add_zero]
    exact h.symm

#print axioms unique_cut
#print axioms smallerRight_cyclic
#print axioms inverse_one
#print axioms inverse_two
#print axioms crossing_iff
#print axioms central_equal_not_cyclic
end Balanced37
