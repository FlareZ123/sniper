// Literal exhaustive checks for rank-two image maps over several q,K.
// This checker builds supports by evaluating f(x)=y1 Tr(z1*x)+y2 Tr(z2*x),
// not by determinant zero loci or Fourier coefficients.
// Build: g++ -O3 -std=c++17 rank2_period_classification.cpp -o rank2 && ./rank2
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using U=uint64_t;
using Mask=std::array<U,2>;
void setbit(Mask& m,int i){m[i/64]|=U(1)<<(i%64);}
bool bit(const Mask& m,int i){return (m[i/64]>>(i%64))&1;}
int size(const Mask&m){return __builtin_popcountll(m[0])+__builtin_popcountll(m[1]);}
std::vector<int> members(const Mask&m,int Q){std::vector<int>v;for(int x=0;x<Q;x++)if(bit(m,x))v.push_back(x);return v;}
int ipow(int a,int n){int r=1;while(n--)r*=a;return r;}
struct Field{
 int p,q,n,m,Q; std::vector<int> F,basis; int add[128][128]{},mul[128][128]{},div[128][128]{},tr[128][128]{},neg[128]{};
 Field(int p_,int e,int n_,const std::vector<int>&poly):p(p_),q(ipow(p,e)),n(n_),m(e*n),Q(ipow(p,m)){
  assert(Q<=128&&int(poly.size())==m);
  std::vector<std::vector<int>> d(Q,std::vector<int>(m));
  for(int x=0;x<Q;x++){int y=x;for(int i=0;i<m;i++){d[x][i]=y%p;y/=p;}}
  for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){
   int a=0,k=1;for(int i=0;i<m;i++){a+=k*((d[x][i]+d[y][i])%p);k*=p;}add[x][y]=a;
   if(a==0)neg[x]=y;
   std::vector<int> c(2*m-1);for(int i=0;i<m;i++)for(int j=0;j<m;j++)c[i+j]+=d[x][i]*d[y][j];
   for(int i=2*m-2;i>=m;i--){int v=c[i]%p;for(int j=0;j<m;j++)c[i-m+j]+=v*(p-poly[j])%p;}
   a=0;k=1;for(int i=0;i<m;i++){a+=k*(c[i]%p);k*=p;}mul[x][y]=a;
  }
  for(int y=1;y<Q;y++){int inv=0;for(int x=1;x<Q;x++)if(mul[x][y]==1){assert(!inv);inv=x;}assert(inv);for(int x=0;x<Q;x++)div[x][y]=mul[x][inv];}
  for(int x=0;x<Q;x++)if(pow(x,q)==x)F.push_back(x);assert(int(F.size())==q);
  for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){int z=mul[x][y],t=0;for(int i=0;i<n;i++){t=add[t][z];z=pow(z,q);}tr[x][y]=t;assert(pow(t,q)==t);}
  std::vector<int> V{0};for(int a=1;a<Q;a++)if(std::find(V.begin(),V.end(),a)==V.end()){basis.push_back(a);auto W=V;for(int t:F)if(t)for(int x:W)V.push_back(add[x][mul[t][a]]);}assert(int(basis.size())==n&&int(V.size())==Q);
 }
 int pow(int x,int a)const{int r=1;while(a){if(a&1)r=mul[r][x];x=mul[x][x];a>>=1;}return r;}
 Mask plane(int a,int b)const{Mask M{};for(int u:F)for(int v:F)setbit(M,add[mul[u][a]][mul[v][b]]);return M;}
 Mask scale(const Mask&S,int a)const{Mask T{};for(int x:members(S,Q))setbit(T,mul[a][x]);return T;}
 Mask affine(const std::vector<int>&S,int a,int b)const{Mask T{};for(int x:S)setbit(T,add[mul[a][x]][b]);return T;}
 Mask frob(const Mask&S,int j=1)const{Mask T{};for(int x:members(S,Q))setbit(T,pow(x,ipow(p,j)));return T;}
 int eval(int y1,int y2,int z1,int z2,int x)const{return add[mul[y1][tr[z1][x]]][mul[y2][tr[z2][x]]];}
 U code(int y1,int y2,int z1,int z2)const{U c=0,k=1;for(int x:basis){c+=k*eval(y1,y2,z1,z2,x);k*=Q;}return c;}
 int product_dim(int y1,int y2,int z1,int z2)const{
  std::vector<int> V{0};for(int x:{mul[y1][z1],mul[y1][z2],mul[y2][z1],mul[y2][z2]})if(std::find(V.begin(),V.end(),x)==V.end()){auto W=V;for(int t:F)if(t)for(int v:W)V.push_back(add[v][mul[t][x]]);}int d=0;for(int s=V.size();s>1;s/=q){assert(s%q==0);d++;}return d;
 }
};
// A key is (homothety id, homothety id, tag). Different ids: tag=2.
using Key=std::array<int,3>;
struct Plane{Mask M;int a,b,cls;bool exceptional;};
struct Group{Key key;int D,tag,h,hgraph,stab,weight2,expected;std::array<int,4>rep;std::vector<U>codes;};
void test(int p,int e,int n,const std::vector<int>& poly){
 Field f(p,e,n,poly);int q=f.q,Q=f.Q;std::map<Mask,std::pair<int,int>> raw;
 for(int a=1;a<Q;a++)for(int b=a+1;b<Q;b++){Mask M=f.plane(a,b);if(size(M)==q*q)raw.emplace(M,std::pair<int,int>{a,b});}
 int np=(Q-1)*(Q/q-1)/((q*q-1)*(q-1));assert(int(raw.size())==np);
 std::map<Mask,int> classid;std::vector<Mask> classreps;std::vector<Plane>P;std::map<Mask,int> planeid;
 for(auto&kv:raw){Mask M=kv.first;if(!classid.count(M)){int id=classreps.size();classreps.push_back(M);for(int a=1;a<Q;a++){Mask T=f.scale(M,a);auto r=classid.emplace(T,id);assert(r.first->second==id);}}auto[a,b]=kv.second;bool ex=f.pow(f.div[b][a],q*q)==f.div[b][a];planeid[M]=P.size();P.push_back({M,a,b,classid[M],ex});}
 int h=classreps.size();assert(h==(Q/q-1+(n%2==0?q*(q-1):0))/(q*q-1));
 std::vector<int> fr(h);for(int i=0;i<h;i++)fr[i]=classid.at(f.frob(classreps[i]));
 std::map<Mask,Group> groups;U maps=0;std::array<U,5>types{}; // D2 scalar/non, D3 sym/non, D4
 for(const auto&Y:P){int y1=Y.a,y2=Y.b;
  for(int z1=1;z1<Q;z1++)for(int z2=1;z2<Q;z2++){
   Mask BM=f.plane(z1,z2);if(size(BM)!=q*q)continue;const Plane&B=P[planeid.at(BM)];int D=f.product_dim(y1,y2,z1,z2);int tag=2;
   assert((D==4)==(Y.cls!=B.cls));
   if(D==2){assert(Y.exceptional&&B.exceptional&&n%2==0);int a=0;for(int x:members(Y.M,Q))if(x&&std::find(f.F.begin(),f.F.end(),f.div[x][y1])==f.F.end()){a=f.div[x][y1];break;}assert(a);bool linear=true;for(int x:f.basis)if(f.eval(y1,y2,z1,z2,f.mul[a][x])!=f.mul[a][f.eval(y1,y2,z1,z2,x)]){linear=false;break;}tag=linear?0:1;
   }else if(D==3){int c=0;for(int a=1;a<Q;a++)if(f.scale(Y.M,a)==BM){c=a;break;}assert(c&&!Y.exceptional);int b12=-1,b21=-1;
    for(int u:f.F)for(int v:f.F){int z=f.add[f.mul[u][z1]][f.mul[v][z2]];if(z==f.mul[c][y2])b12=u;if(z==f.mul[c][y1])b21=v;}assert(b12>=0&&b21>=0);tag=b12==b21?0:1;
   }else assert(D==4);
   int typ=D==4?4:2*(D-2)+tag;types[typ]++;maps++;
   Key key{std::min(Y.cls,B.cls),std::max(Y.cls,B.cls),tag};
   Mask S{},W2{};int cnt[128]{};
   for(int x=1;x<Q;x++){int y=f.eval(y1,y2,z1,z2,x);if(y){int v=f.div[x][y];setbit(S,v);cnt[v]++;}}
   for(int v=0;v<Q;v++){assert(cnt[v]==0||cnt[v]==q-1||cnt[v]==q*q-1);if(cnt[v]==q*q-1)setbit(W2,v);}assert(!bit(S,0));
   int P0=ipow(q,n-D),H=P0,ns=0,n2=0,st=0,classes=1,scalarorbit=(Q-1)/(q-1);
   if(D==2){ns=tag?(q+1)*P0:P0;n2=tag?0:P0;st=H*(tag?q+1:q*q-1);if(!tag)scalarorbit=(Q-1)/(q*q-1);}
   if(D==3){ns=(tag?q*q+q:q*q)*P0;n2=tag?0:P0;if(tag){classes=2;if(p==2)H*=2;st=2*P0;}else st=(q-1)*H;}
   if(D==4){ns=(q*q*q+q*q-q)*P0;n2=P0;classes=2;st=H*((Y.exceptional||B.exceptional)?q*q-1:q-1);}
   assert(size(S)==ns&&size(W2)==n2);
   auto it=groups.find(S);if(it==groups.end())it=groups.emplace(S,Group{key,D,tag,H,P0,st,n2,classes*scalarorbit,{y1,y2,z1,z2},{}}).first;
   Group&g=it->second;assert(g.key==key&&g.D==D&&g.tag==tag&&g.h==H&&g.hgraph==P0&&g.stab==st&&g.weight2==n2&&g.expected==classes*scalarorbit);
   g.codes.push_back(f.code(y1,y2,z1,z2));
  }
 }
 assert(maps==U(np)*(Q-1)*(Q-q));
 std::map<Mask,Key> orbitlabels;std::set<Key> keys;U extra=0;
 for(auto&kv:groups){const Mask&S=kv.first;Group&g=kv.second;assert(int(g.codes.size())==g.expected);
  auto[y1,y2,z1,z2]=g.rep;std::vector<U> expected;for(int c=1;c<Q;c++){
   expected.push_back(f.code(f.mul[c][y1],f.mul[c][y2],f.div[z1][c],f.div[z2][c]));
   expected.push_back(f.code(f.mul[c][z1],f.mul[c][z2],f.div[y1][c],f.div[y2][c]));
  }
  std::sort(expected.begin(),expected.end());expected.erase(std::unique(expected.begin(),expected.end()),expected.end());std::sort(g.codes.begin(),g.codes.end());assert(expected==g.codes);
  auto V=members(S,Q);int H=0,H0=0;for(int x:V){int b=f.add[x][f.neg[V[0]]];if(f.affine(V,1,b)==S){H++;if(!f.eval(y1,y2,z1,z2,f.mul[b][y1])&&!f.eval(y1,y2,z1,z2,f.mul[b][y2]))H0++;}}
  assert(H==g.h&&H0==g.hgraph);if(H!=H0)extra++;
  if(orbitlabels.count(S)){assert(orbitlabels.at(S)==g.key);continue;}
  assert(keys.insert(g.key).second);std::set<Mask> orb;
  for(int a=1;a<Q;a++)for(int b=0;b<Q;b++)orb.insert(f.affine(V,a,b));
  assert(int(orb.size())*g.stab==Q*(Q-1));for(const auto&T:orb){auto ins=orbitlabels.emplace(T,g.key);assert(ins.second||ins.first->second==g.key);}
 }
 int pg=h*(h+3)/2;assert(int(keys.size())==pg);
 std::map<Key,Key> actualF;for(auto&kv:groups){Key k=kv.second.key;Key l=orbitlabels.at(f.frob(kv.first));Key pred{std::min(fr[k[0]],fr[k[1]]),std::max(fr[k[0]],fr[k[1]]),k[2]};assert(l==pred);auto r=actualF.emplace(k,l);assert(r.first->second==l);}
 std::set<Key> seen;int pgamma=0,simple=0;for(auto k:keys)if(!seen.count(k)){pgamma++;Key a=k;do{seen.insert(a);a=actualF.at(a);}while(a!=k);if(k[0]==k[1])simple++;else{int i=k[0],j=k[1];do{i=fr[i];j=fr[j];if(i==k[1]&&j==k[0]){simple++;break;}}while(i!=k[0]||j!=k[1]);}}
 int sum=0;std::vector<int>hj(f.m+1);for(int j=0;j<=f.m;j++){for(int i=0;i<h;i++){int a=i;for(int t=0;t<j;t++)a=fr[a];hj[j]+=a==i;}}
 for(int j=0;j<f.m;j++){int a=hj[j],b=hj[(2*j)%f.m];sum+=(a*a+2*a+b)/2;}assert(sum==pgamma*f.m);
 std::cout<<"q="<<q<<" n="<<n<<" planes="<<np<<" h="<<h<<" rank2_maps="<<maps<<" supports="<<groups.size()<<" extra_period_supports="<<extra<<" PGL="<<pg<<" PGammaL="<<pgamma<<" simple="<<simple<<" map_types=";for(auto x:types)std::cout<<x<<",";std::cout<<" PASS\n";
}
int main(){test(2,1,2,{1,1});test(2,1,3,{1,1,0});test(2,1,4,{1,1,0,0});test(2,1,5,{1,0,1,0,0});test(2,1,6,{1,1,0,0,0,0});test(3,1,3,{1,2,0});test(3,1,4,{2,1,0,0});test(2,2,3,{1,1,0,0,0,0});test(5,1,3,{1,1,0});}
