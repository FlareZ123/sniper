#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint64_t;using V=array<int,6>;
constexpr int Q=17,P=37;
int pc(Mask x){return __builtin_popcountll(x);}int first(Mask x){return __builtin_ctzll(x);}Mask b(int x){return Mask(1)<<x;}
int mod(int x,int q){int y=x%q;return y<0?y+q:y;}int inv[Q];
int rank17(Mask s){
 // Exact ordinary real rank by the determinant bound, no GF(2) shortcut.
 int a[6][6]{};int rank=0;
 while(s){int x=first(s);s&=s-1;int v[6];for(int j=0;j<6;j++)v[j]=(x>>j)&1;
  for(int j=0;j<6;j++)if(v[j]){
   if(a[j][j]){int k=v[j];for(int i=j;i<6;i++)v[i]=mod(v[i]-k*a[j][i],Q);}
   else{int k=inv[v[j]];for(int i=j;i<6;i++)a[j][i]=v[i]*k%Q;++rank;break;}
  }if(rank==6)return 6;
 }return rank;
}
Mask evalmask(const V&a,int q,bool binary){
 int v[64]{};Mask s=0;for(int x=1;x<64;x++){
  int low=x&-x,j=__builtin_ctz((unsigned)low);int y=v[x^low]+a[j];if(y>=q)y-=q;v[x]=y;
  if(y==0||(binary&&y==1))s|=b(x);
 }return s;
}
vector<Mask> planes;
void makeplanes(){
 // Every normalized projective F17 normal, with first nonzero entry one.
 // Retain exactly rank-five zero masks, hence precisely real cube-generated
 // rank-five hyperplane masks by rank preservation.
 unordered_set<Mask> all;V a{};uint64_t lines=0;
 function<void(int)> rec=[&](int i){if(i==6){++lines;Mask s=evalmask(a,Q,false);if(pc(s)>=5)all.insert(s);return;}for(int t=0;t<Q;t++){a[i]=t;rec(i+1);}};
 for(int pivot=0;pivot<6;pivot++){a.fill(0);a[pivot]=1;rec(pivot+1);}
 for(auto s:all)if(rank17(s)==5)planes.push_back(s);
 sort(planes.begin(),planes.end(),[](Mask x,Mask y){if(pc(x)!=pc(y))return pc(x)>pc(y);return x<y;});
 cout<<"projective normals "<<lines<<" distinct zero masks >=5 "<<all.size()<<" rank-five planes "<<planes.size()<<endl;
 assert(lines==1508598&&planes.size()==28875);
}
unordered_map<Mask,bool> covercache;
bool cover(Mask s){
 if(pc(s)<=10)return true;auto it=covercache.find(s);if(it!=covercache.end())return it->second;
 bool result=false;for(auto h:planes){Mask t=s&~h;if(pc(t)<=5||rank17(t)<6){result=true;break;}}
 covercache.emplace(s,result);return result;
}
struct Form{V a;Mask t;};vector<Form> sorted_forms,all_forms;
void forms(){
 // Enumerate F37 forms directly, once per coordinate-permutation orbit.
 // Any real form binary on six independent cube points is rational with
 // denominator <=14; reduction to F37 is legal. Conversely the augmented
 // 7-column binary matrix on a spanning compatible mask has rank <=6 mod37,
 // hence rank <=6 over R (all order-seven minors have modulus <=32).
 V a{};uint64_t total=0,large=0;
 function<void(int,int)> rec=[&](int i,int lo){if(i==6){if(count(a.begin(),a.end(),0)>2)return;++total;Mask s=evalmask(a,P,true);if(pc(s)<14)return;++large;if(!cover(s))sorted_forms.push_back({a,s});return;}for(int t=lo;t<P;t++){a[i]=t;rec(i+1,t);}};rec(0,0);
 for(auto f:sorted_forms){do{all_forms.push_back({f.a,evalmask(f.a,P,true)});}while(next_permutation(f.a.begin(),f.a.end()));}
 cout<<"F37 sorted forms "<<total<<" large "<<large<<" noncoverable "<<sorted_forms.size()<<" actual "<<all_forms.size()<<" cover memo "<<covercache.size()<<endl;
 assert(sorted_forms.size()==39&&all_forms.size()==1876);
}
vector<array<int,64>> permutations;
void perm_init(){array<int,6> p{0,1,2,3,4,5};do{array<int,64>a{};for(int x=1;x<64;x++)for(int j=0;j<6;j++)if(x>>j&1)a[x]|=1<<p[j];permutations.push_back(a);}while(next_permutation(p.begin(),p.end()));}
Mask canonical(Mask s){Mask out=s;for(auto&f:permutations){Mask t=0;for(Mask u=s;u;u&=u-1)t|=b(f[first(u)]);out=min(out,t);}return out;}
set<Mask> pair_classes(){
 uint64_t sizepass=0,hard=0,triple=0,trip_large=0;unordered_set<Mask> pairmask;
 for(auto&f:sorted_forms)for(auto&g:all_forms){if(f.a==g.a)continue;Mask t=f.t&g.t;if(pc(t)<14)continue;++sizepass;if(cover(t))continue;++hard;pairmask.insert(t);
  for(auto&h:all_forms){if(h.a==f.a||h.a==g.a)continue;++triple;Mask u=t&h.t;if(pc(u)<14)continue;++trip_large;if(!cover(u)){cerr<<"THREE FORM COUNTEREXAMPLE "<<hex<<u<<dec<<endl;abort();}}
 }
 cout<<"pairs >=14 "<<sizepass<<" hard "<<hard<<" masks "<<pairmask.size()<<" triples "<<triple<<" triple-large "<<trip_large<<" noncoverable 0"<<endl;
 set<Mask> reps;for(Mask t:pairmask)reps.insert(canonical(t));map<int,int> sizes;for(auto t:reps)sizes[pc(t)]++;
 cout<<"pair orbit representatives "<<reps.size();for(auto[k,v]:sizes)cout<<" "<<k<<":"<<v;cout<<endl;
 assert(sizepass==20975&&hard==835&&pairmask.size()==829&&triple==1564790&&trip_large==171712);
 assert(reps.size()==103&&sizes[23]==89&&sizes[27]==14&&sizes.size()==2);return reps;
}
struct Capacity {
 Mask t;vector<Mask> constraints,incident[64];int order[64]{};
 uint64_t nodes=0,bases=0,duplicates=0,valid=0;
 Capacity(Mask s):t(s){
  vector<Mask> hs;for(auto h:planes){Mask z=h&t;if(pc(z)>=8)hs.push_back(z);}
  sort(hs.begin(),hs.end(),[](Mask x,Mask y){if(pc(x)!=pc(y))return pc(x)>pc(y);return x<y;});hs.erase(unique(hs.begin(),hs.end()),hs.end());
  for(auto h:hs){bool contained=false;for(auto g:constraints)if((h&g)==h){contained=true;break;}if(!contained)constraints.push_back(h);}
  for(auto h:constraints)for(Mask u=h;u;u&=u-1)incident[first(u)].push_back(h);for(int i=1;i<64;i++)order[i]=incident[i].size();
 }
 void leaf(Mask x){
  assert(pc(x)==14&&(x&t)==x);for(auto h:constraints)assert(pc(h&x)<=8);++bases;
  // Directly test all 15 duplicate choices on the complete rank-five plane
  // universe. No use of the author's saturated-union criterion.
  for(Mask u=x|1;u;u&=u-1){int extra=first(u);++duplicates;bool ok=true;
   for(auto h:planes){int count=pc(h&x)+(extra==0||bool(h&b(extra)));if(count>8){ok=false;break;}}
   if(ok){++valid;cerr<<"MULTISET COUNTEREXAMPLE "<<hex<<x<<" extra "<<extra<<dec<<endl;}
  }
 }
 void dfs(Mask x,Mask a,int need){
  ++nodes;if(need==0){leaf(x);return;}if(pc(a)<need)return;
  if(pc(a)==need){Mask y=x|a;for(auto h:constraints)if(pc(h&y)>8)return;leaf(y);return;}
  // Deterministic high-incidence point: absent/present disjoint branches.
  // Saturation on inclusion forbids every other remaining point in that plane.
  int v=first(a);for(Mask u=a;u;u&=u-1){int j=first(u);if(order[j]>order[v])v=j;}
  a&=~b(v);dfs(x,a,need);Mask y=x|b(v),a2=a;
  for(auto h:incident[v]){int z=pc(h&y);if(z>8)return;if(z==8)a2&=~h;}dfs(y,a2,need-1);
 }
};
int main(){for(int i=1;i<Q;i++)for(int j=1;j<Q;j++)if(i*j%Q==1)inv[i]=j;
 makeplanes();forms();perm_init();auto reps=pair_classes();uint64_t nodes=0,bases=0,duplicates=0,valid=0;int done=0;
 for(auto t:reps){Capacity c(t);c.dfs(0,t,14);nodes+=c.nodes;bases+=c.bases;duplicates+=c.duplicates;valid+=c.valid;if(++done%10==0)cout<<"capacity orbits "<<done<<" nodes "<<nodes<<" bases "<<bases<<" duplicates "<<duplicates<<" valid "<<valid<<endl;}
 cout<<"TOTAL nodes "<<nodes<<" bases "<<bases<<" direct duplicate tests "<<duplicates<<" valid "<<valid<<endl;
 assert(bases==288&&duplicates==4320&&valid==0);cout<<"PASS independent finite-field rank-seven certificate"<<endl;
}
