// Exact cograph residue lower-bound search in Z[x]/(x^4+3x^2+1).
#include <array>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <chrono>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using R=array<int64_t,4>; using I=__int128_t; using Q=array<I,2>;
struct Hash {size_t operator()(const R&a) const {uint64_t h=0x9e3779b97f4a7c15ULL;for(auto x:a)h^=uint64_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct E {R r;int i,j,k;char op;};
const R ONE{1,0,0,0}, ZERO{0,0,0,0};
R add(R a,R b) {for(int i=0;i<4;i++)a[i]+=b[i];a[0]--;return a;}
R rem(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];a[0]++;return a;}
R mul(const R&a,const R&b){array<I,7> c{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)c[i+j]+=(I)a[i]*b[j];for(int i=6;i>=4;i--){c[i-2]-=3*c[i];c[i-4]-=c[i];}for(int i=0;i<4;i++)assert(c[i]>=INT64_MIN&&c[i]<=INT64_MAX);return {(int64_t)c[0],(int64_t)c[1],(int64_t)c[2],(int64_t)c[3]};}
Q qadd(Q a,Q b){return {a[0]+b[0],a[1]+b[1]};}
Q qsub(Q a,Q b){return {a[0]-b[0],a[1]-b[1]};}
Q qmul(Q a,Q b){return {a[0]*b[0]+a[1]*b[1],a[0]*b[1]+a[1]*b[0]+a[1]*b[1]};}
Q qconj(Q a){return {a[0]+a[1],-a[1]};}
I qnorm(Q a){return a[0]*a[0]+a[0]*a[1]-a[1]*a[1];}
Q re(R a){return {(I)a[0]-a[2],-(I)a[2]};}
Q im(R a){return {-(I)a[3],(I)a[1]-2*(I)a[3]};}
struct Inv{Q u,v;I den;};
Inv inverse(R a){Q u=re(a),v=im(a),w=qadd(qmul(u,u),qmul(v,v)),wc=qconj(w);I n=qnorm(w);assert(n>0);Q ui=qmul(u,wc),vi=qmul(v,wc);return {ui,{-vi[0],-vi[1]},n};}
bool divide(const R&a,const Inv&b,R&c){Q u=re(a),v=im(a),e=qsub(qmul(u,b.u),qmul(v,b.v)),f=qadd(qmul(u,b.v),qmul(v,b.u));if(e[0]%b.den||e[1]%b.den||f[0]%b.den||f[1]%b.den)return false;for(auto &x:e)x/=b.den;for(auto &x:f)x/=b.den;I a2=-e[1],a3=-f[0],a0=e[0]+a2,a1=f[1]+2*a3;for(I x:{a0,a1,a2,a3})if(x<INT64_MIN||x>INT64_MAX)return false;c={(int64_t)a0,(int64_t)a1,(int64_t)a2,(int64_t)a3};return true;}
cpp_int normbig(R a){cpp_int u0=a[0]-cpp_int(a[2]),u1=-cpp_int(a[2]),v0=-cpp_int(a[3]),v1=cpp_int(a[1])-2*cpp_int(a[3]);cpp_int w0=u0*u0+u1*u1+v0*v0+v1*v1,w1=2*u0*u1+u1*u1+2*v0*v1+v1*v1;return w0*w0+w0*w1-w1*w1;}
const int N=18;
vector<vector<E>> V(N+1);unordered_map<R,pair<int,int>,Hash> U;
vector<unordered_map<uint64_t,vector<pair<int,Inv>>>> DIV(19);
vector<array<int64_t,4>> bounds(37);
struct Key{R r;int n;bool join;bool operator==(const Key&b)const{return r==b.r&&n==b.n&&join==b.join;}};
struct KeyHash{size_t operator()(const Key&a)const{return Hash{}(a.r)^(a.n*1315423911ULL+int(a.join));}};
unordered_set<Key,KeyHash> fail;uint64_t calls=0,bal=0,giant=0,divcount=0;
string expr(int n,int z){const E&a=V[n][z];if(a.op=='v')return "v";return "("+expr(a.i,a.j)+a.op+expr(n-a.i,a.k)+")";}
string solve(R t,int n,bool join){calls++;if(n<=0)return "";for(int j=0;j<4;j++)if(t[j]<-bounds[n][j]||t[j]>bounds[n][j])return "";auto it=U.find(t);if(it!=U.end()&&it->second.first<=n)return expr(it->second.first,it->second.second);if(n<=N)return "";Key key{t,n,join};if(fail.count(key))return "";
 auto test=[&](int i,int j,const R&other)->string{bal++;auto it=U.find(other);if(it!=U.end()&&it->second.first<=min(N,n-i))return "("+expr(i,j)+(join?'*':'+')+expr(it->second.first,it->second.second)+")";if(i<=n-N-1){giant++;string a=solve(other,n-i,!join);if(!a.empty())return "("+expr(i,j)+(join?'*':'+')+a+")";if(i>=2*N+2-n){a=solve(other,n-i,join);if(!a.empty())return "("+expr(i,j)+(join?'*':'+')+a+")";}}return "";};
 if(!join){for(int i=1;i<=n/2;i++)for(int j=0;j<(int)V[i].size();j++){string a=test(i,j,rem(t,V[i][j].r));if(!a.empty())return a;}}
 else {cpp_int nt=normbig(t);bool small=nt>=0&&nt<=UINT64_MAX;uint64_t sn=small?nt.convert_to<uint64_t>():0;for(int i=1;i<=n/2;i++)for(auto&nv:DIV[i]){uint64_t d=nv.first;if(small?sn%d!=0:nt%d!=0)continue;for(auto&ji:nv.second){int j=ji.first;const Inv&inv=ji.second;R other;divcount++;if(!divide(t,inv,other))continue;assert(mul(other,V[i][j].r)==t);string a=test(i,j,other);if(!a.empty())return a;}}}
 fail.insert(key);return "";
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):28;assert(maxn<=36&&maxn>=19);auto start=chrono::steady_clock::now();auto sec=[&](){return chrono::duration<double>(chrono::steady_clock::now()-start).count();};V[1].push_back({{1,1,0,0},0,0,0,'v'});U[{1,1,0,0}]={1,0};
 for(int n=2;n<=N;n++){
 for(int i=1;i<=n/2;i++){int j=n-i;for(int a=0;a<(int)V[i].size();a++)for(int b=i==j?a:0;b<(int)V[j].size();b++)for(char op:{'+','*'}){R c=op=='+'?add(V[i][a].r,V[j][b].r):mul(V[i][a].r,V[j][b].r);if(U.count(c))continue;int z=V[n].size();U[c]={n,z};V[n].push_back({c,i,a,b,op});}}
 cerr<<n<<" "<<V[n].size()<<" total "<<U.size()<<" sec "<<sec()<<"\n";if(U.count(ZERO)){cerr<<"FOUND "<<expr(U[ZERO].first,U[ZERO].second)<<"\n";return 0;}}
 for(int i=1;i<=maxn/2;i++)for(int j=0;j<(int)V[i].size();j++){const R&r=V[i][j].r;Inv inv=inverse(r);assert(inv.den<=UINT64_MAX);uint64_t den=(uint64_t)inv.den;DIV[i][den].push_back({j,inv});}
 // Universal exact bounds for coefficients of a reduced clique polynomial of any graph of order <=n.
 vector<R> xp(maxn+1);xp[0]=ONE;R x{0,1,0,0};for(int i=1;i<=maxn;i++)xp[i]=mul(xp[i-1],x);for(int n=0;n<=maxn;n++){int64_t c=1;for(int k=0;k<=n;k++){for(int j=0;j<4;j++)bounds[n][j]+=c*llabs(xp[k][j]);c=c*(n-k)/(k+1);}}
 for(int n=19;n<=maxn;n++){string w=solve(ZERO,n,false);if(!w.empty()){cout<<"FOUND budget="<<n<<" expression="<<w<<"\n";return 0;}cout<<"EXACT NO COGRAPH through "<<n<<" calls "<<calls<<" split tests "<<bal<<" giant tests "<<giant<<" division tests "<<divcount<<" failed states "<<fail.size()<<" seconds "<<sec()<<endl;}
}
