import Std

namespace SimisTransport62
set_option maxHeartbeats 800000

/-- A k-unit 2x2 transportation table. Rows A,E; columns B,D.
    v = AB, q = AD, p = EB, u = ED. -/
def Table (A B D E k p q u v : Nat) : Prop :=
  p+q+u+v=k ∧ q+v≤A ∧ p+v≤B ∧ q+u≤D ∧ p+u≤E

def needU (A B k : Nat) : Nat := k-(A+B)
def needV (D E k : Nat) : Nat := k-(D+E)

theorem table_lower (A B D E k p q u v : Nat)
    (h : Table A B D E k p q u v) :
    k≤A+E ∧ k≤B+D ∧ needU A B k≤u ∧ needV D E k≤v := by
  unfold Table at h
  unfold needU needV
  omega

theorem interval_sum (la lb ha hb : Nat) (hla : la≤ha) (hlb : lb≤hb)
    (S : Nat) (hs0 : la+lb≤S) (hs1 : S≤ha+hb) :
    ∃ a b, la≤a ∧ a≤ha ∧ lb≤b ∧ b≤hb ∧ a+b=S := by
  refine ⟨max la (S-hb), S-max la (S-hb), ?_⟩
  omega

theorem clamp (L H k : Nat) (h : L≤H) :
    ∃ S, L≤S ∧ S≤H ∧ k-S=k-H ∧ S-k=L-k := by
  exact ⟨min H (max L k), by omega, by omega, by omega, by omega⟩

theorem margin_table (A B D E k a b S : Nat)
    (ha : a≤A) (hb : b≤B) (hak : a≤k) (hbk : b≤k)
    (haE : k≤a+E) (hbD : k≤b+D) (hab : a+b=S) :
    ∃ p q u v, Table A B D E k p q u v ∧ u=k-S ∧ v=S-k ∧ (u=0 ∨ v=0) := by
  refine ⟨b-(S-k), a-(S-k), k-S, S-k, ?_, rfl, rfl, by omega⟩
  unfold Table
  omega

/-- Both diagonal lower bounds can be attained simultaneously, by choosing
    the two marginals' sum closest to k in its attainable interval. -/
theorem table_exact (A B D E k : Nat) (hAE : k≤A+E) (hBD : k≤B+D) :
    ∃ p q u v, Table A B D E k p q u v ∧
      u=needU A B k ∧ v=needV D E k ∧ (u=0 ∨ v=0) := by
  have ha0 : k-E≤min A k := by omega
  have hb0 : k-D≤min B k := by omega
  have hLH := Nat.add_le_add ha0 hb0
  obtain ⟨S,hs0,hs1,hsu,hsv⟩ := clamp _ _ k hLH
  obtain ⟨a,b,ha2,ha1,hb2,hb1,hab⟩ := interval_sum _ _ _ _ ha0 hb0 S hs0 hs1
  have haA : a≤A := Nat.le_trans ha1 (Nat.min_le_left _ _)
  have hbB : b≤B := Nat.le_trans hb1 (Nat.min_le_left _ _)
  have hak : a≤k := Nat.le_trans ha1 (Nat.min_le_right _ _)
  have hbk : b≤k := Nat.le_trans hb1 (Nat.min_le_right _ _)
  have haE : k≤a+E := by omega
  have hbD : k≤b+D := by omega
  obtain ⟨p,q,u,v,ht,hu,hv,hz⟩ := margin_table A B D E k a b S haA hbB hak hbk haE hbD hab
  have hhi : k-(min A k+min B k)=needU A B k := by
    clear ha0 hb0 hLH hs0 hs1 hsu hsv ha1 ha2 hb1 hb2 hab haA hbB hak hbk haE hbD ht hu hv hz
    unfold needU
    omega
  have hlo : (k-E+(k-D))-k=needV D E k := by
    clear ha0 hb0 hLH hs0 hs1 hsu hsv ha1 ha2 hb1 hb2 hab haA hbB hak hbk haE hbD ht hu hv hz
    unfold needV
    omega
  exact ⟨p,q,u,v,ht,hu.trans (hsu.trans hhi),hv.trans (hsv.trans hlo),hz⟩

/-- Abstract fresh-variable membership predicates for powers of two ideals.
    Downward closure is exactly I^(n+1) subset I^n (ordinary powers).
    Since at most one diagonal is required, the two budgets never compete. -/
theorem resource_exact (A B D E k : Nat) (U V : Nat → Prop)
    (hU : ∀ i j, i≤j → U j → U i)
    (hV : ∀ i j, i≤j → V j → V i) :
    (∃ p q u v, Table A B D E k p q u v ∧
      U u ∧ V v ∧ (u=0 ∨ v=0)) ↔
    (k≤A+E ∧ k≤B+D ∧ U (needU A B k) ∧ V (needV D E k)) := by
  constructor
  · rintro ⟨p,q,u,v,ht,hu,hv,_⟩
    obtain ⟨ha,hb,hlu,hlv⟩ := table_lower A B D E k p q u v ht
    exact ⟨ha,hb,hU _ _ hlu hu,hV _ _ hlv hv⟩
  · rintro ⟨ha,hb,hu,hv⟩
    obtain ⟨p,q,u,v,ht,hu',hv',hz⟩ := table_exact A B D E k ha hb
    exact ⟨p,q,u,v,ht,hu' ▸ hu,hv' ▸ hv,hz⟩

/-- Arbitrary positive weights r,s on the two diagonals. This theorem uses
    the transportation construction, not the original deficit allocation. -/
theorem weighted_exact (A B C D E k r s : Nat) :
    (∃ p q u v, Table A B D E k p q u v ∧ r*u+s*v≤C) ↔
    (k≤A+E ∧ k≤B+D ∧ r*needU A B k+s*needV D E k≤C) := by
  constructor
  · rintro ⟨p,q,u,v,ht,hc⟩
    obtain ⟨ha,hb,hu,hv⟩ := table_lower A B D E k p q u v ht
    exact ⟨ha,hb,Nat.le_trans (Nat.add_le_add (Nat.mul_le_mul_left r hu) (Nat.mul_le_mul_left s hv)) hc⟩
  · rintro ⟨ha,hb,hc⟩
    obtain ⟨p,q,u,v,ht,hu,hv,_⟩ := table_exact A B D E k ha hb
    exact ⟨p,q,u,v,ht,by rwa [hu,hv]⟩

theorem cuts_exact (A B C D E k r s : Nat) (hr : 0<r) (hs : 0<s) :
    (∃ p q u v, Table A B D E k p q u v ∧ r*u+s*v≤C) ↔
    (k≤A+E ∧ k≤B+D ∧ k≤A+B+C/r ∧ k≤D+E+C/s) := by
  rw [weighted_exact]
  constructor
  · rintro ⟨ha,hb,hc⟩
    have hu : r*needU A B k≤C := by omega
    have hv : s*needV D E k≤C := by omega
    have hud := (Nat.le_div_iff_mul_le hr).2 (by simpa [Nat.mul_comm] using hu)
    have hvd := (Nat.le_div_iff_mul_le hs).2 (by simpa [Nat.mul_comm] using hv)
    unfold needU at hud
    unfold needV at hvd
    omega
  · rintro ⟨ha,hb,hu,hv⟩
    have hud : needU A B k≤C/r := by
      unfold needU
      exact Nat.sub_le_iff_le_add'.2 hu
    have hvd : needV D E k≤C/s := by
      unfold needV
      exact Nat.sub_le_iff_le_add'.2 hv
    have hu' := (Nat.le_div_iff_mul_le hr).1 hud
    have hv' := (Nat.le_div_iff_mul_le hs).1 hvd
    have hzero : needU A B k=0 ∨ needV D E k=0 := by unfold needU needV; omega
    refine ⟨ha,hb,?_⟩
    rcases hzero with h|h
    · simpa [h,Nat.mul_comm] using hv'
    · simpa [h,Nat.mul_comm] using hu'

#print axioms table_lower
#print axioms table_exact
#print axioms resource_exact
#print axioms weighted_exact
#print axioms cuts_exact
end SimisTransport62

namespace SimisLiteral62
open SimisTransport62

/-- The actual four minimal generators of the five-variable example. -/
inductive Edge where
  | be | ad | cde | cab
  deriving DecidableEq, Repr

structure Mono where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  deriving DecidableEq, Repr

def mul (x y : Mono) : Mono := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d,x.e+y.e⟩
def one : Mono := ⟨0,0,0,0,0⟩
def gen (r s : Nat) : Edge → Mono
  | .be => ⟨0,1,0,0,1⟩
  | .ad => ⟨1,0,0,1,0⟩
  | .cde => ⟨0,0,r,1,1⟩
  | .cab => ⟨1,1,s,0,0⟩

def prod (r s : Nat) : List Edge → Mono
  | [] => one
  | i::is => mul (gen r s i) (prod r s is)

def divs (x y : Mono) : Prop := x.a≤y.a ∧ x.b≤y.b ∧ x.c≤y.c ∧ x.d≤y.d ∧ x.e≤y.e

def Power (r s k : Nat) (x : Mono) : Prop :=
  ∃ w : List Edge, w.length=k ∧ divs (prod r s w) x

def cnt (w : List Edge) (i : Edge) : Nat := w.count i

def monCounts (r s p q u v : Nat) : Mono := ⟨q+v,p+v,r*u+s*v,q+u,p+u⟩

theorem word_counts (r s : Nat) (w : List Edge) :
    cnt w .be+cnt w .ad+cnt w .cde+cnt w .cab=w.length ∧
    prod r s w=monCounts r s (cnt w .be) (cnt w .ad) (cnt w .cde) (cnt w .cab) := by
  induction w with
  | nil => simp [cnt, prod, one, monCounts]
  | cons i w ih =>
    rcases ih with ⟨hl,hm⟩
    cases i <;> simp [cnt,prod,hm,mul,gen,monCounts,Nat.mul_add] at * <;>
      constructor <;> first | omega | (congr 1 <;> omega)

theorem realize_counts (p q u v : Nat) : ∃ w : List Edge,
    w.length=p+q+u+v ∧ cnt w .be=p ∧ cnt w .ad=q ∧ cnt w .cde=u ∧ cnt w .cab=v := by
  refine ⟨List.replicate p Edge.be ++ List.replicate q Edge.ad ++ List.replicate u Edge.cde ++ List.replicate v Edge.cab, ?_⟩
  simp [cnt,List.count_append,List.count_replicate,Nat.add_assoc]

theorem literal_pack (r s k : Nat) (x : Mono) : Power r s k x ↔
    ∃ p q u v, Table x.a x.b x.d x.e k p q u v ∧ r*u+s*v≤x.c := by
  constructor
  · rintro ⟨w,hw,hd⟩
    obtain ⟨hl,hm⟩ := word_counts r s w
    rw [hm] at hd
    refine ⟨cnt w .be,cnt w .ad,cnt w .cde,cnt w .cab,?_⟩
    unfold Table divs monCounts at *
    exact ⟨⟨hl.trans hw,hd.1,hd.2.1,hd.2.2.2.1,hd.2.2.2.2⟩,hd.2.2.1⟩
  · rintro ⟨p,q,u,v,ht,hc⟩
    obtain ⟨w,hl,hp,hq,hu,hv⟩ := realize_counts p q u v
    obtain ⟨_,hm⟩ := word_counts r s w
    rw [hp,hq,hu,hv] at hm
    refine ⟨w,hl.trans ht.1,?_⟩
    rw [hm]
    exact ⟨ht.2.1,ht.2.2.1,hc,ht.2.2.2.1,ht.2.2.2.2⟩

theorem literal_cuts (r s k : Nat) (x : Mono) (hr : 0<r) (hs : 0<s) : Power r s k x ↔
    k≤x.a+x.e ∧ k≤x.b+x.d ∧ k≤x.a+x.b+x.c/r ∧ k≤x.d+x.e+x.c/s := by
  rw [literal_pack]
  exact cuts_exact _ _ _ _ _ _ _ _ hr hs

/-- A mask encodes a coordinate prime. Its local exponent monoid inverts
    all coordinates not selected by the mask. -/
structure Mask where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  e : Bool
  deriving DecidableEq, Repr

def maskDiv (m : Mask) (x y : Mono) : Prop :=
  (m.a=true → x.a≤y.a) ∧ (m.b=true → x.b≤y.b) ∧ (m.c=true → x.c≤y.c) ∧
  (m.d=true → x.d≤y.d) ∧ (m.e=true → x.e≤y.e)

def LocalPower (r s k : Nat) (m : Mask) (x : Mono) : Prop :=
  ∃ w : List Edge, w.length=k ∧ maskDiv m (prod r s w) x

def mBD : Mask := ⟨false,true,false,true,false⟩
def mAE : Mask := ⟨true,false,false,false,true⟩
def mABC : Mask := ⟨true,true,true,false,false⟩
def mCDE : Mask := ⟨false,false,true,true,true⟩

def covers (m : Mask) : Bool :=
  (m.b || m.e) && (m.a || m.d) && (m.c || m.d || m.e) && (m.c || m.a || m.b)

def incl (x y : Mask) : Bool :=
  (!x.a || y.a) && (!x.b || y.b) && (!x.c || y.c) && (!x.d || y.d) && (!x.e || y.e)

theorem cover_class (m : Mask) : covers m=true ↔
    incl mBD m=true ∨ incl mAE m=true ∨ incl mABC m=true ∨ incl mCDE m=true := by
  rcases m with ⟨a,b,c,d,e⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

def meets (m : Mask) (x : Mono) : Prop :=
    (m.a=true ∧ 0<x.a) ∨ (m.b=true ∧ 0<x.b) ∨ (m.c=true ∧ 0<x.c) ∨
    (m.d=true ∧ 0<x.d) ∨ (m.e=true ∧ 0<x.e)

theorem cover_literal (r s : Nat) (hr : 0<r) (hs : 0<s) (m : Mask) :
    covers m=true ↔ ∀ i : Edge, meets m (gen r s i) := by
  constructor
  · intro hm i
    rcases m with ⟨a,b,c,d,e⟩
    cases i <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
      simp_all [covers,meets,gen]
  · intro h
    have hb := h Edge.be
    have ha := h Edge.ad
    have hu := h Edge.cde
    have hv := h Edge.cab
    rcases m with ⟨a,b,c,d,e⟩
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
      simp_all [covers,meets,gen]

def minimalCover (m : Mask) : Prop := covers m=true ∧
  ∀ n : Mask, covers n=true → incl n m=true → n=m

theorem minimal_cover_literal (m : Mask) : minimalCover m ↔
    m=mBD ∨ m=mAE ∨ m=mABC ∨ m=mCDE := by
  constructor
  · rintro ⟨hc,hm⟩
    rcases (cover_class m).1 hc with h|h|h|h
    · exact Or.inl (hm mBD (by decide) h).symm
    · exact Or.inr (Or.inl (hm mAE (by decide) h).symm)
    · exact Or.inr (Or.inr (Or.inl (hm mABC (by decide) h).symm))
    · exact Or.inr (Or.inr (Or.inr (hm mCDE (by decide) h).symm))
  · rintro (rfl|rfl|rfl|rfl)
    all_goals
      refine ⟨by decide,?_⟩
      intro n hc hn
      rcases n with ⟨a,b,c,d,e⟩
      cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
        simp_all [covers,incl,mBD,mAE,mABC,mCDE]

def outside (m : Mask) (z : Mono) : Prop :=
  (m.a=true → z.a=0) ∧ (m.b=true → z.b=0) ∧ (m.c=true → z.c=0) ∧
  (m.d=true → z.d=0) ∧ (m.e=true → z.e=0)

/-- The mask predicate is exactly the saturation by actual monomials
    outside the corresponding coordinate prime. -/
theorem local_saturation (r s k : Nat) (m : Mask) (x : Mono) :
    LocalPower r s k m x ↔ ∃ z, outside m z ∧ Power r s k (mul x z) := by
  constructor
  · rintro ⟨w,hw,hd⟩
    let t := prod r s w
    let z : Mono := ⟨if m.a then 0 else t.a, if m.b then 0 else t.b,
      if m.c then 0 else t.c, if m.d then 0 else t.d, if m.e then 0 else t.e⟩
    refine ⟨z,?_,w,hw,?_⟩
    · refine ⟨?_,?_,?_,?_,?_⟩ <;> intro h <;> simp [z,h]
    · unfold maskDiv at hd
      unfold divs
      change t.a≤(mul x z).a ∧ t.b≤(mul x z).b ∧ t.c≤(mul x z).c ∧
        t.d≤(mul x z).d ∧ t.e≤(mul x z).e
      rcases hd with ⟨ha,hb,hc,hd,he⟩
      refine ⟨?_,?_,?_,?_,?_⟩
      · by_cases h : m.a=true
        · simpa [mul,z,h,t] using ha h
        · simp [mul,z,h]
      · by_cases h : m.b=true
        · simpa [mul,z,h,t] using hb h
        · simp [mul,z,h]
      · by_cases h : m.c=true
        · simpa [mul,z,h,t] using hc h
        · simp [mul,z,h]
      · by_cases h : m.d=true
        · simpa [mul,z,h,t] using hd h
        · simp [mul,z,h]
      · by_cases h : m.e=true
        · simpa [mul,z,h,t] using he h
        · simp [mul,z,h]
  · rintro ⟨z,hz,w,hw,hd⟩
    refine ⟨w,hw,?_⟩
    simp only [maskDiv,outside,divs,mul] at *
    rcases hz with ⟨za,zb,zc,zd,ze⟩
    rcases hd with ⟨ha,hb,hc,hd,he⟩
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro h; simpa [za h] using ha
    · intro h; simpa [zb h] using hb
    · intro h; simpa [zc h] using hc
    · intro h; simpa [zd h] using hd
    · intro h; simpa [ze h] using he

theorem mask_lower (m : Mask) (r s k : Nat) (x : Mono) : LocalPower r s k m x ↔
    ∃ p q u v, p+q+u+v=k ∧ maskDiv m (monCounts r s p q u v) x := by
  constructor
  · rintro ⟨w,hw,hd⟩
    obtain ⟨hl,hm⟩ := word_counts r s w
    exact ⟨cnt w .be,cnt w .ad,cnt w .cde,cnt w .cab,hl.trans hw,hm ▸ hd⟩
  · rintro ⟨p,q,u,v,hl,hd⟩
    obtain ⟨w,hw,hp,hq,hu,hv⟩ := realize_counts p q u v
    obtain ⟨_,hm⟩ := word_counts r s w
    rw [hp,hq,hu,hv] at hm
    exact ⟨w,hw.trans hl,hm.symm ▸ hd⟩

theorem locBD (r s k : Nat) (x : Mono) : LocalPower r s k mBD x ↔ k≤x.b+x.d := by
  rw [mask_lower]
  simp [maskDiv,mBD,monCounts]
  constructor
  · rintro ⟨p,q,u,v,hk,hb,hd⟩; omega
  · intro h
    exact ⟨min k x.b,k-min k x.b,0,0,by omega,by omega,by omega⟩

theorem locAE (r s k : Nat) (x : Mono) : LocalPower r s k mAE x ↔ k≤x.a+x.e := by
  rw [mask_lower]
  simp [maskDiv,mAE,monCounts]
  constructor
  · rintro ⟨p,q,u,v,hk,ha,he⟩; omega
  · intro h
    exact ⟨k-min k x.a,min k x.a,0,0,by omega,by omega,by omega⟩

theorem locABC (r s k : Nat) (x : Mono) (hr : 0<r) :
    LocalPower r s k mABC x ↔ k≤x.a+x.b+x.c/r := by
  rw [mask_lower]
  simp [maskDiv,mABC,monCounts]
  constructor
  · rintro ⟨p,q,u,v,hk,ha,hb,hc⟩
    have h : u≤x.c/r := (Nat.le_div_iff_mul_le hr).2 (by rw [Nat.mul_comm u r]; omega)
    omega
  · intro h
    let q := min k x.a
    let p := min (k-q) x.b
    let u := k-q-p
    have hu : u≤x.c/r := by
      dsimp [u,p,q]
      have hn := Nat.zero_le (x.c/r)
      omega
    have huc := (Nat.le_div_iff_mul_le hr).1 hu
    exact ⟨p,q,u,0,by dsimp [p,q,u]; omega,by dsimp [q]; omega,
      by dsimp [p]; omega,by simpa [Nat.mul_comm] using huc⟩

theorem locCDE (r s k : Nat) (x : Mono) (hs : 0<s) :
    LocalPower r s k mCDE x ↔ k≤x.d+x.e+x.c/s := by
  rw [mask_lower]
  simp [maskDiv,mCDE,monCounts]
  constructor
  · rintro ⟨p,q,u,v,hk,hc,hd,he⟩
    have h : v≤x.c/s := (Nat.le_div_iff_mul_le hs).2 (by rw [Nat.mul_comm v s]; omega)
    omega
  · intro h
    let q := min k x.d
    let p := min (k-q) x.e
    let v := k-q-p
    have hv : v≤x.c/s := by
      dsimp [v,p,q]
      have hn := Nat.zero_le (x.c/s)
      omega
    have hvc := (Nat.le_div_iff_mul_le hs).1 hv
    exact ⟨p,q,0,v,by dsimp [p,q,v]; omega,by simpa [Nat.mul_comm] using hvc,
      by dsimp [q]; omega,by dsimp [p]; omega⟩

/-- The local power intersection at precisely the four minimal coordinate
    primes agrees with the literal generator-word ordinary power. -/
theorem all_powers_literal (r s k : Nat) (x : Mono) (hr : 0<r) (hs : 0<s) :
    Power r s k x ↔ LocalPower r s k mBD x ∧ LocalPower r s k mAE x ∧
      LocalPower r s k mABC x ∧ LocalPower r s k mCDE x := by
  rw [literal_cuts _ _ _ _ hr hs,locBD,locAE,locABC _ _ _ _ hr,locCDE _ _ _ _ hs]
  constructor
  · rintro ⟨ha,hb,hc,hd⟩; exact ⟨hb,ha,hc,hd⟩
  · rintro ⟨hb,ha,hc,hd⟩; exact ⟨ha,hb,hc,hd⟩

/-- Literal antichain of the four generator exponent vectors. -/
theorem generators_antichain (r s : Nat) (i j : Edge) :
    divs (gen r s i) (gen r s j) → i=j := by
  cases i <;> cases j <;> simp [divs,gen] <;> omega

def weightedSquarefree (m : Mono) (w : Mono) : Prop :=
  (m.a=0 ∨ m.a=w.a) ∧ (m.b=0 ∨ m.b=w.b) ∧ (m.c=0 ∨ m.c=w.c) ∧
  (m.d=0 ∨ m.d=w.d) ∧ (m.e=0 ∨ m.e=w.e)

theorem no_standard_weights (r s : Nat) (hr : 0<r) (hs : 0<s) (hne : r≠s) :
    ¬ ∃ w : Mono, ∀ i : Edge, weightedSquarefree (gen r s i) w := by
  rintro ⟨w,h⟩
  have h1 := (h Edge.cde).2.2.1
  have h2 := (h Edge.cab).2.2.1
  simp [gen] at h1 h2
  omega

#print axioms word_counts
#print axioms realize_counts
#print axioms literal_pack
#print axioms cover_class
#print axioms cover_literal
#print axioms minimal_cover_literal
#print axioms local_saturation
#print axioms all_powers_literal
#print axioms generators_antichain
#print axioms no_standard_weights
end SimisLiteral62
