// Exhaustive finite-state obstruction for exceptional Rose-window signed tilings.
// Compile: g++ -O3 -std=c++17 rose_parity_certificate.cpp -o rose_parity
// Run: ./rose_parity 30 [begin_index] [end_index]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using U = uint64_t;
using Pair = array<array<int,2>,2>;
using Key = array<Pair,3>;
vector<Key> patterns;
void generate(int B) {
  set<Key> seen;
  for(int a=-B;a<=B;a++) for(int b=-B;b<=B;b++) {
    int c=-a-b; if(abs(c)>B) continue;
    for(int d=-B;d<=B;d++) for(int e=-B;e<=B;e++) {
      int f=-d-e;
      if(abs(f)>B || (a-d)%2 || (b-e)%2) continue;
      array<int,3> F={a,b,c}, G={d,e,f}; Key key; bool ok=true;
      for(int t=0;t<3;t++) {
        auto &p=key[t][0], &q=key[t][1];
        p={abs(F[t]),abs(G[t])};
        q={abs(F[(t+1)%3]-G[(t+2)%3]),abs(G[(t+1)%3]+F[(t+2)%3])};
        sort(p.begin(),p.end()); sort(q.begin(),q.end());
        if(p[0]==0 || p[0]==p[1] || q[0]==0 || q[0]==q[1] || max(p[1],q[1])>B) {ok=false;break;}
        sort(key[t].begin(),key[t].end()); // C -> -C swaps the quartets
      }
      if(ok) {sort(key.begin(),key.end()); seen.insert(key);}
    }
  }
  patterns.assign(seen.begin(),seen.end());
}
struct Tile {U mask;int type,anchor;};
vector<Tile> tiles[2]; int boundary;
void add_tile(int type, const Pair& ps, int C, bool translated) {
  array<int,8> v; int j=0;
  for(int i=0;i<2;i++) for(int d:ps[i]) for(int s:{-1,1}) {
    int L=(i?-C:C)+s*d; assert(L%2);
    v[j++]=2*((abs(L)-1)/2)+(L<0);
  }
  int x=*min_element(v.begin(),v.end())/2; U m=0;
  for(int k:v) {int z=k-2*x;assert(z>=0&&z<64);m|=1ull<<z;}
  if(__builtin_popcountll(m)!=8) return;
  int anchor=translated?-1:x;
  if(translated) assert(x==0);
  if(!translated) boundary=max(boundary,x+1);
  for(int track=0;track<2;track++) if((m>>track)&1) tiles[track].push_back({m,type,anchor});
}
void prepare(const Key& p, const Key& q) {
  tiles[0].clear();tiles[1].clear();boundary=0;
  const Key* pat[2]={&p,&q};
  for(int s=0;s<2;s++) for(int t=0;t<3;t++) {
    auto ps=(*pat[s])[t]; int D=max(ps[0][1],ps[1][1]);
    add_tile(3*s+t,ps,D+1,true);add_tile(3*s+t,ps,-D-1,true);
    for(int C=-D+1;C<=D-1;C+=2) add_tile(3*s+t,ps,C,false);
  }
}
struct State {U mask;unsigned code;bool operator==(const State& o)const{return mask==o.mask&&code==o.code;}};
struct Hash {size_t operator()(const State& s)const{U z=s.mask*0x9E3779B97F4A7C15ULL+s.code;return z^(z>>32);}};
U canonical(U m) {
  U reflected=((m&0x5555555555555555ULL)<<1)|((m&0xAAAAAAAAAAAAAAAAULL)>>1);
  return min(m,reflected);
}
unordered_set<State,Hash> seen;vector<State> queue;
uint64_t total_states=0,max_states=0;
bool admits_odd_tiling() {
  seen.clear();queue.clear();State start{0,0};seen.insert(start);queue.push_back(start);
  for(size_t id=0;id<queue.size();id++) {
    State s=queue[id]; int pos=s.code>>6, parity=s.code&63;
    if(s.mask==0 && parity==63) return true;
    for(const Tile& t:tiles[s.mask&1]) {
      if((s.mask&t.mask) || (t.anchor>=0 && t.anchor!=pos)) continue;
      U m=s.mask|t.mask;assert(~m);
      int delta=__builtin_ctzll(~m)/2;m>>=2*delta;
      State next{canonical(m),unsigned((min(boundary,pos+delta)<<6)|(parity^(1<<t.type)))};
      if(seen.insert(next).second) queue.push_back(next);
    }
  }
  total_states+=queue.size();max_states=max(max_states,uint64_t(queue.size()));return false;
}
int main(int argc,char** argv) {
  int B=argc>1?atoi(argv[1]):30;assert(0<B&&B<=30);generate(B);
  int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):patterns.size();
  assert(0<=lo&&lo<=hi&&hi<=int(patterns.size()));
  cout<<"B="<<B<<" patterns="<<patterns.size()<<" range=["<<lo<<","<<hi<<")"<<endl;
  uint64_t pairs=0;
  for(int i=lo;i<hi;i++)for(int j=0;j<=i;j++) {
    prepare(patterns[i],patterns[j]);pairs++;
    if(admits_odd_tiling()) {cout<<"SURVIVOR "<<i<<" "<<j<<endl;return 1;}
  }
  cout<<"PASS pairs="<<pairs<<" states="<<total_states<<" max_states="<<max_states<<endl;
}
