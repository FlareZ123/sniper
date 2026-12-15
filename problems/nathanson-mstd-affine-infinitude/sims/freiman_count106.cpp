#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <set>
#include <map>
#include <limits>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
constexpr int P=65521,N=10,M=7,S=55,D=100;
using Vec=array<uint16_t,M>;
struct State {array<Vec,N> x{};};
struct Key {uint64_t hi=0,lo=0;bool operator<(const Key&b)const{return hi<b.hi||(hi==b.hi&&lo<b.lo);}bool operator==(const Key&b)const{return hi==b.hi&&lo==b.lo;}};
struct Rel {int p,q;};
struct Entry {Key key;int rel;bool operator<(const Entry&b)const{return key<b.key;}};
struct DSU {array<uint8_t,D> p;int count;explicit DSU(int n):count(n){iota(p.begin(),p.end(),0);}int root(int a){while(a!=p[a]){p[a]=p[p[a]];a=p[a];}return a;}void merge(int a,int b){a=root(a);b=root(b);if(a!=b){p[a]=b;--count;}}};
using K2=array<uint32_t,7>;
struct Hash2 {size_t operator()(const K2&k)const noexcept {uint64_t h=0x9e3779b97f4a7c15ULL;for(uint32_t x:k){h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
struct Search {
 unordered_set<K2,Hash2> seen2;set<vector<int>> solutions;map<int,int> diameters;uint64_t checked2=0,all2=0,terminal2=0,examined2=0,collapse2=0;
 int n,ns;vector<pair<int,int>> pairs;int index[N][N]{};vector<Rel> rels;array<uint16_t,P> inv{};uint64_t groups=0,terminal_groups=0,terminal_examined=0,children=0,duplicates=0,collapsed=0;
 Search(int n_):n(n_){for(int i=0;i<n;i++)for(int j=i;j<n;j++){index[i][j]=index[j][i]=pairs.size();pairs.push_back({i,j});}ns=pairs.size();for(int p=0;p<ns;p++)for(int q=p+1;q<ns;q++){auto [i,j]=pairs[p];auto [k,l]=pairs[q];if(i==k||i==l||j==k||j==l||(i==j&&k==l))continue;rels.push_back({p,q});}inv[1]=1;for(int a=2;a<P;a++)inv[a]=P-(uint64_t(P/a)*inv[P%a])%P;}
 static int sub(int a,int b){int x=a-b;return x<0?x+P:x;}
 static int add(int a,int b){int x=a+b;return x>=P?x-P:x;}
 static Key pack(const Vec&v,int d){Key k;for(int j=0;j<min(4,d);j++)k.lo|=uint64_t(v[j])<<(16*j);for(int j=4;j<d;j++)k.hi|=uint64_t(v[j])<<(16*(j-4));return k;}
 static Vec unpack(Key k,int d){Vec v{};for(int j=0;j<min(4,d);j++)v[j]=k.lo>>(16*j);for(int j=4;j<d;j++)v[j]=k.hi>>(16*(j-4));return v;}
 Key direction(Vec a,Vec b,int d){Vec v{};int pivot=-1;for(int j=0;j<d;j++){v[j]=sub(a[j],b[j]);if(v[j]&&pivot<0)pivot=j;}if(pivot<0)return {};int u=inv[v[pivot]];for(int j=pivot;j<d;j++)v[j]=uint64_t(v[j])*u%P;return pack(v,d);}
 template<int L> static int classes(const array<Key,L>&keys,array<uint8_t,L>&cl,int len){array<int,L> ord{};iota(ord.begin(),ord.begin()+len,0);sort(ord.begin(),ord.begin()+len,[&](int a,int b){return keys[a]<keys[b];});int c=0;for(int a=0;a<len;a++){if(a&&!(keys[ord[a]]==keys[ord[a-1]]))++c;cl[ord[a]]=c;}return c+1;}
 // Canonical equality-partition key under permutations of the three seed pairs,
 // swapping their endpoints, and permuting the other n-6 vertices.
 // Refinement is only an optimization: tied groups are exhaustively permuted.
 string canonical(const array<uint8_t,S>&c,int sc){array<int,S> size{},diag{};for(int p=0;p<ns;p++){size[c[p]]++;diag[c[p]]+=pairs[p].first==pairs[p].second;}
  array<int,N> col{},nc{},ord{};for(int i=6;i<n;i++)col[i]=1;int old=2;
  for(int step=0;step<n;step++){
   array<vector<int>,S> sigc;for(int p=0;p<ns;p++){auto[i,j]=pairs[p];int a=col[i],b=col[j];if(a>b)swap(a,b);sigc[c[p]].push_back(2*(N*a+b)+(i==j));}for(int k=0;k<sc;k++)sort(sigc[k].begin(),sigc[k].end());
   array<int,S> oc{},cc{};iota(oc.begin(),oc.begin()+sc,0);sort(oc.begin(),oc.begin()+sc,[&](int a,int b){return sigc[a]<sigc[b];});int t=0;for(int q=0;q<sc;q++){if(q&&sigc[oc[q]]!=sigc[oc[q-1]])t++;cc[oc[q]]=t;}
   array<array<int,N+4>,N> sig{};for(int i=0;i<n;i++){sig[i][0]=col[i];sig[i][1]=i<6?col[i^1]:N;sig[i][2]=cc[c[index[i][i]]];sig[i][3]=i<6?cc[c[index[i][i^1]]]:S;for(int j=0;j<n;j++)sig[i][4+j]=S*col[j]+cc[c[index[i][j]]];sort(sig[i].begin()+4,sig[i].begin()+4+n);}
   iota(ord.begin(),ord.begin()+n,0);sort(ord.begin(),ord.begin()+n,[&](int a,int b){return sig[a]<sig[b];});int k=0;for(int q=0;q<n;q++){if(q&&sig[ord[q]]!=sig[ord[q-1]])k++;nc[ord[q]]=k;}col=nc;if(k+1==old)break;old=k+1;
  }
  array<pair<int,int>,3> paircol{};for(int i=0;i<3;i++){int a=col[2*i],b=col[2*i+1];paircol[i]={min(a,b),max(a,b)};}
  array<int,3> pp={0,1,2};array<int,N> perm{};vector<int> ex(n-6);iota(ex.begin(),ex.end(),6);string best;
  do{if(paircol[pp[0]]>paircol[pp[1]]||paircol[pp[1]]>paircol[pp[2]])continue;
   for(int f=0;f<8;f++){bool ok=true;for(int j=0;j<3;j++){int a=2*pp[j]+((f>>j)&1),b=a^1;if(col[a]>col[b]){ok=false;break;}perm[2*j]=a;perm[2*j+1]=b;}if(!ok)continue;
    iota(ex.begin(),ex.end(),6);do{bool ordered=true;for(int j=1;j<n-6;j++)if(col[ex[j-1]]>col[ex[j]]){ordered=false;break;}if(!ordered)continue;for(int j=6;j<n;j++)perm[j]=ex[j-6];
     array<int,S> map;map.fill(-1);int next=0;string code;code.resize(ns);int p=0;for(int i=0;i<n;i++)for(int j=i;j<n;j++){int z=c[index[perm[i]][perm[j]]];if(map[z]<0)map[z]=next++;code[p++]=char(map[z]);}if(best.empty()||code<best)best=move(code);
    }while(next_permutation(ex.begin(),ex.end()));
   }
  }while(next_permutation(pp.begin(),pp.end()));
  assert(!best.empty());return best;
 }
 // Exact canonical GL(2,p) key on the centered seed pairs and extras.
 // Each trial chooses an ordered basis from the six seed points, or one
 // seed and one extra if the seed vectors have rank one.  A matched key
 // exhibits an invertible linear map and a seed-preserving relabelling.
 static int mul(int a,int b){return uint64_t(a)*b%P;}
 static int det(const Vec&a,const Vec&b){return sub(mul(a[0],b[1]),mul(a[1],b[0]));}
 K2 canon2(const State&st){K2 best;best.fill(UINT32_MAX);bool rank2=false;for(int a=0;a<6;a+=2)for(int b=a+2;b<6;b+=2)rank2|=det(st.x[a],st.x[b])!=0;
  for(int a=0;a<6;a++)for(int b=rank2?0:6;b<(rank2?6:n);b++){
   int z=det(st.x[a],st.x[b]);if(!z)continue;int iv=inv[z];K2 k{};int p=0;
   for(int i=0;i<6;i+=2){int x=mul(det(st.x[i],st.x[b]),iv),y=mul(det(st.x[a],st.x[i]),iv);uint32_t t=(uint32_t(x)<<16)|y,u=(uint32_t(x?P-x:0)<<16)|(y?P-y:0);k[p++]=min(t,u);}
   for(int i=6;i<n;i++){int x=mul(det(st.x[i],st.x[b]),iv),y=mul(det(st.x[a],st.x[i]),iv);k[p++]=(uint32_t(x)<<16)|y;}
   sort(k.begin(),k.begin()+3);sort(k.begin()+3,k.begin()+n-3);if(k<best)best=k;
  }assert(best[0]!=UINT32_MAX);return best;
 }
 // Recover a primitive integer representative from the 1D Freiman pattern.
 // Independent rows chosen mod p are independent over Q by Hadamard.
 static long long determinant(vector<vector<long long>> a){int r=a.size();long long prev=1,sgn=1;for(int k=0;k<r-1;k++){int i=k;while(i<r&&!a[i][k])i++;if(i==r)return 0;if(i!=k){swap(a[i],a[k]);sgn=-sgn;}long long pv=a[k][k];for(int i=k+1;i<r;i++){for(int j=k+1;j<r;j++){long long x=a[i][j]*pv-a[i][k]*a[k][j];assert(x%prev==0);a[i][j]=x/prev;}a[i][k]=0;}prev=pv;}return sgn*a[r-1][r-1];}
 void record1(const State&st){
  vector<pair<int,int>> ss;for(int i=0;i<ns;i++){auto[a,b]=pairs[i];ss.push_back({add(st.x[a][0],st.x[b][0]),i});}sort(ss.begin(),ss.end());
  vector<vector<long long>> rows;array<array<int,N>,N> echelon{};array<bool,N> used{};
  for(int k=1;k<ns;k++){if(ss[k].first!=ss[k-1].first)continue;auto[a,b]=pairs[ss[k].second];auto[c,d]=pairs[ss[k-1].second];array<int,N> raw{};raw[a]++;raw[b]++;raw[c]--;raw[d]--;array<int,N> r{};for(int j=1;j<n;j++)r[j]=(raw[j]+P)%P;
   int piv=0;for(int j=1;j<n;j++){if(!r[j])continue;if(used[j]){int z=r[j];for(int l=j;l<n;l++)r[l]=sub(r[l],mul(z,echelon[j][l]));}else{piv=j;break;}}
   if(piv){int z=inv[r[piv]];for(int j=piv;j<n;j++)echelon[piv][j]=mul(r[j],z);used[piv]=true;vector<long long> q;for(int j=1;j<n;j++)q.push_back(raw[j]);rows.push_back(q);}
  }assert((int)rows.size()==n-2);
  vector<int> x={0};for(int c=0;c<n-1;c++){vector<vector<long long>> a;for(auto&r:rows){vector<long long> b;for(int j=0;j<n-1;j++)if(j!=c)b.push_back(r[j]);a.push_back(b);}long long z=determinant(a);x.push_back((c%2?-1:1)*z);}
  // Check all pair equalities and actual MSTD in integers, not merely mod p.
  for(auto[a,b]:pairs)for(auto[c,d]:pairs)assert((x[a]+x[b]==x[c]+x[d])==(add(st.x[a][0],st.x[b][0])==add(st.x[c][0],st.x[d][0])));
  sort(x.begin(),x.end());assert(adjacent_find(x.begin(),x.end())==x.end());int m=x.front(),g=0;for(int&a:x){a-=m;g=gcd(g,a);}for(int&a:x)a/=g;vector<int> y=x;reverse(y.begin(),y.end());for(int&a:y)a=x.back()-a;x=min(x,y);
  set<int> sums,diffs;for(int a:x)for(int b:x){sums.insert(a+b);diffs.insert(a-b);}assert(sums.size()>diffs.size());
  if(solutions.insert(x).second){cout<<"CLASS n="<<n<<" span="<<x.back()<<" S="<<sums.size()<<" D="<<diffs.size()<<" A=";for(int a:x)cout<<a<<",";cout<<endl;diameters[x.back()]++;}
 }
 void terminal(const State&st){checked2++;array<int,S> sl{};array<int,D> dl{};array<Vec,S> sv{};array<Key,S> sk{};array<Key,D> dk{};array<uint8_t,S> scs{};array<uint8_t,D> dcs{};
  for(int i=0;i<ns;i++){auto[a,b]=pairs[i];sv[i][0]=add(st.x[a][0],st.x[b][0]);sv[i][1]=add(st.x[a][1],st.x[b][1]);sk[i]=pack(sv[i],2);}
  for(int i=0;i<n;i++)for(int j=0;j<n;j++){Vec z{};z[0]=sub(st.x[i][0],st.x[j][0]);z[1]=sub(st.x[i][1],st.x[j][1]);dk[i*n+j]=pack(z,2);}
  int sc=classes<S>(sk,scs,ns),dc=classes<D>(dk,dcs,n*n);assert(sc<=dc);
  // Directions in dimension two are represented by slope or the vertical sentinel.
  vector<pair<uint16_t,int>> es;es.reserve(rels.size()+n*n/2);auto dir=[&](const Vec&a,const Vec&b){int x=sub(a[0],b[0]),y=sub(a[1],b[1]);assert(x||y);return uint16_t(x?mul(y,inv[x]):P);};
  for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)es.push_back({dir(st.x[i],st.x[j]),-1});for(int r=0;r<(int)rels.size();r++){auto[a,b]=rels[r];if(scs[a]!=scs[b])es.push_back({dir(sv[a],sv[b]),r});}sort(es.begin(),es.end());
  for(int a=0,b;a<(int)es.size();a=b){b=a+1;while(b<(int)es.size()&&es[b].first==es[a].first)b++;terminal2++;if(es[a].second<0){collapse2++;continue;}if(4*(b-a)<=dc-sc)continue;examined2++;
   DSU su(sc),di(dc);for(int e=a;e<b;e++){auto[p,q]=rels[es[e].second];su.merge(scs[p],scs[q]);auto[i,j]=pairs[p];auto[k,l]=pairs[q];di.merge(dcs[i*n+k],dcs[l*n+j]);di.merge(dcs[k*n+i],dcs[j*n+l]);di.merge(dcs[i*n+l],dcs[k*n+j]);di.merge(dcs[l*n+i],dcs[j*n+k]);}
   if(su.count<=di.count)continue;State next{};int z=es[a].first;for(int i=0;i<n;i++)next.x[i][0]=z==P?st.x[i][0]:sub(st.x[i][1],mul(z,st.x[i][0]));record1(next);
  }
 }
 void report(const State&st,int d,const array<uint8_t,S>&cl,int sc,int dc){cout<<"MSTD n="<<n<<" dim="<<d<<" S="<<sc<<" D="<<dc<<"\n";for(int i=0;i<n;i++){for(int j=0;j<d;j++)cout<<st.x[i][j]<<' ';cout<<'\n';}cout<<"partition ";for(int i=0;i<ns;i++)cout<<int(cl[i])<<' ';cout<<endl;}
 void process(const State&st,int d,vector<State>&out,unordered_set<string>&seen){
  array<Vec,S> sv{};array<Key,S> sk{};array<Key,D> dk{};array<uint8_t,S> sl{};array<uint8_t,D> dl{};
  for(int p=0;p<ns;p++){auto[i,j]=pairs[p];for(int k=0;k<d;k++)sv[p][k]=add(st.x[i][k],st.x[j][k]);sk[p]=pack(sv[p],d);}
  for(int i=0;i<n;i++)for(int j=0;j<n;j++){Vec z{};for(int k=0;k<d;k++)z[k]=sub(st.x[i][k],st.x[j][k]);dk[i*n+j]=pack(z,d);}
  int sc=classes<S>(sk,sl,ns),dc=classes<D>(dk,dl,n*n);if(sc>dc){report(st,d,sl,sc,dc);exit(2);}if(d<=2)return;
  vector<Entry> es;es.reserve(rels.size()+n*n/2);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){Key k=direction(st.x[i],st.x[j],d);assert(!(k==Key{}));es.push_back({k,-1});}for(int r=0;r<(int)rels.size();r++){auto[p,q]=rels[r];if(sl[p]==sl[q])continue;Key k=direction(sv[p],sv[q],d);assert(!(k==Key{}));es.push_back({k,r});}sort(es.begin(),es.end());
  for(int a=0,b;a<(int)es.size();a=b){b=a+1;while(b<(int)es.size()&&es[b].key==es[a].key)b++;groups++;bool bad=false;for(int i=a;i<b;i++)if(es[i].rel<0){bad=true;break;}if(bad){collapsed++;continue;}
   if(d==3){all2++;Vec v=unpack(es[a].key,d);int k=0;while(!v[k])k++;assert(v[k]==1);State next{};for(int i=0;i<n;i++){int t=0;for(int j=0;j<d;j++)if(j!=k)next.x[i][t++]=sub(st.x[i][j],uint64_t(st.x[i][k])*v[j]%P);}if(seen2.insert(canon2(next)).second)terminal(next);else duplicates++;continue;}
   DSU su(sc),di(dc);for(int e=a;e<b;e++){auto[p,q]=rels[es[e].rel];su.merge(sl[p],sl[q]);auto[i,j]=pairs[p];auto[k,l]=pairs[q];di.merge(dl[i*n+k],dl[l*n+j]);di.merge(dl[k*n+i],dl[j*n+l]);di.merge(dl[i*n+l],dl[k*n+j]);di.merge(dl[l*n+i],dl[j*n+k]);}
   if(d==3&&su.count<=di.count)continue;
   array<uint8_t,S> cl{};array<int,S> ren;ren.fill(-1);int cur=0;for(int p=0;p<ns;p++){int r=su.root(sl[p]);if(ren[r]<0)ren[r]=cur++;cl[p]=ren[r];}assert(cur==su.count);
   if(d>3&&su.count<=di.count){string code=canonical(cl,cur);if(!seen.insert(move(code)).second){duplicates++;continue;}}
   Vec v=unpack(es[a].key,d);int k=0;while(!v[k])k++;assert(v[k]==1);State next{};for(int i=0;i<n;i++){int t=0;for(int j=0;j<d;j++)if(j!=k){next.x[i][t++]=sub(st.x[i][j],uint64_t(st.x[i][k])*v[j]%P);}}
   if(su.count>di.count){report(next,d-1,cl,su.count,di.count);exit(2);}assert(d>3);out.push_back(next);children++;
  }
 }
 void run(){State seed;for(int i=0;i<6;i++)seed.x[i][i/2]=(i%2)?P-1:1;for(int i=6;i<n;i++)seed.x[i][i-3]=1;vector<State> now={seed};auto start=chrono::steady_clock::now();for(int d=n-3;d>=3;d--){vector<State> out;unordered_set<string> seen;groups=terminal_groups=terminal_examined=children=duplicates=collapsed=0;size_t i=0;for(auto&st:now){process(st,d,out,seen);i++;if(i%10000==0)cerr<<"progress n="<<n<<" d="<<d<<" states="<<i<<"/"<<now.size()<<" next="<<out.size()<<"\n";}
   cout<<"n="<<n<<" d="<<d<<" states="<<now.size()<<" next="<<out.size()<<" groups="<<groups<<" collapsed="<<collapsed<<" duplicates="<<duplicates<<" terminal="<<terminal_groups<<" examined="<<terminal_examined<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;now=move(out);
  }cout<<"COUNT n="<<n<<" dim2_allowed="<<all2<<" dim2_unique="<<checked2<<" terminal_groups="<<terminal2<<" collapse="<<collapse2<<" examined="<<examined2<<" total="<<solutions.size()<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;for(auto[d,c]:diameters)cout<<"DIAMETER "<<d<<" "<<c<<"\n";}
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):9;for(int i=2;i*i<=P;i++)assert(P%i);assert(n==9||n==10);Search(n).run();}
