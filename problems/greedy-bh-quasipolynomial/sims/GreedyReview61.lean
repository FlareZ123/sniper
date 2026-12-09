import Std
namespace GreedyReview61

-- Literal multiset model: count the positive elements, with zero padding.
def weighted : List Int → List Nat → Int
  | a::w, b::u => a * (b:Int) + weighted w u
  | _, _ => 0

def dot : List Int → List Int → Int
  | a::w, b::e => a*b + dot w e
  | _,_ => 0

def plus (e : List Int) : List Nat := e.map Int.toNat
def minus (e : List Int) : List Nat := e.map (fun x => (-x).toNat)
def diff (u v : List Nat) : List Int := List.zipWith (fun (a b : Nat) => (a:Int)-(b:Int)) u v

def Bh (h : Nat) (w : List Int) : Prop :=
  ∀ u v : List Nat, u.length = w.length → v.length = w.length →
    u.sum ≤ h → v.sum ≤ h → weighted w u = weighted w v → u=v

def Forbidden (h : Nat) (w : List Int) (x : Int) : Prop :=
  ∃ q : Nat, ∃ e : List Int, 1 ≤ q ∧ e.length=w.length ∧
    dot w e = (q:Int)*x ∧ (plus e).sum≤h ∧ (minus e).sum+q≤h

theorem pos_neg (a : Int) : (a.toNat:Int) - ((-a).toNat:Int) = a := by omega

theorem dot_split (w e : List Int) (he : e.length=w.length) :
    dot w e = weighted w (plus e) - weighted w (minus e) := by
  induction w generalizing e with
  | nil => simp [dot,weighted]
  | cons a w ih =>
    cases e with
    | nil => simp at he
    | cons b e =>
      have hlen : e.length=w.length := by simpa using he
      have hh := ih e hlen
      have hb := pos_neg b
      simp [dot,weighted,plus,minus] at hh ⊢
      grind

theorem diff_bounds (u v : List Nat) (h : u.length=v.length) :
    (diff u v).length=u.length ∧ (plus (diff u v)).sum≤u.sum ∧ (minus (diff u v)).sum≤v.sum := by
  induction u generalizing v with
  | nil => cases v <;> simp [diff,plus,minus] at *
  | cons a u ih =>
    cases v with
    | nil => simp at h
    | cons b v =>
      have hlen : u.length=v.length := by simpa using h
      have hh := ih v hlen
      simp [diff,plus,minus] at hh ⊢
      omega

theorem dot_diff (w : List Int) (u v : List Nat) (hu : u.length=w.length) (hv : v.length=w.length) :
    dot w (diff u v) = weighted w u - weighted w v := by
  induction w generalizing u v with
  | nil => simp [dot,weighted]
  | cons a w ih =>
    cases u with
    | nil => simp at hu
    | cons b u =>
      cases v with
      | nil => simp at hv
      | cons c v =>
        have h1 : u.length=w.length := by simpa using hu
        have h2 : v.length=w.length := by simpa using hv
        have hh := ih u v h1 h2
        simp [dot,diff,weighted] at hh ⊢
        grind

theorem forbidden_not_Bh (h : Nat) (w : List Int) (x : Int) : Forbidden h w x → ¬ Bh h (x::w) := by
  rintro ⟨q,e,hq,hlen,heq,hp,hn⟩ hb
  have he := dot_split w e hlen
  have h1 : (0::plus e).length=(x::w).length := by simp [plus,hlen]
  have h2 : (q::minus e).length=(x::w).length := by simp [minus,hlen]
  have h3 : (0::plus e).sum≤h := by simpa using hp
  have h4 : (q::minus e).sum≤h := by simp; omega
  have h5 : weighted (x::w) (0::plus e)=weighted (x::w) (q::minus e) := by
    simp [weighted]; grind
  have hh := hb (0::plus e) (q::minus e) h1 h2 h3 h4 h5
  simp at hh
  omega

theorem collision_of_lt (h : Nat) (w : List Int) (x : Int) (a b : Nat) (u v : List Nat)
    (hab : a<b) (hu : u.length=w.length) (hv : v.length=w.length)
    (hp : a+u.sum≤h) (hn : b+v.sum≤h)
    (he : x*(a:Int)+weighted w u=x*(b:Int)+weighted w v) : Forbidden h w x := by
  have hh := diff_bounds u v (hu.trans hv.symm)
  have hd := dot_diff w u v hu hv
  refine ⟨b-a,diff u v,by omega,by omega,?_,by omega,by omega⟩
  have hc : ((b-a:Nat):Int) = (b:Int)-(a:Int) := by omega
  rw [hc]
  grind

theorem not_Bh_forbidden (h : Nat) (w : List Int) (x : Int) (old : Bh h w) :
    ¬ Bh h (x::w) → Forbidden h w x := by
  classical
  intro bad
  by_cases nf : Forbidden h w x
  · exact nf
  · exfalso
    apply bad
    intro u v hu hv hp hn he
    cases u with
    | nil => simp at hu
    | cons a u =>
      cases v with
      | nil => simp at hv
      | cons b v =>
        simp [weighted] at hu hv hp hn he
        by_cases hh : a=b
        · subst b
          have hh : weighted w u=weighted w v := by omega
          have eq := old u v hu hv (by omega) (by omega) hh
          simp [eq]
        · exfalso
          apply nf
          by_cases hab : a<b
          · exact collision_of_lt h w x a b u v hab hu hv hp hn he
          · exact collision_of_lt h w x b a v u (by omega) hv hu hn hp he.symm

theorem forbidden_iff (h : Nat) (w : List Int) (x : Int) (old : Bh h w) :
    Forbidden h w x ↔ ¬ Bh h (x::w) := ⟨forbidden_not_Bh h w x,not_Bh_forbidden h w x old⟩

-- Local corner lemma: the signed budget grows with the coefficient, and
-- the negative budget decreases. Lift componentwise in the certificate.
theorem one_digit_mono (q c lo d hi : Int) (hq : 0≤q) (hl : lo≤d) (hh : d≤hi) :
    (q*lo+c).toNat≤(q*d+c).toNat ∧ (q*d+c).toNat≤(q*hi+c).toNat ∧
    (- (q*hi+c)).toNat≤(- (q*d+c)).toNat ∧ (- (q*d+c)).toNat≤(- (q*lo+c)).toNat := by
  have h1 := Int.mul_le_mul_of_nonneg_left hl hq
  have h2 := Int.mul_le_mul_of_nonneg_left hh hq
  omega

-- Exact integers from the independent full prefix certificate.
theorem reversal : (62232351390997 : Nat) > 61641902683550 := by decide
#print axioms forbidden_iff
#print axioms one_digit_mono
#print axioms reversal

-- Fully verified exhaustive signed-representation search for upper checks.
def Rep (w : List Int) (z : Int) (P N : Nat) : Prop :=
  ∃ e : List Int, e.length=w.length ∧ dot w e=z ∧ (plus e).sum≤P ∧ (minus e).sum≤N

def Good : List Int → Prop
  | [] => True
  | a::w => 0<a ∧ (∀ b∈w, 0≤b ∧ b≤a) ∧ Good w

theorem weighted_bound (w : List Int) (u : List Nat) (a : Int)
    (_ha : 0≤a) (hw : ∀ b∈w, 0≤b ∧ b≤a) (hu : u.length=w.length) :
    0≤weighted w u ∧ weighted w u≤a*(u.sum:Int) := by
  induction w generalizing u with
  | nil => simp at hu; subst u; simp [weighted]
  | cons b w ih =>
    cases u with
    | nil => simp at hu
    | cons c u =>
      have hb := hw b (by simp)
      have hh := ih u (fun x hx => hw x (by simp [hx])) (by simpa using hu)
      have hc : 0≤(c:Int) := by omega
      have h1 := Int.mul_nonneg hb.1 hc
      have h2 := Int.mul_le_mul_of_nonneg_right hb.2 hc
      simp [weighted]
      grind

theorem dot_budget (w e : List Int) (a : Int) (P N : Nat)
    (ha : 0≤a) (hw : ∀ b∈w, 0≤b ∧ b≤a) (he : e.length=w.length)
    (hp : (plus e).sum≤P) (hn : (minus e).sum≤N) :
    -(N:Int)*a≤dot w e ∧ dot w e≤(P:Int)*a := by
  have h1 := weighted_bound w (plus e) a ha hw (by simp [plus,he])
  have h2 := weighted_bound w (minus e) a ha hw (by simp [minus,he])
  have hh := dot_split w e he
  have h3 := Int.mul_le_mul_of_nonneg_left (show ((plus e).sum:Int)≤(P:Int) by omega) ha
  have h4 := Int.mul_le_mul_of_nonneg_left (show ((minus e).sum:Int)≤(N:Int) by omega) ha
  grind

def lower (a b z : Int) (P N : Nat) : Int := max (-(N:Int)) (-(((P:Int)*b-z)/a))
def upper (a b z : Int) (P N : Nat) : Int := min (P:Int) ((z+(N:Int)*b)/a)

def search : List Int → Int → Nat → Nat → Bool
  | [], z, _, _ => decide (z=0)
  | a::w, z, P, N =>
      if z < -(N:Int)*a ∨ (P:Int)*a < z then false else
      let lo := lower a (w.headD 0) z P N
      let hi := upper a (w.headD 0) z P N
      (List.range (hi-lo+1).toNat).any fun i =>
        let e : Int := lo+(i:Int)
        search w (z-a*e) (P-e.toNat) (N-(-e).toNat)

theorem search_correct (w : List Int) (hw : Good w) (z : Int) (P N : Nat) :
    search w z P N=true ↔ Rep w z P N := by
  induction w generalizing z P N with
  | nil => simp [search,Rep,dot,plus,minus,eq_comm]
  | cons a w ih =>
    have ha : 0<a := hw.1
    have hb : ∀ b∈(a::w), 0≤b ∧ b≤a := by
      intro b h; simp at h; rcases h with rfl|h
      · exact ⟨by omega,by omega⟩
      · exact hw.2.1 b h
    have hw' : Good w := hw.2.2
    have hhead : 0≤w.headD 0 ∧ ∀ b∈w, 0≤b ∧ b≤w.headD 0 := by
      cases w with
      | nil => simp
      | cons c w =>
        have hc : 0<c := hw'.1
        constructor
        · simpa using Int.le_of_lt hc
        · intro b h; simp at h ⊢; rcases h with rfl|h
          · omega
          · exact hw'.2.1 b h
    simp only [search]
    split
    · rename_i hbad
      simp only [Bool.false_eq_true, false_iff]
      rintro ⟨e,he,hz,hp,hn⟩
      have hh := dot_budget (a::w) e a P N (by omega) hb he hp hn
      omega
    · rename_i hgood
      simp only [List.any_eq_true,List.mem_range]
      let lo := lower a (w.headD 0) z P N
      let hi := upper a (w.headD 0) z P N
      have hlo : -(N:Int)≤lo := Int.le_max_left _ _
      have hhi : hi≤(P:Int) := Int.min_le_left _ _
      constructor
      · rintro ⟨i,hi0,hs⟩
        change i<(hi-lo+1).toNat at hi0
        let v : Int := lo+(i:Int)
        have hv1 : v.toNat≤P := by dsimp [v]; omega
        have hv2 : (-v).toNat≤N := by dsimp [v]; omega
        have hrec : Rep w (z-a*v) (P-v.toNat) (N-(-v).toNat) := (ih hw' _ _ _).mp hs
        obtain ⟨e,he,hz,hp,hn⟩ := hrec
        refine ⟨v::e,by simp [he],?_,?_,?_⟩
        · simp [dot,hz]; grind
        · simp [plus] at hp ⊢; omega
        · simp [minus] at hn ⊢; omega
      · rintro ⟨e,he,hz,hp,hn⟩
        cases e with
        | nil => simp at he
        | cons v e =>
          simp [dot,plus,minus] at he hz hp hn
          have hv1 : -(N:Int)≤v := by omega
          have hv2 : v≤(P:Int) := by omega
          have htail := dot_budget w e (w.headD 0) P N hhead.1 hhead.2 he
            (by simp [plus]; omega) (by simp [minus]; omega)
          have hprod1 : (-v)*a ≤ (P:Int)*w.headD 0-z := by grind
          have hprod2 : v*a ≤ z+(N:Int)*w.headD 0 := by grind
          have hd1 := (Int.le_ediv_iff_mul_le ha).mpr hprod1
          have hd2 := (Int.le_ediv_iff_mul_le ha).mpr hprod2
          have hlow : lo≤v := Int.max_le.mpr ⟨hv1,by omega⟩
          have hhigh : v≤hi := Int.le_min.mpr ⟨hv2,hd2⟩
          let i : Nat := (v-lo).toNat
          have hcast : lo+(i:Int)=v := by dsimp [i]; omega
          refine ⟨i,?_,?_⟩
          · change i<(hi-lo+1).toNat
            dsimp [i]; omega
          · change search w (z-a*(lo+(i:Int))) (P-(lo+(i:Int)).toNat) (N-(-(lo+(i:Int))).toNat)=true
            rw [hcast]
            apply (ih hw' _ _ _).mpr
            refine ⟨e,he,by grind,?_,?_⟩
            · simp [plus]; omega
            · simp [minus]; omega

-- The literal forbidden condition is decided by at most h exact searches.
def forbiddenSearch (h : Nat) (w : List Int) (x : Int) : Bool :=
  (List.range h).any fun i => search w ((i+1:Int)*x) h (h-(i+1))

theorem forbiddenSearch_correct (h : Nat) (w : List Int) (x : Int) (hw : Good w) :
    forbiddenSearch h w x = true ↔ Forbidden h w x := by
  simp only [forbiddenSearch,List.any_eq_true,List.mem_range]
  constructor
  · rintro ⟨i,hi,hs⟩
    obtain ⟨e,he,hz,hp,hn⟩ := (search_correct w hw ((i+1:Int)*x) h (h-(i+1))).mp hs
    refine ⟨i+1,e,by omega,he,?_,hp,by omega⟩
    simpa using hz
  · rintro ⟨q,e,hq,he,hz,hp,hn⟩
    refine ⟨q-1,by omega,?_⟩
    apply (search_correct w hw _ _ _).mpr
    have hq' : ((q-1:Nat):Int)+1=(q:Int) := by omega
    refine ⟨e,he,?_,hp,by omega⟩
    rw [hq',hz]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem upper311 : ¬ Forbidden 311 [520768198705,3148494648,15185664,97033,312,1] 62232351390997 := by
  have hg : Good [520768198705,3148494648,15185664,97033,312,1] := by simp [Good]
  intro h
  have hh := (forbiddenSearch_correct 311 _ _ hg).mpr h
  have hf : forbiddenSearch 311 [520768198705,3148494648,15185664,97033,312,1] 62232351390997=false := by decide
  simp [hf] at hh

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem upper312 : ¬ Forbidden 312 [529508359361,3184057709,15283477,97657,313,1] 61641902683550 := by
  have hg : Good [529508359361,3184057709,15283477,97657,313,1] := by simp [Good]
  intro h
  have hh := (forbiddenSearch_correct 312 _ _ hg).mpr h
  have hf : forbiddenSearch 312 [529508359361,3184057709,15283477,97657,313,1] 61641902683550=false := by decide
  simp [hf] at hh

#print axioms search_correct
#print axioms forbiddenSearch_correct
#print axioms upper311
#print axioms upper312

end GreedyReview61
