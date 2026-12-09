import Std

namespace TwoResetAgent5
variable {V E : Type}

def Path (src dst : E → V) : V → List E → V → Prop
  | s, [], t => s = t
  | s, e::es, t => s = src e ∧ Path src dst (dst e) es t

def W (w : E → Int) : List E → Int
  | [] => 0
  | e::es => w e + W w es

def ZeroRun (r : E → Nat) (l : List E) : Prop := ∀ e ∈ l, r e = 0

def FullAt (r s : E → Nat) (pre post : Nat) : List E → Int
  | [] => 0
  | e::es => (r e : Int) * ((es.length+post : Nat) : Int) +
      (s e : Int) * (pre : Int) + FullAt r s (pre+1) post es

def ClipAt (r s : E → Nat) (K pre post : Nat) : List E → Int
  | [] => 0
  | e::es => (if pre<K ∨ es.length+post<K then
        (r e : Int) * ((es.length+post : Nat) : Int) + (s e : Int) * (pre : Int)
      else (r e : Int) * K + (s e : Int) * K) + ClipAt r s K (pre+1) post es

def CutFree (r s : E → Nat) (K pre post : Nat) : List E → Prop
  | [] => True
  | e::es => (pre<K ∨ es.length+post<K ∨ (r e=0 ∧ s e=0)) ∧
      CutFree r s K (pre+1) post es

theorem path_join (src dst : E → V) (p q : List E) {s t u : V}
    (hp : Path src dst s p t) (hq : Path src dst t q u) :
    Path src dst s (p ++ q) u := by
  induction p generalizing s with
  | nil => simp [Path] at hp; simpa [hp] using hq
  | cons e p ih =>
    simp only [Path, List.cons_append] at hp ⊢
    exact ⟨hp.1, ih hp.2⟩

theorem path_split (src dst : E → V) (p q : List E) {s u : V}
    (hp : Path src dst s (p ++ q) u) :
    ∃ t, Path src dst s p t ∧ Path src dst t q u := by
  induction p generalizing s with
  | nil => exact ⟨s,rfl,hp⟩
  | cons e p ih =>
    simp only [Path,List.cons_append] at hp
    obtain ⟨t,h1,h2⟩ := ih hp.2
    exact ⟨t,⟨hp.1,h1⟩,h2⟩

theorem W_append (w : E → Int) (p q : List E) :
    W w (p++q)=W w p+W w q := by
  induction p with
  | nil => simp [W]
  | cons e p ih => simp [W,ih,Int.add_assoc]

theorem zero_cons (r : E → Nat) (e : E) (l : List E) :
    ZeroRun r (e::l) ↔ r e=0 ∧ ZeroRun r l := by simp [ZeroRun]

theorem full_append (r s : E → Nat) (pre post : Nat) (p q : List E) :
    FullAt r s pre post (p++q) =
      FullAt r s pre (q.length+post) p + FullAt r s (pre+p.length) post q := by
  induction p generalizing pre with
  | nil => simp [FullAt]
  | cons e p ih =>
    simp only [FullAt,List.cons_append,List.length_append,List.length_cons]
    rw [ih (pre+1)]
    have h1 : p.length+q.length+post=p.length+(q.length+post) := by omega
    have h2 : pre+1+p.length=pre+(p.length+1) := by omega
    rw [h1,h2]
    omega

theorem clip_append (r s : E → Nat) (K pre post : Nat) (p q : List E) :
    ClipAt r s K pre post (p++q) =
      ClipAt r s K pre (q.length+post) p + ClipAt r s K (pre+p.length) post q := by
  induction p generalizing pre with
  | nil => simp [ClipAt]
  | cons e p ih =>
    simp only [ClipAt,List.cons_append,List.length_append,List.length_cons]
    rw [ih (pre+1)]
    have h1 : p.length+q.length+post=p.length+(q.length+post) := by omega
    have h2 : pre+1+p.length=pre+(p.length+1) := by omega
    rw [h1,h2]
    omega

theorem full_zero (r s : E → Nat) (pre post : Nat) (l : List E)
    (hr : ZeroRun r l) (hs : ZeroRun s l) : FullAt r s pre post l=0 := by
  induction l generalizing pre with
  | nil => rfl
  | cons e l ih =>
    rw [zero_cons] at hr hs
    simp [FullAt,hr.1,hs.1,ih _ hr.2 hs.2]

theorem full_no_right (r s : E → Nat) (pre post : Nat) (l : List E)
    (hr : ZeroRun r l) : FullAt r s pre post l=FullAt r s pre 0 l := by
  induction l generalizing pre with
  | nil => rfl
  | cons e l ih =>
    rw [zero_cons] at hr
    simp [FullAt,hr.1,ih _ hr.2]

theorem full_no_left (r s : E → Nat) (pre post : Nat) (l : List E)
    (hs : ZeroRun s l) : FullAt r s pre post l=FullAt r s 0 post l := by
  -- A more general arbitrary pre-pair equality is proved below by induction.
  suffices hh : ∀ a b, FullAt r s a post l=FullAt r s b post l by exact hh pre 0
  clear pre
  induction l with
  | nil => intro a b; rfl
  | cons e l ih =>
    rw [zero_cons] at hs
    intro a b
    simp only [FullAt,hs.1,Int.natCast_zero,Int.zero_mul,Int.add_zero]
    rw [ih hs.2 (a+1) (b+1)]

theorem full_mono (r s : E → Nat) (pre pre' post post' : Nat) (l : List E)
    (hp : pre≤pre') (hq : post≤post') :
    FullAt r s pre post l≤FullAt r s pre' post' l := by
  induction l generalizing pre pre' with
  | nil => simp [FullAt]
  | cons e l ih =>
    have h1 : ((l.length+post : Nat) : Int) ≤ ((l.length+post' : Nat) : Int) := by omega
    have h2 : (pre : Int) ≤ (pre' : Int) := by omega
    have h3 := Int.mul_le_mul_of_nonneg_left h1 (show (0:Int)≤(r e:Int) by omega)
    have h4 := Int.mul_le_mul_of_nonneg_left h2 (show (0:Int)≤(s e:Int) by omega)
    have h5 := ih (pre+1) (pre'+1) (by omega)
    simp only [FullAt]
    omega

theorem free_full (r s : E → Nat) (K pre post : Nat) (l : List E)
    (h : CutFree r s K pre post l) :
    ClipAt r s K pre post l=FullAt r s pre post l := by
  induction l generalizing pre with
  | nil => rfl
  | cons e l ih =>
    change (pre<K ∨ l.length+post<K ∨ (r e=0 ∧ s e=0)) ∧ _ at h
    have hh := ih (pre+1) h.2
    simp only [FullAt,ClipAt,hh]
    by_cases h0 : pre<K ∨ l.length+post<K
    · simp [h0]
    · have h1 : r e=0 ∧ s e=0 := by rcases h.1 with h1|h1|h1; exact False.elim (h0 (Or.inl h1)); exact False.elim (h0 (Or.inr h1)); exact h1
      simp [h0,h1.1,h1.2]

theorem free_inside_zero (r s : E → Nat) (K pre post : Nat) (l : List E)
    (hp : K≤pre) (hq : K≤post) (h : CutFree r s K pre post l) :
    ZeroRun r l ∧ ZeroRun s l := by
  induction l generalizing pre with
  | nil => simp [ZeroRun]
  | cons e l ih =>
    change (pre<K ∨ l.length+post<K ∨ (r e=0 ∧ s e=0)) ∧ _ at h
    have he : r e=0 ∧ s e=0 := by rcases h.1 with h1|h1|h1; omega; omega; exact h1
    have hl := ih (pre+1) (by omega) h.2
    exact ⟨(zero_cons r e l).2 ⟨he.1,hl.1⟩,(zero_cons s e l).2 ⟨he.2,hl.2⟩⟩

theorem first_cut (r s : E → Nat) (K pre post : Nat) (l : List E) :
    CutFree r s K pre post l ∨ ∃ p e q, l=p++e::q ∧
      CutFree r s K pre (q.length+1+post) p ∧
      K≤pre+p.length ∧ K≤q.length+post ∧ 0<r e+s e := by
  induction l generalizing pre with
  | nil => exact Or.inl trivial
  | cons e l ih =>
    by_cases h : pre<K ∨ l.length+post<K ∨ (r e=0 ∧ s e=0)
    · rcases ih (pre+1) with hf | ⟨p,f,q,heq,hf,hp,hq,hr⟩
      · exact Or.inl ⟨h,hf⟩
      · refine Or.inr ⟨e::p,f,q,by simp [heq],?_,?_,hq,hr⟩
        · change (pre<K ∨ p.length+(q.length+1+post)<K ∨ (r e=0 ∧ s e=0)) ∧ _
          have hh : l.length+post=p.length+(q.length+1+post) := by rw [heq]; simp; omega
          rw [hh] at h
          exact ⟨h,hf⟩
        · simp; omega
    · refine Or.inr ⟨[],e,l,rfl,trivial,?_,?_,?_⟩
      · simp; omega
      · omega
      · omega

section Reset
variable (src dst : E → V) (w : E → Int) (r s : E → Nat) (root sink : V)
variable (K B M : Nat)
variable (resetL : ∀ v, ∃ p, Path src dst root p v ∧ ZeroRun r p ∧ p.length≤K ∧ W w p+FullAt r s 0 0 p≤B)
variable (resetR : ∀ v, ∃ p, Path src dst v p sink ∧ ZeroRun s p ∧ p.length≤K ∧ W w p+FullAt r s 0 0 p≤B)
variable (nonneg : ∀ p, Path src dst root p sink → 0≤W w p+FullAt r s 0 0 p)
variable (edge_bound : ∀ e, -(M:Int)≤w e)

include resetL nonneg in
theorem suffix_full_lower {v : V} {l : List E} (pre : Nat) (hp : K≤pre)
    (h : Path src dst v l sink) : -(B:Int)≤W w l+FullAt r s pre 0 l := by
  obtain ⟨p,hp',hz,hlen,hb⟩ := resetL v
  have hn := nonneg (p++l) (path_join src dst p l hp' h)
  rw [W_append,full_append,full_no_right r s 0 (l.length+0) p hz] at hn
  simp only [Nat.zero_add] at hn
  have hm := full_mono r s p.length pre 0 0 l (by omega) (by omega)
  omega

include resetR nonneg in
theorem prefix_full_lower {v : V} {l : List E} (post : Nat) (hp : K≤post)
    (h : Path src dst root l v) : -(B:Int)≤W w l+FullAt r s 0 post l := by
  obtain ⟨p,hp',hz,hlen,hb⟩ := resetR v
  have hn := nonneg (l++p) (path_join src dst l p h hp')
  rw [W_append,full_append] at hn
  simp only [Nat.add_zero,Nat.zero_add] at hn
  rw [full_no_left r s l.length 0 p hz] at hn
  have hm := full_mono r s 0 0 p.length post l (by omega) (by omega)
  omega

include resetL resetR nonneg in
theorem middle_zero_lower {u v : V} {l : List E} (h : Path src dst u l v)
    (hr : ZeroRun r l) (hs : ZeroRun s l) : -(2*(B:Int))≤W w l := by
  obtain ⟨p,hp,hpr,_,hb⟩ := resetL u
  obtain ⟨q,hq,hqs,_,hc⟩ := resetR v
  have hn := nonneg (p++(l++q)) (path_join src dst p (l++q) hp (path_join src dst l q h hq))
  rw [W_append,W_append,full_append,full_no_right r s 0 ((l++q).length+0) p hpr] at hn
  simp only [Nat.zero_add] at hn
  rw [full_append,full_zero r s p.length (q.length+0) l hr hs,full_no_left r s (p.length+l.length) 0 q hqs] at hn
  omega

theorem cut_charge (r s : E → Nat) (K pre post : Nat) (e : E) (l : List E)
    (hp : K≤pre) (hq : K≤l.length+post) (h : 0<r e+s e) :
    (K:Int)+ClipAt r s K (pre+1) post l≤ClipAt r s K pre post (e::l) := by
  have h0 : ¬(pre<K ∨ l.length+post<K) := by omega
  have hh : (1:Int)≤(r e:Int)+(s e:Int) := by omega
  have hm := Int.mul_nonneg (show (0:Int)≤(r e:Int)+(s e:Int)-1 by omega) (show (0:Int)≤(K:Int) by omega)
  rw [Int.sub_mul,Int.add_mul,Int.one_mul] at hm
  simp only [ClipAt,ite_eq_right h0]
  omega

include resetL resetR nonneg edge_bound in
theorem suffix_clip_lower (hK : 2*B+M≤K) {v : V} {l : List E} (pre : Nat)
    (hp : K≤pre) (h : Path src dst v l sink) : -(B:Int)≤W w l+ClipAt r s K pre 0 l := by
  generalize hn : l.length = n
  induction n using Nat.strongRecOn generalizing l v pre with
  | ind n ih =>
    rcases first_cut r s K pre 0 l with hf | ⟨p,e,q,heq,hf,hp',hq,hr⟩
    · rw [free_full r s K pre 0 l hf]
      exact suffix_full_lower src dst w r s root sink K B resetL nonneg pre hp h
    · subst l
      obtain ⟨u,hpPath,hqPath⟩ := path_split src dst p (e::q) h
      change u=src e ∧ Path src dst (dst e) q sink at hqPath
      have hz := free_inside_zero r s K pre (q.length+1+0) p hp (by omega) hf
      have hpW := middle_zero_lower src dst w r s root sink K B resetL resetR nonneg hpPath hz.1 hz.2
      have hqW := ih q.length (by simp at hn; omega) (l:=q) (v:=dst e) (pre:=pre+p.length+1) (by omega) hqPath.2 rfl
      have heW := edge_bound e
      have heC := cut_charge r s K (pre+p.length) 0 e q hp' hq hr
      rw [W_append,clip_append]
      simp only [W,List.length_cons]
      rw [free_full r s K pre (q.length+1+0) p hf,full_zero r s pre (q.length+1+0) p hz.1 hz.2]
      omega

include resetL resetR nonneg edge_bound in
theorem root_clip_nonnegative (hK : 2*B+M≤K) {l : List E}
    (h : Path src dst root l sink) : 0≤W w l+ClipAt r s K 0 0 l := by
  rcases first_cut r s K 0 0 l with hf | ⟨p,e,q,heq,hf,hp,hq,hr⟩
  · rw [free_full r s K 0 0 l hf]; exact nonneg l h
  · subst l
    obtain ⟨u,hpPath,hqPath⟩ := path_split src dst p (e::q) h
    change u=src e ∧ Path src dst (dst e) q sink at hqPath
    have hpW := prefix_full_lower src dst w r s root sink K B resetR nonneg (q.length+1+0) (by omega) hpPath
    have hqW := suffix_clip_lower src dst w r s root sink K B M resetL resetR nonneg edge_bound hK (0+p.length+1) (by omega) hqPath.2
    have heW := edge_bound e
    have heC := cut_charge r s K (0+p.length) 0 e q hp hq hr
    rw [W_append,clip_append]
    simp only [W,List.length_cons]
    rw [free_full r s K 0 (q.length+1+0) p hf]
    omega
end Reset

#print axioms full_append
#print axioms clip_append
#print axioms free_full
#print axioms first_cut
#print axioms middle_zero_lower
#print axioms suffix_clip_lower
#print axioms root_clip_nonnegative

end TwoResetAgent5
