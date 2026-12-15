// Independent 3-/4-marginal exact-cover enumeration. Branch on the least
// flexible marginal cell, satisfying its entire residual demand at once.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Hist=array<int,17>;
using Cover=array<Mask,15>;
constexpr Mask ALL=(1u<<15)-1;
int p=17,e,nv,nd;
long long nodes=0;
struct Edge{array<int,4> c;int a,b;};
struct Search{
 int n,t4;array<Hist,4> H;vector<Edge>E;vector<unsigned char> used;Mask result=0;
 Search(const Hist&a,const Hist&b,const Hist&c,const Hist*d=nullptr,int t=0):n(d?4:3),t4(t){H[0]=a;H[1]=b;H[2]=c;if(d)H[3]=*d;
  for(int x=0;x<p;x++)for(int y=0;y<p;y++){
   Edge r{{x,y,(x+y)%p,(x+t*y)%p},x,y};bool ok=true;for(int k=0;k<n;k++)if(!H[k][r.c[k]])ok=false;if(ok)E.push_back(r);
  }used.assign(E.size(),0);
 }
 bool available(int i){if(used[i])return false;for(int k=0;k<n;k++)if(!H[k][E[i].c[k]])return false;return true;}
 unsigned long long choose(int a,int b){if(b>a)return 0;unsigned long long z=1;for(int i=1;i<=b;i++)z=z*(a-i+1)/i;return z;}
 void solve(int rem,Mask alive,const Cover&cov){
  ++nodes;alive&=~result;if(!alive)return;if(!rem){result|=alive;return;}
  // Recompute exact candidate domains of all outstanding marginal cells.
  array<array<vector<int>,17>,4> D;
  for(int i=0;i<(int)E.size();i++)if(available(i))for(int k=0;k<n;k++)D[k][E[i].c[k]].push_back(i);
  int need=-1;unsigned long long best=~0ull;vector<int>*cand=nullptr;
  for(int k=0;k<n;k++)for(int x=0;x<p;x++)if(H[k][x]){int c=D[k][x].size(),b=H[k][x];if(c<b)return;auto z=choose(c,b);if(z<best){best=z;need=b;cand=&D[k][x];}}
  assert(cand&&need>0);
  // Satisfy the chosen cell by an increasing-index subset. Once satisfied,
  // all other incident edges become unavailable, making branches exhaustive
  // and mutually exclusive, without any distinguished a-row ordering.
  function<void(int,int,Mask,const Cover&)>branch=[&](int pos,int r,Mask act,const Cover&S){
   act&=~result;if(!act)return;
   if(!r){solve(rem-need,act,S);return;}
   for(int j=pos;j+r<=(int)cand->size();j++){
    int i=(*cand)[j];if(!available(i))continue;const auto&q=E[i];Cover T=S;Mask keep=act;
    for(int k=0;k<15;k++)if(keep>>k&1){T[k]|=1u<<((q.a+(k+2)*q.b)%p);if(__builtin_popcount(T[k])>4)keep&=~(1u<<k);}
    if(!keep)continue;used[i]=1;for(int k=0;k<n;k++)--H[k][q.c[k]];
    branch(j+1,r-1,keep,T);
    for(int k=0;k<n;k++)++H[k][q.c[k]];used[i]=0;act&=~result;if(!act)return;
   }
  };branch(0,need,alive,cov);
 }
 Mask run(){Cover S{};Mask m=ALL;if(t4)m&=~(1u<<(t4-2));solve(e,m,S);return result;}
};
struct VD{
 vector<vector<Hist>> D;
 unordered_map<string,Mask> memo;
 Mask get(int a,int b,int c){string key;for(auto *h:{&D[0][a],&D[1][b],&D[2][c]})for(int z:*h)key.push_back(char(z));auto it=memo.find(key);if(it!=memo.end())return it->second;Mask r=Search(D[0][a],D[1][b],D[2][c]).run();memo.emplace(move(key),r);return r;}
};
bool injective(vector<Mask> m){
 sort(m.begin(),m.end(),[](Mask a,Mask b){return __builtin_popcount(a)<__builtin_popcount(b);});
 vector<unsigned char>failed(1<<15);
 function<bool(Mask,int)>rec=[&](Mask used,int i){if(i==(int)m.size())return true;if(failed[used])return false;for(Mask s=m[i]&~used;s;s&=s-1)if(rec(used|(s&-s),i+1))return true;failed[used]=1;return false;};return rec(0,0);
}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);cin>>e>>nv>>nd;assert(e==8||e==10);vector<int>N(nd);for(int&x:N)cin>>x;vector<VD> V(nv);for(auto&v:V){v.D.resize(nd);for(int k=0;k<nd;k++){v.D[k].resize(N[k]);for(auto&h:v.D[k]){int s=0;for(int &x:h){cin>>x;assert(x>=0);s+=x;}assert(s==e);}}}
 vector<array<int,3>> survivors;long long all=0;vector<long long>pass(nv+1);
 for(int a=0;a<N[0];a++)for(int b=0;b<N[1];b++)for(int c=0;c<N[2];c++){
  ++all;++pass[0];vector<Mask>m;for(auto&v:V){Mask r=v.get(a,b,c);if(!r)break;m.push_back(r);++pass[m.size()];}
  if((int)m.size()==nv&&injective(m)){survivors.push_back({a,b,c});cout<<"triple "<<a<<' '<<b<<' '<<c<<'\n';}
 }
 cout<<"triples "<<all<<" surviving "<<survivors.size()<<" nodes "<<nodes<<" individual passes";for(auto z:pass)cout<<' '<<z;cout<<'\n';
 if(survivors.empty()){cout<<"PASS zero triples\n";return 0;}
 assert(e==8&&nd==4&&survivors.size()==3);assert((survivors==vector<array<int,3>>{{3,8,60},{3,34,32},{4,63,44}}));
 for(auto [a,b,c]:survivors){int ok=0;for(int t=2;t<p;t++)for(int d=0;d<N[3];d++){
  bool good=true;for(auto &v:V)if(!Search(v.D[0][a],v.D[1][b],v.D[2][c],&v.D[3][d],t).run()){good=false;break;}if(good)++ok;
 }cout<<"fourth "<<a<<' '<<b<<' '<<c<<" extensions "<<ok<<'\n';assert(!ok);}
 cout<<"PASS fourth residual zero\n";
}
