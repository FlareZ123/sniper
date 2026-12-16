// A19: a=4 normalized exact upper minimal-displacement cover, no floating point rejection.
#include <bits/stdc++.h>
#include <omp.h>
using namespace std; using u64=uint64_t; using U=__uint128_t;
const u64 VLO=400000001, VHI=2960100072ULL, RLO=10000, RHI=102965;
const u64 CS=1000000000000ULL, SS=1000000000ULL;
vector<int> spf,pr;
string su(U x){if(!x)return"0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
u64 isq(U x){u64 r=(u64)sqrtl((long double)x);while((U)r*r>x)--r;while((U)(r+1)*(r+1)<=x)++r;return r;}
u64 mp(u64 a,u64 b,u64 m){return (U)a*b%m;}
u64 pw(u64 a,u64 n,u64 m){u64 r=1%m;for(a%=m;n;n>>=1,a=mp(a,a,m))if(n&1)r=mp(r,a,m);return r;}
vector<pair<u64,int>> factor(u64 n){vector<pair<u64,int>> f;for(int p:pr){if((u64)p*p>n)break;if(n<(u64)spf.size())break;if(n%(u64)p==0){int e=0;while(n%p==0)n/=p,++e;f.push_back({(u64)p,e});}}
 if(n<(u64)spf.size()){while(n>1){u64 p=spf[n];int e=0;while(n%p==0)n/=p,++e;f.push_back({p,e});}}else if(n>1)f.push_back({n,1});return f;}
vector<u64> divs(const vector<pair<u64,int>>&f){vector<u64>a={1};for(auto [q,e]:f){size_t n=a.size();u64 p=1;for(int k=1;k<=e;k++){p*=q;for(size_t j=0;j<n;j++)a.push_back(a[j]*p);}}return a;}
vector<pair<u64,int>> factw(u64 z){map<u64,int> f;f[2]=-3;for(u64 x:{z-1,z+1})while(x>1){u64 q=spf[x];++f[q];x/=q;}vector<pair<u64,int>> g;for(auto [q,e]:f){assert(e>=0);if(e)g.push_back({q,e});}return g;}
vector<u64> divr(u64 r,const vector<pair<u64,int>>& f){vector<pair<u64,int>>g;for(auto [q,e]:f){int j=0;while(r%q==0)r/=q,++j;if(j)g.push_back({q,j});}assert(r==1);return divs(g);}
// atanh(sqrt((D-2)/(2(D-1)))) = arcosh(3-4/D)/2.
// Each term in the 60-term series has an integer outward enclosure; tail < 1/CS.
pair<u64,u64> cd(u64 D){u64 n=D-2,m=2*(D-1),lo=isq((U)CS*CS*n/m),hi=lo+1,L=0,H=0;for(int j=0;j<60;j++){u64 k=2*j+1;L+=lo/k;H+=(hi+k-1)/k;lo=(U)lo*n/m;hi=((U)hi*n+m-1)/m;}return {L,H+1};}
vector<pair<u64,u64>> ctab;
pair<u64,u64> rankwin(u64 D,u64 v,u64 a,u64 b){u64 M=a+b;auto [cl,ch]=ctab[D];U q=(U)(v-1)*SS*SS+(U)a*v*SS*SS/b;u64 s=isq(q);U den=(U)CS*SS*b;U low=(U)cl*s*b,high=(U)ch*(s+1)*b;U rad=(U)M*CS*SS;u64 L=low>rad?(u64)((low-rad)/den)+1:0;u64 H=(u64)((high+rad-1)/den);return {max(L,RLO),min(H,RHI)};}
enum{ZCNT,BDIV,PAIR,FSQ,PROFILE,PARITY,UNIT,SC,DC,PC,LEFT,NCT};
const char*names[]={"z","b","cQ_pairs","F_square","profile","parity","unit","SC_rank","D_rank","p_rank","left"};
int main(int argc,char**argv){u64 zm=isq(1+8*VHI),zl=argc>1?stoull(argv[1]):3,zh=argc>2?stoull(argv[2]):zm;if(!(zl&1))++zl;zh=min(zh,zm);u64 dmax=isq(VHI);spf.resize(zm+2);for(int i=2;i<(int)spf.size();i++)if(!spf[i]){spf[i]=i;pr.push_back(i);if((u64)i*i<spf.size())for(int j=i*i;j<(int)spf.size();j+=i)if(!spf[j])spf[j]=i;}ctab.resize(dmax+1);for(u64 D=3;D<=dmax;D+=2)ctab[D]=cd(D);
 array<u64,NCT> total{};auto st=chrono::steady_clock::now();
 #pragma omp parallel
 {
 array<u64,NCT> n{}; // Factorization cache local to each worker. Small arguments use SPF anyway.
 unordered_map<u64,vector<u64>> cache;cache.reserve(200000);
 #pragma omp for schedule(dynamic,64)
 for(u64 z=zl;z<=zh;z+=2){u64 w=(z*z-1)/8;if(w*45<2*VLO)continue;++n[ZCNT];auto f=factw(z);auto bs=divs(f);
  for(u64 b:bs){++n[BDIV];u64 r=w/b;auto qs=divr(r,f);
   for(u64 a:{4ULL}){if(gcd(a,b)>1)continue;u64 M=a+b;auto it=cache.find(M);if(it==cache.end())it=cache.emplace(M,divs(factor(M))).first;const auto &cs=it->second;
    for(u64 Q:qs){u64 G=r/Q;for(u64 c:cs){++n[PAIR];if(c*Q>VHI)continue;u64 F=c*Q,h=1+4*F;u64 k=isq(h);if(k*k!=h)continue;u64 D=(k+3)/2;if(D<3||!(D&1)||D>dmax||(D-1)*(D-2)!=F)continue;++n[FSQ];u64 K=M/c;if(gcd(c,G)>1||gcd(c,D)>1)continue;U vv=(U)D*D*G*K;if(vv<VLO||vv>VHI)continue;u64 v=(u64)vv;++n[PROFILE];if(v%8!=1)continue;U pp=1+(U)M*((v-1)/a);if(!(pp&1)||pp<=v+1||pp>UINT64_MAX)continue;u64 p=(u64)pp;++n[PARITY];if(gcd(p,D)>1)continue;++n[UNIT];auto [L,H]=rankwin(D,v,a,b);if(L&1)++L;for(u64 R=L;R<=H;R+=2){if(R%3==2)continue;if(v>4*R*R)continue;U e=2*((U)R*((U)D*z+2)-D);if(e%K)continue;++n[SC];if(pw(p,R,D)!=1%D)continue;++n[DC];u64 Y=3*D-4;u64 q0=mp(4/a,b,p),m1=mp(mp(D,M,p),z,p),m2=mp(b,Y,p);u64 d=(m1>=m2?m1-m2:p-(m2-m1));if(mp(pw(q0,R,p),d,p)!=(U)8*b%p)continue;++n[PC];++n[LEFT];
     #pragma omp critical
     cerr<<"SURVIVOR D="<<D<<" a="<<a<<" b="<<b<<" c="<<c<<" G="<<G<<" K="<<K<<" v="<<v<<" p="<<p<<" R="<<R<<" Z="<<z<<"\n";
    }
   }}
  }
  // Avoid unbounded cache memory. Eviction cannot change a mathematical test.
  if(cache.size()>500000)cache.clear();
 }}
 #pragma omp critical
 for(int i=0;i<NCT;i++)total[i]+=n[i];
 }
 cout<<"upper-min z="<<zl<<".."<<zh;for(int i=0;i<NCT;i++)cout<<" "<<names[i]<<"="<<total[i];cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<"\n";return total[LEFT]?4:0;}
