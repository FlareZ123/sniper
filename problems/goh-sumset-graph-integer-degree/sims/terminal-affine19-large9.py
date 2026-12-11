#!/usr/bin/env python3
"""Replay the exact strengthened A37 continuum cover for hybrid affine-19."""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

def gitblob(s):
    b=s.encode()
    return hashlib.sha1(f"blob {len(b)}\0".encode()+b).hexdigest()

s=Path(__file__).with_name("composite-mixed-terminal37.py").read_text()
assert gitblob(s)=="f1d781c4b8500c3cc94e8909c0e8619dfc7b8b4b"

def sub(old,new):
    global s
    assert old in s, old
    s=s.replace(old,new)

sub("T=s*D//(17*B)", "T=s*D*(12*Q0-57)//(209*Q0*B)")
sub("visit((D//17,D//2,0,D,0,D),0)", "visit((D//19,D//2,0,D,0,D),0)")
sub("""   L0=max(0,MY-E)
   if min(L0*(pl-HP)-pl*pl,L0*(pu-HP)-pu*pu)>0:return True
   llo=max(0,mlo-pu)
   lhi=min(H+E,Mhi-pl)
   Z=S-b-c-llo+lam
   R=2*T-Z
   Ymax=C if fullY else min(C,S-b-c-wl)""",
"""   locFull=fullY or (pl>G and (K0<0 or pl>pc))
   if locFull and wl>S-b-2*c:return True
   ymin2=max(T,c) if locFull else ymin
   MY2=kn(ymin2,ymin2,False)
   L0=max(0,MY2-E)
   if min(L0*(pl-HP)-pl*pl,L0*(pu-HP)-pu*pu)>0:return True
   llo=max(0,mlo-pu)
   lhi=min(H+E,Mhi-pl)
   Z=S-b-c-llo+lam
   R=2*T-Z
   Ymax=C if locFull else min(C,S-b-c-wl)""")
sub("if max(pl,ymin)>GAM and (RP>H+lam or R>G):return True",
    "if max(pl,ymin2)>GAM and (RP>min(G,H+lam) or R>G):return True")
sub("Mnew=max(MY,MP)","Mnew=max(MY2,MP)")
sub("Mnew=max(Mnew,kn(ymin,ymin,True),kn(pl,pl,True))",
    "Mnew=max(Mnew,kn(ymin2,ymin2,True),kn(pl,pl,True))")
sub("   for V0,rad,avoidm in [(MY,HP,pl-H-lam),(MP,HY,ymin-G)]:",
"""   # P-L near periods, exact Kneser in each p slice, with stronger Y radius.
   if llo>0:
    M2=kn(pl,llo,False)
    HH2=max(0,H-wl) if ymin2>H+G else H
    if ymin2>H+G:
     for i in range(1,9):
      if ymin2<=i*HH2+G:break
      V=grow(M2,i,True)
      if V+Lmix>D:return True
      for K in {max(2*E,2*G+E),min(b,c),min(b,c)//2}:
       if K-E<max(1,2*G) or K>min(b,c):continue
       if 2*mixavg(K)>D-V:return True
     limit=min(ymin2,CAP-Ymax)
     if limit>E:
      Gs=[0]+[grow(M2,i,False) for i in range(1,9)]
      for K in {limit,*[min(limit,(i+1)*HH2) for i in range(1,9)],*[min(limit,max(E,Gs[i]//2)) for i in range(1,9)]}:
       if K<=E:continue
       low=sum((Gs[i]-Gs[i-1])*max(0,K-E-i*HH2) for i in range(1,9))
       if low>K*K+ERR:return True
   for V0,rad,avoidm in [(MY2,HP,pl-min(G,H+lam)),(MP,HY,ymin2-G)]:""")
sub("[(MY,HP,min(pl,CAP-pu)),(MP,HY,min(ymin,CAP-Ymax))]",
    "[(MY2,HP,min(pl,CAP-pu)),(MP,HY,min(ymin2,CAP-Ymax))]")
sub("RK=max(0,S-b-2*c-wl if fullY else H-wl)",
    "RK=max(0,S-b-2*c-wl if locFull else H-wl)")
assert gitblob(s)=="e336695fb11789890812b11946c306d33fb53d71"
with tempfile.TemporaryDirectory() as td:
    dest=Path(td)/"checker.py"
    dest.write_text(s)
    subprocess.run([sys.executable,str(dest),"1824","19","0","42","3"],check=True)
