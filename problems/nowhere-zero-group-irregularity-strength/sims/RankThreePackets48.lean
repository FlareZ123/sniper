import RankTwoPackets48
namespace RankThreePackets48
open K4Packets48 HigherPackets48 RankTwoPackets48
set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem bound32 (g b e a p : Nat) (hb : b<=1) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 32+24*g+8*b=4*e+3*a+2*p) (hr : red4 g b e a p=false) : g=0 := by
  by_cases hg : g=0
  · exact hg
  have hgr : red4 (g+1) b e a p=false := by
    have hg1 : g>=1 := by omega
    simpa [red4,hg1] using hr
  have h := bound4 (g+1) b e a p hb he ha hc (by omega) hgr
  omega

def domain32 : List (Nat × Nat × Profile) :=
  (List.range 2).flatMap fun b => (term 32 4 red4 false 0 b).map fun p => (0,b,p)

theorem terminal32_mem (g b e a p : Nat) (hb : b<=1) (he : e>=1) (ha : a%2=0)
    (hc : e+a>=2) (hs : 32+24*g+8*b=4*e+3*a+2*p) (hr : red4 g b e a p=false) : (g,b,(e,a,p)) ∈ domain32 := by
  have hg := bound32 g b e a p hb he ha hc hs hr
  subst g
  unfold domain32
  apply List.mem_flatMap.mpr
  refine ⟨b,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_map.mpr
  refine ⟨(e,a,p),?_,rfl⟩
  unfold term
  apply List.mem_flatMap.mpr
  refine ⟨e,List.mem_range.mpr (by omega),?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨a,List.mem_range.mpr (by omega),?_⟩
  have hp : (32+6*4*0+2*4*b-4*e-3*a)/2=p := by omega
  dsimp only
  rw [hp,hr]
  have hn : 4*e+3*a+2*p=32+6*4*0+2*4*b := by omega
  simp [he,ha,hc,hn]

def c422aData : List Row := [
  (0,0,(1,2,3),"B128A3904C5D6E7F"),
  (0,0,(1,4,0),"037C514A28F69BDE"),
  (0,0,(2,0,4),"0123B89A4C5D6E7F"),
  (0,0,(2,2,1),"D25A037C918F4B6E"),
  (0,0,(3,0,2),"8167B23A09EF4C5D"),
  (0,0,(4,0,0),"01897236B4ADF5CE"),
  (0,1,(1,6,1),"L2AHF1ED49B5637CK8G0IJMN"),
  (0,1,(2,4,2),"B3HK04GJ918F5A27DCIL6EMN"),
  (0,2,(1,8,2),"IGTUB29H4JF5A36D17EV8RQCS0OPKLMN"),
  (0,2,(2,6,3),"08HKGMPQB1A725E3DL4NF69CORIJSTUV"),
  (0,2,(2,8,0),"THKPLNOVB1AE3D25F967U8QMCG0IJ4RS")
]
theorem c422a_domain : rowDomain c422aData=domain16 := by decide
theorem c422a_cover : checkRows [4,2,2] [[0,0,0],[1,0,0],[2,0,0],[3,0,0]] c422aData=true := by decide

def c422bData : List Row := [
  (0,0,(1,2,3),"B128A3904C5D6E7F"),
  (0,0,(1,4,0),"037C514A28F69BDE"),
  (0,0,(2,0,4),"0123B89A4C5D6E7F"),
  (0,0,(2,2,1),"D25A037C918F4B6E"),
  (0,0,(3,0,2),"8167B23A09EF4C5D"),
  (0,0,(4,0,0),"01897236B4ADF5CE"),
  (0,1,(1,6,1),"B9HI14D35E26C07FAGN8JMKL"),
  (0,1,(2,4,2),"B1JKF9AC73405D8IN2LM6EGH"),
  (0,2,(1,8,2),"VHKR716F4B35EU8Q9CD2GJAIL0OPMNST"),
  (0,2,(2,6,3),"D159LHOT734KAIBCF2GJ8PS0QR6EMNUV"),
  (0,2,(2,8,0),"NHQTSJMOI2GF3C945D6B17EV8R0KLAPU")
]
theorem c422b_domain : rowDomain c422bData=domain16 := by decide
theorem c422b_cover : checkRows [4,2,2] [[0,0,0],[0,1,0],[2,0,0],[2,1,0]] c422bData=true := by decide

def c822Data : List Row := [
  (0,0,(1,2,11),"J12GI3H04S5T6U7V8O9PAQBRCKDLEMFN"),
  (0,0,(1,4,8),"JGHIA28Q3P19O0BR4S5T6U7VCKDLEMFN"),
  (0,0,(1,6,5),"G16FI3H05TM8E29ROBJNPU4S7VAQCKDL"),
  (0,0,(1,8,2),"017UJ2HV3SO4KE5BR6LQ8IMACTDG9PFN"),
  (0,0,(2,0,12),"0123JGHI4S5T6U7V8O9PAQBRCKDLEMFN"),
  (0,0,(2,2,9),"Q2AI08BJH1GR3O4S5T6U7V9PCKDLEMFN"),
  (0,0,(2,4,6),"H17F02AOQ8IRBG3CNJKV4S5T6U9PDLEM"),
  (0,0,(2,6,3),"N5OQCBHML1KA28J3G07VRDETFI4S6U9P"),
  (0,0,(2,8,0),"028QU56LI3HS4OE79PAJTBMRCF1DKGNV"),
  (0,0,(3,0,10),"P19H02GIO38J4S5T6U7VAQBRCKDLEMFN"),
  (0,0,(3,2,7),"018PJCHMIEGKB29R3O4S5T6U7VAQDLFN"),
  (0,0,(3,4,4),"K3QTU6BJ0EPVH1GA57R9I2CM4S8ODLFN"),
  (0,0,(3,6,1),"02GIF3KO18ST945P6NJ7CRAHBDULQVEM"),
  (0,0,(4,0,8),"01GHJ23I75AOV8QT4S6U9PBRCKDLEMFN"),
  (0,0,(4,2,5),"N35HJ6IVM8GU09EFP1O27T4SAQBRCKDL"),
  (0,0,(4,4,2),"96JKQBNUVHMO0IPRA28E3DG7F1CL4S5T"),
  (0,0,(5,0,6),"I13GH2LU06DJR89AQBOP4S5T7VCKEMFN"),
  (0,0,(5,2,3),"T1DHF23EG4MQN58A0COSK7JILV6U9PBR"),
  (0,0,(5,4,0),"O1STQ3UV045PE7MNBACLI2GJ6DH89FKR"),
  (0,0,(6,0,4),"L19DJ2QRV3AM07FGB8HIPENO4S5T6UCK"),
  (0,0,(6,2,1),"J4NOM58B39SUEADP0FQTVHLR716I2GCK"),
  (0,0,(7,0,2),"0123S47NQ89BMAJVGCDPRELOIFHK5T6U"),
  (0,0,(8,0,0),"F1MO036T24BLS5AJP78EC9INQDGVUHKR"),
  (0,1,(1,10,3),"M4PRH1GF2DU3TN5IQ7LJ8B6AS9EVCKO0abWXYZcd"),
  (0,1,(1,12,0),"WXYcR3OD4925VI6C17UJ8BTANdGZEKQHLSFMP0ab"),
  (0,1,(2,10,1),"I2ZcbXYdT1S94506UJ8BQCE3DMaGWFKRALNHOP7V")
]
theorem c822_domain : rowDomain c822Data=domain32 := by decide
theorem c822_cover : checkRows [8,2,2] [[0,0,0],[2,0,0],[4,0,0],[6,0,0]] c822Data=true := by decide

def c442Data : List Row := [
  (0,0,(1,2,11),"L14G026K5H378O9PAUBVCSDTEQFRIMJN"),
  (0,0,(1,4,8),"01KLT4PD58O9HSCG2637AUBVEQFRIMJN"),
  (0,0,(1,6,5),"07CVF1EQ3PL5GH894BRKOS26AUDTIMJN"),
  (0,0,(1,8,2),"07CVL3IU5RH894AQGBF1JMENPKOS26DT"),
  (0,0,(2,0,12),"0145LGHK26378O9PAUBVCSDTEQFRIMJN"),
  (0,0,(2,2,9),"0145DCKLP9GHST26378OAUBVEQFRIMJN"),
  (0,0,(2,4,6),"V5CM07DUT1SI3HK4GLAB268O9PEQFRJN"),
  (0,0,(2,6,3),"95JR07CVB1AG2MN3KL4H6FPISU8ODTEQ"),
  (0,0,(2,8,0),"07DUMFIVR2PG3NE4AJ6LH895BQ1CTKOS"),
  (0,0,(3,0,10),"014573HLMGIK268O9PAUBVCSDTEQFRJN"),
  (0,0,(3,2,7),"R4FGBCIL0MSUK5H1AV26378O9PDTEQJN"),
  (0,0,(3,4,4),"B17D02JLK6PVI3HO8G49T5MNAUCSEQFR"),
  (0,0,(3,6,1),"78EHL9IQ0MSUN3KF4B1CT5DOAJPGRV26"),
  (0,0,(4,0,8),"0145K8IQMEGONHJL26379PAUBVCSDTFR"),
  (0,0,(4,2,5),"L14GR2BM06HJK8NV5FUAIO379PCSDTEQ"),
  (0,0,(4,4,2),"I1PQU5AHG7SV08BNM2K93EJ6L4CODTFR"),
  (0,0,(5,0,6),"K1QR04EUJ59FIAHPLGMN26378OBVCSDT"),
  (0,0,(5,2,3),"41BQK3CFL6PU07HIM9GV5AR2ES8ODTJN"),
  (0,0,(5,4,0),"418T03FO569UC7KRMGJLPANQBHVDI2ES"),
  (0,0,(6,0,4),"O18HN2EFR3DL04GKU56TQ7AJ9PBVCSIM"),
  (0,0,(6,2,1),"12EPS3BG74DU95JR0AFHQILTK6MCNV8O"),
  (0,0,(7,0,2),"O1ANR2BMU48IQ5FGV6CLDEJK0HST379P"),
  (0,0,(8,0,0),"G1CDQ24S06FTI7ABK8JR59EMVHNP3LOU"),
  (0,1,(1,10,3),"TPXYF2D136S4OC5987BREL0JNHQVKWdGZcAUIMab"),
  (0,1,(1,12,0),"N3WdM5JP6RT7UH89LABOCK2DV1FQEISGXa0YZ4bc"),
  (0,1,(2,10,1),"c6MWdXYbL3IS4OB7C58TGAE2DV1FQ0JNHRUKZa9P")
]
theorem c442_domain : rowDomain c442Data=domain32 := by decide
theorem c442_cover : checkRows [4,4,2] [[0,0,0],[0,2,0],[2,0,0],[2,2,0]] c442Data=true := by decide

theorem domain32_count : domain32.length=26 := by decide
#print axioms bound32
#print axioms terminal32_mem
#print axioms domain32_count
#print axioms c422a_domain
#print axioms c422a_cover
#print axioms c422b_domain
#print axioms c422b_cover
#print axioms c822_domain
#print axioms c822_cover
#print axioms c442_domain
#print axioms c442_cover
end RankThreePackets48
