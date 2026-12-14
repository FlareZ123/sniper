// Exact exclusion of both rank-three four-distinct-label shapes, plus independent-label witness.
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
struct Flag{U t,l,f;};
Flag swap_axes(Flag z){return {inv[z.t],inv[z.l],mul(mul(inv[z.l],z.f),inv[z.t])};}
U eval(Block m,Flag z){return m.c^mul(m.d,z.t)^mul(z.l,m.a)^mul(mul(z.l,m.b),z.t);}
vector<Block> lower2(U A,U B,array<Flag,2> fs,array<int,2> mask,const vector<U>&rank1){
 auto [t,l,f]=fs[0];auto [u,m,g]=fs[1];U r=mask[0]?f:0,s=mask[1]?g:0;
 U it=inv[t^u],il=inv[l^m],H=mul(it,t),N=mul(il,l),base=r^mul(s^r,H);
 vector<Block> out;
 for(U G:rank1)for(U C:affine_inter(H,N,mul(il,G^base))){U D=mul(s^r^mul(l^m,C),it);Block R{C,0,G,D};
  assert(eval(R,fs[0])==r&&eval(R,fs[1])==s);
  if(rk[C]!=4||rk[C^I]!=4||rk[C^A]!=4||rk[C^A^I]!=4||rk[D]!=4||rk[D^I]!=4||rk[D^B]!=4||rk[D^B^I]!=4)continue;out.push_back(R);
 }return out;
}
struct Count{long long tests=0,rpass=0,spass=0,pairs=0,nonsingular=0;};
bool test(U A,U B,array<Flag,2> fs,array<int,2> mr,array<int,2> ms,Count &ct,const vector<U>&rank1,const char* shape){ct.tests++;auto rr=lower2(A,B,fs,mr,rank1);if(rr.empty())return false;ct.rpass++;array<Flag,2> ss={swap_axes(fs[0]),swap_axes(fs[1])};auto ssw=lower2(B,A,ss,ms,rank1);if(ssw.empty())return false;ct.spass++;U64 Q=pack({A,0,0,B}),Id=pack({I,0,0,I});for(auto [a,b,c,d]:ssw){assert(!b);Block s{d,c,b,a};for(int k=0;k<2;k++)assert(eval(s,fs[k])==(ms[k]?fs[k].f:0));for(auto r:rr){ct.pairs++;U64 R=pack(r),S=pack(s);bool ok=true;for(U64 shift:{U64(0),Id,Q,Id^Q})if(rank8(R^S^shift)!=8)ok=false;if(!ok)continue;ct.nonsingular++;if(irreducible(Q,R,S)){cout<<"WITNESS "<<shape<<" A,B "<<A<<","<<B<<" T "<<fs[0].t<<" "<<fs[1].t<<" Q "<<Q<<" R "<<R<<" S "<<S<<"\n";return true;}}}return false;}
bool compat(Flag x,Flag y){return rk[x.t^y.t]==4&&rk[x.l^y.l]==4;}
int main(){vector<U> gl,rank1;for(U m=0;m<65536;m++){rk[m]=rank4(m);if(rk[m]==1)rank1.push_back(m);if(rk[m]==4){gl.push_back(m);for(int j=0;j<4;j++)for(U x=0;x<16;x++)if(ap(m,x)==(1u<<j))inv[m]|=x<<(4*j);}}
 assert(rank1.size()==225&&gl.size()==20160);
 vector<U> ac={14402,38978,63554,22594,51250};vector<int> typ(65536,-1);vector<vector<U>> cent(5);for(int i=0;i<5;i++){U a=ac[i];assert(rk[a]==4&&rk[a^I]==4);for(U g:gl){U b=mul(mul(g,a),inv[g]);if(b==a)cent[i].push_back(g);assert(typ[b]==-1||typ[b]==i);typ[b]=i;}}
 for(U m:gl)if(rk[m^I]==4)assert(typ[m]>=0);
 Count independent,affine;bool foundI=false,foundA=false;
 for(int i=0;i<5;i++)for(int j=0;j<5;j++){
  U A=ac[i],B=ac[j];vector<Flag> C,D;vector<int> at(65536,-1);for(U t:gl){U f=mul(B,t)^mul(t,A);if(rk[f]!=1)continue;U l=mul(mul(B,t),inv[A]);assert(rk[l]==4&&rk[t^l]==1);at[t]=C.size();C.push_back({t,l,t^l});D.push_back({t,t,f});}
  int n=C.size();vector<bool> seen(n);vector<int> reps;for(int x=0;x<n;x++)if(!seen[x]){reps.push_back(x);for(U a:cent[i])for(U b:cent[j]){int k=at[mul(mul(b,C[x].t),inv[a])];assert(k>=0);seen[k]=true;}}
  for(int x:reps)for(int y=0;y<n;y++){
   if(!foundI&&compat(C[x],D[y]))foundI=test(A,B,{C[x],D[y]},{0,0},{0,0},independent,rank1,"independent");
   if(!foundA&&compat(D[x],D[y]))foundA=test(A,B,{D[x],D[y]},{0,1},{0,1},affine,rank1,"affine");
  }
 }
 cerr<<"independent tests "<<independent.tests<<" found "<<foundI<<"; affine tests "<<affine.tests<<" Rpass "<<affine.rpass<<" Spass "<<affine.spass<<" pairs "<<affine.pairs<<" nonsingular "<<affine.nonsingular<<" found "<<foundA<<"\n";
 assert(foundI&&!foundA&&affine.tests==1596&&affine.rpass==360&&affine.spass==360&&affine.pairs==5280&&affine.nonsingular==0);
 U A=ac[3],B=A;vector<Flag>C,D;vector<int> at(65536,-1);for(U t:gl)if(rk[t^I]==4){U f=mul(B,t)^mul(t,A);if(rk[f]!=1)continue;U l=mul(mul(B,t),inv[A]);assert(rk[l^I]==4);at[t]=C.size();C.push_back({t,l,t^l});D.push_back({t,t,f});}
 int n=C.size();vector<bool> seen(n);vector<int> reps;for(int x=0;x<n;x++)if(!seen[x]){reps.push_back(x);for(U a:cent[3]){int k=at[mul(mul(a,C[x].t),inv[a])];assert(k>=0);seen[k]=true;}}
 Count line;bool foundL=false;for(int x:reps)for(U f:rank1)if(!foundL)foundL=test(A,B,{D[x],Flag{I,I,f}},{0,1},{0,1},line,rank1,"line");cerr<<"line tests "<<line.tests<<" Rpass "<<line.rpass<<" Spass "<<line.spass<<" pairs "<<line.pairs<<" nonsingular "<<line.nonsingular<<" found "<<foundL<<"\n";
 assert(!foundL&&line.tests==450&&line.rpass==28&&line.spass==4&&line.pairs==16&&line.nonsingular==0);cout<<"PASS\n";
}
