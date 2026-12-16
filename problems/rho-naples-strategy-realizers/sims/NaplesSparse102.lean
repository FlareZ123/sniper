import Std

namespace NaplesSparse102

/-- Forward parking is the least free spot at or above the preference. -/
def Fwd (H : Nat → Prop) (a p : Nat) : Prop :=
  H p ∧ a ≤ p ∧ ∀ z, H z → a ≤ z → p ≤ z

def Drop (H : Nat → Prop) (p : Nat) : Nat → Prop := fun z => H z ∧ z ≠ p

theorem fwd_unique {H : Nat → Prop} {a p q : Nat}
    (hp : Fwd H a p) (hq : Fwd H a q) : p=q :=
  Nat.le_antisymm (hp.2.2 q hq.1 hq.2.1) (hq.2.2 p hp.1 hp.2.1)

/-- Adjacent forward-only arrivals commute at the level of free sets. -/
theorem fwd_commute {H : Nat → Prop} {a b x y u v : Nat}
    (hab : a≤b) (hx : Fwd H a x) (hy : Fwd H b y)
    (hu : Fwd (Drop H x) b u) (hv : Fwd (Drop H y) a v) :
    Drop (Drop H x) u = Drop (Drop H y) v := by
  have hxy : x≤y := hx.2.2 y hy.1 (Nat.le_trans hab hy.2.1)
  by_cases he : x=y
  · subst y
    have hb : b≤v := by
      by_cases hlt : v<b
      · have hxv := hx.2.2 v hv.1.1 hv.2.1
        have hbx := hy.2.1
        omega
      · omega
    have hvu : v≤u := hv.2.2 u hu.1 (Nat.le_trans hab hu.2.1)
    have huv : u≤v := hu.2.2 v hv.1 hb
    have huv' : u=v := Nat.le_antisymm huv hvu
    rw [huv']
  · have hxb : x<b := by
      by_cases h : b≤x
      · have hyx := hy.2.2 x hx.1 h
        omega
      · omega
    have huy : u=y := fwd_unique hu ⟨⟨hy.1,Ne.symm he⟩,hy.2.1,fun z hz h => hy.2.2 z hz.1 h⟩
    have hvx : v=x := fwd_unique hv ⟨⟨hx.1,he⟩,hx.2.1,fun z hz h => hx.2.2 z hz.1 h⟩
    rw [huy,hvx]
    funext z
    apply propext
    unfold Drop
    constructor <;> intro hz
    · exact ⟨⟨hz.1.1,hz.2⟩,hz.1.2⟩
    · exact ⟨⟨hz.1.1,hz.2⟩,hz.1.2⟩

/-- Literal two-sided search: first greatest eligible free <=a, else least
    free >=a (no eligible free at a in the second case). -/
def Back (H : Nat → Prop) (a r p : Nat) : Prop :=
  H p ∧ p≤a ∧ a-p≤r ∧ ∀ z, H z → z≤a → a-z≤r → z≤p

def Naples (H : Nat → Prop) (a r p : Nat) : Prop :=
  Back H a r p ∨ ((∀ z, H z → z≤a → r<a-z) ∧ Fwd H a p)

/-- Replacement of preference by the greatest eligible predecessor (if
    present) gives exactly the original parking destination under Fwd. -/
theorem replace_preference {H : Nat → Prop} {a r p : Nat}
    (hp : Naples H a r p) : Fwd H (min a p) p := by
  rcases hp with hb | hf
  · rw [Nat.min_eq_right hb.2.1]
    exact ⟨hb.1,Nat.le_refl _,fun _ _ h => h⟩
  · rw [Nat.min_eq_left hf.2.2.1]
    exact hf.2

/-- The selected predecessor is computed independently of any parking
    outcome.  Zero denotes that there is no predecessor on the positive ray. -/
def pickB (a r h : Nat) : Nat := if 0<h ∧ a-h≤r then h else a

theorem predecessor_replacement {H : Nat → Prop} {a r h p : Nat}
    (hha : h≤a) (hmax : ∀ z, H z → z≤a → z≤h)
    (hmem : h=0 ∨ H h) (hzero : ¬ H 0)
    (hp : Naples H a r p) : Fwd H (pickB a r h) p := by
  rcases hp with hb | hf
  · have hph := hmax p hb.1 hb.2.1
    have hp0 : 0<p := by
      by_cases he : p=0
      · subst p; exact False.elim (hzero hb.1)
      · omega
    have hh0 : 0<h := by omega
    have hhH : H h := by
      rcases hmem with he | he
      · omega
      · exact he
    have hhr : a-h≤r := by have := hb.2.2.1; omega
    have hhp := hb.2.2.2 h hhH hha hhr
    have he : h=p := by omega
    have hc : 0<h ∧ a-h≤r := ⟨hh0,hhr⟩
    unfold pickB
    rw [if_pos hc, he]
    exact ⟨hb.1,Nat.le_refl _,fun _ _ hz => hz⟩
  · have hn : ¬ (0<h ∧ a-h≤r) := by
      intro hpos
      have hhH : H h := by
        rcases hmem with he | he
        · omega
        · exact he
      have hbad := hf.1 h hhH hha
      omega
    simp only [pickB,if_neg hn]
    exact hf.2

/-- A positive first argmin of the cumulative deficit is the last strict
    record low, with zero used as the no-predecessor sentinel. -/
def Record (D : Nat → Int) (t : Nat) : Prop :=
  0<t ∧ ∀ s, s<t → D t < D s

theorem first_argmin_last_record {D : Nat → Int} {a h : Nat}
    (_hha : h≤a) (hmin : ∀ t, t≤a → D h≤D t)
    (hfirst : ∀ t, t<h → D h<D t) :
    (h=0 ∨ Record D h) ∧ ∀ t, t≤a → Record D t → t≤h := by
  constructor
  · by_cases he : h=0
    · exact Or.inl he
    · exact Or.inr ⟨by omega,hfirst⟩
  · intro t hta ht
    by_cases hle : t≤h
    · exact hle
    · have hlt : h<t := by omega
      have hh := ht.2 h hlt
      have hm := hmin t hta
      omega

/-- Queue recurrence, reflected at the running minimum of deficit. -/
theorem queue_step (d m : Int) (c : Nat) :
    max 0 (d-m+(c:Int)-1) = d+(c:Int)-1-min m (d+(c:Int)-1) := by
  omega

theorem free_step_iff_record (d m : Int) (c : Nat) (hm : m≤d) :
    d-m+(c:Int)=0 ↔ d+(c:Int)-1<m := by omega

/-- Cumulative deficit, running minimum, and queue, each scanned over
    the multiplicity list. No assumption of success at the street end. -/
def scanD : Int → List Nat → Int
  | d, [] => d
  | d, c::cs => scanD (d+(c:Int)-1) cs

def scanM : Int → Int → List Nat → Int
  | _, m, [] => m
  | d, m, c::cs => scanM (d+(c:Int)-1) (min m (d+(c:Int)-1)) cs

def scanQ : Int → List Nat → Int
  | q, [] => q
  | q, c::cs => scanQ (max 0 (q+(c:Int)-1)) cs

theorem scan_reflection (d m : Int) (cs : List Nat) :
    scanQ (d-m) cs = scanD d cs - scanM d m cs := by
  induction cs generalizing d m with
  | nil => rfl
  | cons c cs ih =>
    rw [scanQ,scanD,scanM,queue_step]
    exact ih _ _

theorem scan_success_iff (d m : Int) (cs : List Nat) :
    scanQ (d-m) cs=0 ↔ scanD d cs=scanM d m cs := by
  rw [scan_reflection]
  omega

/-- Backward movement b<=a adds one to the cumulative deficit exactly
    on the half-open interval [b,a). -/
def Cover (b a t : Nat) : Int := if b≤t ∧ t<a then 1 else 0

def PrefixIndicator (a t : Nat) : Int := if a≤t then 1 else 0

theorem preference_correction (b a t : Nat) (hba : b≤a) :
    PrefixIndicator b t - PrefixIndicator a t = Cover b a t := by
  unfold PrefixIndicator Cover
  split <;> split <;> split <;> omega

theorem one_interval_criterion (D : Nat → Int) (n b a : Nat) :
    (∀ t, t≤n → 0≤D t+Cover b a t) ↔
    (∀ t, t≤n → -1≤D t) ∧
    (∀ t, t≤n → D t<0 → b≤t ∧ t<a) := by
  constructor
  · intro h
    constructor
    · intro t ht
      have h' := h t ht
      unfold Cover at h'
      split at h' <;> omega
    · intro t ht hn
      have h' := h t ht
      unfold Cover at h'
      split at h'
      · assumption
      · omega
  · rintro ⟨h1,h2⟩ t ht
    have h' := h1 t ht
    unfold Cover
    split
    · omega
    · rename_i hn
      by_cases hd : D t<0
      · exact False.elim (hn (h2 t ht hd))
      · omega

theorem two_interval_criterion (D : Nat → Int) (n b a e f : Nat) :
    (∀ t, t≤n → 0≤D t+Cover b a t+Cover e f t) ↔
    (∀ t, t≤n → -2≤D t) ∧
    (∀ t, t≤n → D t = -2 → (b≤t ∧ t<a) ∧ (e≤t ∧ t<f)) ∧
    (∀ t, t≤n → D t = -1 → (b≤t ∧ t<a) ∨ (e≤t ∧ t<f)) := by
  constructor
  · intro h
    constructor
    · intro t ht
      have h' := h t ht
      unfold Cover at h'
      split at h' <;> split at h' <;> omega
    constructor
    · intro t ht hd
      have h' := h t ht
      unfold Cover at h'
      split at h' <;> split at h'
      · constructor <;> assumption
      all_goals omega
    · intro t ht hd
      have h' := h t ht
      unfold Cover at h'
      split at h' <;> split at h'
      · exact Or.inl (by assumption)
      · exact Or.inl (by assumption)
      · exact Or.inr (by assumption)
      · omega
  · rintro ⟨h1,h2,h3⟩ t ht
    have h' := h1 t ht
    unfold Cover
    split <;> split
    · omega
    · rename_i hA hB
      by_cases hd : D t = -2
      · exact False.elim (hB (h2 t ht hd).2)
      · omega
    · rename_i hA hB
      by_cases hd : D t = -2
      · exact False.elim (hA (h2 t ht hd).1)
      · omega
    · rename_i hA hB
      by_cases hd : D t = -2
      · exact False.elim (hA (h2 t ht hd).1)
      by_cases he : D t = -1
      · rcases h3 t ht he with h | h
        · exact False.elim (hA h)
        · exact False.elim (hB h)
      omega

#print axioms fwd_unique
#print axioms fwd_commute
#print axioms replace_preference
#print axioms predecessor_replacement
#print axioms first_argmin_last_record
#print axioms queue_step
#print axioms free_step_iff_record
#print axioms scan_reflection
#print axioms scan_success_iff
#print axioms preference_correction
#print axioms one_interval_criterion
#print axioms two_interval_criterion
end NaplesSparse102
