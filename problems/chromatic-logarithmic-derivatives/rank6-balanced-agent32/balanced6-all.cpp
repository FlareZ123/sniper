#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
#include <unordered_map>
#include <fstream>
#include <chrono>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using I=__int128_t; using U=uint64_t; using boost::multiprecision::cpp_int;
constexpr int B=6,DG=72,Q=65536,T=1<<20,MAXV=10,MAXP=15; int P,V,N; constexpr U W=1ULL<<48;
using Poly=array<int32_t,DG+1>;
struct Pow {array<U,DG+1> lo,hi;}; vector<Pow> powers(Q+1);
void init(){for(int p=0;p<=Q;p++){auto &a=powers[p];a.lo[0]=a.hi[0]=W;for(int j=1;j<=DG;j++){a.lo[j]=I(a.lo[j-1])*p/Q;a.hi[j]=(I(a.hi[j-1])*p+Q-1)/Q;}}}
struct Moments{int64_t l,h,s,sl;};
Moments eval(const Poly &a,int d,int p){I L0=0,H0=0,L1=0,H1=0,H2=0,L2=0;const auto&f=powers[p];for(int j=0;j<=d;j++)if(a[j]){assert(a[j]>0);I l=I(a[j])*f.lo[j],h=I(a[j])*f.hi[j];L0+=l;H0+=h;L1+=j*l;H1+=j*h;L2+=j*(j+1)*l;H2+=j*(j+1)*h;}assert(L0>0);return {int64_t(T*L1/H0),int64_t((T*H1+L0-1)/L0),int64_t((T*H2+L0-1)/L0),int64_t(T*L2/H0)};}
// All arithmetic used for decisions is integer. Return positive grid point for witness, 0 negative everywhere, -1 unresolved.
bool safe(const Moments&a,const Moments&b,int d,int p){int64_t t=(min(a.l,b.l)+max(a.h,b.h))/2;I q=Q-p,th=I(T)*T*(I(d)*q*q+I(Q)*Q);auto test=[&](const Moments&m){return (I(T)*m.s-2*I(t)*m.l+I(t)*t)*q*q<th;};return test(a)&&test(b);}
bool positive(const Moments&m,int d,int p){I q=Q-p;return p>0&&p<Q&&(I(T)*m.sl-I(m.h)*m.h-I(d)*T*T)*q*q>I(T)*T*Q*Q;}
uint64_t nodes=0,evals=0;
int cert(const Poly&a,int d,int p,int q,const Moments&x,const Moments&y){nodes++;if(safe(x,y,d,p))return 0;if(positive(x,d,p))return p;if(positive(y,d,q))return q;if(q-p<=1)return -1;int m=(p+q)/2;auto z=eval(a,d,m);evals++;if(positive(z,d,m))return m;int t=cert(a,d,p,m,x,z);if(t>0)return t;int u=cert(a,d,m,q,z,y);if(u>0)return u;return t<0||u<0?-1:0;}
bool exact_positive(const Poly&a,int d,int p){cpp_int h0=0,h1=0,h2=0,pp=1,qq=1;for(int j=0;j<d;j++)qq*=Q;for(int j=0;j<=d;j++){cpp_int w=cpp_int(a[j])*pp*qq;h0+=w;h1+=j*w;h2+=j*(j+1)*w;pp*=p;if(j<d)qq/=Q;}return ((h2-d*h0)*h0-h1*h1)*(Q-p)*(Q-p)>cpp_int(Q)*Q*h0*h0;}
uint64_t bernstein_calls=0,bernstein_nodes=0;
bool bern_rec(const vector<cpp_int>&v,int depth){bernstein_nodes++;bool all=true,any=false;for(const auto &x:v){all&=x>=0;any|=x>0;}if(all&&any)return true;if(depth==30)return false;int n=int(v.size())-1;vector<cpp_int>w=v,L(n+1),R(n+1);L[0]=w[0]<<n;R[n]=w[n]<<n;for(int k=1;k<=n;k++){for(int j=0;j<=n-k;j++)w[j]+=w[j+1];L[k]=w[0]<<(n-k);R[n-k]=w[n-k]<<(n-k);}if(w[0]<=0)return false;return bern_rec(L,depth+1)&&bern_rec(R,depth+1);}
bool bernstein(const Poly &h,int d){bernstein_calls++;int n=2*d;vector<cpp_int>c(n+1),a(n+1),p(n+1),f(n+1),v(n+1);for(int i=0;i<d;i++)for(int j=0;j<d;j++){cpp_int w=cpp_int(h[i])*h[j];c[i+j]+=w;a[i+j]+=w*(d-i*(i+1)+i*j);}for(int i=0;i<=n;i++){p[i]+=c[i]+a[i];if(i>=1)p[i]-=2*a[i-1];if(i>=2)p[i]+=a[i-2];}f[0]=1;for(int i=1;i<=n;i++)f[i]=f[i-1]*i;for(int i=0;i<=n;i++)for(int j=0;j<=i;j++)v[i]+=p[j]*(f[i]/f[i-j])*f[n-j];return bern_rec(v,0);}
struct E{int u,v;};
int findroot(array<int,MAXV>&par,int u){while(par[u]!=u)u=par[u];return u;}
vector<array<int,B+1>> flow(const vector<E>&e){vector<array<int,B+1>>f(N);for(int s=0;s<N;s++){array<int,MAXV>par;for(int i=0;i<V;i++)par[i]=i;int cc=V;for(int x=s;x;x&=x-1){int i=__builtin_ctz(x),u=findroot(par,e[i].u),v=findroot(par,e[i].v);if(u!=v){par[u]=v;cc--;}}int c=__builtin_popcount((unsigned)s)-V+cc;assert(0<=c&&c<=B);f[s][c]=1;}for(int i=0;i<P;i++)for(int s=0;s<N;s++)if(s>>i&1)for(int j=0;j<=B;j++)f[s][j]-=f[s^(1<<i)][j];return f;}
int C[B+1][B+1];
vector<Poly> transform(const vector<array<int,B+1>>&f,int base){vector<Poly>a(N);for(int s=0;s<N;s++){int k0=base*__builtin_popcount((unsigned)s);for(int j=0;j<=B;j++)if(f[s][j])for(int k=0;k<=j;k++){assert(k0>=k);a[s][k0-k]+=f[s][j]*C[j][k]*(k%2?-1:1);}}for(int i=0;i<P;i++){int b=1<<i;for(int s=0;s<N;s+=2*b)for(int u=s;u<s+b;u++){auto&x=a[u];auto&y=a[u+b];for(int k=DG;k>=1;k--){int32_t old=x[k];x[k]+=y[k];y[k]=old+y[k-1];}x[0]+=y[0];y[0]=x[0]-y[0];}}return a;}
bool simple(const vector<E>&e,int base,int mask){for(int i=0;i<P;i++){int l=base+(mask>>i&1);if(e[i].u==e[i].v&&l<3)return false;if(l==1&&i>0&&e[i].u==e[i-1].u&&e[i].v==e[i-1].v&&!(mask>>(i-1)&1))return false;}if(base==1){for(int i=0;i<P;){int j=i+1;while(j<P&&e[j].u==e[i].u&&e[j].v==e[i].v)j++;int ones=0;for(int k=i;k<j;k++)ones+=!(mask>>k&1);if(ones>1)return false;i=j;}}return true;}
Poly hpoly(const Poly&r,int M){array<int64_t,DG+1>x;for(int j=0;j<=DG;j++)x[j]=r[j];for(int k=0;k<B;k++){for(int j=1;j<=DG;j++)x[j]+=x[j-1];assert(x[DG]==0);}int d=M-B;Poly a{};for(int j=0;j<=DG;j++){if(j>=d)assert(x[j]==0);assert(x[j]>=0&&x[j]<=INT32_MAX);a[j]=x[j];}assert(a[0]==1);return a;}
int main(int argc,char**argv){if(argc<6){cerr<<"usage: balanced input start end max_order vertices\n";return 2;}V=stoi(argv[5]);P=V+B-1;N=1<<P;assert(V>=1&&V<=MAXV);ifstream in(argv[1]);int total;in>>total;int start=stoi(argv[2]),end=stoi(argv[3]),maxn=stoi(argv[4]);assert((maxn+B-1)/P*P+P<=DG);init();for(int j=0;j<=B;j++){C[j][0]=C[j][j]=1;for(int k=1;k<j;k++)C[j][k]=C[j-1][k-1]+C[j-1][k];}uint64_t profiles=0,unique=0,neg=0,pos=0,unknown=0;auto begin=chrono::steady_clock::now();for(int id=0;id<total;id++){vector<E>e(P);for(auto &a:e)in>>a.u>>a.v;if(id<start||id>=end)continue;bool is_simple=true;for(int i=0;i<P;i++)if(e[i].u==e[i].v||(i&&e[i].u==e[i-1].u&&e[i].v==e[i-1].v))is_simple=false;uint64_t prof=0,uniq=0,nn=0,pp=0,uu=0;auto f=flow(e);unordered_map<string,int> cache;for(int base=1;base*P-B+1<=maxn;base++){bool loops=false;for(auto a:e)loops|=a.u==a.v;if(base==1&&loops)continue;auto a=transform(f,base);for(int m=0;m<N-1;m++){int M=base*P+__builtin_popcount((unsigned)m),n=M-B+1,d=n-1;if(n>maxn||!simple(e,base,m))continue;prof++;Poly h=hpoly(a[m],M);string key(reinterpret_cast<const char*>(h.data()),(d+1)*sizeof(int32_t));int decision;auto it=cache.find(key);if(it!=cache.end())decision=it->second;else{uniq++;auto x=eval(h,d,0),y=eval(h,d,Q);evals+=2;decision=cert(h,d,0,Q,x,y);if(decision>0)assert(exact_positive(h,d,decision));if(decision<0&&bernstein(h,d))decision=0;cache.emplace(move(key),decision);}if(decision==0)nn++;else if(decision>0){pp++;cout<<"WITNESS "<<id<<" "<<n<<" "<<base<<" "<<m<<" "<<decision<<"\n";}else{uu++;cout<<"UNKNOWN "<<id<<" "<<n<<" "<<base<<" "<<m<<"\n";}}}profiles+=prof;unique+=uniq;neg+=nn;pos+=pp;unknown+=uu;cout<<"CORE "<<id<<" "<<is_simple<<" "<<prof<<" "<<uniq<<" "<<nn<<" "<<pp<<" "<<uu<<"\n"<<flush;}cout<<"TOTAL "<<profiles<<" "<<unique<<" "<<neg<<" "<<pos<<" "<<unknown<<" nodes "<<nodes<<" evals "<<evals<<" bernstein "<<bernstein_calls<<" "<<bernstein_nodes<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";return unknown?1:0;}
