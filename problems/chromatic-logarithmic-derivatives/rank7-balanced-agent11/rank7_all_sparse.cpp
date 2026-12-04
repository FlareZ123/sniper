// Rank-seven balanced arbitrary reduced multigraph curvature certificate.
// Derived from Agent32's rank-six Möbius tensor and moment proof; new SIMD outward moments.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
using Mask=uint32_t;
#include <string>
#include <fstream>
#include <chrono>
#include <cstring>
#include <immintrin.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using I=__int128_t; using U=uint64_t; using boost::multiprecision::cpp_int;
constexpr int B=7,DG=63,Q=4096,T=1<<20,LO=1024,HI=3796; int P,V,N; constexpr int W=1<<24;
struct alignas(64) Poly:array<int32_t,DG+1>{};
struct Pow {Poly f[3];}; vector<Pow> powers(HI+1);
void init(){for(int p=LO;p<=HI;p++){cpp_int pp=1,qq=1;for(int j=0;j<=DG;j++){for(int k=0;k<3;k++){cpp_int a=pp*W*(k==0?1:k==1?j:j*(j+1))/qq;if(j>50)a=0;assert(a>=0&&a<=INT32_MAX);powers[p].f[k][j]=a.convert_to<int32_t>();}pp*=p;qq*=Q;}}}
static inline int64_t dot(const Poly&a,const Poly&b){__m512i s=_mm512_setzero_si512();for(int i=0;i<64;i+=16){auto x=_mm512_load_si512(a.data()+i),y=_mm512_load_si512(b.data()+i);s=_mm512_add_epi64(s,_mm512_mul_epi32(x,y));s=_mm512_add_epi64(s,_mm512_mul_epi32(_mm512_srli_epi64(x,32),_mm512_srli_epi64(y,32)));}return _mm512_reduce_add_epi64(s);}
struct Moments{int64_t l,h,s,sl;};
int64_t floorquot(I a,int64_t b){assert(a>=0&&b>0);int64_t k=int64_t(double(a)/double(b));if(I(k)*b<=a&&I(k+1)*b>a)return k;return int64_t(a/b);}
Moments eval(const Poly &a,int p,int64_t mass){int64_t L0=dot(a,powers[p].f[0]),L1=dot(a,powers[p].f[1]),L2=dot(a,powers[p].f[2]);assert(L0>0&&L1>=0&&L2>=0);int64_t H0=L0+mass,H1=L1+mass,H2=L2+mass;return {floorquot(I(T)*L1,H0),floorquot(I(T)*H1+L0-1,L0),floorquot(I(T)*H2+L0-1,L0),floorquot(I(T)*L2,H0)};}
bool safe(const Moments&a,const Moments&b,int d,int p){int64_t t=(min(a.l,b.l)+max(a.h,b.h))/2;I q=Q-p,th=I(T)*T*(I(d)*q*q+I(Q)*Q);auto test=[&](const Moments&m){return (I(T)*m.s-2*I(t)*m.l+I(t)*t)*q*q<th;};return test(a)&&test(b);}
bool positive(const Moments&m,int d,int p){I q=Q-p;return (I(T)*m.sl-I(m.h)*m.h-I(d)*T*T)*q*q>I(T)*T*Q*Q;}
uint64_t nodes=0,evals=0;
bool exact_positive(const Poly&a,int d,int p){cpp_int h0=0,h1=0,h2=0,pp=1,qq=1;for(int j=0;j<d;j++)qq*=Q;for(int j=0;j<=d;j++){cpp_int w=cpp_int(a[j])*pp*qq;h0+=w;h1+=j*w;h2+=j*(j+1)*w;pp*=p;if(j<d)qq/=Q;}return ((h2-d*h0)*h0-h1*h1)*(Q-p)*(Q-p)>cpp_int(Q)*Q*h0*h0;}
int cert(const Poly&a,int d,int64_t mass,int p,int q,const Moments&x,const Moments&y){nodes++;if(safe(x,y,d,p))return 0;if(positive(x,d,p))return p;if(positive(y,d,q))return q;if(q-p<=1){if(exact_positive(a,d,p))return p;if(exact_positive(a,d,q))return q;return -1;}int m=(p+q)/2;auto z=eval(a,m,mass);evals++;if(positive(z,d,m))return m;int t=cert(a,d,mass,p,m,x,z);if(t>0)return t;int u=cert(a,d,mass,m,q,z,y);if(u>0)return u;return t<0||u<0?-1:0;}
uint64_t bernstein_calls=0,bernstein_nodes=0;
bool bern_rec(const vector<cpp_int>&v,int depth){bernstein_nodes++;bool all=true,any=false;for(const auto &x:v){all&=x>=0;any|=x>0;}if(all&&any)return true;if(depth==30)return false;int n=int(v.size())-1;vector<cpp_int>w=v,L(n+1),R(n+1);L[0]=w[0]<<n;R[n]=w[n]<<n;for(int k=1;k<=n;k++){for(int j=0;j<=n-k;j++)w[j]+=w[j+1];L[k]=w[0]<<(n-k);R[n-k]=w[n-k]<<(n-k);}if(w[0]<=0)return false;return bern_rec(L,depth+1)&&bern_rec(R,depth+1);}
bool bernstein(const Poly &h,int d){bernstein_calls++;int n=2*d;vector<cpp_int>c(n+1),a(n+1),p(n+1),f(n+1),v(n+1);for(int i=0;i<d;i++)for(int j=0;j<d;j++){cpp_int w=cpp_int(h[i])*h[j];c[i+j]+=w;a[i+j]+=w*(d-i*(i+1)+i*j);}for(int i=0;i<=n;i++){p[i]+=c[i]+a[i];if(i>=1)p[i]-=2*a[i-1];if(i>=2)p[i]+=a[i-2];}f[0]=1;for(int i=1;i<=n;i++)f[i]=f[i-1]*i;for(int i=0;i<=n;i++)for(int j=0;j<=i;j++)v[i]+=p[j]*(f[i]/f[i-j])*f[n-j];return bern_rec(v,0);}
struct E{int u,v;};
int findroot(array<int,12>&par,int u){while(par[u]!=u)u=par[u];return u;}
vector<array<int,B+1>> flow(const vector<E>&e){vector<array<int,B+1>>f(N);for(int s=0;s<N;s++){array<int,12>par;for(int i=0;i<V;i++)par[i]=i;int cc=V;for(int x=s;x;x&=x-1){int i=__builtin_ctz(x),u=findroot(par,e[i].u),v=findroot(par,e[i].v);if(u!=v){par[u]=v;cc--;}}int c=__builtin_popcount((unsigned)s)-V+cc;assert(0<=c&&c<=B);f[s][c]=1;}for(int i=0;i<P;i++)for(int s=0;s<N;s++)if(s>>i&1)for(int j=0;j<=B;j++)f[s][j]-=f[s^(1<<i)][j];return f;}
int C[B+1][B+1];
struct Term{int s,k,c;};
vector<Term> sparse_terms(const vector<array<int,B+1>>&f){vector<Term> t;int64_t norm=0;for(int s=0;s<N;s++)for(int k=0;k<=B;k++){int c=0;for(int j=k;j<=B;j++)c+=f[s][j]*C[j][k]*(k%2?-1:1);if(c){t.push_back({s,k,c});norm+=abs(int64_t(c));}}assert(norm<=INT32_MAX);assert(I(norm)*264385836<INT64_MAX);return t;}
vector<Poly> transform(const vector<Term>&t,int base){vector<Poly>a(N);for(auto x:t){int k0=base*__builtin_popcount((unsigned)x.s)-x.k;assert(k0>=0);if(k0<=DG)a[x.s][k0]+=x.c;}for(int i=0;i<P;i++){int b=1<<i;for(int s=0;s<N;s+=2*b)for(int u=s;u<s+b;u++){auto&x=a[u];auto&y=a[u+b];for(int k=DG;k>=1;k--){int32_t old=x[k];x[k]+=y[k];y[k]=old+y[k-1];}x[0]+=y[0];y[0]=x[0]-y[0];}}return a;}
Poly direct(const vector<Term>&t,int base,int mask){Poly r{};for(auto x:t){int j=base*__builtin_popcount((unsigned)x.s)+__builtin_popcount((unsigned)(x.s&mask))-x.k;assert(0<=j&&j<=DG);r[j]+=x.c;}return r;}
Poly hpoly(const Poly&r,int M,int64_t&mass){array<int64_t,DG+1>x;for(int j=0;j<=DG;j++)x[j]=r[j];for(int k=0;k<B;k++){for(int j=1;j<=DG;j++)x[j]+=x[j-1];assert(x[DG]==0);}int d=M-B;Poly a{};mass=0;for(int j=0;j<=DG;j++){if(j>=d)assert(x[j]==0);assert(x[j]>=0&&x[j]<=INT32_MAX);a[j]=x[j];mass+=x[j];}assert(a[0]==1&&mass<=264385836);return a;}
int root(vector<int>&p,int u){while(p[u]!=u)u=p[u];return u;}
vector<Mask> cycle_space(const vector<E>&e,int v){
    int p=e.size();assert(p<32);vector<int> par(v);for(int i=0;i<v;i++)par[i]=i;
    vector<vector<pair<int,int>>> adj(v);vector<int> extra;
    for(int i=0;i<p;i++){int u=root(par,e[i].u),w=root(par,e[i].v);if(u==w)extra.push_back(i);else{par[u]=w;adj[e[i].u].push_back({e[i].v,i});adj[e[i].v].push_back({e[i].u,i});}}
    assert(int(extra.size())==p-v+1);vector<Mask> basis;
    auto path=[&](auto&&self,int u,int dst,int prev)->pair<bool,Mask>{if(u==dst)return {true,0};for(auto [w,i]:adj[u])if(w!=prev){auto [yes,s]=self(self,w,dst,u);if(yes)return {true,s|(Mask(1)<<i)};}return {false,0};};
    for(int i:extra){auto [yes,s]=path(path,e[i].u,e[i].v,-1);assert(yes);basis.push_back(s|(Mask(1)<<i));}
    vector<Mask> space(1<<basis.size());for(unsigned i=1;i<space.size();i++){int k=__builtin_ctz(i);space[i]=space[i^(1<<k)]^basis[k];}return space;
}
vector<Term> sparse_flow(const vector<E>&e,int v,size_t* Kout=nullptr){
    int p=e.size(),b=p-v+1;assert(b>=1&&b<=14&&p<32);auto space=cycle_space(e,v);
    // A nonempty support is cyclic iff a union of binary cycles. Enumerate exact union closure.
    vector<Mask> S{0};unordered_set<Mask> seen{0};
    for(Mask c:space)if(c){size_t n=S.size();for(size_t i=0;i<n;i++){Mask s=S[i]|c;if(seen.insert(s).second)S.push_back(s);}}
    sort(S.begin(),S.end()); // proper subset always numerically smaller.
    if(Kout)*Kout=S.size();
    vector<array<int64_t,15>> f(S.size());vector<Term> out;
    int C[15][15]{};for(int j=0;j<=b;j++){C[j][0]=C[j][j]=1;for(int k=1;k<j;k++)C[j][k]=C[j-1][k-1]+C[j-1][k];}
    for(size_t i=0;i<S.size();i++){
        Mask s=S[i];int count=0;for(Mask c:space)count+=(c&~s)==0;assert(count>0&&(count&(count-1))==0);int d=__builtin_ctz((unsigned)count);f[i][d]=1;
        for(size_t j=0;j<i;j++)if((S[j]&~s)==0)for(int k=0;k<=b;k++)f[i][k]-=f[j][k];
        for(int k=0;k<=b;k++){int64_t c=0;for(int j=k;j<=b;j++)c+=f[i][j]*C[j][k]*(k%2?-1:1);assert(c>=INT32_MIN&&c<=INT32_MAX);if(c)out.push_back({int(s),k,int(c)});}
    }
    return out;
}
int lower_axis(int d){int p=LO;assert(d>=5);auto good=[&](int a){I q=Q-a;return I(d)*q*q-6*I(a)*q-15*I(a)*a>0;};assert(good(p));int lo=p,hi=HI;while(lo+1<hi){int m=(lo+hi)/2;if(good(m))lo=m;else hi=m;}return lo;}
vector<int> valid_masks(const vector<E>&e,int base,int maxn){
    int kmax=min(P-1,maxn+B-1-base*P);vector<int> out;if(kmax<0)return out;
    int loops=0;vector<int> groups;
    for(int i=0;i<P;){int j=i+1;while(j<P&&e[j].u==e[i].u&&e[j].v==e[i].v)j++;int m=((1<<(j-i))-1)<<i;if(e[i].u==e[i].v)loops|=m;else if(j-i>1)groups.push_back(m);i=j;}
    if(base==1&&loops)return out;
    for(int m=0;m<N-1;m++){
        if(__builtin_popcount((unsigned)m)>kmax)continue;
        if(base==2&&(m&loops)!=loops)continue;
        if(base==1){bool ok=true;for(int g:groups)if(__builtin_popcount((unsigned)(g&~m))>1){ok=false;break;}if(!ok)continue;}
        out.push_back(m);
    }return out;
}
uint64_t expected_count(const vector<E>&e,int base,int maxn){int kmax=min(P-1,maxn+B-1-base*P);if(kmax<0)return 0;vector<uint64_t> dp(P+1),ndp(P+1);dp[0]=1;for(int i=0;i<P;){int j=i+1;while(j<P&&e[j].u==e[i].u&&e[j].v==e[i].v)j++;int k=j-i;fill(ndp.begin(),ndp.end(),0);for(int l=0;l<=k;l++){uint64_t c=1;for(int t=1;t<=l;t++)c=c*(k-t+1)/t;if(e[i].u==e[i].v){if(base==1)return 0;if(base==2&&l!=k)c=0;}else if(base==1&&l<k-1)c=0;for(int u=0;u+l<=P;u++)ndp[u+l]+=dp[u]*c;}dp.swap(ndp);i=j;}uint64_t count=0;for(int l=0;l<=kmax;l++)count+=dp[l];return count;}
int main(int argc,char**argv){if(argc<8){cerr<<"usage: rank7_all input start end max_order minbase maxbase vertices\n";return 2;}ifstream in(argv[1]);int total;in>>total;int start=stoi(argv[2]),end=stoi(argv[3]),maxn=stoi(argv[4]),minbase=stoi(argv[5]),maxbase=stoi(argv[6]);V=stoi(argv[7]);P=V+B-1;N=1<<P;assert(V>=1&&V<=12&&maxn<=51);init();int los[51]{};for(int d=5;d<=50;d++)los[d]=lower_axis(d);for(int j=0;j<=B;j++){C[j][0]=C[j][j]=1;for(int k=1;k<j;k++)C[j][k]=C[j-1][k-1]+C[j-1][k];}uint64_t profiles=0,neg=0,pos=0,unknown=0;auto begin=chrono::steady_clock::now();for(int id=0;id<total;id++){vector<E>e(P);for(auto &a:e)in>>a.u>>a.v;if(id<start||id>=end)continue;for(int i=0;i<P;i++){assert(0<=e[i].u&&e[i].u<=e[i].v&&e[i].v<V);if(i)assert(make_pair(e[i-1].u,e[i-1].v)<=make_pair(e[i].u,e[i].v));}uint64_t prof=0,nn=0,pp=0,uu=0;vector<Term> terms;for(int base=minbase;base<=maxbase&&base*P-B+1<=maxn;base++){auto masks=valid_masks(e,base,maxn);assert(masks.size()==expected_count(e,base,maxn));if(masks.empty())continue;if(terms.empty()){terms=sparse_flow(e,V);int64_t norm=0;for(auto t:terms)norm+=abs(int64_t(t.c));assert(norm<=INT32_MAX&&I(norm)*264385836<INT64_MAX);}bool tensor=uint64_t(masks.size())*terms.size()>uint64_t(P)*N*32;vector<Poly>a;if(tensor)a=transform(terms,base);for(int m:masks){int M=base*P+__builtin_popcount((unsigned)m),n=M-B+1,d=n-1;assert(d>=5&&d<=50);prof++;int64_t mass;Poly h=hpoly(tensor?a[m]:direct(terms,base,m),M,mass);int lo=los[d];auto x=eval(h,lo,mass),y=eval(h,HI,mass);evals+=2;int decision=cert(h,d,mass,lo,HI,x,y);if(decision>0)assert(exact_positive(h,d,decision));if(decision<0&&bernstein(h,d))decision=0;if(decision==0)nn++;else if(decision>0){pp++;cout<<"WITNESS "<<id<<" "<<n<<" "<<base<<" "<<m<<" "<<decision<<"\n";}else{uu++;cout<<"UNKNOWN "<<id<<" "<<n<<" "<<base<<" "<<m<<"\n";}}}profiles+=prof;neg+=nn;pos+=pp;unknown+=uu;cout<<"CORE "<<id<<" "<<prof<<" "<<nn<<" "<<pp<<" "<<uu<<" terms "<<terms.size()<<"\n"<<flush;}cout<<"TOTAL "<<profiles<<" "<<neg<<" "<<pos<<" "<<unknown<<" nodes "<<nodes<<" evals "<<evals<<" bernstein "<<bernstein_calls<<" "<<bernstein_nodes<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";return unknown?1:0;}
