// Agent21: exact predeficit rank-one stock exhaustion with short pure-a marker.
// See im-results/rank-three-head-gap-repair-agent21.md.
// No random choice or external solver in the exhaustive search.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <string>
#include <deque>
#include <algorithm>
using namespace std;
struct Pair {int i,j;};
using Graph=array<uint64_t,32>;
static bool good(Graph const& edges) {
 uint64_t todo=edges[0],seen=0;
 if(todo&1)return false;
 while(todo){
   int d=__builtin_ctzll(todo);todo&=todo-1;
   if(seen>>d&1)continue;
   seen|=1ull<<d;
   auto n=edges[d];if(n&1)return false;
   todo|=n&~seen;
 }
 return true;
}
static void add(Graph& E,Pair p,Pair q,int r){
 int di=(p.i-q.i+r)%r,dj=(q.j-p.j+r)%r;
 E[di]|=1ull<<dj;E[(r-di)%r]|=1ull<<((r-dj)%r);
}
static vector<Pair> triangle(int s){
 vector<Pair>P;for(int z=0;z<=s;z++)for(int i=0;i<=z;i++)P.push_back({i,z-i});return P;
}
struct Search {
 int r,s,k; vector<Pair>P,A; uint64_t nodes=0;
 bool dfs(int at,Graph const& E){
   ++nodes;
   if((int)A.size()==k)return true;
   int need=k-A.size();
   for(int t=at;t<=(int)P.size()-need;++t){
     auto p=P[t];auto F=E;for(auto q:A)add(F,p,q,r);
     if(!good(F))continue;
     A.push_back(p);if(dfs(t+1,F))return true;A.pop_back();
   }
   return false;
 }
 uint64_t run(int rr,int ss){
   r=rr;s=ss;k=s+2;P=triangle(s);Graph E{};
   bool found=dfs(0,E);
   cout<<"r="<<r<<" s="<<s<<" nodes="<<nodes<<" overload="<<found<<endl;
   assert(!found);return nodes;
 }
};
// Independent literal Sardinas-Patterson reachability. All suffixes finite.
static bool sp(vector<string>const& words){
 deque<string> work;set<string>seen;
 auto compare=[&](string const&a,string const&b){
   if(a==b)return false;
   string u;
   if(a.size()<b.size()&&b.compare(0,a.size(),a)==0)u=b.substr(a.size());
   else if(b.size()<a.size()&&a.compare(0,b.size(),b)==0)u=a.substr(b.size());
   if(!u.empty()&&seen.insert(u).second)work.push_back(u);
   return true;
 };
 for(size_t i=0;i<words.size();i++)for(size_t j=0;j<i;j++)
   if(!compare(words[i],words[j]))return false;
 while(!work.empty()){
   string u=work.front();work.pop_front();
   for(auto const&w:words)if(!compare(u,w))return false;
 }
 return true;
}
int main(){
 uint64_t checks=0;
 for(int r=2;r<=6;r++){
   auto P=triangle(r-2);
   for(uint64_t mask=0;mask<(1ull<<P.size());mask++){
     Graph E{};vector<Pair>A;vector<string> words{string(r,'a')};
     for(size_t t=0;t<P.size();t++)if(mask>>t&1){
       auto p=P[t];for(auto q:A)add(E,p,q,r);A.push_back(p);
       words.push_back(string(p.i,'a')+"b"+string(p.j,'a'));
     }
     assert(good(E)==sp(words));++checks;
   }
 }
 cout<<"independent literal SP comparisons="<<checks<<endl;
 const uint64_t expected[11]={0,0,1,3,15,96,705,5394,46785,405530,4057721};
 int windows=0;
 for(int r=2;r<=10;r++)for(int s=0;s<r-1;s++){
   Search S;auto nodes=S.run(r,s);++windows;
   if(s==r-2)assert(nodes==expected[r]);
 }
 assert(windows==45);
 cout<<"PASS: 45 exhaustive overload windows r=2..10, all NO"<<endl;
}
