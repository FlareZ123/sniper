import HigherPackets48
namespace RankTwoPackets48
open K4Packets48 HigherPackets48
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem bound16 (g b e a p : Nat) (hb : b<=2) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 16+24*g+8*b=4*e+3*a+2*p) (hr : red4 g b e a p=false) : g=0 := by
  by_cases hg : g=0
  · exact hg
  exfalso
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
  have hp : p<=11 := by omega
  have hga : g=1 := by omega
  have haa : a<=8 := by omega
  have hee : e<=7 := by omega
  have finite : ∀ (b : Fin 3) (e : Fin 8) (a : Fin 9) (p : Fin 12),
      e.val>=1 → a.val%2=0 → e.val+a.val>=2 →
      16+24+8*b.val=4*e.val+3*a.val+2*p.val →
      red4 1 b.val e.val a.val p.val=true := by decide
  have ht := finite ⟨b,by omega⟩ ⟨e,by omega⟩ ⟨a,by omega⟩ ⟨p,by omega⟩ he ha hc (by simpa [hga] using hs)
  rw [hga] at hr
  simp [hr] at ht

def domain16 : List (Nat × Nat × Profile) :=
  (List.range 3).flatMap fun b => (term 16 4 red4 false 0 b).map fun p => (0,b,p)

theorem terminal16_mem (g b e a p : Nat) (hb : b<=2) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 16+24*g+8*b=4*e+3*a+2*p) (hr : red4 g b e a p=false) : (g,b,(e,a,p)) ∈ domain16 := by
  have hg := bound16 g b e a p hb he ha hc hs hr
  subst g
  unfold domain16
  apply List.mem_flatMap.mpr
  refine ⟨b,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨(e,a,p),?_,rfl⟩
  unfold term
  apply List.mem_flatMap.mpr
  refine ⟨e,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨a,List.mem_range.mpr (by omega),?_⟩
  have hp : (16+6*4*0+2*4*b-4*e-3*a)/2=p := by omega
  dsimp only
  rw [hp,hr]
  have hn : 4*e+3*a+2*p=16+6*4*0+2*4*b := by omega
  simp [he,ha,hc,hn]

theorem bound8k2 (g e a p : Nat) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 8+12*g=4*e+3*a+2*p) (hnotpure : a+p>0)
    (hr : red2 g 0 e a p=false) : g<=1 := by
  by_cases hg : g=0
  · omega
  have hg1 : g>=1 := by omega
  have hno : menu2.any (fits e a p)=false := by
    unfold red2 at hr
    simp [hg1] at hr
    apply List.any_eq_false.mpr
    rintro ⟨x,y,z⟩ hq
    rw [hr x y z hq]
    decide
  have hn (q : Profile) (hq : q ∈ menu2) : ¬ fits e a p q=true := List.any_eq_false.mp hno q hq
  have h1 := hn (0,0,6) (by decide)
  have h2 := hn (0,4,0) (by decide)
  have h3 := hn (2,0,2) (by decide)
  have h4 := hn (1,2,1) (by decide)
  have h5 := hn (0,2,3) (by decide)
  simp [fits] at h1 h2 h3 h4 h5
  omega

def domain8k2 : List (Nat × Nat × Profile) :=
  (List.range 2).flatMap fun g => (term 8 2 red2 true g 0).map fun p => (g,0,p)

theorem terminal8k2_mem (g e a p : Nat) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 8+12*g=4*e+3*a+2*p) (hnotpure : a+p>0)
    (hr : red2 g 0 e a p=false) : (g,0,(e,a,p)) ∈ domain8k2 := by
  have hg := bound8k2 g e a p he ha hc hs hnotpure hr
  unfold domain8k2
  apply List.mem_flatMap.mpr
  refine ⟨g,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨(e,a,p),?_,rfl⟩
  unfold term
  apply List.mem_flatMap.mpr
  refine ⟨e,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨a,List.mem_range.mpr (by omega),?_⟩
  have hp : (8+6*2*g+2*2*0-4*e-3*a)/2=p := by omega
  dsimp only
  rw [hp,hr]
  have hn : 4*e+3*a+2*p=8+6*2*g+2*2*0 := by omega
  simp [he,ha,hc,hn,hnotpure]

def c82Data : List Row := [
  (0,0,(1,2,3),"012F8379BE4C5D6A"),
  (0,0,(1,4,0),"012F83759CA46BDE"),
  (0,0,(2,0,4),"012F839E4C5D6A7B"),
  (0,0,(2,2,1),"012F345A68E9CD7B"),
  (0,0,(3,0,2),"012F435EC89D6A7B"),
  (0,0,(4,0,0),"012F345AB67EC89D"),
  (0,1,(1,6,1),"012F9367ADE5BG8K4HILCJMN"),
  (0,1,(2,4,2),"012F37GJ945BDE8HKCIL6AMN"),
  (0,2,(1,8,2),"KILM0GHJ8NQ4ORCP21369F7ADE5BSTUV"),
  (0,2,(2,6,3),"012FJLOV6357AD9BEI4G8HKCPUMNQRST"),
  (0,2,(2,8,0),"KILMJNOT0GH4PQ8RUCSV21369F7ADE5B")
]
def c44Data : List Row := [
  (0,0,(1,2,3),"028A514F3C6E7D9B"),
  (0,0,(1,4,0),"014F5278396ACBDE"),
  (0,0,(2,0,4),"018B239A4C5F7D6E"),
  (0,0,(2,2,1),"014F325C68E7AD9B"),
  (0,0,(3,0,2),"014F6235C8AE7D9B"),
  (0,0,(4,0,0),"014F6235879CEABD"),
  (0,1,(1,6,1),"014FG2I8HKJAL5369CDE7BMN"),
  (0,1,(2,4,2),"014FG28MHAN5369CDE7BIJKL"),
  (0,2,(1,8,2),"IKOV0GH8JML2NAPU514D6B37C9EFQRST"),
  (0,2,(2,6,3),"014FGIORH2J8PSAQT5369CDE7BKLMNUV"),
  (0,2,(2,8,0),"IKOVJNPS0GH2LMQ8URAT514D6B37C9EF")
]
def e4Data : List Row := [
  (1,0,(1,2,3),"0123C48D59EF67AB"),
  (1,0,(1,4,0),"0123C48A5E96FD7B"),
  (1,0,(2,0,4),"2347015689ABCDEF"),
  (1,0,(2,2,1),"0123468BD59A7CEF"),
  (1,0,(3,0,2),"0123468B579ACDEF")
]
def e4Pure : List Row := [
  (0,1,(2,0,0),"01472356"),
  (1,1,(5,0,0),"01GJ46HI52378ACF9BDE"),
  (2,0,(7,0,0),"0123468B579ACEGJDFHIKMORLNPQ")
]
def e8k2Data : List Row := [
  (1,0,(1,2,5),"1247356089ABCDEFGHIJ"),
  (1,0,(1,4,2),"1247356089IACJBDEFGH"),
  (1,0,(3,0,4),"0123845A967BCDEFGHIJ")
]
def e8k2Pure : List Row := [
  (0,0,(2,0,0),"01234567"),
  (0,1,(3,0,0),"018B2345679A")
]
theorem c82_domain : rowDomain c82Data=domain16 := by decide
theorem c44_domain : rowDomain c44Data=domain16 := by decide
theorem c82_cover : checkRows [8,2] [[0,0],[2,0],[4,0],[6,0]] c82Data=true := by decide
theorem c44_cover : checkRows [4,4] [[0,0],[0,2],[2,0],[2,2]] c44Data=true := by decide
theorem e4_domain : rowDomain e4Data=domain2 := by decide
theorem e4_cover : checkRows [2,2] [[0,0],[0,1]] e4Data=true := by decide
theorem e4_pure : checkRows [2,2] [[0,0],[0,1]] e4Pure=true := by decide
theorem e8k2_domain : rowDomain e8k2Data=domain8k2 := by decide
theorem e8k2_cover : checkRows [2,2,2] [[0,0,0],[0,0,1]] e8k2Data=true := by decide
theorem e8k2_pure : checkRows [2,2,2] [[0,0,0],[0,0,1]] e8k2Pure=true := by decide
theorem domain_count : domain16.length=11 ∧ domain8k2.length=3 := by decide
#print axioms bound16
#print axioms terminal16_mem
#print axioms bound8k2
#print axioms terminal8k2_mem
#print axioms c82_domain
#print axioms c44_domain
#print axioms c82_cover
#print axioms c44_cover
#print axioms e4_domain
#print axioms e4_cover
#print axioms e4_pure
#print axioms e8k2_domain
#print axioms e8k2_cover
#print axioms e8k2_pure
#print axioms domain_count
end RankTwoPackets48
