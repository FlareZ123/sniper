import Std

namespace StrongSaturation66

abbrev Graph := Nat → Nat → Prop

def Increasing (f : Nat → Nat) (m : Nat) : Prop :=
  ∀ i j, i < j → j < m → f i < f j

structure Cross (G : Graph) (m : Nat) (L R : Nat → Nat) : Prop where
  edge : ∀ i, i < m → G (L i) (R i)
  left : Increasing L m
  right : Increasing R m
  apart : ∀ i j, i < m → j < m → L i < R j

def Within (G : Graph) (m lo hi : Nat) : Prop :=
  ∃ L R : Nat → Nat, Cross G m L R ∧
    ∀ i, i < m → lo ≤ L i ∧ R i ≤ hi

-- The block label B is weakly increasing; within each block edges
-- cross, and between blocks the earlier edge lies wholly to the left.
def SNN (G : Graph) (m : Nat) : Prop :=
  ∃ L R B : Nat → Nat,
    (∀ i, i < m → G (L i) (R i) ∧ L i < R i) ∧
    ∀ i j, i < j → j < m →
      L i < L j ∧ R i < R j ∧ B i ≤ B j ∧
        (if B i = B j then L j < R i else R i < L j)

-- C indexes r centers in increasing order; each pair is at distance >=r+1.
def Spaced (r : Nat) (C : Nat → Nat) : Prop :=
  (∀ i, i < r → r ≤ C i) ∧
  ∀ i j, i < j → j < r → C i + (r+1) ≤ C j

def ShortStars (G : Graph) (r : Nat) (C : Nat → Nat) : Prop :=
  ∀ i d, i < r → 0 < d → d ≤ r →
    G (C i-d) (C i) ∧ G (C i) (C i+d)

-- Only centers with indices in [i,j) can belong to a crossing span.
def Capacity (G : Graph) (r : Nat) (C : Nat → Nat) : Prop :=
  ∀ m lo hi i j, i ≤ j → j ≤ r →
    (∀ t, t < i → C t < lo) →
    (∀ t, j ≤ t → t < r → hi < C t) →
    Within G m lo hi → m ≤ j-i

-- Padding a crossing with outward one-edge blocks proves the capacity law.
theorem capacity_of_avoidance {G : Graph} {r : Nat} {C : Nat → Nat}
    (hr : 2 ≤ r) (hs : Spaced r C) (hshort : ShortStars G r C)
    (havoid : ¬ SNN G (r+1)) : Capacity G r C := by
  intro m lo hi i j hij hjr hleft hright hcross
  apply Classical.byContradiction
  intro hn
  have hm : j-i+1 ≤ m := by omega
  obtain ⟨L,R,hc,hbounds⟩ := hcross
  let k := j-i+1
  let X : Nat → Nat := fun t => if t<i then C t-1 else if t<i+k then L (t-i) else C (t-(i+k)+j)
  let Y : Nat → Nat := fun t => if t<i then C t else if t<i+k then R (t-i) else C (t-(i+k)+j)+1
  let B : Nat → Nat := fun t => if t<i then t else if t<i+k then i else t
  apply havoid
  refine ⟨X,Y,B,?_,?_⟩
  · intro t ht
    by_cases hti : t<i
    · have htr : t<r := by omega
      have he := (hshort t 1 htr (by omega) (by omega)).1
      have hp := hs.1 t htr
      simp [X,Y,hti]
      exact ⟨he,by omega⟩
    · by_cases htk : t<i+k
      · have htL : t-i<m := by dsimp [k] at *; omega
        simp [X,Y,hti,htk]
        exact ⟨hc.edge _ htL,hc.apart _ _ htL htL⟩
      · have htr : t-(i+k)+j<r := by dsimp [k] at *; omega
        have he := (hshort _ 1 htr (by omega) (by omega)).2
        simp [X,Y,hti,htk]
        exact he
  · intro u v huv hv
    have hu : u<r+1 := by omega
    by_cases hui : u<i
    · by_cases hvi : v<i
      · have hcv := hs.2 u v huv (by omega)
        have hcu := hs.1 u (by omega)
        have hcv' := hs.1 v (by omega)
        simp [X,Y,B,hui,hvi,show u ≠ v by omega]
        omega
      · by_cases hvk : v<i+k
        · have hvL : v-i<m := by dsimp [k] at *; omega
          have hb := hbounds _ hvL
          have hxy := hc.apart _ _ hvL hvL
          have hcl := hleft u hui
          have hcu := hs.1 u (by omega)
          simp [X,Y,B,hui,hvi,hvk,show u ≠ i by omega]
          omega
        · have htr : v-(i+k)+j<r := by dsimp [k] at *; omega
          have hcv := hs.2 u (v-(i+k)+j) (by omega) htr
          have hcu := hs.1 u (by omega)
          simp [X,Y,B,hui,hvi,hvk,show u ≠ v by omega]
          omega
    · have hvi : ¬ v<i := by omega
      by_cases huk : u<i+k
      · have huL : u-i<m := by dsimp [k] at *; omega
        by_cases hvk : v<i+k
        · have hvL : v-i<m := by dsimp [k] at *; omega
          have hl := hc.left (u-i) (v-i) (by omega) hvL
          have hh := hc.right (u-i) (v-i) (by omega) hvL
          have ha := hc.apart (v-i) (u-i) hvL huL
          simp [X,Y,B,hui,hvi,huk,hvk,hl,hh,ha]
        · have htr : v-(i+k)+j<r := by dsimp [k] at *; omega
          have hct := hright (v-(i+k)+j) (by omega) htr
          have hb := hbounds _ huL
          have ha := hc.apart _ _ huL huL
          simp [X,Y,B,hui,hvi,huk,hvk,show i ≠ v by dsimp [k] at *; omega]
          omega
      · have hvk : ¬ v<i+k := by omega
        have htr : v-(i+k)+j<r := by dsimp [k] at *; omega
        have hcv := hs.2 (u-(i+k)+j) (v-(i+k)+j) (by omega) htr
        simp [X,Y,B,hui,hvi,huk,hvk,show u ≠ v by omega]
        omega

-- All cyclic r-star edges: the r rank-gap-(r+1) edges are always
-- in G; the r+1 rank-gap-r edges are in G when their length exceeds r.
structure Star (G : Graph) (r : Nat) (s : Nat → Nat) : Prop where
  gap : ∀ i j, i ≤ j → j ≤ 2*r → s i + (j-i) ≤ s j
  long : ∀ i, i < r → G (s i) (s (i+r+1))
  short : ∀ i, i ≤ r → s i+r < s (i+r) → G (s i) (s (i+r))

def Boundary (r a j : Nat) (s : Nat → Nat) : Prop :=
  j ≤ r ∧ ∀ t, t ≤ r → s (j+t) = a-r+1+t

theorem Star.strict {G : Graph} {r : Nat} {s : Nat → Nat}
    (hs : Star G r s) {i j : Nat} (hij : i<j) (hjr : j≤2*r) : s i<s j := by
  have h := hs.gap i j (by omega) hjr
  omega

theorem pair_within {G : Graph} {x y z w lo hi : Nat}
    (h1 : G x z) (h2 : G y w) (hxy : x<y) (hyz : y<z) (hzw : z<w)
    (hlo : lo≤x) (hhi : w≤hi) : Within G 2 lo hi := by
  let L : Nat → Nat := fun i => if i=0 then x else y
  let R : Nat → Nat := fun i => if i=0 then z else w
  refine ⟨L,R,⟨?_,?_,?_,?_⟩,?_⟩
  · intro i hi; by_cases h : i=0 <;> simp [L,R,h,h1,h2]
  · intro i j hij hj
    have h : i=0 := by omega
    have h' : j≠0 := by omega
    simp [L,h,h',hxy]
  · intro i j hij hj
    have h : i=0 := by omega
    have h' : j≠0 := by omega
    simp [R,h,h',hzw]
  · intro i j hi hj; by_cases h : i=0 <;> by_cases h' : j=0 <;> simp [L,R,h,h'] <;> omega
  · intro i hi; by_cases h : i=0 <;> simp [L,R,h] <;> omega

theorem star_prefix {G : Graph} {r m : Nat} {s : Nat → Nat}
    (hs : Star G r s) (hm : 0<m) (hmr : m≤r) :
    Within G m (s 0) (s (m+r)) := by
  let L := s
  let R := fun i => s (i+r+1)
  refine ⟨L,R,⟨?_,?_,?_,?_⟩,?_⟩
  · intro i hi; exact hs.long i (by omega)
  · intro i j hij hj; exact hs.strict hij (by omega)
  · intro i j hij hj; exact hs.strict (by omega) (by omega)
  · intro i j hi hj; exact hs.strict (by omega) (by omega)
  · intro i hi
    exact ⟨by have h := hs.gap 0 i (by omega) (by omega); dsimp [L]; omega,
      by have h := hs.gap (i+r+1) (m+r) (by omega) (by omega); dsimp [R]; omega⟩

-- Enlarging a crossing span does not change its edges.
theorem within_mono {G : Graph} {m lo hi lo' hi' : Nat}
    (h : Within G m lo hi) (hl : lo'≤lo) (hh : hi≤hi') : Within G m lo' hi' := by
  obtain ⟨L,R,hc,hb⟩ := h
  exact ⟨L,R,hc,fun i hi => ⟨by have h := (hb i hi).1; omega,by have h := (hb i hi).2; omega⟩⟩

-- Main analytic obstruction: only the two boundary r-stars are used.
theorem two_boundary_stars_impossible {G : Graph} {r : Nat} {C s t : Nat → Nat}
    {j k : Nat} (hr : 2≤r) (hC : Spaced r C) (hshort : ShortStars G r C)
    (hcap : Capacity G r C)
    (hs : Star G r s) (ht : Star G r t)
    (hjs : Boundary r (C 0) j s) (hkt : Boundary r (C 1) k t) : False := by
  let a := C 0
  let b := C 1
  have ha : r≤a := hC.1 0 (by omega)
  have hb : r≤b := hC.1 1 (by omega)
  have hab : a+r+1≤b := hC.2 0 1 (by omega) (by omega)
  have hafterA : ∀ v, 1≤v → v<r → b≤C v := by
    intro v hv hvr
    by_cases he : v=1
    · simp [he,b]
    · have h := hC.2 1 v (by omega) hvr; omega
  have hafterB : ∀ v, 2≤v → v<r → b+r+1≤C v := by
    intro v hv hvr; exact hC.2 1 v (by omega) hvr
  have hsa := hjs.2 0 (by omega)
  have hsa' := hjs.2 r (by omega)
  have htb := hkt.2 0 (by omega)
  have htb' := hkt.2 r (by omega)
  simp only [Nat.add_zero] at hsa htb
  change s j = a-r+1 at hsa
  change s (j+r) = a-r+1+r at hsa'
  change t k = b-r+1 at htb
  change t (k+r) = b-r+1+r at htb'
  have hsaEnd : s (j+r) = a+1 := by omega
  have htbEnd : t (k+r) = b+1 := by omega
  -- First star: the boundary block must begin at rank 0.
  have hj0 : j=0 := by
    apply Classical.byContradiction
    intro hne
    have hjr : j≤r := hjs.1
    have hpre := hs.strict (i:=j-1) (j:=j) (by omega) (by omega)
    have hp : s (j-1)<a := by omega
    have hE := hs.long (j-1) (by omega)
    have hEq : j-1+r+1=j+r := by omega
    rw [hEq,hsaEnd] at hE
    have hshortE := (hshort 0 2 (by omega) (by omega) hr).2
    change G a (a+2) at hshortE
    have hw := pair_within hE hshortE hp (by omega) (by omega)
      (lo:=s (j-1)) (hi:=a+2) (by omega) (by omega)
    have hbad := hcap 2 _ _ 0 1 (by omega) (by omega) (by omega)
      (fun v hv hvr => by have h := hafterA v hv hvr; omega) hw
    omega
  have hsBlock : ∀ i, i≤r → s i=a-r+1+i := by
    intro i hi; have h := hjs.2 i hi; simpa [hj0,a] using h
  have hs0 := hsBlock 0 (by omega)
  have hsLast := hsBlock (r-1) (by omega)
  have hsMid := hsBlock r (by omega)
  have hsLeft : ∀ i, i<r → s i≤a := by intro i hi; have h := hsBlock i (by omega); omega
  have hsRight : a+1<s (r+1) := by have h := hs.strict (i:=r) (j:=r+1) (by omega) (by omega); omega
  have hsmall : b≤s (r+1) := by
    apply Classical.byContradiction
    intro hne
    have hE := (hshort 0 r (by omega) (by omega) (by omega)).1
    change G (a-r) a at hE
    have hL : a-r<s 0 := by omega
    have hR : s 0<a := by omega
    have hLong := hs.long 0 (by omega)
    simp only [Nat.zero_add] at hLong
    have hw := pair_within hE hLong hL hR (by omega)
      (lo:=a-r) (hi:=s (r+1)) (by omega) (by omega)
    have hbad := hcap 2 _ _ 0 1 (by omega) (by omega) (by omega)
      (fun v hv hvr => by have h := hafterA v hv hvr; omega) hw
    omega
  -- Second star: ranks 0 and 1 are ruled out by the missing first center.
  have hkpos : 0<k := by
    apply Classical.byContradiction
    intro hne
    have hk0 : k=0 := by omega
    have hmin : a<t 0 := by rw [←hk0,htb]; omega
    have hw := star_prefix ht (m:=r) (by omega) (by omega)
    have hbad := hcap r _ _ 1 r (by omega) (by omega)
      (fun v hv => by
        have he : v=0 := by omega
        simpa [he,a] using hmin)
      (by omega) hw
    omega
  have hknot1 : k≠1 := by
    intro hk1
    have htBlock : ∀ i, 1≤i → i≤r+1 → t i=b-r+i := by
      intro i hi hi'; have h := hkt.2 (i-1) (by omega)
      have he : k+(i-1)=i := by omega
      rw [he] at h
      change t i=b-r+1+(i-1) at h; omega
    let L : Nat → Nat := fun i => if i=0 then b-r else t i
    let R : Nat → Nat := fun i => if i=0 then b else t (i+r+1)
    have hright : ∀ i, 0<i → i<r → b < t (i+r+1) := by
      intro i hi hi'; have h := ht.strict (i:=r+1) (j:=i+r+1) (by omega) (by omega)
      have h' := htBlock (r+1) (by omega) (by omega); omega
    have hleft : ∀ i, 0<i → i<r → b-r<t i ∧ t i<b := by
      intro i hi hi'; have h := htBlock i (by omega) (by omega); omega
    have hw : Within G r (b-r) (t (2*r)) := by
      refine ⟨L,R,⟨?_,?_,?_,?_⟩,?_⟩
      · intro i hi; by_cases he : i=0
        · have hh := (hshort 1 r (by omega) (by omega) (by omega)).1
          simpa [L,R,he,b] using hh
        · simpa [L,R,he] using ht.long i hi
      · intro i q hi hq
        have hq0 : q≠0 := by omega
        by_cases he : i=0
        · have hh := (hleft q (by omega) hq).1; simpa [L,he,hq0] using hh
        · simpa [L,he,hq0] using ht.strict hi (by omega)
      · intro i q hi hq
        have hq0 : q≠0 := by omega
        by_cases he : i=0
        · have hh := hright q (by omega) hq; simpa [R,he,hq0] using hh
        · have hh := ht.strict (i:=i+r+1) (j:=q+r+1) (by omega) (by omega)
          simpa [R,he,hq0] using hh
      · intro i q hi hq
        have hl : L i<b := by by_cases he : i=0 <;> simp [L,he]; omega; exact (hleft i (by omega) hi).2
        have hh : b≤R q := by by_cases he : q=0 <;> simp [R,he]; have h := hright q (by omega) hq; omega
        omega
      · intro i hi
        have hlast := ht.gap (i+r+1) (2*r) (by omega) (by omega)
        have htop : b≤t (2*r) := by
          have h1 := ht.gap (r+1) (2*r) (by omega) (by omega)
          have h2 := htBlock (r+1) (by omega) (by omega); omega
        by_cases he : i=0
        · simp [L,R,he,htop]
        · have hh := (hleft i (by omega) hi).1
          simp [L,R,he]; omega
    have hbad := hcap r _ _ 1 r (by omega) (by omega)
      (fun v hv => by
        have he : v=0 := by omega
        subst v
        change a < _
        omega)
      (by omega) hw
    omega
  -- Three or more leading long edges would span at most two centers.
  have hk2 : k=2 := by
    have hkr : k≤r := hkt.1
    apply Classical.byContradiction
    intro hne
    have hk3 : 3≤k := by omega
    have hr3 : 3≤r := by omega
    have hbound := ht.gap (3+r) (k+r) (by omega) (by omega)
    have htop : t (3+r)≤b+1 := by omega
    have hw := within_mono (star_prefix ht (m:=3) (by omega) hr3) (lo':=t 0) (hi':=b+1) (by omega) htop
    have hbad := hcap 3 _ _ 0 2 (by omega) (by omega) (by omega)
      (fun v hv hvr => by have h := hafterB v hv hvr; omega) hw
    omega
  have htBlock : ∀ i, 2≤i → i≤r+2 → t i=b-r+1+(i-2) := by
    intro i hi hi'; have h := hkt.2 (i-2) (by omega)
    have he : k+(i-2)=i := by omega
    rw [he] at h
    exact h
  let p := t 0
  let q := t 1
  have hpq : p<q := ht.strict (by omega) (by omega)
  have hqb : q<b := by
    have h := ht.strict (i:=1) (j:=2) (by omega) (by omega)
    have h' := htBlock 2 (by omega) (by omega); omega
  have hqend : t (1+r+1)=b+1 := by
    have h := htBlock (1+r+1) (by omega) (by omega); omega
  have hqedge := ht.long 1 (by omega)
  rw [hqend] at hqedge
  change G q (b+1) at hqedge
  have hqa : q≤a := by
    apply Classical.byContradiction
    intro hne
    have hE := (hshort 1 2 (by omega) (by omega) hr).2
    change G b (b+2) at hE
    have hw := pair_within hqedge hE hqb (by omega) (by omega)
      (lo:=q) (hi:=b+2) (by omega) (by omega)
    have hbad := hcap 2 _ _ 1 2 (by omega) (by omega)
      (fun v hv => by
        have he : v=0 := by omega
        subst v
        change a < _
        omega)
      (fun v hv hvr => by have h := hafterB v hv hvr; omega) hw
    omega
  have hpend : t r=b-1 := by have h := htBlock r hr (by omega); omega
  have hlen : t 0+r<t (0+r) := by simp only [Nat.zero_add]; change p+r<t r; omega
  have hpedge := ht.short 0 (by omega) hlen
  simp only [Nat.zero_add,hpend] at hpedge
  change G p (b-1) at hpedge
  have hpa : p≤a-r := by
    apply Classical.byContradiction
    intro hne
    have hE := (hshort 0 r (by omega) (by omega) (by omega)).1
    change G (a-r) a at hE
    have hw := pair_within hE hpedge (by omega) (by omega) (by omega)
      (lo:=a-r) (hi:=b-1) (by omega) (by omega)
    have hbad := hcap 2 _ _ 0 1 (by omega) (by omega) (by omega)
      (fun v hv hvr => by have h := hafterA v hv hvr; omega) hw
    omega
  -- Prepend (p,b-1) to the r long edges of the first star.
  let L : Nat → Nat := fun i => if i=0 then p else s (i-1)
  let R : Nat → Nat := fun i => if i=0 then b-1 else s (i+r)
  have hl : ∀ i, i<r+1 → L i≤a := by
    intro i hi; by_cases he : i=0
    · simp [L,he]; omega
    · simp [L,he]; exact hsLeft (i-1) (by omega)
  have hh : ∀ i, i<r+1 → b-1≤R i := by
    intro i hi; by_cases he : i=0
    · simp [R,he]
    · have h := hs.gap (r+1) (i+r) (by omega) (by omega)
      simp [R,he]; omega
  have hw : Within G (r+1) p (s (2*r)) := by
    refine ⟨L,R,⟨?_,?_,?_,?_⟩,?_⟩
    · intro i hi; by_cases he : i=0
      · simpa [L,R,he] using hpedge
      · have h := hs.long (i-1) (by omega)
        have eq : i-1+r+1=i+r := by omega
        rw [eq] at h; simpa [L,R,he] using h
    · intro i l hi hl'
      have he' : l≠0 := by omega
      by_cases he : i=0
      · have h := hs.gap 0 (l-1) (by omega) (by omega); simp [L,he,he']; omega
      · have h := hs.strict (i:=i-1) (j:=l-1) (by omega) (by omega)
        simpa [L,he,he'] using h
    · intro i l hi hl'
      have he' : l≠0 := by omega
      by_cases he : i=0
      · have h := hs.gap (r+1) (l+r) (by omega) (by omega); simp [R,he,he']; omega
      · have h := hs.strict (i:=i+r) (j:=l+r) (by omega) (by omega)
        simpa [R,he,he'] using h
    · intro i l hi hl'; have h1 := hl i hi; have h2 := hh l hl'; omega
    · intro i hi
      have hend := hs.gap (r+1) (2*r) (by omega) (by omega)
      by_cases he : i=0
      · simp [L,R,he]; omega
      · have h1 := hs.gap 0 (i-1) (by omega) (by omega)
        have h2 := hs.gap (i+r) (2*r) (by omega) (by omega)
        simp [L,R,he]; omega
  have hbad := hcap (r+1) _ _ 0 r (by omega) (by omega) (by omega) (by omega) hw
  omega

theorem two_boundary_stars_of_avoidance {G : Graph} {r : Nat} {C s t : Nat → Nat}
    {j k : Nat} (hr : 2≤r) (hC : Spaced r C) (hshort : ShortStars G r C)
    (havoid : ¬ SNN G (r+1)) (hs : Star G r s) (ht : Star G r t)
    (hjs : Boundary r (C 0) j s) (hkt : Boundary r (C 1) k t) : False :=
  two_boundary_stars_impossible hr hC hshort
    (capacity_of_avoidance hr hC hshort havoid) hs ht hjs hkt

#print axioms capacity_of_avoidance
#print axioms two_boundary_stars_impossible
#print axioms two_boundary_stars_of_avoidance
end StrongSaturation66
