#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=uint64_t;
static unsigned pc(U a){return __builtin_popcountll(a);}
static unsigned bit(U a){return __builtin_ctzll(a);}
struct Ladder {
 int n,t; std::vector<U> adj;
 Ladder(int n_,int t_):n(n_),t(t_),adj(2*n_) {
  auto edge=[&](int a,int b){adj[a]|=U(1)<<b;adj[b]|=U(1)<<a;};
  for(int j=0;j<n;j++){
   edge(2*j,2*j+1);
   for(int r=0;r<2;r++)edge(2*j+r,2*((j+1)%n)+(r^(j==n-1?t:0)));
  }
 }
 bool connected(U s) const {
  if(!s)return false;
  U seen=s&-s,todo=seen;
  while(todo){int x=bit(todo);todo&=todo-1;U next=adj[x]&s&~seen;seen|=next;todo|=next;}
  return seen==s;
 }
 std::unordered_set<U> extend(const std::unordered_set<U>& S) const {
  std::unordered_set<U> T;T.reserve(S.size()*2);
  for(U a:S){U v=0;for(U b=a;b;b&=b-1)v|=adj[bit(b)];v&=~a;for(;v;v&=v-1)T.insert(a|(v&-v));}
  return T;
 }
};
// Independently generate every connected set containing root by all
// one-vertex connected extensions.  Verify the literal cut witness,
// rather than merely the numerical full-column inequality.
void test(int n,int k,int t){
 assert(4*k+4<=3*n && k>=5 && 2*n<=64);
 Ladder G(n,t); int a=n/2,b=n-a,L=std::max(1,k+1-a),R=std::max(1,k+1-b);
 assert(L<a && R<b && n-std::max(L,R)>k);
 U far=U(3)<<(2*a),inner=0,outer=0;
 for(int j=1;j<=L;j++)inner|=U(3)<<(2*j);
 for(int j=1;j<=R;j++)inner|=U(3)<<(2*(n-j));
 for(int j=0;j<n;j++)if(j> L && j<n-R)outer|=U(3)<<(2*j);
 std::unordered_set<U> S{1};
 for(int r=1;r<k;r++)S=G.extend(S);
 U kcount=S.size();
 // A connected extension cannot occupy the whole exterior arc.
 for(U m:S){assert(pc(m)==unsigned(k)); assert(G.connected(m)); bool all=true;
  for(int j=L+1;j<n-R;j++)if(!(m&(U(3)<<(2*j)))){all=false;break;}
  assert(!all);
 }
 auto T=G.extend(S); U hits=0,cuttests=0;
 for(U m:T){assert(pc(m)==unsigned(k+1));assert(G.connected(m));if(!(m&far))continue;hits++;
  bool witness=false;
  for(U y=m&inner;y;y&=y-1){cuttests++;if(!G.connected(m^(y&-y))){witness=true;break;}}
  assert(witness);
 }
 std::cout<<"n="<<n<<" k="<<k<<" twist="<<t<<" L,R="<<L<<","<<R<<" connected(k)="<<kcount<<" connected(k+1)="<<T.size()<<" far="<<hits<<" literal cut tests="<<cuttests<<" PASS\n"<<std::flush;
}
int main(int argc,char**argv){
 int lo=argc>1?std::stoi(argv[1]):5,hi=argc>2?std::stoi(argv[2]):13;
 for(int k=lo;k<=hi;k++){
  int n0=(4*k+6)/3;
  for(int n=n0;n<=std::min(n0+1,32);n++)for(int t=0;t<2;t++)test(n,k,t);
 }
}
