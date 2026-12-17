import Std

namespace AbelianLevels150
structure Point where
  lev : Nat
  coord : Int
  deriving DecidableEq, Repr

def ge (k : Nat) (w : List Point) : List Point := w.filter (fun x => decide (k ≤ x.lev))
def leftAt (k : Nat) (l : List Point) : Option Point := (ge k l).getLast?
def rightAt (k : Nat) (r : List Point) : Option Point := (ge k r).head?
def Visible (k : Nat) (o : Option Point) : Prop := ∃ x, o = some x ∧ x.lev = k
def Blocked (k : Nat) (l r : List Point) : Prop := Visible k (leftAt k l) ∧ Visible k (rightAt k r)

def Legal (cap : Nat) (l r : List Point) (x : Point) : Prop :=
  x.lev ≤ cap ∧ (∀ k < x.lev, Blocked k l r) ∧
  (x.lev < cap →
    (∀ a, leftAt x.lev l = some a → a.lev = x.lev → x.coord = a.coord + 1) ∧
    (∀ b, rightAt x.lev r = some b → b.lev = x.lev → b.coord = x.coord + 1))

theorem choose_level (cap : Nat) (l r : List Point) :
    ∃ k, k ≤ cap ∧ (∀ i < k, Blocked i l r) ∧ (k < cap → ¬ Blocked k l r) := by
  classical
  induction cap with
  | zero => exact ⟨0, by omega, by omega, by omega⟩
  | succ cap ih =>
    obtain ⟨k,hk,hlo,hhi⟩ := ih
    by_cases h : k < cap
    · exact ⟨k,by omega,hlo,fun _ => hhi h⟩
    · have he : k = cap := by omega
      subst k
      by_cases hb : Blocked cap l r
      · refine ⟨cap+1,by omega,?_,by omega⟩
        intro i hi
        by_cases hi' : i < cap
        · exact hlo i hi'
        · have e : i = cap := by omega
          simpa [e] using hb
      · exact ⟨cap,by omega,hlo,fun _ => hb⟩

theorem legal_exists (cap : Nat) (l r : List Point) : ∃ x, Legal cap l r x := by
  classical
  obtain ⟨k,hk,hlo,hhi⟩ := choose_level cap l r
  by_cases h : k < cap
  · by_cases hl : Visible k (leftAt k l)
    · obtain ⟨a,ha,ha'⟩ := hl
      refine ⟨⟨k,a.coord+1⟩,hk,hlo,fun _ => ⟨?_,?_⟩⟩
      · intro a' ha'' _
        dsimp at ha'' ⊢
        rw [ha] at ha''
        cases ha''
        rfl
      · intro b hb hb'
        exact False.elim (hhi h ⟨⟨a,ha,ha'⟩,⟨b,hb,hb'⟩⟩)
    · by_cases hr : Visible k (rightAt k r)
      · obtain ⟨b,hb,hb'⟩ := hr
        refine ⟨⟨k,b.coord-1⟩,hk,hlo,fun _ => ⟨?_,?_⟩⟩
        · intro a ha ha'
          exact False.elim (hl ⟨a,ha,ha'⟩)
        · intro b' hb'' _
          dsimp at hb'' ⊢
          rw [hb] at hb''
          cases hb''
          omega
      · refine ⟨⟨k,0⟩,hk,hlo,fun _ => ⟨?_,?_⟩⟩
        · intro a ha ha'
          exact False.elim (hl ⟨a,ha,ha'⟩)
        · intro b hb hb'
          exact False.elim (hr ⟨b,hb,hb'⟩)
  · exact ⟨⟨k,0⟩,hk,hlo,fun hh => False.elim (h hh)⟩

-- Local run adjacency, with no constraint across a point of higher level.
def Chain (rel : Point → Point → Prop) : List Point → Prop
  | [] => True
  | a::xs => (∀ b, xs.head? = some b → rel a b) ∧ Chain rel xs

theorem chain_append (rel : Point → Point → Prop) (l r : List Point) :
    Chain rel (l++r) ↔ Chain rel l ∧ Chain rel r ∧
      ∀ a b, l.getLast? = some a → r.head? = some b → rel a b := by
  induction l with
  | nil => simp [Chain]
  | cons a xs ih =>
    cases xs with
    | nil => simp [Chain]; grind
    | cons b ys =>
      simp only [List.cons_append, Chain, List.head?_cons, Option.some.injEq,
        List.getLast?_cons_cons] at ih ⊢
      rw [ih]
      constructor
      · rintro ⟨h,hab,hr,hcross⟩
        exact ⟨⟨h,hab⟩,hr,hcross⟩
      · rintro ⟨⟨h,hab⟩,hr,hcross⟩
        exact ⟨h,hab,hr,hcross⟩

def rel (k : Nat) (a b : Point) : Prop := a.lev = k → b.lev = k → b.coord = a.coord+1
def RunOK (k : Nat) (w : List Point) : Prop := Chain (rel k) (ge k w)

theorem ge_append (k : Nat) (l r : List Point) : ge k (l++r) = ge k l ++ ge k r := by simp [ge]

theorem run_insert (cap k : Nat) (l r : List Point) (x : Point)
    (hk : k < cap) (h : Legal cap l r x) (hgood : RunOK k (l++r)) :
    RunOK k (l++x::r) := by
  unfold RunOK at *
  rw [ge_append] at hgood ⊢
  obtain ⟨hl,hr,_⟩ := (chain_append _ _ _).mp hgood
  by_cases hge : k ≤ x.lev
  · have hg : ge k (x::r) = x :: ge k r := by simp [ge,hge]
    rw [hg]
    have hleft : ∀ a b, (ge k l).getLast? = some a → (x::ge k r).head? = some b → rel k a b := by
      intro a b ha hb hla hlb
      simp at hb
      subst b
      have hcap : x.lev < cap := by omega
      exact (h.2.2 hcap).1 a (by simpa [leftAt,hlb] using ha) (hla.trans hlb.symm)
    have hright : ∀ b, (ge k r).head? = some b → rel k x b := by
      intro b hb hla hlb
      have hcap : x.lev < cap := by omega
      exact (h.2.2 hcap).2 b (by simpa [rightAt,hla] using hb) (hlb.trans hla.symm)
    exact (chain_append _ _ _).mpr ⟨hl,⟨hright,hr⟩,hleft⟩
  · have hg : ge k (x::r) = ge k r := by simp [ge,hge]
    rw [hg]
    exact hgood

-- A pair of points of level at least k must be separated by 2^k positions.
def Sep (k : Nat) (w : List Point) : Prop :=
  ∀ (i j : Nat) (hi : i < w.length) (hj : j < w.length),
    i < j → k ≤ w[i].lev → k ≤ w[j].lev → 2^k ≤ j-i

theorem sep_zero (w : List Point) : Sep 0 w := by
  intro i j hi hj hij _ _
  simp; omega

-- Location of a visible point in the unfiltered word.
theorem head_ge_decomp (k : Nat) (r : List Point) (b : Point) (h : rightAt k r = some b) :
    ∃ s t, r = s ++ b::t ∧ (∀ a ∈ s, a.lev < k) := by
  induction r with
  | nil => simp [rightAt,ge] at h
  | cons a r ih =>
    by_cases hk : k ≤ a.lev
    · have he : a = b := by simpa [rightAt,ge,hk] using h
      subst b
      exact ⟨[],r,by simp,by simp⟩
    · have h' : rightAt k r = some b := by simpa [rightAt,ge,hk] using h
      obtain ⟨s,t,hr,hs⟩ := ih h'
      refine ⟨a::s,t,by simp [hr],?_⟩
      intro v hv
      simp at hv
      rcases hv with rfl | hv
      · omega
      · exact hs v hv

theorem last_ge_decomp (k : Nat) (l : List Point) (a : Point) (h : leftAt k l = some a) :
    ∃ s t, l = s ++ a::t ∧ (∀ b ∈ t, b.lev < k) := by
  have hr : rightAt k l.reverse = some a := by
    simp [rightAt,leftAt,ge,List.filter_reverse,List.head?_reverse] at h ⊢
    exact h
  obtain ⟨s,t,he,hs⟩ := head_ge_decomp k l.reverse a hr
  refine ⟨t.reverse,s.reverse,?_,?_⟩
  · have h' := congrArg List.reverse he
    simpa [List.reverse_append,List.append_assoc] using h'
  · intro b hb
    exact hs b (by simpa using hb)

-- An insertion at gap p. The old index embedding leaves indices <p fixed.
def ins (w : List Point) (p : Nat) (x : Point) : List Point := w.take p ++ x :: w.drop p

theorem ins_length (w : List Point) (p : Nat) (x : Point) : (ins w p x).length = w.length+1 := by
  simp [ins]; omega

theorem ins_left (w : List Point) (p : Nat) (x : Point) (i : Nat)
    (hp : p ≤ w.length) (hi : i < p) :
    (ins w p x)[i]'(by rw [ins_length]; omega) = w[i]'(by omega) := by
  unfold ins
  rw [List.getElem_append_left (by simp; omega),List.getElem_take]

theorem ins_center (w : List Point) (p : Nat) (x : Point) (hp : p ≤ w.length) :
    (ins w p x)[p]'(by rw [ins_length]; omega) = x := by
  unfold ins
  rw [List.getElem_append_right (by simp; omega)]
  simp [Nat.min_eq_left hp]

theorem ins_right (w : List Point) (p : Nat) (x : Point) (i : Nat)
    (hp : p ≤ w.length) (hi : p ≤ i) (hw : i < w.length) :
    (ins w p x)[i+1]'(by rw [ins_length]; omega) = w[i] := by
  unfold ins
  rw [List.getElem_append_right (by simp; omega)]
  have he : i+1-(w.take p).length = i-p+1 := by simp [Nat.min_eq_left hp]; omega
  simp only [he,List.getElem_cons_succ,List.getElem_drop]
  congr 1
  omega


theorem left_between (k : Nat) (l : List Point) (i : Nat) (hi : i < l.length)
    (hv : Visible k (leftAt k l)) (hilev : k < l[i].lev) :
    ∃ j, ∃ hj : j < l.length, i < j ∧ l[j].lev = k := by
  obtain ⟨a,ha,ha'⟩ := hv
  obtain ⟨s,t,he,ht⟩ := last_ge_decomp k l a ha
  subst l
  have hmid : (s++a::t)[s.length]'(by simp) = a := by
    rw [List.getElem_append_right (by omega)]
    simp
  refine ⟨s.length,by simp,?_,by rw [hmid,ha']⟩
  by_cases hn : i < s.length
  · exact hn
  have hle : s.length ≤ i := by omega
  rw [List.getElem_append_right hle] at hilev
  by_cases h : i = s.length
  · have e : i-s.length=0 := by omega
    simp only [e,List.getElem_cons_zero,ha'] at hilev
    omega
  · have hpos : i-s.length > 0 := by omega
    rw [List.getElem_cons] at hilev
    simp [show i-s.length ≠ 0 by omega] at hilev
    have hlt : i-s.length-1 < t.length := by simp at hi; omega
    have h := ht t[i-s.length-1] (List.getElem_mem hlt)
    omega

theorem right_between (k : Nat) (r : List Point) (i : Nat) (hi : i < r.length)
    (hv : Visible k (rightAt k r)) (hilev : k < r[i].lev) :
    ∃ j, ∃ hj : j < r.length, j < i ∧ r[j].lev = k := by
  obtain ⟨a,ha,ha'⟩ := hv
  obtain ⟨s,t,he,ht⟩ := head_ge_decomp k r a ha
  subst r
  have hmid : (s++a::t)[s.length]'(by simp) = a := by
    rw [List.getElem_append_right (by omega)]
    simp
  refine ⟨s.length,by simp,?_,by rw [hmid,ha']⟩
  by_cases hn : s.length < i
  · exact hn
  by_cases h : i < s.length
  · rw [List.getElem_append_left h] at hilev
    have h := ht s[i] (List.getElem_mem h)
    omega
  · have e : i = s.length := by omega
    subst i
    rw [hmid,ha'] at hilev
    omega

theorem sep_insert (cap : Nat) (w : List Point) (p : Nat) (x : Point)
    (hp : p ≤ w.length) (hl : Legal cap (w.take p) (w.drop p) x)
    (hold : ∀ k, Sep k w) : ∀ k, Sep k (ins w p x) := by
  intro k
  induction k with
  | zero => exact sep_zero _
  | succ k ih =>
    intro i j hi hj hij hilev hjlev
    have hlen := ins_length w p x
    by_cases hip : i = p
    · subst i
      have hx : k+1 ≤ x.lev := by rw [ins_center w p x hp] at hilev; exact hilev
      have hjw : j-1 < w.length := by omega
      have hjp : p ≤ j-1 := by omega
      have he : j-1+1=j := by omega
      have hjold : k+1 ≤ w[j-1].lev := by
        have hh := ins_right w p x (j-1) hp hjp hjw
        simp only [he] at hh
        rw [hh] at hjlev
        exact hjlev
      have hrd : j-1-p < (w.drop p).length := by simp; omega
      have hrlev : k < (w.drop p)[j-1-p].lev := by
        rw [List.getElem_drop]
        have e : p+(j-1-p)=j-1 := by omega
        simp only [e]; omega
      obtain ⟨t,ht,htlt,htlev⟩ := right_between k (w.drop p) (j-1-p) hrd (hl.2.1 k (by omega)).2 hrlev
      have htw : p+t < w.length := by simp at ht; omega
      have htn : p+t+1 < (ins w p x).length := by omega
      have htnlev : k ≤ (ins w p x)[p+t+1].lev := by
        rw [ins_right w p x (p+t) hp (by omega) htw]
        rw [List.getElem_drop] at htlev
        omega
      have h1 := ih p (p+t+1) hi htn (by omega) (by omega) htnlev
      have h2 := ih (p+t+1) j htn hj (by omega) htnlev (by omega)
      rw [Nat.pow_succ]
      omega
    · by_cases hjp : j = p
      · subst j
        have hx : k+1 ≤ x.lev := by rw [ins_center w p x hp] at hjlev; exact hjlev
        have hit : i < (w.take p).length := by simp; omega
        have hilev' : k < (w.take p)[i].lev := by
          rw [List.getElem_take]
          rw [ins_left w p x i hp (by omega)] at hilev
          omega
        obtain ⟨t,ht,htlt,htlev⟩ := left_between k (w.take p) i hit (hl.2.1 k (by omega)).1 hilev'
        have htp : t < p := by simp at ht; omega
        have htn : t < (ins w p x).length := by omega
        have htnlev : k ≤ (ins w p x)[t].lev := by
          rw [ins_left w p x t hp htp,List.getElem_take] at *
          omega
        have h1 := ih i t hi htn htlt (by omega) htnlev
        have h2 := ih t p htn hj htp htnlev (by omega)
        rw [Nat.pow_succ]
        omega
      · -- Both endpoints were present before insertion; their distance cannot shrink.
        by_cases hil : i < p
        · have hiw : i < w.length := by omega
          rw [ins_left w p x i hp hil] at hilev
          by_cases hjl : j < p
          · have hjw : j < w.length := by omega
            rw [ins_left w p x j hp hjl] at hjlev
            exact hold (k+1) i j hiw hjw hij hilev hjlev
          · have hjw : j-1 < w.length := by omega
            have e : j-1+1=j := by omega
            have h := ins_right w p x (j-1) hp (by omega) hjw
            simp only [e] at h
            rw [h] at hjlev
            have hh := hold (k+1) i (j-1) hiw hjw (by omega) hilev hjlev
            omega
        · have hiw : i-1 < w.length := by omega
          have hjw : j-1 < w.length := by omega
          have ei : i-1+1=i := by omega
          have ej : j-1+1=j := by omega
          have h1 := ins_right w p x (i-1) hp (by omega) hiw
          have h2 := ins_right w p x (j-1) hp (by omega) hjw
          simp only [ei] at h1
          simp only [ej] at h2
          rw [h1] at hilev
          rw [h2] at hjlev
          have hh := hold (k+1) (i-1) (j-1) hiw hjw (by omega) hilev hjlev
          omega


def Well (cap : Nat) (w : List Point) : Prop :=
  (∀ a ∈ w, a.lev ≤ cap) ∧ (∀ k, Sep k w) ∧ ∀ k < cap, RunOK k w

theorem well_nil (cap : Nat) : Well cap [] := by
  refine ⟨by simp,?_,by intros; trivial⟩
  intro k i j hi hj
  simp at hi

theorem well_insert (cap : Nat) (l r : List Point) (x : Point)
    (h : Legal cap l r x) (hw : Well cap (l++r)) : Well cap (l++x::r) := by
  refine ⟨?_,?_,fun k hk => run_insert cap k l r x hk h (hw.2.2 k hk)⟩
  · intro a ha
    simp only [List.mem_append,List.mem_cons] at ha
    rcases ha with hl | rfl | hr
    · exact hw.1 a (List.mem_append.mpr (Or.inl hl))
    · exact h.1
    · exact hw.1 a (List.mem_append.mpr (Or.inr hr))
  · have hl : (l++r).take l.length = l := by simp
    have hr : (l++r).drop l.length = r := by simp
    have hins : ins (l++r) l.length x = l++x::r := by simp [ins,hl,hr]
    rw [← hins]
    exact sep_insert cap (l++r) l.length x (by simp) (by simpa only [hl,hr] using h) hw.2.1

-- A fixed two-sided static word is the only external mathematical input.
def segment (f : Int → Fin 4) (a : Int) : Nat → List (Fin 4)
  | 0 => []
  | n+1 => f a :: segment f (a+1) n

def StaticASF (f : Int → Fin 4) : Prop :=
  ∀ (a : Int) (n : Nat), 0 < n → ¬(segment f a n).Perm (segment f (a+n) n)

theorem segment_append (f : Int → Fin 4) (a : Int) (m n : Nat) :
    segment f a (m+n) = segment f a m ++ segment f (a+m) n := by
  induction m generalizing a with
  | zero => simp [segment]
  | succ m ih =>
    have he : m+1+n=m+n+1 := by omega
    rw [he]
    simp only [segment,List.cons_append]
    rw [ih]
    congr 1
    congr 1
    congr 1
    omega

theorem segment_length (f : Int → Fin 4) (a : Int) (n : Nat) : (segment f a n).length=n := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => simp [segment,ih]

def consecutive (a b : Point) : Prop := b.coord = a.coord+1

theorem chain_coords (f : Int → Fin 4) (a : Point) (r : List Point)
    (h : Chain consecutive (a::r)) :
    (a::r).map (fun x => f x.coord) = segment f a.coord (r.length+1) := by
  induction r generalizing a with
  | nil => rfl
  | cons b r ih =>
    have hab : b.coord = a.coord+1 := h.1 b rfl
    simp only [List.map_cons,List.length_cons,segment]
    have hh := ih b h.2
    rw [hab] at hh
    exact congrArg (List.cons (f a.coord)) hh

theorem chain_change (r s : Point → Point → Prop) (w : List Point)
    (h : Chain r w) (hc : ∀ a ∈ w, ∀ b ∈ w, r a b → s a b) : Chain s w := by
  induction w with
  | nil => trivial
  | cons a t ih =>
    refine ⟨?_,?_⟩
    · intro b hb
      have hm : b ∈ t := by cases t <;> simp_all
      exact hc a (by simp) b (by simp [hm]) (h.1 b hb)
    · exact ih h.2 (fun a ha b hb => hc a (by simp [ha]) b (by simp [hb]))

theorem static_blocks (f : Int → Fin 4) (hf : StaticASF f) (u v : List Point)
    (hu : u ≠ []) (hlen : u.length=v.length) (h : Chain consecutive (u++v)) :
    ¬ (u.map (fun x => f x.coord)).Perm (v.map (fun x => f x.coord)) := by
  intro hp
  cases u with
  | nil => contradiction
  | cons a u =>
    have hmap := chain_coords f a (u++v) h
    have hu' := chain_coords f a u ((chain_append _ _ _).mp h).1
    have he : (u++v).length+1 = (a::u).length + v.length := by simp; omega
    rw [he,segment_append] at hmap
    change ((a::u)++v).map (fun x => f x.coord) = _ at hmap
    rw [List.map_append,hu'] at hmap
    have hv : v.map (fun x => f x.coord) = segment f (a.coord+((a::u).length : Nat)) v.length := by
      exact List.append_cancel_left hmap
    rw [hu',hv,← hlen] at hp
    exact hf a.coord (u.length+1) (by omega) hp

def paint (cap : Nat) (f : Int → Fin 4) (x : Point) : Fin (4*cap+1) :=
  ⟨if x.lev < cap then 4*x.lev+(f x.coord).val else 4*cap, by split <;> omega⟩

def getLev {q : Nat} (a : Fin q) : Nat := a.val / 4
def getSec {q : Nat} (a : Fin q) : Fin 4 := ⟨a.val % 4, by omega⟩

theorem paint_level (cap : Nat) (f : Int → Fin 4) (x : Point) (h : x.lev ≤ cap) :
    getLev (paint cap f x) = x.lev := by
  unfold getLev paint
  dsimp
  split
  · rw [Nat.mul_add_div (by omega)]
    omega
  · omega

theorem paint_sec (cap : Nat) (f : Int → Fin 4) (x : Point) (h : x.lev < cap) :
    getSec (paint cap f x) = f x.coord := by
  apply Fin.ext
  simp [getSec,paint,h,Nat.mod_eq_of_lt]

theorem paint_filter (cap k : Nat) (f : Int → Fin 4) (w : List Point)
    (h : ∀ a ∈ w, a.lev ≤ cap) :
    (w.map (paint cap f)).filter (fun a => decide (k ≤ getLev a)) = (ge k w).map (paint cap f) := by
  rw [List.filter_map]
  congr 1
  apply List.filter_congr
  intro a ha
  simp [paint_level cap f a (h a ha)]

theorem max_level (w : List Point) (hne : w ≠ []) :
    ∃ k, (∃ a ∈ w, a.lev=k) ∧ ∀ a ∈ w, a.lev ≤ k := by
  have h : w.map Point.lev ≠ [] := by simpa using hne
  have hm : (w.map Point.lev).max? ≠ none := by
    intro hh
    exact h (List.max?_eq_none_iff.mp hh)
  cases he : (w.map Point.lev).max? with
  | none => contradiction
  | some k =>
    obtain ⟨hk,hmax⟩ := List.max?_eq_some_iff.mp he
    refine ⟨k,List.mem_map.mp hk,?_⟩
    intro a ha
    exact hmax a.lev (List.mem_map.mpr ⟨a,ha,rfl⟩)

theorem sep_subword (k : Nat) (l w r : List Point) (h : Sep k (l++w++r)) : Sep k w := by
  intro i j hi hj hij hilevel hjlevel
  have hw : (l++w++r).length = l.length+w.length+r.length := by simp; omega
  have hpos : ∀ (t : Nat) (ht : t < w.length),
      (l++w++r)[l.length+t]'(by omega) = w[t] := by
    intro t ht
    rw [List.getElem_append_left (by simp; omega),List.getElem_append_right (by omega)]
    simp
  have hh := h (l.length+i) (l.length+j) (by omega) (by omega) (by omega)
    (by rw [hpos i hi]; exact hilevel) (by rw [hpos j hj]; exact hjlevel)
  omega

def BoundedSquare {q : Nat} (N : Nat) (w : List (Fin q)) : Prop :=
  ∃ l u v r : List (Fin q), u ≠ [] ∧ u.Perm v ∧ u.length+v.length ≤ N ∧ w=l++u++v++r

theorem well_safe (cap : Nat) (f : Int → Fin 4) (hf : StaticASF f) (w : List Point)
    (hw : Well cap w) : ¬BoundedSquare (2^cap) (w.map (paint cap f)) := by
  intro hs
  obtain ⟨l,u,v,r,hune,hperm,hsize,he⟩ := hs
  rw [List.append_assoc,List.append_assoc] at he
  obtain ⟨L,rest,hwr,hL,hrest⟩ := List.map_eq_append_iff.mp he
  obtain ⟨U,rest',hrst,hU,hrest'⟩ := List.map_eq_append_iff.mp hrest
  obtain ⟨V,R,hrest'',hV,hR⟩ := List.map_eq_append_iff.mp hrest'
  have hew : w=L++U++V++R := by simp [hwr,hrst,hrest'',List.append_assoc]
  have hUlen : U.length = u.length := by rw [← hU,List.length_map]
  have hVlen : V.length = v.length := by rw [← hV,List.length_map]
  have hUne : U ≠ [] := by intro hh; subst U; simp at hU; exact hune hU
  have hall : ∀ a ∈ U++V, a.lev ≤ cap := by
    intro a ha
    exact hw.1 a (by rw [hew]; simp only [List.mem_append] at ha ⊢; grind)
  obtain ⟨k,⟨a,ha,hak⟩,hmax⟩ := max_level (U++V) (by simp [hUne])
  have hk : k ≤ cap := by have hh := hall a ha; omega
  have hu : ∀ a ∈ U, a.lev ≤ cap := fun a ha => hall a (List.mem_append.mpr (Or.inl ha))
  have hv : ∀ a ∈ V, a.lev ≤ cap := fun a ha => hall a (List.mem_append.mpr (Or.inr ha))
  have hpu := hperm.filter (fun a => decide (k ≤ getLev a))
  rw [← hU,← hV,paint_filter cap k f U hu,paint_filter cap k f V hv] at hpu
  have hlen : (ge k U).length = (ge k V).length := by simpa using hpu.length_eq
  have hane : ge k (U++V) ≠ [] := by
    intro hh
    have hm : a ∈ ge k (U++V) := List.mem_filter.mpr ⟨ha,by simp [hak]⟩
    rw [hh] at hm
    simp at hm
  have hUne' : ge k U ≠ [] := by
    intro hnil
    have hnil' : ge k V = [] := by rw [hnil] at hlen; simpa using hlen.symm
    exact hane (by simp [ge_append,hnil,hnil'])
  have hVne' : ge k V ≠ [] := by
    intro hnil
    have hnil' : ge k U = [] := by rw [hnil] at hlen; simpa using hlen
    exact hUne' hnil'
  have hexact : ∀ a ∈ ge k (U++V), a.lev=k := by
    intro b hb
    have hh := List.mem_filter.mp hb
    have hm := hmax b hh.1
    have hge : k ≤ b.lev := of_decide_eq_true hh.2
    omega
  by_cases hlt : k < cap
  · have hchain : Chain (rel k) (ge k (U++V)) := by
      have hh := hw.2.2 k hlt
      unfold RunOK at hh
      rw [hew] at hh
      simp only [ge_append,List.append_assoc] at hh
      have h1 := (chain_append _ (ge k L) _).mp hh
      have h2 := (chain_append _ (ge k U ++ ge k V) (ge k R)).mp (by simpa [List.append_assoc] using h1.2.1)
      simpa only [ge_append] using h2.1
    have hc : Chain consecutive (ge k U ++ ge k V) := by
      rw [← ge_append]
      apply chain_change (rel k) consecutive _ hchain
      intro a ha b hb hab
      exact hab (hexact a ha) (hexact b hb)
    have hs := static_blocks f hf (ge k U) (ge k V) hUne' hlen hc
    apply hs
    have hp := hpu.map getSec
    simp only [List.map_map] at hp
    have h1 : (ge k U).map (getSec ∘ paint cap f) = (ge k U).map (fun a => f a.coord) := by
      apply List.map_congr_left
      intro a ha
      have hh := hexact a (by rw [ge_append]; exact List.mem_append.mpr (Or.inl ha))
      exact paint_sec cap f a (by omega)
    have h2 : (ge k V).map (getSec ∘ paint cap f) = (ge k V).map (fun a => f a.coord) := by
      apply List.map_congr_left
      intro a ha
      have hh := hexact a (by rw [ge_append]; exact List.mem_append.mpr (Or.inr ha))
      exact paint_sec cap f a (by omega)
    rwa [h1,h2] at hp
  · have heq : k=cap := by omega
    have hsep : Sep k (U++V) := by
      apply sep_subword k L (U++V) R
      simpa [hew,List.append_assoc] using hw.2.1 k
    cases hgU : ge k U with
    | nil => contradiction
    | cons b bs =>
      cases hgV : ge k V with
      | nil => contradiction
      | cons c cs =>
        have hb : b ∈ ge k U := by simp [hgU]
        have hc : c ∈ ge k V := by simp [hgV]
        simp [ge] at hb hc
        obtain ⟨i,hi,hei⟩ := List.getElem_of_mem hb.1
        obtain ⟨j,hj,hej⟩ := List.getElem_of_mem hc.1
        have h1 : k ≤ ((U++V)[i]'(by simp; omega)).lev := by rw [List.getElem_append_left hi,hei]; exact hb.2
        have h2 : k ≤ ((U++V)[U.length+j]'(by simp; omega)).lev := by rw [List.getElem_append_right (by omega)]; simpa [hej] using hc.2
        have hh := hsep i (U.length+j) (by simp; omega) (by simp; omega) (by omega) h1 h2
        rw [heq] at hh
        omega

-- The actual alphabet is Fin (4*cap+1). The state predicate is insertion-closed.
def Good (cap : Nat) (f : Int → Fin 4) (w : List (Fin (4*cap+1))) : Prop :=
  ∃ ps, Well cap ps ∧ ps.map (paint cap f)=w

theorem good_nil (cap : Nat) (f : Int → Fin 4) : Good cap f [] := ⟨[],well_nil cap,rfl⟩

theorem good_extend (cap : Nat) (f : Int → Fin 4) (l r : List (Fin (4*cap+1)))
    (h : Good cap f (l++r)) : ∃ a : Fin (4*cap+1), Good cap f (l++a::r) := by
  obtain ⟨ps,hw,he⟩ := h
  obtain ⟨L,R,hps,hL,hR⟩ := List.map_eq_append_iff.mp he
  obtain ⟨x,hx⟩ := legal_exists cap L R
  refine ⟨paint cap f x,L++x::R,well_insert cap L R x hx (by rwa [←hps]),?_⟩
  simp [hL,hR]

theorem good_safe (cap : Nat) (f : Int → Fin 4) (hf : StaticASF f) (w : List (Fin (4*cap+1)))
    (h : Good cap f w) : ¬BoundedSquare (2^cap) w := by
  obtain ⟨ps,hw,rfl⟩ := h
  exact well_safe cap f hf ps hw

theorem logarithmic_palette (cap : Nat) (f : Int → Fin 4) (hf : StaticASF f) :
    ∃ P : List (Fin (4*cap+1)) → Prop,
      P [] ∧ (∀ l r, P (l++r) → ∃ a, P (l++a::r)) ∧
      (∀ w, P w → ¬BoundedSquare (2^cap) w) :=
  ⟨Good cap f,good_nil cap f,good_extend cap f,good_safe cap f hf⟩

#print axioms legal_exists
#print axioms run_insert
#print axioms sep_insert
#print axioms well_safe
#print axioms logarithmic_palette
end AbelianLevels150
