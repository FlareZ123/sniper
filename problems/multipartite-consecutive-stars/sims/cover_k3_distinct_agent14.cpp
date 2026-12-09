// Exact relaxed census for the only remaining k=3 cover-five case.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using A=array<int,5>;
bool legal(int s){return s==0 || s==3 || s==4 || s>=6;}
int main(){
 vector<pair<int,int>> E;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)E.push_back({i,j});
 for(int m=2;m<=5;m++){
  A base{};for(int i=0;i<5;i++)base[i]=m-(i<m);
  vector<vector<A>> one(m);
  for(int w=0;w<m;w++)for(int z=-1;z<5;z++)if(z!=w){
   A x{};for(int i=0;i<5;i++)x[i]=(i!=w && i!=z);one[w].push_back(x);
  }
  set<A> unique;unique.insert(A{});
  vector<A> shifts{A{}};
  auto add=[&](A x){if(unique.insert(x).second)shifts.push_back(x);};
  for(int w=0;w<m;w++)for(A x:one[w])add(x);
  for(int w=0;w<m;w++)for(int u=0;u<w;u++)for(A x:one[w])for(A y:one[u]){
   A z{};for(int i=0;i<5;i++)z[i]=x[i]+y[i];add(z);
  }
  uint64_t profiles=0,fail=0; int masks=0;
  for(int mask=0;mask<1024;mask++){
   vector<pair<int,int>> edges;A d{};
   for(int e=0;e<10;e++)if(mask>>e&1){auto [i,j]=E[e];edges.push_back(E[e]);d[i]++;d[j]++;}
   vector<A> ori;set<A> seen;
   for(int t=0;t<(1<<edges.size());t++){
    A x{};for(unsigned e=0;e<edges.size();e++){auto [i,j]=edges[e];x[(t>>e&1)?i:j]++;}
    if(seen.insert(x).second)ori.push_back(x);
   }
   // Balanced orientations first, then all others. No pruning by balance.
   auto cost=[&](A x){int c=0;for(int i=0;i<5;i++)c+=(2*x[i]-d[i])*(2*x[i]-d[i]);return c;};
   stable_sort(ori.begin(),ori.end(),[&](A x,A y){return cost(x)<cost(y);});
   vector<A> delta;set<A> ds;
   for(A t:shifts)for(A o:ori){A x{};for(int i=0;i<5;i++)x[i]=o[i]-t[i];if(ds.insert(x).second)delta.push_back(x);}
   vector<int> V[5];
   for(int i=0;i<5;i++)for(int a=base[i];a<=8;a++)if(a+d[i]>=6 && (a==base[i] || a+d[i]>=7))V[i].push_back(a);
   for(int a:V[0])for(int b:V[1])for(int c:V[2])for(int e:V[3])for(int f:V[4]){
    profiles++;bool ok=false;
    for(auto x:delta)if(legal(a+x[0])&&legal(b+x[1])&&legal(c+x[2])&&legal(e+x[3])&&legal(f+x[4])){ok=true;break;}
    if(!ok){fail++;if(fail<=10)cerr<<"FAIL m="<<m<<" mask="<<mask<<" a="<<a<<","<<b<<","<<c<<","<<e<<","<<f<<"\n";}
   }
   masks++;
  }
  cout<<"m="<<m<<" core masks="<<masks<<" emission vectors="<<shifts.size()<<" profiles="<<profiles<<" failures="<<fail<<"\n"<<flush;
  if(fail)return 1;
 }
}
