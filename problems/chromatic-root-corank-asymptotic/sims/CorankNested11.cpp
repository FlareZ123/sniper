// Exact two-layer connectivity norm, with arbitrary positive path lengths.
// Rank 9 driver and earlier-rank cross-check. Assertions must remain enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Big=boost::multiprecision::cpp_int;
using U=uint32_t;using W=uint64_t;
static constexpr int MAXV=16,MAXM=24,MAXP=7;
static int pop(U m){return __builtin_popcount(m);}static int low(U m){return __builtin_ctz(m);}
static Big ipow(Big a,int n){Big b=1;while(n-- >0)b*=a;return b;}
static int get(W a,int i){return (a>>(4*i))&15;}
static W singleton(int n){W a=0;for(int i=0;i<n;i++)a|=W(i)<<(4*i);return a;}
static W mergepart(W a,int i,int j,int n){int x=get(a,i),y=get(a,j);if(x==y)return a;if(x>y)swap(x,y);for(int k=0;k<n;k++)if(get(a,k)==y)a=(a&~(15ULL<<(4*k)))|(W(x)<<(4*k));return a;}
static W joinpart(W a,W b,int n){for(int i=0;i<n;i++)if(get(b,i)!=i)a=mergepart(a,i,get(b,i),n);return a;}
static bool refines(W fine,W coarse,int n){for(int i=0;i<n;i++)if(get(coarse,i)!=get(coarse,get(fine,i)))return false;return true;}
static void enum_parts(int p,int i,W a,vector<W>& out){if(i==p){out.push_back(a);return;}for(int j=0;j<=i;j++)if(j==i||get(a,j)==j)enum_parts(p,i+1,a|(W(j)<<(4*i)),out);}
static W embedpart(W a,U m,int p){int idx[MAXV],k=0;for(U u=m;u;u&=u-1)idx[k++]=low(u);W b=singleton(p);for(int j=0;j<k;j++)b=(b&~(15ULL<<(4*idx[j])))|(W(idx[get(a,j)])<<(4*idx[j]));return b;}
static W forgetpart(W a,int i,int p){int repr[MAXV];fill(repr,repr+MAXV,-1);W b=0;int pos=0;for(int j=0;j<p;j++)if(j!=i){int x=get(a,j);if(repr[x]<0)repr[x]=pos;b|=W(repr[x])<<(4*pos++);}return b;}
static bool closed(W a,int i,int p){for(int j=0;j<p;j++)if(j!=i&&get(a,j)==get(a,i))return false;return true;}
struct Tables{
 int p,B,C;vector<W> parts;unordered_map<W,int> id;vector<int> nidx;vector<pair<int,int>> pairs;vector<uint16_t> join;vector<vector<uint16_t>> embed,forget;vector<vector<uint8_t>> close;
 Tables(int p0):p(p0){enum_parts(p,0,0,parts);B=parts.size();for(int i=0;i<B;i++)id[parts[i]]=i;nidx.assign(B*B,-1);for(int a=0;a<B;a++)for(int b=0;b<B;b++)if(refines(parts[b],parts[a],p)){nidx[a*B+b]=pairs.size();pairs.emplace_back(a,b);}C=pairs.size();join.resize(B*B);for(int a=0;a<B;a++)for(int b=0;b<B;b++)join[a*B+b]=id.at(joinpart(parts[a],parts[b],p));}
};
static vector<Tables> tab;
static void init(){tab.reserve(MAXP+1);for(int p=0;p<=MAXP;p++)tab.emplace_back(p);for(int p=0;p<=MAXP;p++){auto& t=tab[p];t.embed.resize(1u<<p);for(U mask=0;mask<(1u<<p);mask++){auto& a=t.embed[mask];for(W x:tab[pop(mask)].parts)a.push_back(t.id.at(embedpart(x,mask,p)));}if(p){t.forget.resize(p);t.close.resize(p);for(int i=0;i<p;i++)for(W x:t.parts){t.forget[i].push_back(tab[p-1].id.at(forgetpart(x,i,p)));t.close[i].push_back(closed(x,i,p));}}}}
static U relative(U small,U big){U m=0;int j=0;for(U u=big;u;u&=u-1,j++)if(small&(1u<<low(u)))m|=1u<<j;return m;}
struct Factor{U scope;vector<pair<int,Big>> e;};
static Factor combine(const Factor& f,const Factor& g){U u=f.scope|g.scope;int p=pop(u);assert(p<=MAXP);auto& t=tab[p];auto& ft=tab[pop(f.scope)];auto& gt=tab[pop(g.scope)];auto& fe=t.embed[relative(f.scope,u)];auto& ge=t.embed[relative(g.scope,u)];vector<Big> dst(t.C);vector<pair<int,int>> left,right;for(auto& [idx,z]:f.e){auto [a,b]=ft.pairs[idx];left.emplace_back(fe[a],fe[b]);}for(auto& [idx,z]:g.e){auto [a,b]=gt.pairs[idx];right.emplace_back(ge[a],ge[b]);}
 for(size_t i=0;i<f.e.size();i++){auto [a,b]=left[i];auto& x=f.e[i].second;for(size_t j=0;j<g.e.size();j++){auto [c,d]=right[j];int n=t.nidx[t.join[a*t.B+c]*t.B+t.join[b*t.B+d]];assert(n>=0);dst[n]+=x*g.e[j].second;}}
 Factor h{u,{}};for(int i=0;i<t.C;i++)if(dst[i]!=0)h.e.emplace_back(i,move(dst[i]));return h;
}
static Factor forget(const Factor& f,int v,int N,int D){int p=pop(f.scope),i=pop(f.scope&((1u<<v)-1));auto& t=tab[p];auto& g=tab[p-1];vector<Big> dst(g.C);for(auto& [idx,z]:f.e){auto [a,b]=t.pairs[idx];int c=t.close[i][a],d=t.close[i][b];assert(!c||d);int scale=d?(c?N-D:D-N):D;int aa=t.forget[i][a],bb=t.forget[i][b];int n=g.nidx[aa*g.B+bb];assert(n>=0);dst[n]+=z*scale;}Factor h{f.scope^(1u<<v),{}};for(int j=0;j<g.C;j++)if(dst[j]!=0)h.e.emplace_back(j,move(dst[j]));return h;}
struct Edge{int u,v,l;};
// Independent dense exact scalar Mobius reference, also a safe width fallback.
static pair<Big,Big> dense(int n,const vector<Edge>& e,int N,int D){int m=e.size();assert(m<=MAXM);size_t sz=size_t(1)<<m;vector<Big> p(sz);vector<uint8_t> lengths(sz);Big den=1;int L=0;for(auto x:e)L+=x.l;den=ipow(N,L)*ipow(D,m);vector<Big> q(m+1);for(int j=0;j<=m;j++)q[j]=ipow(D-N,j)*ipow(D,m-j);for(U s=0;s<sz;s++){int par[MAXV];iota(par,par+n,0);auto find=[&](int i){while(i!=par[i])i=par[i];return i;};int nu=0;for(U w=s;w;w&=w-1){auto x=e[low(w)];int a=find(x.u),b=find(x.v);if(a==b)nu++;else par[a]=b;}p[s]=q[nu];if(s)lengths[s]=lengths[s&(s-1)]+e[low(s)].l;}
 for(U bit=1;bit<sz;bit<<=1)for(U s=0;s<sz;s++)if(s&bit)p[s]-=p[s^bit];vector<Big> w(L+1);for(int j=0;j<=L;j++)w[j]=ipow(D,j)*ipow(N,L-j);Big total=0;for(U s=0;s<sz;s++)total+=abs(p[s])*w[lengths[s]];return {total,den};}
static pair<Big,Big> norm(int n,const vector<Edge>& edges,int N,int D,int* width=nullptr){assert(n<=MAXV&&N>D&&D>0);vector<Factor> fs;map<pair<int,int>,vector<int>> groups;int L=0;for(auto e:edges){assert(e.u!=e.v&&e.l>0);if(e.u>e.v)swap(e.u,e.v);groups[{e.u,e.v}].push_back(e.l);L+=e.l;}U adj[MAXV]{};for(auto& [uv,ls]:groups){auto [u,v]=uv;adj[u]|=1u<<v;adj[v]|=1u<<u;Big a=1,b=1,c=1;for(int l:ls){Big x=ipow(N,l),y=ipow(D,l),z=(N-D)*ipow(D,l-1);a*=x;b*=x+y;c*=x+y+z;}auto& t=tab[2];int dis=t.id.at(singleton(2)),con=t.id.at(0);fs.push_back({(1u<<u)|(1u<<v),{{t.nidx[dis*t.B+dis],a},{t.nidx[con*t.B+dis],b-a},{t.nidx[con*t.B+con],c-b}}});}
 // Deterministic minimum-fill order on the original simple support.
 U live=(1u<<n)-1;vector<int> order;int mx=0;while(live){int v=-1,best=INT32_MAX;for(U u=live;u;u&=u-1){int i=low(u);U nb=adj[i]&live;int miss=0;for(U a=nb;a;a&=a-1)miss+=pop(nb&~adj[low(a)])-1;int key=miss*32+pop(nb);if(key<best){best=key;v=i;}}U nb=adj[v]&live;mx=max(mx,1+pop(nb));for(U a=nb;a;a&=a-1)adj[low(a)]|=nb^(1u<<low(a));live^=1u<<v;order.push_back(v);}if(width)*width=mx;if(mx>MAXP)return dense(n,edges,N,D);
 Big scalar=1;for(int v:order){vector<Factor> touching,keep;for(auto& f:fs){if(f.scope&(1u<<v))touching.push_back(move(f));else keep.push_back(move(f));}fs=move(keep);if(touching.empty()){scalar*=N-D;continue;}while(touching.size()>1){sort(touching.begin(),touching.end(),[](auto& a,auto& b){return make_pair(pop(a.scope),a.e.size())>make_pair(pop(b.scope),b.e.size());});Factor a=move(touching.back());touching.pop_back();Factor b=move(touching.back());touching.pop_back();touching.push_back(combine(a,b));}Factor f=forget(touching[0],v,N,D);if(!f.scope){assert(f.e.size()==1&&f.e[0].first==0);scalar*=f.e[0].second;}else fs.push_back(move(f));}assert(fs.empty());Big den=ipow(N,L)*ipow(N-D,n);assert(scalar>=den);return {scalar,den};}
using Mat=array<array<uint8_t,MAXV>,MAXV>;
struct Part{U c[MAXV];int n;};
static int vertices(const string& s){return s[0]-'A';}
static Mat decode(const string& s){Mat a{};int n=vertices(s),pos=1;assert(s.size()==size_t(1+n*(n-1)/2));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)a[i][j]=a[j][i]=s[pos++]-'0';return a;}
static vector<Edge> edgesof(const string& s){Mat a=decode(s);vector<Edge> e;for(int i=0;i<vertices(s);i++)for(int j=i+1;j<vertices(s);j++)for(int l=0;l<a[i][j];l++)e.push_back({i,j,l?2:1});return e;}
static string encode(const Mat& a,const Part& p,int n){string s(1+n*(n-1)/2,'0');s[0]=char('A'+n);int pos=1;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)s[pos++]=char('0'+a[low(p.c[i])][low(p.c[j])]);return s;}
static Part refine(const Mat& a,Part p){while(true){Part q;q.n=0;for(int z=0;z<p.n;z++){U c=p.c[z];if(!(c&(c-1))){q.c[q.n++]=c;continue;}int ids[MAXV],n=0;W sig[MAXV][MAXV]{};for(U b=c;b;b&=b-1){int i=low(b);ids[n++]=i;for(int t=0;t<p.n;t++)for(U u=p.c[t];u;u&=u-1){int m=a[i][low(u)];assert(m<=10);sig[i][t]+=1ULL<<(5*m);}}auto cmp=[&](int i,int j){for(int t=0;t<p.n;t++)if(sig[i][t]!=sig[j][t])return sig[i][t]<sig[j][t];return false;};sort(ids,ids+n,cmp);U cur=1u<<ids[0];for(int i=1;i<n;i++)if(cmp(ids[i-1],ids[i])){q.c[q.n++]=cur;cur=1u<<ids[i];}else cur|=1u<<ids[i];q.c[q.n++]=cur;}if(q.n==p.n)return q;p=q;}}
static void canonrec(const Mat& a,Part p,int n,string& best){p=refine(a,p);if(p.n==n){auto s=encode(a,p,n);if(best.empty()||s<best)best=move(s);return;}int ix=-1,sz=MAXV+1;for(int z=0;z<p.n;z++)if(pop(p.c[z])>1&&pop(p.c[z])<sz){ix=z;sz=pop(p.c[z]);}U seen=0;for(U b=p.c[ix];b;b&=b-1){int j=low(b);bool twin=false;for(U h=seen;h;h&=h-1){int k=low(h);bool same=true;for(int l=0;l<n;l++)if(l!=j&&l!=k&&a[j][l]!=a[k][l]){same=false;break;}if(same){twin=true;break;}}if(twin)continue;seen|=1u<<j;Part q=p;q.n++;for(int z=p.n-1;z>ix;z--)q.c[z+1]=p.c[z];q.c[ix]=1u<<j;q.c[ix+1]=p.c[ix]^(1u<<j);canonrec(a,q,n,best);}}
static string canon(const Mat& a,int n){U deg[2*MAXM+1]{};for(int i=0;i<n;i++){int d=0;for(int j=0;j<n;j++)d+=a[i][j];assert(d<=2*MAXM);deg[d]|=1u<<i;}Part p;p.n=0;for(U c:deg)if(c)p.c[p.n++]=c;string best;canonrec(a,p,n,best);return best;}
static void add(Mat& a,int u,int v,int d=1){assert(u!=v&&int(a[u][v])+d>=0);a[u][v]+=d;a[v][u]+=d;}
static void expand(const string& s,unordered_set<string>& out,int vmax){int n=vertices(s);Mat a=decode(s);vector<pair<int,int>> ps;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){if(a[i][j])ps.emplace_back(i,j);add(a,i,j);out.insert(canon(a,n));add(a,i,j,-1);}if(n+1<=vmax)for(auto [i,j]:ps){add(a,i,j,-1);add(a,i,n);add(a,j,n);for(int z=0;z<n;z++){add(a,n,z);out.insert(canon(a,n+1));add(a,n,z,-1);}if(n+2<=vmax){add(a,j,n,-1);add(a,j,n+1);add(a,n,n+1,2);out.insert(canon(a,n+2));add(a,n,n+1,-2);add(a,j,n+1,-1);add(a,j,n);}add(a,j,n,-1);add(a,i,n,-1);add(a,i,j);}if(n+2<=vmax)for(size_t p=0;p<ps.size();p++)for(size_t q=p;q<ps.size();q++){auto [i,j]=ps[p];auto [u,v]=ps[q];if(p==q&&a[i][j]<2)continue;add(a,i,j,-1);add(a,u,v,-1);add(a,i,n);add(a,j,n);add(a,u,n+1);add(a,v,n+1);add(a,n,n+1);out.insert(canon(a,n+2));add(a,n,n+1,-1);add(a,u,n+1,-1);add(a,v,n+1,-1);add(a,i,n,-1);add(a,j,n,-1);add(a,i,j);add(a,u,v);}}
static vector<string> generate(int k,int vmax,const string& prefix){vector<string> cores={"C3"};for(int t=3;t<=k;t++){int cap=min(vmax,2*t-2);vector<unordered_set<string>> local(omp_get_max_threads());auto start=chrono::steady_clock::now();
#pragma omp parallel for schedule(dynamic,32)
 for(size_t i=0;i<cores.size();i++)expand(cores[i],local[omp_get_thread_num()],cap);
 auto& all=local[0];for(size_t i=1;i<local.size();i++)all.merge(local[i]);cores.assign(all.begin(),all.end());sort(cores.begin(),cores.end());ofstream f(prefix+"cores"+to_string(t)+"-v"+to_string(vmax)+".txt");for(auto& s:cores)f<<s<<'\n';cerr<<"CORES "<<t<<" "<<cores.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;static const int counts[]={0,0,1,4,17,118,1198,17133,311757};if(t<=8&&cap==2*t-2)assert(cores.size()==size_t(counts[t]));}return cores;}
int main(int argc,char** argv){
 if(argc==7&&string(argv[1])=="--generate-shard"){
  ifstream f(argv[2]);vector<string> parents;string x;while(f>>x)parents.push_back(x);size_t first=stoull(argv[3]),last=stoull(argv[4]);int cap=stoi(argv[6]);assert(first<last&&last<=parents.size()&&cap<=MAXV);vector<unordered_set<string>> local(omp_get_max_threads());auto start=chrono::steady_clock::now();
#pragma omp parallel for schedule(dynamic,32)
  for(size_t i=first;i<last;i++)expand(parents[i],local[omp_get_thread_num()],cap);
  auto& all=local[0];for(size_t i=1;i<local.size();i++)all.merge(local[i]);vector<string> out(all.begin(),all.end());sort(out.begin(),out.end());ofstream fo(argv[5]);for(auto& z:out)fo<<z<<'\n';cerr<<"SHARD "<<first<<" "<<last<<" "<<out.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;
 }
 assert(argc>=6);int k=stoi(argv[1]),N=stoi(argv[2]),D=stoi(argv[3]),vmax=stoi(argv[4]);assert(3<=k&&k<=9&&vmax<=MAXV&&vmax>=2);string pre=argv[5];bool resume=false,cross=false;size_t first=0,last=SIZE_MAX;for(int i=6;i<argc;i++){string opt=argv[i];if(opt=="--resume")resume=true;else if(opt=="--cross")cross=true;else if(opt=="--start")first=stoull(argv[++i]);else if(opt=="--end")last=stoull(argv[++i]);else assert(false);}init();vector<string> cores;if(resume){ifstream f(pre+"cores"+to_string(k)+"-v"+to_string(vmax)+".txt");string s;while(f>>s)cores.push_back(s);}else cores=generate(k,vmax,pre);last=min(last,cores.size());assert(first<last);vector<uint8_t> status(cores.size()),width(cores.size());size_t done=0,passed=0,failed=0,theta=0;auto t0=chrono::steady_clock::now();
#pragma omp parallel for schedule(dynamic,32)
 for(size_t i=first;i<last;i++){int n=vertices(cores[i]),w=0;auto e=edgesof(cores[i]);assert(e.size()-n+1==size_t(k));if(n==2)status[i]=3;else{auto [a,b]=norm(n,e,N,D,&w);if(cross){auto [c,d]=dense(n,e,N,D);assert(a*d==b*c);}status[i]=a<2*b?1:2;width[i]=w;}
#pragma omp critical
 {done++;if(status[i]==1)passed++;else if(status[i]==2)failed++;else theta++;if(done%10000==0||done==last-first)cerr<<"PROGRESS "<<done<<"/"<<last-first<<" pass "<<passed<<" residual "<<failed<<" theta "<<theta<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;}}
 ofstream out(pre+"nested-residual"+to_string(k)+"-v"+to_string(vmax)+"-"+to_string(first)+"-"+to_string(last)+".txt");map<pair<int,int>,size_t> hist;for(size_t i=first;i<last;i++){if(status[i]==2)out<<i<<' '<<cores[i]<<'\n';hist[{vertices(cores[i]),status[i]}]++;}for(auto [p,c]:hist)cerr<<"VERTICES "<<p.first<<" status "<<p.second<<" count "<<c<<'\n';cerr<<"MAX_SCOPE "<<int(*max_element(width.begin()+first,width.begin()+last))<<" RESULT "<<passed<<" "<<failed<<" "<<theta<<endl;
}
