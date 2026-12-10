import Std

/-! Arbitrary-rule density recurrence and even-length joining obstruction.
The generic counting lemmas are the same elementary list incidence argument
as PathUpper9; this file is standalone (only Std). -/
namespace PathLength19
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev End (q : Nat) := Fin q → List (Fin q)
abbrev Rule (q : Nat) := Fin q → Fin q → List (Fin q)
abbrev State (q : Nat) := Fin q → List (Fin q)

theorem flat_lower {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, k ≤ (f a).length) : k * xs.length ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

theorem flat_upper {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, (f a).length ≤ k) : (xs.flatMap f).length ≤ k * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

def edges {q : Nat} (bs : List (Fin q)) (R : State q) : List (Fin q × Fin q) :=
  bs.flatMap (fun b => (R b).map (fun a => (a,b)))

theorem edges_nodup {q : Nat} (bs : List (Fin q)) (R : State q)
    (hb : bs.Nodup) (hR : ∀ b, (R b).Nodup) : (edges bs R).Nodup := by
  induction bs with
  | nil => simp [edges]
  | cons b bs ih =>
    obtain ⟨hb0,hbs⟩ := List.nodup_cons.mp hb
    have H : ((R b).map (fun a => (a,b))).Nodup := by
      rw [List.Nodup, List.pairwise_map]
      apply List.Pairwise.imp (R := fun a a' => a ≠ a') (S := fun a a' => (a,b) ≠ (a',b)) _ (hR b)
      intro a a' hn he
      exact hn (congrArg Prod.fst he)
    rw [edges, List.flatMap_cons, List.nodup_append]
    refine ⟨H, ih hbs, ?_⟩
    intro u hu v hv eq
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b',hb',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨a',ha',rfl⟩ := List.mem_map.mp hv
    have he : b = b' := congrArg Prod.snd eq
    exact hb0 (he ▸ hb')

def covered {q : Nat} (G : End q) : List (Fin q × Fin q) :=
  (List.finRange q).flatMap (fun a => (G a).map (fun b => (a,b)))

theorem double_count {q s k : Nat} (bs : List (Fin q)) (R : State q) (G : End q)
    (hb : bs.Nodup) (hR : ∀ b, (R b).Nodup) (hlo : ∀ b ∈ bs, k ≤ (R b).length)
    (hcap : ∀ a, (G a).length ≤ s)
    (hall : ∀ b ∈ bs, ∀ a ∈ R b, b ∈ G a) : k * bs.length ≤ s * q := by
  have sub : edges bs R ⊆ covered G := by
    intro x hx
    obtain ⟨b,hb',hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    exact List.mem_flatMap.mpr ⟨a,List.mem_finRange a,List.mem_map.mpr ⟨b,hall b hb' a ha,rfl⟩⟩
  have low := flat_lower bs (fun b => (R b).map (fun a => (a,b))) k (by simpa using hlo)
  have up := flat_upper (List.finRange q) (fun a => (G a).map (fun b => (a,b))) s (by simpa using fun a (_ : a ∈ List.finRange q) => hcap a)
  have mid := (edges_nodup bs R hb hR).length_le_of_subset sub
  exact Nat.le_trans low (Nat.le_trans mid (by simpa [covered] using up))

def init {q : Nat} (F : End q) (b : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun a => decide (a ≠ b ∧ a ∉ F b))

def next {q : Nat} (R : State q) (G : Rule q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c ∧ ∃ a : Fin q, a ∈ R b ∧ b ∉ G a c))

def bad {q : Nat} (R : State q) (G : Rule q) (c : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => decide (b ≠ c ∧ ∀ a : Fin q, a ∈ R b → b ∈ G a c))

def step (q s t : Nat) : Nat := if t=0 then 0 else q-1-s*q/t

theorem init_dense (q s : Nat) (F : End q) (hcap : ∀ b, (F b).length ≤ s) :
    ∀ b, (init F b).Nodup ∧ q-1-s ≤ (init F b).length := by
  intro b
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  have sub : List.finRange q ⊆ [b] ++ F b ++ init F b := by
    intro a ha
    by_cases h : a = b
    · simp [h]
    by_cases hF : a ∈ F b
    · simp [hF]
    simp [init, h, hF, List.mem_finRange]
  have h := (List.nodup_finRange q).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  have hh := hcap b
  omega

theorem next_dense (q s t : Nat) (R : State q) (G : Rule q)
    (hR : ∀ b, (R b).Nodup ∧ t ≤ (R b).length) (hcap : ∀ a c, (G a c).length ≤ s) :
    ∀ c, (next R G c).Nodup ∧ step q s t ≤ (next R G c).length := by
  intro c
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  by_cases ht : t=0
  · simp [step,ht]
  have hpos : 0 < t := by omega
  have hb : (bad R G c).Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hbad : ∀ b ∈ bad R G c, ∀ a ∈ R b, b ∈ G a c := by
    intro b hb a ha
    have h : b ≠ c ∧ ∀ a, a ∈ R b → b ∈ G a c := by simpa [bad,List.mem_finRange] using hb
    exact h.2 a ha
  have hc := double_count (bad R G c) R (fun a => G a c) hb (fun b => (hR b).1)
    (fun b _ => (hR b).2) (fun a => hcap a c) hbad
  have hc' : (bad R G c).length * t ≤ s*q := by simpa [Nat.mul_comm] using hc
  have hbnd : (bad R G c).length ≤ s*q/t := (Nat.le_div_iff_mul_le hpos).2 hc'
  have sub : List.finRange q ⊆ [c] ++ bad R G c ++ next R G c := by
    intro b hb
    by_cases h : b = c
    · simp [h]
    by_cases hwin : ∃ a : Fin q, a ∈ R b ∧ b ∉ G a c
    · simp [next, h, hwin, List.mem_finRange]
    · have hmiss : ∀ a : Fin q, a ∈ R b → b ∈ G a c := by
        intro a ha
        apply Classical.byContradiction
        intro hn
        exact hwin ⟨a,ha,hn⟩
      simp [bad,h,List.mem_finRange]
      exact Or.inl hmiss
  have h := (List.nodup_finRange q).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  simp [step,ht]
  omega

def density (q s : Nat) : Nat → Nat
  | 0 => q-1-s
  | k+1 => step q s (density q s k)

def states {q : Nat} (F : End q) : List (Rule q) → State q
  | [] => init F
  | G :: gs => next (states F gs) G

def Reach {q : Nat} (F : End q) : List (Rule q) → Fin q → Fin q → Prop
  | [], a,b => a ≠ b ∧ a ∉ F b
  | G :: gs, b,c => b ≠ c ∧ ∃ a, Reach F gs a b ∧ b ∉ G a c

theorem state_semantics {q : Nat} (F : End q) (gs : List (Rule q)) (a b : Fin q) :
    a ∈ states F gs b ↔ Reach F gs a b := by
  induction gs generalizing a b with
  | nil => simp [states,Reach,init,List.mem_finRange]
  | cons G gs ih => simp [states,Reach,next,List.mem_finRange,ih]

theorem states_dense (q s : Nat) (F : End q) (gs : List (Rule q))
    (hF : ∀ a, (F a).length ≤ s) (hgs : ∀ G ∈ gs, ∀ a c, (G a c).length ≤ s) :
    ∀ b, (states F gs b).Nodup ∧ density q s gs.length ≤ (states F gs b).length := by
  induction gs with
  | nil => simpa [states,density] using init_dense q s F hF
  | cons G gs ih =>
    simpa [states,density] using next_dense q s (density q s gs.length) (states F gs) G
      (ih (fun g hg => hgs g (by simp [hg]))) (hgs G (by simp))

theorem reach_ne {q : Nat} (F : End q) (gs : List (Rule q)) (a b : Fin q)
    (h : Reach F gs a b) : a ≠ b := by
  cases gs <;> exact h.1

def diag {q : Nat} : List (Fin q × Fin q) := (List.finRange q).map (fun a => (a,a))
def full {q : Nat} : List (Fin q × Fin q) :=
  (List.finRange q).flatMap (fun b => (List.finRange q).map (fun a => (a,b)))

theorem diag_nodup (q : Nat) : (@diag q).Nodup := by
  unfold diag
  rw [List.Nodup,List.pairwise_map]
  apply List.Pairwise.imp (R := fun a a' => a ≠ a') (S := fun a a' => (a,a) ≠ (a',a')) _ (List.nodup_finRange q)
  intro a a' hn he
  exact hn (congrArg Prod.fst he)

theorem swap_nodup {q : Nat} (L : List (Fin q × Fin q)) (h : L.Nodup) :
    (L.map Prod.swap).Nodup := by
  rw [List.Nodup,List.pairwise_map]
  apply List.Pairwise.imp (R := fun a a' => a ≠ a') (S := fun a a' => a.swap ≠ a'.swap) _ h
  intro a a' hn he
  exact hn (by simpa using congrArg Prod.swap he)

theorem join_dense (q s : Nat) (hq : 0<q) (F H : End q) (ls rs : List (Rule q))
    (hF : ∀ a, (F a).length ≤ s) (hH : ∀ a, (H a).length ≤ s)
    (hls : ∀ G ∈ ls, ∀ a c, (G a c).length ≤ s) (hrs : ∀ G ∈ rs, ∀ a c, (G a c).length ≤ s)
    (hd : q ≤ density q s ls.length+density q s rs.length) :
    ∃ a b, Reach F ls a b ∧ Reach H rs b a := by
  classical
  let L := edges (List.finRange q) (states F ls)
  let R := (edges (List.finRange q) (states H rs)).map Prod.swap
  have hl := states_dense q s F ls hF hls
  have hr := states_dense q s H rs hH hrs
  have hLn : L.Nodup := edges_nodup _ _ (List.nodup_finRange q) (fun b => (hl b).1)
  have hRn : R.Nodup := swap_nodup _ (edges_nodup _ _ (List.nodup_finRange q) (fun b => (hr b).1))
  have hLm : ∀ a b, (a,b) ∈ L ↔ Reach F ls a b := by
    intro a b
    simp only [L,edges,List.mem_flatMap,List.mem_map,List.mem_finRange,true_and,Prod.mk.injEq,state_semantics]
    constructor
    · rintro ⟨x,y,h,rfl,rfl⟩
      exact h
    · intro h
      exact ⟨b,a,h,rfl,rfl⟩
  have hRm : ∀ a b, (a,b) ∈ R ↔ Reach H rs b a := by
    intro a b
    simp only [R,edges,List.mem_flatMap,List.mem_map,List.mem_finRange,true_and,Prod.mk.injEq,state_semantics]
    constructor
    · rintro ⟨p,hp,he⟩
      rcases hp with ⟨x,y,h,rfl⟩
      cases he
      exact h
    · intro h
      exact ⟨(b,a),⟨a,b,h,rfl⟩,rfl⟩
  apply Classical.byContradiction
  intro hn
  have hLR : (L++R).Nodup := by
    rw [List.nodup_append]
    refine ⟨hLn,hRn,?_⟩
    intro u hu v hv he
    subst v
    rcases u with ⟨a,b⟩
    exact hn ⟨a,b,(hLm a b).mp hu,(hRm a b).mp hv⟩
  have hAll : (L++R++(@diag q)).Nodup := by
    rw [List.nodup_append]
    refine ⟨hLR,diag_nodup q,?_⟩
    intro u hu v hv he
    subst v
    rcases u with ⟨a,b⟩
    have hab : a=b := by simpa [diag,List.mem_map] using hv
    rcases List.mem_append.mp hu with hm|hm
    · exact reach_ne F ls a b ((hLm a b).mp hm) hab
    · exact reach_ne H rs b a ((hRm a b).mp hm) hab.symm
  have sub : L++R++(@diag q) ⊆ @full q := by
    intro x hx
    rcases x with ⟨a,b⟩
    exact List.mem_flatMap.mpr ⟨b,List.mem_finRange b,List.mem_map.mpr ⟨a,List.mem_finRange a,rfl⟩⟩
  have hlen := hAll.length_le_of_subset sub
  have hf : (@full q).length ≤ q*q := by
    unfold full
    simpa using flat_upper (List.finRange q) (fun b => (List.finRange q).map (fun a => (a,b))) q (by simp)
  have hdiag : (@diag q).length=q := by simp [diag]
  have hL : density q s ls.length*q ≤ L.length := by
    simpa [L,edges] using flat_lower (List.finRange q) (fun b => (states F ls b).map (fun a => (a,b))) (density q s ls.length) (by simpa using fun b (_ : b ∈ List.finRange q) => (hl b).2)
  have hR : density q s rs.length*q ≤ R.length := by
    simpa [R,edges] using flat_lower (List.finRange q) (fun b => (states H rs b).map (fun a => (a,b))) (density q s rs.length) (by simpa using fun b (_ : b ∈ List.finRange q) => (hr b).2)
  have hm := Nat.mul_le_mul_right q hd
  rw [Nat.add_mul] at hm
  simp only [List.length_append,hdiag] at hlen
  omega

-- Exact midpoint comparison and unit decrement band, verified without reals.
theorem step_mono (q s t u : Nat) (h : t ≤ u) : step q s t ≤ step q s u := by
  by_cases ht : t=0
  · simp [step,ht]
  have hu : u≠0 := by omega
  unfold step
  rw [if_neg ht,if_neg hu]
  exact Nat.sub_le_sub_left (Nat.div_le_div_left h (by omega)) _

theorem unit_step (s v : Nat) (hs : 0<s) (hv : 0<v) (hvs : v≤s)
    (hband : v*v ≤ 2*s) : step (4*s) s (2*s+v)=2*s+v-1 := by
  have hden : 0<2*s+v := by omega
  have hmul : (2*s-v)*(2*s+v)+v*v = s*(4*s) := by
    have he : 2*s-v+v=2*s := by omega
    calc
      (2*s-v)*(2*s+v)+v*v = (2*s-v)*(2*s)+((2*s-v)+v)*v := by simp [Nat.add_mul,Nat.mul_add,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
      _ = (2*s-v)*(2*s)+(2*s)*v := by rw [he]
      _ = (2*s-v+v)*(2*s) := by rw [Nat.add_mul,Nat.mul_comm (2*s) v]
      _ = s*(4*s) := by rw [he]; simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
  have hlo : (2*s-v)*(2*s+v) ≤ s*(4*s) := by omega
  have hup : s*(4*s) < (2*s-v+1)*(2*s+v) := by
    rw [Nat.add_mul, Nat.one_mul]
    omega
  have hdivlo := (Nat.le_div_iff_mul_le hden).2 hlo
  have hdivhi := (Nat.div_lt_iff_lt_mul hden).2 hup
  have hdiv : s*(4*s)/(2*s+v)=2*s-v := by omega
  unfold step
  rw [if_neg (show 2*s+v≠0 by omega),hdiv]
  omega

theorem density_band (s a k : Nat) (hs : 0<s) (ha : a+1≤s) (hband : a*a≤2*s)
    (hk : k≤a) : 2*s+a-k ≤ density (4*s) s k := by
  induction k with
  | zero => simp [density]; omega
  | succ k ih =>
    have hk' : k≤a := by omega
    have hv : 0<a-k := by omega
    have hvs : a-k≤s := by omega
    have hsq : (a-k)*(a-k)≤2*s :=
      Nat.le_trans (Nat.mul_le_mul (by omega) (by omega)) hband
    have hd := ih hk'
    have hdc : 2*s+(a-k) ≤ density (4*s) s k := by omega
    have hm := step_mono (4*s) s _ _ hdc
    rw [unit_step s (a-k) hs hv hvs hsq] at hm
    simp [density]
    omega

theorem path_band_losing (s a : Nat) (hs : 0<s) (ha : a+1≤s) (hband : a*a≤2*s)
    (F H : End (4*s)) (ls rs : List (Rule (4*s)))
    (hl : ls.length=a) (hr : rs.length=a)
    (hF : ∀ b, (F b).length≤s) (hH : ∀ b, (H b).length≤s)
    (hls : ∀ G ∈ ls, ∀ b c, (G b c).length≤s) (hrs : ∀ G ∈ rs, ∀ b c, (G b c).length≤s) :
    ∃ b c, Reach F ls b c ∧ Reach H rs c b := by
  have hd := density_band s a a hs ha hband (by omega)
  apply join_dense (4*s) s (by omega) F H ls rs hF hH hls hrs
  rw [hl,hr]
  omega

/-! Restricted support for a fixed endpoint, used for the cycle bootstrap. -/
theorem support_count {q s k : Nat} (bs S : List (Fin q)) (R : State q) (G : End q)
    (hb : bs.Nodup) (hR : ∀ b, (R b).Nodup) (hlo : ∀ b ∈ bs, k ≤ (R b).length)
    (hcap : ∀ a, (G a).length ≤ s)
    (hsup : ∀ b ∈ bs, ∀ a ∈ R b, a ∈ S)
    (hall : ∀ b ∈ bs, ∀ a ∈ R b, b ∈ G a) : k * bs.length ≤ s * S.length := by
  let cover := S.flatMap (fun a => (G a).map (fun b => (a,b)))
  have sub : edges bs R ⊆ cover := by
    intro x hx
    obtain ⟨b,hb',hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    exact List.mem_flatMap.mpr ⟨a,hsup b hb' a ha,List.mem_map.mpr ⟨b,hall b hb' a ha,rfl⟩⟩
  have low := flat_lower bs (fun b => (R b).map (fun a => (a,b))) k (by simpa using hlo)
  have up := flat_upper S (fun a => (G a).map (fun b => (a,b))) s (by simpa using fun a (_ : a ∈ S) => hcap a)
  have mid := (edges_nodup bs R hb hR).length_le_of_subset sub
  exact Nat.le_trans low (Nat.le_trans mid up)

def fixedInit {q : Nat} (A : List (Fin q)) (a : Fin q) (F : Rule q) (c : Fin q) : List (Fin q) :=
  A.filter (fun b => decide (b ≠ c ∧ b ∉ F a c))

theorem fixed_init_dense {q s : Nat} (A : List (Fin q)) (a : Fin q) (F : Rule q)
    (hn : A.Nodup) (hF : ∀ u v, (F u v).length≤s) (c : Fin q) :
    (fixedInit A a F c).Nodup ∧ A.length-1-s ≤ (fixedInit A a F c).length := by
  refine ⟨List.Pairwise.filter _ hn,?_⟩
  have sub : A ⊆ [c]++F a c++fixedInit A a F c := by
    intro b hb
    by_cases h : b=c
    · simp [h]
    by_cases hm : b ∈ F a c
    · simp [hm]
    simp [fixedInit,h,hm,hb]
  have hc := hn.length_le_of_subset sub
  simp only [List.length_append,List.length_cons,List.length_nil] at hc
  have hh := hF a c
  omega

theorem next_supported {q s t : Nat} (R : State q) (G : Rule q) (S : List (Fin q))
    (ht : 0<t) (hR : ∀ b, (R b).Nodup ∧ t≤(R b).length)
    (hsup : ∀ b a, a ∈ R b → a ∈ S) (hcap : ∀ a c, (G a c).length≤s) (c : Fin q) :
    (next R G c).Nodup ∧ q-1-s*S.length/t ≤ (next R G c).length := by
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  have hb : (bad R G c).Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hbad : ∀ b ∈ bad R G c, ∀ a ∈ R b, b ∈ G a c := by
    intro b hb a ha
    have h : b ≠ c ∧ ∀ a, a ∈ R b → b ∈ G a c := by simpa [bad,List.mem_finRange] using hb
    exact h.2 a ha
  have hc := support_count (bad R G c) S R (fun a => G a c) hb (fun b => (hR b).1)
    (fun b _ => (hR b).2) (fun a => hcap a c) (fun b _ a ha => hsup b a ha) hbad
  have hc' : (bad R G c).length*t ≤ s*S.length := by simpa [Nat.mul_comm] using hc
  have hbnd := (Nat.le_div_iff_mul_le ht).2 hc'
  have sub : List.finRange q ⊆ [c]++bad R G c++next R G c := by
    intro b hb
    by_cases h : b=c
    · simp [h]
    by_cases hwin : ∃ a : Fin q, a ∈ R b ∧ b ∉ G a c
    · simp [next,h,hwin,List.mem_finRange]
    · have hmiss : ∀ a : Fin q, a ∈ R b → b ∈ G a c := by
        intro a ha
        apply Classical.byContradiction
        intro hn
        exact hwin ⟨a,ha,hn⟩
      simp [bad,h,List.mem_finRange]
      exact Or.inl hmiss
  have h := (List.nodup_finRange q).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  omega

theorem terminal_supported {q s t : Nat} (R : State q) (G : End q) (B S : List (Fin q))
    (hB : B.Nodup) (hR : ∀ b, (R b).Nodup ∧ t≤(R b).length)
    (hsup : ∀ b a, a ∈ R b → a ∈ S) (hcap : ∀ a, (G a).length≤s)
    (hstrict : s*S.length<t*B.length) : ∃ b ∈ B, ∃ a ∈ R b, b ∉ G a := by
  apply Classical.byContradiction
  intro hn
  have hall : ∀ b ∈ B, ∀ a ∈ R b, b ∈ G a := by
    intro b hb a ha
    apply Classical.byContradiction
    intro hm
    exact hn ⟨b,hb,a,ha,hm⟩
  have hc := support_count B S R G hB (fun b => (hR b).1) (fun b _ => (hR b).2)
    hcap (fun b _ a ha => hsup b a ha) hall
  omega

#print axioms support_count
#print axioms fixed_init_dense
#print axioms next_supported
#print axioms terminal_supported
#print axioms next_dense
#print axioms states_dense
#print axioms join_dense
#print axioms unit_step
#print axioms density_band
#print axioms path_band_losing
end PathLength19
