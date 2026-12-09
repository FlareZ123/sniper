// Exact d=8 certificate discovery and verification; sparse incidence profiles.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cmath>
#include <iostream>
#include <fstream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <sstream>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int D=8,M=(1<<D)-1,TARGET=2097152;
using Key=uint64_t;using Rows=array<int,D>;using Prof=array<unsigned char,M>;using Perm=array<unsigned char,D>;using Board=array<Perm,D>;using Id=uint64_t;
Key pack(Rows a){sort(a.begin(),a.end());Key k=0;for(int x:a)k=(k<<D)|x;return k;}
Rows unpack(Key k){Rows a{};for(int i=D-1;i>=0;i--){a[i]=k&M;k>>=D;}return a;}
using Map=array<unsigned char,1<<D>;
int degrees(const Rows&a,int q,array<int,D>&degree){degree.fill(0);for(int x:a)for(int j=0;j<q;j++)degree[j]+=(x>>j)&1;int p=0;for(int j=1;j<q;j++)if(degree[j]!=degree[j-1])p|=1<<(j-1);return p;}
Key normalize_degree(Rows a,int q){array<int,D>deg{};degrees(a,q,deg);array<int,D>idx{};iota(idx.begin(),idx.end(),0);stable_sort(idx.begin(),idx.begin()+q,[&](int i,int j){return deg[i]<deg[j];});array<int,D>inv{};for(int j=0;j<q;j++)inv[idx[j]]=j;for(int &x:a){int y=0;for(int k=x;k;k&=k-1)y|=1<<inv[__builtin_ctz(k)];x=y;}return pack(a);}
vector<Map> group_maps(int q,int pat){vector<Map> out;array<int,D>p{};iota(p.begin(),p.end(),0);auto rec=[&](auto&&self,int s)->void{if(s==q){Map m{};for(int x=1;x<(1<<q);x++)m[x]=m[x&(x-1)]|(1<<p[__builtin_ctz(x)]);out.push_back(m);return;}int e=s+1;while(e<q&&!(pat>>(e-1)&1))e++;sort(p.begin()+s,p.begin()+e);do{self(self,e);}while(next_permutation(p.begin()+s,p.begin()+e));};rec(rec,0);return out;}
int cost(const Rows&a,int q){int cost=0;for(int j=0;j<q;j++){int n=0;for(int x:a)n+=(x>>j)&1;assert(n>=2);cost+=n/2;}return cost;}
vector<Key> generate_profiles(){vector<Key> all{0},prev{0};for(int q=1;q<D;q++){unordered_set<Key> raw;for(Key k:prev){auto a=unpack(k);int c=cost(a,q-1);for(int m=1;m<(1<<D);m++){int n=__builtin_popcount(m);if(n<2||c+n/2>=D)continue;bool ok=true;for(int i=1;i<D;i++)if(a[i]==a[i-1]&&(m>>i&1)&&!(m>>(i-1)&1)){ok=false;break;}if(!ok)continue;Rows b=a;for(int i=0;i<D;i++)if(m>>i&1)b[i]|=1<<(q-1);raw.insert(normalize_degree(b,q));}}
 size_t rawsize=raw.size();cerr<<"q="<<q<<" raw="<<rawsize<<flush;map<int,vector<Map>> groups;prev.clear();while(!raw.empty()){Key k=*raw.begin();Rows a=unpack(k),b{};array<int,D> deg{};int pat=degrees(a,q,deg);assert(is_sorted(deg.begin(),deg.begin()+q));if(!groups.count(pat))groups[pat]=group_maps(q,pat);Key best=k;for(const Map&m:groups[pat]){for(int i=0;i<D;i++)b[i]=m[a[i]];Key z=pack(b);best=min(best,z);raw.erase(z);}prev.push_back(best);}sort(prev.begin(),prev.end());assert(adjacent_find(prev.begin(),prev.end())==prev.end());all.insert(all.end(),prev.begin(),prev.end());cerr<<" canonical="<<prev.size()<<"\n";}return all;}
struct Data{Board L{};array<unsigned char,D*D> type{};int m=0,npairs=0;Prof p{};vector<pair<int,int>> occ;Data(Key key){auto a=unpack(key);for(int i=0;i<D;i++)p[(1<<i)-1]=D-__builtin_popcount(a[i]);for(int j=0;j<D;j++){int s=0;for(int i=0;i<D;i++)if(a[i]>>j&1)s|=1<<i;if(s)p[s-1]++;}array<int,D> len{};for(int s=1;s<=M;s++)for(int k=0;k<p[s-1];k++){type[m]=s;int r=__builtin_popcount(s);npairs+=r/2;for(int i=0;i<D;i++)if(s>>i&1){L[i][len[i]++]=m;if(r>=2)occ.emplace_back(i,m);}m++;}for(int i:len)assert(i==D);assert(npairs<D&&occ.size()<=3*(D-1));}};
Id encode(const Board&b,const Data&d){Id r=0;for(auto [i,c]:d.occ){int pos=find(b[i].begin(),b[i].end(),c)-b[i].begin();assert(pos<D);r=r*D+pos;}return r;}
Board decode(Id r,const Data&d){Board b;for(auto&a:b)a.fill(255);for(auto it=d.occ.rbegin();it!=d.occ.rend();it++){auto [i,c]=*it;int j=r%D;r/=D;assert(b[i][j]==255);b[i][j]=c;}assert(!r);for(int i=0;i<D;i++){int j=0;for(int c:d.L[i])if(__builtin_popcount(d.type[c])==1){while(b[i][j]!=255)j++;b[i][j]=c;}}return b;}
template<class It>void permute(It begin,It end,mt19937&rng){for(int n=end-begin;n>1;n--)swap(begin[n-1],begin[rng()%n]);}
Board pairboard(const Data&d,mt19937&rng,int keep=-1){Board b;for(auto&a:b)a.fill(255);vector<array<int,3>> pairs;for(int c=0;c<d.m;c++){vector<int>rows;for(int i=0;i<D;i++)if(d.type[c]>>i&1)rows.push_back(i);permute(rows.begin(),rows.end(),rng);for(int k=1;k<(int)rows.size();k+=2)pairs.push_back({c,rows[k-1],rows[k]});}assert(pairs.size()==d.npairs);permute(pairs.begin(),pairs.end(),rng);if(keep<0)keep=pairs.size();for(int j=0;j<keep;j++){auto[c,u,v]=pairs[j];b[u][j]=b[v][j]=c;}for(int i=0;i<D;i++){vector<int>a;for(int c:d.L[i])if(find(b[i].begin(),b[i].end(),c)==b[i].end())a.push_back(c);permute(a.begin(),a.end(),rng);for(int j=0;j<D;j++)if(b[i][j]==255){b[i][j]=a.back();a.pop_back();}}return b;}
int score(const Board&b,int m){unsigned short F[D*D]{};for(int i=0;i<D;i++)for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;unsigned char count[1<<D]{};for(int c=0;c<m;c++)for(int j=F[c];j;j=(j-1)&F[c])count[j]++;int s=0;for(int j=1;j<=M;j++){int t=__builtin_popcount(j),e=count[j]-(D-t);if(e>0)s+=(t==1?1:10)*e;}return s;}
struct Pat{array<Key,D> ks{};bool operator<(const Pat&x)const{return ks<x.ks;}};
bool getpat(const Board&b,const Data&d,Pat&pat){unsigned short F[D*D]{};for(int i=0;i<D;i++)for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;unsigned char count[1<<D]{};for(int c=0;c<d.m;c++)for(int j=F[c];j;j=(j-1)&F[c])count[j]++;for(int j=1;j<=M;j++){int t=__builtin_popcount(j);if(t>=2&&count[j]>D-t)return false;}int z=0;Key prev[D]{};int np=0;for(int j=0;j<D;j++)if(count[1<<j]==D){Key leaf=0;array<int,D>T;for(int i=0;i<D;i++){leaf|=1ULL<<b[i][j];T[i]=d.type[b[i][j]];}bool seen=false;for(int i=0;i<np;i++)if(prev[i]==leaf)seen=true;if(seen)continue;prev[np++]=leaf;sort(T.begin(),T.end());Key key=0;for(int t:T)key=(key<<D)|t;pat.ks[z++]=key;}sort(pat.ks.begin(),pat.ks.end());return true;}
map<Pat,Id> generate(const Data&d,int samples,int seed){mt19937 rng(seed);map<Pat,Id> seen;Board b;auto add=[&](){Pat p;if(getpat(b,d,p)){if(!seen.count(p))seen[p]=encode(b,d);return true;}return false;};for(int t=0;t<samples;t++){b=d.L;if(t%4==0){b=pairboard(d,rng);int sc=score(b,d.m);add();for(int k=0;k<24;k++){int i=rng()%D,j=rng()%D,l=rng()%D;if(j==l)continue;swap(b[i][j],b[i][l]);int ns=score(b,d.m);if(ns<=sc||(rng()%100)<4){sc=ns;add();}else swap(b[i][j],b[i][l]);}}else if(t%4==1){b=pairboard(d,rng,d.npairs?int(rng()%(d.npairs+1)):0);add();}else{for(int j=0;j<D;j++)permute(b[j].begin(),b[j].end(),rng);add();}}return seen;}
int choose(int n,int k){if(k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int capacity(Key key,const Data&d){int cnt[1<<D]{};for(int i=0;i<D;i++){cnt[key&M]++;key>>=D;}int c=1;for(int t=1;t<=M;t++)if(cnt[t])c*=choose(d.p[t-1],cnt[t]);assert(c>0);return c;}
using Weights=vector<pair<Id,int64_t>>;
void verify(const Data&d,const Weights&w,int64_t den){assert(den>0&&den<=1000000000);__int128_t sum=0;for(auto [idx,n]:w){assert(n>0);sum+=n;decode(idx,d);}assert(sum>=TARGET*den);map<Key,__int128_t> counts;for(auto[idx,n]:w){Board b=decode(idx,d);unsigned short F[D*D]{};for(int i=0;i<D;i++){Perm row=b[i];sort(row.begin(),row.end());assert(row==d.L[i]);for(int j=0;j<D;j++)F[b[i][j]]|=1<<j;}for(int J=1;J<=M;J++)if(__builtin_popcount(J)>1){int c=0;for(int a=0;a<d.m;a++)c+=(F[a]&J)==J;assert(c<=D-__builtin_popcount(J));}set<Key> leaves;for(int j=0;j<D;j++){Key leaf=0;for(int i=0;i<D;i++)leaf|=1ULL<<b[i][j];if(__builtin_popcountll(leaf)==D)leaves.insert(leaf);}for(Key leaf:leaves){array<int,D>t{};int i=0;for(int a=0;a<d.m;a++)if(leaf>>a&1)t[i++]=d.type[a];assert(i==D);sort(t.begin(),t.end());Key key=0;for(int z:t)key=(key<<D)|z;counts[key]+=n;}}for(auto[key,n]:counts)assert(n<=(__int128_t)den*capacity(key,d));}
Weights greedy(const Data&d,const map<Pat,Id>&seen,int seed,int trials){map<Key,int> ids;vector<int>cap;vector<vector<pair<int,int>>>rows;vector<Id>board;for(auto&[p,idx]:seen){map<int,int>row;for(auto key:p.ks)if(key){if(!ids.count(key)){int z=ids.size();ids[key]=z;cap.push_back(capacity(key,d));}row[ids[key]]++;}if(row.empty())return {{idx,TARGET}};rows.emplace_back(row.begin(),row.end());board.push_back(idx);}mt19937 rng(seed);Weights bestw;int besttotal=0;for(int tr=0;tr<trials;tr++){vector<int>c=cap;Weights w;int total=0;while(total<TARGET){int best=-1,bw=0;uint64_t bestval=0;for(int j=0;j<(int)rows.size();j++){int maxw=TARGET;for(auto[k,m]:rows[j])maxw=min(maxw,c[k]/m);if(maxw==0)continue;uint64_t val=uint64_t(maxw)*(1000+(tr?rng()%(tr<10?201:1001):0));if(val>bestval){bestval=val;best=j;bw=maxw;}}if(best<0)break;int z=min(bw,TARGET-total);w.emplace_back(board[best],z);total+=z;for(auto[k,m]:rows[best])c[k]-=m*z;}if(total>=TARGET)return w;if(total>besttotal){besttotal=total;bestw=w;}}return bestw;}
// Floating-point simplex is ONLY a witness generator. Acceptance uses exact
// integer capacity inequalities and verify(), not simplex's claimed optimum.
pair<int64_t,Weights> fractional(const Data&d,const map<Pat,Id>&seen){
 map<Key,int> ids;vector<int> cap;vector<vector<pair<int,int>>> rows;vector<Id> board;
 for(auto&[p,id]:seen){map<int,int>r;for(Key key:p.ks)if(key){if(!ids.count(key)){int z=ids.size();ids[key]=z;cap.push_back(capacity(key,d));}r[ids[key]]++;}if(r.empty())return {1,{{id,TARGET}}};rows.emplace_back(r.begin(),r.end());board.push_back(id);}
 int m=cap.size(),n=rows.size();if(!m||!n)return {0,{}};vector<vector<double>>a(m+1,vector<double>(n+1));vector<int>B(m),N(n);iota(B.begin(),B.end(),n);iota(N.begin(),N.end(),0);for(int i=0;i<m;i++)a[i][n]=cap[i];for(int j=0;j<n;j++){for(auto[k,r]:rows[j])a[k][j]=r;a[m][j]=-1;}
 constexpr double EPS=1e-8;
 auto pivot=[&](int r,int s){double inv=1/a[r][s];for(int i=0;i<=m;i++)if(i!=r){double v=a[i][s]*inv;if(v!=0){for(int j=0;j<=n;j++)if(j!=s)a[i][j]-=a[r][j]*v;}a[i][s]=-v;}for(int j=0;j<=n;j++)if(j!=s)a[r][j]*=inv;a[r][s]=inv;swap(B[r],N[s]);};
 auto exact=[&](int64_t den,vector<pair<int,int64_t>> nums)->pair<int64_t,Weights>{if(den<=0||den>1000000000)return {0,{}};vector<__int128_t>used(m);__int128_t sum=0;Weights w;for(auto[j,z]:nums){if(z<0)return {0,{}};if(!z)continue;sum+=z;for(auto[k,r]:rows[j])used[k]+=(__int128_t)z*r;w.emplace_back(board[j],z);}if(sum<TARGET*den)return {0,{}};for(int i=0;i<m;i++)if(used[i]>(__int128_t)den*cap[i])return {0,{}};return {den,w};};
 auto extract=[&]()->pair<int64_t,Weights>{vector<pair<int,double>>x;for(int i=0;i<m;i++)if(B[i]<n&&a[i][n]>EPS){if(!isfinite(a[i][n])||a[i][n]>20000000)return {0,{}};x.emplace_back(B[i],a[i][n]);}vector<pair<int,int64_t>>nums;for(auto[j,v]:x)nums.emplace_back(j,int64_t(floor(v+1e-7)));auto q=exact(1,nums);if(q.first)return q;
 // A genuine rational vertex often has a small common denominator. For
 // larger ones reconstruct the individual continued fractions, then LCM.
 for(int64_t den=2;den<=128;den++){nums.clear();for(auto[j,v]:x)nums.emplace_back(j,llround(v*den));q=exact(den,nums);if(q.first)return q;}
 int64_t den=1;vector<tuple<int,int64_t,int64_t>>parts;for(auto[j,v]:x){int64_t p0=0,p1=1,q0=1,q1=0,p=0,t=0;double y=v;bool ok=false;for(int k=0;k<32;k++){if(!isfinite(y)||y>1000000000)return {0,{}};int64_t z=int64_t(floor(y));if((__int128_t)z*p1+p0>1000000000000LL||(__int128_t)z*q1+q0>1000000)break;p=p0+z*p1;t=q0+z*q1;if(t<=0||t>1000000||p>1000000000000LL)break;if(abs(v-double(p)/t)<1e-7){ok=true;break;}double rem=y-z;if(rem<1e-15)break;y=1/rem;p0=p1;p1=p;q0=q1;q1=t;}if(!ok)return {0,{}};int64_t g=gcd(den,t);if(den/g>1000000000/t)return {0,{}};den=den/g*t;parts.emplace_back(j,p,t);}nums.clear();for(auto[j,p,t]:parts)nums.emplace_back(j,p*(den/t));return exact(den,nums);};
 for(int it=0;it<20000;it++){int s=-1;for(int j=0;j<n;j++)if(a[m][j]<-EPS&&(s<0||a[m][j]<a[m][s]-EPS||(abs(a[m][j]-a[m][s])<=EPS&&N[j]<N[s])))s=j;if(s<0)return extract();int r=-1;for(int i=0;i<m;i++)if(a[i][s]>EPS){if(r<0||a[i][n]/a[i][s]<a[r][n]/a[r][s]-EPS||(abs(a[i][n]/a[i][s]-a[r][n]/a[r][s])<=EPS&&B[i]<B[r]))r=i;}if(r<0)return {0,{}};pivot(r,s);if(a[m][n]>=TARGET+m+1){auto z=extract();if(z.first)return z;}}
 return {0,{}};
}

// If P=D-1, every SDR set avoiding all shared even-multiplicity
// colours can be a sole full column: remove its SDR, then use D-1
// remaining pairs in separate columns. The pair-label lemma gives safety.
// Count distinct such leaves, not their SDRs, by row-mask matching DP.
bool onefull(const Data&d){if(d.npairs!=D-1)return false;array<int,D> priv{};vector<int> odd;for(int c=0;c<d.m;c++){int r=__builtin_popcount(d.type[c]);if(r==1)priv[__builtin_ctz(d.type[c])]++;else if(r&1)odd.push_back(d.type[c]);}array<int,1<<D> product{};for(int mask=0;mask<=M;mask++){int x=1;for(int i=0;i<D;i++)if(!(mask>>i&1))x*=priv[i];product[mask]=x;}
 int64_t total=product[0];if(total>=TARGET)return true;int q=odd.size();vector<array<unsigned char,1<<D>> reach(1<<q);reach[0][0]=1;for(int S=1;S<(1<<q);S++){int j=__builtin_ctz(S),T=S&(S-1);for(int mask=0;mask<=M;mask++)if(reach[T][mask])for(int z=odd[j]&~mask;z;z&=z-1)reach[S][mask|(z&-z)]=1;for(int mask=0;mask<=M;mask++)if(reach[S][mask])total+=product[mask];if(total>=TARGET)return true;}return false;}
// Acyclic incidence profiles have unique SDRs. For D>=8, sparse Hall
// repair handles every board without a common colour; any forest with a
// common colour has no other shared colour and is handled separately by
// the cactus theorem. We can also apply the arbitrary-order cactus proof.
bool cactus(const Data&d){vector<vector<pair<int,int>>> adj(D+d.m);int E=0;for(auto[i,c]:d.occ){adj[i].push_back({D+c,E});adj[D+c].push_back({i,E++});}vector<int> disc(adj.size()),low(adj.size()),stack;int tick=0;bool ok=true;auto dfs=[&](auto&&self,int u,int pe)->void{disc[u]=low[u]=++tick;for(auto[v,e]:adj[u])if(e!=pe){if(!disc[v]){stack.push_back(e);self(self,v,e);low[u]=min(low[u],low[v]);if(low[v]>=disc[u]){int k=0;set<int> vertices;while(true){int f=stack.back();stack.pop_back();auto[i,c]=d.occ[f];vertices.insert(i);vertices.insert(D+c);k++;if(f==e)break;}if(k>1&&k!=(int)vertices.size())ok=false;}}else if(disc[v]<disc[u]){stack.push_back(e);low[u]=min(low[u],disc[v]);}}};for(int u=0;u<(int)adj.size();u++)if(!disc[u])dfs(dfs,u,-1);return ok;}
// The only remaining star profile is settled analytically: its incidence
// graph is a tree and each shared colour has multiplicity two, with all
// six shared colours in the central row. No multi-label Hall obstruction
// is possible. Full sets have unique SDRs, so independent rows suffice.
int main(int argc,char**argv){auto profiles=generate_profiles();assert(profiles.size()==600931);if(argc>1&&string(argv[1])=="count"){cout<<profiles.size()<<"\n";for(auto k:profiles)cout<<k<<"\n";return 0;}int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):profiles.size();assert(0<=lo&&lo<=hi&&hi<=(int)profiles.size());vector<int>status(hi-lo),support(hi-lo),totals(hi-lo);
#pragma omp parallel for schedule(dynamic,8)
for(int i=lo;i<hi;i++){Key key=profiles[i];if(i%10000==0){
#pragma omp critical
{cerr<<"at "<<i<<"\n";}
}Data d(key);if(onefull(d)){status[i-lo]=4;continue;}if(cactus(d)){status[i-lo]=2;continue;}bool heavy=(key==1108169224319ULL);int samples=heavy?8000:300;auto seen=generate(d,samples,i+18);auto w=greedy(d,seen,i,4);int total=0;for(auto[idx,n]:w)total+=n;if(total<TARGET){auto z=fractional(d,seen);if(z.first){verify(d,z.second,z.first);status[i-lo]=3;support[i-lo]=z.second.size();continue;}seen=generate(d,heavy?40000:2000,i+12345);w=greedy(d,seen,i+54321,heavy?100:20);total=0;for(auto[idx,n]:w)total+=n;}if(total<TARGET){auto z=fractional(d,seen);if(z.first){verify(d,z.second,z.first);status[i-lo]=3;support[i-lo]=z.second.size();continue;}status[i-lo]=0;totals[i-lo]=total;continue;}verify(d,w,1);status[i-lo]=1;support[i-lo]=w.size();}
int count[5]{},sup=0;for(int i=lo;i<hi;i++){count[status[i-lo]]++;sup+=support[i-lo];if(!status[i-lo])cout<<"unresolved "<<i<<' '<<profiles[i]<<' '<<totals[i-lo]<<'\n';}cout<<"profiles "<<profiles.size()<<" range "<<lo<<' '<<hi<<" greedy "<<count[1]<<" fractional "<<count[3]<<" analytic-cactus "<<count[2]<<" analytic-onefull "<<count[4]<<" failed "<<count[0]<<" weighted support "<<sup<<'\n';return count[0]!=0;}
