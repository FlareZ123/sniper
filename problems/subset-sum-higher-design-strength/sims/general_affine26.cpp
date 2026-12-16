// Exact, rank-specific affine profile cover, both orientations, arbitrary odd D.
// Necessary conditions: A26 full denominator gate and second norm-coordinate divisor bound.
// Compile: g++ -O3 -std=c++17 -fopenmp general_affine26.cpp -o general_affine26
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using U=__uint128_t;using I=__int128_t;using u64=uint64_t;using Z=boost::multiprecision::cpp_int;
string str(U z){if(!z)return "0";string r;while(z){r+=char('0'+z%10);z/=10;}reverse(r.begin(),r.end());return r;}
u64 pow64(u64 a,u64 n,u64 q){u64 r=1;for(;n;n>>=1,a=(U)a*a%q)if(n&1)r=(U)r*a%q;return r;}
bool mr2(u64 n){assert(n>2&&(n&1));u64 d=n-1;int s=0;while(!(d&1)){d>>=1;++s;}u64 x=pow64(2,d,n);if(x==1||x==n-1)return true;for(int j=1;j<s;j++){x=(U)x*x%n;if(x==n-1)return true;}return false;}
u64 ipow(u64 a,int n){u64 r=1;for(int i=0;i<n;i++){assert((U)r*a<=1000000000);r*=a;}return r;}
Z powZ(Z a,int e){Z r=1;for(;e;e>>=1,a*=a)if(e&1)r*=a;return r;}
vector<int> spf;
vector<pair<int,int>> factor(int n){vector<pair<int,int>> f;while(n>1){int q=spf[n],e=0;while(n%q==0){n/=q;++e;}f.push_back({q,e});}return f;}
vector<u64> divisors(vector<pair<int,int>> f){vector<u64> v={1};for(auto [q,e]:f){size_t n=v.size();u64 x=1;for(int i=1;i<=e;i++){x*=q;for(size_t j=0;j<n;j++)v.push_back(x*v[j]);}}return v;}
u64 mod(I x,u64 m){I y=x%(I)m;return y<0?y+m:y;}
u64 invmod(u64 a,u64 m){assert(m>1);I x=1,y=0;u64 r=a%m,s=m;while(s){u64 q=r/s,t=r%s;r=s;s=t;I z=x-(I)q*y;x=y;y=z;}assert(r==1);return mod(x,m);}
u64 root128(U n){u64 r=sqrtl((long double)n);while((U)r*r>n)--r;while(r!=UINT64_MAX&&(U)(r+1)*(r+1)<=n)++r;return r;}
struct TestMod{u64 q;vector<uint8_t> sq;TestMod(u64 Q):q(Q),sq(Q){for(u64 i=0;i<q;i++)sq[i*i%q]=1;}};
enum{ORDERS,DIVISORS,KVALUES,PARAMETERS,LOWP,INTEGRAL,TRIAL,MR,PROFILE,CRT_REJECT,NORM_REJECT,MOD_REJECT,EXACT,FAILED,NS};
using Stats=array<u64,NS>;
const char*names[NS]={"orders","divisors","Kvalues","parameters","low_p","even_or_nonintegral","trial_composite","mr_witness","profiles","crt_reject","norm_reject","mod_reject","exact_squares_tested","failures"};
struct Rank{int a,R;u64 W,N2,F15,F15big,tmax;Rank(int A,int r):a(A),R(r),W(ipow(a/gcd(a,2),R)),N2(4ULL*R*R),F15(30+40ULL*R*R+54ULL*R),F15big(30+36ULL*R*R+54ULL*R){U t=(U)W*W*(3ULL*R+3)*(3ULL*R+3);assert(t<=UINT64_MAX);tmax=(u64)t;}};
// Minimum nonzero absolute value in the required even congruence class modulo M.
u64 gapM(const Rank&r,u64 D,u64 M){u64 m=lcm(M,2ULL);I S=(r.R%2?-(I)4*r.W*(D-1):(I)2*r.W*(D-2));u64 z=mod(S,m);return z?min(z,m-z):m;}
// All possible v are bounded by this expression. The strict large-v inequality is
// 15*(v-1)*minGap < D W F15; small v<=4R^2. The large-denominator gate is separate.
u64 vcap(const Rank&r,u64 D,u64 M){if(D>=5&&(U)M>=(U)r.W*(6*D-8))return r.N2;U z=(U)D*r.W*(D>=5?r.F15big:r.F15)/(15*gapM(r,D,M))+1;assert(z<=UINT64_MAX);return max(r.N2,(u64)z);}
// The congruence class modulo lcm(M,2,D), exact, for a known residue of p mod D.
struct Cong{I base,step;bool ok;};
Cong congr(const Rank&r,bool comp,u64 D,u64 M,u64 pD){
 if(gcd(pD,D)!=1)return {0,1,false};
 u64 m=lcm(M,2ULL);I S=r.R%2?-(I)4*r.W*(D-1):(I)2*r.W*(D-2);u64 s=mod(S,m);
 u64 q=pow64(invmod(pD,D),r.R,D);I sD=-(I)4*r.W*q;if(!comp&&r.R%2)sD=-sD;u64 target=mod(sD,D);
 u64 g=gcd(m,D);if(s%g!=target%g)return {0,1,false};u64 D1=D/g;
 u64 k=D1==1?0:mod(((I)target-s)/g*invmod((m/g)%D1,D1),D1);
 return {(I)s+(I)m*k,(I)m*D1,true};
}
// Combine the full denominator, parity, and D-unit exact residue for delta.
// For v>4R^2, inspect all possible deltas when the interval is short.
// If too many deltas, skip this additional filter (conservative, never rejects).
int normgate(const Rank&r,bool comp,u64 D,u64 c,u64 t,u64 M,u64 v,U p){
 if(v-1<r.N2)return 0;
 auto cr=congr(r,comp,D,M,p%D);if(!cr.ok)return 1;
 u64 F=D>=5?r.F15big:r.F15;
 U x=(U)D*r.W*F-1;u64 bnd=(u64)(x/(15*(U)(v-1)));if(bnd<2)return 1;
 I z=cr.base,step=cr.step;
 // z in [0,step); choose representative first in [-bnd,bnd].
 I start=z-((z+(I)bnd)/step)*step;if(start<-(I)bnd)start+=step;
 if(start>(I)bnd)return 1;
 if(((I)bnd-start)/step>64)return 0;
 bool any=false;for(I d=start;d<=(I)bnd;d+=step){if(!d)continue;any=true;
  // c(z'^2-W^2)=t*d*(2DW+d); exact signed 128 arithmetic under configured caps.
  I rhs=(I)t*d*((I)2*D*r.W+d);if(rhs%(I)c)continue;
  I Z2=(I)r.W*r.W+rhs/c;if(Z2<0)continue;u64 z0=root128((U)Z2);if((U)z0*z0==(U)Z2&&z0!=r.W)return 0;
 }
 return any?2:1;
}
void check(const Rank&r,bool comp,u64 D,u64 c,u64 t,u64 M,u64 v,const vector<int>&trial,const vector<TestMod>&tests,Stats&st){
 ++st[PARAMETERS];U num=(U)M*(v-1);if(num%r.a){++st[INTEGRAL];return;}U p=1+num/r.a;
 if(p<=10000000){++st[LOWP];return;}if(!(p&1)||p<=v+1){++st[INTEGRAL];return;}
 assert(gcd(c,t)==1&&t<r.tmax);for(int q:trial)if(p%q==0){++st[TRIAL];return;}if(p<=UINT64_MAX&&!mr2((u64)p)){++st[MR];return;}
 ++st[PROFILE];int gate=normgate(r,comp,D,c,t,M,v,p);if(gate){++st[gate==1?CRT_REJECT:NORM_REJECT];return;}
 for(auto& Q:tests){u64 q=Q.q,P=p%q;if(!P){++st[MOD_REJECT];return;}u64 X=pow64(P,r.R-1,q),m=D%q*X%q,cm=c%q,tm=t%q;
  u64 f=(cm*cm%q*P%q*P%q*X%q*X+4*cm*tm%q*((m+q-2)%q)%q*((((P+1)*m)%q+q-2)%q))%q;
  if(!Q.sq[f]){++st[MOD_REJECT];return;}
 }
 ++st[EXACT];Z P=p,X=powZ(P,r.R-1),m=D*X,FZ=Z(c)*c*P*P*X*X+4*Z(c)*t*(m-2)*((P+1)*m-2);assert(FZ>0);Z rt=sqrt(FZ);if(rt*rt==FZ){++st[FAILED];
 #pragma omp critical
 {cerr<<"SQUARE LEFT a="<<r.a<<" R="<<r.R<<" comp="<<comp<<" D="<<D<<" c="<<c<<" M="<<M<<" v="<<v<<" p="<<str(p)<<" t="<<t<<"\n";}}
}
int main(int argc,char**argv){
 if(argc!=4&&argc!=6){cerr<<"usage: general_affine26 A R upper|complement [Dlo Dhi]\n";return 1;}
 int a=atoi(argv[1]),R=atoi(argv[2]);if(a<1||a>1000||R<2||R>30)return 1;Rank r(a,R);string mode=argv[3];bool comp=mode=="complement";if(!comp&&mode!="upper")return 1;
 u64 Lmax=(r.W*r.F15+9)/30+1; // safe upper L=DGK < WF/2 +1/D.
 u64 Dmax=comp?max<u64>(6*r.W,16ULL*R*R):Lmax;
 // Cap resource use, and ensure the arithmetic ranges assumed in normgate.
 if(Dmax>20000000||r.W>1000000||r.tmax>10000000000000000ULL){cerr<<"unsupported large input\n";return 1;}
 int dlo=argc==6?atoi(argv[4]):3,dhi=argc==6?atoi(argv[5]):Dmax;if(dlo<3||dhi>(int)Dmax||dlo>dhi)return 1;if(!(dlo&1))++dlo;
 int mx=max(dhi,1000);spf.resize(mx+1);for(int i=2;i<=mx;i++)if(!spf[i]){spf[i]=i;if((int64_t)i*i<=mx)for(int j=i*i;j<=mx;j+=i)if(!spf[j])spf[j]=i;}
 vector<int>trial;vector<TestMod>tests;for(int q=3;q<=1000;q+=2)if(spf[q]==q){if(q<=199)trial.push_back(q);tests.emplace_back(q);}Stats total{};
 #pragma omp parallel
 {
 Stats st{};
 #pragma omp for schedule(dynamic,32)
 for(int D=dlo;D<=dhi;D+=2){++st[ORDERS];if(gcd(D,a)!=1)continue;auto fs=factor(D-1),ft=factor(D-2);fs.insert(fs.end(),ft.begin(),ft.end());auto cd=divisors(fs);u64 D2=(u64)D*D,F=(u64)(D-1)*(D-2);
  for(u64 c:cd){++st[DIVISORS];if(gcd(c,(u64)a)!=1)continue;
   if(comp){u64 Q=F/c,z=(U)a*Q*(3LL*D+2)%D2,K0=(z+((4-z%4)%4)*D2)/4;assert(K0>0&&K0<D2&&((U)c*K0)%D2==(u64)a%D2);
    u64 cap0=(U)D*r.W*r.F15/30+1;
    u64 Kmax=D>=5?min(cap0,max<u64>(r.N2,r.W*(6ULL*D-8)/c)):cap0;
    for(u64 K=K0;K<=Kmax;K+=D2){++st[KVALUES];U M0=(U)c*K;assert(M0<=UINT64_MAX);u64 M=M0;if(M<=(u64)a||gcd(M,(u64)a)!=1)continue;u64 B=(M-a)/D2;assert((M-a)%D2==0&&B>0&&B<K);
     u64 vmax=min(cap0,vcap(r,D,M));u64 Hmax=min(vmax/K,(r.tmax-1)/B);
     u64 hstep=(M%2?2ULL*a:a),h0=hstep==1?1:invmod(K%hstep,hstep);
     for(u64 H=h0;H<=Hmax;H+=hstep){if(gcd(H,c)!=1||gcd(H,(u64)D)!=1)continue;u64 v=K*H;if(v<2)continue;check(r,true,D,c,B*H,M,v,trial,tests,st);}
    }
   }else{u64 zmax=Lmax/D,zsmall=r.N2/D2;u64 Kmax=D>=5?min(zmax,max<u64>(zsmall,r.W*(6ULL*D-8)/c)):zmax;
    for(u64 K=1;K<=Kmax;K++){++st[KVALUES];u64 M=c*K;if(M<=(u64)a||gcd(M,(u64)a)!=1)continue;u64 b=M-a;u64 pD=mod(1-(I)M*invmod(a%D,D),D);auto cr=congr(r,false,D,M,pD);if(!cr.ok)continue;
     U mind=cr.base?min(cr.base,cr.step-cr.base):cr.step;
     u64 vmax=min(vcap(r,D,M),max(r.N2,(u64)((U)D*r.W*(D>=5?r.F15big:r.F15)/(15*mind))+1));
     u64 zcap=min(zmax,vmax/D2);u64 Gmax=min(zcap/K,(r.tmax-1)/b);
     u64 gstep=(M%2?2ULL*a:a),g0=gstep==1?1:invmod((U)D2*K%gstep,gstep);
     for(u64 G=g0;G<=Gmax;G+=gstep){if(gcd(G,c)!=1)continue;u64 v=D2*G*K;check(r,false,D,c,G*b,M,v,trial,tests,st);}
    }
   }
  }
 }
 #pragma omp critical
 {for(int i=0;i<NS;i++)total[i]+=st[i];}
 }
 cout<<mode<<" a="<<a<<" R="<<R<<" W="<<r.W<<" Dmax="<<Dmax<<" Dlo="<<dlo<<" Dhi="<<dhi;for(int i=0;i<NS;i++)cout<<" "<<names[i]<<"="<<total[i];cout<<"\n";return total[FAILED]?4:0;
}
