#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=__uint128_t;
using Tri=array<int,3>;
struct Hash { size_t operator()(Mask a) const { uint64_t x=a,y=a>>64; x^=y+0x9e3779b97f4a7c15ULL+(x<<6)+(x>>2); x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31); } };
Mask bit(int i){return Mask(1)<<i;}
bool crosses(Tri a,Tri b){return (a[0]<b[0]&&b[0]<a[1]&&a[1]<b[1]&&b[1]<a[2]&&a[2]<b[2])||(b[0]<a[0]&&a[0]<b[1]&&b[1]<a[1]&&a[1]<b[2]&&b[2]<a[2]);}
int main(){
 const vector<Tri> A={{0,2,8},{0,2,9},{0,2,10},{0,3,8},{0,3,9},{0,3,10},{0,4,6},{0,4,7},{0,4,8},{0,5,7},{0,5,8},{1,3,5},{1,3,6},{1,3,7},{1,3,8},{1,4,6},{1,4,7},{1,4,8},{3,8,11},{3,9,11},{4,8,10},{4,8,11},{4,9,11},{5,7,9},{5,7,10},{5,7,11},{5,8,10},{5,8,11}};
 const vector<Tri> B={{0,6,10},{0,7,9},{0,7,10},{1,3,11},{1,4,11},{1,5,11},{1,6,10},{1,6,11},{1,7,9},{1,7,10},{2,4,10},{2,4,11},{2,5,9},{2,5,10},{2,5,11},{2,6,8},{2,6,9},{2,6,10},{2,6,11},{2,7,9},{2,7,10},{3,5,9},{3,5,10},{3,6,8},{3,6,9},{4,6,8},{4,6,9},{7,9,11}};
 vector<Tri> tr;
 for(int a=0;a<12;a++)for(int b=a+2;b<12;b++)for(int c=b+2;c<12;c++)if(12+a-c>=2)tr.push_back({a,b,c});
 assert(tr.size()==112);
 vector<Mask> conflicts(tr.size()); Mask fan=0;
 for(int i=0;i<(int)tr.size();i++){if(tr[i][0]==0)fan|=bit(i);for(int j=0;j<(int)tr.size();j++)if(crosses(tr[i],tr[j]))conflicts[i]|=bit(j);}
 auto encode=[&](const vector<Tri>& ts){assert(ts.size()==28);Mask s=0;for(auto t:ts){auto it=find(tr.begin(),tr.end(),t);assert(it!=tr.end());int i=it-tr.begin();assert(!(s&bit(i))&&!(s&conflicts[i]));s|=bit(i);}return s;};
 Mask a=encode(A),b=encode(B);assert(!(a&b));array<int,12> degree{};for(auto t:A)for(int v:t)degree[v]++;for(auto t:B)for(int v:t)degree[v]++;for(int x:degree)assert(x==14);
 unordered_map<Mask,uint8_t,Hash> dist;dist.reserve(3000000);vector<Mask> q;q.reserve(3000000);q.push_back(a);dist.emplace(a,0);vector<uint64_t> hist(1,1);uint64_t arcs=0,fan_checks=0;
 for(size_t head=0;head<q.size();head++){
  Mask s=q[head];int d=dist.at(s);bool toward=(s==fan);
  for(int i=0;i<(int)tr.size();i++)if(!(s&bit(i))){Mask c=s&conflicts[i];assert(c);if(!(c&(c-1))){if(tr[i][0]==0)toward=true;Mask t=(s^c)|bit(i);arcs++;if(dist.try_emplace(t,d+1).second){q.push_back(t);if(hist.size()==size_t(d+1))hist.push_back(0);hist[d+1]++;}}}
  assert(toward);fan_checks++;
 }
 cout<<"vertices "<<q.size()<<" edges "<<arcs/2<<" fan checks "<<fan_checks<<" distance "<<int(dist.at(b))<<"\nlayers:";for(auto x:hist)cout<<' '<<x;cout<<'\n';
 assert(q.size()==2800212&&arcs==28657944&&dist.at(b)==42);
}
