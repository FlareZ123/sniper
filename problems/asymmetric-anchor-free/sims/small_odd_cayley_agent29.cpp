// Exact deleted-identity Cayley obstruction for C_P semidirect C_3.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <set>
#include <vector>
using U=uint64_t;
int pc(U x){return std::popcount(x);}
// Compare 1-WL colors by exact vectors in a JOINT refinement; no hashes.
bool distinguish(const std::vector<U>&adj,U t,U s){
 int n=adj.size(); std::vector<int> v[2];U ts[2]={t,s};
 for(int k=0;k<2;k++)for(int i=0;i<n;i++)if(!(ts[k]>>i&1))v[k].push_back(i);
 int m=v[0].size();assert(v[1].size()==m);
 std::vector<int> col(2*m,0);int nc=1;
 for(int it=0;it<2*m;it++){
  std::vector<std::pair<std::vector<int>,int>> sig;
  for(int k=0;k<2;k++)for(int i=0;i<m;i++){
   std::vector<int> key(1+nc,0);key[0]=col[k*m+i];
   for(int j=0;j<m;j++)if(adj[v[k][i]]>>v[k][j]&1)key[1+col[k*m+j]]++;
   sig.push_back({key,k*m+i});
  }
  std::sort(sig.begin(),sig.end());int c=0;for(int i=0;i<2*m;i++){if(i&&sig[i].first!=sig[i-1].first)c++;col[sig[i].second]=c;}
  std::vector<int> delta(c+1,0);for(int i=0;i<m;i++){delta[col[i]]++;delta[col[m+i]]--;}
  if(std::any_of(delta.begin(),delta.end(),[](int x){return x!=0;}))return true;
  if(c+1==nc)return false;nc=c+1;
 }
 assert(false);return false;
}
template<int P,int A>void run(int expectedAut,int expectedSurv,int expectedAsym,int expectedReps){
 constexpr int N=P*3;
 auto idx=[](int b,int x){return (b%3)*P+(x%P+P)%P;};
 auto mul=[&](int i,int j){int pow[3]={1,A,A*A%P};return idx(i/P+j/P,i%P+pow[i/P]*(j%P));};
 int inv[N];std::vector<std::pair<int,int>> pairs,ks;
 for(int i=0;i<N;i++){inv[i]=-1;for(int j=0;j<N;j++)if(mul(i,j)==0)inv[i]=j;assert(inv[i]>=0);if(i&&i<inv[i]){pairs.push_back({i,inv[i]});if(mul(i,i)==inv[i])ks.push_back({i,inv[i]});}}
 int B=pairs.size();assert(B==(N-1)/2);
 auto sig=[](const std::vector<U>&adj,int i,int j){U t=1ULL|(1ULL<<i)|(1ULL<<j);U a=adj[0],b=adj[i],c=adj[j];int e=((a>>i)&1)+((a>>j)&1)+((b>>j)&1);int m=pc(a&b&~t)+pc(a&c&~t)+pc(b&c&~t),z=pc(a&b&c);return e*128*64+m*64+z;};
 std::vector<std::vector<U>> contrib(B,std::vector<U>(N));for(int k=0;k<B;k++)for(int i=0;i<N;i++)contrib[k][i]=(1ULL<<mul(i,pairs[k].first))|(1ULL<<mul(i,pairs[k].second));
 std::vector<std::vector<int>> aut;std::vector<bool> nonid;
 auto powers=[&](int g,int n){std::vector<int> v(n+1);for(int i=1;i<=n;i++)v[i]=mul(v[i-1],g);return v;};
 for(int x=1;x<N;x++){auto xp=powers(x,P);if(xp[P]||std::find(xp.begin()+1,xp.end()-1,0)!=xp.end()-1)continue;
  for(int y=1;y<N;y++){auto yp=powers(y,3);if(yp[3]||mul(mul(y,x),inv[y])!=xp[A])continue;
   std::vector<int> p(N);for(int i=0;i<N;i++)p[i]=mul(xp[i%P],yp[i/P]);auto v=p;std::sort(v.begin(),v.end());if(std::unique(v.begin(),v.end())!=v.end())continue;
   for(int i=0;i<N;i++)for(int j=0;j<N;j++)assert(p[mul(i,j)]==mul(p[i],p[j]));
   std::vector<int> q(B);for(int k=0;k<B;k++){int i=p[pairs[k].first],j=p[pairs[k].second];if(i>j)std::swap(i,j);q[k]=std::find(pairs.begin(),pairs.end(),std::pair{i,j})-pairs.begin();assert(q[k]<B);}aut.push_back(q);bool ni=false;for(int i=0;i<N;i++)ni|=p[i]!=i;nonid.push_back(ni);
  }
 }
 assert(aut.size()==expectedAut);
 auto transform=[&](unsigned m,const std::vector<int>&p){unsigned mm=0;for(int j=0;j<B;j++)if(m>>j&1)mm|=1u<<p[j];return mm;};
 std::vector<uint8_t> hist(4*128*64);std::vector<int> touched;
 int total=0,surv=0;std::set<unsigned> residual;std::vector<U> adj(N);unsigned prev=0;
 for(unsigned k=1;k<(1u<<(B-1));k++){
  unsigned m=k^(k>>1);int change=std::countr_zero(m^prev);prev=m;
  for(int i=0;i<N;i++)adj[i]^=contrib[change][i];
  touched.clear();for(int i=1;i<N;i++)for(int j=i+1;j<N;j++){int s=sig(adj,i,j);assert(s<(int)hist.size());if(hist[s]==0)touched.push_back(s);if(hist[s]<2)hist[s]++;}
  bool ok=true;for(auto [i,j]:ks)if(hist[sig(adj,i,j)]<2){ok=false;break;}for(int s:touched)hist[s]=0;
  total++;if(!ok)continue;surv++;bool sym=false;for(int a=0;a<(int)aut.size();a++)if(nonid[a]&&transform(m,aut[a])==m){sym=true;break;}if(!sym)residual.insert(m);
 }
 assert(surv==expectedSurv&&(int)residual.size()==expectedAsym);
 int reps=0,comparisons=0;unsigned full=(1u<<B)-1;
 while(!residual.empty()){
  unsigned m=*residual.begin();std::set<unsigned> orb;for(auto const&p:aut){unsigned mm=transform(m,p);orb.insert(std::min(mm,full^mm));}for(auto mm:orb)assert(residual.erase(mm)==1);
  reps++;std::fill(adj.begin(),adj.end(),0);for(int k=0;k<B;k++)if(m>>k&1)for(int i=0;i<N;i++)adj[i]^=contrib[k][i];
  auto [i,j]=ks[0];U t=1ULL|(1ULL<<i)|(1ULL<<j);int c=0;
  for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)if((a!=i||b!=j)&&sig(adj,a,b)==sig(adj,i,j)){U s=1ULL|(1ULL<<a)|(1ULL<<b);assert(distinguish(adj,t,s));c++;}
  comparisons+=c;printf("N=%d representative=%u subgroup=(%d,%d) equal-degree competitors=%d all distinguished\n",N,m,i,j,c);
 }
 assert(reps==expectedReps);printf("PASS N=%d masks=%d degree-anchors=%d signature-survivors=%d group-asym-survivors=%d representatives=%d exact-refinement-comparisons=%d\n",N,total,total-surv,surv,expectedAsym,reps,comparisons);
}
int main(){run<7,2>(42,175,0,0);run<9,4>(54,703,216,4);run<13,3>(156,21929,1872,12);}
