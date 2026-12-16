// Exact replay: six gap-four intact-backbone motifs exclude every four-palette.
// Compile: g++ -O3 -std=c++17 replay.cpp -o replay && ./replay
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using I=int64_t; using P=array<I,4>;
vector<P> palettes(){
 vector<P> out; set<array<int,4>> rows;
 for(int a=-4;a<=4;a++)for(int b=-4;b<=4;b++)for(int c=-4;c<=4;c++){
  array<int,4>w{-a-b-c,a,b,c}; int g=0,m=0,s=0;
  for(int d:w){g=gcd(g,d);m+=max(d,0);s+=d!=0;}
  if(g!=1||m>4||s<3)continue;
  sort(w.begin(),w.end()); array<int,4>v{-w[3],-w[2],-w[1],-w[0]}; rows.insert(min(w,v));
 }
 for(auto w:rows){
  array<int,3>r{w[1],w[2],w[3]};int i=0;while(!r[i])i++;
  P p{};for(int j=0;j<3;j++){int k=0;for(int z=0;z<3;z++)if(z!=i){p[j+1]+=(r[i]*(j==z)-r[z]*(j==i))*(k?100000:1);k++;}}
  assert(set<I>(p.begin(),p.end()).size()==4);out.push_back(p);
 }
 assert(out.size()==9);
 for(int d=3;d<=16;d++)for(int a=1;a<d;a++)for(int b=a+1;b<d;b++)if(gcd(gcd(a,b),d)==1&&a<=d-b)out.push_back({0,a,b,d});
 assert(out.size()==275);return out;
}
struct Search{
 P p; string w; int n; vector<I> U,V; uint64_t nodes=0;
 Search(P p,string w):p(p),w(w),n(w.size()+4),U(n),V(n){}
 bool has(I d){return find(p.begin(),p.end(),d)!=p.end();}
 bool rec(int i){
  ++nodes;if(i==n)return true;
  for(I a:p){
   if(i==0&&a!=p[0])continue;
   I u=i?V[i-1]+a:0;bool ok=true;
   for(int j=0;j<i;j++)if(U[j]==u||has(u-V[j])!=(j==i-1||(i>=4&&j==i-4&&w[i-4]=='1'))){ok=false;break;}
   if(!ok)continue;U[i]=u;
   for(I b:p){
    I v=u-b;ok=true;
    for(int j=0;j<i;j++)if(V[j]==v||has(U[j]-v)){ok=false;break;}
    if(ok){V[i]=v;if(rec(i+1))return true;}
   }
  }
  return false;
 }
};
int main(){
 vector<string> words={"11111101010111110101011","110001101","1100010110","10111110100110","11111111110101011111101111011110111110101110110111","1111111111101111101111111"};
 vector<int> first(words.size());uint64_t total=0;int cells=0,chords=0;
 for(auto w:words){cells+=w.size()+4;chords+=count(w.begin(),w.end(),'1');}
 assert(cells==155&&chords==99);
 auto ps=palettes();for(P p:ps){bool excluded=false;for(size_t k=0;k<words.size();k++){Search s(p,words[k]);bool sat=s.rec(0);total+=s.nodes;if(!sat){first[k]++;excluded=true;break;}}assert(excluded);}
 assert((first==vector<int>{247,1,1,1,24,1}));assert(total==781151);
 cout<<"PASS "<<ps.size()<<" palettes, "<<words.size()<<" motifs, "<<total<<" nodes; first exclusions:";for(int x:first)cout<<" "<<x;cout<<"\n";
}
