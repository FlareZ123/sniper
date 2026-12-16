// Independent binary balanced AU(3,6) census: literal vectors, no prefix centralizer pruning.
// First-column shift normalization; canonicalization via cyclic-block centralizers.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using M=uint64_t; using Mask=uint64_t;
using Tab=array<uint8_t,64>;
static constexpr M Id=UINT64_C(1)|(UINT64_C(2)<<6)|(UINT64_C(4)<<12)|(UINT64_C(8)<<18)|(UINT64_C(16)<<24)|(UINT64_C(32)<<30);
int at(M a,int v){int x=0;while(v){int j=__builtin_ctz(v);v&=v-1;x^=(a>>(6*j))&63;}return x;}
Tab tab(M a){Tab t{};for(int v=1;v<64;v++){int b=v&-v;t[v]=t[v^b]^((a>>(6*__builtin_ctz(b)))&63);}return t;}
M pack(const Tab&t){M a=0;for(int j=0;j<6;j++)a|=M(t[1<<j])<<(6*j);return a;}
M product(M a,M b){M c=0;for(int j=0;j<6;j++)c|=M(at(a,(b>>(6*j))&63))<<(6*j);return c;}
int mat_rank(M a){array<int,6> p{};int r=0;for(int j=0;j<6;j++){int x=(a>>(6*j))&63;while(x){int k=__builtin_ctz(x);if(p[k])x^=p[k];else{p[k]=x;r++;break;}}}return r;}
M inverse(M a){auto t=tab(a);Tab inv{};for(int z=0;z<64;z++)inv[t[z]]=z;M b=pack(inv);assert(product(a,b)==Id&&product(b,a)==Id);return b;}
M transpose(M a){M b=0;for(int i=0;i<6;i++)for(int j=0;j<6;j++)if((a>>(6*i+j))&1)b|=M(1)<<(6*j+i);return b;}
int deg(int p){return p?31-__builtin_clz(p):-1;}
int rem(int a,int b){while(deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
int pmul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;}return c;}
vector<int> irreducibles(int d){vector<int> out;for(int p=1<<d;p<1<<(d+1);p++){bool ok=true;for(int k=1;k<=d/2&&ok;k++)for(int q=1<<k;q<1<<(k+1);q++)if(!rem(p,q)){ok=false;break;}if(ok)out.push_back(p);}return out;}
M companion(const vector<int>& blocks){M a=0;int off=0;for(int p:blocks){int d=deg(p);for(int j=0;j<d;j++){int v=(j+1<d)?(1<<(j+1)):(p^(1<<d));a|=M(v<<off)<<(6*(off+j));}off+=d;}assert(off==6);return a;}
M peval(int p,M a){M r=0;for(int j=deg(p);j>=0;j--)r=product(r,a)^(((p>>j)&1)?Id:0);return r;}
vector<int> sig(M a){vector<int> out;for(int d=2;d<=6;d++)for(int p:irreducibles(d)){M t=peval(p,a),u=t;for(int j=1;j<=6/d;j++){out.push_back(mat_rank(u));u=product(u,t);}}return out;}
vector<vector<int>> alltypes(){vector<vector<int>> out;for(int p:irreducibles(6))out.push_back({p});for(int p:irreducibles(4))out.push_back({pmul(7,p)});auto c=irreducibles(3);out.push_back({pmul(c[0],c[1])});for(int p:c){out.push_back({pmul(p,p)});out.push_back({p,p});}out.push_back({pmul(7,pmul(7,7))});out.push_back({pmul(7,7),7});out.push_back({7,7,7});assert(out.size()==20);return out;}
vector<int> representatives(const vector<vector<int>>& all){vector<vector<int>> signatures;for(auto& b:all)signatures.push_back(sig(companion(b)));assert(set<vector<int>>(signatures.begin(),signatures.end()).size()==20);vector<int> reps;set<int> seen;for(int i=0;i<20;i++)if(!seen.count(i)){reps.push_back(i);M a=companion(all[i]),b=a^Id;for(M x:{a,b,inverse(a),inverse(b),product(a,inverse(b)),product(b,inverse(a))}){auto s=sig(x);auto j=find(signatures.begin(),signatures.end(),s);assert(j!=signatures.end());seen.insert(j-signatures.begin());}}assert(seen.size()==20);return reps;}
vector<M> centralizer(M a,const vector<int>& blocks){vector<M> out;vector<pair<int,int>> starts;int off=0;for(int p:blocks){starts.push_back({off,p});off+=deg(p);}auto rec=[&](auto&&self,int i,M s)->void{if(i==(int)starts.size()){if(mat_rank(s)==6){assert(product(a,s)==product(s,a));out.push_back(s);}return;}auto [o,p]=starts[i];M f=peval(p,a);for(int v=1;v<64;v++)if(!at(f,v)){M t=s;int w=v;for(int j=0;j<deg(p);j++){t|=M(w)<<(6*(o+j));w=at(a,w);}self(self,i+1,t);}};rec(rec,0,0);return out;}
Mask subspace3(int a,int b,int c){return (Mask(1)<<a)|(Mask(1)<<b)|(Mask(1)<<c)|(Mask(1)<<(a^b))|(Mask(1)<<(a^c))|(Mask(1)<<(b^c))|(Mask(1)<<(a^b^c));}
// All seven-plane masks for a fixed a. Independent count by bit-sliced addition.
struct TopSearch{
 M a;Tab av, b{};array<Tab,4> r{},fixedInv{};array<array<Mask,64>,64> avoid{};array<Mask,4096> pMask{};vector<M> group;uint64_t leaves=0,first=0,stars=0;set<M> canonical,starset;
 TopSearch(M a_,const vector<int>& blocks):a(a_),av(tab(a_)),group(centralizer(a_,blocks)){
  for(int z=0;z<64;z++)for(int k=0;k<4;k++)r[k][z]=((k&1)?z:0)^((k&2)?av[z]:0);
  for(int k=1;k<4;k++)for(int z=0;z<64;z++)fixedInv[k][r[k][z]]=z;
  for(int z=1;z<64;z++)for(int y=0;y<64;y++){for(int k=0;k<4;k++)avoid[z][y]|=Mask(1)<<(y^r[k][z]);pMask[z*64+y]=subspace3(z,av[z],y);}
 }
 // Lexicographic column order, not numeric packed order.
 M normalize(M x){M best=x;int b=at(x,1);for(M y:{M(0),Id,a,Id^a})if(at(x^y,1)<b){best=x^y;b=at(best,1);}return best;}
 static bool lesscols(M x,M y){for(int j=0;j<6;j++){int u=(x>>(6*j))&63,v=(y>>(6*j))&63;if(u!=v)return u<v;}return false;}
 void accept(int c){for(int z=0;z<32;z++)b[z+32]=b[z]^c;starset.insert(pack(b));}
 void finish(){assert(stars==starset.size());while(!starset.empty()){M x=*starset.begin(),best=x;for(M s:group){M y=normalize(product(product(s,x),inverse(s)));starset.erase(y);if(lesscols(y,best))best=y;}canonical.insert(best);}}
 bool check(int x,int c,const array<array<int8_t,64>,4>& inverse32){
  Mask bit0=0,bit1=0,bit2=0;
  for(int k=1;k<=7;k++){
   int z;if(k<=3)z=fixedInv[k][x];else{int j=k-4;z=inverse32[j][x];if(z<0){z=inverse32[j][x^c^r[j][32]];assert(z>=0);z+=32;}}
   int y=b[z&31]^((z&32)?c:0);Mask m=pMask[z*64+y];assert(__builtin_popcountll(m)==7&&(m>>x&1));
   Mask carry=bit0&m;bit0^=m;Mask carry2=bit1&carry;bit1^=carry;bit2^=carry2;
  }
  return (bit1&~bit0)==0&&(bit2&~bit1)==0;
 }
 void last(Mask candidates){if(!candidates)return;array<array<int8_t,64>,4> inv32;for(auto& t:inv32)t.fill(-1);for(int j=0;j<4;j++)for(int z=0;z<32;z++)inv32[j][b[z]^r[j][z]]=z;leaves+=__builtin_popcountll(candidates);while(candidates){int c=__builtin_ctzll(candidates);candidates&=candidates-1;if(!check(1,c,inv32))continue;first++;bool ok=true;for(int x=2;x<64;x++)if(!check(x,c,inv32)){ok=false;break;}if(ok){stars++;accept(c);}}}
 void dfs(int n){Mask candidates=~Mask(0);for(int z=0;z<n;z++)candidates&=~avoid[z+n][b[z]];if(n==32){last(candidates);return;}while(candidates){int c=__builtin_ctzll(candidates);candidates&=candidates-1;if(n==1){bool minimal=true;for(int k=1;k<4;k++)if((c^r[k][1])<c)minimal=false;if(!minimal)continue;}for(int z=0;z<n;z++)b[n+z]=b[z]^c;dfs(n*2);}}
};
int main(int argc,char**argv){auto all=alltypes();auto reps=representatives(all);assert((reps==vector<int>{0,1,9,12,13,14,17,18,19}));if(argc!=3){for(int i:reps){cerr<<i<<":";for(int b:all[i])cerr<<" "<<b;cerr<<"\n";}return 0;}int i=atoi(argv[1]);assert(find(reps.begin(),reps.end(),i)!=reps.end());TopSearch s(companion(all[i]),all[i]);s.dfs(1);s.finish();ofstream f(argv[2]);for(M b:s.canonical)f<<s.a<<" "<<b<<"\n";cerr<<"type "<<i<<" shift_leaves "<<s.leaves<<" raw "<<4*s.leaves<<" first "<<s.first<<" stars "<<s.stars<<" canonical "<<s.canonical.size()<<"\n";}
