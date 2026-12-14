// A19: all-rank a=4 bounded-digit cover; uses A60's exact periodic sieve.
#define main a60_old_main
#include "centered_highrank60.cpp"
#undef main
#include <cmath>
u64 isq19(u64 x){u64 r=sqrtl((long double)x);while((U)r*r>x)--r;while((U)(r+1)*(r+1)<=x)++r;return r;}
u64 cbrt19(U x){u64 r=cbrtl((long double)x);while((U)r*r*r<x)++r;while(r&& (U)(r-1)*(r-1)*(r-1)>=x)--r;return r;}
void profile4(u64 D,u64 c,u64 t,u64 v,U M,bool comp,Stats&st,Res&r){++st[TUPLES];if(gcd(c,t)!=1){++st[GCDREJ];return;}assert(v%8==1&&M%2==1&&M>4);U p=1+M*((v-1)/4);assert(p>v+1&&(p&1));if(p<=10000000){++st[WHEELREJ];return;}if(p<=UINT64_MAX)check((u64)p,D,c,t,v,M,4,comp,st,r);else check(p,D,c,t,v,M,4,comp,st,r);}
int main(int argc,char**argv){
 if(argc!=4&&argc!=6){cerr<<"usage: four_digit19 Vlo Vhi upper|comp [Dlo Dhi]\n";return 1;}
 u64 vl=stoull(argv[1]),vh=stoull(argv[2]);string mode=argv[3];bool comp=mode=="comp";assert(mode=="upper"||comp);assert(200001<=vl&&vl<=vh&&vh<=400000000);
 u64 Dmax=comp?max(4*isq19(vh)+4,cbrt19((U)210*vh*vh)):isq19(vh);u64 dl=argc==6?stoull(argv[4]):3,dh=argc==6?stoull(argv[5]):Dmax;assert(dl>=3&&dl<=dh&&dh<=Dmax);if(!(dl&1))++dl;
 spf.resize(dh+1);for(int i=2;i<=(int)dh;i++)if(!spf[i]){spf[i]=i;if((u64)i*i<=dh)for(int j=i*i;j<=(int)dh;j+=i)if(!spf[j])spf[j]=i;}
 for(int q:{113,127,181,211,241,281,337,421,631,1009,2521})rest1.emplace_back(q);for(int q=3;q<=720721;q+=2)if(720720%(q-1)==0&&5040%(q-1)!=0&&primeSmall(q))rest2.push_back(q);
 Stats total{};auto st=chrono::steady_clock::now();
 #pragma omp parallel
 {Stats s{};Res r;
 #pragma omp for schedule(dynamic,16)
 for(u64 D=dl;D<=dh;D+=2){u64 D2=D*D,F=(D-1)*(D-2);if(!comp&&D2>vh)continue;auto cs=divs(D);
 for(u64 c:cs){if(!(c&1))continue;u64 Q=F/c;
  if(!comp){u64 zlo=(vl+D2-1)/D2,zhi=vh/D2;for(u64 K=1;K<=zhi;K+=2){u64 M=c*K;if(M<=4)continue;u64 gl=(zlo+K-1)/K,gh=zhi/K;for(u64 G=first_residue(gl,K%8,8);G<=gh;G+=8)profile4(D,c,G*(M-4),D2*K*G,M,false,s,r);}}
  else{u64 K0=(U)Q*(3*D+2)%D2;assert(K0>0&&((U)c*K0)%D2==4%D2);u64 kl=(D2+4+c-1)/c;u64 K=first_residue(kl,K0,D2);if(!(K&1))K+=D2;for(;K<=vh;K+=2*D2){U M=(U)c*K;u64 B=(M-4)/D2;if(!B||B>=K||Q>=K||gcd(c,B)>1)continue;assert(M==4+(U)D2*B);u64 hl=(vl+K-1)/K,hh=vh/K;for(u64 H=first_residue(hl,K%8,8);H<=hh;H+=8){if(gcd(H,D)>1)continue;profile4(D,c,B*H,K*H,M,true,s,r);}}}
 }}
 #pragma omp critical
 for(int j=0;j<COUNT;j++)total[j]+=s[j];}
 cout<<mode<<" Vlo="<<vl<<" Vhi="<<vh<<" Dlo="<<dl<<" Dhi="<<dh;for(int j=0;j<COUNT;j++)cout<<" "<<names[j]<<"="<<total[j];cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;return total[LEFT]?4:0;
}
