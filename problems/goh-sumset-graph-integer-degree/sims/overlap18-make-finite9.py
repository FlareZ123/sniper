from pathlib import Path
s=Path('selected_safe.py').read_text()
a=s.index('D=1<<27');z=s.index('N=Counter()',a)
s=s[:a]+'''D=Q0
E=0 # exact thresholds: no rounding loss
ODD=D%2
P=next(p for p in range(23,D+1,2) if D%p==0)
CAP=D if ODD else D//2
GAM=max(j for j in range(1,CAP) if D%j==0)
ERR=GAM*GAM//4
'''+s[z:]
s=s.replace('IND=tuple(i for i in range(P,121) if allowed(i))','IND=tuple(i for i in range(P,D+1) if D%i==0)').replace('TAIL=(D+120)//121','TAIL=0')
s=s.replace('ans=min(cap, max(0,x+y-TAIL))','ans=cap').replace('ans=min(cap, i*M-(i-1)*TAIL)','ans=cap')
s=s.replace('if m< P:return True','if m<P or D//m<23:return True').replace('ceildiv(m*(b+c),D)+1-rr','ceildiv(m*(b+c),D)+(1 if D//m>=23 else 0)-rr')
s=s.replace('if lo<2*E:return 0','if lo<2:return 0')
s=s.replace('T=s*D//(18*B)','T=max(1,ceildiv(s*D,18*B),s-2*B-C+3)').replace('hi=min(C,U,S-b-c)','hi=min(C-1,U,S-b-c)').replace('loell=s-2*B-C','loell=s-2*B-C+1').replace('loell>=min(B,hi)','loell>=min(B-1,hi-1)').replace('useCore=max(B-b,C-c,S-s)<=D//64','useCore=max(B-b,C-c,S-s)<=max(1,D//64)')
s=s.replace('ell=S-2*b-c+E','ell=S-2*b-c+1').replace('max(0,L-E)*max(0,2*T-U)>C*C','max(0,L-1)*max(0,2*T-U)>C*(C-1)')
s=s.replace('if lsel>H+E','if lsel>H+1').replace('fullY=b-2*H-E>G','fullY=b-2*H-1>G').replace('W=min(H,B-lsel)','W=min(H,B-max(1,lsel)-1)').replace('mlo=b-wu; M=mlo-GAM; A=mlo-H-E','mlo=max(2,b-wu); M=max(mlo-GAM,ceildiv(mlo,2)); A=max(1,mlo-H-1)').replace('lam=E','lam=1').replace('MY2-E','MY2-1').replace('llo=max(lsel,mlo-pu)','llo=max(1,lsel,mlo-pu)').replace('lhi=min(H+E,Mhi-pl)','lhi=min(H+1,Mhi-pl)').replace('pu=min(pu,C,Mhi-lsel)','pu=min(pu,C,Mhi-max(1,lsel))').replace('max(0,MP-E)*R>Ymax*Ymax','max(0,MP-1)*R>Ymax*(Ymax-1)').replace('Mnew-E','Mnew-1')
s=s.replace('if rect(max(0,A),Mhi-lsel)','if rect(max(1,A),Mhi-max(1,lsel))').replace('def rect(pl,pu,dep=4):','def rect(pl,pu,dep=5):')
s=s.replace('if pu-pl<=1','if pu==pl').replace('or pu-pl<=1','or pu==pl').replace('and rect(mid,pu,dep-1)','and rect(mid+1,pu,dep-1)').replace('or wu-wl<=1','or wu==wl').replace('and covers(mid,wu,dep-1)','and covers(mid+1,wu,dep-1)')
s=s.replace('if depth>=DEP:','if box[0]==box[1] and box[2]==box[3] and box[4]==box[5]:').replace("if len(bad)<=12:print('BAD',tuple(round(x/D,7) for x in box),flush=True)","if len(bad)<=200:print('BAD',D,box,flush=True)").replace('if len(bad)>=100:','if len(bad)>=500:').replace('if m==box[i] or m==box[i+1]:','if m==box[i+1]:').replace('R[i]=m\n','R[i]=m+1\n').replace('visit((D//14,D//2,0,D,0,D),0)','visit((D//14+1,D//2,1,D-1,1,D-1),0)')
# Prime inverse sumset theorem (already justified by previous exact branch).
s=s.replace("if T>hi:return 'degree'","""if T>hi:return 'degree'
 if P==D:
  e=max(0,S-2*b-c+1); m=min(b,D-S)
  if e==0 and m>=2:return 'inverse'
  if e<=1 and m>=4:return 'inverse'
  if e<=2 and D>=53 and m>=5:return 'inverse'
  X=3926*D-9253*(20*e+33)
  if m>=9*(e+2) and X>=0 and X*X>=9253**2*(8*e+9):return 'inverse'""")
# Threshold must be positive in unweighted-flex (Lk can be 0 if G=0).
s=s.replace('Lk=max(3*E,ll+E)','Lk=max(1,ll)')
# In finite domain k=1 Pollard/Kneser use only exact divisor bounds.
s=s.replace('if klo<=0:return 0\n return max(x,y,','if klo<=0:return 0\n if k==1:return kn(x,y)\n return max(x,y,')
# Avoid using finite truncation core when small subgroup of order 2; already lo>=2.
# lsel lower is conservative floor, but exact integer bound may use ceiling instead.
s=s.replace('kl*kl*val//(B*C)','ceildiv(kl*kl*val,B*C)')
Path('finite_safe.generated.py').write_text(s)
