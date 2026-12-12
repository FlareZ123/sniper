import K4Packets48
namespace HigherPackets48
open K4Packets48
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def regionK (ms : List Nat) (K : List Vec) (g b : Nat) (central : Bool) : Vec × List Vec :=
  let n := 2*g+b
  let mods := ms.map Int.ofNat ++ List.replicate n 0
  let C (inds : List Nat) := K.flatMap fun h =>
    let x := h ++ (List.range n).map (fun i => if inds.contains i then 1 else 0)
    [x, negv mods x]
  let base := if central then (prod ms).map (fun v => v ++ List.replicate n 0) else []
  (mods, base ++ (List.range g).flatMap (fun i => C [2*i] ++ C [2*i+1] ++ C [2*i,2*i+1]) ++
    (List.range b).flatMap (fun j => C [2*g+j]))

def charIdx (c : Char) : Nat := if c.toNat < 65 then c.toNat-48 else if c.toNat < 97 then c.toNat-55 else c.toNat-61

def takePackets (t size k : Nat) (xs : List Nat) : Cert :=
  (List.range k).map fun i => (t,(xs.drop (size*i)).take size)
def decode (p : Profile) (s : String) : Cert :=
  let xs := s.toList.map charIdx
  takePackets 0 4 p.1 xs ++ takePackets 1 3 p.2.1 (xs.drop (4*p.1)) ++
  takePackets 2 2 p.2.2 (xs.drop (4*p.1+3*p.2.1))
abbrev Row := Nat × Nat × Profile × String

def menu4 : List Profile := [(0,0,12),(0,2,9),(0,4,6),(0,6,3),(0,8,0),(1,2,7),(1,4,4),(1,6,1),(2,0,8),(2,2,5),(2,4,2),(3,2,3),(3,4,0),(4,0,4),(4,2,1),(6,0,0)]
def menu2 : List Profile := [(0,0,6),(0,2,3),(0,4,0),(1,2,1),(2,0,2)]
def fits (e a p : Nat) (q : Profile) : Bool :=
  q.1 < e && q.2.1 <= a && q.2.2 <= p && e+a >= q.1+q.2.1+2

def red4 (g b e a p : Nat) : Bool :=
  (g>=1 && menu4.any (fits e a p)) || (b>=1 && p>=4) || (b>=1 && e>=3 && e+a>=4)
def red2 (g b e a p : Nat) : Bool :=
  (g>=1 && menu2.any (fits e a p)) || (b>=1 && p>=2)

theorem bound4 (g b e a p : Nat) (hb : b<=1) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 8+24*g+8*b=4*e+3*a+2*p) (hr : red4 g b e a p=false) :
    (g=0 ∧ b<=1) ∨ (g=1 ∧ b=0) := by
  by_cases hg : g=0
  · exact Or.inl ⟨hg,hb⟩
  have hg1 : g>=1 := by omega
  have hno : menu4.any (fits e a p)=false := by
    unfold red4 at hr
    simp [hg1] at hr
    apply List.any_eq_false.mpr
    rintro ⟨x,y,z⟩ hq
    rw [hr.1.1 x y z hq]
    decide
  have hbp : b>=1 → p<4 := by
    intro h
    unfold red4 at hr
    simp [hg1,hno,h] at hr
    omega
  have hn (q : Profile) (hq : q ∈ menu4) : ¬ fits e a p q=true := List.any_eq_false.mp hno q hq
  have h1 := hn (0,0,12) (by decide)
  have h2 := hn (0,8,0) (by decide)
  have h3 := hn (6,0,0) (by decide)
  have h4 := hn (2,4,2) (by decide)
  have h5 := hn (1,6,1) (by decide)
  simp [fits] at h1 h2 h3 h4 h5
  omega

theorem bound2 (g b e a p : Nat) (hb : b<=1) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 4+12*g+4*b=4*e+3*a+2*p) (hnotpure : a+p>0)
    (hr : red2 g b e a p=false) : (g=0 ∧ b<=1) ∨ (g=1 ∧ b=0) := by
  by_cases hg : g=0
  · exact Or.inl ⟨hg,hb⟩
  have hg1 : g>=1 := by omega
  have hno : menu2.any (fits e a p)=false := by
    unfold red2 at hr
    simp [hg1] at hr
    apply List.any_eq_false.mpr
    rintro ⟨x,y,z⟩ hq
    rw [hr.1 x y z hq]
    decide
  have hbp : b>=1 → p<2 := by
    intro h
    unfold red2 at hr
    simp [hg1,hno,h] at hr
    omega
  have hn (q : Profile) (hq : q ∈ menu2) : ¬ fits e a p q=true := List.any_eq_false.mp hno q hq
  have h1 := hn (0,0,6) (by decide)
  have h2 := hn (0,4,0) (by decide)
  have h3 := hn (2,0,2) (by decide)
  have h4 := hn (1,2,1) (by decide)
  have h5 := hn (0,2,3) (by decide)
  simp [fits] at h1 h2 h3 h4 h5
  omega

-- Terminal domains are generated, never assumed from a search log.
def term (base k : Nat) (red : Nat → Nat → Nat → Nat → Nat → Bool) (excludePure : Bool) (g b : Nat) : List Profile :=
  let n := base+6*k*g+2*k*b
  (List.range (n/4+1)).flatMap fun e => (List.range (n/3+1)).filterMap fun a =>
    let p := (n-4*e-3*a)/2
    if e>=1 && a%2==0 && e+a>=2 && 4*e+3*a+2*p==n && !(red g b e a p) && (!excludePure || a+p>0) then some (e,a,p) else none

def dom (base k : Nat) (red : Nat → Nat → Nat → Nat → Nat → Bool) (excludePure : Bool) : List (Nat × Nat × Profile) :=
  (List.range 2).flatMap fun g => (List.range 2).flatMap fun b => (term base k red excludePure g b).map fun p => (g,b,p)

theorem dom_mem (base k g b e a p : Nat) (red : Nat → Nat → Nat → Nat → Nat → Bool) (excludePure : Bool)
    (hg : g<2) (hb : b<2) (he : e>=1) (ha : a%2=0) (hc : e+a>=2)
    (hs : base+6*k*g+2*k*b=4*e+3*a+2*p) (hr : red g b e a p=false)
    (hpure : excludePure=true → a+p>0) : (g,b,(e,a,p)) ∈ dom base k red excludePure := by
  unfold dom
  apply List.mem_flatMap.mpr
  refine ⟨g,List.mem_range.mpr hg,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨b,List.mem_range.mpr hb,?_⟩
  apply List.mem_map.mpr
  refine ⟨(e,a,p),?_,rfl⟩
  unfold term
  apply List.mem_flatMap.mpr
  refine ⟨e,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨a,List.mem_range.mpr (by omega),?_⟩
  have hp : (base+6*k*g+2*k*b-4*e-3*a)/2=p := by omega
  dsimp only
  rw [hp,hr]
  have hn : 4*e+3*a+2*p=base+6*k*g+2*k*b := hs.symm
  cases excludePure <;> simp [he,ha,hc,hn,hpure]

def domain4 := dom 8 4 red4 false
def domain2 := dom 4 2 red2 true

theorem terminal4_mem (g b e a p : Nat) (hb : b<=1) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 8+24*g+8*b=4*e+3*a+2*p) (hr : red4 g b e a p=false) :
    (g,b,(e,a,p)) ∈ domain4 := by
  have h := bound4 g b e a p hb he ha hc hs hr
  apply dom_mem 8 4 g b e a p red4 false (by omega) (by omega) he ha hc hs hr
  simp

theorem terminal2_mem (g b e a p : Nat) (hb : b<=1) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 4+12*g+4*b=4*e+3*a+2*p) (hnotpure : a+p>0)
    (hr : red2 g b e a p=false) : (g,b,(e,a,p)) ∈ domain2 := by
  have h := bound2 g b e a p hb he ha hc hs hnotpure hr
  apply dom_mem 4 2 g b e a p red2 true (by omega) (by omega) he ha hc hs hr
  exact fun _ => hnotpure

-- Elementary row macroblocks: remove three E or four A; a single exception.
theorem elementary_macro (M e a : Nat) (hM : M>=16) (hmod : M%12=4 ∨ M%12=8)
    (he : e>=1) (ha : a%2=0) (hB : 4*e+3*a>=M) :
    e>=4 ∨ a>=4 ∨ (M=16 ∧ e=3 ∧ a=2) := by omega

theorem pure2_reserve (g b : Nat) (hb : b<=1) (h : 3*g+b>=1) :
    (∃ r,3*g+b=1+2*r) ∨ (g>=1 ∧ b=1 ∧ ∃ r,3*g+b=4+2*r) ∨
    (g>=2 ∧ b=0 ∧ ∃ r,3*g+b=6+2*r) := by
  by_cases ho : (3*g+b)%2=1
  · exact Or.inl ⟨(3*g+b-1)/2,by omega⟩
  by_cases hb1 : b=1
  · exact Or.inr (Or.inl ⟨by omega,hb1,(3*g+b-4)/2,by omega⟩)
  · exact Or.inr (Or.inr ⟨by omega,by omega,(3*g+b-6)/2,by omega⟩)

def c4Menu : List Row := [
  (0,0,(0,0,12),"0123456789ABCDEFGHIJKLMN"),
  (0,0,(0,2,9),"G08H19IJ234567ABCDEFKLMN"),
  (0,0,(0,4,6),"G08I4EH19J5FKL2367ABCDMN"),
  (0,0,(0,6,3),"G08A1IM2CJ39D4HN5B67EFKL"),
  (0,0,(0,8,0),"G08A1IM2C49KN3D5EJB6HL7F"),
  (0,0,(1,2,7),"028BJ39A1IMN4567CDEFGHKL"),
  (0,0,(1,4,4),"0126J394FIE7K58LCDABGHMN"),
  (0,0,(1,6,1),"028BE1MA3K96NL7FG4CH5DIJ"),
  (0,0,(2,0,8),"0126534789ABCDEFGHIJKLMN"),
  (0,0,(2,2,5),"0126934BA5M78NCDGHEFIJKL"),
  (0,0,(2,4,2),"0126DBILK48J39A7G5CHEFMN"),
  (0,0,(3,2,3),"0126A348IGJKL59H7BCDEFMN"),
  (0,0,(3,4,0),"0126ECHIDFLMK48J39A7GN5B"),
  (0,0,(4,0,4),"0126534789AEDBCFGHIJKLMN"),
  (0,0,(4,2,1),"0126A348BFHKIDEGL597CJMN"),
  (0,0,(6,0,0),"0126534789AEDBCFGHIMLJKN")
]
def v4Menu : List Row := [
  (0,0,(0,0,12),"0123456789ABCDEFGHIJKLMN"),
  (0,0,(0,2,9),"G08H19IJ234567ABCDEFKLMN"),
  (0,0,(0,4,6),"G08A1I92JH3BCDMN45KL67EF"),
  (0,0,(0,6,3),"G08A1IM2CJ39B4NH5DKL67EF"),
  (0,0,(0,8,0),"G08A1IM2CE3K94LN5BD6JH7F"),
  (0,0,(1,2,7),"028BH19A3GKL4567CDEFIJMN"),
  (0,0,(1,4,4),"0247H19N5BA3GM68CDEFIJKL"),
  (0,0,(1,6,1),"028BC1KM4AE5IL3F96NJ7DGH"),
  (0,0,(2,0,8),"0247135689ABCDEFGHIJKLMN"),
  (0,0,(2,2,5),"0247138BK6AL59CDEFGHIJMN"),
  (0,0,(2,4,2),"0247HILN81GJ39A5M6BKCDEF"),
  (0,0,(3,2,3),"0247138BACJKL596DIEFGHMN"),
  (0,0,(3,4,0),"0247HBELDFKN81GJ39A5MI6C"),
  (0,0,(4,0,4),"024713568ACF9BDEGHIJKLMN"),
  (0,0,(4,2,1),"0247138BCEGJDFHIL59K6AMN"),
  (0,0,(6,0,0),"024713568ACF9BGJKDEMHILN")
]
def c8Data : List Row := [
  (0,0,(2,0,0),"01256347"),
  (0,1,(1,2,3),"028B49C6AD1735EF"),
  (0,1,(1,4,0),"13AD089B4F725C6E"),
  (0,1,(2,2,1),"0125A37849CD6BEF"),
  (0,1,(3,0,2),"0125A378946BCDEF"),
  (1,0,(1,2,11),"028B49C6AD3517GHSTMNEFIJKLOPQRUV"),
  (1,0,(1,4,8),"028BG4K69EALUVFH3517OPIJCDMNQRST"),
  (1,0,(1,6,5),"028BG4K69EOAMTFNCHSPDL3517QRIJUV"),
  (1,0,(1,8,2),"028BG4KU6OI9QDMRLAVCHSJEPTFN3517"),
  (1,0,(3,0,10),"0125A378946BCDEFGHIJKLMNOPQRSTUV"),
  (1,0,(5,0,6),"0125A378E46CB9GJDFHIKLMNOPQRSTUV"),
  (1,0,(7,0,2),"0125A378E46CB9GJDFHIKMORLNPQSTUV")
]
def e8Data : List Row := [
  (0,0,(2,0,0),"01234567"),
  (0,1,(1,2,3),"1247089356ABCDEF"),
  (0,1,(1,4,0),"A15E0893472CFB6D"),
  (0,1,(2,2,1),"0123857A49CB6DEF"),
  (0,1,(3,0,2),"0123846A957BCDEF"),
  (1,0,(1,2,11),"1247356089ABCDEFGHIJKLMNOPQRSTUV"),
  (1,0,(1,4,8),"1247356089QAGRBHSTCDEFIJKLMNOPUV"),
  (1,0,(1,6,5),"1247356089QAGMBSHCTRDNIJUVOPEFKL"),
  (1,0,(1,8,2),"1247356089QAGMBSHCTKDOLERPFNIJUV"),
  (1,0,(3,0,10),"0123857A946BCDEFGHSTIJUVKLOPMNQR"),
  (1,0,(5,0,6),"0123857AC46E9BGJDFHIKLMNOPQRSTUV"),
  (1,0,(7,0,2),"0123857AC46E9BGJDFHIKMORLNPQSTUV")
]
def c42aData : List Row := [
  (0,0,(2,0,0),"01274356"),
  (0,1,(1,2,3),"0145A28B6937CDEF"),
  (0,1,(1,4,0),"815C03729A4BEF6D"),
  (0,1,(2,2,1),"0127835A49CD6BEF"),
  (0,1,(3,0,2),"0127835A946BCDEF"),
  (1,0,(1,2,11),"0145A28B6937GHSTCDEFIJKLMNOPQRUV"),
  (1,0,(1,4,8),"0145A28J6HI9QBGR37UVCDEFKLMNOPST"),
  (1,0,(1,6,5),"012735684CP9HVDJUEGIFOKLQRMNABST"),
  (1,0,(1,8,2),"012735684CP9HAJSRDNFMTOEIGBQKLUV"),
  (1,0,(3,0,10),"0127835A946BCDEFGHIJKLMNOPQRSTUV"),
  (1,0,(5,0,6),"0127835AE46CB9GJDFHIKLMNOPQRSTUV"),
  (1,0,(7,0,2),"0127835AE46CB9GJDFHIKMORLNPQSTUV")
]
def c42bData : List Row := [
  (0,0,(2,0,0),"01274356"),
  (0,1,(1,2,3),"018B49C5AD2637EF"),
  (0,1,(1,4,0),"A23C0895671DEB4F"),
  (0,1,(2,2,1),"0127836A49CB5DEF"),
  (0,1,(3,0,2),"0127836A945BCDEF"),
  (1,0,(1,2,11),"1234567089ABCDEFGHIJKLMNOPQRSTUV"),
  (1,0,(1,4,8),"1234567089QAGRBHSTCDEFIJKLMNOPUV"),
  (1,0,(1,6,5),"1234567089QAGMBSHCTRDNIJUVOPEFKL"),
  (1,0,(1,8,2),"1234567089QAGMBSHCTKDOLERPFNIJUV"),
  (1,0,(3,0,10),"0127836A945BCDEFGHSTIJUVKLOPMNQR"),
  (1,0,(5,0,6),"0127836AC45E9BGJDFHIKLMNOPQRSTUV"),
  (1,0,(7,0,2),"0127836AC45E9BGJDFHIKMORLNPQSTUV")
]
def k2Menu : List Row := [
  (0,0,(0,0,6),"0123456789AB"),
  (0,0,(0,2,3),"804915AB2367"),
  (0,0,(0,4,0),"80461A52B937"),
  (0,0,(1,2,1),"0247915638AB"),
  (0,0,(2,0,2),"0247135689AB")
]
def k2Pair : List Row := [
  (0,2,(2,0,0),"02471356")
]
def k2Data : List Row := [
  (1,0,(1,2,3),"1347089256ABCDEF"),
  (1,0,(1,4,0),"1347089A5E2CFB6D"),
  (1,0,(2,0,4),"1347025689ABCDEF"),
  (1,0,(2,2,1),"1347028BC6AD59EF"),
  (1,0,(3,0,2),"1347059C268DABEF")
]
def k2Pure : List Row := [
  (0,1,(2,0,0),"02471356"),
  (1,1,(5,0,0),"13478AGJDFHI059C62BE"),
  (2,0,(7,0,0),"1347059C26AFG8BIHDEJKMORLNPQ")
]
def e4Exception : List Row := [
  (0,1,(0,2,3),"0451236789AB")
]

def checkRows (ms : List Nat) (K : List Vec) (rows : List Row) : Bool :=
  rows.all fun (g,b,p,s) => valid (regionK ms K g b true) p (decode p s)
def rowDomain (rows : List Row) : List (Nat × Nat × Profile) := rows.map fun (g,b,p,_) => (g,b,p)
def menuDomain (rows : List Row) : List Profile := rows.map fun (_,_,p,_) => p
def checkMenu (ms : List Nat) (K : List Vec) (rows : List Row) : Bool :=
  rows.all fun (_,_,p,s) => valid (regionK ms K 1 0 false) p (decode p s)
theorem c4_menu_domain : menuDomain c4Menu=menu4 := by decide
theorem v4_menu_domain : menuDomain v4Menu=menu4 := by decide
theorem k2_menu_domain : menuDomain k2Menu=menu2 := by decide
theorem c4_menu : checkMenu [4] (prod [4]) c4Menu=true := by decide
theorem v4_menu : checkMenu [2,2] (prod [2,2]) v4Menu=true := by decide
theorem k2_menu : checkMenu [2] (prod [2]) k2Menu=true := by decide
theorem k2_pair : k2Pair.all (fun (_,_,p,s) => valid (regionK [2] (prod [2]) 0 2 false) p (decode p s))=true := by decide
theorem c8_domain : rowDomain c8Data=domain4 := by decide
theorem c8_cover : checkRows [8] [[0],[2],[4],[6]] c8Data=true := by decide
theorem e8_domain : rowDomain e8Data=domain4 := by decide
theorem e8_cover : checkRows [2,2,2] [[0,0,0],[0,1,0],[1,0,0],[1,1,0]] e8Data=true := by decide
theorem c42a_domain : rowDomain c42aData=domain4 := by decide
theorem c42a_cover : checkRows [4,2] [[0,0],[1,0],[2,0],[3,0]] c42aData=true := by decide
theorem c42b_domain : rowDomain c42bData=domain4 := by decide
theorem c42b_cover : checkRows [4,2] [[0,0],[0,1],[2,0],[2,1]] c42bData=true := by decide
theorem k2_domain : rowDomain k2Data=domain2 := by decide
theorem k2_cover : checkRows [4] [[0],[2]] k2Data=true := by decide
theorem k2_pure : checkRows [4] [[0],[2]] k2Pure=true := by decide
theorem e4_exception : checkRows [2,2] (prod [2,2]) e4Exception=true := by decide
theorem domain_count : domain4.length=12 ∧ domain2.length=5 := by decide
#print axioms bound4
#print axioms bound2
#print axioms terminal4_mem
#print axioms terminal2_mem
#print axioms elementary_macro
#print axioms pure2_reserve
#print axioms c4_menu_domain
#print axioms v4_menu_domain
#print axioms k2_menu_domain
#print axioms c4_menu
#print axioms v4_menu
#print axioms k2_menu
#print axioms k2_pair
#print axioms c8_domain
#print axioms c8_cover
#print axioms e8_domain
#print axioms e8_cover
#print axioms c42a_domain
#print axioms c42a_cover
#print axioms c42b_domain
#print axioms c42b_cover
#print axioms k2_domain
#print axioms k2_cover
#print axioms k2_pure
#print axioms e4_exception
#print axioms domain_count
end HigherPackets48
