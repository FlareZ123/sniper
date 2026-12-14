import Std.Tactic.BVDecide

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TernaryChain113

def p0 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then (8 : BitVec 8) else (0 : BitVec 8)

def p1 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then p0 w else (0 : BitVec 8)
  else if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)

def p2 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p1 w
  else if w.getLsbD 11 then (0 : BitVec 8) else p1 w

def p3 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then (0 : BitVec 8) else p1 w

def p4 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then p3 w else p2 w
  else if w.getLsbD 9 then p2 w else p2 w

def p5 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then (7 : BitVec 8) else (0 : BitVec 8)

def p6 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then p5 w else (0 : BitVec 8)

def p7 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p6 w
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p8 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p7 w else (0 : BitVec 8)

def p9 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p8 w else p4 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p4 w

def p10 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then p3 w else p2 w
  else if w.getLsbD 9 then p3 w else p2 w

def p11 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p3 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p10 w

def p12 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)

def p13 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then p12 w else (0 : BitVec 8)

def p14 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p13 w else (0 : BitVec 8)

def p15 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p14 w
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p16 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p15 w else p3 w

def p17 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p16 w else p9 w
  else if w.getLsbD 5 then p11 w else p9 w

def p18 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p2 w
  else if w.getLsbD 9 then p2 w else p2 w

def p19 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p8 w else p18 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p18 w

def p20 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p2 w else p2 w

def p21 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p8 w else p20 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p20 w

def p22 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p2 w
  else if w.getLsbD 9 then p3 w else p2 w

def p23 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p3 w
  else if w.getLsbD 9 then p3 w else p3 w

def p24 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p23 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p22 w

def p25 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p21 w
  else if w.getLsbD 5 then p24 w else p19 w

def p26 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p3 w else p2 w

def p27 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p3 w else p3 w

def p28 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p27 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p26 w

def p29 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 5 then p28 w else p21 w

def p30 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p29 w else p17 w
  else if w.getLsbD 3 then p25 w else p17 w

def p31 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then (1 : BitVec 8) else (0 : BitVec 8)

def p32 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then p0 w else (0 : BitVec 8)
  else if w.getLsbD 13 then p31 w else (0 : BitVec 8)

def p33 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p32 w
  else if w.getLsbD 11 then (0 : BitVec 8) else p1 w

def p34 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p33 w else p2 w

def p35 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then (4 : BitVec 8) else (0 : BitVec 8)

def p36 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then p35 w else (0 : BitVec 8)

def p37 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p36 w
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p38 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p37 w else (0 : BitVec 8)

def p39 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p8 w else p34 w
  else if w.getLsbD 7 then p38 w else p20 w

def p40 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p39 w
  else if w.getLsbD 5 then p24 w else p19 w

def p41 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p29 w else p17 w
  else if w.getLsbD 3 then p40 w else p17 w

def p42 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p4 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p4 w

def p43 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else p10 w

def p44 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p16 w else p42 w
  else if w.getLsbD 5 then p43 w else p42 w

def p45 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else p4 w

def p46 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (1 : BitVec 8)
  else if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)

def p47 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then p46 w else (0 : BitVec 8)

def p48 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p47 w else (0 : BitVec 8)

def p49 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p48 w
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p50 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p49 w else p4 w

def p51 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (3 : BitVec 8)
  else if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)

def p52 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then p51 w else (0 : BitVec 8)

def p53 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (4 : BitVec 8)
  else if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)

def p54 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then p53 w else (0 : BitVec 8)

def p55 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p52 w
  else if w.getLsbD 11 then p54 w else (0 : BitVec 8)

def p56 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p55 w
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p57 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p56 w else p10 w

def p58 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p16 w else p50 w
  else if w.getLsbD 5 then p57 w else p45 w

def p59 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p18 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p18 w

def p60 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then (2 : BitVec 8) else (0 : BitVec 8)

def p61 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then (5 : BitVec 8) else (0 : BitVec 8)

def p62 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then p0 w else p60 w
  else if w.getLsbD 13 then p61 w else (0 : BitVec 8)

def p63 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p62 w
  else if w.getLsbD 11 then (0 : BitVec 8) else p1 w

def p64 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p63 w else p2 w

def p65 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then (3 : BitVec 8) else (0 : BitVec 8)

def p66 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else p65 w
  else if w.getLsbD 13 then p61 w else (0 : BitVec 8)

def p67 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p66 w
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p68 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p67 w else (0 : BitVec 8)

def p69 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p64 w
  else if w.getLsbD 7 then p68 w else p20 w

def p70 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else p22 w

def p71 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p69 w
  else if w.getLsbD 5 then p70 w else p59 w

def p72 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else p58 w
  else if w.getLsbD 3 then p71 w else p44 w

def p73 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p16 w else p45 w
  else if w.getLsbD 5 then p43 w else p45 w

def p74 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else p18 w

def p75 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (6 : BitVec 8)
  else if w.getLsbD 13 then (6 : BitVec 8) else (0 : BitVec 8)

def p76 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 15 then p75 w else (0 : BitVec 8)

def p77 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else p76 w
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p78 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p77 w else (0 : BitVec 8)

def p79 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p78 w else p20 w

def p80 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p79 w
  else if w.getLsbD 5 then p70 w else p74 w

def p81 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then p80 w else p73 w

def p82 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then p81 w else p41 w
  else if w.getLsbD 1 then p72 w else p30 w

def p83 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then (8 : BitVec 8) else (0 : BitVec 8)

def p84 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then p83 w else (0 : BitVec 8)
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p85 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p84 w
  else if w.getLsbD 9 then (0 : BitVec 8) else p84 w

def p86 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then (0 : BitVec 8) else p84 w

def p87 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p86 w else p85 w
  else if w.getLsbD 7 then p85 w else p85 w

def p88 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then (7 : BitVec 8) else (0 : BitVec 8)

def p89 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p88 w else (0 : BitVec 8)

def p90 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p89 w
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p91 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p90 w else (0 : BitVec 8)

def p92 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p91 w else p87 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p87 w

def p93 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p86 w else p85 w
  else if w.getLsbD 7 then p86 w else p85 w

def p94 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p86 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p93 w

def p95 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)

def p96 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p95 w else (0 : BitVec 8)

def p97 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p96 w else (0 : BitVec 8)

def p98 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p97 w
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p99 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 5 then p98 w else p86 w

def p100 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p99 w else p92 w
  else if w.getLsbD 3 then p94 w else p92 w

def p101 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (1 : BitVec 8)
  else if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)

def p102 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p101 w else (0 : BitVec 8)

def p103 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p102 w else (0 : BitVec 8)

def p104 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p103 w
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p105 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p91 w else p87 w
  else if w.getLsbD 5 then p104 w else p87 w

def p106 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (3 : BitVec 8)
  else if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)

def p107 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p106 w else (0 : BitVec 8)

def p108 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (4 : BitVec 8)
  else if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)

def p109 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p108 w else (0 : BitVec 8)

def p110 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p107 w
  else if w.getLsbD 9 then p109 w else (0 : BitVec 8)

def p111 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p110 w
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p112 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p86 w
  else if w.getLsbD 5 then p111 w else p93 w

def p113 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p99 w else p105 w
  else if w.getLsbD 3 then p112 w else p92 w

def p114 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p85 w
  else if w.getLsbD 7 then p85 w else p85 w

def p115 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p91 w else p114 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p114 w

def p116 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p85 w else p85 w

def p117 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then (2 : BitVec 8) else (0 : BitVec 8)

def p118 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then (5 : BitVec 8) else (0 : BitVec 8)

def p119 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then p83 w else p117 w
  else if w.getLsbD 11 then p118 w else (0 : BitVec 8)

def p120 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p119 w
  else if w.getLsbD 9 then (0 : BitVec 8) else p84 w

def p121 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p120 w else p85 w

def p122 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (6 : BitVec 8)
  else if w.getLsbD 11 then (6 : BitVec 8) else (0 : BitVec 8)

def p123 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 13 then p122 w else (0 : BitVec 8)

def p124 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else p123 w
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p125 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p124 w else (0 : BitVec 8)

def p126 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p91 w else p121 w
  else if w.getLsbD 5 then p125 w else p116 w

def p127 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p85 w
  else if w.getLsbD 7 then p86 w else p85 w

def p128 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p86 w
  else if w.getLsbD 7 then p86 w else p86 w

def p129 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p128 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p127 w

def p130 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else p126 w
  else if w.getLsbD 3 then p129 w else p115 w

def p131 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p91 w else p116 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p116 w

def p132 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p86 w else p85 w

def p133 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p86 w else p86 w

def p134 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p133 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p132 w

def p135 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then p134 w else p131 w

def p136 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then p135 w else p113 w
  else if w.getLsbD 1 then p130 w else p100 w

def p137 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then (8 : BitVec 8) else (0 : BitVec 8)

def p138 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then p137 w else (0 : BitVec 8)
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p139 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p138 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p138 w

def p140 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else p138 w

def p141 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p140 w else p139 w
  else if w.getLsbD 5 then p139 w else p139 w

def p142 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then (7 : BitVec 8) else (0 : BitVec 8)

def p143 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p142 w else (0 : BitVec 8)

def p144 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p143 w
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p145 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 5 then p144 w else (0 : BitVec 8)

def p146 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p145 w else p141 w
  else if w.getLsbD 3 then (0 : BitVec 8) else p141 w

def p147 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then (2 : BitVec 8) else (0 : BitVec 8)

def p148 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then (5 : BitVec 8) else (0 : BitVec 8)

def p149 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then p137 w else p147 w
  else if w.getLsbD 9 then p148 w else (0 : BitVec 8)

def p150 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p149 w
  else if w.getLsbD 7 then (0 : BitVec 8) else p138 w

def p151 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p140 w else p139 w
  else if w.getLsbD 5 then p150 w else p139 w

def p152 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (1 : BitVec 8)
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p153 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p152 w else (0 : BitVec 8)

def p154 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p153 w else (0 : BitVec 8)

def p155 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (6 : BitVec 8)
  else if w.getLsbD 9 then (6 : BitVec 8) else (0 : BitVec 8)

def p156 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 11 then p155 w else (0 : BitVec 8)

def p157 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p156 w
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p158 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p154 w
  else if w.getLsbD 5 then p157 w else (0 : BitVec 8)

def p159 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p145 w else p151 w
  else if w.getLsbD 3 then p158 w else p141 w

def p160 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p140 w else p139 w
  else if w.getLsbD 5 then p140 w else p139 w

def p161 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (3 : BitVec 8)
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p162 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p161 w else (0 : BitVec 8)

def p163 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (4 : BitVec 8)
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p164 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p163 w else (0 : BitVec 8)

def p165 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else p162 w
  else if w.getLsbD 7 then p164 w else (0 : BitVec 8)

def p166 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p165 w
  else if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)

def p167 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else p140 w
  else if w.getLsbD 3 then p166 w else p160 w

def p168 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 11 then (0 : BitVec 8) else (0 : BitVec 8)

def p169 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p168 w else (0 : BitVec 8)

def p170 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p169 w else (0 : BitVec 8)

def p171 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p170 w
  else if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)

def p172 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then p171 w else p140 w

def p173 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then p172 w else p159 w
  else if w.getLsbD 1 then p167 w else p146 w

def p174 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then (8 : BitVec 8) else (0 : BitVec 8)

def p175 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p174 w else (0 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p176 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p175 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p175 w

def p177 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 5 then (0 : BitVec 8) else p175 w

def p178 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p177 w else p176 w
  else if w.getLsbD 3 then p176 w else p176 w

def p179 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then (2 : BitVec 8) else (0 : BitVec 8)

def p180 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then (5 : BitVec 8) else (0 : BitVec 8)

def p181 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then p174 w else p179 w
  else if w.getLsbD 7 then p180 w else (0 : BitVec 8)

def p182 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p181 w
  else if w.getLsbD 5 then (0 : BitVec 8) else p175 w

def p183 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p177 w else p176 w
  else if w.getLsbD 3 then p182 w else p176 w

def p184 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (3 : BitVec 8)
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p185 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p184 w else (0 : BitVec 8)

def p186 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)

def p187 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p186 w else (0 : BitVec 8)

def p188 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p185 w
  else if w.getLsbD 5 then p187 w else (0 : BitVec 8)

def p189 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (6 : BitVec 8)
  else if w.getLsbD 7 then (6 : BitVec 8) else (0 : BitVec 8)

def p190 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then p189 w else (0 : BitVec 8)

def p191 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p190 w
  else if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)

def p192 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else p188 w
  else if w.getLsbD 3 then p191 w else (0 : BitVec 8)

def p193 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 9 then (7 : BitVec 8) else (0 : BitVec 8)

def p194 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then p193 w else (0 : BitVec 8)

def p195 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else p194 w
  else if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)

def p196 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then p195 w else (0 : BitVec 8)

def p197 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then p196 w else p183 w
  else if w.getLsbD 1 then p192 w else p178 w

def p198 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (8 : BitVec 8) else (0 : BitVec 8)

def p199 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p198 w else (0 : BitVec 8)
  else if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)

def p200 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else p199 w
  else if w.getLsbD 3 then (0 : BitVec 8) else p199 w

def p201 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (3 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p202 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p198 w else (0 : BitVec 8)
  else if w.getLsbD 5 then p201 w else (0 : BitVec 8)

def p203 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)

def p204 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 5 then p203 w else (0 : BitVec 8)

def p205 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else p202 w
  else if w.getLsbD 3 then p204 w else p199 w

def p206 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (6 : BitVec 8) else (0 : BitVec 8)

def p207 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 7 then (7 : BitVec 8) else (0 : BitVec 8)

def p208 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then p198 w else p206 w
  else if w.getLsbD 5 then p207 w else (0 : BitVec 8)

def p209 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else p208 w
  else if w.getLsbD 3 then (0 : BitVec 8) else p199 w

def p210 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then (0 : BitVec 8) else p199 w

def p211 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then p210 w else p205 w
  else if w.getLsbD 1 then p209 w else p200 w

def p212 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 5 then (8 : BitVec 8) else (0 : BitVec 8)

def p213 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p212 w else (0 : BitVec 8)
  else if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)

def p214 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 5 then (6 : BitVec 8) else (0 : BitVec 8)

def p215 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (3 : BitVec 8)
  else if w.getLsbD 5 then (7 : BitVec 8) else (0 : BitVec 8)

def p216 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then p212 w else p214 w
  else if w.getLsbD 3 then p215 w else (0 : BitVec 8)

def p217 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 5 then (0 : BitVec 8) else (0 : BitVec 8)

def p218 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then p217 w else (0 : BitVec 8)

def p219 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then (0 : BitVec 8) else p216 w
  else if w.getLsbD 1 then p218 w else p213 w

def p220 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then (6 : BitVec 8) else (0 : BitVec 8)

def p221 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 3 then (7 : BitVec 8) else (0 : BitVec 8)

def p222 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (0 : BitVec 8) else (0 : BitVec 8)
  else if w.getLsbD 3 then (8 : BitVec 8) else (0 : BitVec 8)

def p223 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then p222 w else p220 w
  else if w.getLsbD 1 then p221 w else (0 : BitVec 8)

def p224 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then (0 : BitVec 8) else (7 : BitVec 8)
  else if w.getLsbD 1 then (8 : BitVec 8) else (0 : BitVec 8)

def p225 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 0 then
    if w.getLsbD 1 then (9 : BitVec 8) else (8 : BitVec 8)
  else if w.getLsbD 1 then (9 : BitVec 8) else (0 : BitVec 8)

def p226 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 2 then
    if w.getLsbD 3 then (9 : BitVec 8) else p224 w
  else if w.getLsbD 3 then p225 w else (0 : BitVec 8)

def p227 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 4 then
    if w.getLsbD 5 then (9 : BitVec 8) else p223 w
  else if w.getLsbD 5 then p226 w else (0 : BitVec 8)

def p228 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 6 then
    if w.getLsbD 7 then (9 : BitVec 8) else p219 w
  else if w.getLsbD 7 then p227 w else (0 : BitVec 8)

def p229 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 8 then
    if w.getLsbD 9 then (9 : BitVec 8) else p211 w
  else if w.getLsbD 9 then p228 w else (0 : BitVec 8)

def p230 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 10 then
    if w.getLsbD 11 then (9 : BitVec 8) else p197 w
  else if w.getLsbD 11 then p229 w else (0 : BitVec 8)

def p231 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 12 then
    if w.getLsbD 13 then (9 : BitVec 8) else p173 w
  else if w.getLsbD 13 then p230 w else (0 : BitVec 8)

def p232 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 14 then
    if w.getLsbD 15 then (9 : BitVec 8) else p136 w
  else if w.getLsbD 15 then p231 w else (0 : BitVec 8)

def p233 (w : BitVec 20) : BitVec 8 :=
  if w.getLsbD 16 then
    if w.getLsbD 17 then (9 : BitVec 8) else p82 w
  else if w.getLsbD 17 then p232 w else (0 : BitVec 8)

-- Literal forbidden two-edge stars in the ten-site bipartite window.
def legal (w : BitVec 20) : Bool :=
  !(w.getLsbD 2 && w.getLsbD 3 && w.getLsbD 1) &&
  !(w.getLsbD 4 && w.getLsbD 5 && w.getLsbD 3) &&
  !(w.getLsbD 6 && w.getLsbD 7 && w.getLsbD 5) &&
  !(w.getLsbD 6 && w.getLsbD 7 && w.getLsbD 1) &&
  !(w.getLsbD 6 && w.getLsbD 5 && w.getLsbD 1) &&
  !(w.getLsbD 8 && w.getLsbD 9 && w.getLsbD 7) &&
  !(w.getLsbD 8 && w.getLsbD 9 && w.getLsbD 3) &&
  !(w.getLsbD 8 && w.getLsbD 7 && w.getLsbD 3) &&
  !(w.getLsbD 10 && w.getLsbD 11 && w.getLsbD 9) &&
  !(w.getLsbD 10 && w.getLsbD 11 && w.getLsbD 5) &&
  !(w.getLsbD 10 && w.getLsbD 9 && w.getLsbD 5) &&
  !(w.getLsbD 12 && w.getLsbD 13 && w.getLsbD 11) &&
  !(w.getLsbD 12 && w.getLsbD 13 && w.getLsbD 7) &&
  !(w.getLsbD 12 && w.getLsbD 11 && w.getLsbD 7) &&
  !(w.getLsbD 14 && w.getLsbD 15 && w.getLsbD 13) &&
  !(w.getLsbD 14 && w.getLsbD 15 && w.getLsbD 9) &&
  !(w.getLsbD 14 && w.getLsbD 13 && w.getLsbD 9) &&
  !(w.getLsbD 16 && w.getLsbD 17 && w.getLsbD 15) &&
  !(w.getLsbD 16 && w.getLsbD 17 && w.getLsbD 11) &&
  !(w.getLsbD 16 && w.getLsbD 15 && w.getLsbD 11) &&
  !(w.getLsbD 18 && w.getLsbD 19 && w.getLsbD 17) &&
  !(w.getLsbD 18 && w.getLsbD 19 && w.getLsbD 13) &&
  !(w.getLsbD 18 && w.getLsbD 19 && w.getLsbD 1) &&
  !(w.getLsbD 18 && w.getLsbD 17 && w.getLsbD 13) &&
  !(w.getLsbD 18 && w.getLsbD 17 && w.getLsbD 1) &&
  !(w.getLsbD 18 && w.getLsbD 13 && w.getLsbD 1) &&
  !(w.getLsbD 1 && w.getLsbD 0 && w.getLsbD 2) &&
  !(w.getLsbD 1 && w.getLsbD 0 && w.getLsbD 6) &&
  !(w.getLsbD 1 && w.getLsbD 0 && w.getLsbD 18) &&
  !(w.getLsbD 1 && w.getLsbD 2 && w.getLsbD 6) &&
  !(w.getLsbD 1 && w.getLsbD 2 && w.getLsbD 18) &&
  !(w.getLsbD 1 && w.getLsbD 6 && w.getLsbD 18) &&
  !(w.getLsbD 3 && w.getLsbD 2 && w.getLsbD 4) &&
  !(w.getLsbD 3 && w.getLsbD 2 && w.getLsbD 8) &&
  !(w.getLsbD 3 && w.getLsbD 4 && w.getLsbD 8) &&
  !(w.getLsbD 5 && w.getLsbD 4 && w.getLsbD 6) &&
  !(w.getLsbD 5 && w.getLsbD 4 && w.getLsbD 10) &&
  !(w.getLsbD 5 && w.getLsbD 6 && w.getLsbD 10) &&
  !(w.getLsbD 7 && w.getLsbD 6 && w.getLsbD 8) &&
  !(w.getLsbD 7 && w.getLsbD 6 && w.getLsbD 12) &&
  !(w.getLsbD 7 && w.getLsbD 8 && w.getLsbD 12) &&
  !(w.getLsbD 9 && w.getLsbD 8 && w.getLsbD 10) &&
  !(w.getLsbD 9 && w.getLsbD 8 && w.getLsbD 14) &&
  !(w.getLsbD 9 && w.getLsbD 10 && w.getLsbD 14) &&
  !(w.getLsbD 11 && w.getLsbD 10 && w.getLsbD 12) &&
  !(w.getLsbD 11 && w.getLsbD 10 && w.getLsbD 16) &&
  !(w.getLsbD 11 && w.getLsbD 12 && w.getLsbD 16) &&
  !(w.getLsbD 13 && w.getLsbD 12 && w.getLsbD 14) &&
  !(w.getLsbD 13 && w.getLsbD 12 && w.getLsbD 18) &&
  !(w.getLsbD 13 && w.getLsbD 14 && w.getLsbD 18) &&
  !(w.getLsbD 15 && w.getLsbD 14 && w.getLsbD 16) &&
  !(w.getLsbD 17 && w.getLsbD 16 && w.getLsbD 18)

def potential := p233

theorem local_ledger (w : BitVec 20) (h : legal w = true) :
    (9 : BitVec 8) * ((if w.getLsbD 18 then (1 : BitVec 8) else 0) +
      (if w.getLsbD 19 then (1 : BitVec 8) else 0)) + potential w ≤
    9 + (if w.getLsbD 18 && w.getLsbD 17 then (1 : BitVec 8) else 0) +
      potential (w >>> 2) := by
  simp only [legal, potential, p233, p232, p231, p230, p229, p228, p227, p226, p225, p224, p223, p222, p221, p220, p219, p218, p217, p216, p215, p214, p213, p212, p211, p210, p209, p208, p207, p206, p205, p204, p203, p202, p201, p200, p199, p198, p197, p196, p195, p194, p193, p192, p191, p190, p189, p188, p187, p186, p185, p184, p183, p182, p181, p180, p179, p178, p177, p176, p175, p174, p173, p172, p171, p170, p169, p168, p167, p166, p165, p164, p163, p162, p161, p160, p159, p158, p157, p156, p155, p154, p153, p152, p151, p150, p149, p148, p147, p146, p145, p144, p143, p142, p141, p140, p139, p138, p137, p136, p135, p134, p133, p132, p131, p130, p129, p128, p127, p126, p125, p124, p123, p122, p121, p120, p119, p118, p117, p116, p115, p114, p113, p112, p111, p110, p109, p108, p107, p106, p105, p104, p103, p102, p101, p100, p99, p98, p97, p96, p95, p94, p93, p92, p91, p90, p89, p88, p87, p86, p85, p84, p83, p82, p81, p80, p79, p78, p77, p76, p75, p74, p73, p72, p71, p70, p69, p68, p67, p66, p65, p64, p63, p62, p61, p60, p59, p58, p57, p56, p55, p54, p53, p52, p51, p50, p49, p48, p47, p46, p45, p44, p43, p42, p41, p40, p39, p38, p37, p36, p35, p34, p33, p32, p31, p30, p29, p28, p27, p26, p25, p24, p23, p22, p21, p20, p19, p18, p17, p16, p15, p14, p13, p12, p11, p10, p9, p8, p7, p6, p5, p4, p3, p2, p1, p0] at h ⊢
  bv_decide

-- The exact sharp order-27 witness.
def left : List Nat := [0,2,5,6,8,11,14,15,17,18,20,23,24,26]
def right : List Nat := [0,1,3,4,7,9,10,12,13,16,19,21,22,25]
def targets : List Nat := [0,1,3,9]
def edge (x y : Nat) : Bool := targets.contains ((x + 27 - y) % 27)
def witnessOK : Bool :=
  left.length == 14 && right.length == 14 &&
  left.all (fun x => right.countP (fun y => edge x y) ≤ 1) &&
  right.all (fun y => left.countP (fun x => edge x y) ≤ 1) &&
  left.countP (fun x => right.contains ((x + 26) % 27)) == 9

theorem sharp_witness : witnessOK = true := by decide

#print axioms local_ledger
#print axioms sharp_witness

end TernaryChain113
