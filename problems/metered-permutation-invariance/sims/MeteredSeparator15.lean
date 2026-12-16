import Std

namespace MeteredSeparator15

inductive Outcome where
  | fail | outside | park (x : Nat)
  deriving DecidableEq, Repr

-- All positions are offsets from the high end. Sentinels >= L are invisible.
def Clip (L : Nat) (q : List Nat) : List Nat := q.map (min L)

def advance (L : Nat) (q : List Nat) : Outcome → List Nat
  | .fail => q
  | .outside => q.tail ++ [L]
  | .park x => q.tail ++ [x]

def valid (L p : Nat) (q : List Nat) : Outcome → Prop
  | .fail => ∀ y, y < L → y ≤ p → y ∈ q
  | .outside => L ≤ p
  | .park x => x < L ∧ x ≤ p ∧ x ∉ q ∧
      ∀ y, y < L → y ≤ p → x < y → y ∈ q

def seek (q : List Nat) : Nat → Option Nat
  | 0 => none
  | k+1 => if k ∈ q then seek q k else some k

theorem seek_none (q : List Nat) (k : Nat) (h : seek q k = none) :
    ∀ y, y < k → y ∈ q := by
  induction k with
  | zero => intro y hy; omega
  | succ k ih =>
    simp only [seek] at h
    split at h
    · intro y hy
      rename_i hk
      by_cases he : y = k
      · simpa [he] using hk
      · exact ih h y (by omega)
    · contradiction

theorem seek_some (q : List Nat) (k x : Nat) (h : seek q k = some x) :
    x < k ∧ x ∉ q ∧ ∀ y, y < k → x < y → y ∈ q := by
  induction k with
  | zero => simp [seek] at h
  | succ k ih =>
    simp only [seek] at h
    split at h
    · rename_i hk
      obtain ⟨hx, hfree, hmax⟩ := ih h
      refine ⟨by omega, hfree, ?_⟩
      intro y hy hxy
      by_cases he : y = k
      · simpa [he] using hk
      · exact hmax y (by omega) hxy
    · rename_i hk
      have he : k = x := Option.some.inj h
      subst x
      exact ⟨by omega, hk, by omega⟩

def real (L p : Nat) (q : List Nat) : Outcome :=
  match seek q (min L (p+1)) with
  | none => .fail
  | some x => .park x

def virtual (L p : Nat) (q : List Nat) : Outcome :=
  if L ≤ p then .outside else real L p q

theorem real_valid (L p : Nat) (q : List Nat) : valid L p q (real L p q) := by
  unfold real
  split
  · rename_i h
    simp only [valid]
    intro y hy hp
    apply seek_none q _ h y
    omega
  · rename_i x h
    obtain ⟨hx,hfree,hmax⟩ := seek_some q _ x h
    simp only [valid]
    refine ⟨by omega,by omega,hfree,?_⟩
    intro y hy hp hxy
    exact hmax y (by omega) hxy

theorem virtual_valid (L p : Nat) (q : List Nat) : valid L p q (virtual L p q) := by
  unfold virtual
  split
  · assumption
  · exact real_valid L p q

theorem mem_clip_iff (L y : Nat) (q : List Nat) (hy : y < L) :
    y ∈ Clip L q ↔ y ∈ q := by
  simp only [Clip,List.mem_map]
  constructor
  · rintro ⟨x,hx,he⟩
    have : x = y := by omega
    simpa [this] using hx
  · intro h
    exact ⟨y,h,by omega⟩

def projectOutcome (L : Nat) : Outcome → Outcome
  | .fail => .fail
  | .outside => .outside
  | .park x => if x < L then .park x else .outside

theorem project_valid (L N p : Nat) (q : List Nat) (r : Outcome)
    (hLN : L ≤ N) (hr : valid N p q r) :
    valid L p (Clip L q) (projectOutcome L r) := by
  cases r with
  | fail =>
    simp only [projectOutcome,valid] at *
    intro y hy hp
    exact (mem_clip_iff L y q hy).2 (hr y (by omega) hp)
  | outside => simp only [projectOutcome,valid] at *; omega
  | park x =>
    simp only [valid] at hr
    simp only [projectOutcome]
    split
    · rename_i hx
      simp only [valid]
      refine ⟨hx,hr.2.1,?_,?_⟩
      · rw [mem_clip_iff L x q hx]; exact hr.2.2.1
      · intro y hy hp hxy
        exact (mem_clip_iff L y q hy).2 (hr.2.2.2 y (by omega) hp hxy)
    · simp only [valid]; omega

theorem clip_tail (L : Nat) (q : List Nat) : Clip L q.tail = (Clip L q).tail := by
  cases q <;> rfl

theorem clip_advance (L N : Nat) (q : List Nat) (r : Outcome) (hLN : L ≤ N) :
    Clip L (advance N q r) = advance L (Clip L q) (projectOutcome L r) := by
  cases r with
  | fail => rfl
  | outside => simp only [advance,Clip,List.map_append,List.map_cons,List.map_nil];
               rw [show min L N = L by omega]; cases q <;> rfl
  | park x =>
    simp only [projectOutcome]
    split
    · rename_i hx
      simp only [advance,Clip,List.map_append,List.map_cons,List.map_nil]
      rw [show min L x = x by omega]; cases q <;> rfl
    · rename_i hx
      simp only [advance,Clip,List.map_append,List.map_cons,List.map_nil]
      rw [show min L x = L by omega]; cases q <;> rfl

-- A history contains every visible site ever occupied by either process.
def Covered (L : Nat) (q U : List Nat) : Prop :=
  ∀ x, x < L → x ∈ q → x ∈ U

def increment : Outcome → Outcome → List Nat
  | .park x, .park y => [min x y]
  | .park x, _ => [x]
  | _, .park y => [y]
  | _, _ => []

theorem increment_length (a b : Outcome) : (increment a b).length ≤ 1 := by
  cases a <;> cases b <;> simp [increment]

theorem cover_outcomes (L p : Nat) (q₁ q₂ U : List Nat) (a b : Outcome)
    (h₁ : Covered L q₁ U) (h₂ : Covered L q₂ U)
    (v₁ : valid L p q₁ a) (v₂ : valid L p q₂ b) :
    (∀ x, a = .park x → x ∈ increment a b ++ U) ∧
    (∀ x, b = .park x → x ∈ increment a b ++ U) := by
  cases a <;> cases b <;> simp only [increment, List.nil_append, List.cons_append, List.mem_cons, Outcome.park.injEq, reduceCtorEq, false_implies, implies_true, true_and, and_true] at *
  · intro x hx; subst x; exact Or.inl rfl
  · intro x hx; subst x; exact Or.inl rfl
  · intro x hx; subst x; exact Or.inl rfl
  · intro x hx; subst x; exact Or.inl rfl
  · rename_i x y
    simp only [valid] at v₁ v₂
    constructor
    · intro z hz; subst z
      by_cases h : x ≤ y
      · left; omega
      · right; exact h₂ x v₁.1 (v₂.2.2.2 x v₁.1 v₁.2.1 (by omega))
    · intro z hz; subst z
      by_cases h : y ≤ x
      · left; omega
      · right; exact h₁ y v₂.1 (v₁.2.2.2 y v₂.1 v₂.2.1 (by omega))

theorem advance_covered (L : Nat) (q U V : List Nat) (r : Outcome)
    (h : Covered L q U) (hr : ∀ x, r = .park x → x ∈ V) :
    Covered L (advance L q r) (V ++ U) := by
  intro x hx hm
  cases r with
  | fail => exact List.mem_append.mpr (Or.inr (h x hx hm))
  | outside =>
    simp only [advance,List.mem_append,List.mem_singleton] at hm
    rcases hm with hm|hm
    · exact List.mem_append.mpr (Or.inr (h x hx (List.mem_of_mem_tail hm)))
    · omega
  | park y =>
    simp only [advance,List.mem_append,List.mem_singleton] at hm
    rcases hm with hm|hm
    · exact List.mem_append.mpr (Or.inr (h x hx (List.mem_of_mem_tail hm)))
    · subst x; exact List.mem_append.mpr (Or.inl (hr y rfl))

-- If a common vacant separator z exists, every preference p<z has the
-- identical greedy visible outcome (or both fail), and p>=z never fails
-- or touches a position below z in either process.
theorem below_separator (L p z : Nat) (q₁ q₂ : List Nat) (a b : Outcome)
    (hz : z < L) (hp : p < z) (hc : Clip z q₁ = Clip z q₂)
    (v₁ : valid L p q₁ a) (v₂ : valid L p q₂ b) : a = b := by
  have same : ∀ x, x < z → (x ∈ q₁ ↔ x ∈ q₂) := by
    intro x hx
    rw [← mem_clip_iff z x q₁ hx, hc, mem_clip_iff z x q₂ hx]
  cases a <;> cases b <;> simp only [valid] at v₁ v₂
  · rfl
  · omega
  · rename_i y
    exfalso; exact v₂.2.2.1 ((same y (by omega)).1 (v₁ y v₂.1 v₂.2.1))
  · omega
  · rfl
  · omega
  · rename_i x
    exfalso; exact v₁.2.2.1 ((same x (by omega)).2 (v₂ x v₁.1 v₁.2.1))
  · omega
  · rename_i x y
    congr
    by_cases he : x = y
    · exact he
    · exfalso
      by_cases hxy : x < y
      · exact v₂.2.2.1 ((same y (by omega)).1 (v₁.2.2.2 y v₂.1 v₂.2.1 hxy))
      · exact v₁.2.2.1 ((same x (by omega)).2 (v₂.2.2.2 x v₁.1 v₁.2.1 (by omega)))

theorem above_separator (L p z : Nat) (q : List Nat) (a : Outcome)
    (hz : z < L) (hp : z ≤ p) (hfree : z ∉ q) (v : valid L p q a) :
    projectOutcome z a = .outside := by
  cases a with
  | fail => exact False.elim (hfree (v z hz hp))
  | outside => rfl
  | park x =>
    simp only [projectOutcome]
    split
    · rename_i hx; exact False.elim (hfree (v.2.2.2 z hz hp hx))
    · rfl

theorem separator_step (L p z : Nat) (q₁ q₂ : List Nat) (a b : Outcome)
    (hz : z < L) (hfree₁ : z ∉ q₁) (hfree₂ : z ∉ q₂)
    (hc : Clip z q₁ = Clip z q₂)
    (v₁ : valid L p q₁ a) (v₂ : valid L p q₂ b) :
    (a = .fail ↔ b = .fail) ∧ Clip z (advance L q₁ a) = Clip z (advance L q₂ b) := by
  by_cases hp : p < z
  · have he := below_separator L p z q₁ q₂ a b hz hp hc v₁ v₂
    subst b
    constructor
    · rfl
    · rw [clip_advance z L q₁ a (by omega),clip_advance z L q₂ a (by omega),hc]
  · have ha := above_separator L p z q₁ a hz (by omega) hfree₁ v₁
    have hb := above_separator L p z q₂ b hz (by omega) hfree₂ v₂
    constructor
    · constructor <;> intro h
      · subst a; contradiction
      · subst b; contradiction
    · rw [clip_advance z L q₁ a (by omega),clip_advance z L q₂ b (by omega),hc,ha,hb]

-- Finite pigeonhole: an untouched separator exists whenever history is short.
theorem untouched (L : Nat) (U : List Nat) (h : U.length < L) : ∃ z, z < L ∧ z ∉ U := by
  classical
  by_cases hn : ∃ z, z < L ∧ z ∉ U
  · exact hn
  · exfalso
    have hs : List.range L ⊆ U := by
      intro x hx
      by_cases hm : x ∈ U
      · exact hm
      · exact False.elim (hn ⟨x,List.mem_range.mp hx,hm⟩)
    have hc := (List.nodup_range).length_le_of_subset hs
    simp at hc
    omega


def failed : Outcome → Bool
  | .fail => true
  | _ => false

theorem failed_project (L : Nat) (r : Outcome) : failed (projectOutcome L r) = failed r := by
  cases r with
  | fail => rfl
  | outside => rfl
  | park x => simp only [projectOutcome]; split <;> rfl

theorem failed_eq {a b : Outcome} (h : a = .fail ↔ b = .fail) : failed a = failed b := by
  cases a <;> cases b <;> simp_all [failed]

inductive Joint (L : Nat) : List Nat → List Nat → List Nat → List Nat →
    List Nat → List Nat → List Nat → List Bool → List Bool → Prop where
  | nil (q₁ q₂ U : List Nat) : Joint L q₁ q₂ U [] q₁ q₂ U [] []
  | cons {q₁ q₂ U ps r₁ r₂ V : List Nat} {p : Nat} {a b : Outcome}
      {f₁ f₂ : List Bool} (v₁ : valid L p q₁ a) (v₂ : valid L p q₂ b)
      (rest : Joint L (advance L q₁ a) (advance L q₂ b) (increment a b ++ U)
        ps r₁ r₂ V f₁ f₂) :
      Joint L q₁ q₂ U (p::ps) r₁ r₂ V (failed a :: f₁) (failed b :: f₂)

theorem advance_covered_new (L : Nat) (q U V : List Nat) (r : Outcome)
    (h : Covered L q U) (hu : U ⊆ V) (hr : ∀ x, r = .park x → x ∈ V) :
    Covered L (advance L q r) V := by
  have hh := advance_covered L q U V r h hr
  intro x hx hm
  rcases List.mem_append.mp (hh x hx hm) with hv|hu'
  · exact hv
  · exact hu hu'

theorem joint_stats {L : Nat} {q₁ q₂ U ps r₁ r₂ V : List Nat} {f₁ f₂ : List Bool}
    (tr : Joint L q₁ q₂ U ps r₁ r₂ V f₁ f₂)
    (h₁ : Covered L q₁ U) (h₂ : Covered L q₂ U) :
    U ⊆ V ∧ V.length ≤ U.length + ps.length ∧ Covered L r₁ V ∧ Covered L r₂ V := by
  induction tr with
  | nil => exact ⟨fun _ h => h, by simp, h₁, h₂⟩
  | @cons q₁ q₂ U ps r₁ r₂ V p a b f₁ f₂ v₁ v₂ rest ih =>
    have hnew := cover_outcomes L p q₁ q₂ U a b h₁ h₂ v₁ v₂
    have hu : U ⊆ increment a b ++ U := fun _ h => List.mem_append.mpr (Or.inr h)
    have hn₁ := advance_covered_new L q₁ U _ a h₁ hu hnew.1
    have hn₂ := advance_covered_new L q₂ U _ b h₂ hu hnew.2
    obtain ⟨hs, hl, hr₁, hr₂⟩ := ih hn₁ hn₂
    refine ⟨fun _ h => hs (hu h), ?_,hr₁,hr₂⟩
    simp only [List.length_append] at hl
    have hi := increment_length a b
    simp only [List.length_cons]
    omega

theorem joint_separator {L : Nat} {q₁ q₂ U ps r₁ r₂ V : List Nat} {f₁ f₂ : List Bool}
    (tr : Joint L q₁ q₂ U ps r₁ r₂ V f₁ f₂)
    (h₁ : Covered L q₁ U) (h₂ : Covered L q₂ U)
    (z : Nat) (hz : z < L) (hf : z ∉ V) (hc : Clip z q₁ = Clip z q₂) :
    f₁ = f₂ ∧ Clip z r₁ = Clip z r₂ ∧ z ∉ r₁ ∧ z ∉ r₂ := by
  induction tr with
  | nil => exact ⟨rfl,hc,fun h => hf (h₁ z hz h),fun h => hf (h₂ z hz h)⟩
  | @cons q₁ q₂ U ps r₁ r₂ V p a b f₁ f₂ v₁ v₂ rest ih =>
    have hnew := cover_outcomes L p q₁ q₂ U a b h₁ h₂ v₁ v₂
    have hu : U ⊆ increment a b ++ U := fun _ h => List.mem_append.mpr (Or.inr h)
    have hn₁ := advance_covered_new L q₁ U _ a h₁ hu hnew.1
    have hn₂ := advance_covered_new L q₂ U _ b h₂ hu hnew.2
    have hs := (joint_stats rest hn₁ hn₂).1
    have hfree₁ : z ∉ q₁ := fun h => hf (hs (hu (h₁ z hz h)))
    have hfree₂ : z ∉ q₂ := fun h => hf (hs (hu (h₂ z hz h)))
    have hstep := separator_step L p z q₁ q₂ a b hz hfree₁ hfree₂ hc v₁ v₂
    obtain ⟨he,hc',hf₁,hf₂⟩ := ih hn₁ hn₂ hf hstep.2
    exact ⟨by rw [failed_eq hstep.1,he],hc',hf₁,hf₂⟩

-- Executable age-ordered parking with a failure bit for every attempted step.
-- A successful word is exactly one with no true bit; continuing after a
-- failure is only a harmless totalization for comparison of the bit lists.
def execute (W : Nat) (step : Nat → List Nat → Outcome) :
    List Nat → List Nat → List Nat × List Bool
  | [], q => (q, [])
  | p::ps, q =>
    let a := step p q
    let r := execute W step ps (advance W q a)
    (r.1, failed a :: r.2)

theorem joint_execute (L N : Nat) (hLN : L ≤ N)
    (step : Nat → List Nat → Outcome) (hstep : ∀ p q, valid N p q (step p q))
    (ps q v U : List Nat) :
    ∃ V, Joint L (Clip L q) v U ps
      (Clip L (execute N step ps q).1) (execute L (virtual L) ps v).1 V
      (execute N step ps q).2 (execute L (virtual L) ps v).2 := by
  induction ps generalizing q v U with
  | nil => exact ⟨U,Joint.nil _ _ _⟩
  | cons p ps ih =>
    let a := step p q
    let b := virtual L p v
    obtain ⟨V,hr⟩ := ih (advance N q a) (advance L v b) (increment (projectOutcome L a) b ++ U)
    rw [clip_advance L N q a hLN] at hr
    have hh := Joint.cons (project_valid L N p q a hLN (hstep p q)) (virtual_valid L p v) hr
    rw [failed_project] at hh
    exact ⟨V,hh⟩

-- Length of the high-end consecutive occupied run, capped by street width.
def runLen (q : List Nat) : Nat → Nat
  | 0 => 0
  | k+1 => if runLen q k = k ∧ k ∈ q then k+1 else runLen q k

theorem runLen_le (q : List Nat) (k : Nat) : runLen q k ≤ k := by
  induction k with
  | zero => simp [runLen]
  | succ k ih => simp only [runLen]; split <;> omega

theorem runLen_stable (q : List Nat) (k n : Nat) (hkn : k ≤ n) (h : runLen q k < k) :
    runLen q n = runLen q k := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn : k = n+1
    · subst k; rfl
    · have he := ih (by omega)
      simp only [runLen,he]
      split
      · rename_i hbad; omega
      · rfl

theorem runLen_gap (q : List Nat) (z n : Nat) (hz : z < n) (hf : z ∉ q) :
    runLen q n = runLen q z := by
  have he : runLen q (z+1) = runLen q z := by simp [runLen,hf]
  rw [runLen_stable q (z+1) n (by omega) (by rw [he]; have := runLen_le q z; omega),he]

theorem runLen_congr (q v : List Nat) (k : Nat) (h : ∀ x, x < k → (x ∈ q ↔ x ∈ v)) :
    runLen q k = runLen v k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have he := ih (fun x hx => h x (by omega))
    simp only [runLen,he,h k (by omega)]

-- Main exact projection theorem. Initial visible history may be shorter
-- than the padded age queue (so empty-prefix applications use zero).
theorem common_separator_projection (L N : Nat) (hLN : L ≤ N)
    (step : Nat → List Nat → Outcome) (hstep : ∀ p q, valid N p q (step p q))
    (ps q U : List Nat) (hc : Covered L (Clip L q) U)
    (hwidth : U.length + ps.length < L) :
    (execute N step ps q).2 = (execute L (virtual L) ps (Clip L q)).2 ∧
    runLen (execute N step ps q).1 N = runLen (execute L (virtual L) ps (Clip L q)).1 L := by
  obtain ⟨V,tr⟩ := joint_execute L N hLN step hstep ps q (Clip L q) U
  have hs := joint_stats tr hc hc
  obtain ⟨z,hz,hf⟩ := untouched L V (by omega)
  obtain ⟨he,hclip,hfree₁,hfree₂⟩ := joint_separator tr hc hc z hz hf rfl
  refine ⟨he,?_⟩
  let r := (execute N step ps q).1
  let v := (execute L (virtual L) ps (Clip L q)).1
  have hfree : z ∉ r := fun h => hfree₁ ((mem_clip_iff L z r hz).2 h)
  rw [runLen_gap r z N (by omega) hfree,runLen_gap v z L hz hfree₂]
  apply runLen_congr
  intro x hx
  rw [← mem_clip_iff L x r (by omega),← mem_clip_iff z x (Clip L r) hx,hclip,mem_clip_iff z x v hx]

theorem real_band_projection (L N : Nat) (hLN : L ≤ N) (ps q : List Nat)
    (hwidth : q.length + ps.length < L) :
    (execute N (real N) ps q).2 = (execute L (virtual L) ps (Clip L q)).2 ∧
    runLen (execute N (real N) ps q).1 N = runLen (execute L (virtual L) ps (Clip L q)).1 L := by
  apply common_separator_projection L N hLN (real N) (real_valid N) ps q (Clip L q)
  · exact fun _ _ h => h
  · simpa [Clip] using hwidth

theorem virtual_band_projection (L N : Nat) (hLN : L ≤ N) (ps q : List Nat)
    (hwidth : q.length + ps.length < L) :
    (execute N (virtual N) ps q).2 = (execute L (virtual L) ps (Clip L q)).2 ∧
    runLen (execute N (virtual N) ps q).1 N = runLen (execute L (virtual L) ps (Clip L q)).1 L := by
  apply common_separator_projection L N hLN (virtual N) (virtual_valid N) ps q (Clip L q)
  · exact fun _ _ h => h
  · simpa [Clip] using hwidth

-- An initially empty padded FIFO has no visible occupied sites.
theorem empty_band_projection (L N t : Nat) (hLN : L ≤ N) (ps : List Nat)
    (hwidth : ps.length < L) :
    (execute N (real N) ps (List.replicate t N)).2 =
      (execute L (virtual L) ps (Clip L (List.replicate t N))).2 ∧
    runLen (execute N (real N) ps (List.replicate t N)).1 N =
      runLen (execute L (virtual L) ps (Clip L (List.replicate t N))).1 L := by
  apply common_separator_projection L N hLN (real N) (real_valid N) ps (List.replicate t N) []
  · intro x hx hm
    have h := (mem_clip_iff L x _ hx).1 hm
    have he := List.eq_of_mem_replicate h
    omega
  · simpa using hwidth

theorem clip_id (N : Nat) (q : List Nat) (hq : ∀ x ∈ q, x ≤ N) : Clip N q = q := by
  induction q with
  | nil => rfl
  | cons x q ih =>
    have hx := hq x (by simp)
    simp only [Clip,List.map_cons]
    rw [Nat.min_eq_right hx]
    exact congrArg (List.cons x) (ih (fun y hy => hq y (by simp [hy])))

theorem execute_same_width (N : Nat) (ps q : List Nat) (hp : ∀ p ∈ ps, p < N) :
    execute N (real N) ps q = execute N (virtual N) ps q := by
  induction ps generalizing q with
  | nil => rfl
  | cons p ps ih =>
    have h := hp p (by simp)
    have hv : virtual N p q = real N p q := by simp [virtual,show ¬N ≤ p by omega]
    simp only [execute,hv]
    rw [ih _ (fun x hx => hp x (by simp [hx]))]

theorem capped_real_band_projection (N : Nat) (ps q : List Nat)
    (hq : ∀ x ∈ q, x ≤ N) (hp : ∀ p ∈ ps, p < N) :
    let L := min N (q.length + ps.length + 1)
    (execute N (real N) ps q).2 = (execute L (virtual L) ps (Clip L q)).2 ∧
    runLen (execute N (real N) ps q).1 N =
      runLen (execute L (virtual L) ps (Clip L q)).1 L := by
  dsimp only
  by_cases h : N ≤ q.length + ps.length + 1
  · rw [Nat.min_eq_left h,clip_id N q hq,execute_same_width N ps q hp]
    exact ⟨rfl,rfl⟩
  · rw [Nat.min_eq_right (by omega)]
    exact real_band_projection _ N (by omega) ps q (by omega)

#print axioms seek_none
#print axioms seek_some
#print axioms project_valid
#print axioms clip_advance
#print axioms cover_outcomes
#print axioms separator_step
#print axioms untouched
#print axioms joint_stats
#print axioms joint_separator
#print axioms joint_execute
#print axioms runLen_gap
#print axioms common_separator_projection
#print axioms real_band_projection
#print axioms virtual_band_projection
#print axioms empty_band_projection
#print axioms capped_real_band_projection
end MeteredSeparator15
