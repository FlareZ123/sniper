#include <bits/stdc++.h>
using namespace std;
#ifndef WIDTH
#define WIDTH 5
#endif
#ifndef NUMERATOR
#define NUMERATOR 6
#endif
#ifndef DENOMINATOR
#define DENOMINATOR 5
#endif
constexpr int W=WIDTH,NUM=NUMERATOR,DEN=DENOMINATOR,T=1<<(W-1),INF=127;
constexpr int ns(int w){int s=1,p=1;for(int k=1;k<=w;k++){p*=w+1-k;s+=p;}return s;}
constexpr int S=ns(W);
struct State{array<int,W> pos;int mask,len;};
vector<State> st;
map<array<int,W>,int> lookup;
void generate(vector<int>&a,int mask){State q; q.pos.fill(-1); q.mask=mask;q.len=a.size();for(int i=0;i<(int)a.size();i++)q.pos[a[i]]=i;lookup[q.pos]=st.size();st.push_back(q);for(int i=0;i<W;i++)if(!(mask>>i&1)){a.push_back(i);generate(a,mask|(1<<i));a.pop_back();}}
using P=array<int8_t,S>;
struct Sig{int nbits;array<uint32_t,S> oldsig,newsig;};
array<Sig,1<<W> sig;
array<array<bool,S>,T> good;
array<array<int,S>,4> trans;
int patt(int v,int sym){int y=0;for(int i=0;i<W-1;i++){int b=(v>>i)&1,j=i;if(sym&1){j=W-2-i;b^=1;}if(sym&2)b^=1;y|=b<<j;}return y;}
void prep(){vector<int>a;generate(a,0);assert(st.size()==S);for(int i=0;i<S;i++)for(int sym=0;sym<4;sym++){auto q=st[i];array<int,W> p;p.fill(-1);for(int v=0;v<W;v++)if(q.pos[v]>=0){int u=(sym&1)?W-1-v:v;p[u]=(sym&2)?q.len-1-q.pos[v]:q.pos[v];}trans[sym][i]=lookup.at(p);}for(int t=0;t<T;t++)for(int i=0;i<S;i++){auto&q=st[i];bool ok=true;for(int u=0;u<W-1;u++)if((q.mask>>u&3)==3)ok&=((q.pos[u]<q.pos[u+1])==((t>>u)&1));good[t][i]=ok;}
for(int h=0;h<1<<W;h++){auto&s=sig[h];vector<pair<int,int>> pairs;for(int u=0;u<W;u++)if(!(h>>u&1))for(int v=0;v<W;v++)if(h>>v&1)pairs.push_back({u,v});s.nbits=pairs.size();assert(s.nbits<24);for(int i=0;i<S;i++){auto&q=st[i];for(int j=0;j<s.nbits;j++){auto[u,v]=pairs[j];if(q.pos[u]>=0&&q.pos[v]>=0){if(q.pos[u]<q.pos[v])s.oldsig[i]|=1u<<j;else s.newsig[i]|=1u<<j;}}}}}
struct PH{P p;int t;};
int maxfinite(const P&p){int m=-100;for(int8_t x:p)if(x<INF)m=max(m,(int)x);return m;}
int minfinite(const P&p){return *min_element(p.begin(),p.end());}
PH canonical(P p,int t){P best;bool has=false;int bt=t;for(int sym=0;sym<4;sym++){int nt=patt(t,sym);if(has&&nt>bt)continue;P q;for(int i=0;i<S;i++)q[trans[sym][i]]=p[i];if(!has||nt<bt||(nt==bt&&q>best)){bt=nt;best=q;has=true;}}return {best,bt};}
bool dom(const P&a,const P&b){for(int i=0;i<S;i++)if(a[i]<b[i])return false;return true;}
struct PHash{size_t operator()(const P&p)const{uint64_t x=1469598103934665603ull;for(int8_t a:p)x=(x^(uint8_t)a)*1099511628211ull;return x;}};
using Set=array<unordered_set<P,PHash>,T>;
using Bucket=array<vector<P>,T>;
Bucket prune(Set &v){Bucket out;for(int t=0;t<T;t++){vector<pair<int,const P*>> a; a.reserve(v[t].size());for(auto&p:v[t]){int z=0;for(auto x:p)z+=x;a.push_back({z,&p});}sort(a.begin(),a.end(),[](auto&a,auto&b){return a.first>b.first;});for(auto &[z,ptr]:a){const auto&p=*ptr;bool ok=true;for(auto&q:out[t])if(dom(q,p)){ok=false;break;}if(ok)out[t].push_back(p);}}return out;}
void insert(Set&v,P p,int t,int floor){for(auto&x:p)if(x<floor)x=floor;auto a=canonical(p,t);v[a.t].insert(a.p);}
int count(const Bucket &b){int z=0;for(auto&a:b)z+=a.size();return z;}
int count(const Set &b){int z=0;for(auto&a:b)z+=a.size();return z;}
int maxmin(const Bucket &b){int z=-INF;for(auto&a:b)for(auto&p:a)z=max(z,minfinite(p));return z;}
void advance(const P&p,int t,Set&next,int costdiff,int floor){for(int h=0;h<1<<W;h++){auto&s=sig[h];int M=1<<s.nbits;vector<int8_t>B(M,INF);for(int i=0;i<S;i++)B[s.oldsig[i]]=min(B[s.oldsig[i]],p[i]);for(int j=0;j<s.nbits;j++)for(int q=0;q<M;q++)if(q>>j&1)B[q]=min(B[q],B[q^(1<<j)]);P tmp;for(int j=0;j<S;j++){int z=B[(M-1)^s.newsig[j]];assert(z<INF);int c=z+W-st[j].len-costdiff;assert(c<INF&&c>=-128);tmp[j]=max(c,floor);}for(int u=0;u<T;u++){P q=tmp;for(int i=0;i<S;i++)if(!good[u][i])q[i]=INF;auto a=canonical(q,u);next[a.t].insert(a.p);}}}
bool covers(const Bucket&a,const Bucket&b){for(int t=0;t<T;t++)for(auto&p:b[t]){bool ok=false;for(auto&q:a[t])if(dom(q,p)){ok=true;break;}if(!ok)return false;}return true;}
void dump(const Bucket&b,int n,ostream&f){f<<n<<" "<<count(b)<<"\n";for(int t=0;t<T;t++)for(auto&p:b[t]){f<<t<<" ";for(int8_t x:p)f<<(x==INF?'X':char('F'+x));f<<"\n";}}
int main(int argc,char**argv){prep();int lim=argc>1?atoi(argv[1]):50,floor=argc>2?atoi(argv[2]):-1;ofstream data;if(argc>3)data.open(argv[3]);if(data)data<<W<<" "<<NUM<<" "<<DEN<<" "<<floor<<" "<<S<<"\n";Set cand;for(int t=0;t<T;t++){P p;for(int i=0;i<S;i++)p[i]=good[t][i]?W-st[i].len-NUM/DEN:INF;insert(cand,p,t,floor);}Bucket b=prune(cand);array<Bucket,DEN> prev;array<bool,DEN> have{};for(int n=1;n<=lim;n++){cerr<<"n="<<n<<" maximal="<<count(b)<<" maxmin="<<maxmin(b)<<" buckets=";for(auto&v:b)cerr<<v.size()<<",";cerr<<"\n";if(data)dump(b,n,data);if(maxmin(b)>0){cerr<<"bound not certified\n";return 1;}int ph=n%DEN;if(have[ph]&&covers(prev[ph],b)){cerr<<"PERIODIC DOMINANCE PASS at n="<<n<<" phase "<<ph<<"\n";if(data)data<<"PASS "<<n<<" "<<n-DEN<<"\n";return 0;}prev[ph]=b;have[ph]=true;Set nx;int z=0,total=count(b);for(int t=0;t<T;t++)for(auto&p:b[t]){advance(p,t,nx,NUM*(n+1)/DEN-NUM*n/DEN,floor);z++;if(z%100==0)cerr<<"gen "<<z<<"/"<<total<<" candidates="<<count(nx)<<"\n";}cerr<<"pruning "<<count(nx)<<"\n";b=prune(nx);}return 2;}
