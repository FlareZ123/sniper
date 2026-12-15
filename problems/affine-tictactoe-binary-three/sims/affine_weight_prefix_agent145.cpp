// Agent145: exact universal greedy-prefix certificate with potential terminals.
// The generator is untrusted; independently check every edge with the verifier.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint32_t;using Q=uint64_t;
U bit(int x){return U(1)<<x;}
int pc(U x){return __builtin_popcount(x);}
int lo(U x){return __builtin_ctz(x);}
Q key(U a,U b){return Q(a)|(Q(b)<<32);}
Q hash64(Q x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
vector<U> flats;
void init(){
 vector<U> basis(1,~U(0));
 for(int i=0;i<5;i++){U f=0;for(int x=0;x<32;x++)if(x>>i&1)f|=bit(x);basis.push_back(f);}
 for(int i=1;i<=5;i++)for(int j=i+1;j<=5;j++)basis.push_back(basis[i]&basis[j]);
 U f=0;
 for(unsigned i=1;i<(1u<<16);i++){f^=basis[lo(i)];if(pc(f)==8)flats.push_back(f);}
 sort(flats.begin(),flats.end());
 if(flats.size()!=620||unique(flats.begin(),flats.end())!=flats.end())abort();
}
constexpr U masks[5]={0x55555555u,0x33333333u,0x0f0f0f0fu,0x00ff00ffu,0x0000ffffu};
U shiftxor(U a,int k){int s=1<<k;return ((a&masks[k])<<s)|((a&~masks[k])>>s);}
struct Map {Q k=~Q(0); U m=0;};
struct Canon{
 U a,b; array<Q,32> sig{}; array<int,32> span{}; Map best;int attempts=0;
 Canon(U a_,U b_):a(a_),b(b_){}
 void emit(){
   U ca=0,cb=0,map=span[0];for(int j=0;j<32;j++){if(a&bit(span[j]))ca|=bit(j);if(b&bit(span[j]))cb|=bit(j);}
   for(int i=0;i<5;i++)map|=U(span[1<<i]^span[0])<<(5*(i+1));
   Q k=key(ca,cb); if(k<best.k||(k==best.k&&map<best.m))best={k,map};++attempts;
 }
 void rec(int sz,U used){
  if(attempts>=128)return;
  if(sz==32){emit();return;}
  if(!((a|b)&~used)){
   for(int s=sz;s<32;s*=2){int d=lo(~used)^span[0];for(int j=0;j<s;j++){span[s+j]=span[j]^d;used|=bit(span[s+j]);}}
   emit();return;
  }
  vector<int> ties; int origin=span[0];
  for(U todo=~used;todo;todo&=todo-1){
   int d=lo(todo)^origin;
   int cmp=ties.empty()?-1:0;
   if(!ties.empty())for(int j=0;j<sz;j++){Q s=sig[span[j]^d],t=sig[span[j]^ties[0]];if(s!=t){cmp=s<t?-1:1;break;}}
   if(cmp<0){ties.clear();ties.push_back(d);}else if(cmp==0)ties.push_back(d);
  }
  for(int d:ties){U next=used;for(int j=0;j<sz;j++){span[sz+j]=span[j]^d;next|=bit(span[sz+j]);}rec(2*sz,next);if(attempts>=128)break;}
 }
 Map run(){
  U ax[32],bx[32];ax[0]=a;bx[0]=b;
  for(int d=1;d<32;d++){int k=lo(d),q=d&(d-1);ax[d]=shiftxor(ax[q],k);bx[d]=shiftxor(bx[q],k);}
  for(int d=1;d<32;d++){
   Q code=pc(a&ax[d])*2048+pc(b&bx[d])*64+pc(a&bx[d]);
   Q h=hash64(code+0x9e3779b97f4a7c15ULL),g=hash64(code+0x123456789abULL);
   for(U x=ax[d];x;x&=x-1)sig[lo(x)]+=h;
   for(U x=bx[d];x;x&=x-1)sig[lo(x)]+=g;
  }
  for(int i=0;i<32;i++)sig[i]=(sig[i]&((Q(1)<<62)-1))|(Q((a&bit(i))?0:((b&bit(i))?1:2))<<62);
  Q m=*min_element(sig.begin(),sig.end());
  for(int i=0;i<32&&attempts<128;i++)if(sig[i]==m){span[0]=i;rec(1,bit(i));}
  if(!attempts)abort();
  return best;
 }
};
struct Edge{int p;U map;Q child;};
struct Node{char type;vector<Edge> edges;};
int tie_depth=0; bool viability_filter=false;
unordered_map<Q,pair<Q,Edge>> parents;
void fail(Q k){vector<pair<Q,Edge>> path; Q cur=k; while(cur){auto e=parents.at(cur);path.push_back(e);cur=e.first;}reverse(path.begin(),path.end());for(auto p:path)cerr<<hex<<p.first<<" "<<p.second.p<<" "<<p.second.map<<" "<<p.second.child<<"\n";cerr<<"MAKER WIN "<<hex<<k<<endl;exit(1);}
Node expand(Q k){
 U a=U(k),b=U(k>>32),free=~(a|b);
 if(a&b)abort();
 bool maker=pc(a)==pc(b);
 if(!maker&&pc(a)!=pc(b)+1)abort();
 array<array<unsigned,9>,32> scores{};unsigned phi=0;bool viable=false;
 for(U f:flats)if(!(f&b)){
  U fr=f&free;int r=pc(fr);
  if(!r)fail(k);
  if(r<=16-pc(a))viable=true;
  unsigned w=1u<<(8-r);
  if(viability_filter&&r>16-pc(a))continue;
  phi+=w;
  for(U todo=fr;todo;todo&=todo-1){int x=lo(todo);scores[x][0]+=w;if(r<=tie_depth)scores[x][r]++;}
 }
 if(!viable)return {'T',{}};
 array<unsigned,9> best{};for(U todo=free;todo;todo&=todo-1)best=max(best,scores[lo(todo)]);
 if(phi+(maker?best[0]:0)<256)return {'P',{}};
 Node n={maker?'M':'G',{}};
 for(U todo=free;todo;todo&=todo-1){
  int p=lo(todo);if(!maker&&scores[p]!=best)continue;
  Map im=Canon(a|(maker?bit(p):0),b|(maker?0:bit(p))).run();
  n.edges.push_back({p,im.m,im.k});
 }
 return n;
}
int main(int argc,char**argv){
 if(argc!=4)return 2;
 tie_depth=atoi(argv[2]);viability_filter=atoi(argv[3]);
 if(tie_depth<0||tie_depth>8)return 2;
 init();unordered_map<Q,Node> dag;vector<Q> pending{0};dag.reserve(500000);dag.emplace(0,Node{});
 uint64_t edges=0,term=0,pot=0,maker=0,greedy=0,ties=0;
 for(size_t i=0;i<pending.size();i++){
  Q k=pending[i];Node n=expand(k);
  term+=n.type=='T';pot+=n.type=='P';maker+=n.type=='M';greedy+=n.type=='G';ties+=n.type=='G'&&n.edges.size()>1;
  for(auto e:n.edges){++edges;if(dag.try_emplace(e.child,Node{}).second){pending.push_back(e.child);parents.emplace(e.child,make_pair(k,e));}}
  dag.at(k)=move(n);
 }
 sort(pending.begin(),pending.end());ofstream f(argv[1]);if(!f)return 2;f<<"affine-weight-dag-v1\n";
 for(Q k:pending){auto&n=dag.at(k);f<<hex<<k<<" "<<n.type;for(auto e:n.edges)f<<" "<<hex<<e.p<<" "<<e.map;f<<"\n";}
 f.close();if(!f)return 2;
 cout<<"WEIGHT DAG nodes="<<pending.size()<<" edges="<<edges<<" T="<<term<<" P="<<pot<<" M="<<maker<<" G="<<greedy<<" tied G="<<ties<<endl;
}
