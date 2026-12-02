// Exact enumeration of arbitrary palettes up to renaming colors.
// Build: g++ -O3 -std=c++17 paired_hall_r3_handoff.cpp -o paired && ./paired
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int R=3,N=2*R;
using Key=array<int,R>;
struct Result {uint64_t cases=0; int best=1000000; vector<int> witness;};
map<Key,Result> results;
uint64_t nodes[N+1]{};
int match(const array<unsigned,N>& rows,int i,unsigned used){
 if(i==N)return 1;
 int total=0;unsigned avail=rows[i]&~used;
 while(avail){unsigned x=avail&-avail;avail-=x;total+=match(rows,i+1,used|x);}
 return total;
}
void visit(int i,vector<int> const& types,Key e);
void pick(int i,vector<int>const& types,Key e,int pos,int left,vector<int>& next,unsigned row){
 if(pos==(int)types.size()){
  // Append exactly left new colors, all indistinguishable before this row.
  int old=next.size();for(int j=0;j<left;j++)next.push_back(1<<i);
  unsigned newrow=row;for(int j=0;j<left;j++)newrow|=1u<<(old+j);
  if(i%2==1){unsigned prior=0;for(int c=0;c<(int)types.size();c++)if(types[c]>>(i-1)&1)prior|=1u<<c;
   int d=__builtin_popcount(prior|newrow)-R;int pair=i/2;
   if(d<pair+1 || (pair && d<e[pair-1])){next.resize(old);return;}
   e[pair]=d;
  }
  visit(i+1,next,e);next.resize(old);return;
 }
 int end=pos+1;while(end<(int)types.size()&&types[end]==types[pos])++end;
 int count=end-pos;
 for(int chosen=0;chosen<=min(count,left);chosen++){
  unsigned nr=row;for(int j=pos;j<pos+chosen;j++)nr|=1u<<j;
  for(int j=0;j<count;j++)next.push_back(types[pos]|(j<chosen?1<<i:0));
  pick(i,types,e,end,left-chosen,next,nr);
  next.resize(pos);
 }
}
void visit(int i,vector<int>const& raw,Key e){
 nodes[i]++;
 // A sorted multiset of nonzero column masks is a complete color-renaming invariant.
 vector<int> types=raw;sort(types.begin(),types.end());
 if(i==N){array<unsigned,N> rows{};
  for(int j=0;j<N;j++)for(int c=0;c<(int)types.size();c++)if(types[c]>>j&1)rows[j]|=1u<<c;
  for(unsigned mask:rows)assert(__builtin_popcount(mask)==R);
  for(int p=0;p<R;p++)assert(__builtin_popcount(rows[2*p]|rows[2*p+1])-R==e[p]);
  auto &res=results[e];res.cases++;int v=match(rows,0,0);assert(v>0);if(v<res.best){res.best=v;res.witness=types;}return;}
 vector<int> next;pick(i,types,e,0,R,next,0);
}
int main(){visit(0,{},{});
 map<Key,pair<uint64_t,int>> expected={{{1,2,3},{64231,6}},{{1,3,3},{42310,12}},{{2,2,3},{168596,10}},{{2,3,3},{115780,16}},{{3,3,3},{86296,18}}};
 assert(results.size()==expected.size());
 for(auto const&[e,r]:results){assert(expected.at(e)==make_pair(r.cases,r.best));cout<<"profile";for(int d:e)cout<<' '<<d;cout<<" cases="<<r.cases<<" min="<<r.best<<" columns=";for(int t:r.witness)cout<<t<<',';cout<<'\n';}
 for(int i=0;i<=N;i++){cout<<"nodes["<<i<<"]="<<nodes[i]<<'\n';}
 assert(nodes[N]==477213);cout<<"PASS\n";
}
