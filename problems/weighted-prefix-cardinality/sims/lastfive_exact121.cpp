#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <string>
#include <map>
#include <numeric>
#include <stdexcept>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Big=boost::multiprecision::cpp_int;
using Poly=vector<Big>;
const int MAX=16;
using Row=array<int,MAX>;
int D,cap[16];
long long C;
bool general_prune=true;
string audit_path;
struct State{uint64_t g,h; bool operator==(const State&o)const{return g==o.g&&h==o.h;}};
static uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Hash{size_t operator()(const State&s)const{return mix(s.g)^mix(s.h+0x9e3779b97f4a7c15ULL);}};
void check(bool b,const char*s){if(!b)throw runtime_error(s);}
int deg(const Row&a){for(int i=MAX-1;i>=0;--i)if(a[i])return i;return -1;}
long long mass(const Row&a){long long s=0;for(int j=0;j<=D;++j)s+=(long long)a[j]*(1LL<<(D-j));return s;}
Row expand(const Row&a){Row b{};for(int i=0;i<MAX-1;++i)b[i+1]+=a[i],b[i]+=a[i];check(!a[MAX-1],"expand overflow");return b;}
uint64_t pack(const Row&a,bool sig){uint64_t x=0;for(int i=0;i<8;i++){check(sig?(a[i]>=-128&&a[i]<=127):(a[i]>=0&&a[i]<=255),"packed coefficient bound");x|=uint64_t(uint8_t(a[i]))<<(8*i);}for(int i=8;i<MAX;i++)check(!a[i],"packed degree");return x;}
Row unpack(uint64_t x,bool sig){Row a{};for(int i=0;i<8;i++){int c=x&255;a[i]=sig&&c>=128?c-256:c;x>>=8;}return a;}
void trim(Poly&a){while(!a.empty()&&!a.back())a.pop_back();}
Big ab(Big a){return a<0?-a:a;}
Big gc(Big a,Big b){a=ab(a);b=ab(b);while(b!=0){Big t=a%b;a=b;b=t;}return a;}
void prim(Poly&a){trim(a);Big c=0;for(const auto&v:a)c=gc(c,v);if(c>1)for(auto&v:a)v/=c;}
Poly deriv(const Poly&a){Poly b;for(size_t i=1;i<a.size();i++)b.push_back(a[i]*i);return b;}
// All pseudo-remainder rescalings are strictly positive. Primitive reduction
// preserves signs, including at the endpoints of the positive half-line.
Poly remp(Poly a,const Poly&b){check(!b.empty(),"zero divisor");while(a.size()>=b.size()&&!a.empty()){int k=a.size()-b.size();Big x=a.back(),y=ab(b.back());if(b.back()<0)x=-x;for(auto&v:a)v*=y;for(size_t j=0;j<b.size();j++)a[j+k]-=x*b[j];prim(a);}return a;}
Poly gcdp(Poly a,Poly b){prim(a);prim(b);while(!b.empty()){Poly c=remp(a,b);a=move(b);b=move(c);}if(!a.empty()&&a.back()<0)for(auto&v:a)v=-v;return a;}
Poly quo(Poly a,const Poly&b){check(!b.empty(),"zero quotient divisor");Poly q(a.size()>=b.size()?a.size()-b.size()+1:0);while(!a.empty()&&a.size()>=b.size()){int k=a.size()-b.size();check(a.back()%b.back()==0,"inexact primitive quotient");Big c=a.back()/b.back();q[k]=c;for(size_t j=0;j<b.size();j++)a[k+j]-=c*b[j];trim(a);}check(a.empty(),"inexact polynomial quotient");prim(q);return q;}
int sgn(const Big&a){return a>0?1:a<0?-1:0;}
pair<int,int> sturm(const Poly&p){if(p.size()<=1)return {0,0};Poly a=p,b=deriv(p);int last0=0,lasti=0,v0=0,vi=0;auto record=[&](const Poly&q){int s0=0;for(auto&c:q)if(c!=0){s0=sgn(c);break;}int si=sgn(q.back());if(last0&&last0!=s0)v0++;if(lasti&&lasti!=si)vi++;last0=s0;lasti=si;};record(a);record(b);while(true){Poly c=remp(a,b);if(c.empty())break;for(auto&x:c)x=-x;record(c);a=move(b);b=move(c);}return {v0-vi,int(b.size())-1};}
bool exactnn(const Row&a){int n=deg(a);if(n<0)return true;bool all=true;for(int j=0;j<=n;j++)if(a[j]<0)all=false;if(all)return true;if(a[n]<0)return false;int l=0;while(!a[l])l++;if(a[l]<0)return false;
    // Exact negative witnesses only; the fallback uses integer Sturm/Yun.
    static const pair<int,int> samples[]={{1,4},{1,3},{1,2},{2,3},{3,4},{4,5},{1,1},{5,4},{4,3},{3,2},{2,1},{3,1},{4,1},{8,1}};
    for(auto [u,v]:samples){long long z=a[n],pow=1;for(int i=n-1;i>=0;i--){pow*=v;z=z*u+a[i]*pow;}if(z<0)return false;}
    if(n-l==2)return a[l+1]>=0||1LL*a[l+1]*a[l+1]<=4LL*a[l]*a[n];
    Poly p;for(int i=l;i<=n;i++)p.push_back(a[i]);prim(p);
    auto [roots,gdeg]=sturm(p);if(!roots)return true;if(!gdeg)return false;
    Poly c=gcdp(p,deriv(p)),w=quo(p,c);int i=1;
    while(w.size()>1){Poly y=gcdp(w,c),z=quo(w,y);if((i&1)&&sturm(z).first>0)return false;w=move(y);c=quo(c,w);++i;}
    return true;
}
struct RowData{Row v;int rank;long long w;};
vector<RowData> rows;
void gen(Row &v,int j,long long w){if(j>D){rows.push_back({v,deg(v),w});return;}for(int c=0;c<=cap[j];++c){v[j]=c;gen(v,j+1,w+(long long)c*(1LL<<(D-j)));}v[j]=0;}
struct Move{uint64_t packed;int8_t type,maxrank,safe_degree;};
// type 0=permanently safe, 1=ordinary low successor, 2=failed payment.
// A low successor with signed degree <=safe_degree is also safe.
Move transition(const Row&g,long long w){Row a=expand(g);long long rem=w;for(int j=0;j<=D;j++){int n=min<long long>(a[j],rem/(1LL<<(D-j)));a[j]-=n;rem-=n*(1LL<<(D-j));}int m=deg(a);if(rem)return {0,2,(int8_t)m,-1};if(m<0||m>=D-1)return {0,0,(int8_t)m,(int8_t)D};int safe=-1;int T=D-1-m;
    if(T==1&&a[m]>=2)safe=m;
    // General safe-growth bound in normalized integer units.
    if(general_prune&&a[m]>=T+1){long long L=mass(a)-a[m]*(1LL<<(D-m)),p2=1,p3=1;for(int j=0;j<T;j++)p2*=2,p3*=3;if(L*p3>2*C*(p3-p2))safe=m;}
    return {pack(a,false),1,(int8_t)m,(int8_t)safe};
}
struct Choices{vector<Move> moves;long long available;};
unordered_map<uint64_t,Choices> gcache;
unordered_map<uint64_t,bool> pcache;
uint64_t tried=0,kept=0,skips=0,nncalls=0,nnmiss=0;
bool nn(const Row&a){nncalls++;int n=deg(a);if(n<0)return true;bool all=true;for(int j=0;j<=n;j++)if(a[j]<0){all=false;break;}if(all)return true;if(a[n]<0)return false;for(int j=0;j<=n;j++)if(a[j]){if(a[j]<0)return false;break;}
    if(n>=8){nnmiss++;return exactnn(a);}bool fit=true;for(int j=0;j<=n;j++)if(a[j]<-128||a[j]>127)fit=false;if(!fit){nnmiss++;return exactnn(a);}uint64_t k=pack(a,true);auto it=pcache.find(k);if(it!=pcache.end())return it->second;nnmiss++;bool ans=exactnn(a);if(pcache.size()<3000000)pcache.emplace(k,ans);return ans;}
int main(int argc,char**argv){D=argc>1?atoi(argv[1]):8;for(int i=2;i<argc;i++){string arg=argv[i];if(arg=="--minimal")general_prune=false;else if(arg=="--audit"&&i+1<argc)audit_path=argv[++i];else throw runtime_error("invalid option");}check(D>=5&&D<=8,"D 5..8 only");for(int j=0;j<=D;j++)cap[j]=(j<=D-5?1:2);for(int j=0;j<=D;j++)C+=1LL*cap[j]*(1LL<<(D-j));Row zero{};gen(zero,0,0);sort(rows.begin(),rows.end(),[](auto&a,auto&b){return a.w<b.w;});
    // Fixed self-tests for narrow negative and even-root cases.
    Row test{};test[0]=1;test[1]=-2;test[2]=1;check(exactnn(test),"even root");test[1]=-3;check(!exactnn(test),"negative quadratic");test={};test[0]=2550;test[1]=-10201;test[2]=10201;check(!exactnn(test),"narrow negative");
    vector<State> todo{{1,1}};unordered_set<State,Hash> seen{{1,1}};seen.max_load_factor(0.8);seen.reserve(1000000);auto t0=chrono::steady_clock::now();size_t i=0;int maxcoeff=1;
    for(;i<todo.size();++i){State s=todo[i];Row g=unpack(s.g,false),h=unpack(s.h,true);check(mass(g)==mass(h),"state mass");Row H=expand(h);int hr=deg(H);check(hr<=D,"signed overflow predecessor");auto it=gcache.find(s.g);if(it==gcache.end()){if(gcache.size()>=4000)gcache.clear();Choices cs;cs.available=mass(expand(g));for(long long w=0;w<=min(C,cs.available);++w)cs.moves.push_back(transition(g,w));it=gcache.emplace(s.g,move(cs)).first;}
        auto&cs=it->second;int gr=deg(g)+1;
        for(const auto&r:rows){if(r.w>cs.available)break;const Move&m=cs.moves[r.w];if(m.type==0)continue;if(r.rank>hr||r.v[hr]>H[hr]||r.v[0]>H[0])continue;if(m.type==2&&hr<=gr)continue;Row hp{};for(int j=0;j<=hr;j++)hp[j]=H[j]-r.v[j];int nr=deg(hp);tried++;
            if(m.type==1&&nr<=m.safe_degree){skips++;continue;}
            if(!nn(hp))continue;
            if(m.type==2||nr>=D){cerr<<"TERMINAL "<<(m.type==2?"FAIL":"OVERFLOW")<<" state="<<i<<" g=";for(int j=0;j<=D;j++)cerr<<g[j]<<",";cerr<<" h=";for(int j=0;j<=D;j++)cerr<<h[j]<<",";cerr<<" row=";for(int j=0;j<=D;j++)cerr<<r.v[j]<<",";cerr<<"\n";return 2;}
            kept++;for(int j=0;j<=nr;j++)maxcoeff=max(maxcoeff,abs(hp[j]));State t{m.packed,pack(hp,true)};if(seen.insert(t).second)todo.push_back(t);
        }
        if(i%100000==0)cerr<<"D="<<D<<" processed="<<i<<" reached="<<todo.size()<<" tested="<<tried<<" kept="<<kept<<" preprune="<<skips<<" cache="<<pcache.size()<<" gcache="<<gcache.size()<<" maxcoeff="<<maxcoeff<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
    }
    if(!audit_path.empty()){ofstream f(audit_path);check(bool(f),"audit output open");vector<pair<uint64_t,bool>> sorted(pcache.begin(),pcache.end());sort(sorted.begin(),sorted.end());for(auto [k,v]:sorted){auto a=unpack(k,true);int n=deg(a);f<<int(v);for(int j=0;j<=n;j++)f<<' '<<a[j];f<<'\n';}check(bool(f),"audit output write");}
    cout<<"PASS D="<<D<<" closed="<<todo.size()<<" tested="<<tried<<" kept="<<kept<<" preprune="<<skips<<" exactnn="<<nnmiss<<" nncalls="<<nncalls<<" cache="<<pcache.size()<<" gcache="<<gcache.size()<<" maxcoeff="<<maxcoeff<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
}
