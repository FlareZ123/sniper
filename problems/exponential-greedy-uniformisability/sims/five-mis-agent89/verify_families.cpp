// Exhaustive membership-pattern classification for exactly five MIS.
// g++ -O3 -std=c++17 verify_families.cpp -o verify_families && ./verify_families
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std; using U=uint32_t;
constexpr int N=30; constexpr U ALL=(1u<<N)-1;
U bit(int x){assert(1<=x&&x<=N);return 1u<<(x-1);}
U mask(initializer_list<int> xs){U f=0;for(int x:xs)f|=bit(x);return f;}
vector<U> forb[N]; array<U,20> sep{}; vector<array<int,N>> perms;
vector<U> good, bad, goodOrbit, regularOrbit;
long long nodes=0, valid=0, orbits=0, exceptional=0, covered=0, regular=0, rejected=0;
array<long long,6> markerCount{}, orbitCount{};
void badsets(int start,vector<int>& a,int inter){
  if(!inter){
    // Any minimal pairwise-intersecting family with empty intersection has <=5 members.
    for(size_t i=0;i<a.size();i++){int v=31;for(size_t j=0;j<a.size();j++)if(i!=j)v&=a[j];if(!v)return;}
    U f=0;for(int x:a)f|=bit(x);forb[a.back()-1].push_back(f^bit(a.back()));return;
  }
  if(a.size()==5)return;
  for(int x=start;x<=N;x++){
    bool ok=true;for(int y:a)if(!(x&y)){ok=false;break;}
    if(ok){a.push_back(x);badsets(x+1,a,inter&x);a.pop_back();}
  }
}
U permute(U f,const array<int,N>& p){U g=0;while(f){int k=__builtin_ctz(f);g|=1u<<p[k];f&=f-1;}return g;}
U canonical(U f){U g=f;for(auto& p:perms)g=min(g,permute(f,p));return g;}
vector<U> orbit(vector<U> a){set<U> s;for(U f:a)for(auto& p:perms)s.insert(permute(f,p));return vector<U>(s.begin(),s.end());}
bool hit(U f,const vector<U>& a){for(U g:a)if((f&g)==g)return true;return false;}
bool signed_obstruction(U f){
  vector<int> xs;for(int x=1;x<=N;x++)if(f&bit(x))xs.push_back(x);
  int n=xs.size();vector<int> c(n,-1);vector<int> comp(n,-1);
  for(int i=0;i<n;i++)if(c[i]<0){vector<int> todo{i};c[i]=0;comp[i]=i;while(!todo.empty()){int v=todo.back();todo.pop_back();for(int j=0;j<n;j++)if(!(xs[v]&xs[j])){if(c[j]>=0){if(c[j]==c[v])return false;}else{c[j]=1-c[v];comp[j]=i;todo.push_back(j);}}}}
  for(int i=0;i<n;i++)for(int j=0;j<i;j++)if(comp[i]==comp[j]){
    int a=__builtin_popcount((unsigned)xs[i]),b=__builtin_popcount((unsigned)xs[j]),d=__builtin_popcount((unsigned)(xs[i]&xs[j]));
    if(c[i]!=c[j] && 5*d-a*b==1 && a==b && (a==2||a==3))return true;
  }return false;
}
void dfs(int i,U f){
  nodes++;
  if(i==N){
    for(U s:sep)if(!(f&s))return;valid++;
    int m=0;for(int j=0;j<5;j++)m+=(f&bit(1<<j))!=0;markerCount[m]++;
    if(canonical(f)!=f)return;
    orbits++;orbitCount[m]++;
    if(m>=4)return;
    exceptional++;
    if(hit(f,regularOrbit)){regular++;covered++;return;}
    if(hit(f,goodOrbit)){covered++;return;}
    assert(find(bad.begin(),bad.end(),f)!=bad.end());assert(signed_obstruction(f));rejected++;return;
  }
  U left=(~0u<<i)&ALL;for(U s:sep)if(!(s&(f|left)))return;
  dfs(i+1,f);
  for(U b:forb[i])if((f&b)==b)return;
  dfs(i+1,f|(1u<<i));
}
int main(){
  vector<int> a;badsets(1,a,31);int tot=0;for(auto& v:forb)tot+=v.size();assert(tot==371);
  int k=0;for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j){for(int x=1;x<=N;x++)if((x>>i&1)&&!(x>>j&1))sep[k]|=bit(x);k++;}
  array<int,5> p{0,1,2,3,4};do{array<int,N> a;for(int x=1;x<=N;x++){int y=0;for(int i=0;i<5;i++)if(x>>i&1)y|=1<<p[i];a[x-1]=y-1;}perms.push_back(a);}while(next_permutation(p.begin(),p.end()));
  vector<U> reg={mask({1,2,4,9,18,24}),mask({1,2,4,9,18,28}),mask({1,2,4,9,22,24}),mask({1,2,5,10,20,24}),mask({1,2,7,11,20,24}),mask({1,2,4,9,10,20,27}),mask({1,2,4,9,18,25,26}),mask({1,2,4,9,18,25,30}),mask({1,2,4,9,18,29,30}),mask({1,2,4,9,22,25,26}),mask({1,2,4,9,22,25,30}),mask({1,2,4,9,22,26,28}),mask({1,2,4,9,22,26,29}),mask({1,2,5,10,20,26,28}),mask({1,2,5,10,20,26,29}),mask({1,2,5,10,21,26,28}),mask({1,2,4,9,22,27,29,30}),mask({1,2,5,10,21,26,29,30}),mask({6,9,13,14,16,17,18}),mask({3,5,10,20,24})};
  good=reg;for(U f:{mask({1,6,10,20,24}),mask({1,6,10,20,25}),mask({1,6,10,21,25,30})})good.push_back(f);
  regularOrbit=orbit(reg);goodOrbit=orbit(good);
  bad={mask({5,6,9,10,17,18}),mask({6,9,13,14,17,18}),mask({1,5,6,9,10,17,18}),mask({1,6,9,13,14,17,18}),mask({1,2,5,6,9,10,17,18}),mask({1,2,6,9,13,14,17,18})};
  for(U f:bad){assert(canonical(f)==f);assert(signed_obstruction(f));}
  for(U f:good){for(U s:sep)assert(f&s);for(int j=0;j<N;j++)if(f>>j&1)for(U b:forb[j])assert((f&b)!=b);}
  dfs(0,0);
  cout<<"nodes="<<nodes<<" valid="<<valid<<" orbits="<<orbits<<" exceptional="<<exceptional<<" regular="<<regular<<" covered="<<covered<<" rejected="<<rejected<<"\n";
  for(int j=0;j<6;j++)cout<<j<<" markers: "<<markerCount[j]<<" labeled, "<<orbitCount[j]<<" orbits\n";
  assert(valid==395120 && exceptional==797 && covered==791 && rejected==6);
}
