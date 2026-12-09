#define ORDER 10
#define main census_main
#include "detour.cpp"
#undef main
#include <atomic>
#include <mutex>
#include <thread>
#include <unordered_set>
constexpr int SHARDS=256;
array<unordered_set<uint64_t>,SHARDS> seen;
array<mutex,SHARDS> locks;
thread_local array<int,N> col,ordered,p;
thread_local uint64_t best;
atomic<long long> nextParent{0},doneParent{0},total{0},connected{0},indep{0},survive{0},bad{0};
mutex output;
vector<Adj> parents;
void refine(){
 for(int i=0;i<N;i++)col[i]=popcount(a[i]);
 for(int t=0;t<N;t++){
  array<array<int,N+1>,N> sig{};
  for(int i=0;i<N;i++){sig[i][0]=col[i];unsigned x=a[i];while(x){int j=countr_zero(x);x&=x-1;sig[i][1+col[j]]++;}}
  array<int,N> idx;for(int i=0;i<N;i++)idx[i]=i;
  sort(idx.begin(),idx.end(),[&](int i,int j){return sig[i]<sig[j];});
  array<int,N> nc{};int c=0;for(int t=0;t<N;t++){if(t&&sig[idx[t]]!=sig[idx[t-1]])c++;nc[idx[t]]=c;}
  if(nc==col)break;col=nc;if(c==N-1)break;
 }
}
void canonrec(int k,unsigned used,uint64_t value){
 if(k==N){best=min(best,value);return;}if(value>best)return;
 unsigned tested=0;for(int j=0;j<N;j++)if(!(used>>j&1)&&col[j]==ordered[k]){
  bool twin=false;for(unsigned r=tested;r;){int t=countr_zero(r);r&=r-1;if(((a[j]^a[t])&~((1u<<j)|(1u<<t)))==0){twin=true;break;}}
  if(twin)continue;tested|=1u<<j;p[k]=j;uint64_t v=value;for(int i=0;i<k;i++)if(a[j]>>p[i]&1)v|=1ULL<<(k*(k-1)/2+i);canonrec(k+1,used|(1u<<j),v);
 }
}
uint64_t canonical(){refine();ordered=col;sort(ordered.begin(),ordered.end());best=~0ULL;canonrec(0,0,0);return best;}
// Filter any graph with no DP triple, checking only sources still in a candidate.
bool hasTriple(){
 vector<unsigned> triples;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(!(a[i]>>j&1))for(int k=j+1;k<N;k++)if(!((a[i]|a[j])>>k&1))triples.push_back((1u<<i)|(1u<<j)|(1u<<k));
 if(triples.empty())return false;indep++;
 array<unsigned,L>end{};
 for(int u=0;u<N;u++){
  if(triples.empty())return false;bool need=false;for(auto m:triples)if(m>>u&1){need=true;break;}if(!need)continue;
  array<int,N>dist{};array<unsigned,N>cov{};fill(end.begin(),end.end(),0);end[1<<u]=1u<<u;
  for(int m=1<<u;m<L;m++)if(end[m]){int k=popcount((unsigned)m)-1;unsigned v=end[m];while(v){int j=countr_zero(v);v&=v-1;if(k>dist[j]){dist[j]=k;cov[j]=m;}else if(k==dist[j])cov[j]|=m;unsigned w=a[j]&~m;while(w){unsigned bit=w&-w;w-=bit;end[m|bit]|=bit;}}}
  size_t z=0;for(unsigned m:triples){bool ok=true;if(m>>u&1){unsigned t=m^(1u<<u);int v=countr_zero(t),w=countr_zero(t&(t-1));ok=!(cov[v]>>w&1)&&!(cov[w]>>v&1);}if(ok)triples[z++]=m;}triples.resize(z);
 }
 return !triples.empty();
}
void worker(){for(;;){long long i=nextParent++;if(i>=(long long)parents.size())break;Adj b=parents[i];for(unsigned s=0;s<(1u<<(N-1));s++){
  a=b;a[N-1]=s;for(int j=0;j<N-1;j++)if(s>>j&1)a[j]|=1u<<(N-1);
  uint64_t key=canonical();unsigned shard=(key*0x9e3779b97f4a7c15ULL)>>56;bool fresh;{lock_guard<mutex>g(locks[shard]);fresh=seen[shard].insert(key).second;}if(!fresh)continue;total++;if(reach(1)!=L-1)continue;connected++;if(!hasTriple())continue;survive++;auto r=solve();if(r.dp>N-r.diameter+1){bad++;lock_guard<mutex>g(output);print(r);cout.flush();}
 }long long d=++doneParent;if(d%10000==0){lock_guard<mutex>g(output);cout<<"PROGRESS "<<d<<" parents "<<total<<" distinct "<<connected<<" connected "<<indep<<" independent-triple "<<survive<<" DP-triple "<<bad<<" violations\n";cout.flush();}}}
int main(int argc,char**argv){if(argc<2)return 2;ifstream f(argv[1]);Adj b{};while(f>>b[0]){for(int j=1;j<N-1;j++)if(!(f>>b[j]))return 3;parents.push_back(b);}if(parents.empty())return 4;int jobs=argc>2?atoi(argv[2]):4;vector<thread>threads;for(int i=0;i<jobs;i++)threads.emplace_back(worker);for(auto&t:threads)t.join();cout<<"TOTAL "<<total<<" CONNECTED "<<connected<<" INDEPENDENT_TRIPLE "<<indep<<" DP_TRIPLE "<<survive<<" VIOLATIONS "<<bad<<" PARENTS "<<doneParent<<"\n";}
