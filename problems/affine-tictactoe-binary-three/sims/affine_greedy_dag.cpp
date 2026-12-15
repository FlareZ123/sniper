// Forward certificate for the universally safe greedy Breaker rule.
// This generator does no minimax or backtracking: it explores every Maker
// move and every lexicographically maximizing Breaker move.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint32_t; using Q=uint64_t;
using namespace std;
constexpr int N=32;
static inline U bit(int i){return U(1)<<i;}
static inline int pop(U x){return __builtin_popcount(x);}
static inline int low(U x){assert(x);return __builtin_ctz(x);}
static inline Q key(U a,U b){return (Q(b)<<32)|a;}
static inline Q mix(Q x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
vector<U> lines;
void init_lines(){
 set<U> all;
 for(int a=1;a<N;++a)for(int b=a+1;b<N;++b)for(int c=b+1;c<N;++c)if(c!=(a^b)){
  array<int,8> d={0,a,b,c,a^b,a^c,b^c,a^b^c};
  for(int x=0;x<N;++x){U e=0;for(int y:d)e|=bit(x^y);assert(pop(e)==8);all.insert(e);}
 }
 lines.assign(all.begin(),all.end());assert(lines.size()==620);
}
constexpr U masks[5]={0x55555555U,0x33333333U,0x0f0f0f0fU,0x00ff00ffU,0x0000ffffU};
static inline U xswap(U x,int k){int s=1<<k;U m=masks[k];return ((x&m)<<s)|((x&~m)>>s);}
array<array<Q,2>,17*17*33> htab;
struct Image {Q k=~Q(0);U map=0;};
struct Canon {
 U A,B,occ; Q sig[N]{}; int span[N]; Image best; int leaves=0;
 explicit Canon(Q k):A(U(k)),B(U(k>>32)),occ(A|B){}
 void signatures(){
  U ta[N],tb[N];ta[0]=A;tb[0]=B;
  for(int d=1;d<N;++d){int k=low(U(d)),p=d&(d-1);ta[d]=xswap(ta[p],k);tb[d]=xswap(tb[p],k);}
  for(int d=1;d<N;++d){int code=(17*(pop(A&ta[d])/2)+pop(B&tb[d])/2)*33+pop(A&tb[d]);Q ha=htab[code][0],hb=htab[code][1];for(U x=ta[d];x;x&=x-1)sig[low(x)]+=ha;for(U x=tb[d];x;x&=x-1)sig[low(x)]+=hb;}
  for(int i=0;i<N;++i){int col=(A&bit(i))?0:((B&bit(i))?1:2);sig[i]=(sig[i]&((Q(1)<<62)-1))|(Q(col)<<62);}
 }
 void emit(int sz,U used){
  // Complete the ordered affine basis arbitrarily if all occupied points
  // already lie in its span. The full map is part of every proof edge.
  for(int s=sz;s<N;s*=2){int d=low(~used)^span[0];for(int j=0;j<s;++j){span[s+j]=span[j]^d;used|=bit(span[s+j]);}}
  U a=0,b=0;for(int j=0;j<N;++j){if(A&bit(span[j]))a|=bit(j);if(B&bit(span[j]))b|=bit(j);}
  U map=U(span[0]);for(int i=0;i<5;++i)map|=U(span[1<<i]^span[0])<<(5*(i+1));
  Q k=key(a,b);if(k<best.k||(k==best.k&&map<best.map))best={k,map};++leaves;
 }
 void rec(int sz,U used){
  if(leaves>=64)return;
  if(!(occ&~used)||sz==N){emit(sz,used);return;}
  int origin=span[0],first=-1,nt=0,ties[N];
  for(U v=~used;v;v&=v-1){int x=low(v),d=x^origin;int cmp=0;if(first>=0){for(int j=0;j<sz;++j){Q p=sig[span[j]^d],q=sig[span[j]^first];if(p!=q){cmp=p<q?-1:1;break;}}}if(first<0||cmp<0){first=d;nt=0;ties[nt++]=d;}else if(cmp==0)ties[nt++]=d;}
  for(int i=0;i<nt&&leaves<64;++i){int d=ties[i];U next=used;for(int j=0;j<sz;++j){span[sz+j]=span[j]^d;next|=bit(span[sz+j]);}rec(2*sz,next);}
 }
 Image run(){signatures();Q mins=*min_element(sig,sig+N);for(int x=0;x<N&&leaves<64;++x)if(sig[x]==mins){span[0]=x;rec(1,bit(x));}assert(leaves>0);return best;}
};

struct Edge{int p;Image image;};
struct Node{char tag;vector<Edge> edges;};
Node expand(Q k){
 U a=U(k),b=U(k>>32),free=~(a|b);bool maker=pop(a)==pop(b);
 assert(!(a&b));assert(maker||pop(a)==pop(b)+1);
 int rem=16-pop(a);array<array<int,9>,N> score{};bool possible=false;
 for(U e:lines)if(!(e&b)){
  U r=e&free;int n=pop(r);if(n==0){cerr<<"Maker completion at "<<hex<<k<<"\n";exit(1);}if(n>rem)continue;possible=true;
  int w=1<<(8-n);for(U x=r;x;x&=x-1){int p=low(x);score[p][0]+=w;++score[p][n];}
 }
 if(!possible)return {'T',{}};
 U choices=free;
 if(!maker){array<int,9> best{};for(U x=free;x;x&=x-1)best=max(best,score[low(x)]);choices=0;for(U x=free;x;x&=x-1)if(score[low(x)]==best)choices|=bit(low(x));}
 Node out={maker?'M':'G',{}};
 for(U x=choices;x;x&=x-1){int p=low(x);Q raw=maker?key(a|bit(p),b):key(a,b|bit(p));out.edges.push_back({p,Canon(raw).run()});}
 return out;
}
int main(int argc,char**argv){
 if(argc!=2){cerr<<"usage: affine_greedy_dag CERTIFICATE\n";return 2;}
 init_lines();for(size_t i=0;i<htab.size();++i){htab[i][0]=mix(2*i+1);htab[i][1]=mix(2*i+2);}
 unordered_map<Q,Node> dag;vector<Q> pending={0};unordered_set<Q> seen={0};uint64_t edges=0,term=0,maker=0,greedy=0,ties=0,greedyEdges=0;
 for(size_t i=0;i<pending.size();++i){Q k=pending[i];Node n=expand(k);term+=n.tag=='T';maker+=n.tag=='M';greedy+=n.tag=='G';ties+=n.tag=='G'&&n.edges.size()>1;if(n.tag=='G')greedyEdges+=n.edges.size();for(auto e:n.edges){++edges;if(seen.insert(e.image.k).second)pending.push_back(e.image.k);}dag.emplace(k,move(n));}
 sort(pending.begin(),pending.end());ofstream f(argv[1]);if(!f)return 2;
 f<<"affine-greedy-dag-v1\n";for(Q k:pending){const Node& n=dag.at(k);f<<hex<<k<<" "<<n.tag;for(auto e:n.edges)f<<" "<<hex<<e.p<<" "<<e.image.map;f<<"\n";}f.close();if(!f)return 2;
 cout<<"GREEDY DAG: nodes="<<pending.size()<<" edges="<<edges<<" terminals="<<term<<" Maker="<<maker<<" Greedy="<<greedy<<" greedyTieNodes="<<ties<<" greedyEdges="<<greedyEdges<<"\n";
}
