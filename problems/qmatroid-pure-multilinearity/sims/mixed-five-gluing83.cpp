// A83: exact mixed-five (2+2+1) gluing.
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
using P=array<U,8>;
P pencil(U a,U b){P p{};for(int i=1;i<8;i++)p[i]=(i&1?I:0)^(i&2?a:0)^(i&4?b:0);for(int i=1;i<8;i++)assert(rk[p[i]]==4);return p;}
P relabel(P p,int a,int b,int c){P q{};for(int i=1;i<8;i++)q[i]=mul(inv[p[a]],p[(i&1?a:0)^(i&2?b:0)^(i&4?c:0)]);return q;}
vector<U> affine_inter(U A,U B,U rhs=0){U piv[16]={},comb[16]={};vector<U> s{0};for(int i=0;i<16;i++){U x=mul(B,1u<<i)^mul(1u<<i,A),c=1u<<i;while(x){int k=31-__builtin_clz(x);if(piv[k]){x^=piv[k];c^=comb[k];}else{piv[k]=x;comb[k]=c;break;}}if(!x){int n=s.size();for(int j=0;j<n;j++)s.push_back(s[j]^c);}}
 U c=0;while(rhs){int k=31-__builtin_clz(rhs);if(!piv[k])return {};rhs^=piv[k];c^=comb[k];}for(U &x:s)x^=c;return s;}
struct Block{U a,b,c,d;};
U64 pack(Block m){U64 z=0;for(int j=0;j<4;j++){z|=U64(((m.a>>(4*j))&15)|(((m.c>>(4*j))&15)<<4))<<(8*j);z|=U64(((m.b>>(4*j))&15)|(((m.d>>(4*j))&15)<<4))<<(8*(j+4));}return z;}
int rank8(U64 a){U piv[8]={};int r=0;for(int j=0;j<8;j++){U x=(a>>(8*j))&255;while(x){int i=31-__builtin_clz(x);if(piv[i])x^=piv[i];else{piv[i]=x;r++;break;}}}return r;}
U defect(Block m,U t){return m.c^mul(m.d,t)^mul(t,m.a)^mul(mul(t,m.b),t);}
struct Count{long long align=0,sets=0,affine=0,solutions=0,rank1=0,diagonal=0,nonsingular=0;};
map<int,Count> totals;vector<U> rank1;
void glue(U A,U C,U D,vector<U> ts,int type){auto &ct=totals[type];ct.align++;int n=ts.size();
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
  U t=ts[i],w=ts[j];if(rk[t^w]!=4)continue;U si=inv[t^w];
  U a=mul(si,mul(D,t)^mul(w,C)),b=mul(si,mul(D,w)^mul(w,C));Block R{a,b,C^a,C^b};
  // In coordinates based on the two B-label graph kernels, W_q is diag(A,A).
  U64 RP=pack(R),IP=pack({I,0,0,I}),AP=pack({A,0,0,A});
  vector<U> slopes(n);for(int k=0;k<n;k++)if(k!=i&&k!=j&&rk[ts[k]^t]==4&&rk[ts[k]^w]==4){U x=mul(si,ts[k]^w),y=mul(si,ts[k]^t);assert(rk[x]==4&&rk[y]==4);slopes[k]=mul(y,inv[x]);}
  for(int k=0;k<n;k++)if(slopes[k]){
   ct.sets++;U u=slopes[k];U du=defect(R,u);assert(rk[du]==1);U sx=mul(si,w),sy=I^sx;
   // X+Y=F has rank one by the off-axis block condition. Enumerate F first.
   for(U f:rank1){U rhs=du^mul(f,u);auto xs=affine_inter(u,u,rhs);if(!xs.empty())ct.affine++;ct.solutions+=xs.size();
    for(U x:xs){U y=x^f;assert((mul(y,u)^mul(u,x))==du);
     if(rk[mul(mul(t,x),sx)^mul(mul(w,y),sy)]!=1)continue;ct.rank1++;
     bool ok=true;for(U z:{0u,I,A,I^A})if(rk[x^z]!=4||rk[y^z]!=4)ok=false;if(!ok)continue;ct.diagonal++;
     U64 S=pack({x,0,0,y});for(U64 z:{U64(0),IP,AP,IP^AP})if(rank8(S^RP^z)!=8)ok=false;
     if(ok){ct.nonsingular++;cout<<"WITNESS type "<<type<<" A,C,D "<<A<<" "<<C<<" "<<D<<" graphs "<<t<<" "<<w<<" "<<ts[k]<<" X,Y "<<x<<" "<<y<<"\n";}
    }
   }
  }
 }
}
int main(){for(U m=0;m<65536;m++){rk[m]=rank4(m);if(rk[m]==1)rank1.push_back(m);if(rk[m]==4)for(int j=0;j<4;j++)for(U x=0;x<16;x++)if(ap(m,x)==(1u<<j))inv[m]|=x<<(4*j);}
 vector<P> ps;for(auto [a,b]:vector<pair<U,U>>{{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}})ps.push_back(pencil(a,b));
 map<array<int,2>,int> summary;int trials=0;
 for(P A:ps)for(P B0:ps)for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(b!=a)for(int c=1;c<8;c++)if(c!=a&&c!=b&&c!=(a^b)){
 P B=relabel(B0,a,b,c);trials++;for(int l=1;l<8;l++){
  int p=0,q=0,s=0;for(int v=1;v<8;v++)if(!__builtin_parity(l&v)){if(!p)p=v;else if(!q)q=v;}else if(!s)s=v;
  U AA=mul(inv[A[p]],A[q]),BB=mul(inv[B[p]],B[q]),C=mul(inv[A[p]],A[s]),D=mul(inv[B[p]],B[s]);vector<U> ts;
  for(U T:affine_inter(AA,BB)){assert(mul(BB,T)==mul(T,AA));if(rk[T]==4&&rk[mul(D,T)^mul(T,C)]==1)ts.push_back(T);}
  int n=ts.size();if(n){int type=rk[mul(AA,AA)^AA^I];summary[{n,type}]++;if(n>=3)glue(AA,C,D,ts,type);}
 }}
 assert(trials==8232);map<array<int,2>,int> expected={{{1,2},530},{{1,4},144},{{2,4},133},{{3,2},416},{{3,4},84},{{9,0},64},{{15,4},24}};assert(summary==expected);
 assert(totals.size()==3&&rank1.size()==225);
 map<int,array<long long,7>> exp={{0,{64,16128,229824,5336064,794880,20736,0}},{2,{416,1248,3744,958464,638976,9984,0}},{4,{108,33012,435996,10526976,1350144,22176,0}}};
 for(auto [t,c]:totals){array<long long,7> row={c.align,c.sets,c.affine,c.solutions,c.rank1,c.diagonal,c.nonsingular};assert(row==exp.at(t));}
 for(auto [t,c]:totals)cout<<"rankf "<<t<<" align "<<c.align<<" sets "<<c.sets<<" affine "<<c.affine<<" solutions "<<c.solutions<<" rank1 "<<c.rank1<<" diagonal "<<c.diagonal<<" nonsingular "<<c.nonsingular<<"\n";cout<<"PASS\n";
}
