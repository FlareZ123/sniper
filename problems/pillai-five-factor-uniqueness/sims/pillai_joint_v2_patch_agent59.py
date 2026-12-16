from pathlib import Path
s=Path('joint.cpp').read_text()
# Multiplicative residue-pair sieve, exact over all unit residues.
needle='V wheel[48]; bool squares[5][257];const unsigned mods[5]={64,63,65,11,17};'
new=needle+'''
const unsigned pairmods[]={81,64,5,7,11};
vector<vector<vector<unsigned char>>> reach;
void initreach(){
 for(unsigned m:pairmods){
  vector<vector<unsigned char>> v(17,vector<unsigned char>(m*m));v[0][m+1]=1;
  for(int r=1;r<17;r++)for(unsigned x=0;x<m;x++)for(unsigned y=0;y<m;y++)if(v[r-1][x*m+y])
   for(unsigned a=1;a<m;a++)if(std::gcd(a,m)==1)v[r][(x*a%m)*m+y*(2*a-1)%m]=1;
  reach.push_back(move(v));
 }
}
bool pairreach(U Q,U T,int r,unsigned prev){
 for(unsigned i=0;i<5;i++){
  unsigned m=pairmods[i],ell=i==0?3:i==1?2:m;if(prev<ell)continue;
  if(!reach[i][r][smod(Q,m)*m+smod(T,m)])return false;
 }
 return true;
}
// Jensen plus reciprocal Bernoulli gives an explicit floor h of a strict
// lower bound on the geometric mean of the suffix (for distinct r>=2).
U directlo(U A,U B,U c,int r,U Qmin,U qmax,V cp){
 assert(r>=2&&Qmin>0&&c*A*Qmin>1);
 U C=c*A*Qmin-1,D=((B<<r)-c*A)*Qmin+1;
 U h=(r*C+D)/(2*D);
 if(h>cp)return qmax+1;
 return max(Qmin,pw(h,r)+1);
}
'''
assert needle in s;s=s.replace(needle,new)
# fixed c validation: exact possible suffix residue pair and direct bound before roots
old='U n=c*A*Q-1;if(n%B||gcd(Q,n/B)!=1||B*pw(2,r)<=c*A)return;U D=B*pw(2,r)-c*A;U l=max<U>(V(prev)+1,(B<<(r-1))/D+1),h=min<U>(root(Q,r),(r*(B<<(r-1))-1)/D);if(l>h)return;assert(h<=cap);U T=n/B;if(T%8!=(2*(Q%4)+7)%8)return;'
new='U n=c*A*Q-1;if(n%B||gcd(Q,n/B)!=1||(B<<r)<=c*A)return;U T=n/B;if(T%8!=(2*(Q%4)+7)%8||!pairreach(Q,T,r,prev))return;U D=(B<<r)-c*A;U l=max<U>(V(prev)+1,(B<<(r-1))/D+1),h=min<U>(root(Q,r),(r*(B<<(r-1))-1)/D);if(l>h)return;assert(h<=cap);'
assert old in s;s=s.replace(old,new)
# Direct product lower bound after all quotient restrictions.
old='qmax=envelope(A,B,H,M,R0,qmax);if(qmax<Q){st.empty++;return;}cp=root(qmax,r);t=croot(qmax,r);'
new='''qmax=envelope(A,B,H,M,R0,qmax);if(qmax<Q){st.empty++;return;}cp=root(qmax,r);t=croot(qmax,r);
 U prodlo=directlo(A,B,L,r,Q,qmax,cp);if(prodlo>qmax){st.empty++;return;}
 // Fixed quotient: strengthen minimum suffix prime using the product cap and
 // then recompute all coordinate lower bounds with c-specific compatibility.
 if(L==H&&A>1&&r>=3){
  U D=(B<<r)-L*A;U l=max<U>(P[fi],(B<<(r-1))/D+1),h=min<U>(cp,(r*(B<<(r-1))-1)/D);
  if(l>h)return;
  V l1=lowref(A,B,L,r,V(l),V(h),prodlo,qmax);if(!l1)return;
  if(l1>P[fi]||L>1){
   U Q2=1,R2=1,M2=1,R02=1;int g=0;size_t f2=P.size();
   for(size_t i=li(l1);i<P.size()&&g<r;i++){V q=P[i];if(!comp(A,B,q)||gcd(L,2*U(q)-1)!=1)continue;
    if(g==0)f2=i;if(Q2>qmax/q)return;if(g==r-1){M2=Q2;R02=R2;}Q2*=q;R2*=2*U(q)-1;g++;
   }
   assert(g==r);if(B*R2>=L*A*Q2)return;
   Q=Q2;R=R2;M=M2;R0=R02;fi=f2;
   qmax=envelope(A,B,L,M,R0,qmax);if(qmax<Q)return;cp=root(qmax,r);t=croot(qmax,r);
   prodlo=directlo(A,B,L,r,Q,qmax,cp);if(prodlo>qmax)return;
  }
 }
'''
assert old in s;s=s.replace(old,new)
# exact lower bounds throughout
s=s.replace('U qlo=max(Q,cd(B*R+1,c*A));','U qlo=max(directlo(A,B,c,r,Q,qhi,cp),cd(B*R+1,c*A));')
s=s.replace('U tl=max(R,cd(L*A*Q-1,B))','U tl=max(R,cd(L*A*prodlo-1,B))')
s=s.replace('h=min(H,W/Q);','h=min(H,W/prodlo);')
s=s.replace('qlo=max(Q,pw(hi,r)+1);','qlo=max(directlo(A,B,c,r,Q,qhi,cp),pw(hi,r)+1);')
s=s.replace('lowref(A,B,L,r,l,h,Q,qmax)','lowref(A,B,L,r,l,h,prodlo,qmax)')
# call initreach once
old='wheel[0]=1;';assert old in s;s=s.replace(old,'initreach();wheel[0]=1;',1)
Path('joint2.cpp').write_text(s)
