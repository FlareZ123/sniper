// Full binary 6x6 nonsingular 3-pencil census, with a necessary pair-incidence filter.
// Output representatives are normalized modulo centralizer conjugation and additions I,A.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;using M=uint64_t;using U8=uint8_t;using U64=uint64_t;
constexpr M I=(M(1)<<0)|(M(2)<<6)|(M(4)<<12)|(M(8)<<18)|(M(16)<<24)|(M(32)<<30);
int act(M A,int x){int y=0;while(x){int j=__builtin_ctz(x);x&=x-1;y^=(A>>(6*j))&63;}return y;}
M prod(M A,M B){M C=0;for(int j=0;j<6;j++)C|=M(act(A,(B>>(6*j))&63))<<(6*j);return C;}
int matrank(M A){int p[6]{},r=0;for(int j=0;j<6;j++){int x=(A>>(6*j))&63;while(x){int k=__builtin_ctz(x);if(p[k])x^=p[k];else{p[k]=x;r++;break;}}}return r;}
M inverse(M A){M B=0;for(int z=1;z<64;z++){int y=act(A,z);assert(y);if(!(y&(y-1)))B|=M(z)<<(6*__builtin_ctz(y));}assert(prod(A,B)==I&&prod(B,A)==I);return B;}
int deg(int p){return p?31-__builtin_clz(p):-1;}
int rem(int p,int q){while(deg(p)>=deg(q))p^=q<<(deg(p)-deg(q));return p;}
int pmul(int p,int q){int r=0;while(q){if(q&1)r^=p;p<<=1;q>>=1;}return r;}
vector<int> irreducibles(int d){vector<int> r;for(int p=(1<<d)|1;p<(1<<(d+1));p+=2){bool ok=true;for(int i=1;i<=d/2&&ok;i++)for(int q=1<<i;q<(1<<(i+1));q++)if(!rem(p,q)){ok=false;break;}if(ok)r.push_back(p);}return r;}
M blocks(const vector<int>& ps){M A=0;int off=0;for(int p:ps){int d=deg(p);for(int j=0;j<d-1;j++)A|=M(1<<(off+j+1))<<(6*(off+j));A|=M((p^ (1<<d))<<off)<<(6*(off+d-1));off+=d;}assert(off==6);return A;}
M eval(int p,M A){M a=0;for(int j=deg(p);j>=0;j--)a=prod(a,A)^(((p>>j)&1)?I:0);return a;}
vector<int> signature(M A){vector<int> s;for(int d=2;d<=6;d++)for(int p:irreducibles(d)){M T=eval(p,A),Z=T;for(int k=1;k<=6/d;k++){s.push_back(matrank(Z));Z=prod(Z,T);}}return s;}
struct Type{M A;vector<int> p;bool rep;};
vector<Type> types(){vector<Type> ts;auto add=[&](vector<int> p){ts.push_back({blocks(p),p,true});};int f=7;auto c=irreducibles(3);
 for(int p:irreducibles(6))add({p});for(int p:irreducibles(4))add({pmul(p,f)});add({pmul(c[0],c[1])});for(int p:c){add({pmul(p,p)});add({p,p});}add({pmul(pmul(f,f),f)});add({pmul(f,f),f});add({f,f,f});assert(ts.size()==20);
 vector<vector<int>> sig;for(auto t:ts)sig.push_back(signature(t.A));assert(set<vector<int>>(sig.begin(),sig.end()).size()==20);
 for(int j=0;j<20;j++)if(ts[j].rep){M A=ts[j].A,Ap=A^I;array<M,6> orbit{A,Ap,inverse(A),inverse(Ap),prod(A,inverse(Ap)),prod(Ap,inverse(A))};for(M a:orbit){auto s=signature(a);int k=find(sig.begin(),sig.end(),s)-sig.begin();assert(k<20&&k>=j);if(k!=j)ts[k].rep=false;}}
 return ts;}
vector<M> centralizer(M A){array<M,36> im{},pre{};vector<M> ker;for(int j=0;j<36;j++){M x=M(1)<<j,y=prod(x,A)^prod(A,x);while(y){int k=__builtin_ctzll(y);if(im[k]){y^=im[k];x^=pre[k];}else{im[k]=y;pre[k]=x;break;}}if(!y)ker.push_back(x);}
 vector<M> all{0};for(M x:ker){size_t n=all.size();for(size_t i=0;i<n;i++)all.push_back(all[i]^x);}vector<M> gl;for(M S:all)if(matrank(S)==6){assert(prod(S,A)==prod(A,S));gl.push_back(S);}return gl;}
struct G{M S;array<U8,64> a,iv;G(M s):S(s){for(int z=0;z<64;z++){a[z]=act(S,z);iv[a[z]]=z;}}};
U64 plane[1<<18];int pack(int a,int b,int c){return a|(b<<6)|(c<<12);}
void initplanes(){for(int z=1;z<64;z++)for(int a=1;a<64;a++)if(a!=z)for(int b=1;b<64;b++)if(b!=z&&b!=a&&b!=(z^a)){U64 m=0;for(int v:{z,a,b,z^a,z^b,a^b,z^a^b})m|=U64(1)<<v;plane[pack(z,a,b)]=m;}}
struct Search{
 M A;array<int,64> av{},bv{};array<array<U8,64>,4> off{},iv0{};array<array<U64,64>,64> forbid{};vector<G> g;array<long long,7> depth{};array<long long,64> stars{};long long canon=0;ofstream out;int type;
 Search(M a,int ty,const string& fn):A(a),out(fn),type(ty){
  for(int z=0;z<64;z++){av[z]=act(A,z);for(int k=0;k<4;k++)off[k][z]=((k&1)?z:0)^((k&2)?av[z]:0);for(int c=0;c<64;c++)for(int k=0;k<4;k++)forbid[z][c]|=U64(1)<<(c^off[k][z]);}
  for(int k=1;k<4;k++)for(int z=0;z<64;z++)iv0[k][off[k][z]]=z;
  for(M S:centralizer(A))g.emplace_back(S);
  cerr<<"A="<<A<<" centralizer="<<g.size()<<"\n";
 }
 bool canonical(){
  // B is already normalized by the unique addition in span(I,A) that
  // minimizes its value at 1. Compare every conjugate after the same normalization.
  for(auto& S:g){int x=S.a[bv[S.iv[1]]],kmin=0;for(int k=1;k<4;k++)if((x^off[k][1])<(x^off[kmin][1]))kmin=k;int c=x^off[kmin][1];if(c<bv[1])return false;if(c>bv[1])continue;
   for(int j=1;j<6;j++){int z=1<<j,y=S.a[bv[S.iv[z]]]^off[kmin][z];if(y<bv[z])return false;if(y>bv[z])break;}
  }return true;
 }
 bool star(int x,int c,const array<array<U8,64>,4>& iv)const{
  U64 one=0,two=0,four=0;
  for(int k=1;k<8;k++){
   int z;if(k<4)z=iv0[k][x];else{int r=k-4;z=iv[r][x];if(z==255){z=iv[r][x^c^off[r][32]];assert(z<32);z|=32;}}
   int w=bv[z&31]^((z&32)?c:0);U64 m=plane[pack(z,av[z],w)];assert(m&&(m>>x&1));four^=two&one&m;two^=one&m;one^=m;
  }
  return !( (two&~one)|(four&~two) );
 }
 void last(U64 mask){
  if(!mask)return;
  array<array<U8,64>,4> iv;for(auto& x:iv)x.fill(255);
  for(int z=0;z<32;z++)for(int k=0;k<4;k++)iv[k][bv[z]^off[k][z]]=z;
  depth[6]+=__builtin_popcountll(mask);
  while(mask){int c=__builtin_ctzll(mask);mask&=mask-1;
   if(!star(1,c,iv))continue;stars[1]++;
   bool ok=true;for(int x=2;x<64;x++){if(!star(x,c,iv)){ok=false;break;}stars[x]++;}if(!ok)continue;
   for(int z=0;z<32;z++)bv[z+32]=bv[z]^c;
   if(!canonical())continue;canon++;
   M B=0;for(int j=0;j<6;j++)B|=M(bv[1<<j])<<(6*j);out<<A<<' '<<B<<'\n';
  }
 }
 void dfs(int d,const vector<int>& stab,int first=-1){
  depth[d]++;
  int n=1<<d,b=n;U64 mask=~U64(0);for(int z=0;z<n;z++)mask&=~forbid[z+b][bv[z]];
  if(d==5){last(mask);return;}
  // Only prune by the subgroup that fixes every assigned input/output and
  // the new input. The full canonical test on survivors uses the entire group.
  vector<int> fix;for(int j:stab)if(g[j].a[b]==b)fix.push_back(j);
  while(mask){int c=__builtin_ctzll(mask);mask&=mask-1;if(d==0&&first>=0&&c!=first)continue;
   bool ok=true;if(d==0){for(int k=1;k<4;k++)if((c^off[k][1])<c)ok=false;}
   for(int j:fix){int x=g[j].a[c];if(d==0){for(int k=0;k<4;k++)if((x^off[k][1])<c){ok=false;break;}}else if(x<c)ok=false;if(!ok)break;}if(!ok)continue;
   vector<int> next;for(int j:fix)if(g[j].a[c]==c)next.push_back(j);
   for(int z=0;z<n;z++)bv[n+z]=bv[z]^c;
   dfs(d+1,next,first);
  }
 }
 void run(int first=-1){vector<int> gs(g.size());iota(gs.begin(),gs.end(),0);dfs(0,gs,first);out.flush();cerr<<"TYPE "<<type<<" depth";for(auto x:depth)cerr<<' '<<x;cerr<<" stars";for(int x=1;x<64;x++)cerr<<' '<<stars[x];cerr<<" canon "<<canon<<"\n";}
};
int main(int argc,char**argv){auto ts=types();if(argc==1){for(int j=0;j<20;j++){cerr<<j<<" rep="<<ts[j].rep<<" A="<<ts[j].A<<" blocks";for(int p:ts[j].p)cerr<<' '<<p;cerr<<'\n';}return 0;}int ty=atoi(argv[1]);assert(ty>=0&&ty<20&&ts[ty].rep);initplanes();Search s(ts[ty].A,ty,argc>2?argv[2]:"star.txt");s.run(argc>3?atoi(argv[3]):-1);}
