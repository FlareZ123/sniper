import Std

/- Arithmetic cores of explicit odd-spider matching constructions.
   All parameters are integers; m = 12*h+10 or m = 4*s+3. -/
namespace HighFirstCompletion2

def X (m x : Int) : Prop := x = -3 ∨ (0 ≤ x ∧ x < 2*m)
def OColor (m c : Int) : Prop := c = m-2 ∨ (m+1 ≤ c ∧ c ≤ 3*m-3 ∧ (c-(m+1))%2=0)
def EColor (m c : Int) : Prop := c = m-3 ∨ (m ≤ c ∧ c ≤ 3*m-4 ∧ (c-m)%2=0)

def evenO (m t x y : Int) : Prop :=
  (x=1 ∧ y=m-3) ∨ (x= -3 ∧ y=2*m-4) ∨
  (x=m+t-5 ∧ y=m+t-2) ∨ (x=m-1 ∧ y=2*m-2) ∨
  (0≤x ∧ x≤t-5 ∧ x%2=0 ∧ y=m+x+1) ∨
  (t-3≤x ∧ x≤m-4 ∧ x%2=0 ∧ y=m+x+3) ∨
  (3≤x ∧ x≤t-4 ∧ x%2=1 ∧ y=m+x-3) ∨
  (t-2≤x ∧ x≤m-5 ∧ x%2=1 ∧ y=m+x-1)

def evenE (m t x y : Int) : Prop :=
  (x= -3 ∧ y=2*m-1) ∨ (x=t-2 ∧ y=t-1) ∨
  (0≤x ∧ x≤t-3 ∧ y=m+x) ∨ (t≤x ∧ x≤m-1 ∧ y=m+x-2)

def oddO (m s x y : Int) : Prop :=
  (x=1 ∧ y=m-3) ∨ (x= -3 ∧ y=2*m-1) ∨
  (x=m+2*s-2 ∧ y=m+2*s) ∨ (x=m-1 ∧ y=2*m-2) ∨
  (0≤x ∧ x≤m-5 ∧ x%2=0 ∧ y=m+x+1) ∨
  (3≤x ∧ x≤2*s-1 ∧ x%2=1 ∧ y=m+x-3) ∨
  (2*s+1≤x ∧ x≤m-4 ∧ x%2=1 ∧ y=m+x+1)

def oddE (m x y : Int) : Prop :=
  (x= -3 ∧ y=m) ∨ (0≤x ∧ x≤m-3 ∧ x%2=0 ∧ y=m+x+2) ∨
  (1≤x ∧ x≤m-2 ∧ x%2=1 ∧ y=m+x-2)

theorem evenO_valid (h m t x y : Int) (hh : 0≤h) (hm : m=12*h+10) (ht : t=6*h+5)
    (hp : evenO m t x y) : X m x ∧ X m y ∧ x≠m-2 ∧ y≠m-2 ∧ x<y ∧ OColor m (x+y) := by
  unfold evenO at hp
  unfold X OColor
  omega

theorem evenE_valid (h m t x y : Int) (hh : 0≤h) (hm : m=12*h+10) (ht : t=6*h+5)
    (hp : evenE m t x y) : X m x ∧ X m y ∧ x≠2*m-2 ∧ y≠2*m-2 ∧ x<y ∧ EColor m (x+y) := by
  unfold evenE at hp
  unfold X EColor
  omega

theorem oddO_valid (s m x y : Int) (hs : 2≤s) (hm : m=4*s+3)
    (hp : oddO m s x y) : X m x ∧ X m y ∧ x≠m-2 ∧ y≠m-2 ∧ x<y ∧ OColor m (x+y) := by
  unfold oddO at hp
  unfold X OColor
  omega

theorem oddE_valid (s m x y : Int) (hs : 2≤s) (hm : m=4*s+3)
    (hp : oddE m x y) : X m x ∧ X m y ∧ x≠2*m-2 ∧ y≠2*m-2 ∧ x<y ∧ EColor m (x+y) := by
  unfold oddE at hp
  unfold X EColor
  omega

-- Uniqueness of each vertex partner and of each pair sum.
def Meet (x y u v : Int) : Prop := x=u ∨ x=v ∨ y=u ∨ y=v
set_option maxHeartbeats 0 in
theorem evenO_unique (h m t x y u v : Int) (hh : 0≤h) (hm : m=12*h+10) (ht : t=6*h+5)
    (p : evenO m t x y) (q : evenO m t u v) (c : Meet x y u v ∨ x+y=u+v) : x=u ∧ y=v := by
  unfold evenO at p q
  unfold Meet at c
  omega
set_option maxHeartbeats 0 in
theorem evenE_unique (h m t x y u v : Int) (hh : 0≤h) (hm : m=12*h+10) (ht : t=6*h+5)
    (p : evenE m t x y) (q : evenE m t u v) (c : Meet x y u v ∨ x+y=u+v) : x=u ∧ y=v := by
  unfold evenE at p q
  unfold Meet at c
  omega
set_option maxHeartbeats 0 in
theorem oddO_unique (s m x y u v : Int) (hs : 2≤s) (hm : m=4*s+3)
    (p : oddO m s x y) (q : oddO m s u v) (c : Meet x y u v ∨ x+y=u+v) : x=u ∧ y=v := by
  unfold oddO at p q
  unfold Meet at c
  omega
set_option maxHeartbeats 0 in
theorem oddE_unique (s m x y u v : Int) (hs : 2≤s) (hm : m=4*s+3)
    (p : oddE m x y) (q : oddE m u v) (c : Meet x y u v ∨ x+y=u+v) : x=u ∧ y=v := by
  unfold oddE at p q
  unfold Meet at c
  omega

-- Core-chain endpoints in the even construction.
theorem even_chain_residues (h : Int) (hh : 0≤h) :
  (3*h+1)%3=(6*h+1)%3 ∧ (3*h+2)%3=(6*h+2)%3 ∧
  (3*h+3)%3=(6*h+3)%3 ∧ 3*h+1≤6*h+1 ∧ 3*h+2≤6*h+2 ∧ 3*h+3≤6*h+3 := by omega

theorem even_special_link (h : Int) (_hh : 0≤h) :
  let m:=12*h+10; let t:=6*h+5
  (t-3)/2=3*h+1 ∧ (t-1)/2=3*h+2 ∧ (t+1)/2=3*h+3 ∧
  (m-8)/2=6*h+1 ∧ (m-6)/2=6*h+2 ∧ (m-4)/2=6*h+3 := by omega

#print axioms evenO_valid
#print axioms evenE_valid
#print axioms oddO_valid
#print axioms oddE_valid
#print axioms evenO_unique
#print axioms evenE_unique
#print axioms oddO_unique
#print axioms oddE_unique
#print axioms even_chain_residues
#print axioms even_special_link
end HighFirstCompletion2
