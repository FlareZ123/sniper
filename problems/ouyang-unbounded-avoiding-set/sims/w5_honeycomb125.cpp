#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int K=12, B=64;
using Shape=array<int16_t,K>;
struct Hash { size_t operator()(const Shape& a) const {size_t h=0xcbf29ce484222325ULL;for(auto v:a){h^=uint16_t(v);h*=0x100000001b3ULL;}return h;} };
int main(int argc,char**argv){
 int lim=argc>1?stoi(argv[1]):12;assert(lim<=K&&lim>=1);
 unordered_set<Shape,Hash> C;C.insert(Shape{});
 int diffs[]={-64,-63,-1,1,63,64}, labels[]={0,64,1};
 for(int n=1;n<=lim;++n){
  map<pair<int,int>,int> hist;
  for(const auto& U:C){
   array<pair<int,int>,3*K> E{};int m=0;
   for(int i=0;i<n;++i)for(int j=0;j<3;++j)E[m++]={U[i]-labels[j],1<<j};
   sort(E.begin(),E.begin()+m);
   int a2=0,a3=0,pr[3]={},privateN[K]={};bool ok=true;
   for(int p=0,q;p<m;p=q){
    q=p+1;int mask=E[p].second;while(q<m&&E[q].first==E[p].first){mask|=E[q].second;++q;}
    if(q-p==1){int u=E[p].first+labels[__builtin_ctz(unsigned(mask))];int i=lower_bound(U.begin(),U.begin()+n,u)-U.begin();assert(i<n&&U[i]==u);if(++privateN[i]>1){ok=false;break;}}
    else if(q-p==2){++a2;++pr[mask==3?0:mask==5?1:2];}
    else {assert(q-p==3);++a3;}
   }
   if(!ok||a2+a3>=n||min({pr[0],pr[1],pr[2]})<1)continue;
   ++hist[{a2,a3}];array<array<int,3>,K> V{};array<int,3> H={-100,-100,-100};
   for(int i=0;i<n;++i){int x=(U[i]+B/2)/B,y=U[i]-B*x;V[i]={1-x-y,x,y};for(int j=0;j<3;++j)H[j]=max(H[j],V[i][j]);}
   for(int i=0;i<n;++i)for(int j=0;j<3;++j)V[i][j]=H[j]-V[i][j];
   sort(V.begin(),V.begin()+n);
   cout<<n<<' '<<pr[0]<<' '<<pr[1]<<' '<<pr[2]<<' '<<a3;for(int i=0;i<n;++i)for(int j=0;j<3;++j)cout<<' '<<V[i][j];cout<<'\n';
  }
  cerr<<n<<' '<<C.size();for(auto [ab,k]:hist)cerr<<" ("<<ab.first<<','<<ab.second<<")="<<k;cerr<<'\n';
  if(n==lim)break;
  unordered_set<Shape,Hash> next;next.reserve(C.size()*5);
  for(const auto& U:C)for(int i=0;i<n;++i)for(int d:diffs){int v=U[i]+d;auto pos=lower_bound(U.begin(),U.begin()+n,v);if(pos!=U.begin()+n&&*pos==v)continue;
   Shape V{};int p=pos-U.begin(),a=min(0,v);for(int j=0;j<p;++j)V[j]=U[j]-a;V[p]=v-a;for(int j=p;j<n;++j)V[j+1]=U[j]-a;next.insert(V);
  }
  C.swap(next);
 }
}
