// Exact rank-truncated enumeration of noncollinear MSTD Freiman patterns.
// Agent 106. Proof of modular faithfulness and exhaustive seed reduction is
// in the accompanying manuscript. All equality keys are exact, not hashes.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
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
struct Search {
 int n,ns;vector<pair<int,int>> pairs;int index[N][N]{};vector<Rel> rels;array<uint16_t,P> inv{};uint64_t groups=0,terminal_groups=0,terminal_examined=0,children=0,duplicates=0,collapsed=0;
 Search(int n_):n(n_){for(int i=0;i<n;i++)for(int j=i;j<n;j++){index[i][j]=index[j][i]=pairs.size();pairs.push_back({i,j});}ns=pairs.size();for(int p=0;p<ns;p++)for(int q=p+1;q<ns;q++){auto [i,j]=pairs[p];auto [k,l]=pairs[q];if(i==k||i==l||j==k||j==l||(i==j&&k==l))continue;rels.push_back({p,q});}inv[1]=1;for(int a=2;a<P;a++)inv[a]=P-(uint64_t(P/a)*inv[P%a])%P;}
 static int sub(int a,int b){int x=a-b;return x<0?x+P:x;}
 static int add(int a,int b){int x=a+b;return x>=P?x-P:x;}
 static Key pack(const Vec&v,int d){Key k;for(int j=0;j<min(4,d);j++)k.lo|=uint64_t(v[j])<<(16*j);for(int j=4;j<d;j++)k.hi|=uint64_t(v[j])<<(16*(j-4));return k;}
 static Vec unpack(Key k,int d){Vec v{};for(int j=0;j<min(4,d);j++)v[j]=k.lo>>(16*j);for(int j=4;j<d;j++)v[j]=k.hi>>(16*(j-4));return v;}
 Key direction(Vec a,Vec b,int d){Vec v{};int pivot=-1;for(int j=0;j<d;j++){v[j]=sub(a[j],b[j]);if(v[j]&&pivot<0)pivot=j;}if(pivot<0)return {};int u=inv[v[pivot]];for(int j=pivot;j<d;j++)v[j]=uint64_t(v[j])*u%P;return pack(v,d);}
 template<int L> static int classes(const array<Key,L>&keys,array<uint8_t,L>&cl,int len){array<int,L> ord{};iota(ord.begin(),ord.begin()+len,0);sort(ord.begin(),ord.begin()+len,[&](int a,int b){return keys[a]<keys[b];});int c=0;for(int a=0;a<len;a++){if(a&&!(keys[ord[a]]==keys[ord[a-1]]))++c;cl[ord[a]]=c;}return c+1;}
 // Canonical key under permutations of three seed pairs, their endpoints,
 // and the n-6 other vertices. Refinement is only an optimization: tied
 // groups are exhaustively permuted. Equal keys imply actual isomorphism.
 string canonical(const array<uint8_t,S>&c,int sc){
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
 void report(const State&st,int d,const array<uint8_t,S>&cl,int sc,int dc){cout<<"MSTD n="<<n<<" dim="<<d<<" S="<<sc<<" D="<<dc<<"\n";for(int i=0;i<n;i++){for(int j=0;j<d;j++)cout<<st.x[i][j]<<' ';cout<<'\n';}cout<<"partition ";for(int i=0;i<ns;i++)cout<<int(cl[i])<<' ';cout<<endl;}
 void process(const State&st,int d,vector<State>&out,unordered_set<string>&seen){
  array<Vec,S> sv{};array<Key,S> sk{};array<Key,D> dk{};array<uint8_t,S> sl{};array<uint8_t,D> dl{};
  for(int p=0;p<ns;p++){auto[i,j]=pairs[p];for(int k=0;k<d;k++)sv[p][k]=add(st.x[i][k],st.x[j][k]);sk[p]=pack(sv[p],d);}
  for(int i=0;i<n;i++)for(int j=0;j<n;j++){Vec z{};for(int k=0;k<d;k++)z[k]=sub(st.x[i][k],st.x[j][k]);dk[i*n+j]=pack(z,d);}
  int sc=classes<S>(sk,sl,ns),dc=classes<D>(dk,dl,n*n);if(sc>dc){report(st,d,sl,sc,dc);exit(2);}if(d<=2)return;
  vector<Entry> es;es.reserve(rels.size()+n*n/2);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){Key k=direction(st.x[i],st.x[j],d);assert(!(k==Key{}));es.push_back({k,-1});}for(int r=0;r<(int)rels.size();r++){auto[p,q]=rels[r];if(sl[p]==sl[q])continue;Key k=direction(sv[p],sv[q],d);assert(!(k==Key{}));es.push_back({k,r});}sort(es.begin(),es.end());
  for(int a=0,b;a<(int)es.size();a=b){b=a+1;while(b<(int)es.size()&&es[b].key==es[a].key)b++;groups++;bool bad=false;for(int i=a;i<b;i++)if(es[i].rel<0){bad=true;break;}if(bad){collapsed++;continue;}
   if(d==3){terminal_groups++;if(4*(b-a)<=dc-sc)continue;terminal_examined++;}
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
  }cout<<"NO MSTD noncollinear n="<<n<<endl;}
};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):9;assert(n==9||n==10);for(int i=2;i*i<=P;i++)assert(P%i!=0);Search(n).run();}
