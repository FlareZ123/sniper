// A83: exclude all five distinct labels by direct common-pencil gluing.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <map>
#include <cstdint>
using namespace std;using U=unsigned;using U64=uint64_t;
const U I=33825;
U ap(U a,U x){U z=0;for(int j=0;j<4;j++)if(x>>j&1)z^=(a>>(4*j))&15;return z;}
U mul(U a,U b){U z=0;for(int j=0;j<4;j++)z|=ap(a,(b>>(4*j))&15)<<(4*j);return z;}
int rank4(U a){U piv[4]={};int r=0;for(int j=0;j<4;j++){U x=a>>(4*j)&15;while(x){int i=31-__builtin_clz(x);if(piv[i])x^=piv[i];else{piv[i]=x;r++;break;}}}return r;}
U inv[65536];int rk[65536];
vector<U> affine_inter(U A,U B,U rhs=0){U piv[16]={},comb[16]={};vector<U> s{0};for(int i=0;i<16;i++){U x=mul(B,1u<<i)^mul(1u<<i,A),c=1u<<i;while(x){int k=31-__builtin_clz(x);if(piv[k]){x^=piv[k];c^=comb[k];}else{piv[k]=x;comb[k]=c;break;}}if(!x){int n=s.size();for(int j=0;j<n;j++)s.push_back(s[j]^c);}}
 U c=0;while(rhs){int k=31-__builtin_clz(rhs);if(!piv[k])return {};rhs^=piv[k];c^=comb[k];}for(U &x:s)x^=c;return s;}
struct Block{U a,b,c,d;};
U64 pack(Block m){U64 z=0;for(int j=0;j<4;j++){z|=U64(((m.a>>(4*j))&15)|(((m.c>>(4*j))&15)<<4))<<(8*j);z|=U64(((m.b>>(4*j))&15)|(((m.d>>(4*j))&15)<<4))<<(8*(j+4));}return z;}
int rank8(U64 a){U piv[8]={};int r=0;for(int j=0;j<8;j++){U x=(a>>(8*j))&255;while(x){int i=31-__builtin_clz(x);if(piv[i])x^=piv[i];else{piv[i]=x;r++;break;}}}return r;}
U app8(U64 a,U x){U z=0;for(int j=0;j<8;j++)if(x>>j&1)z^=(a>>(8*j))&255;return z;}
bool irreducible(U64 a,U64 b,U64 c){for(U v=1;v<256;v++){U piv[8]={};vector<U> basis;auto add=[&](U x){while(x){int i=31-__builtin_clz(x);if(piv[i])x^=piv[i];else{piv[i]=x;basis.push_back(x);break;}}};add(v);for(int i=0;i<(int)basis.size()&&basis.size()<8;i++){U x=basis[i];add(app8(a,x));add(app8(b,x));add(app8(c,x));}if(basis.size()<8)return false;}return true;}
struct Flag{U t,l,f;}; // kernel graph, heavy graph, nonzero row defect
Flag swap_axes(Flag z){return {inv[z.t],inv[z.l],mul(mul(inv[z.l],z.f),inv[z.t])};}
U eval(Block m,Flag z){return m.c^mul(m.d,z.t)^mul(z.l,m.a)^mul(mul(z.l,m.b),z.t);}
// R preserves the second coordinate axis. Its first three graph equations
// determine D,G from C and a single affine intertwining equation on C.
vector<Block> lower_solutions(U A,U B,array<Flag,3> fs,array<int,3> mask){
 auto [t,l,f]=fs[0];auto [u,m,g]=fs[1];auto [v,n,h]=fs[2];
 U r=mask[0]?f:0,s=mask[1]?g:0,w=mask[2]?h:0;
 assert(rk[t^u]==4&&rk[l^m]==4);U it=inv[t^u],il=inv[l^m],M=mul(it,t^v),N=mul(il,l^n),rhs=mul(il,w^r^mul(s^r,M));
 vector<Block> out;
 for(U C:affine_inter(M,N,rhs)){
  assert((mul(N,C)^mul(C,M))==rhs);U D=mul(s^r^mul(l^m,C),it),G=r^mul(D,t)^mul(l,C);Block R{C,0,G,D};
  for(int i=0;i<3;i++)assert(eval(R,fs[i])==(mask[i]?fs[i].f:0));
  if(rk[G]!=1)continue;
  if(rk[C]!=4||rk[C^I]!=4||rk[C^A]!=4||rk[C^A^I]!=4||rk[D]!=4||rk[D^I]!=4||rk[D^B]!=4||rk[D^B^I]!=4)continue;
  out.push_back(R);
 }
 return out;
}
// Independent 48-variable elimination from the three literal graph equations.
vector<U64> literal_lower(U A,U B,array<Flag,3> fs,array<int,3> mask){
 U64 pv[48]={},co[48]={},rhs=0;vector<U64> sol{0};
 for(int j=0;j<3;j++)if(mask[j])rhs|=U64(fs[j].f)<<(16*j);
 auto unpack=[](U64 u){return Block{U(u&65535),0,U((u>>32)&65535),U((u>>16)&65535)};};
 for(int j=0;j<48;j++){
  U64 c=U64(1)<<j,z=0;for(int k=0;k<3;k++)z|=U64(eval(unpack(c),fs[k]))<<(16*k);
  while(z){int k=63-__builtin_clzll(z);if(pv[k]){z^=pv[k];c^=co[k];}else{pv[k]=z;co[k]=c;break;}}
  if(!z){int n=sol.size();for(int k=0;k<n;k++)sol.push_back(sol[k]^c);}
 }
 U64 x=0;while(rhs){int k=63-__builtin_clzll(rhs);if(!pv[k])return {};rhs^=pv[k];x^=co[k];}
 vector<U64> out;for(U64 u:sol){Block m=unpack(u^x);if(rk[m.c]!=1)continue;
  bool ok=true;for(U a:{0u,I,A,I^A})if(rk[m.a^a]!=4)ok=false;for(U b:{0u,I,B,I^B})if(rk[m.d^b]!=4)ok=false;
  if(ok)out.push_back(pack(m));}
 sort(out.begin(),out.end());return out;
}
void check_literal(U A,U B,array<Flag,3> fs,array<int,3> m,const vector<Block>& v){
 vector<U64> t;for(auto a:v)t.push_back(pack(a));sort(t.begin(),t.end());assert(t==literal_lower(A,B,fs,m));
}
struct Count{long long rep=0,triple=0,rpass=0,spass=0,rsolutions=0,ssolutions=0,fullpairs=0,nonsingular=0,irreducible=0;};
void test(U A,U B,array<Flag,3> fs,array<int,3> mr,array<int,3> ms,Count &ct,bool literal=false){
 ct.triple++;auto rr=lower_solutions(A,B,fs,mr);check_literal(A,B,fs,mr,rr);if(rr.empty())return;ct.rpass++;ct.rsolutions+=rr.size();array<Flag,3> ss={swap_axes(fs[0]),swap_axes(fs[1]),swap_axes(fs[2])};auto ssw=lower_solutions(B,A,ss,ms);check_literal(B,A,ss,ms,ssw);if(ssw.empty())return;ct.spass++;ct.ssolutions+=ssw.size();U64 Q=pack({A,0,0,B}),Id=pack({I,0,0,I});
 for(auto [a,b,c,d]:ssw){assert(!b);Block s{d,c,b,a};for(int k=0;k<3;k++)assert(eval(s,fs[k])==(ms[k]?fs[k].f:0));for(auto r:rr){ct.fullpairs++;U64 R=pack(r),S=pack(s);bool ok=true;for(U64 shift:{U64(0),Id,Q,Id^Q})if(rank8(R^S^shift)!=8)ok=false;if(!ok)continue;ct.nonsingular++;if(irreducible(Q,R,S)){ct.irreducible++;if(literal)cout<<"WITNESS A,B "<<A<<","<<B<<" T "<<fs[0].t<<" "<<fs[1].t<<" "<<fs[2].t<<" R "<<R<<" S "<<S<<"\n";}}}
}
bool compat(Flag x,Flag y){return rk[x.t^y.t]==4&&rk[x.l^y.l]==4;}
void print(const char* lane,int i,int j,int n,Count ct){cout<<lane<<" "<<i<<","<<j<<" graphs "<<n<<" reps "<<ct.rep<<" triples "<<ct.triple<<" Rpass "<<ct.rpass<<" Spass "<<ct.spass<<" Rsol "<<ct.rsolutions<<" Ssol "<<ct.ssolutions<<" pairs "<<ct.fullpairs<<" nonsingular "<<ct.nonsingular<<" irreducible "<<ct.irreducible<<"\n";}
int main(){vector<U> gl,rank1;for(U m=0;m<65536;m++){rk[m]=rank4(m);if(rk[m]==1)rank1.push_back(m);if(rk[m]==4){gl.push_back(m);for(int j=0;j<4;j++)for(U x=0;x<16;x++)if(ap(m,x)==(1u<<j))inv[m]|=x<<(4*j);}}
 assert(rank1.size()==225&&gl.size()==20160);
 vector<U> ac={14402,38978,63554,22594,51250};vector<int> typ(65536,-1);vector<vector<U>> cent(5);for(int i=0;i<5;i++){U a=ac[i];assert(rk[a]==4&&rk[a^I]==4);for(U g:gl){U b=mul(mul(g,a),inv[g]);if(b==a)cent[i].push_back(g);assert(typ[b]==-1||typ[b]==i);typ[b]=i;}}
 for(U m:gl)if(rk[m^I]==4)assert(typ[m]>=0);
 long long atr=0,ctr=0,arp=0,crp=0;
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){
  U A=ac[i],B=ac[j];vector<Flag> C,D,E;vector<int> at(65536,-1);for(U t:gl){U f=mul(B,t)^mul(t,A);if(rk[f]!=1)continue;U l=mul(mul(B,t),inv[A]),e=mul(mul(B^I,t),inv[A^I]);assert(rk[l]==4&&rk[t^l]==1&&rk[e]==4&&rk[t^e]==1);at[t]=C.size();C.push_back({t,l,t^l});D.push_back({t,t,f});E.push_back({t,e,t^e});}
  int n=C.size();vector<bool> seen(n);vector<int> reps;for(int x=0;x<n;x++)if(!seen[x]){reps.push_back(x);for(U a:cent[i])for(U b:cent[j]){int k=at[mul(mul(b,C[x].t),inv[a])];assert(k>=0);seen[k]=true;}}
  Count aff,circ;aff.rep=circ.rep=reps.size();
  for(int x:reps)for(int y=0;y<n;y++)if(compat(C[x],C[y]))for(int z=0;z<n;z++)if(compat(C[x],D[z])&&compat(C[y],D[z]))test(A,B,{C[x],C[y],D[z]},{1,0,1},{0,1,0},aff);
  for(int x:reps)for(int y=0;y<n;y++)if(compat(C[x],D[y]))for(int z=0;z<n;z++)if(compat(C[x],E[z])&&compat(D[y],E[z]))test(A,B,{C[x],D[y],E[z]},{0,0,1},{0,0,1},circ,true);
  assert(aff.spass==0&&circ.spass==0);atr+=aff.triple;ctr+=circ.triple;arp+=aff.rpass;crp+=circ.rpass;print("affine",i,j,n,aff);print("circuit",i,j,n,circ);
 }
 assert(atr==22024&&ctr==12762&&arp==312&&crp==360);
 // A line of three labels, with two other labels independent modulo their line.
 // Normalize the third line kernel to the diagonal, so A=B and the common
 // q-action is cyclic f^2 by the rank-one commutator lemma.
 U A=ac[3],B=A;vector<Flag>C,D;vector<int> at(65536,-1);for(U t:gl)if(rk[t^I]==4){U f=mul(B,t)^mul(t,A);if(rk[f]!=1)continue;U l=mul(mul(B,t),inv[A]);assert(rk[l^I]==4);at[t]=C.size();C.push_back({t,l,t^l});D.push_back({t,t,f});}
 int n=C.size();vector<bool> seen(n);vector<int> reps;for(int x=0;x<n;x++)if(!seen[x]){reps.push_back(x);for(U a:cent[3]){int k=at[mul(mul(a,C[x].t),inv[a])];assert(k>=0);seen[k]=true;}}
 Count line;line.rep=reps.size();for(int x:reps)for(int y=0;y<n;y++)if(compat(C[x],D[y]))for(U f:rank1)test(A,B,{C[x],D[y],Flag{I,I,f}},{0,0,1},{0,0,1},line,true);print("line",3,3,n,line);assert(line.triple==5400&&line.rpass==8&&line.spass==0);cout<<"PASS\n";
}
