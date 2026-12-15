import Std

/-! Core semantics of the two EKS cyclic-composition decoders. No finite
    enumeration, no mathlib dependency. Heights are exact integers. -/
namespace CyclicCut7

-- The root-slot inequality for a cyclic rotation of a walk of drift -k.
def RotHeight (h : Nat → Int) (d k r j : Nat) : Int :=
  if r+j < d then h (r+j) - h r else h (r+j-d) - k - h r

def Good (h : Nat → Int) (d k r : Nat) : Prop :=
  r < d ∧ ∀ j, 0 < j → j < d → -(k:Int) < RotHeight h d k r j

def Record (h : Nat → Int) (r : Nat) : Prop := ∀ t, t < r → h r < h t

def MinPrefix (h : Nat → Int) (d : Nat) (M : Int) : Prop :=
  (∀ t, t < d → M ≤ h t) ∧ ∃ t, t < d ∧ h t = M

theorem min_exists (h : Nat → Int) (d : Nat) (hd : 0 < d) :
    ∃ M, MinPrefix h d M := by
  induction d with
  | zero => omega
  | succ n ih =>
    by_cases hn : n = 0
    · subst n
      refine ⟨h 0, ?_, 0, by omega, rfl⟩
      intro t ht
      have : t = 0 := by omega
      subst t
      omega
    · obtain ⟨M, hmin, t, ht, he⟩ := ih (by omega)
      by_cases hh : h n < M
      · refine ⟨h n, ?_, n, by omega, rfl⟩
        intro u hu
        by_cases e : u = n
        · subst u; omega
        · have hb := hmin u (by omega); omega
      · refine ⟨M, ?_, t, by omega, he⟩
        intro u hu
        by_cases e : u = n
        · subst u; omega
        · exact hmin u (by omega)

theorem good_split (h : Nat → Int) (d k r : Nat) :
    Good h d k r ↔ r < d ∧ Record h r ∧
      (∀ t, r < t → t < d → h r - (k:Int) < h t) := by
  constructor
  · rintro ⟨hr, hg⟩
    refine ⟨hr, ?_, ?_⟩
    · intro t ht
      let j := d-r+t
      have hj0 : 0 < j := by dsimp [j]; omega
      have hjd : j < d := by dsimp [j]; omega
      have hbad : ¬ r+j < d := by dsimp [j]; omega
      have hidx : r+j-d = t := by dsimp [j]; omega
      have he := hg j hj0 hjd
      rw [RotHeight, ite_eq_right hbad, hidx] at he
      omega
    · intro t ht htd
      have he := hg (t-r) (by omega) (by omega)
      have hidx : r+(t-r) = t := by omega
      rw [RotHeight, hidx, ite_eq_left htd] at he
      omega
  · rintro ⟨hr, hrec, hlate⟩
    refine ⟨hr, ?_⟩
    intro j hj0 hjd
    unfold RotHeight
    by_cases ht : r+j < d
    · rw [ite_eq_left ht]
      have he := hlate (r+j) (by omega) ht
      omega
    · rw [ite_eq_right ht]
      have he := hrec (r+j-d) (by omega)
      omega

theorem good_level (h : Nat → Int) (d k r : Nat) (M : Int)
    (hk : 0 < k) (hm : MinPrefix h d M) :
    Good h d k r ↔ r < d ∧ Record h r ∧ h r < M + k := by
  rw [good_split]
  constructor
  · rintro ⟨hr, hrec, hlate⟩
    refine ⟨hr, hrec, ?_⟩
    obtain ⟨t, ht, he⟩ := hm.2
    by_cases htr : t < r
    · have h1 := hrec t htr
      have h2 := hm.1 r hr
      omega
    · by_cases eq : t = r
      · subst t; omega
      · have h1 := hlate t (by omega) ht; omega
  · rintro ⟨hr,hrec,hl⟩
    refine ⟨hr,hrec,?_⟩
    intro t _ ht
    have hb := hm.1 t ht
    omega

-- Least crossing of a level in a finite prefix, with arbitrary upward jumps.
theorem first_le (h : Nat → Int) (l : Int) (n : Nat)
    (hn : ∃ t, t ≤ n ∧ h t ≤ l) :
    ∃ r, r ≤ n ∧ h r ≤ l ∧ (∀ t, t < r → l < h t) := by
  classical
  induction n with
  | zero =>
    obtain ⟨t, ht, hh⟩ := hn
    have eq : t = 0 := by omega
    subst t
    exact ⟨0,by omega,hh,by intro u hu; omega⟩
  | succ n ih =>
    by_cases he : ∃ t, t ≤ n ∧ h t ≤ l
    · obtain ⟨r,hr,hh,hp⟩ := ih he
      exact ⟨r,by omega,hh,hp⟩
    · obtain ⟨t,ht,hh⟩ := hn
      have eq : t = n+1 := by
        apply Classical.byContradiction
        intro hne
        exact he ⟨t,by omega,hh⟩
      refine ⟨t,ht,hh,?_⟩
      intro u hu
      apply Classical.byContradiction
      intro hb
      exact he ⟨u,by omega,by omega⟩

theorem first_visit (h : Nat → Int) (l : Int) (n : Nat)
    (h0 : h 0 = 0) (hl : l ≤ 0)
    (step : ∀ t, h t - 1 ≤ h (t+1)) (hn : h n ≤ l) :
    ∃ r, r ≤ n ∧ h r = l ∧ Record h r := by
  obtain ⟨r,hr,hh,hp⟩ := first_le h l n ⟨n,by omega,hn⟩
  have he : h r = l := by
    cases r with
    | zero => omega
    | succ r =>
      have h1 := hp r (by omega)
      have h2 := step r
      omega
  exact ⟨r,hr,he,by intro t ht; rw [he]; exact hp t ht⟩

theorem record_unique (h : Nat → Int) (a b : Nat)
    (ha : Record h a) (hb : Record h b) (he : h a = h b) : a = b := by
  apply Classical.byContradiction
  intro hn
  by_cases hab : a < b
  · have h1 := hb a hab; omega
  · have h1 := ha b (by omega); omega

-- Exact bijection between the k consecutive minimum levels and valid cuts.
theorem cycle_lemma (h : Nat → Int) (d k : Nat) (hd : 0 < d) (hk : 0 < k)
    (h0 : h 0 = 0) (hend : h d = -(k:Int))
    (step : ∀ t, h t - 1 ≤ h (t+1)) :
    ∃ f : Fin k → Fin d,
      (∀ i, Good h d k (f i).val) ∧
      (∀ i j, f i = f j → i = j) ∧
      (∀ r : Fin d, Good h d k r.val → ∃ i, f i = r) := by
  classical
  obtain ⟨M, hm⟩ := min_exists h d hd
  have hM : M + (k:Int) - 1 ≤ 0 := by
    have hb := hm.1 (d-1) (by omega)
    have hs := step (d-1)
    have he : d-1+1 = d := by omega
    rw [he, hend] at hs
    omega
  have hex : ∀ i : Fin k, ∃ r : Fin d, Good h d k r.val ∧ h r.val = M+i.val := by
    intro i
    obtain ⟨t,ht,he⟩ := hm.2
    have hl : M+(i.val:Int) ≤ 0 := by
      have hi := i.isLt
      omega
    obtain ⟨r,hr,hh,hrec⟩ := first_visit h (M+i.val) t h0 hl step (by omega)
    refine ⟨⟨r,by omega⟩, ?_, hh⟩
    apply (good_level h d k r M hk hm).2
    have hi := i.isLt
    exact ⟨by omega,hrec,by omega⟩
  let f : Fin k → Fin d := fun i => Classical.choose (hex i)
  have hf : ∀ i, Good h d k (f i).val ∧ h (f i).val = M+i.val :=
    fun i => Classical.choose_spec (hex i)
  refine ⟨f, fun i => (hf i).1, ?_, ?_⟩
  · intro i j he
    have hi := (hf i).2
    have hj := (hf j).2
    rw [he] at hi
    apply Fin.ext
    omega
  · intro r hr
    obtain ⟨hrd,hrec,hl⟩ := (good_level h d k r.val M hk hm).1 hr
    have hb := hm.1 r.val hrd
    let i : Fin k := ⟨(h r.val-M).toNat, by omega⟩
    refine ⟨i, ?_⟩
    apply Fin.ext
    have he := (hf i).2
    have hi : (i.val:Int) = h r.val-M := by dsimp [i]; omega
    have hfr := ((good_level h d k (f i).val M hk hm).1 (hf i).1).2.1
    exact record_unique h (f i).val r.val hfr hrec (by omega)

-- Primitive Dyck or the distinguished 01 block. Both have zero drift.
def PairStep (h : Nat → Int) : Prop :=
  ∀ i, h (i+1) = h i + 1 ∨ h (i+1) = h i - 1

def Primitive (h : Nat → Int) (a b : Nat) : Prop :=
  a < b ∧ h (2*b) = h (2*a) ∧
    ∀ t, 2*a < t → t < 2*b → h (2*a) < h t

def Special (h : Nat → Int) (a b : Nat) : Prop :=
  b = a+1 ∧ h (2*b) = h (2*a) ∧ h (2*a+1) = h (2*a)-1

theorem pair_parity (h : Nat → Int) (step : PairStep h) (i : Nat) :
    h (2*i) % 2 = h 0 % 2 := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h1 := step (2*i)
    have h2 := step (2*i+1)
    have e : 2*(i+1) = 2*i+1+1 := by omega
    rw [e]
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> omega

-- Every interval between successive minima at pair boundaries has exactly
-- the form needed by Lemma 3.3; its converse has no hidden even cuts.
theorem decode_pair (h : Nat → Int) (step : PairStep h) (a b : Nat)
    (hab : a < b) (he : h (2*b) = h (2*a))
    (hi : ∀ i, a < i → i < b → h (2*a) < h (2*i)) :
    Primitive h a b ∨ Special h a b := by
  rcases step (2*a) with hup | hdown
  · left
    refine ⟨hab,he,?_⟩
    intro t hta htb
    by_cases hev : t % 2 = 0
    · have e : 2*(t/2) = t := by omega
      have hh := hi (t/2) (by omega) (by omega)
      rwa [e] at hh
    · let i := t/2
      have et : 2*i+1 = t := by dsimp [i]; omega
      by_cases eq : i = a
      · have ht : t = 2*a+1 := by omega
        rw [ht]
        omega
      · have hia : a < i := by dsimp [i] at *; omega
        have hib : i < b := by dsimp [i] at *; omega
        have hh := hi i hia hib
        have hp1 := pair_parity h step i
        have hp2 := pair_parity h step a
        have hs := step (2*i)
        rw [et] at hs
        omega
  · right
    have eq : b = a+1 := by
      apply Classical.byContradiction
      intro hn
      have hh := hi (a+1) (by omega) (by omega)
      have hs := step (2*a+1)
      have e : 2*(a+1) = 2*a+1+1 := by omega
      rw [e] at hh
      omega
    exact ⟨eq,he,hdown⟩

theorem encode_pair (h : Nat → Int) (a b : Nat)
    (hh : Primitive h a b ∨ Special h a b) :
    a < b ∧ h (2*b) = h (2*a) ∧
      ∀ i, a < i → i < b → h (2*a) < h (2*i) := by
  rcases hh with ⟨hab,he,hp⟩ | ⟨he,hh,_⟩
  · exact ⟨hab,he,by intro i hia hib; exact hp (2*i) (by omega) (by omega)⟩
  · exact ⟨by omega,hh,by intro i hia hib; omega⟩

theorem pair_disjoint (h : Nat → Int) (a b : Nat)
    (hp : Primitive h a b) (hs : Special h a b) : False := by
  obtain ⟨hab,he,hp⟩ := hp
  obtain ⟨eq,he',hh⟩ := hs
  have h1 := hp (2*a+1) (by omega) (by omega)
  omega

-- Periodic height lift: every actual past minimum is a canonical forest cut.
def PastRecord (H : Int → Int) (r : Int) : Prop := ∀ t, t < r → H r < H t

def Drift (H : Int → Int) (d k : Nat) : Prop := ∀ t, H (t+d) = H t - k

theorem local_record_global (H : Int → Int) (d k : Nat) (hd : 0 < d)
    (hk : 0 < k) (per : Drift H d k) (r : Int)
    (loc : ∀ t : Int, r-d ≤ t → t < r → H r < H t) : PastRecord H r := by
  have aux : ∀ n : Nat, ∀ t : Int, r-t ≤ n → t < r → H r < H t := by
    intro n
    induction n with
    | zero => intro t ht hb; omega
    | succ n ih =>
      intro t ht hb
      by_cases hh : r-d ≤ t
      · exact loc t hh hb
      · have he := ih (t+d) (by omega) (by omega)
        rw [per t] at he
        omega
  intro t ht
  exact aux (r-t).toNat t (by omega) ht

theorem past_record_period (H : Int → Int) (d k : Nat)
    (per : Drift H d k) (r : Int) : PastRecord H (r+d) ↔ PastRecord H r := by
  constructor
  · intro hp t ht
    have he := hp (t+d) (by omega)
    rw [per r, per t] at he
    omega
  · intro hp t ht
    have he := hp (t-d) (by omega)
    have hp' := per (t-d)
    have eq : t-(d:Int)+d = t := by omega
    rw [eq] at hp'
    rw [per r]
    omega

theorem good_past_record (H : Int → Int) (d k r : Nat) (hd : 0 < d)
    (hk : 0 < k) (hr : r < d) (per : Drift H d k) :
    Good (fun i => H i) d k r ↔ PastRecord H r := by
  rw [good_split]
  constructor
  · rintro ⟨_,hrec,hlate⟩
    apply local_record_global H d k hd hk per r
    intro t ht hb
    by_cases hpos : 0 ≤ t
    · have hcast : ((t.toNat:Nat):Int) = t := by omega
      have he := hrec t.toNat (by omega)
      change H r < H (t.toNat : Int) at he
      rwa [hcast] at he
    · let u := (t+d).toNat
      have hu : (u:Int) = t+d := by dsimp [u]; omega
      have hp := per t
      by_cases he : u = r
      · rw [he] at hu
        rw [← hu] at hp
        omega
      · have hh := hlate u (by omega) (by omega)
        change H r - (k:Int) < H (u:Int) at hh
        rw [hu,hp] at hh
        omega
  · intro hp
    refine ⟨hr, ?_, ?_⟩
    · intro t ht
      exact hp t (by omega)
    · intro t ht htd
      have hh := hp ((t:Int)-d) (by omega)
      have hper := per ((t:Int)-d)
      have eq : (t:Int)-d+d = t := by omega
      rw [eq] at hper
      change H r - (k:Int) < H t
      omega

-- A tree code has height drop one and no earlier drop below its start.
def TreeBlock (H : Int → Int) (a b : Int) : Prop :=
  a < b ∧ H b = H a - 1 ∧ ∀ t, a ≤ t → t < b → H a ≤ H t

theorem next_record (H : Int → Int) (d k : Nat) (_hd : 0 < d) (hk : 0 < k)
    (per : Drift H d k) (step : ∀ t, H t - 1 ≤ H (t+1))
    (r : Int) (hr : PastRecord H r) :
    ∃ s, r < s ∧ s ≤ r+d ∧ PastRecord H s ∧ TreeBlock H r s ∧
      (∀ t, r < t → t < s → ¬ PastRecord H t) := by
  let h : Nat → Int := fun i => H (r+i)
  have he : h d ≤ H r-1 := by
    dsimp [h]
    rw [per r]
    omega
  obtain ⟨j,hjd,hjl,hprior⟩ := first_le h (H r-1) d ⟨d,by omega,he⟩
  have hj : 0 < j := by
    by_cases hh : j = 0
    · subst j; simp [h] at hjl; omega
    · omega
  let s : Int := r+j
  have hdrop : H s = H r-1 := by
    have hp := hprior (j-1) (by omega)
    have hs := step (r+(j-1:Nat))
    have eq : r+((j-1:Nat):Int)+1 = s := by dsimp [s]; omega
    rw [eq] at hs
    dsimp [h] at hp hjl
    dsimp [s]
    -- rewrite the step bound to the same endpoint expression
    change H (r+((j:Nat):Int)) = H r-1
    have es : s = r+j := rfl
    rw [es] at hs
    omega
  have hinside : ∀ t : Int, r ≤ t → t < s → H r ≤ H t := by
    intro t hrt hts
    let i := (t-r).toNat
    have hi : (i:Int) = t-r := by dsimp [i]; omega
    have hij : i < j := by dsimp [s] at hts; omega
    have hp := hprior i hij
    dsimp [h] at hp
    have eq : r+(i:Int) = t := by omega
    rw [eq] at hp
    omega
  refine ⟨s,by dsimp [s]; omega,by dsimp [s]; omega,?_,?_,?_⟩
  · intro t ht
    by_cases hh : t < r
    · have h1 := hr t hh
      omega
    · have h1 := hinside t (by omega) ht
      omega
  · exact ⟨by dsimp [s]; omega,hdrop,hinside⟩
  · intro t hrt hts hp
    have h1 := hp r hrt
    have h2 := hinside t (by omega) hts
    omega

theorem consecutive_records_tree (H : Int → Int) (d k : Nat)
    (hd : 0 < d) (hk : 0 < k) (per : Drift H d k)
    (step : ∀ t, H t - 1 ≤ H (t+1)) (r s : Int)
    (hr : PastRecord H r) (hs : PastRecord H s) (hrs : r < s)
    (con : ∀ t, r < t → t < s → ¬ PastRecord H t) : TreeBlock H r s := by
  obtain ⟨u,hru,_,hu,htree,hcon⟩ := next_record H d k hd hk per step r hr
  have eq : u = s := by
    by_cases h : u < s
    · exact False.elim (con u hru h hu)
    · by_cases h' : s < u
      · exact False.elim (hcon s hrs h' hs)
      · omega
  rwa [eq] at htree

-- Translate any cut by any whole number of periods.
theorem record_translate (H : Int → Int) (d k : Nat) (per : Drift H d k)
    (r q : Int) : PastRecord H (r+q*d) ↔ PastRecord H r := by
  have hn : ∀ n : Nat, ∀ t : Int, PastRecord H (t+(n:Int)*d) ↔ PastRecord H t := by
    intro n
    induction n with
    | zero => intro t; simp
    | succ n ih =>
      intro t
      have e : t+((n+1:Nat):Int)*d = t+(n:Int)*d+d := by
        simp [Int.add_mul, Int.add_assoc]
      rw [e, past_record_period H d k per, ih]
  by_cases hq : 0 ≤ q
  · have eq : (q.toNat:Int) = q := by omega
    simpa [eq] using hn q.toNat r
  · have eq : ((-q).toNat:Int) = -q := by omega
    have he := hn (-q).toNat (r+q*d)
    rw [eq] at he
    have e : r+q*d+(-q)*d = r := by rw [Int.neg_mul]; omega
    rwa [e, Iff.comm] at he

theorem record_coverage (H : Int → Int) (d k : Nat) (hd : 0 < d) (hk : 0 < k)
    (per : Drift H d k) (step : ∀ t, H t - 1 ≤ H (t+1)) (h0 : H 0 = 0) :
    ∀ t : Int, ∃ a b, PastRecord H a ∧ PastRecord H b ∧ a ≤ t ∧ t < b ∧
      (∀ u, a < u → u < b → ¬ PastRecord H u) ∧ TreeBlock H a b := by
  let h : Nat → Int := fun i => H i
  have he : h d = -(k:Int) := by
    dsimp [h]
    have hp := per 0
    simp [h0] at hp
    omega
  have hstep : ∀ t : Nat, h t - 1 ≤ h (t+1) := by
    intro t; simpa [h] using step (t:Int)
  obtain ⟨f,hf,_,_⟩ := cycle_lemma h d k hd hk h0 he hstep
  let r : Nat := (f ⟨0,hk⟩).val
  have hr : r < d := (f ⟨0,hk⟩).isLt
  have hrec : PastRecord H r := (good_past_record H d k r hd hk hr per).1 (hf ⟨0,hk⟩)
  intro t
  let q : Int := (t-r)/d
  let u : Int := r+q*d
  have hu : PastRecord H u := (record_translate H d k per r q).2 hrec
  have hdpos : 0 < (d:Int) := by omega
  have hm0 := Int.emod_nonneg (t-r) (by omega : (d:Int) ≠ 0)
  have hml := Int.emod_lt_of_pos (t-r) hdpos
  have hm := Int.emod_add_ediv_mul (t-r) (d:Int)
  have hud : u ≤ t ∧ t < u+d := by dsimp [u,q]; omega
  -- Choose the greatest record no later than t, using bounded first search
  -- from t backwards. There is at least the record u in the preceding period.
  classical
  have hex : ∃ n : Nat, PastRecord H (t-n) := ⟨(t-u).toNat, by
    have e : t-((t-u).toNat:Int) = u := by omega
    rw [e]; exact hu⟩
  let p : Nat → Int := fun n => if PastRecord H (t-n) then 0 else 1
  obtain ⟨n,hn⟩ := hex
  have hp0 : p n ≤ 0 := by simp [p,hn]
  obtain ⟨j,_,hj,hprior⟩ := first_le p 0 n ⟨n,by omega,hp0⟩
  let a : Int := t-j
  have ha : PastRecord H a := by
    by_cases hbad : PastRecord H (t-(j:Int))
    · exact hbad
    · simp [p,hbad] at hj
  obtain ⟨b,hab,_,hb,htr,hcon⟩ := next_record H d k hd hk per step a ha
  have htb : t < b := by
    by_cases hbad : b ≤ t
    · let i := (t-b).toNat
      have hi : (i:Int) = t-b := by dsimp [i]; omega
      have hij : i < j := by dsimp [a] at hab; omega
      have eq : t-(i:Int) = b := by omega
      have hbad' := hprior i hij
      simp [p,eq,hb] at hbad'
    · omega
  exact ⟨a,b,ha,hb,by dsimp [a]; omega,htb,hcon,htr⟩

-- Strict descent follows from one-unit tree-block drops, rather than being
-- an extra premise about the cuts.
theorem desc_of_cover (H : Int → Int) (C : Int → Prop)
    (cover : ∀ t, ∃ a b, C a ∧ C b ∧ a ≤ t ∧ t < b ∧
      (∀ u, a < u → u < b → ¬ C u) ∧ TreeBlock H a b) :
    ∀ a b, C a → C b → a < b → H b < H a := by
  have aux : ∀ n : Nat, ∀ a b, C a → C b → a < b → b-a ≤ n → H b < H a := by
    intro n
    induction n with
    | zero => intro a b ha hb hab hn; omega
    | succ n ih =>
      intro a b ha hb hab hn
      obtain ⟨u,v,hu,hv,hua,hav,hcon,htr⟩ := cover a
      have eq : u = a := by
        by_cases h : u < a
        · exact False.elim (hcon a h hav ha)
        · omega
      subst u
      have hvb : v ≤ b := by
        by_cases h : b < v
        · exact False.elim (hcon b hab h hb)
        · omega
      have hdrop := htr.2.1
      by_cases e : v = b
      · subst v; omega
      · have hh := ih v b hv hb (by omega) (by omega)
        omega
  intro a b ha hb hab
  exact aux (b-a).toNat a b ha hb hab (by omega)

-- Any code concatenation with strictly descending cut heights and covering
-- the entire lift has exactly the canonical record cuts. No quotient by
-- rotations is implicit in this statement.
theorem forest_inverse (H : Int → Int) (C : Int → Prop)
    (cover : ∀ t, ∃ a b, C a ∧ C b ∧ a ≤ t ∧ t < b ∧
      (∀ u, a < u → u < b → ¬ C u) ∧ TreeBlock H a b) :
    ∀ r, C r ↔ PastRecord H r := by
  intro r
  constructor
  · intro hc t ht
    obtain ⟨a,b,ha,hb,hat,htb,hcon,htree⟩ := cover t
    have hbr : b ≤ r := by
      by_cases h : r < b
      · exact False.elim (hcon r (by omega) h hc)
      · omega
    have har : a < r := by omega
    have h1 := desc_of_cover H C cover a r ha hc har
    have h2 := htree.2.2 t hat htb
    omega
  · intro hr
    obtain ⟨a,b,ha,hb,har,hrb,_,htree⟩ := cover r
    by_cases eq : a = r
    · rwa [eq] at ha
    · have h1 := hr a (by omega)
      have h2 := htree.2.2 r har hrb
      omega

#print axioms local_record_global
#print axioms past_record_period
#print axioms good_past_record
#print axioms next_record
#print axioms consecutive_records_tree
#print axioms record_translate
#print axioms record_coverage
#print axioms desc_of_cover
#print axioms forest_inverse

#print axioms min_exists
#print axioms good_split
#print axioms good_level
#print axioms first_le
#print axioms first_visit
#print axioms record_unique
#print axioms cycle_lemma
#print axioms pair_parity
#print axioms decode_pair
#print axioms encode_pair
#print axioms pair_disjoint

end CyclicCut7
