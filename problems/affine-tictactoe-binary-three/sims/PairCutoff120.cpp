// Exact defense DAG for the unbiased affine 3-flat Maker-Breaker game on F_2^5.
// This is an untrusted certificate generator; check_affine_mb_dag.py checks
// every proof edge and terminal independently. No heuristic can certify a win.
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
struct P{int budget;long long calls=0;vector<pair<int,int>> match;
 bool search(U free,const vector<U>& fs){
  ++calls;if(--budget<0)return false;
  if(fs.empty()){while(free){int i=low(free);free^=bit(i);assert(free);int j=low(free);free^=bit(j);match.push_back({i,j});}return true;}
  U f0=0;int n=33;vector<U> es;es.reserve(fs.size());
  for(U f:fs){U g=f&free;int r=pop(g);if(r<2)return false;es.push_back(g);if(r<n){n=r;f0=g;}}
  vector<pair<int,U>> opts;
  for(U a=f0;a;a&=a-1)for(U b=a&(a-1);b;b&=b-1){U p=bit(low(a))|bit(low(b));int score=0;bool ok=true;for(U f:es){U g=f&p;if(g==p){int r=pop(f);score+=256/(r*(r-1));}else if(g&&pop(f)==2){ok=false;break;}}if(ok)opts.push_back({-score,p});}
  sort(opts.begin(),opts.end());for(auto [score,p]:opts){vector<U> next;for(U f:es)if((f&p)!=p)next.push_back(f&~p);if(search(free&~p,next)){match.push_back({low(p),low(p&(p-1))});return true;}if(budget<0)return false;}return false;
 }
 bool solve(Q k,int lim){budget=lim;U a=k,b=k>>32,free=~(a|b);assert(!(pop(free)&1));vector<U> es;int rem=pop(free)/2;for(U f:lines)if(!(f&b)&&pop(f&free)<=rem)es.push_back(f&free);sort(es.begin(),es.end(),[](U x,U y){return pop(x)<pop(y)||(pop(x)==pop(y)&&x<y);});vector<U> min;for(U f:es){bool redundant=false;for(U g:min)if((f&g)==g){redundant=true;break;}if(!redundant)min.push_back(f);}return search(free,min);}
};

// 0: no bounded pairing strategy; 1: terminal defense; 2: universal Maker node;
// 3+p: defense node with Breaker's selected legal move p.
unordered_map<Q,uint8_t> memo;
uint64_t visits=0,breaker_fallbacks=0, paircalls=0;
int cutoff=23,minPairDepth=17,pairBudget=3000;
unordered_map<Q,pair<int,vector<pair<int,int>>>> shortcuts;
constexpr uint8_t QTAG=35;
uint8_t solve(Q k){
 ++visits;auto it=memo.find(k);if(it!=memo.end())return it->second;
 U a=U(k),b=U(k>>32),free=~(a|b);bool maker=pop(a)==pop(b);
 assert(!(a&b));assert(maker||pop(a)==pop(b)+1);
 auto save=[&](uint8_t v){memo.emplace(k,v);return v;};
 int rem=16-pop(a);U threats=0;array<int,N> score{};bool possible=false;
 for(U e:lines)if(!(e&b)){
  U r=e&free;int n=pop(r);if(n==0)return save(0);if(n>rem)continue;possible=true;if(n==1)threats|=r;
  int w=1<<(8-n);for(U x=r;x;x&=x-1)score[low(x)]+=w;
 }
 if(!possible)return save(1);
 if(maker&&threats)return save(0);
 if(!maker&&pop(threats)>1)return save(0);
 U choices=(!maker&&threats)?threats:free;
 array<pair<int,int>,N> order{};int n=0;
 for(U x=choices;x;x&=x-1){int p=low(x);order[n++]={-score[p],p};}
 sort(order.begin(),order.begin()+n);
 int depth=pop(a)+pop(b);
 if(!maker&&depth>=minPairDepth){
  for(int j=0;j<n;++j){int p=order[j].second;P ps;bool good=ps.solve(key(a,b|bit(p)),pairBudget);paircalls+=ps.calls;
   if(good){shortcuts.emplace(k,make_pair(p,move(ps.match)));return save(QTAG);}}
 }
 if(depth>=cutoff)return save(0);
 for(int j=0;j<n;++j){int p=order[j].second;Q raw=maker?key(a|bit(p),b):key(a,b|bit(p));uint8_t v=solve(Canon(raw).run().k);
  if(maker&&v==0)return save(0);
  if(!maker&&v!=0){if(j>0)++breaker_fallbacks;return save(3+p);}
 }
 return save(maker?2:0);
}
struct Edge{int p;Image image;};
vector<Edge> defense_edges(Q k){
 uint8_t t=memo.at(k);assert(t!=0);if(t==1||t==QTAG)return {};
 U a=U(k),b=U(k>>32);vector<Edge> out;
 U choices=t==2?~(a|b):bit(t-3);assert(!(choices&(a|b)));
 for(U x=choices;x;x&=x-1){int p=low(x);Q raw=t==2?key(a|bit(p),b):key(a,b|bit(p));Image im=Canon(raw).run();assert(memo.at(im.k)!=0);out.push_back({p,im});}
 return out;
}
int main(int argc,char**argv){
 if(argc!=5){cerr<<"usage: pair_cutoff CERTIFICATE CUTOFF MIN_DEPTH BUDGET\n";return 2;} cutoff=atoi(argv[2]); minPairDepth=atoi(argv[3]); pairBudget=atoi(argv[4]);
 init_lines();for(size_t i=0;i<htab.size();++i){htab[i][0]=mix(2*i+1);htab[i][1]=mix(2*i+2);}memo.reserve(300000);
 uint8_t result=solve(0);if(!result){cout<<"No strategy within bounded pairing search; visits="<<visits<<" memo="<<memo.size()<<" paircalls="<<paircalls<<"\n";return 1;}
 // Only keep the proof-reachable DAG, not discarded search branches.
 unordered_set<Q> seen;vector<Q> pending={0};seen.insert(0);uint64_t edges=0,term=0,maker=0,breaker=0;
 for(size_t i=0;i<pending.size();++i){Q k=pending[i];uint8_t t=memo.at(k);term+=t==1||t==QTAG;maker+=t==2;breaker+=t>=3&&t!=QTAG;for(auto e:defense_edges(k)){++edges;if(seen.insert(e.image.k).second)pending.push_back(e.image.k);}}
 sort(pending.begin(),pending.end());ofstream f(argv[1]);if(!f)return 2;
 f<<"affine-mb-pair-dag-v1\n";for(Q k:pending){uint8_t t=memo.at(k);if(t==QTAG){auto& [p,ps]=shortcuts.at(k);f<<hex<<k<<" Q "<<p;for(auto [x,y]:ps)f<<" "<<x<<" "<<y;}else{f<<hex<<k<<" "<<(t==1?'T':(t==2?'M':'B'));for(auto e:defense_edges(k))f<<" "<<hex<<e.p<<" "<<e.image.map;}f<<"\n";}f.close();if(!f)return 2;
 cout<<"DEFENSE DAG: nodes="<<pending.size()<<" edges="<<edges<<" terminals="<<term<<" Maker="<<maker<<" Breaker="<<breaker<<"\n";
 cout<<"search visits="<<visits<<" memo="<<memo.size()<<" Breaker nonfirst replies="<<breaker_fallbacks<<" paircalls="<<paircalls<<" cutoff="<<cutoff<<"\n";
}
