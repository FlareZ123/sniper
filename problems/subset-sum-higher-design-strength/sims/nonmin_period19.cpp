// A19: exact nonminimal residual box cover, extending A60 periodic sieve.
// Original periodic sieve by Agent 60; new residual grid and actual rank/parity gates by Agent 19.
// Build: g++ -O3 -march=native -std=c++17 -fopenmp centered_highrank60.cpp -o cover60
// Run: OMP_NUM_THREADS=4 ./nonmin19 nonmin_upper19.csv [nonmin_comp19.csv]
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <chrono>
#include <omp.h>
#include <fstream>
#include <sstream>
#include <cmath>
using namespace std;
using u64=uint64_t; using U=__uint128_t; using I=__int128_t;
constexpr u64 MASK60=(1ULL<<60)-1;
string str(U x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
bool primeSmall(int n){if(n<2)return false;for(int d=2;d*d<=n;d++)if(n%d==0)return false;return true;}
vector<int> spf;
vector<pair<int,int>> factor(int x){vector<pair<int,int>> f;while(x>1){int q=spf[x],e=0;assert(q>1);while(x%q==0){x/=q;++e;}f.push_back({q,e});}return f;}
vector<u64> divs(int D){auto f=factor(D-1),g=factor(D-2);f.insert(f.end(),g.begin(),g.end());vector<u64> ds={1};for(auto [q,e]:f){size_t n=ds.size();u64 x=1;for(int j=1;j<=e;j++){x*=q;for(size_t k=0;k<n;k++)ds.push_back(x*ds[k]);}}return ds;}
// All p in this run exceed 10^7; a divisor <= 101 is a certified composite witness.
template<int W> struct Wheel{vector<uint8_t> ok;Wheel():ok(W){for(int i=1;i<W;i++)ok[i]=gcd(i,W)==1;}template<class P> inline bool test(P p)const{return ok[p%W];}};
Wheel<510510> w1; // 2,3,5,7,11,13,17
Wheel<392863> w2; // 19,23,29,31
Wheel<65231> w3;  // 37,41,43
Wheel<146969> w4; // 47,53,59
Wheel<290177> w5; // 61,67,71
Wheel<478661> w6; // 73,79,83
Wheel<871933> w7; // 89,97,101
// Native local mask for small primes. P=60 means a mask repeated over 60 exponents.
template<int Q,int P=Q-1> struct Small{
 vector<U> tab; array<int,Q> inv{},ord{};
 Small():tab((size_t)Q*Q*Q){static_assert(P<=128&&P%(Q-1)==0);array<uint8_t,Q> sq{};for(int x=0;x<Q;x++)sq[x*x%Q]=1;
  for(int p=1;p<Q;p++){for(int x=1;x<Q;x++)if(p*x%Q==1){inv[p]=x;break;}int x=p,k=1;while(x!=1){x=x*p%Q;++k;}ord[p]=k;
   array<int,P> xp{};xp[0]=1;for(int h=1;h<P;h++)xp[h]=xp[h-1]*p%Q;
   for(int d=0;d<Q;d++)for(int e=0;e<Q;e++){U mask=0;for(int h=0;h<P;h++){int X=xp[h],m=d*X%Q;int f=(p*p%Q*X%Q*X+4*e%Q*((m+Q-2)%Q)%Q*((((p+1)*m)%Q+Q-2)%Q))%Q;if(sq[f])mask|=(U)1<<h;}tab[((size_t)p*Q+d)*Q+e]=mask;}
  }
 }
 template<class T> inline U mask(T p,u64 D,u64 c,u64 t)const{int pm=p%Q;if(!pm)return 0;int cm=c%Q;if(!cm){if constexpr(P==128)return ~(U)0;else return ((U)1<<P)-1;}int dm=D%Q,em=(t%Q)*inv[cm]%Q;return tab[((size_t)pm*Q+dm)*Q+em];}
};
// Masks in the common first-stage period 60. The table stores 128 bits for simplicity.
Small<3,60> s3;Small<5,60> s5;Small<7,60> s7;Small<11,60> s11;Small<13,60> s13;Small<31,60> s31;Small<61,60> s61;
Small<17> s17;Small<19> s19;Small<29> s29;Small<37> s37;Small<41> s41;Small<43> s43;Small<71> s71;Small<73> s73;
// Exact dynamic residues. The arrays have capacity 5040, the first complete period.
struct Res{
 int n=0,M=60; array<int,5040> a{},b{};
 inline void init(u64 m){n=0;M=60;while(m){int h=__builtin_ctzll(m);a[n++]=h;m&=m-1;}}
 template<int Q,int P,class T> inline bool apply(const Small<Q,P>&s,T p,u64 D,u64 c,u64 t){int pm=p%Q;if(!pm){n=0;return false;}if(c%Q==0)return true;U mask=s.mask(p,D,c,t);if(!mask){n=0;return false;}int per=s.ord[pm],step=M/gcd(M,per),mult=per/gcd(M,per);(void)step;int k=0;
  if(mult==1){for(int j=0;j<n;j++){int h=a[j];if((mask>>(h%per))&1)a[k++]=h;}n=k;return n!=0;}
  for(int j=0;j<n;j++)for(int h=a[j],z=0;z<mult;z++,h+=M)if((mask>>(h%per))&1)b[k++]=h;
  assert(k<=5040);copy_n(b.begin(),k,a.begin());n=k;M*=mult;return n!=0;
 }
};
struct Mod{
 int q;vector<uint8_t> sq;vector<uint16_t> pw;vector<int> ord;
 Mod(int Q):q(Q),sq(Q),pw((size_t)Q*(Q-1)),ord(Q){for(int x=0;x<q;x++)sq[(u64)x*x%q]=1;for(int p=1;p<q;p++){int x=1,k=0;do{x=(u64)x*p%q;++k;}while(x!=1);ord[p]=k;x=1;for(int h=0;h<q-1;h++){pw[(size_t)p*(q-1)+h]=x;x=(u64)x*p%q;}}}
 template<class T> bool apply(Res&r,T p,u64 D,u64 c,u64 t)const{
  int pm=p%q;if(!pm){r.n=0;return false;}int cm=c%q;if(!cm)return true;int tm=t%q,dm=D%q,per=ord[pm];int mult=per/gcd(r.M,per),k=0;
  // Use the scaled discriminant, avoiding division by c.
  u64 A=(u64)cm*cm%q*pm%q*pm%q;A=(A+4ULL*cm*tm%q*(pm+1)%q*dm%q*dm)%q;
  u64 B=(q-8ULL*cm*tm%q*(pm+2)%q*dm%q)%q,C=16ULL*cm*tm%q;
  const uint16_t* x=&pw[(size_t)pm*(q-1)];
  auto good=[&](int h){u64 X=x[h%per];return sq[((A*X+B)%q*X+C)%q];};
  if(mult==1){for(int j=0;j<r.n;j++)if(good(r.a[j]))r.a[k++]=r.a[j];r.n=k;return k!=0;}
  for(int j=0;j<r.n;j++)for(int h=r.a[j],z=0;z<mult;z++,h+=r.M)if(good(h))r.b[k++]=h;
  assert(k<=5040);copy_n(r.b.begin(),k,r.a.begin());r.n=k;r.M*=mult;return k!=0;
 }
};
vector<Mod> rest1;
vector<int> rest2;
// Second-stage exact periodic extension. Only reached by first-stage survivors.
inline bool hasrank(int h,int M,int lo,int hi){return h<=hi && (h>=lo || h+(lo-h+M-1)/M*M<=hi);}
template<class T> bool second(Res&r,T p,u64 D,u64 c,u64 t,int lo,int hi){vector<int>a,b;int M=r.M;for(int j=0;j<r.n;j++)if(hasrank(r.a[j],M,lo,hi))a.push_back(r.a[j]);if(a.empty())return false;
 for(int q:rest2){u64 pm=p%q;if(!pm)return false;u64 cm=c%q;if(!cm)continue;u64 tm=t%q,dm=D%q;
  vector<uint8_t> sq(q);for(u64 z=0;z<(u64)q;z++)sq[z*z%q]=1;
  vector<int> xs={1};u64 X=pm;while(X!=1){xs.push_back(X);X=X*pm%q;}int per=xs.size(),mult=per/gcd(M,per);
  u64 A=(cm*cm%q*pm%q*pm+4*cm*tm%q*(pm+1)%q*dm%q*dm)%q,B=(q-8*cm*tm%q*(pm+2)%q*dm%q)%q,C=16*cm*tm%q;
  b.clear();for(int h:a)for(int z=0,y=h;z<mult;z++,y+=M){u64 x=xs[y%per];if(sq[((A*x+B)%q*x+C)%q]&&hasrank(y,M*mult,lo,hi))b.push_back(y);}if(b.empty())return false;a.swap(b);M*=mult;assert(M<=720720);
 }
 return !a.empty();
}
// Exact strong probable-prime witness for 64-bit p (only used to discard final survivors).
u64 mul(u64 a,u64 b,u64 m){return (U)a*b%m;}
u64 powm(u64 a,u64 b,u64 m){u64 z=1;for(;b;b>>=1,a=mul(a,a,m))if(b&1)z=mul(z,a,m);return z;}
bool mr(u64 p,u64 a){if(p%a==0)return p==a;u64 d=p-1;int s=0;while(!(d&1)){d>>=1;s++;}u64 x=powm(a%p,d,p);if(x==1||x==p-1)return true;for(int i=1;i<s;i++){x=mul(x,x,p);if(x==p-1)return true;}return false;}
enum{BASES,TUPLES,GCDREJ,WHEELREJ,STAGEA,STAGEB,SECOND,COMPOSITE,LEFT,COUNT};using Stats=array<u64,COUNT>;
const char*names[]={"bases","tuples","gcd_reject","wheel_reject","stage60_reject","stage5040_reject","stage720720_reject","mr_final_reject","left"};
// Every check is a necessary condition, and the set of possible exponent residues is maintained exactly.
template<class T> inline void check(T p,u64 D,u64 c,u64 t,u64 v,U M,int a,bool comp,Stats&st,Res&r,u64 pmask,int lo,int hi){
 if(!w1.test(p)||!w2.test(p)||!w3.test(p)||!w4.test(p)||!w5.test(p)||!w6.test(p)||!w7.test(p)){++st[WHEELREJ];return;}
 u64 mask=MASK60&pmask;
 #define DO_SMALL(q) mask&=(u64)s##q.mask(p,D,c,t);if(!mask){++st[STAGEA];return;}
 DO_SMALL(3);DO_SMALL(5);DO_SMALL(7);DO_SMALL(11);DO_SMALL(13);DO_SMALL(31);DO_SMALL(61);
 #undef DO_SMALL
 r.init(mask);
 // Order the tests so that the period grows in small steps and most candidates die early.
 #define DO_RES(q) if(!r.apply(s##q,p,D,c,t)){++st[STAGEB];return;}
 DO_RES(41);DO_RES(17);DO_RES(19);DO_RES(37);DO_RES(73);
 DO_RES(29);DO_RES(43);DO_RES(71);
 #undef DO_RES
 for(auto& q:rest1)if(!q.apply(r,p,D,c,t)){++st[STAGEB];return;}
 if(!second(r,p,D,c,t,lo,hi)){++st[SECOND];return;}
 if((U)p<=UINT64_MAX){for(u64 q:{2ULL,3ULL,5ULL,7ULL,11ULL,13ULL,17ULL})if(!mr((u64)p,q)){++st[COMPOSITE];return;}}
 ++st[LEFT];
 #pragma omp critical
 {cerr<<"SURVIVOR comp="<<comp<<" a="<<a<<" D="<<D<<" c="<<c<<" t="<<t<<" v="<<v<<" M="<<str(M)<<" p="<<str(p)<<" hlo="<<lo<<" hhi="<<hi<<"\n";}
}
// Exact arithmetic parameters after reduction. All p fit uint64 in the residual grid.
u64 isq(u64 x){u64 r=sqrtl((long double)x);while((U)r*r>x)--r;while((U)(r+1)*(r+1)<=x)++r;return r;}
u64 ceildiv(u64 x,u64 y){return x/y+(x%y!=0);}
inline void profile(u64 D,u64 c,u64 t,u64 v,u64 M,int a,bool comp,Stats&st,Res&r,u64 pmask,int Rhi){
 ++st[TUPLES];if(gcd(c,t)!=1){++st[GCDREJ];return;}U pp=1+(U)M*((v-1)/a);assert((v-1)%a==0 && pp>v+1 && (pp&1) && pp<=UINT64_MAX);
 u64 p=(u64)pp;
 // A solution must have R>=10000 and satisfy the prior digit/rank bound.
 int lo=max(10000,(int)((isq(v-1)+2)/2));if(comp){lo=max(10000,(int)((isq(v-2)-1)/2)-1);while(4ULL*lo*lo+6ULL*lo+4<v)++lo;}
 if(lo>Rhi){++st[SECOND];return;}check(p,D,c,t,v,M,a,comp,st,r,pmask,lo-1,Rhi-1);
}
u64 first_residue(u64 lo,u64 rem,u64 step){return lo+(rem+step-lo%step)%step;}
// All possible parities of a nonzero J in Y=s(3D-4)+JM, Y odd, D+2<=Y<=D+D*dm/1000.
// A set bit means the parity is not excluded; no assertion of a solution is made.
u64 paritymask(u64 D,u64 M,u64 dm){u64 y0=3*D-4,yl=D+2,yh=D+D*dm/1000,mod=M%2?2*M:M;if(yh<yl)return 0;u64 mask=0;
 for(int s:{1,-1}){u64 re=s==1?y0%mod:(mod-y0%mod)%mod;assert(re&1);u64 y=first_residue(yl,re,mod);if(y>yh)continue;u64 n=(yh-y)/mod+1;if(s==1&&yl<=y0&&y0<=yh)--n;if(n)mask|=s==1?0xAAAAAAAAAAAAAAAULL:0x555555555555555ULL;}
 return mask;
}
struct Box{bool comp;u64 vl,vh,ml,mh,rh,dm;};
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: nonmin19 grid.csv [grid2.csv]\n";return 1;}
 vector<Box> bs;for(int i=1;i<argc;i++){ifstream f(argv[i]);assert(f);string l;while(getline(f,l)){replace(l.begin(),l.end(),',',' ');istringstream s(l);string o;Box b;s>>o>>b.vl>>b.vh>>b.ml>>b.mh>>b.rh>>b.dm;assert(s&& (o=="upper"||o=="comp"));b.comp=o=="comp";assert(b.vl>=400000001&&b.vh<7000000000ULL&&b.ml>=2&&b.mh<=243000000&&b.rh<=203338&&b.dm<=12200000);bs.push_back(b);}}
 assert(!bs.empty());int dh=54406;spf.resize(dh+1);for(int i=2;i<=dh;i++)if(!spf[i]){spf[i]=i;if((u64)i*i<=(u64)dh)for(int j=i*i;j<=dh;j+=i)if(!spf[j])spf[j]=i;}
 for(int q:{113,127,181,211,241,281,337,421,631,1009,2521})rest1.emplace_back(q);
 for(int q=3;q<=720721;q+=2)if(720720%(q-1)==0&&5040%(q-1)!=0&&primeSmall(q))rest2.push_back(q);
 Stats total[2]{};auto start=chrono::steady_clock::now();
 #pragma omp parallel
 {
 Res r;
 #pragma omp for schedule(dynamic,1)
 for(int ib=0;ib<(int)bs.size();ib++){auto b=bs[ib];Stats st{};u64 Dlo=max<u64>(3,ceildiv(1000*b.ml,4000+b.dm)),Dhi=b.comp?isq(b.mh-1):isq(b.vh);assert(Dhi<spf.size());if(!(Dlo&1))++Dlo;
  for(u64 D=Dlo;D<=Dhi;D+=2){auto cs=divs((int)D);u64 D2=D*D,F=(D-1)*(D-2),Mc=min(b.mh,D*(4000+b.dm)/1000);
   for(u64 c:cs){u64 Q=F/c,klo=ceildiv(b.ml,c),khi=min(Mc/c,b.comp?b.vh:b.vh/D2);if(klo>khi)continue;
    for(int a:{1,2}){if(gcd(c,(u64)a)>1)continue;u64 kfirst=klo,kstep=1;
     if(b.comp){u64 z=(U)a*Q*(3*D+2)%D2;u64 K0=(z+((4-z%4)%4)*D2)/4;assert(K0>0&&K0<D2&&((U)c*K0)%D2==(u64)a%D2);kfirst=first_residue(max(klo,ceildiv(D2+a,c)),K0,D2);kstep=D2;}
     for(u64 K=kfirst;K<=khi;K+=kstep){u64 M=c*K;if(M<=(u64)a||gcd(M,(u64)a)>1)continue;u64 d0=b.comp?K:D2*K;if(d0>b.vh)continue;u64 hl=ceildiv(b.vl,d0),hh=b.vh/d0;if(hl>hh)continue;u64 step=1,rem=0;
      if(a==1&&(M&1)){if(!(d0&1))continue;step=2;rem=1;}if(a==2){if(!(d0&1))continue;step=4;rem=d0%4;}hl=first_residue(hl,rem,step);if(hl>hh)continue;
      u64 pmask=paritymask(D,M,b.dm);if(!pmask)continue;
      u64 t0=M-a;if(b.comp){assert(t0%D2==0);t0/=D2;if(!t0||t0>=K||Q>=K||gcd(c,t0)>1)continue;}
      else{u64 ainv=a==1?1:(D+1)/2;u64 pmod=(1+D-(M%D)*ainv%D)%D;if(gcd(pmod,D)>1)continue;}
      ++st[BASES];for(u64 h=hl;h<=hh;h+=step){if(b.comp&&gcd(h,D)>1)continue;profile(D,c,t0*h,d0*h,M,a,b.comp,st,r,pmask,b.rh);}
     }
    }
   }
  }
  #pragma omp critical
  {for(int j=0;j<COUNT;j++)total[b.comp][j]+=st[j];cout<<"BOX "<<ib<<" "<<(b.comp?"comp":"upper")<<" "<<b.vl<<".."<<b.vh<<" M="<<b.ml<<".."<<b.mh;for(int j=0;j<COUNT;j++)cout<<" "<<names[j]<<"="<<st[j];cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
 }
 }
 for(int i=0;i<2;i++){cout<<"TOTAL "<<(i?"comp":"upper");for(int j=0;j<COUNT;j++)cout<<" "<<names[j]<<"="<<total[i][j];cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}return (total[0][LEFT]||total[1][LEFT])?4:0;
}
