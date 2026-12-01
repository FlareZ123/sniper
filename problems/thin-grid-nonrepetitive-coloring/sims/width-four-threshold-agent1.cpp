#include "width-three-conflict-agent4.hpp"
#include <cassert>
// Reuse the exact paired-state simple-path checker with four-row adjacency.
struct Check4 : Check {
 explicit Check4(const string& s):Check(s){
  fill(deg.begin(),deg.end(),0);
  for(int i=0;i<n;i++)for(int j:{i-4,i+4,i%4?i-1:-1,i%4<3?i+1:-1})
   if(j>=0&&j<n)adj[i][deg[i]++]=j;
 }
};
constexpr int N=52,K=5;
uint64_t tests=0;array<uint64_t,N+1> counts{};string w;
void rec(int m){
 int v=w.size();++counts[v];if(v==N)return;
 for(int c=0;c<=min(K-1,m);c++){
  char s='0'+c;
  if((v%4&&w[v-1]==s)||(v>=4&&w[v-4]==s))continue;
  w+=s;tests++;Check4 ck(w);if(!ck.bad(v))rec(max(m,c+1));w.pop_back();
 }
}
int main(){
 const string witness="010220301424034114043212402332420310412120340401";
 assert(witness.size()==48);Check4 cw(witness);assert(!cw.bad(0));
 cout<<"4x12 witness PASS "<<witness<<endl;
 rec(0);
 const array<uint64_t,N+1> expected={1,1,1,2,4,12,27,55,118,382,683,929,1183,3335,4819,5199,4692,11722,13267,9755,5676,14275,14118,8579,4192,10175,9536,5560,2514,5956,5345,2927,1154,2675,2197,1264,398,886,776,468,166,400,348,185,80,198,128,75,20,49,26,8,0};
 assert(counts==expected&&tests==523526);
 for(int i=0;i<=N;i++)cout<<i<<" "<<counts[i]<<"\n";
 cout<<"PASS: no five-color 4x13; tested "<<tests<<" proper extensions"<<endl;
}
