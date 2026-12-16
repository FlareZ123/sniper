// C(12,4) candidate diameter certificate, Director 2026-11-30.
// g++ -O3 -std=c++17 c12_certificate.cpp -o cert && ./cert
// Requires GCC/Clang unsigned __int128; no external dependencies.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=__uint128_t; using L=uint64_t; using I=uint32_t;
constexpr int n=12,k=28,H=1<<23;
vector<array<int,3>> t; vector<U> conf, states;
vector<I> tab(H), offsets, adj;
int pop(U a){return __builtin_popcountll((L)a)+__builtin_popcountll((L)(a>>64));}
int low(U a){return (L)a?__builtin_ctzll((L)a):64+__builtin_ctzll((L)(a>>64));}
bool cross(array<int,3>a,array<int,3>b){return (a[0]<b[0]&&b[0]<a[1]&&a[1]<b[1]&&b[1]<a[2]&&a[2]<b[2])||(b[0]<a[0]&&a[0]<b[1]&&b[1]<a[1]&&a[1]<b[2]&&b[2]<a[2]);}
size_t slot(U a){L x=(L)a^((L)(a>>64)*0x9e3779b97f4a7c15ULL);x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;x^=x>>31;size_t h=x&(H-1);while(tab[h]&&states[tab[h]-1]!=a)h=(h+1)&(H-1);return h;}
I insert(U a){size_t h=slot(a);if(!tab[h]){assert(states.size()+1<H);states.push_back(a);tab[h]=states.size();}return tab[h]-1;}
I lookup(U a){auto h=slot(a);assert(tab[h]);return tab[h]-1;}
U make_mask(initializer_list<array<int,3>> ts){U a=0;for(auto q:ts){auto it=lower_bound(t.begin(),t.end(),q);assert(it!=t.end()&&*it==q);a|=(U)1<<(it-t.begin());}assert(pop(a)==k);return a;}
int main(){
 for(int a=0;a<n;a++)for(int b=a+2;b<n;b++)for(int c=b+2;c<n;c++)if(n+a-c>=2)t.push_back({a,b,c});
 int m=t.size();assert(m==112);U all=((U)1<<m)-1,fan=0;
 for(int i=0;i<m;i++){U c=0;for(int j=0;j<m;j++)if(cross(t[i],t[j]))c|=(U)1<<j;conf.push_back(c);if(t[i][0]==0)fan|=(U)1<<i;}assert(pop(fan)==k);
 states.reserve(2800212);offsets.reserve(2800213);adj.reserve(30000000);insert(fan);
 size_t failures=0;
 for(I i=0;i<states.size();i++){U a=states[i],rem=all^a;assert(pop(a)==k);bool good=(a==fan);offsets.push_back(adj.size());
  while(rem){int j=low(rem);U b=(U)1<<j;rem^=b;U c=conf[j]&a;assert(c!=0);if((c&(c-1))==0){adj.push_back(insert(a^c^b));if(b&fan)good=true;}}
  if(!good)failures++;
 }
 offsets.push_back(adj.size());assert(states.size()==2800212);assert(adj.size()%2==0);assert(failures==0);
 const int upper=2*k-(6*k+n-1)/n;assert(upper==42);
 cout<<"vertices "<<states.size()<<" edges "<<adj.size()/2<<" fan failures "<<failures<<" upper "<<upper<<endl;
 U a=make_mask({{0,2,4},{0,5,10},{0,6,10},{0,7,9},{0,7,10},{0,8,10},{1,4,11},{1,5,9},{1,5,10},{1,5,11},{1,6,8},{1,6,9},{1,6,10},{1,7,9},{1,7,10},{2,4,9},{2,4,10},{2,4,11},{2,5,9},{2,5,10},{2,5,11},{2,6,8},{2,6,9},{3,5,8},{3,5,9},{3,6,8},{3,6,9},{4,6,8}});
 U b=make_mask({{0,2,7},{0,2,8},{0,2,9},{0,3,6},{0,3,7},{0,3,8},{0,4,6},{0,4,7},{1,3,5},{1,3,6},{1,3,7},{1,4,6},{1,9,11},{2,8,11},{2,9,11},{3,7,11},{3,8,10},{3,8,11},{3,9,11},{4,6,11},{4,7,10},{4,7,11},{4,8,10},{4,8,11},{5,7,9},{5,7,10},{5,7,11},{5,8,10}});
 for(int v=0;v<n;v++){int count=0;for(int j=0;j<m;j++)if(find(t[j].begin(),t[j].end(),v)!=t[j].end())count+=((a>>j)&1)+((b>>j)&1);assert(count==14);}
 I s=lookup(a),goal=lookup(b);vector<int> d(states.size(),-1);vector<I> queue{s};queue.reserve(states.size());d[s]=0;int ecc=0;
 for(size_t i=0;i<queue.size();i++){I u=queue[i];for(I e=offsets[u];e<offsets[u+1];e++){I w=adj[e];if(d[w]<0){d[w]=d[u]+1;ecc=max(ecc,d[w]);queue.push_back(w);}}}
 assert(queue.size()==states.size());assert(d[goal]==upper&&ecc==upper);
 cout<<"witness distance "<<d[goal]<<" eccentricity "<<ecc<<" reached "<<queue.size()<<endl;
}
