import Std
namespace Uncapped98

-- All functions are prefix counts on 0,...,n; arbitrary values beyond n
-- are irrelevant. Paths have exactly r unit increments.
def Path (s : Nat → Nat) (n r : Nat) : Prop :=
  s 0 = 0 ∧ s n = r ∧ ∀ t, t < n → s t ≤ s (t+1) ∧ s (t+1) ≤ s t+1

def LEP (s p : Nat → Nat) (n : Nat) : Prop := ∀ t, t ≤ n → s t ≤ p t

def Allowed (s : Nat → Nat) (n : Nat) : Prop := ∃ t, t ≤ n ∧ 3*s t > t

def High (s u : Nat → Nat) (n : Nat) : Prop :=
  (∀ t, t ≤ n → t < 2*u t+s t) ∧ ∃ t, t ≤ n ∧ u t ≤ s t

def Pair (s p : Nat → Nat) (n : Nat) : Prop := ∀ t, t ≤ n → 2*s t+p t ≤ t

def Match (s p q : Nat → Nat) (n : Nat) : Prop := ∀ t, t < n → s (t+1)+p (t+1)+q (t+1) ≤ s t+p t+q t+1

theorem path_le_time {s : Nat → Nat} {n r : Nat} (h : Path s n r) :
    ∀ t, t ≤ n → s t ≤ t := by
  intro t
  induction t with
  | zero => simp [h.1]
  | succ t ih =>
    intro ht
    have hs := h.2.2 t (by omega)
    have hp := ih (by omega)
    omega

theorem path_monotone {s : Nat → Nat} {n r : Nat} (h : Path s n r) :
    ∀ a b, a ≤ b → b ≤ n → s a ≤ s b := by
  intro a b hab
  induction b with
  | zero =>
    intro _
    have he : a=0 := by omega
    simp [he]
  | succ b ih =>
    intro hn
    by_cases he : a=b+1
    · simp [he]
    · have h0 := ih (by omega) (by omega)
      have h1 := (h.2.2 b (by omega)).1
      omega

theorem path_le_rank {s : Nat → Nat} {n r : Nat} (h : Path s n r) (t : Nat) (ht : t≤n) : s t≤r := by
  rw [← h.2.1]
  exact path_monotone h t n ht (by omega)

theorem allowed_mono {s p : Nat → Nat} {n : Nat} (h : LEP s p n) (ha : Allowed s n) : Allowed p n := by
  obtain ⟨t,ht,hs⟩ := ha
  exact ⟨t,ht,by have := h t ht; omega⟩

theorem high_mono {s p u : Nat → Nat} {n : Nat} (h : LEP s p n) (ha : High s u n) : High p u n := by
  refine ⟨?_,?_⟩
  · intro t ht; have := h t ht; have := ha.1 t ht; omega
  · obtain ⟨t,ht,hs⟩ := ha.2
    exact ⟨t,ht,by have := h t ht; omega⟩

theorem high_allowed {s u : Nat → Nat} {n : Nat} (hu : ∀ t, t≤n → t<3*u t) (h : High s u n) : Allowed s n := by
  obtain ⟨t,ht,hs⟩ := h.2
  exact ⟨t,ht,by have := hu t ht; omega⟩

theorem high_pair_impossible {s p u : Nat → Nat} {n : Nat} (hs : High s u n) (hp : High p u n) (h : Pair s p n) : False := by
  obtain ⟨t,ht,hst⟩ := hs.2
  have := hp.1 t ht
  have := h t ht
  omega

-- F(s) is the largest path p satisfying Pair p s.
def F (s : Nat → Nat) (r t : Nat) : Nat := min r ((t-s t)/2)

theorem F_path {s : Nat → Nat} {r : Nat} (h : Path s (3*r+1) r) : Path (F s r) (3*r+1) r := by
  refine ⟨by simp [F,h.1],?_,?_⟩
  · unfold F; rw [h.2.1]; omega
  · intro t ht
    have hs := h.2.2 t ht
    have hb := path_le_time h t (by omega)
    have hc := path_le_time h (t+1) (by omega)
    simp only [F]
    omega

theorem F_pair {s : Nat → Nat} {n r : Nat} (h : Path s n r) : Pair (F s r) s n := by
  intro t ht
  have hb := path_le_time h t ht
  simp [F]; omega

theorem F_max {s p : Nat → Nat} {n r : Nat} (hp : Path p n r) (h : Pair p s n) : LEP p (F s r) n := by
  intro t ht
  have h0 := h t ht
  have h1 := path_le_rank hp t ht
  simp [F]; omega

theorem F_antitone {s p : Nat → Nat} {n r : Nat} (h : LEP s p n) : LEP (F p r) (F s r) n := by
  intro t ht
  have := h t ht
  simp [F]; omega

-- G exists iff no cap is negative. Suffix minima are computed over a
-- finite interval [t,t+k]. Nat subtraction is exact under Gvalid.
def Gvalid (s : Nat → Nat) (n : Nat) : Prop := ∀ t, t≤n → 2*s t≤t

def suffixMin (c : Nat → Nat) (t : Nat) : Nat → Nat
  | 0 => c t
  | k+1 => min (c t) (suffixMin c (t+1) k)

theorem le_suffixMin_iff (c : Nat → Nat) (t k a : Nat) :
    a ≤ suffixMin c t k ↔ ∀ j, j≤k → a≤c (t+j) := by
  induction k generalizing t with
  | zero => simp [suffixMin]
  | succ k ih =>
    rw [suffixMin, Nat.le_min, ih]
    constructor
    · rintro ⟨h0,h1⟩ j hj
      cases j with
      | zero => simpa using h0
      | succ j => have := h1 j (by omega); simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using this
    · intro h
      refine ⟨by simpa using h 0 (by omega),?_⟩
      intro j hj
      have := h (j+1) (by omega)
      simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using this

theorem suffixMin_le_start (c : Nat → Nat) (t k : Nat) : suffixMin c t k≤c t := by
  have h := (le_suffixMin_iff c t k (suffixMin c t k)).mp (Nat.le_refl _) 0 (by omega)
  simpa using h

def cap (s : Nat → Nat) (t : Nat) : Nat := t-2*s t

def G (s : Nat → Nat) (n r t : Nat) : Nat := min r (suffixMin (cap s) t (n-t))

theorem G_pair {s : Nat → Nat} {n r : Nat} (h : Gvalid s n) : Pair s (G s n r) n := by
  intro t ht
  have h0 := h t ht
  have h1 := suffixMin_le_start (cap s) t (n-t)
  have h2 : G s n r t ≤ cap s t := Nat.le_trans (Nat.min_le_right _ _) h1
  unfold cap at h2
  omega

theorem G_required {s p : Nat → Nat} {n : Nat} (h : Pair s p n) : Gvalid s n := by
  intro t ht; have := h t ht; omega

theorem G_max {s p : Nat → Nat} {n r : Nat} (hp : Path p n r) (h : Pair s p n) : LEP p (G s n r) n := by
  intro t ht
  have hr := path_le_rank hp t ht
  have hm : p t≤suffixMin (cap s) t (n-t) := by
    apply (le_suffixMin_iff _ _ _ _).mpr
    intro j hj
    have h1 := path_monotone hp t (t+j) (by omega) (by omega)
    have h2 := h (t+j) (by omega)
    unfold cap
    omega
  simp [G]; omega

theorem G_path {s : Nat → Nat} {r : Nat} (h : Path s (3*r+1) r) : Path (G s (3*r+1) r) (3*r+1) r := by
  refine ⟨?_,?_,?_⟩
  · have h0 := suffixMin_le_start (cap s) 0 (3*r+1-0)
    simp [cap,h.1] at h0
    simp [G,h0]
  · simp [G,suffixMin,cap,h.2.1]; omega
  · intro t ht
    have hk : 3*r+1-t=(3*r+1-(t+1))+1 := by omega
    have hs := (h.2.2 t ht).1
    have hc : cap s (t+1)≤cap s t+1 := by unfold cap; omega
    have hl := suffixMin_le_start (cap s) (t+1) (3*r+1-(t+1))
    unfold G
    rw [hk,suffixMin]
    omega

theorem G_antitone {s p : Nat → Nat} {n r : Nat} (h : LEP s p n) : LEP (G p n r) (G s n r) n := by
  intro t ht
  have h0 : suffixMin (cap p) t (n-t)≤suffixMin (cap s) t (n-t) := by
    apply (le_suffixMin_iff _ _ _ _).mpr
    intro j hj
    have h1 := (le_suffixMin_iff (cap p) t (n-t) (suffixMin (cap p) t (n-t))).mp (Nat.le_refl _) j hj
    have h2 := h (t+j) (by omega)
    unfold cap at *
    omega
  simp [G]; omega

theorem Gvalid_antitone {s p : Nat → Nat} {n : Nat} (h : LEP s p n) (hp : Gvalid p n) : Gvalid s n := by
  intro t ht; have := hp t ht; have := h t ht; omega

-- Absent G has no High flag. The three type flags are isotone:
-- High(s), not High(F(s)), and not (Gvalid(s) and High(G(s))).
def GH (s u : Nat → Nat) (n r : Nat) : Prop := Gvalid s n ∧ High (G s n r) u n

theorem flags_mono {s p u : Nat → Nat} {n r : Nat} (h : LEP s p n) :
    (High s u n → High p u n) ∧
    (¬High (F s r) u n → ¬High (F p r) u n) ∧
    (¬GH s u n r → ¬GH p u n r) := by
  refine ⟨high_mono h,?_,?_⟩
  · intro hn hp; exact hn (high_mono (F_antitone h) hp)
  · rintro hn ⟨hv,hh⟩; exact hn ⟨Gvalid_antitone h hv,high_mono (G_antitone h) hh⟩

-- A general compressed quotient: X is scaled full-type weight, Y the
-- scaled coarse matching cap, both monotone/checked on the actual types.
-- X and Y are presented as functions of paths; the finite automaton supplies
-- the assumptions by enumerating their types. No cap at 2D/3 is imposed.
noncomputable def W (X : (Nat → Nat) → Nat) (n : Nat) (s : Nat → Nat) : Nat := by
  classical
  exact if Allowed s n then X s else 0

theorem quotient_feasible {r D : Nat} (X Y : (Nat → Nat) → Nat)
    (box : ∀ s, Path s (3*r+1) r → X s≤D)
    (mono : ∀ s p, Path s (3*r+1) r → Path p (3*r+1) r → LEP s p (3*r+1) → X s≤X p)
    (capY : ∀ s, Path s (3*r+1) r → Allowed s (3*r+1) → X s≤Y s)
    (frow : ∀ s, Path s (3*r+1) r → Allowed s (3*r+1) → Allowed (F s r) (3*r+1) → X s+X (F s r)≤D)
    (_grow : ∀ s, Path s (3*r+1) r → Allowed s (3*r+1) → Gvalid s (3*r+1) → Allowed (G s (3*r+1) r) (3*r+1) → X s+X (G s (3*r+1) r)≤D)
    (mrow : ∀ s p q, Path s (3*r+1) r → Path p (3*r+1) r → Path q (3*r+1) r → Allowed s (3*r+1) → Allowed p (3*r+1) → Allowed q (3*r+1) → Match s p q (3*r+1) → Y s+Y p+Y q≤2*D) :
    (∀ s, Path s (3*r+1) r → W X (3*r+1) s≤D) ∧
    (∀ s p, Path s (3*r+1) r → Path p (3*r+1) r → LEP s p (3*r+1) → W X (3*r+1) s≤W X (3*r+1) p) ∧
    (∀ s, ¬Allowed s (3*r+1) → W X (3*r+1) s=0) ∧
    (∀ s p q, Path s (3*r+1) r → Path p (3*r+1) r → Path q (3*r+1) r → Match s p q (3*r+1) → W X (3*r+1) s+W X (3*r+1) p+W X (3*r+1) q≤2*D) ∧
    (∀ s p, Path s (3*r+1) r → Path p (3*r+1) r → Pair s p (3*r+1) → W X (3*r+1) s+W X (3*r+1) p≤D) := by
  classical
  have wb : ∀ s, Path s (3*r+1) r → W X (3*r+1) s≤D := by
    intro s hs; by_cases ha : Allowed s (3*r+1) <;> simp [W,ha,box s hs]
  refine ⟨wb,?_,?_,?_,?_⟩
  · intro s p hs hp hsp
    by_cases ha : Allowed s (3*r+1)
    · simp [W,ha,allowed_mono hsp ha,mono s p hs hp hsp]
    · simp [W,ha]
  · intro s ha; simp [W,ha]
  · intro s p q hs hp hq hm
    have bs := wb s hs; have bp := wb p hp; have bq := wb q hq
    by_cases as : Allowed s (3*r+1) <;> by_cases ap : Allowed p (3*r+1) <;> by_cases aq : Allowed q (3*r+1)
    · have cs := capY s hs as; have cp := capY p hp ap; have cq := capY q hq aq
      have hh := mrow s p q hs hp hq as ap aq hm
      simp [W,as,ap,aq]; omega
    all_goals simp [W,as,ap,aq] at * <;> omega
  · intro s p hs hp hpair
    have bs := wb s hs; have bp := wb p hp
    by_cases as : Allowed s (3*r+1) <;> by_cases ap : Allowed p (3*r+1)
    · have h := F_max hs hpair
      have af := allowed_mono h as
      have b := mono s (F p r) hs (F_path hp) h
      have hrow := frow p hp ap af
      simp [W,as,ap]; omega
    all_goals simp [W,as,ap] at * <;> omega

#print axioms F_path
#print axioms F_pair
#print axioms F_max
#print axioms G_path
#print axioms G_pair
#print axioms G_max
#print axioms flags_mono
#print axioms quotient_feasible
end Uncapped98

namespace Uncapped98
-- Actual source domain: sorted r-subsets of [0,n).
def Edge (e : List Nat) (n r : Nat) : Prop :=
  e.length=r ∧ e.Pairwise (· < ·) ∧ ∀ x∈e, x<n

def pref (e : List Nat) (t : Nat) : Nat := e.countP (fun x => decide (x<t))
def atPos (e : List Nat) (t : Nat) : Nat := e.countP (fun x => decide (x=t))
def disjoint (a b : List Nat) : Prop := ∀ x∈a, x∉b

def dominates : List Nat → List Nat → Prop
  | [], [] => True
  | x::xs, y::ys => y≤x ∧ dominates xs ys
  | _, _ => False

def tau (r : Nat) := (List.range r).map (fun i => 3*i+2)

theorem edge_nodup {e : List Nat} {n r : Nat} (h : Edge e n r) : e.Nodup := by
  exact h.2.1.imp (fun h => Nat.ne_of_lt h)

theorem pref_step (e : List Nat) (t : Nat) : pref e (t+1)=pref e t+atPos e t := by
  induction e with
  | nil => simp [pref,atPos]
  | cons x e ih =>
    by_cases hlt : x<t <;> by_cases heq : x=t
    all_goals
      have hx : x<t+1 ↔ x<t ∨ x=t := by omega
      simp [pref,atPos,hx,hlt,heq] at * <;> omega

theorem atPos_le_one {e : List Nat} (hn : e.Nodup) (t : Nat) : atPos e t≤1 := by
  induction e with
  | nil => simp [atPos]
  | cons x e ih =>
    have ht := ih (List.nodup_cons.mp hn).2
    by_cases hx : x=t
    · have hnot : t∉e := by simpa [hx] using (List.nodup_cons.mp hn).1
      have hz : atPos e t=0 := by
        unfold atPos
        apply List.countP_eq_zero.mpr
        intro y hy
        have hyne : y≠t := fun h => hnot (h ▸ hy)
        simp [hyne]
      simp [atPos,hx] at *; omega
    · simp [atPos,hx] at *; omega

theorem pref_path {e : List Nat} {n r : Nat} (h : Edge e n r) : Path (pref e) n r := by
  refine ⟨?_,?_,?_⟩
  · simp [pref]
  · unfold pref
    rw [show e.countP (fun x => decide (x<n))=e.length from List.countP_eq_length.mpr (by intro x hx; simp [h.2.2 x hx])]
    exact h.1
  · intro t _
    have hs := pref_step e t
    have hb := atPos_le_one (edge_nodup h) t
    omega

theorem pref_dom {e a : List Nat} (h : dominates e a) (n : Nat) : LEP (pref e) (pref a) n := by
  intro t _
  induction e generalizing a with
  | nil => simp [pref]
  | cons x xs ih =>
    cases a with
    | nil => simp [dominates] at h
    | cons y ys =>
      have hb := h.1
      have ht := ih h.2
      simp only [pref,List.countP_cons] at *
      by_cases hx : x<t <;> by_cases hy : y<t <;> simp [hx,hy] <;> omega

theorem tau_pref (r t : Nat) : 3*pref (tau r) t≤t := by
  induction r with
  | zero => simp [tau,pref]
  | succ r ih =>
    simp only [tau,List.range_succ,List.map_append,List.map_cons,List.map_nil,pref,List.countP_append,List.countP_cons,List.countP_nil]
    by_cases h : 3*r+2<t
    · have hlen : ((List.range r).map (fun i => 3*i+2)).countP (fun x => decide (x<t))≤r := by
        simpa using List.countP_le_length (l := (List.range r).map (fun i => 3*i+2)) (p := fun x => decide (x<t))
      simp only [h,decide_true,ite_true,Nat.zero_add]; omega
    · simp only [h,decide_false,Bool.false_eq_true,ite_false,Nat.add_zero]; simpa [tau,pref] using ih

theorem threshold {e : List Nat} {n r : Nat} (h : dominates e (tau r)) : ¬Allowed (pref e) n := by
  rintro ⟨t,ht,ha⟩
  have hm := pref_dom h n t ht
  have hb := tau_pref r t
  omega

theorem nodup_append {a b : List Nat} (ha : a.Nodup) (hb : b.Nodup) (hd : disjoint a b) : (a++b).Nodup := by
  rw [List.nodup_append]
  exact ⟨ha,hb,fun x hx y hy he => hd x hx (he ▸ hy)⟩

theorem triple_nodup {a b c : List Nat} (ha : a.Nodup) (hb : b.Nodup) (hc : c.Nodup)
    (hab : disjoint a b) (hac : disjoint a c) (hbc : disjoint b c) : ((a++b)++c).Nodup := by
  apply nodup_append (nodup_append ha hb hab) hc
  intro x hx
  rcases List.mem_append.mp hx with hx | hx
  · exact hac x hx
  · exact hbc x hx

theorem pref_bound {a : List Nat} (ha : a.Nodup) (t : Nat) : pref a t≤t := by
  rw [pref,List.countP_eq_length_filter]
  have hn := ha.sublist (List.filter_sublist (p := fun x => decide (x<t)) (l := a))
  have hs : a.filter (fun x => decide (x<t)) ⊆ List.range t := by
    intro x hx
    exact List.mem_range.mpr (of_decide_eq_true (List.mem_filter.mp hx).2)
  simpa using hn.length_le_of_subset hs

theorem match_transfer {a b c : List Nat} {n r : Nat} (ha : Edge a n r) (hb : Edge b n r) (hc : Edge c n r)
    (hab : disjoint a b) (hac : disjoint a c) (hbc : disjoint b c) : Match (pref a) (pref b) (pref c) n := by
  intro t _
  have hn := triple_nodup (edge_nodup ha) (edge_nodup hb) (edge_nodup hc) hab hac hbc
  have h := atPos_le_one hn t
  simp only [atPos,List.countP_append] at h
  have h1 := pref_step a t
  have h2 := pref_step b t
  have h3 := pref_step c t
  simp only [atPos] at *
  omega

theorem pair_transfer {e a b c : List Nat} {n r : Nat} (ha : Edge a n r) (hb : Edge b n r) (hc : Edge c n r)
    (hab : disjoint a b) (hac : disjoint a c) (hbc : disjoint b c)
    (hea : dominates e a) (heb : dominates e b) : Pair (pref e) (pref c) n := by
  intro t ht
  have h1 := pref_dom hea n t ht
  have h2 := pref_dom heb n t ht
  have h3 := pref_bound (triple_nodup (edge_nodup ha) (edge_nodup hb) (edge_nodup hc) hab hac hbc) t
  simp only [pref,List.countP_append] at h3
  simp only [pref] at *
  omega

-- The literal box, shift, threshold, matching, pair rows, scaled by D.
def Feasible (w : List Nat → Nat) (n r D : Nat) : Prop :=
  (∀ e, Edge e n r → w e≤D) ∧
  (∀ e a, Edge e n r → Edge a n r → dominates e a → w e≤w a) ∧
  (∀ e, Edge e n r → dominates e (tau r) → w e=0) ∧
  (∀ a b c, Edge a n r → Edge b n r → Edge c n r → disjoint a b → disjoint a c → disjoint b c → w a+w b+w c≤2*D) ∧
  (∀ e a b c, Edge e n r → Edge a n r → Edge b n r → Edge c n r → disjoint a b → disjoint a c → disjoint b c → dominates e a → dominates e b → w e+w c≤D)

theorem literal_transfer {n r D : Nat} (w : (Nat → Nat) → Nat)
    (box : ∀ s, Path s n r → w s≤D)
    (mono : ∀ s p, Path s n r → Path p n r → LEP s p n → w s≤w p)
    (thresh : ∀ s, ¬Allowed s n → w s=0)
    (matching : ∀ s p q, Path s n r → Path p n r → Path q n r → Match s p q n → w s+w p+w q≤2*D)
    (pair : ∀ s p, Path s n r → Path p n r → Pair s p n → w s+w p≤D) :
    Feasible (fun e => w (pref e)) n r D := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro e he; exact box _ (pref_path he)
  · intro e a he ha h; exact mono _ _ (pref_path he) (pref_path ha) (pref_dom h n)
  · intro e _ h; exact thresh _ (threshold h)
  · intro a b c ha hb hc hab hac hbc
    exact matching _ _ _ (pref_path ha) (pref_path hb) (pref_path hc) (match_transfer ha hb hc hab hac hbc)
  · intro e a b c he ha hb hc hab hac hbc hea heb
    exact pair _ _ (pref_path he) (pref_path hc) (pair_transfer ha hb hc hab hac hbc hea heb)

-- Arithmetic only: the counts are independently produced by the finite automaton.
theorem rank32_gap : 3*24522981494644529702538117 < (73635409461905058292753715 : Nat) := by decide +kernel
#print axioms pref_path
#print axioms pref_dom
#print axioms threshold
#print axioms match_transfer
#print axioms pair_transfer
#print axioms literal_transfer
#print axioms rank32_gap
end Uncapped98
