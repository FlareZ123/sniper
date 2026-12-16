import Std
namespace Last48_26
abbrev Profile := Nat × Nat × Nat

def profiles : List Profile := (List.range 13).flatMap fun e =>
  (List.range ((48-4*e)/3+1)).filterMap fun a =>
    if e>=2 && a>=2 && a%2==0 then some (e,a,(48-4*e-3*a)/2) else none

def validSum (center : Nat) (leaves : List Nat) : Bool :=
  leaves.all (fun x => x != 0 && x < 48) && center < 48 &&
  (leaves.map (fun x => x/4)).sum%12 == center/4 &&
  (leaves.map (fun x => x/2%2)).sum%2 == center/2%2 &&
  (leaves.map (fun x => x%2)).sum%2 == center%2

def check (pr : Profile) (s : String) : Bool := Id.run do
  let (e,a,p) := pr
  let ids := s.toList.map (fun x => x.toNat-33)
  if ids.length != 48 || !(List.range 48).all (fun i => ids.count i == 1) then return false
  let mut i := 0
  for _ in List.range e do
    let v := (ids.drop i).take 4
    if !validSum v[0]! (v.drop 1) then return false
    i := i+4
  for _ in List.range a do
    let v := (ids.drop i).take 3
    if !validSum v[0]! (v.drop 1) then return false
    i := i+3
  for _ in List.range p do
    if !validSum 0 ((ids.drop i).take 2) then return false
    i := i+2
  return i == 48

def covers : List String := ["!\"%N<#&59=M:$;'O(P+K,L)I*J8@1A4D.F/G-E0H2B3C6>7?","!\"%N3#&.9$<-:F/;ECGM'O(P+K,L)I*J5=7?1A0H6>2B4D8@","!2FM4#)*&9><CJ\"%N3BD:$;.6I'O1A(P/G0H+K,L-E5=7?8@","!#:<I%'C9)1(,MO2@P3>L+B8\"7$6?;AK&N0H-E/G*J.F4D5=","!'3=&9HK15MC*<J\"I#0FO)G,/NA.6+2LB%>;$:8@4D-E(P7?","!'-CP*28):B5+/\"6=<$9G#E>HKO(JL.?,4I7%3@DM0;F&N1A","!\"%N3#&.C-;M<$9:EF'O(P+K,L)I*J5=6>/G0H1A2B4D7?8@","!\"%N3#&.9$-0/:H;?M<FG7CE'O(P+K,L)I*J1A2B4D5=6>8@","!#7=?0;L8.9C&,OH$E\"5>N3@-:F<'6*J1A(P2B+K%M/G)I4D","!8DM,&9?O>BCI)A0'*J#L16N3\"4H27@%<:$;+K5=(P-E.F/G","!,58&\"4HI*KL@01B#DN)FJ3<-9E=AM.(+P2?%7C;$:'O/G6>","!.0;+%)O(=BKI4<&9>8$52\"1D/6#-G?HJ37M:EF'*PL,A@CN","!\"%N3#&.9$-0M:CH/;E<FG'O(P+K,L)I*J1A2B4D5=6>7?8@","!@BG&./?9,7N;2<A8:O#\"$*1JL'F%M+K-E(P)I0H3C4D5=6>","!9BJ8.=?P&1;D7>A#\"$5:NO2@6'4F(C<*3%M,L+K/G-E)I0H","!#(NK\"%H0'8GF)BM19IC*<35O&2E;-/=$@:AJ+.P,L6>4D7?","!/35D)@M'*7:.?ILB&=4;J69NC(>#-GH$EP0A<%8O,F1\"2+K","!9>N/+6B&),G#'8<2\";K:@OI$L*J-E(P4D%M.F0H1A3C5=7?","!\"%N3#&.9$-0</2MD:=?E15;FH7AG4BC'O(P+K,L)I*J6>8@","!*,C>'FG$(8<612EJ3DI-#/B\"A49L)0PH.;:@O%M+K7?&N5=","!8CN<*5OI#4:(=EH2-1F/')$.G9BJ\"3DL,A+>@&0KP6;%M7?","!\"%N3#&.9$-0M/24A1=ED;<C5BF:GH'O(P+K,L)I*J6>7?8@","!%'KD&-3J(,>4#:I)+7=*\"5E6;P?CMLNO<$98@2B1A0H.F/G","!234%#;=0.:<6,5KN'-@I)GOA\"B&1FE$H9DL>+8M/C7?(P*J","!1GO%6IJ+-0B\"9DK*@CM,>FLN.A;&82$3/')<EH5(4=#?P7:","!\",K@%+2?->HO9;MJ7=L<#/0$'5:8BG*6E1A&N(P.F)I3C4D","!$0E+,3D-%4LI89PB#/6@5:C?);M7AG>HK2\"1(<=&N'O*J.F","!&1>$\"-G3#;K028:/+.J)@BOE6CDFIN'*P<(5A%=M,H49L7?","!%'KD&-3J(,>4#:I)+7=?56HN9<OC\"*;$0ELMP8@2B1A.F/G","!3HN+%8BI,.79-@D/<LO#?AE0:KMG$16=\">'4F5&2);C*J(P","!'5;M,27>)CH(*0B/469J.GK$\"3A%:FIL#+DO1?<=P&N8@-E","!'6<5%@HM9?K1=JNG+04/.3B#,OP()-DL;>E8\"7I&F$2CA*:","!#9;5$*/F.?OP&2<H'):\"8GI@(+3A67L>1=BN%,C04MDJK-E"]

theorem all_profiles : profiles.length = 33 ∧ covers.length = 33 ∧
  (List.zip profiles covers).all (fun (p,c) => check p c) = true := by decide
#print axioms all_profiles
end Last48_26
