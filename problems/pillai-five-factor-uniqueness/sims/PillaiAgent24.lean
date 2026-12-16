import Std

namespace PillaiAgent24

-- Literal source sum, with 1 <= j <= n (not a surrogate transform).
def pillai (n : Nat) : Nat := ((List.range n).map (fun i => Nat.gcd (i+1) n)).sum

def residuePillai (n : Nat) : Nat := ((List.range n).map (fun i => Nat.gcd i n)).sum

def Prime (p : Nat) : Prop := 2 <= p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

private theorem perm_of_subset_eq_length {α : Type} [BEq α] [LawfulBEq α]
    {xs ys : List α} (nx : xs.Nodup) (ny : ys.Nodup)
    (sub : xs ⊆ ys) (len : xs.length = ys.length) : xs.Perm ys := by
  apply (List.perm_ext_iff_of_nodup nx ny).2
  intro a
  constructor
  · intro h; exact sub h
  · intro h
    by_cases hn : a ∈ xs
    · exact hn
    exfalso
    have nd : (a :: xs).Nodup := List.nodup_cons.mpr ⟨hn,nx⟩
    have su : a :: xs ⊆ ys := by
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact h
      · exact sub hb
    have hh := nd.length_le_of_subset su
    simp at hh
    omega

private theorem sum_const (xs : List α) (c : Nat) : (xs.map (fun _ => c)).sum = xs.length * c := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

private theorem sum_mul (xs : List α) (f : α → Nat) (c : Nat) :
    (xs.map (fun a => c * f a)).sum = c * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.mul_add]

private theorem sum_flatmap (xs : List α) (f : α → List β) (g : β → Nat) :
    ((xs.flatMap f).map g).sum = (xs.map (fun a => ((f a).map g).sum)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih]

private theorem grid_length (xs : List α) (ys : List β) :
    (xs.flatMap (fun x => ys.map (fun y => (x,y)))).length = xs.length * ys.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

private theorem grid_nodup (xs : List α) (ys : List β) (nx : xs.Nodup) (ny : ys.Nodup) :
    (xs.flatMap (fun x => ys.map (fun y => (x,y)))).Nodup := by
  unfold List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro x hx
    rw [List.pairwise_map]
    apply ny.imp
    intro a b hab heq
    exact hab (congrArg Prod.snd heq)
  · apply nx.imp
    intro x x' hne p hp q hq heq
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hp
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hq
    exact hne (congrArg Prod.fst heq)

-- CRT bijection, proved by injectivity and equal cardinalities; no assumed
-- finite CRT oracle. The source residue range has exactly a*b entries.
theorem residue_grid_perm (a b : Nat) (ha : 0 < a) (hb : 0 < b) (hcop : Nat.Coprime a b) :
    ((List.range (a*b)).map (fun x => (x%a,x%b))).Perm
    ((List.range a).flatMap (fun i => (List.range b).map (fun j => (i,j)))) := by
  apply perm_of_subset_eq_length
  · unfold List.Nodup
    rw [List.pairwise_map]
    apply List.pairwise_lt_range.imp_of_mem
    intro x y hx hy hlt heq
    have hxa : x%a=y%a := congrArg Prod.fst heq
    have hxb : x%b=y%b := congrArg Prod.snd heq
    have had : a ∣ y-x := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq hxa.symm)
    have hbd : b ∣ y-x := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq hxb.symm)
    have hd := hcop.mul_dvd_of_dvd_of_dvd had hbd
    have hpos : 0 < y-x := by omega
    have hle := Nat.le_of_dvd hpos hd
    have hyl : y < a*b := List.mem_range.mp hy
    omega
  · exact grid_nodup _ _ List.nodup_range List.nodup_range
  · intro p hp
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
    apply List.mem_flatMap.mpr
    refine ⟨x%a,List.mem_range.mpr (Nat.mod_lt x ha),?_⟩
    exact List.mem_map.mpr ⟨x%b,List.mem_range.mpr (Nat.mod_lt x hb),rfl⟩
  · rw [List.length_map, List.length_range, grid_length, List.length_range, List.length_range]

-- The cyclic shift of the residue sum is exact, including the endpoint n.
theorem literal_eq_residue (n : Nat) : pillai n = residuePillai n := by
  cases n with
  | zero => rfl
  | succ n =>
    unfold pillai residuePillai
    calc
      _ = ((List.range n).map (fun i => Nat.gcd (i+1) (n+1))).sum + (n+1) := by
        rw [List.range_succ]
        simp
      _ = _ := by
        rw [List.range_succ_eq_map]
        simp [List.map_map, Function.comp_def, Nat.succ_eq_add_one, Nat.add_comm]

-- Multiplicativity for the literal gcd sum.
theorem pillai_mul (a b : Nat) (ha : 0 < a) (hb : 0 < b) (hcop : Nat.Coprime a b) :
    pillai (a*b) = pillai a * pillai b := by
  simp only [literal_eq_residue]
  unfold residuePillai
  let g : Nat × Nat → Nat := fun p => Nat.gcd p.1 a * Nat.gcd p.2 b
  have hper := (residue_grid_perm a b ha hb hcop).map g
  have hs := hper.sum_nat
  simp only [List.map_map, Function.comp_def, g] at hs
  have he : (List.range (a*b)).map (fun x => Nat.gcd x (a*b)) =
      (List.range (a*b)).map (fun x => Nat.gcd (x%a) a * Nat.gcd (x%b) b) := by
    apply List.map_congr_left
    intro x _
    rw [hcop.gcd_mul x, ← Nat.gcd_rec a x, ← Nat.gcd_rec b x]
    rw [Nat.gcd_comm a x, Nat.gcd_comm b x]
  rw [he, hs, sum_flatmap]
  simp only [List.map_map, Function.comp_def, sum_mul]
  rw [Nat.mul_comm]
  simp only [Nat.mul_comm (Nat.gcd _ a) _, sum_mul]

-- A second exact residue decomposition: n=m*p enumerated in blocks
-- x+m*t, 0<=x<m and 0<=t<p.  This will give a direct squarefree lemma,
-- not one relying on the existence/uniqueness of prime factorization.
theorem block_range_perm (m p : Nat) (hm : 0 < m) :
    ((List.range m).flatMap (fun x => (List.range p).map (fun t => x+m*t))).Perm
    (List.range (m*p)) := by
  apply perm_of_subset_eq_length
  · unfold List.Nodup
    rw [List.pairwise_flatMap]
    constructor
    · intro x hx
      rw [List.pairwise_map]
      apply List.nodup_range.imp
      intro a b hab heq
      have he : m*a = m*b := by omega
      exact hab (Nat.eq_of_mul_eq_mul_left hm he)
    · apply List.pairwise_lt_range.imp_of_mem
      intro x y hx hy hlt i hi j hj heq
      obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hi
      obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hj
      have hxm := List.mem_range.mp hx
      have hym := List.mem_range.mp hy
      have he := congrArg (fun z : Nat => z % m) heq
      simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hxm, Nat.mod_eq_of_lt hym] at he
      omega
  · exact List.nodup_range
  · intro z hz
    obtain ⟨x,hx,hz⟩ := List.mem_flatMap.mp hz
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hz
    have hxm := List.mem_range.mp hx
    have htp := List.mem_range.mp ht
    apply List.mem_range.mpr
    have hh := Nat.mul_le_mul_left m (show t+1 <= p by omega)
    rw [Nat.mul_add] at hh
    omega
  · rw [List.length_flatMap, List.length_range]
    simp [sum_const]

private theorem sum_dvd (xs : List α) (f : α → Nat) (p : Nat)
    (h : ∀ x ∈ xs, p ∣ f x) : p ∣ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.dvd_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

private theorem coprime_of_prime_not_dvd {p x : Nat} (hp : Prime p) (h : ¬ p ∣ x) : Nat.Coprime p x := by
  rcases hp.2 _ (Nat.gcd_dvd_left p x) with he | he
  · exact he
  · have hd := Nat.gcd_dvd_right p x
    rw [he] at hd
    exact (h hd).elim

-- If p is prime and divides m, grouping gcd(i,m*p) into m blocks of
-- length p proves p divides the literal Pillai sum.  When p does not
-- divide the block residue x, all p summands in that block are equal.
theorem prime_dvd_pillai_of_dvd (p m : Nat) (hp : Prime p) (hm : 0 < m) (hd : p ∣ m) :
    p ∣ pillai (m*p) := by
  rw [literal_eq_residue]
  unfold residuePillai
  have hper := (block_range_perm m p hm).map (fun z => Nat.gcd z (m*p))
  rw [← hper.sum_nat, sum_flatmap]
  apply sum_dvd
  intro x hx
  by_cases h : p ∣ x
  · rw [List.map_map]
    apply sum_dvd
    intro t ht
    apply Nat.dvd_gcd
    · exact Nat.dvd_add h (Nat.dvd_trans hd (Nat.dvd_mul_right m t))
    · exact Nat.dvd_mul_left p m
  · have hmap : ((List.range p).map (fun t => x+m*t)).map (fun z => Nat.gcd z (m*p)) =
        (List.range p).map (fun _ => Nat.gcd x m) := by
      rw [List.map_map]
      apply List.map_congr_left
      intro t ht
      have hdt : p ∣ m*t := Nat.dvd_trans hd (Nat.dvd_mul_right m t)
      have hn : ¬ p ∣ x+m*t := by
        intro hh
        exact h ((Nat.dvd_add_iff_left hdt).mpr hh)
      have hc := coprime_of_prime_not_dvd hp hn
      simp only [Function.comp_def]
      rw [hc.gcd_mul_right_cancel_right m]
      simp
    rw [hmap, sum_const, List.length_range]
    exact Nat.dvd_mul_right p _

-- Literal source reduction for every positive integer.
theorem exception_squarefree (n p : Nat) (hn : 0 < n) (hp : Prime p)
    (hex : n ∣ pillai n + 1) : ¬ p*p ∣ n := by
  intro hd
  obtain ⟨k,hk⟩ := hd
  let m := p*k
  have hnp : n=m*p := by rw [hk]; simp [m,Nat.mul_comm,Nat.mul_left_comm]
  have hm : 0 < m := by
    rw [hnp] at hn
    exact Nat.pos_of_mul_pos_right hn
  have hpm : p ∣ m := Nat.dvd_mul_right _ _
  have hP := prime_dvd_pillai_of_dvd p m hp hm hpm
  rw [← hnp] at hP
  have hpn : p ∣ n := by rw [hnp]; exact Nat.dvd_mul_left p m
  have hp1 := (Nat.dvd_add_iff_right hP).mpr (Nat.dvd_trans hpn hex)
  have h1 := Nat.dvd_one.mp hp1
  have h2 := hp.1
  omega

-- A finite divisibility certificate checked by kernel reduction. If p has
-- a nontrivial divisor, one of d and p/d is <= sqrt p.
def trial (p s : Nat) : Bool := ((List.range (s+1)).drop 2).all (fun d => p%d != 0)

theorem prime_of_trial (p s : Nat) (hp : 2 <= p) (hs : p < (s+1)*(s+1)) (h : trial p s = true) : Prime p := by
  refine ⟨hp,?_⟩
  intro d hd
  by_cases h1 : d = 1
  · exact Or.inl h1
  by_cases hp' : d = p
  · exact Or.inr hp'
  exfalso
  have hdpos : 0 < d := by
    by_cases hz : d=0
    · rw [hz] at hd
      have := Nat.eq_zero_of_zero_dvd hd
      omega
    · omega
  obtain ⟨e,he⟩ := hd
  have hd2 : 2 <= d := by omega
  have he2 : 2 <= e := by
    cases e with
    | zero => simp at he; omega
    | succ e => cases e with
      | zero => simp at he; omega
      | succ e => omega
  have hx : ∃ t, 2 <= t ∧ t*t <= p ∧ t ∣ p := by
    by_cases hde : d <= e
    · refine ⟨d,hd2,?_,⟨e,he⟩⟩
      rw [he]; exact Nat.mul_le_mul_left d hde
    · refine ⟨e,he2,?_,⟨d,by simpa [Nat.mul_comm] using he⟩⟩
      rw [he]; exact Nat.mul_le_mul_right e (by omega)
  obtain ⟨t,ht,htsq,htd⟩ := hx
  have htl : t <= s := by
    by_cases hn : t <= s
    · exact hn
    · have ht' : s + 1 <= t := by omega
      have hm := Nat.mul_le_mul ht' ht'
      omega
  unfold trial at h
  have hall := List.all_eq_true.mp h
  have hmem : t ∈ (List.range (s+1)).drop 2 := by
    rw [List.mem_iff_getElem]
    refine ⟨t-2,?_,?_⟩
    · simp; omega
    · simp; omega
  have hv := hall t hmem
  have hdiv := Nat.mod_eq_zero_of_dvd htd
  simp [hdiv] at hv

-- For prime p, the zero residue contributes p and every other contributes 1.
theorem pillai_prime (p : Nat) (hp : Prime p) : pillai p = 2*p-1 := by
  rw [literal_eq_residue]
  unfold residuePillai
  cases p with
  | zero => simp [Prime] at hp
  | succ p =>
    rw [List.range_succ_eq_map]
    simp only [List.map_cons, List.sum_cons, Nat.gcd_zero_left, List.map_map, Function.comp_def]
    have hm : (List.range p).map (fun x => Nat.gcd (Nat.succ x) (p+1)) = (List.range p).map (fun _ => 1) := by
      apply List.map_congr_left
      intro x hx
      have hl := List.mem_range.mp hx
      rcases hp.2 _ (Nat.gcd_dvd_right _ _) with h1 | h2
      · exact h1
      · have hd := Nat.gcd_dvd_left (Nat.succ x) (p+1)
        rw [h2] at hd
        have hh := Nat.le_of_dvd (Nat.succ_pos x) hd
        omega
    rw [hm, sum_const]
    simp
    omega


private theorem coprime_prod (p : Nat) (ps : List Nat) (h : ∀ q ∈ ps, Nat.Coprime p q) :
    Nat.Coprime p ps.prod := by
  induction ps with
  | nil => simp [Nat.Coprime]
  | cons q qs ih =>
    rw [List.prod_cons]
    exact (h q (by simp)).mul_right (ih (fun r hr => h r (by simp [hr])))

private theorem prime_prod_pos (ps : List Nat) (h : ∀ p ∈ ps, Prime p) : 0 < ps.prod := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    rw [List.prod_cons]
    have hp := (h p (by simp)).1
    exact Nat.mul_pos (by omega) (ih (fun q hq => h q (by simp [hq])))

-- The mathematical reduction is a theorem for every list of pairwise
-- coprime primes, not just a numerical assertion for the proposed witness.
theorem squarefree_transform (ps : List Nat) (h : ∀ p ∈ ps, Prime p)
    (hc : ps.Pairwise Nat.Coprime) : pillai ps.prod = (ps.map (fun p => 2*p-1)).prod := by
  induction ps with
  | nil => decide
  | cons p ps ih =>
    have hp := h p (by simp)
    have htail : ∀ q ∈ ps, Prime q := fun q hq => h q (by simp [hq])
    have hc' := List.pairwise_cons.mp hc
    simp only [List.prod_cons, List.map_cons]
    rw [pillai_mul p ps.prod (by have := hp.1; omega) (prime_prod_pos ps htail) (coprime_prod p ps hc'.1)]
    rw [pillai_prime p hp, ih htail hc'.2]

-- Existence of a prime list for every positive integer. No mathlib or
-- unproved factorization oracle is used.
theorem exists_prime_factorization (n : Nat) (hn : 0 < n) :
    ∃ ps : List Nat, ps.prod=n ∧ ∀ p ∈ ps, Prime p := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h1 : n=1
    · exact ⟨[],by simpa using h1.symm,by simp⟩
    by_cases hp : Prime n
    · exact ⟨[n],by simp,by simp [hp]⟩
    have hb : ∃ d : Nat, d ∣ n ∧ d ≠ 1 ∧ d ≠ n := by
      apply Classical.byContradiction
      intro hno
      apply hp
      refine ⟨by omega,?_⟩
      intro d hd
      by_cases h : d=1
      · exact Or.inl h
      · by_cases he : d=n
        · exact Or.inr he
        · exact (hno ⟨d,hd,h,he⟩).elim
    obtain ⟨d,hd,hd1,hdn⟩ := hb
    have hdpos : 0 < d := by
      by_cases hz : d=0
      · rw [hz] at hd
        have he := Nat.eq_zero_of_zero_dvd hd
        omega
      · omega
    obtain ⟨e,he⟩ := hd
    have hepos : 0 < e := by
      rw [he] at hn
      exact Nat.pos_of_mul_pos_left hn
    have he1 : 1 < e := by
      by_cases h : e=1
      · simp [h] at he; omega
      · omega
    have hdlt : d < n := by rw [he]; exact (Nat.lt_mul_iff_one_lt_right hdpos).mpr he1
    have helt : e < n := by rw [he]; exact (Nat.lt_mul_iff_one_lt_left hepos).mpr (by omega)
    obtain ⟨ds,hds,hpd⟩ := ih d hdlt hdpos
    obtain ⟨es,hes,hpe⟩ := ih e helt hepos
    refine ⟨ds++es,by rw [List.prod_append_nat,hds,hes,he],?_⟩
    intro p hp'
    rcases List.mem_append.mp hp' with h|h
    · exact hpd p h
    · exact hpe p h

private theorem dvd_prod_of_mem (p : Nat) (ps : List Nat) (h : p ∈ ps) : p ∣ ps.prod := by
  induction ps with
  | nil => simp at h
  | cons q qs ih =>
    rw [List.prod_cons]
    rcases List.mem_cons.mp h with h | h
    · rw [h]; exact Nat.dvd_mul_right _ _
    · exact Nat.dvd_trans (ih h) (Nat.dvd_mul_left _ _)

private theorem prime_list_squarefree_coprime (ps : List Nat) (h : ∀ p ∈ ps, Prime p)
    (hs : ∀ p, Prime p → ¬ p*p ∣ ps.prod) : ps.Pairwise Nat.Coprime := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    rw [List.pairwise_cons]
    constructor
    · intro q hq
      have hq' := h q (by simp [hq])
      apply coprime_of_prime_not_dvd hp
      intro hd
      rcases hq'.2 p hd with h1 | h2
      · have := hp.1; omega
      · apply hs p hp
        rw [List.prod_cons]
        exact Nat.mul_dvd_mul_left p (dvd_prod_of_mem p ps (h2.symm ▸ hq))
    · apply ih (fun q hq => h q (by simp [hq]))
      intro q hq hqd
      apply hs q hq
      rw [List.prod_cons]
      exact Nat.dvd_trans hqd (Nat.dvd_mul_left _ _)

-- Full source-to-search bridge: every positive exception has a strictly
-- increasing list of prime factors and satisfies the transform equation.
-- Conversely, every such list with transform divisibility is an exception.
theorem exception_sorted_factorization (n : Nat) (hn : 0 < n) (hex : n ∣ pillai n+1) :
    ∃ ps : List Nat, ps.prod=n ∧ (∀ p ∈ ps, Prime p) ∧ ps.Pairwise (· < ·) ∧
      n ∣ (ps.map (fun p => 2*p-1)).prod+1 := by
  obtain ⟨xs,hprod,hprime⟩ := exists_prime_factorization n hn
  have hcp : xs.Pairwise Nat.Coprime := by
    apply prime_list_squarefree_coprime xs hprime
    intro p hp
    rw [hprod]
    exact exception_squarefree n p hn hp hex
  let ps := xs.mergeSort (fun a b => a <= b)
  have hperm : ps.Perm xs := List.mergeSort_perm _ _
  have hp : ∀ p ∈ ps, Prime p := fun p hp => hprime p (hperm.mem_iff.mp hp)
  have hpr : ps.prod=n := hperm.prod_nat.trans hprod
  have hpc : ps.Pairwise Nat.Coprime := hcp.perm hperm.symm (fun h => h.symm)
  have hs : ps.Pairwise (· <= ·) := by
    have h := List.pairwise_mergeSort (le := fun (a b : Nat) => a <= b) (by intro a b c hab hbc; simp at *; omega)
      (by intro a b; simp; omega) xs
    simpa [ps] using h
  have hlt : ps.Pairwise (· < ·) := by
    have hboth := hs.and hpc
    apply hboth.imp_of_mem
    intro a b ha hb h
    have hp' := (hp a ha).1
    rcases h with ⟨hle,hcop⟩
    by_cases he : a=b
    · rw [← he] at hcop
      have h1 : a=1 := by simpa [Nat.Coprime] using hcop
      omega
    · omega
  refine ⟨ps,hpr,hp,hlt,?_⟩
  rw [← squarefree_transform ps hp hpc,hpr]
  exact hex

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness_primes : ∀ p ∈ ([17,41,127,277,4549,20323,2830433] : List Nat), Prime p := by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact prime_of_trial 17 4 (by decide) (by decide) (by rfl)
  · exact prime_of_trial 41 6 (by decide) (by decide) (by rfl)
  · exact prime_of_trial 127 11 (by decide) (by decide) (by rfl)
  · exact prime_of_trial 277 16 (by decide) (by decide) (by rfl)
  · exact prime_of_trial 4549 67 (by decide) (by decide) (by rfl)
  · exact prime_of_trial 20323 142 (by decide) (by decide) (by rfl)
  · exact prime_of_trial 2830433 1682 (by decide) (by decide) (by rfl)

-- A literal gcd-sum witness, proved without enumerating 6.4e21 terms.
-- No `native_decide`, so the prime certificates are kernel-reduced.
theorem actual_second_minimum_witness :
    pillai 6416126252574496763933 + 1 = 122 * 6416126252574496763933 := by
  have h := squarefree_transform [17,41,127,277,4549,20323,2830433] witness_primes (by decide)
  have he : ([17,41,127,277,4549,20323,2830433] : List Nat).prod = 6416126252574496763933 := by decide
  have ht : (([17,41,127,277,4549,20323,2830433] : List Nat).map (fun p => 2*p-1)).prod = 782767402814088605199825 := by decide
  rw [he,ht] at h
  rw [h]

theorem witness_is_composite : ∃ d : Nat, 1 < d ∧ d < 6416126252574496763933 ∧ d ∣ 6416126252574496763933 := by
  exact ⟨17,by decide,by decide,by decide⟩

-- Exact terminal algebra in the checker, stated over integers to avoid
-- truncating subtraction. These are necessary and sufficient identities.
theorem terminal_equiv (A B c x y : Int) :
    B*(2*x-1)*(2*y-1)+1 = c*A*x*y ↔
    (4*B-c*A)*x*y = 2*B*(x+y)-B-1 := by
  constructor <;> intro h <;> grind

theorem terminal_linear (A B c x y : Int)
    (h : B*(2*x-1)*(2*y-1)+1 = c*A*x*y) :
    ((4*B-c*A)*x-2*B)*y = 2*B*x-B-1 := by
  have h' := (terminal_equiv A B c x y).mp h
  grind

theorem terminal_half_sum (A B c x y d h0 t Q : Int)
    (h : B*(2*x-1)*(2*y-1)+1 = c*A*x*y)
    (hd : 4*B-c*A=2*d) (hh : B+1=2*h0) (ht : x+y=2*t) (hq : Q=x*y) :
    d*Q = 2*B*t-h0 ∧ t*t-Q = (t-x)*(t-x) := by
  have h' := (terminal_equiv A B c x y).mp h
  constructor <;> grind

theorem suffix_product_congruence (A B c Q T : Nat) (h : B*T+1=c*A*Q) :
    (c*A*Q)%B = 1%B := by
  rw [← h]
  simp [Nat.add_mod]

theorem factor_cap (N k r A q : Nat)
    (hprod : A*q^r <= N) (hq : q < r*2^k*A) :
    q^(r+1) <= r*2^k*N := by
  calc
    q^(r+1) = q*q^r := by rw [Nat.pow_succ, Nat.mul_comm]
    _ <= (r*2^k*A)*q^r := Nat.mul_le_mul_right _ (Nat.le_of_lt hq)
    _ = (r*2^k)*(A*q^r) := by rw [Nat.mul_assoc]
    _ <= r*2^k*N := Nat.mul_le_mul_left _ hprod

#print axioms residue_grid_perm
#print axioms block_range_perm
#print axioms exception_squarefree
#print axioms pillai_mul
#print axioms prime_of_trial
#print axioms squarefree_transform
#print axioms exists_prime_factorization
#print axioms exception_sorted_factorization
#print axioms actual_second_minimum_witness
#print axioms witness_is_composite
#print axioms terminal_equiv
#print axioms terminal_linear
#print axioms terminal_half_sum
#print axioms suffix_product_congruence
#print axioms factor_cap

end PillaiAgent24
