import Std

namespace Rank2Singleton76

/-- A positive-b binary word: exterior a-runs, and the internal a-gaps. -/
structure Entry where
  left : Nat
  gaps : List Nat
  right : Nat
  deriving DecidableEq, Repr

def Entry.rank (w : Entry) : Nat := w.left + w.gaps.sum + w.right

def Entry.bcount (w : Entry) : Nat := w.gaps.length + 1

def zeros (k : Nat) : List Nat := List.replicate k 0

def ab : Entry := ⟨1, [], 0⟩
def tail2 (k : Nat) : Entry := ⟨0, zeros k, 2⟩
def bridge (k : Nat) : Entry := ⟨0, zeros k ++ [2], 0⟩

/-- Realization of a trimmed b-core by whole positive-b words, padded at joins by a's.
    The index `gs` records literal internal gap lengths. -/
inductive Real (C : Entry → Prop) : List Nat → Nat → Nat → List Entry → Prop
  | one {w} : C w → Real C w.gaps w.left w.right [w]
  | cons {w gs l r ws g} : C w → Real C gs l r ws → w.right + l ≤ g →
      Real C (w.gaps ++ g :: gs) w.left r (w :: ws)

def Bounded (C : Entry → Prop) : Prop := ∀ w, C w → w.rank ≤ 2

def Unique (C : Entry → Prop) : Prop :=
  ∀ {gs l r ws l' r' ws'}, Real C gs l r ws → Real C gs l' r' ws' → ws = ws'

def FullBelow (C : Entry → Prop) (e : Nat) : Prop :=
  ∀ gs : List Nat, gs.length + 1 < e → ∃ l r ws, Real C gs l r ws

def Missing (C : Entry → Prop) (gs : List Nat) : Prop :=
  ¬ ∃ l r ws, Real C gs l r ws

@[simp] theorem zeros_length (k : Nat) : (zeros k).length = k := by simp [zeros]
@[simp] theorem zeros_sum (k : Nat) : (zeros k).sum = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simpa only [zeros, List.replicate_succ, List.sum_cons, Nat.zero_add] using ih

 theorem real_nonempty {C gs l r ws} (h : Real C gs l r ws) : ws ≠ [] := by
  cases h <;> simp

 theorem real_left_le {C gs l r ws} (bd : Bounded C) (h : Real C gs l r ws) : l ≤ 2 := by
  cases h with
  | one h => have := bd _ h; simp [Entry.rank] at this; omega
  | cons h _ _ => have := bd _ h; simp [Entry.rank] at this; omega

 theorem real_right_le {C gs l r ws} (bd : Bounded C) (h : Real C gs l r ws) : r ≤ 2 := by
  induction h with
  | one h => have := bd _ h; simp [Entry.rank] at this; omega
  | cons _ _ _ ih => exact ih

 theorem real_append {C xs l r ws ys l' r' ws' g}
     (h : Real C xs l r ws) (h' : Real C ys l' r' ws') (hj : r+l' ≤ g) :
     Real C (xs ++ g :: ys) l r' (ws ++ ws') := by
  induction h with
  | one hw => exact Real.cons hw h' hj
  | @cons w gs a b us k hw hr hk ih =>
    simpa [List.append_assoc] using Real.cons hw (ih hj) hk

 theorem bcount_real {C gs l r ws} (h : Real C gs l r ws) :
     (ws.map Entry.bcount).sum = gs.length + 1 := by
  induction h with
  | one hw => simp [Entry.bcount]
  | cons hw hr hj ih => simp [Entry.bcount, ih]; omega

 theorem real_mem {C gs l r ws} (h : Real C gs l r ws) : ∀ w ∈ ws, C w := by
  induction h with
  | one hw => simpa using hw
  | cons hw hr hj ih => intro w hm; simp only [List.mem_cons] at hm; rcases hm with rfl|hm; exact hw; exact ih _ hm

/-- Decompose at the final positive-b token. -/
 theorem real_last {C gs l r ws} (h : Real C gs l r ws) :
     ∃ w pre, C w ∧ r = w.right ∧ ws = pre ++ [w] ∧
       ((pre = [] ∧ gs = w.gaps ∧ l = w.left) ∨
        ∃ ps pr g, Real C ps l pr pre ∧ pr+w.left ≤ g ∧ gs = ps ++ g :: w.gaps) := by
  induction h with
  | @one w hw => exact ⟨w, [], hw, rfl, rfl, Or.inl ⟨rfl,rfl,rfl⟩⟩
  | @cons w gs a b us k hw hr hk ih =>
    obtain ⟨v, pre, hv, hb, hu, hp⟩ := ih
    refine ⟨v, w::pre, hv, hb, ?_, Or.inr ?_⟩
    · simp [hu]
    · rcases hp with ⟨rfl, hgs, ha⟩ | ⟨ps, pr, g, hp, hj, hgs⟩
      · exact ⟨w.gaps, w.right, k, Real.one hw, by simpa [ha] using hk, by simp [hgs]⟩
      · refine ⟨w.gaps ++ k :: ps, pr, g, Real.cons hw hp hk, hj, ?_⟩
        simp [hgs, List.append_assoc]

 theorem sum_zero_replicate {xs : List Nat} (h : xs.sum = 0) : xs = zeros xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp at h
    have ha : a = 0 := by omega
    have hx : xs.sum = 0 := by omega
    subst a
    change 0 :: xs = 0 :: zeros xs.length
    rw [← ih hx]

 theorem rank_tail2 {w : Entry} (h : w.rank ≤ 2) (hr : w.right = 2) :
     w = tail2 w.gaps.length := by
  have hl : w.left = 0 := by unfold Entry.rank at h; omega
  have hs : w.gaps.sum = 0 := by unfold Entry.rank at h; omega
  cases w
  simp [tail2] at *
  exact ⟨hl, sum_zero_replicate hs, hr⟩

 theorem rank_gap2 {w : Entry} {xs ys : List Nat} (h : w.rank ≤ 2)
     (hg : w.gaps = xs ++ 2 :: ys) :
     w.left = 0 ∧ w.right = 0 ∧ xs = zeros xs.length ∧ ys = zeros ys.length := by
  unfold Entry.rank at h
  rw [hg, List.sum_append, List.sum_cons] at h
  exact ⟨by omega, by omega, sum_zero_replicate (by omega), sum_zero_replicate (by omega)⟩

/-- Final-token replacement, preserving the initial exterior, at a new terminal gap. -/
 theorem replace_tail {C gs l r ws w pre g v}
     (hw : C v) (hv : v.left = w.left) (hg : v.gaps = w.gaps ++ [g])
     (h : Real C gs l r ws) (hws : ws = pre ++ [w]) :
     Real C (gs ++ [g]) l v.right (pre ++ [v]) := by
  induction h generalizing pre with
  | @one u hu =>
    cases pre with
    | nil =>
      simp at hws
      subst u
      simpa [hg, hv] using Real.one hw
    | cons p ps =>
      simp at hws
  | @cons u xs a b us k hu hx hj ih =>
    cases pre with
    | nil =>
      simp at hws
      exact False.elim (real_nonempty hx hws.2)
    | cons p ps =>
      simp only [List.cons_append, List.cons.injEq] at hws
      obtain ⟨rfl, he⟩ := hws
      simpa [List.append_assoc] using Real.cons hu (ih he) hj

 theorem right_single {C gs l r w} (h : Real C gs l r [w]) : r = w.right := by
  cases h with
  | one => rfl
  | cons _ hr _ => exact False.elim (real_nonempty hr rfl)

 theorem append_non_single {pre : List Entry} {w v : Entry} (hn : pre ≠ []) :
     pre ++ [w] ≠ [v] := by
  intro h
  have hl := congrArg List.length h
  simp only [List.length_append, List.length_cons, List.length_nil] at hl
  exact hn (List.eq_nil_of_length_eq_zero (by omega))

 theorem bridge_eq {w : Entry} {k : Nat} (bd : w.rank ≤ 2)
     (hg : w.gaps = zeros k ++ [2]) : w = bridge k := by
  have hr := rank_gap2 bd (xs := zeros k) (ys := []) hg
  cases w
  simp [bridge] at *
  exact ⟨hr.1, hg, hr.2.1⟩

/-- Low b^k aa forces b^k aa b, with the singleton positive-b word ab.
    Here `k` is the number of zero internal gaps, so b-count is k+1. -/
 theorem low_bridge {C e} (bd : Bounded C) (un : Unique C) (full : FullBelow C e)
     (hab : C ab) (k : Nat) (hk : k+2 < e) (ht : C (tail2 k)) : C (bridge k) := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    obtain ⟨l,r,ws,h⟩ := full (zeros k ++ [2]) (by simp; omega)
    obtain ⟨w,pre,hw,hr,hws,hp⟩ := real_last h
    rcases hp with ⟨hempty,hg,hl⟩ | ⟨ps,pr,g,hpre,hjoin,hg⟩
    · have he := bridge_eq (bd _ hw) hg.symm
      simpa [he] using hw
    · rcases List.eq_nil_or_concat w.gaps with hnil | ⟨zs, j, hz⟩
      · rw [hnil] at hg
        have he : zeros k = ps ∧ (2 : Nat) = g := List.append_singleton_inj.mp hg
        have hp' : Real C (zeros k) l pr pre := by simpa [he.1] using hpre
        have ht' : Real C (zeros k) 0 2 [tail2 k] := Real.one ht
        have hpre' := un hp' ht'
        have hpr : pr = 2 := by
          rw [hpre'] at hp'
          exact right_single hp'
        have hw' : Real C [] w.left w.right [w] := by simpa [hnil] using Real.one hw
        have ha' : Real C [] 1 0 [ab] := Real.one hab
        have hew : w = ab := by simpa using un hw' ha'
        rw [hpr, hew, ← he.2] at hjoin
        simp [ab] at hjoin
      · have hz' : w.gaps = zs ++ [j] := by simpa using hz
        rw [hz'] at hg
        have hsplit : zeros k = ps ++ g :: zs ∧ (2 : Nat) = j := by
          apply List.append_singleton_inj.mp
          simpa [List.append_assoc] using hg
        have hsum : ps.sum + g + zs.sum = 0 := by
          have hh := congrArg List.sum hsplit.1
          simp [List.sum_append] at hh
          omega
        have hps : ps = zeros ps.length := sum_zero_replicate (by omega)
        have hzs : zs = zeros zs.length := sum_zero_replicate (by omega)
        let d := zs.length
        have hdk : d < k := by
          have hh := congrArg List.length hsplit.1
          simp at hh
          omega
        have hwg : w.gaps = zeros d ++ [2] := by
          rw [hz', ← hsplit.2, hzs]
        have hwe := bridge_eq (bd _ hw) hwg
        have hwb : C (bridge d) := by simpa [hwe] using hw
        -- The shorter all-b core is full, and its right exterior must be two.
        obtain ⟨dl,dr,dws,hd⟩ := full (zeros d) (by simp; omega)
        have hdr : dr = 2 := by
          have hbound := real_right_le bd hd
          by_cases hn : dr = 2
          · exact hn
          · exfalso
            have ha : Real C [] 1 0 [ab] := Real.one hab
            have hjoin' : dr + 1 ≤ 2 := by omega
            have hj := real_append hd ha hjoin'
            have hj' : Real C (zeros d ++ [2]) dl 0 (dws ++ [ab]) := hj
            have hsingle : Real C (zeros d ++ [2]) 0 0 [bridge d] := Real.one hwb
            exact append_non_single (real_nonempty hd) (un hj' hsingle)
        -- Its final tail-two word is literal.  A nontrivial prefix would give
        -- an alternative realization of the known shorter bridge.
        obtain ⟨v,dpre,hv,hvr,hdws,hdp⟩ := real_last hd
        have hvt : v = tail2 v.gaps.length := rank_tail2 (bd _ hv) (by omega)
        let c := v.gaps.length
        have htc : C (tail2 c) := by change C (tail2 v.gaps.length); rw [← hvt]; exact hv
        have htd : C (tail2 d) := by
          rcases hdp with ⟨hn,hzg,hlg⟩ | ⟨dps,dpr,dg,hdpre,hdjoin,hdg⟩
          · have hcd : c = d := by
              have hh := congrArg List.length hzg
              simp [c] at *
              omega
            simpa [hcd] using htc
          · have hcd : c < d := by
              have hh := congrArg List.length hdg
              simp at hh
              dsimp [c]
              omega
            have hbc : C (bridge c) := ih c (by omega) (by omega) htc
            have hleft : (bridge c).left = v.left := by rw [hvt]; rfl
            have hgap : (bridge c).gaps = v.gaps ++ [2] := by
              rw [hvt]; rfl
            have hrepl := replace_tail hbc hleft hgap hd hdws
            have hsingle : Real C (zeros d ++ [2]) 0 0 [bridge d] := Real.one hwb
            exact False.elim (append_non_single (real_nonempty hdpre) (un hrepl hsingle))
        -- Use that literal shorter tail at the zero-gap prefix of the proposed bridge.
        have hzero : g = 0 := by omega
        have hpr : pr = 0 := by omega
        have ht' : Real C (zeros d) 0 2 [tail2 d] := Real.one htd
        have hj := real_append hpre ht' (g := g) (by omega)
        have hcore : ps ++ g :: zeros d = zeros k := by
          rw [← hzs, ← hsplit.1]
        rw [hcore] at hj
        have hsingle : Real C (zeros k) 0 2 [tail2 k] := Real.one ht
        exact False.elim (append_non_single (real_nonempty hpre) (un hj hsingle))

 theorem real_head {C gs l r ws} (h : Real C gs l r ws) :
     ∃ w post, C w ∧ l = w.left ∧ ws = w::post ∧
       ((post = [] ∧ gs = w.gaps ∧ r = w.right) ∨
        ∃ qs ql g, Real C qs ql r post ∧ w.right+ql ≤ g ∧ gs = w.gaps ++ g :: qs) := by
  cases h with
  | @one w hw => exact ⟨w, [], hw, rfl, rfl, Or.inl ⟨rfl,rfl,rfl⟩⟩
  | @cons w qs ql r post g hw hpost hj =>
    exact ⟨w,post,hw,rfl,rfl,Or.inr ⟨qs,ql,g,hpost,hj,rfl⟩⟩

/-- A represented left extension of a missing core must start with a high word
    crossing the two-a gap; the first word has zero exterior runs. -/
 theorem missing_left_high {C e gs l r ws} (bd : Bounded C) (un : Unique C)
     (full : FullBelow C e) (hab : C ab) (hm : Missing C gs)
     (h : Real C (2::gs) l r ws) :
     ∃ w post d, C w ∧ ws = w::post ∧ w.gaps = 2::zeros d ∧
       w.left = 0 ∧ w.right = 0 ∧ e ≤ d+1 := by
  obtain ⟨w,post,hw,hl,hws,hp⟩ := real_head h
  have hwg : ∃ ys, w.gaps = 2::ys := by
    rcases hp with ⟨hpost,hg,hr⟩ | ⟨qs,ql,g,hpost,hj,hg⟩
    · exact ⟨gs,hg.symm⟩
    · rcases List.append_eq_cons_iff.mp hg.symm with ⟨hn,he⟩ | ⟨ys,hy,he⟩
      · have he' : g = 2 ∧ qs = gs := List.cons.inj he
        exact False.elim (hm ⟨ql,r,post,by simpa [he'.2] using hpost⟩)
      · exact ⟨ys,hy⟩
  obtain ⟨ys,hg⟩ := hwg
  have hshape := rank_gap2 (bd _ hw) (xs := []) (ys := ys) (by simpa using hg)
  let d := ys.length
  have hwg' : w.gaps = 2::zeros d := by rw [hg, hshape.2.2.2]
  have high : e ≤ d+1 := by
    by_cases hh : d+1 < e
    · exfalso
      obtain ⟨ll,rr,us,hu⟩ := full (zeros d) (by simpa using hh)
      have hb := real_left_le bd hu
      have ha : Real C [] 1 0 [ab] := Real.one hab
      have hj := real_append ha hu (g := 2) (by omega)
      have hj' : Real C (2::zeros d) 1 rr (ab::us) := hj
      have hsingle : Real C (2::zeros d) w.left w.right [w] := by simpa [hwg'] using Real.one hw
      have he := un hj' hsingle
      have hn := real_nonempty hu
      simp at he
      exact hn he.2
    · omega
  exact ⟨w,post,d,hw,hws,hwg',hshape.1,hshape.2.1,high⟩

/-- A missing core of b-count s, with s+1 < 2e, has at least one missing
    two-a extension by one b, on the left or on the right. -/
 theorem missing_rescue {C e gs} (bd : Bounded C) (un : Unique C)
     (full : FullBelow C e) (hab : C ab) (hm : Missing C gs)
     (hwindow : gs.length+2 < 2*e) :
     Missing C (2::gs) ∨ Missing C (gs ++ [2]) := by
  classical
  by_cases hL : Missing C (2::gs)
  · exact Or.inl hL
  · right
    intro hR
    obtain ⟨rl,rr,rws,hr⟩ := hR
    have ex : ∃ l r ws, Real C (2::gs) l r ws := by simpa [Missing] using hL
    obtain ⟨ll,lr,lws,hl⟩ := ex
    obtain ⟨w,post,d,hw,hwlist,hwgap,hwleft,hwright,high⟩ := missing_left_high bd un full hab hm hl
    have hne : w ≠ ab := by
      intro he
      rw [he] at hwgap
      simp [ab] at hwgap
    have ha : Real C [] 1 0 [ab] := Real.one hab
    have hrl := real_left_le bd hr
    have hfirst := real_append ha hr (g := 2) (by omega)
    have hfirst' : Real C ((2::gs) ++ [2]) 1 rr (ab::rws) := hfirst
    have hlast := real_right_le bd hl
    by_cases hs : lr ≤ 1
    · have hsecond := real_append hl ha (g := 2) (by omega)
      have hsecond' : Real C ((2::gs) ++ [2]) ll 0 (lws ++ [ab]) := hsecond
      have he := un hsecond' hfirst'
      rw [hwlist, List.cons_append] at he
      exact hne (List.cons.inj he).1
    · have htwo : lr = 2 := by omega
      obtain ⟨v,pre,hv,hvr,hvlist,hvp⟩ := real_last hl
      have hvt : v = tail2 v.gaps.length := rank_tail2 (bd _ hv) (by omega)
      let k := v.gaps.length
      have htc : C (tail2 k) := by change C (tail2 v.gaps.length); rw [← hvt]; exact hv
      have hdistinct : w ≠ v := by
        intro he
        rw [he] at hwright
        omega
      -- First and last tokens differ; their b-counts add within the window.
      cases pre with
      | nil =>
        have he : w::post = [v] := hwlist.symm.trans hvlist
        exact hdistinct (List.cons.inj he).1
      | cons p ps =>
        have he : w::post = p::(ps ++ [v]) := hwlist.symm.trans hvlist
        have hew := List.cons.inj he
        have hbc := bcount_real hl
        rw [hwlist, hew.2] at hbc
        simp [List.map_append, List.sum_append, Entry.bcount, hwgap] at hbc
        have hk : k+2 < e := by dsimp [k]; omega
        have hb : C (bridge k) := low_bridge bd un full hab k hk htc
        have hleft : (bridge k).left = v.left := by rw [hvt]; rfl
        have hgap : (bridge k).gaps = v.gaps ++ [2] := by rw [hvt]; rfl
        have hsecond := replace_tail hb hleft hgap hl hvlist
        have hsecond' : Real C ((2::gs) ++ [2]) ll 0 (p::(ps ++ [bridge k])) := hsecond
        have hconf := un hsecond' hfirst'
        exact hne (hew.1.trans (List.cons.inj hconf).1)

/-- Literal binary encoding, true = a and false = b. -/
def aRun (n : Nat) : List Bool := List.replicate n true

def gapTail : List Nat → List Bool
  | [] => []
  | g::gs => aRun g ++ false::gapTail gs

def coreWord (gs : List Nat) : List Bool := false::gapTail gs

def Entry.word (w : Entry) : List Bool := aRun w.left ++ coreWord w.gaps ++ aRun w.right

def tokenWord : Option Entry → List Bool
  | none => [true]
  | some w => w.word

def TokenValid (C : Entry → Prop) : Option Entry → Prop
  | none => True
  | some w => C w

def enc (ts : List (Option Entry)) : List Bool := (ts.map tokenWord).flatten

def ents (ts : List (Option Entry)) : List Entry := ts.filterMap id

def TokenUD (C : Entry → Prop) : Prop :=
  ∀ ts us : List (Option Entry), (∀ t ∈ ts, TokenValid C t) →
    (∀ u ∈ us, TokenValid C u) → enc ts = enc us → ts = us

def LiteralValid (C : Entry → Prop) (w : List Bool) : Prop :=
  w = [true] ∨ ∃ e, C e ∧ w = e.word

def LiteralUD (C : Entry → Prop) : Prop :=
  ∀ ts us : List (List Bool), (∀ t ∈ ts, LiteralValid C t) →
    (∀ u ∈ us, LiteralValid C u) → ts.flatten = us.flatten → ts = us

 theorem aRun_add (i j : Nat) : aRun (i+j) = aRun i ++ aRun j := by
  induction i with
  | zero => simp [aRun]
  | succ i ih =>
    rw [Nat.succ_add]
    change true::aRun (i+j) = true::(aRun i ++ aRun j)
    rw [ih]

 theorem gapTail_append (xs ys : List Nat) : gapTail (xs ++ ys) = gapTail xs ++ gapTail ys := by
  induction xs with
  | nil => rfl
  | cons g gs ih => simp [gapTail, ih, List.append_assoc]

 theorem core_join (xs ys : List Nat) (g : Nat) :
     coreWord (xs ++ g::ys) = coreWord xs ++ aRun g ++ coreWord ys := by
  simp [coreWord, gapTail_append, gapTail, List.append_assoc]

 def readRuns (n : Nat) : List Bool → List Nat
  | [] => [n]
  | true::xs => readRuns (n+1) xs
  | false::xs => n::readRuns 0 xs

 theorem readRuns_aRun (i n : Nat) (xs : List Bool) :
     readRuns n (aRun i ++ xs) = readRuns (n+i) xs := by
  induction i generalizing n with
  | zero => simp [aRun]
  | succ i ih =>
    change readRuns (n+1) (aRun i ++ xs) = readRuns (n+(i+1)) xs
    rw [ih]
    congr 1
    omega

 theorem readRuns_gapTail (gs : List Nat) (r : Nat) :
     readRuns 0 (gapTail gs ++ aRun r) = gs ++ [r] := by
  induction gs with
  | nil =>
    simp only [gapTail, List.nil_append]
    rw [← List.append_nil (aRun r),readRuns_aRun]
    simp [readRuns]
  | cons g gs ih =>
    change readRuns 0 ((aRun g ++ false::gapTail gs) ++ aRun r) = g::(gs ++ [r])
    rw [List.append_assoc, readRuns_aRun]
    simp [readRuns, ih]

 theorem readRuns_word (w : Entry) :
     readRuns 0 w.word = w.left :: (w.gaps ++ [w.right]) := by
  rw [Entry.word, List.append_assoc, readRuns_aRun]
  simp [coreWord, readRuns, readRuns_gapTail]

 theorem word_injective {u v : Entry} (h : u.word = v.word) : u = v := by
  have he := congrArg (readRuns 0) h
  rw [readRuns_word, readRuns_word] at he
  have he' := List.cons.inj he
  have hg := List.append_singleton_inj.mp he'.2
  cases u; cases v
  simp at *
  exact ⟨he'.1, hg.1, hg.2⟩

 theorem tokenWord_injective {t u : Option Entry} (h : tokenWord t = tokenWord u) : t = u := by
  cases t with
  | none =>
    cases u with
    | none => rfl
    | some w =>
      have he := congrArg (readRuns 0) h
      change [1] = readRuns 0 w.word at he
      rw [readRuns_word] at he
      have hl := congrArg List.length he
      simp at hl
  | some w =>
    cases u with
    | none =>
      have he := congrArg (readRuns 0) h
      change readRuns 0 w.word = [1] at he
      rw [readRuns_word] at he
      have hl := congrArg List.length he
      simp at hl
    | some v =>
      exact congrArg some (word_injective h)

 theorem token_map_injective {ts us : List (Option Entry)}
     (h : ts.map tokenWord = us.map tokenWord) : ts = us := by
  induction ts generalizing us with
  | nil => cases us <;> simp at *
  | cons t ts ih =>
    cases us with
    | nil => simp at h
    | cons u us =>
      simp only [List.map_cons, List.cons.injEq] at h
      rw [tokenWord_injective h.1, ih h.2]

 theorem token_valid_literal {C t} (h : TokenValid C t) : LiteralValid C (tokenWord t) := by
  cases t with
  | none => exact Or.inl rfl
  | some w => exact Or.inr ⟨w,h,rfl⟩

 theorem tokenUD_of_literal {C} (h : LiteralUD C) : TokenUD C := by
  intro ts us ht hu he
  apply token_map_injective
  apply h _ _ _ _ he
  · intro w hw
    obtain ⟨t,hm,rfl⟩ := List.mem_map.mp hw
    exact token_valid_literal (ht t hm)
  · intro w hw
    obtain ⟨t,hm,rfl⟩ := List.mem_map.mp hw
    exact token_valid_literal (hu t hm)

 def marks (n : Nat) : List (Option Entry) := List.replicate n none

 theorem enc_append (ts us : List (Option Entry)) : enc (ts ++ us) = enc ts ++ enc us := by
  simp [enc]

 theorem ents_append (ts us : List (Option Entry)) : ents (ts ++ us) = ents ts ++ ents us := by
  simp [ents]

 theorem enc_marks (n : Nat) : enc (marks n) = aRun n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change [true] ++ enc (marks n) = true :: aRun n
    rw [ih]
    rfl

 theorem ents_marks (n : Nat) : ents (marks n) = [] := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

 theorem marks_valid (C : Entry → Prop) (n : Nat) : ∀ t ∈ marks n, TokenValid C t := by
  intro t ht
  have he : t = none := (List.mem_replicate.mp ht).2
  subst t
  trivial

 theorem real_tokens {C gs l r ws} (h : Real C gs l r ws) :
     ∃ ts, (∀ t ∈ ts, TokenValid C t) ∧ ents ts = ws ∧
       enc ts = aRun l ++ coreWord gs ++ aRun r := by
  induction h with
  | @one w hw =>
    refine ⟨[some w], ?_, rfl, ?_⟩
    · intro t ht; simp at ht; subst t; exact hw
    · simp [enc, tokenWord, Entry.word]
  | @cons w gs l r ws g hw hrest hj ih =>
    obtain ⟨ts,ht,he,henc⟩ := ih
    let n := g-(w.right+l)
    refine ⟨[some w] ++ marks n ++ ts, ?_, ?_, ?_⟩
    · intro t hm
      simp only [List.mem_append, List.mem_singleton] at hm
      rcases hm with (rfl|hm)|hm
      · exact hw
      · exact marks_valid C n t hm
      · exact ht t hm
    · rw [ents_append, ents_append, ents_marks, he]
      rfl
    · rw [enc_append, enc_append, enc_marks, henc, core_join]
      have hword : enc [some w] = w.word := by simp [enc,tokenWord]
      rw [hword, Entry.word]
      have hrun : aRun w.right ++ aRun n ++ aRun l = aRun g := by
        rw [← aRun_add, ← aRun_add]
        congr 1
        dsimp [n]
        omega
      simp only [List.append_assoc] at hrun ⊢
      rw [← List.append_assoc (aRun n) (aRun l)]
      -- regroup the consecutive exterior a-runs
      simp only [← List.append_assoc] at hrun ⊢
      -- use the equivalent suffix equality after the initial literal core
      have hrun' : aRun w.right ++ (aRun n ++ aRun l) = aRun g := by
        simpa [List.append_assoc] using hrun
      simp only [List.append_assoc]
      rw [← hrun', List.append_assoc, List.append_assoc]

 theorem padded_valid {C ts} (ht : ∀ t ∈ ts, TokenValid C t) (i j : Nat) :
     ∀ t ∈ marks i ++ ts ++ marks j, TokenValid C t := by
  intro t hm
  simp only [List.mem_append] at hm
  rcases hm with (hm|hm)|hm
  · exact marks_valid C i t hm
  · exact ht t hm
  · exact marks_valid C j t hm

/-- The gap-core uniqueness used above follows from literal binary unique
    decipherability, with the singleton a present. -/
 theorem unique_of_literalUD {C} (hud : LiteralUD C) : Unique C := by
  intro gs l r ws l' r' ws' h h'
  obtain ⟨ts,ht,he,htenc⟩ := real_tokens h
  obtain ⟨us,hu,he',huenc⟩ := real_tokens h'
  let L := max l l'
  let R := max r r'
  let i := L-l
  let j := R-r
  let i' := L-l'
  let j' := R-r'
  have el : i+l = L := by dsimp [i,L]; omega
  have er : r+j = R := by dsimp [j,R]; omega
  have el' : i'+l' = L := by dsimp [i',L]; omega
  have er' : r'+j' = R := by dsimp [j',R]; omega
  have heq : enc (marks i ++ ts ++ marks j) = enc (marks i' ++ us ++ marks j') := by
    simp only [enc_append, enc_marks, htenc, huenc, List.append_assoc]
    rw [← aRun_add r j, er, ← aRun_add r' j', er']
    rw [← List.append_assoc (aRun i) (aRun l), ← List.append_assoc (aRun i') (aRun l')]
    rw [← aRun_add i l, el, ← aRun_add i' l', el']
  have eq := tokenUD_of_literal hud _ _ (padded_valid ht i j) (padded_valid hu i' j') heq
  have ee := congrArg ents eq
  simpa [ents_append,ents_marks,he,he'] using ee

 theorem literal_missing_rescue {C e gs} (bd : Bounded C) (hud : LiteralUD C)
     (full : FullBelow C e) (hab : C ab) (hm : Missing C gs)
     (hw : gs.length+2 < 2*e) : Missing C (2::gs) ∨ Missing C (gs ++ [2]) :=
  missing_rescue bd (unique_of_literalUD hud) full hab hm hw

 theorem count_true_gapTail (gs : List Nat) : (gapTail gs).count true = gs.sum := by
  induction gs with
  | nil => rfl
  | cons g gs ih => simp [gapTail, aRun, List.count_append, ih]

 theorem count_false_gapTail (gs : List Nat) : (gapTail gs).count false = gs.length := by
  induction gs with
  | nil => rfl
  | cons g gs ih => simp [gapTail, aRun, List.count_append, List.count_replicate, ih]

 theorem literal_rank (w : Entry) : w.word.count true = w.rank := by
  simp [Entry.word, Entry.rank, coreWord, aRun, List.count_append, count_true_gapTail, Nat.add_assoc]

 theorem literal_bcount (w : Entry) : w.word.count false = w.bcount := by
  simp [Entry.word, Entry.bcount, coreWord, aRun, List.count_append, List.count_replicate, count_false_gapTail]

/-- A gap exceeding every codeword's rank must be a join.  Both subcores
    of any realization across it are therefore realized. -/
 theorem real_split_large {C gs l r ws} (bd : Bounded C) (h : Real C gs l r ws)
     {g : Nat} (hg : 2 < g) {xs ys : List Nat} (he : gs = xs ++ g::ys) :
     ∃ lr rl us vs, Real C xs l lr us ∧ Real C ys rl r vs := by
  induction h generalizing xs ys with
  | @one w hw =>
    have hb := bd _ hw
    unfold Entry.rank at hb
    rw [he, List.sum_append, List.sum_cons] at hb
    omega
  | @cons w zs zl zr ts k hw ht hj ih =>
    rcases List.append_eq_append_iff.mp he.symm with ⟨as,ha,hb⟩ | ⟨bs,ha,hb⟩
    · cases as with
      | nil =>
        simp at ha hb
        obtain ⟨rfl,rfl⟩ := hb
        exact ⟨w.right,zl,[w],ts,by simpa [ha] using Real.one hw,ht⟩
      | cons a as =>
        have hbc : g = a := (List.cons.inj hb).1
        have hbound := bd _ hw
        unfold Entry.rank at hbound
        rw [ha, List.sum_append, List.sum_cons, ← hbc] at hbound
        omega
    · cases bs with
      | nil =>
        simp at ha hb
        obtain ⟨rfl,rfl⟩ := hb
        exact ⟨w.right,zl,[w],ts,by simpa [ha] using Real.one hw,ht⟩
      | cons b bs =>
        have hh := List.cons.inj hb
        obtain ⟨lr,rl,us,vs,hu,hv⟩ := ih hh.2
        exact ⟨lr,rl,w::us,vs,by simpa [ha,hh.1] using Real.cons hw hu hj,hv⟩

 theorem missing_large_left {C xs ys g} (bd : Bounded C) (hg : 2 < g)
     (hm : Missing C xs) : Missing C (xs ++ g::ys) := by
  intro h
  obtain ⟨l,r,ws,hr⟩ := h
  obtain ⟨lr,rl,us,vs,hu,hv⟩ := real_split_large bd hr hg rfl
  exact hm ⟨l,lr,us,hu⟩

 theorem missing_large_right {C xs ys g} (bd : Bounded C) (hg : 2 < g)
     (hm : Missing C ys) : Missing C (xs ++ g::ys) := by
  intro h
  obtain ⟨l,r,ws,hr⟩ := h
  obtain ⟨lr,rl,us,vs,hu,hv⟩ := real_split_large bd hr hg rfl
  exact hm ⟨rl,r,vs,hv⟩

/-- Coefficients of (1-z)(1-2z)/(1-3z). -/
def Bker : Nat → Int
  | 0 => 1
  | 1 => 0
  | n+2 => 2 * 3^n

/-- Coefficients of (1-z)^2/(1-3z). -/
def Jker : Nat → Int
  | 0 => 1
  | 1 => 1
  | n+2 => 4 * 3^n

def shift (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => f n

def Aker : Nat → Int
  | 0 => 1
  | 1 => -1
  | _+2 => 0

def conv (f g : Nat → Int) (n : Nat) : Int :=
  ((List.range (n+1)).map (fun i => f (n-i) * g i)).sum

 theorem Bker_nonneg (n : Nat) : 0 ≤ Bker n := by
  cases n with
  | zero => decide
  | succ n =>
    cases n with
    | zero => decide
    | succ n => exact Int.mul_nonneg (by decide) (Int.pow_nonneg (by decide))

 theorem Jker_nonneg (n : Nat) : 0 ≤ Jker n := by
  cases n with
  | zero => decide
  | succ n =>
    cases n with
    | zero => decide
    | succ n => exact Int.mul_nonneg (by decide) (Int.pow_nonneg (by decide))

 theorem Bker_ge_two (n : Nat) : 2 ≤ Bker (n+2) := by
  have h : (1 : Int) ≤ 3^n := by
    induction n with
    | zero => decide
    | succ n ih => rw [Int.pow_succ]; omega
  change 2 ≤ 2 * (3 : Int)^n
  omega

 theorem sum_nonneg_int (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => decide
  | cons a as ih =>
    simp only [List.sum_cons]
    exact Int.add_nonneg (h a (by simp)) (ih (by intro x hx; exact h x (by simp [hx])))

 theorem conv_nonneg {f g : Nat → Int} {n : Nat}
     (hf : ∀ i ≤ n, 0 ≤ f i) (hg : ∀ i ≤ n, 0 ≤ g i) : 0 ≤ conv f g n := by
  apply sum_nonneg_int
  intro x hx
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
  have h := List.mem_range.mp hi
  exact Int.mul_nonneg (hf _ (by omega)) (hg _ (by omega))

/-- Compensated all-b kernel: B + (1-z)G, G=A U1 is a 0/1 sequence
    with zero constant term in the local window. -/
 theorem compensated_zero {G : Nat → Int} {n : Nat}
     (h0 : G 0 = 0) (hg : ∀ i ≤ n, 0 ≤ G i ∧ G i ≤ 1) :
     0 ≤ Bker n + G n - shift G n := by
  cases n with
  | zero => simp [Bker,shift,h0]
  | succ n =>
    cases n with
    | zero =>
      have h := hg 1 (by omega)
      simp [Bker,shift,h0]
      omega
    | succ n =>
      have h := Bker_ge_two n
      have hg1 := hg (n+1) (by omega)
      have hg2 := hg (n+2) (by omega)
      change 0 ≤ Bker (n+2) + G (n+2) - G (n+1)
      omega

/-- Compensated rank-one kernel A+B*G+(1-G[1])z J.  The extra term is
    precisely the missing-two-a-extension injection when x1=1. -/
 theorem compensated_one {G : Nat → Int} {n : Nat}
     (h0 : G 0 = 0) (h1 : 0 ≤ G 1 ∧ G 1 ≤ 1)
     (hg : ∀ i ≤ n, 0 ≤ G i) :
     0 ≤ Aker n + conv Bker G n + (1-G 1)*shift Jker n := by
  have hconv := conv_nonneg (f := Bker) (g := G) (n := n) (fun i _ => Bker_nonneg i) hg
  have hs : 0 ≤ shift Jker n := by cases n with | zero => decide | succ n => exact Jker_nonneg n
  have hm := Int.mul_nonneg (a := 1-G 1) (by omega) hs
  cases n with
  | zero => simp [Aker,shift,conv,Bker,h0]
  | succ n =>
    cases n with
    | zero =>
      simp [Aker,shift,conv,Bker,Jker,h0,List.range_succ]
      omega
    | succ n =>
      change 0 ≤ 0 + conv Bker G (n+1+1) + (1-G 1)*shift Jker (n+1+1)
      omega

 theorem compensated_two {G : Nat → Int} {n : Nat} (hg : ∀ i ≤ n, 0 ≤ G i) :
     0 ≤ Bker n + conv Jker G n :=
  Int.add_nonneg (Bker_nonneg n) (conv_nonneg (fun i _ => Jker_nonneg i) hg)

/-- Degree-three coefficient telescoping: Delta=(A-x)W and deg Delta<=3. -/
 theorem telescope_degree3 (A W0 W1 W2 W3 : Int) :
     A*W0 + A*(A*W1-W0) + A^2*(A*W2-W1) + A^3*(A*W3-W2) = A^4*W3 := by
  grind

/-- Algebra for the local substitution A V1=1-A^2 U1, V2=U1, q0=1. -/
 theorem local_substitution (A V U : Int) (h : A*V=1-A^2*U) :
     A^2*(4-3*V-2*U) = A*(4*A-3)+A^2*(3*A-2)*U ∧
     A^2*(3-2*V-U) = A*(3*A-2)+A^2*(2*A-1)*U ∧
     A^2*(2-V) = A*(2*A-1)+A^3*U := by
  constructor
  · calc
      A^2*(4-3*V-2*U) = 4*A^2-3*A*(A*V)-2*A^2*U := by grind
      _ = A*(4*A-3)+A^2*(3*A-2)*U := by rw [h]; grind
  constructor
  · calc
      A^2*(3-2*V-U) = 3*A^2-2*A*(A*V)-A^2*U := by grind
      _ = A*(3*A-2)+A^2*(2*A-1)*U := by rw [h]; grind
  · calc
      A^2*(2-V) = 2*A^2-A*(A*V) := by grind
      _ = A*(2*A-1)+A^3*U := by rw [h]; grind

#print axioms literal_rank
#print axioms literal_bcount
#print axioms unique_of_literalUD
#print axioms low_bridge
#print axioms missing_left_high
#print axioms literal_missing_rescue
#print axioms missing_large_left
#print axioms missing_large_right
#print axioms Bker_nonneg
#print axioms Jker_nonneg
#print axioms compensated_zero
#print axioms compensated_one
#print axioms compensated_two
#print axioms telescope_degree3
#print axioms local_substitution

end Rank2Singleton76
