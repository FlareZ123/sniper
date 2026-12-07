import Std

/- A104: arbitrary-copy matching bounds and exact allocation for private-leaf
   complete bipartite graph ideals. No mathlib dependency. The polynomial-ring
   membership bridge and explicit arbitrary-size witness construction are
   analytic in the accompanying manuscript. -/
namespace VMax104

def ends (M : List (Nat × Nat)) : List Nat :=
  M.flatMap (fun e => [e.1,e.2])

def Matching (E : Nat → Nat → Prop) (M : List (Nat × Nat)) : Prop :=
  (ends M).Nodup ∧ ∀ e ∈ M, E e.1 e.2

-- The ambient copy graph is encoded by E; no restriction on its size.
theorem exposed_neighbor_used (E : Nat → Nat → Prop) (M : List (Nat × Nat))
    (p a : Nat) (hm : Matching E M)
    (hmax : ∀ M' : List (Nat × Nat), Matching E M' → M'.length ≤ M.length)
    (hp : p ∉ ends M) (hap : a ≠ p) (he : E a p) :
    a ∈ ends M := by
  by_cases hn : a ∈ ends M
  · exact hn
  exfalso
  have hnew : Matching E ((a,p)::M) := by
    refine ⟨?_, ?_⟩
    · change (a :: p :: ends M).Nodup
      rw [List.nodup_cons, List.nodup_cons]
      exact ⟨by simp [hap,hn], hp, hm.1⟩
    · intro e he'
      rcases List.mem_cons.mp he' with rfl | h
      · exact he
      · exact hm.2 e h
  have hh := hmax ((a,p)::M) hnew
  simp at hh
  omega

def pickIn (A : List Nat) (e : Nat × Nat) : Nat :=
  if e.1 ∈ A then e.1 else e.2

-- An arbitrary independent list of distinct neighbors of an exposed vertex
-- has at most as many vertices as the maximum matching has edges.
theorem exposed_independent_neighbors (E : Nat → Nat → Prop)
    (M : List (Nat × Nat)) (A : List Nat) (p : Nat)
    (hm : Matching E M)
    (hmax : ∀ M' : List (Nat × Nat), Matching E M' → M'.length ≤ M.length)
    (hp : p ∉ ends M) (hpa : p ∉ A) (hnd : A.Nodup)
    (hind : ∀ u v, u ∈ A → v ∈ A → ¬ E u v)
    (hneigh : ∀ a ∈ A, E a p) :
    A.length ≤ M.length := by
  have hsub : A ⊆ M.map (pickIn A) := by
    intro a ha
    have hau : a ∈ ends M :=
      exposed_neighbor_used E M p a hm hmax hp (by
        intro h; exact hpa (h ▸ ha)) (hneigh a ha)
    obtain ⟨e, he, haa⟩ := List.mem_flatMap.mp hau
    refine List.mem_map.mpr ⟨e, he, ?_⟩
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at haa
    rcases haa with h | h
    · simp [pickIn, ← h, ha]
    · have hnot : e.1 ∉ A := by
        intro hfirst
        exact hind e.1 e.2 hfirst (h ▸ ha) (hm.2 e he)
      simp [pickIn, hnot, ← h]
  simpa using hnd.length_le_of_subset hsub

def pickOut (S : List Nat) (e : Nat × Nat) : Nat :=
  if e.1 ∈ S then e.2 else e.1

theorem pickOut_sublist (S : List Nat) (M : List (Nat × Nat)) :
    List.Sublist (M.map (pickOut S)) (ends M) := by
  induction M with
  | nil => exact List.Sublist.slnil
  | cons e M ih =>
    by_cases h : e.1 ∈ S
    · simpa [ends, pickOut, h] using (ih.cons_cons e.2).cons e.1
    · simpa [ends, pickOut, h] using (ih.cons e.2).cons_cons e.1

-- If every matching edge has at least one endpoint outside the required
-- list S, the full vertex list V has |S|+|M| distinct vertices.
theorem independent_required_degree (E : Nat → Nat → Prop)
    (M : List (Nat × Nat)) (S V : List Nat)
    (hm : Matching E M) (hnd : S.Nodup)
    (hsv : S ⊆ V) (hev : ends M ⊆ V)
    (hcross : ∀ e ∈ M, ¬ (e.1 ∈ S ∧ e.2 ∈ S)) :
    S.length + M.length ≤ V.length := by
  let W := M.map (pickOut S)
  have hwsub : List.Sublist W (ends M) := pickOut_sublist S M
  have hwn : W.Nodup := List.Nodup.sublist hwsub hm.1
  have hd : ∀ a ∈ S, ∀ b ∈ W, a ≠ b := by
    intro a ha b hb hab
    obtain ⟨e, he, hbe⟩ := List.mem_map.mp hb
    have hbs : b ∈ S := hab ▸ ha
    by_cases h : e.1 ∈ S
    · have hh : e.2 = b := by simpa [pickOut,h] using hbe
      have h2 : e.2 ∈ S := hh ▸ hbs
      exact hcross e he ⟨h,h2⟩
    · have hh : e.1 = b := by simpa [pickOut,h] using hbe
      have h1 : e.1 ∈ S := hh ▸ hbs
      exact h h1
  have hns : (S ++ W).Nodup := List.nodup_append.mpr ⟨hnd,hwn,hd⟩
  have hsub : S ++ W ⊆ V := by
    intro a ha
    rcases List.mem_append.mp ha with h | h
    · exact hsv h
    · exact hev (hwsub.subset h)
  simpa [W] using hns.length_le_of_subset hsub

-- In the star mixed case, S induces only edges incident to the chosen
-- hub p. If p is exposed, use a maximum matching avoiding that copy.
theorem exposed_hub_degree (E : Nat → Nat → Prop)
    (M : List (Nat × Nat)) (S V : List Nat) (p : Nat)
    (hm : Matching E M) (hnd : S.Nodup)
    (hsv : S ⊆ V) (hev : ends M ⊆ V)
    (hp : p ∉ ends M)
    (hstar : ∀ e : Nat × Nat, E e.1 e.2 → e.1 ∈ S → e.2 ∈ S →
      e.1 = p ∨ e.2 = p) :
    S.length + M.length ≤ V.length := by
  apply independent_required_degree E M S V hm hnd hsv hev
  intro e he ⟨h1,h2⟩
  have h := hstar e (hm.2 e he) h1 h2
  apply hp
  apply List.mem_flatMap.mpr
  refine ⟨e,he,?_⟩
  rcases h with h | h <;> simp [h]

theorem one_side_arithmetic (r s d t : Nat) (hs : s ≤ r) (hd : 1 ≤ d) :
    r+d+t ≤ s+(r-s+1)*d+t := by
  have h := Nat.le_mul_of_pos_right (r-s) (by omega : 0<d)
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem hub_only_arithmetic (r d t : Nat) (hr : 1 ≤ r) (hd : 1 ≤ d) :
    r+d+t ≤ 1+r*d+t := by
  have h := Nat.le_mul_of_pos_right (r-1) (by omega : 0<d)
  have he : r = (r-1)+1 := by omega
  have hm : r*d = (r-1)*d+d := by
    conv => lhs; rw [he, Nat.add_mul, Nat.one_mul]
  omega

theorem mixed_star_arithmetic (r a d t : Nat) (hat : a ≤ t) (htr : t < r)
    (hd : 1 ≤ d) :
    r+d+t ≤ 1+a+(r-a)*d+t := by
  have h := Nat.le_mul_of_pos_right (r-a-1) (by omega : 0<d)
  have he : r-a = (r-a-1)+1 := by omega
  rw [he, Nat.add_mul, Nat.one_mul]
  omega

#print axioms exposed_neighbor_used
#print axioms exposed_independent_neighbors
#print axioms independent_required_degree
#print axioms exposed_hub_degree
#print axioms one_side_arithmetic
#print axioms hub_only_arithmetic
#print axioms mixed_star_arithmetic
end VMax104
namespace VMax104

-- Matching allocation for n copies of capacity 2 and one capacity r >= 2.
-- The bonus b=d-1; each star's gain is used load plus one completion bonus.
def load (r t : Nat) : Nat := min r t
def done (r t : Nat) : Nat := if r ≤ t then 1 else 0
def gain (r b t : Nat) : Nat := load r t + b * done r t
def loadSum (as : List Nat) : Nat := (as.map (load 2)).sum
def doneSum (as : List Nat) : Nat := (as.map (done 2)).sum
def gainSum (b : Nat) (as : List Nat) : Nat := (as.map (gain 2 b)).sum

theorem gainSum_eq (b : Nat) (as : List Nat) :
    gainSum b as = loadSum as + b * doneSum as := by
  induction as with
  | nil => simp [gainSum, loadSum, doneSum]
  | cons a as ih =>
    change gain 2 b a + gainSum b as = load 2 a + loadSum as + b * (done 2 a + doneSum as)
    rw [ih, Nat.mul_add]
    unfold gain
    omega

theorem small_bounds (as : List Nat) :
    loadSum as ≤ as.sum ∧ loadSum as ≤ 2*as.length ∧
    2*doneSum as ≤ loadSum as ∧ doneSum as ≤ as.length := by
  induction as with
  | nil => simp [loadSum,doneSum]
  | cons a as ih =>
    change load 2 a + loadSum as ≤ a + as.sum ∧
      load 2 a + loadSum as ≤ 2*(as.length+1) ∧
      2*(done 2 a + doneSum as) ≤ load 2 a + loadSum as ∧
      done 2 a + doneSum as ≤ as.length+1
    unfold load done
    by_cases h : 2 ≤ a
    · simp [Nat.min_eq_left h,h]; omega
    · have h' : a ≤ 2 := by omega
      simp [Nat.min_eq_right h',h]; omega

def capTotal (n r : Nat) := 2*n+r

def opt (n r b t : Nat) : Nat :=
  if t < capTotal n r then t + b * min n (t/2)
  else capTotal n r + b*(n+1)

theorem allocation_upper (as : List Nat) (x r b : Nat) (hr : 2 ≤ r) :
    gainSum b as + gain r b x ≤ opt as.length r b (as.sum+x) := by
  obtain ⟨hl1,hl2,hld,hc⟩ := small_bounds as
  have hload1 : load r x ≤ x := Nat.min_le_right _ _
  have hload2 : load r x ≤ r := Nat.min_le_left _ _
  have hdone : done r x ≤ 1 := by unfold done; split <;> omega
  have hcost : 2*done r x ≤ load r x := by
    unfold done load
    by_cases h : r ≤ x
    · simp [h,Nat.min_eq_left h]; omega
    · simp [h]
  rw [gainSum_eq]
  unfold gain opt capTotal
  by_cases h : as.sum+x < 2*as.length+r
  · have hc1 : doneSum as + done r x ≤ as.length := by
      by_cases hx : r ≤ x
      · have he : done r x = 1 := by simp [done,hx]
        omega
      · have he : done r x = 0 := by simp [done,hx]
        omega
    have hc2 : doneSum as + done r x ≤ (as.sum+x)/2 := by omega
    have hcm : doneSum as+done r x ≤ min as.length ((as.sum+x)/2) :=
      Nat.le_min.mpr ⟨hc1,hc2⟩
    have hp := Nat.mul_le_mul_left b hcm
    rw [Nat.mul_add] at hp
    simp [h]
    omega
  · have hcm : doneSum as+done r x ≤ as.length+1 := by omega
    have hp := Nat.mul_le_mul_left b hcm
    rw [Nat.mul_add] at hp
    simp [h]
    omega

theorem sum_repl (n a : Nat) : (List.replicate n a).sum = n*a := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.add_mul, Nat.add_comm]

theorem gainSum_append (b : Nat) (as bs : List Nat) :
    gainSum b (as++bs) = gainSum b as + gainSum b bs := by
  simp [gainSum,List.map_append,List.sum_append]

theorem gainSum_repl (b n a : Nat) :
    gainSum b (List.replicate n a) = n*gain 2 b a := by
  simp [gainSum,List.map_replicate]

theorem allocation_attained (n r b t : Nat) (hr : 2 ≤ r) :
    ∃ (as : List Nat) (x : Nat), as.length=n ∧ as.sum+x=t ∧
      gainSum b as+gain r b x = opt n r b t := by
  by_cases h0 : t < 2*n
  · let q := t/2
    let u := t%2
    have hq : q < n := by dsimp [q]; omega
    have hu : u < 2 := by dsimp [u]; omega
    have hqu : q*2+u=t := by dsimp [q,u]; omega
    let as := List.replicate q 2 ++ [u] ++ List.replicate (n-q-1) 0
    refine ⟨as,0,?_,?_,?_⟩
    · simp [as]; omega
    · simp [as,List.sum_append]; omega
    · have hsmall : t < capTotal n r := by unfold capTotal; omega
      have hopt : min n (t/2) = q := Nat.min_eq_right (by omega)
      have hg0 : gain 2 b 0 = 0 := by simp [gain,load,done]
      have hgr : gain r b 0 = 0 := by simp [gain,load,done,show ¬r≤0 by omega]
      have hgu : gain 2 b u = u := by simp [gain,load,done,Nat.min_eq_right (by omega : u≤2),show ¬2≤u by omega]
      have hg2 : gain 2 b 2 = 2+b := by simp [gain,load,done]
      have hsingleton : gainSum b [u] = gain 2 b u := by simp [gainSum]
      change gainSum b (List.replicate q 2 ++ [u] ++ List.replicate (n-q-1) 0) +
        gain r b 0 = opt n r b t
      rw [gainSum_append, gainSum_append, gainSum_repl, gainSum_repl,
        hsingleton, hg0, hg2, hgu, hgr, opt, ite_eq_left hsmall, hopt,
        Nat.mul_add, Nat.mul_comm q b]
      simp
      omega
  · let x := t-2*n
    let as := List.replicate n 2
    have ht : 2*n+x=t := by dsimp [x]; omega
    refine ⟨as,x,by simp [as],?_,?_⟩
    · simp [as]; omega
    · have hg2 : gain 2 b 2 = 2+b := by simp [gain,load,done]
      have hopt : min n (t/2) = n := Nat.min_eq_left (by omega)
      by_cases hx : x < r
      · have hsmall : t < capTotal n r := by unfold capTotal; omega
        have hgx : gain r b x = x := by simp [gain,load,done,Nat.min_eq_right (by omega : x≤r),show ¬r≤x by omega]
        change gainSum b (List.replicate n 2)+gain r b x=opt n r b t
        rw [gainSum_repl,hg2,hgx,opt,ite_eq_left hsmall,hopt,Nat.mul_add,Nat.mul_comm n b]
        omega
      · have hbig : ¬t < capTotal n r := by unfold capTotal; omega
        have hgx : gain r b x = r+b := by simp [gain,load,done,Nat.min_eq_left (by omega : r≤x),show r≤x by omega]
        change gainSum b (List.replicate n 2)+gain r b x=opt n r b t
        rw [gainSum_repl,hg2,hgx,opt,ite_eq_right hbig,capTotal,Nat.mul_add,Nat.mul_add,Nat.mul_one,Nat.mul_comm n b]
        omega

theorem exact_opt (n r b t : Nat) (hr : 2 ≤ r) :
    (∀ as x, as.length=n → as.sum+x=t → gainSum b as+gain r b x≤opt n r b t) ∧
    (∃ (as : List Nat) (x : Nat), as.length=n ∧ as.sum+x=t ∧
      gainSum b as+gain r b x=opt n r b t) := by
  refine ⟨?_, allocation_attained n r b t hr⟩
  intro as x hn ht
  simpa [hn,ht] using allocation_upper as x r b hr

def profile (n r b t : Nat) : Int :=
  if t < capTotal n r then
    (capTotal n r : Int) + ((n : Int)+1)*((b : Int)+1) + (t : Int)
      - (b : Int)*(min n (t/2) : Nat)
  else 2*(t : Int)+(n : Int)+1

theorem profile_eq_gain (n r b t : Nat) :
    profile n r b t = 2*(t : Int) + (capTotal n r : Int) +
      ((n : Int)+1)*((b : Int)+1) - (opt n r b t : Int) := by
  unfold profile opt
  by_cases h : t < capTotal n r
  · simp [h,Int.natCast_add,Int.natCast_mul]; omega
  · simp [h,Int.natCast_add,Int.natCast_mul,Int.mul_add,Int.mul_comm]
    omega

theorem profile_step (n r b t : Nat) (hr : 2 ≤ r) :
    profile n r b (t+1) - profile n r b t =
    if capTotal n r ≤ t then 2 else
      if t+1=capTotal n r ∨ (t<2*n ∧ t%2=1) then 1-(b : Int) else 1 := by
  by_cases h : capTotal n r ≤ t
  · have h' : capTotal n r ≤ t+1 := by omega
    simp [profile,show ¬t<capTotal n r by omega,show ¬t+1<capTotal n r by omega,h,Int.natCast_add]
    omega
  · have ht : t < capTotal n r := by omega
    by_cases hb : t+1 = capTotal n r
    · have hn : n ≤ t/2 := by unfold capTotal at hb; omega
      simp [profile,ht,hb,h,Nat.min_eq_left hn,Int.mul_add,Int.add_mul]
      rw [Int.mul_comm (b : Int) (n : Int)]
      omega
    · have ht' : t+1 < capTotal n r := by omega
      by_cases he : t<2*n ∧ t%2=1
      · have hn : t/2 ≤ n := by omega
        have hn' : (t+1)/2 ≤ n := by omega
        have hh : (t+1)/2=t/2+1 := by omega
        have hmin : min n ((t+1)/2)=t/2+1 := by rw [Nat.min_eq_right hn',hh]
        have hmin0 : min n (t/2)=t/2 := Nat.min_eq_right hn
        simp [profile,ht,ht',h,hb,he,hmin,hmin0,Int.natCast_add,Int.mul_add]
        omega
      · have hh : min n ((t+1)/2) = min n (t/2) := by
          by_cases hsmall : t<2*n
          · have hpar : t%2=0 := by omega
            rw [show (t+1)/2=t/2 by omega]
          · have hn : n≤t/2 := by omega
            have hn' : n≤(t+1)/2 := by omega
            rw [Nat.min_eq_left hn,Nat.min_eq_left hn']
        simp [profile,ht,ht',h,hb,he,hh,Int.natCast_add]
        omega

def peak (f : Nat → Int) (t : Nat) : Prop :=
  0<t ∧ f (t-1)<f t ∧ f (t+1)<f t

theorem peak_iff (n r b t : Nat) (hr : 2 ≤ r) (hb : 2 ≤ b) :
    peak (profile n r b) t ↔ (t<2*n ∧ t%2=1) ∨ t+1=capTotal n r := by
  have hs := profile_step n r b t hr
  have hp := profile_step n r b (t-1) hr
  by_cases hz : 0<t
  · rw [show t-1+1=t by omega] at hp
    unfold peak
    by_cases hc : capTotal n r ≤ t
    · have hno : ¬(t<2*n ∧ t%2=1) := by unfold capTotal at hc; omega
      simp [hc,hno,show t+1≠capTotal n r by omega] at hs ⊢
      omega
    · by_cases hf : (t<2*n ∧ t%2=1) ∨ t+1=capTotal n r
      · have hprev : ¬capTotal n r ≤ t-1 := by omega
        have hprevb : t ≠ capTotal n r := by omega
        have hpreve : ¬(t-1<2*n ∧ (t-1)%2=1) := by
          rcases hf with ⟨hsmall,hodd⟩ | heq
          · omega
          · unfold capTotal at heq; omega
        have hright : t+1=capTotal n r ∨ (t<2*n ∧ t%2=1) := hf.symm
        simp [hc,hright] at hs
        simp [hprev,hprevb,hpreve] at hp
        simp [hz,hf]; omega
      · have hright : ¬(t+1=capTotal n r ∨ (t<2*n ∧ t%2=1)) :=
          fun h => hf h.symm
        simp [hc,hright] at hs
        simp [hf]; omega
  · have he : t=0 := by omega
    have hcap : 2≤capTotal n r := by unfold capTotal; omega
    simp [peak,he,show 1≠capTotal n r by omega]

theorem peak_index_iff (n r b t : Nat) (hr : 2 ≤ r) (hb : 2 ≤ b) :
    peak (profile n r b) t ↔ (∃ j<n, t=2*j+1) ∨ t+1=capTotal n r := by
  rw [peak_iff n r b t hr hb]
  constructor
  · intro h
    rcases h with ⟨h1,h2⟩ | h
    · exact Or.inl ⟨t/2,by omega,by omega⟩
    · exact Or.inr h
  · intro h
    rcases h with ⟨j,hj,he⟩ | h
    · exact Or.inl ⟨by omega,by omega⟩
    · exact Or.inr h

theorem profile_tail_iff (n r b t : Nat) :
    profile n r b t = 2*(t : Int)+(n : Int)+1 ↔ capTotal n r≤t := by
  by_cases h : capTotal n r≤t
  · simp [profile,show ¬t<capTotal n r by omega,h]
  · have ht : t<capTotal n r := by omega
    have hm : min n (t/2)≤n := Nat.min_le_left _ _
    have hp := Nat.mul_le_mul_left b hm
    have hp' : (b : Int)*(min n (t/2) : Nat) ≤ (b : Int)*(n : Int) := by
      exact_mod_cast hp
    simp [profile,ht,h,Int.mul_add,Int.add_mul]
    rw [Int.mul_comm (n : Int) (b : Int)]
    omega

-- Universal sharp obstruction: no two neighboring strict interior peaks.
def strictPeak (f : Nat → Int) (k : Nat) : Prop :=
  2≤k ∧ f (k-1)<f k ∧ f (k+1)<f k

theorem strictPeak_separated (f : Nat → Int) (x y : Nat)
    (hx : strictPeak f x) (hy : strictPeak f y) (hxy : x<y) : x+2≤y := by
  by_cases h : y=x+1
  · obtain ⟨_,_,hx'⟩ := hx
    obtain ⟨_,hy',_⟩ := hy
    rw [h,show x+1-1=x by omega] at hy'
    omega
  · omega

def separatedFrom (a : Nat) : List Nat → Prop
  | [] => True
  | k::ks => a≤k ∧ separatedFrom (k+2) ks

theorem separated_bound (xs : List Nat) (a T : Nat)
    (ha : a≤T+1) (hs : separatedFrom a xs)
    (hT : ∀ k∈xs, k<T) : 2*xs.length+a≤T+1 := by
  induction xs generalizing a with
  | nil => simpa
  | cons k ks ih =>
    obtain ⟨hak,hsep⟩ := hs
    have hk : k<T := hT k (by simp)
    have hrest : ∀ x∈ks, x<T := fun x hx => hT x (by simp [hx])
    have hh := ih (k+2) (by omega) hsep hrest
    simp only [List.length_cons]
    omega

theorem separated_of_peaks (f : Nat → Int) (xs : List Nat) (a : Nat)
    (hord : xs.Pairwise (·<·)) (hpeak : ∀ k∈xs, strictPeak f k)
    (ha : ∀ k∈xs, a≤k) : separatedFrom a xs := by
  induction xs generalizing a with
  | nil => trivial
  | cons k ks ih =>
    obtain ⟨hfirst,hord'⟩ := List.pairwise_cons.mp hord
    refine ⟨ha k (by simp),?_⟩
    apply ih (k+2) hord'
    · intro x hx; exact hpeak x (by simp [hx])
    · intro x hx
      exact strictPeak_separated f k x (hpeak k (by simp)) (hpeak x (by simp [hx])) (hfirst x hx)

theorem universal_stability_lower (f : Nat → Int) (xs : List Nat) (T : Nat)
    (hT : 1≤T) (hord : xs.Pairwise (·<·))
    (hpeak : ∀ k∈xs, strictPeak f k)
    (htail : ∀ k, T≤k → f k < f (k+1)) :
    2*xs.length+1≤T := by
  have hs := separated_of_peaks f xs 2 hord hpeak (fun k hk => (hpeak k hk).1)
  have hall : ∀ k∈xs, k<T := by
    intro k hk
    by_cases h : T≤k
    · have hh := htail k h
      have hp := (hpeak k hk).2.2
      omega
    · omega
  have h := separated_bound xs 2 T (by omega) hs hall
  omega

#print axioms small_bounds
#print axioms allocation_upper
#print axioms allocation_attained
#print axioms exact_opt
#print axioms profile_eq_gain
#print axioms profile_step
#print axioms peak_index_iff
#print axioms profile_tail_iff
#print axioms universal_stability_lower
end VMax104
namespace VMax104

-- General bipartite case: at most |B|-1 internal edges when a chosen
-- vertex p of the covering side B is exposed.
def pickSide (B : List Nat) (e : Nat × Nat) : Nat :=
  if e.1 ∈ B then e.1 else e.2

theorem pickSide_sublist (B : List Nat) (M : List (Nat × Nat)) :
    List.Sublist (M.map (pickSide B)) (ends M) := by
  induction M with
  | nil => exact List.Sublist.slnil
  | cons e M ih =>
    by_cases h : e.1 ∈ B
    · simpa [ends,pickSide,h] using (ih.cons e.2).cons_cons e.1
    · simpa [ends,pickSide,h] using (ih.cons_cons e.2).cons e.1

theorem ends_filter_sublist (P : Nat × Nat → Bool) (M : List (Nat × Nat)) :
    List.Sublist (ends (M.filter P)) (ends M) := by
  induction M with
  | nil => exact List.Sublist.slnil
  | cons e M ih =>
    by_cases hp : P e = true
    · simpa [ends,List.filter_cons,hp] using (ih.cons_cons e.2).cons_cons e.1
    · simpa [ends,List.filter_cons,hp] using (ih.cons e.2).cons e.1

theorem filter_partition_length {α : Type} (P : α → Bool) (L : List α) :
    (L.filter P).length+(L.filter (fun a => !P a)).length=L.length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    cases he : P a <;> simp [he] <;> omega

theorem bipartite_required_degree (E : Nat → Nat → Prop)
    (M : List (Nat × Nat)) (B S V : List Nat) (p : Nat)
    (hm : Matching E M) (hS : S.Nodup) (hB : B.Nodup)
    (hsv : S ⊆ V) (hev : ends M ⊆ V)
    (hp : p ∉ ends M) (hpB : p ∈ B)
    (hcover : ∀ e : Nat × Nat, E e.1 e.2 → e.1 ∈ S → e.2 ∈ S →
      e.1 ∈ B ∨ e.2 ∈ B) :
    S.length + M.length + 1 ≤ V.length + B.length := by
  let P : Nat × Nat → Bool := fun e => decide (e.1 ∈ S ∧ e.2 ∈ S)
  let Mi := M.filter P
  let Mo := M.filter (fun e => !P e)
  have hMi : List.Sublist (ends Mi) (ends M) := ends_filter_sublist P M
  have hMo : List.Sublist (ends Mo) (ends M) := ends_filter_sublist _ M
  have hMoM : Matching E Mo := by
    refine ⟨List.Nodup.sublist hMo hm.1,?_⟩
    intro e he
    exact hm.2 e (List.mem_filter.mp he).1
  have hMoC : ∀ e∈Mo, ¬(e.1∈S ∧ e.2∈S) := by
    intro e he
    have hh := (List.mem_filter.mp he).2
    intro hc
    have hh' : P e = true := by simp [P,hc]
    simp [hh'] at hh
  have hout := independent_required_degree E Mo S V hMoM hS hsv
    (fun a ha => hev (hMo.subset ha)) hMoC
  let W := Mi.map (pickSide B)
  have hW : List.Sublist W (ends M) := (pickSide_sublist B Mi).trans hMi
  have hWnd : W.Nodup := List.Nodup.sublist hW hm.1
  have hsub : W ⊆ B.erase p := by
    intro a ha
    have hn : a ≠ p := by
      intro h; exact hp (h ▸ hW.subset ha)
    apply (List.mem_erase_of_ne hn).mpr
    obtain ⟨e,he,hEa⟩ := List.mem_map.mp ha
    have hP : e.1∈S ∧ e.2∈S := by simpa [P] using (List.mem_filter.mp he).2
    have hc := hcover e (hm.2 e (List.mem_filter.mp he).1) hP.1 hP.2
    by_cases h : e.1∈B
    · have hEq : e.1=a := by simpa [pickSide,h] using hEa
      exact hEq ▸ h
    · have hEq : e.2=a := by simpa [pickSide,h] using hEa
      exact hEq ▸ (hc.resolve_left h)
  have hin := hWnd.length_le_of_subset hsub
  have hlen : W.length=Mi.length := by simp [W]
  rw [hlen,List.length_erase_of_mem hpB] at hin
  have hparts : Mi.length+Mo.length=M.length := filter_partition_length P M
  have hb : 1≤B.length := by
    cases B with
    | nil => simp at hpB
    | cons => simp
  omega

-- General formula's mixed lower bound. Let r>=s, t<r, and a,b
-- exposed type counts on the two sides. b is not necessarily the smaller
-- exposed count: the estimate uses min a b and max a b exactly.
theorem mixed_general_arithmetic (r s d t a b : Nat)
    (_hrs : s≤r) (htr : t<r) (hd : 1≤d)
    (ha : a≤t) (hbt : b≤t) (hbs : b≤s) :
    2*t+1+(r+s-t-min s t)*d ≤
      max a b+t+1+(r+s-a-b)*d := by
  have hbc : b≤min s t := Nat.le_min.mpr ⟨hbs,hbt⟩
  have hmax : max a b≤t := Nat.max_le.mpr ⟨ha,hbt⟩
  have hmin : min a b≤min s t := Nat.le_trans (Nat.min_le_right _ _) hbc
  have hsum : max a b+min a b=a+b := by
    by_cases h : a≤b
    · rw [Nat.max_eq_right h,Nat.min_eq_left h]; omega
    · rw [Nat.max_eq_left (by omega),Nat.min_eq_right (by omega)]
  have he : r+s-a-b=(r+s-t-min s t)+(t-max a b)+(min s t-min a b) := by
    have hst : min s t≤s := Nat.min_le_left _ _
    omega
  rw [he,Nat.add_mul,Nat.add_mul]
  have hp := Nat.le_mul_of_pos_right (t-max a b) (by omega : 0<d)
  omega

theorem one_side_general_arithmetic (r s d t a : Nat) (ha : a≤r) (hd : 1≤d) :
    r+s*d+t ≤ a+(r+s-a)*d+t := by
  have he : r+s-a=(r-a)+s := by omega
  rw [he,Nat.add_mul]
  have hp := Nat.le_mul_of_pos_right (r-a) (by omega : 0<d)
  omega

-- For N=0, one star with d=2 gives a plateau at the boundary, not a peak.
def noPeakProfile (r t : Nat) : Int :=
  if t<r then (r : Int)+2+t else 2*(t : Int)+1

theorem noPeak_step (r t : Nat) :
    noPeakProfile r (t+1)-noPeakProfile r t =
      if r≤t then 2 else if t+1=r then 0 else 1 := by
  unfold noPeakProfile
  by_cases h : r≤t
  · simp [h,show ¬t<r by omega,show ¬t+1<r by omega,Int.natCast_add]; omega
  · by_cases he : t+1=r
    · simp [h,show t<r by omega,he]; omega
    · simp [h,he,show t<r by omega,show t+1<r by omega,Int.natCast_add]; omega

theorem noPeak_none (r t : Nat) : ¬peak (noPeakProfile r) t := by
  have hs : 0 ≤ noPeakProfile r (t+1)-noPeakProfile r t := by
    rw [noPeak_step]
    split <;> omega
  unfold peak
  omega

theorem noPeak_tail (r t : Nat) :
    noPeakProfile r t = 2*(t : Int)+1 ↔ r≤t := by
  unfold noPeakProfile
  by_cases h : r≤t
  · simp [h,show ¬t<r by omega]
  · simp [h,show t<r by omega]; omega

#print axioms bipartite_required_degree
#print axioms mixed_general_arithmetic
#print axioms one_side_general_arithmetic
#print axioms noPeak_none
#print axioms noPeak_tail
end VMax104
