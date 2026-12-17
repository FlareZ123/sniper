// Independent F37 form / F17 rank generator for weighted capacity contexts.
// Output T mask, followed by H intersection mask and a literal integer normal.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using M=uint64_t; using V=array<int,6>;
constexpr int P=17;
int inv[P]; int pc(M x){return __builtin_popcountll(x);}
int idx(M x){return __builtin_ctzll(x);}
M bit(int x){return M(1)<<x;}
int mod(int x,int q){int y=x%q;return y<0?y+q:y;}
int rank17(M s){
 int a[6][6]{};int rank=0;
 while(s){int x=idx(s);s&=s-1;int v[6];for(int j=0;j<6;j++)v[j]=(x>>j)&1;
  for(int j=0;j<6;j++)if(v[j]){
   if(a[j][j]){int k=v[j];for(int i=j;i<6;i++)v[i]=mod(v[i]-k*a[j][i],P);}
   else{int k=inv[v[j]];for(int i=j;i<6;i++)a[j][i]=v[i]*k%P;++rank;break;}
  }if(rank==6)return 6;
 }return rank;
}
M eval(const V&a,int q,bool binary){
 int s[64]{};M m=0;for(int x=1;x<64;x++){int low=x&-x,j=__builtin_ctz((unsigned)low);int y=s[x^low]+a[j];if(y>=q)y-=q;s[x]=y;if(y==0||(binary&&y==1))m|=bit(x);}
 return m;
}
M evalZ(const V&a){int s[64]{};M m=0;for(int x=1;x<64;x++){int low=x&-x,j=__builtin_ctz((unsigned)low);s[x]=s[x^low]+a[j];if(s[x]==0)m|=bit(x);}return m;}
vector<M> planes;map<M,V> witness;
void makeplanes(){
 V a{};function<void(int,int)> rec=[&](int i,int lo){if(i==6){
   int g=0;for(int v:a)g=gcd(g,v);if(g!=1)return;M s=evalZ(a);if(rank17(s)!=5)return;
   V b=a;do{witness.emplace(evalZ(b),b);}while(next_permutation(b.begin(),b.end()));return;
 }for(int t=lo;t<=6;t++){a[i]=t;rec(i+1,t);}};rec(0,-6);
 for(auto [s,v]:witness)planes.push_back(s);
 sort(planes.begin(),planes.end(),[](M x,M y){if(pc(x)!=pc(y))return pc(x)>pc(y);return x<y;});
 assert(planes.size()==28875);
}
unordered_map<M,bool> cache;
bool cover(M s){if(pc(s)<=10)return true;auto it=cache.find(s);if(it!=cache.end())return it->second;bool result=false;for(M h:planes){M t=s&~h;if(pc(t)<=5||rank17(t)<6){result=true;break;}}cache.emplace(s,result);return result;}
struct Form{V a; M t;};vector<Form> sorted_forms,all_forms;
void forms(){
 V a{};function<void(int,int)> rec=[&](int i,int lo){if(i==6){if(count(a.begin(),a.end(),0)>2)return;M s=eval(a,37,true);if(pc(s)<14)return;if(!cover(s))sorted_forms.push_back({a,s});return;}for(int t=lo;t<37;t++){a[i]=t;rec(i+1,t);}};rec(0,0);
 for(auto f:sorted_forms){do{all_forms.push_back({f.a,eval(f.a,37,true)});}while(next_permutation(f.a.begin(),f.a.end()));}
 assert(sorted_forms.size()==39&&all_forms.size()==1876);
}
vector<array<int,64>> perms;
void perm_init(){array<int,6> p{0,1,2,3,4,5};do{array<int,64>a{};for(int x=1;x<64;x++)for(int j=0;j<6;j++)if(x>>j&1)a[x]|=1<<p[j];perms.push_back(a);}while(next_permutation(p.begin(),p.end()));}
M canonical(M s){M out=s;for(auto&f:perms){M t=0;for(M u=s;u;u&=u-1)t|=bit(f[idx(u)]);out=min(out,t);}return out;}
int main(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
 makeplanes();forms();perm_init();set<M> pairmasks,reps;
 for(auto&f:sorted_forms)for(auto&g:all_forms){if(f.a==g.a)continue;M t=f.t&g.t;if(pc(t)<14||cover(t))continue;pairmasks.insert(t);}
 for(M t:pairmasks)reps.insert(canonical(t));assert(reps.size()==103);map<int,int> sizes;for(auto t:reps)sizes[pc(t)]++;assert(sizes[23]==89&&sizes[27]==14);
 for(M t:reps){cout<<"T "<<t<<"\n";vector<M> hs;map<M,M> orig;for(auto h:planes){M z=t&h;if(pc(z)>=8){hs.push_back(z);orig.emplace(z,h);}}
 sort(hs.begin(),hs.end(),[](M x,M y){if(pc(x)!=pc(y))return pc(x)>pc(y);return x<y;});hs.erase(unique(hs.begin(),hs.end()),hs.end());vector<M> maximal;
 for(auto h:hs){bool contained=false;for(auto g:maximal)if((h&g)==h){contained=true;break;}if(!contained)maximal.push_back(h);}
 for(auto h:maximal){cout<<"H "<<h;for(int a:witness.at(orig.at(h)))cout<<" "<<a;cout<<"\n";}
 }
}
