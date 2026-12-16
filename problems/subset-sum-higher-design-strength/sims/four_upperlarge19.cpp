// A19: a=4, normalized W=1, complete upper v-1>=4R^2 reconstruction.
// Requires A60's centered_highrank60.cpp (unchanged periodic sieve).
#define main a60_old_main
#include "centered_highrank60.cpp"
#undef main
#include <map>
#include <unordered_map>
using Fac=vector<pair<u64,int>>;
vector<int> primes;
Fac factor64(u64 n){Fac f;for(int p:primes){if((u64)p*p>n)break;if(n<spf.size())break;if(n%p==0){int e=0;while(n%p==0)n/=p,++e;f.push_back({(u64)p,e});}}if(n<spf.size()){while(n>1){u64 p=spf[n];int e=0;while(n%p==0)n/=p,++e;f.push_back({p,e});}}else if(n>1)f.push_back({n,1});return f;}
Fac factz(u64 z){map<u64,int> f;for(u64 x:{z-1,z+1})while(x>1){u64 p=spf[x];++f[p];x/=p;}return Fac(f.begin(),f.end());}
Fac subfac(u64 n,const Fac&f){Fac g;for(auto[p,e]:f){int j=0;while(n%p==0)n/=p,++j;if(j)g.push_back({p,j});}assert(n==1);return g;}
vector<u64> ds(const Fac&f,bool odd=false){vector<u64> a={1};for(auto[p,e]:f){if(odd&&p==2)continue;size_t n=a.size();u64 x=1;for(int j=1;j<=e;j++){x*=p;for(size_t k=0;k<n;k++)a.push_back(a[k]*x);}}return a;}
vector<u64> unitary(u64 J,u64 c,const Fac&fj,const Fac&fm){map<u64,int> f;for(auto[p,e]:subfac(J,fj))f[p]+=e;for(auto[p,e]:subfac(c,fm))f[p]+=e;vector<u64>a={1};for(auto[p,e]:f){u64 x=1;while(e--)x*=p;size_t n=a.size();for(size_t k=0;k<n;k++)a.push_back(a[k]*x);}return a;}
int main(int argc,char**argv){u64 Rcap=49999,zmax=3*Rcap+2,zlo=argc>1?stoull(argv[1]):2,zhi=argc>2?stoull(argv[2]):zmax;assert(zlo>=2&&zhi<=zmax);u64 F15=30+40*Rcap*Rcap+54*Rcap,F15big=30+36*Rcap*Rcap+54*Rcap;
 spf.resize(zmax+6);for(int i=2;i<(int)spf.size();i++)if(!spf[i]){spf[i]=i;primes.push_back(i);if((u64)i*i<spf.size())for(int j=i*i;j<(int)spf.size();j+=i)if(!spf[j])spf[j]=i;}
 for(int q:{113,127,181,211,241,281,337,421,631,1009,2521})rest1.emplace_back(q);for(int q=3;q<=720721;q+=2)if(720720%(q-1)==0&&5040%(q-1)!=0&&primeSmall(q))rest2.push_back(q);
 Stats total{};array<u64,8> counts{};auto st=chrono::steady_clock::now();
 #pragma omp parallel
 {Stats s{};array<u64,8> n{};Res r;unordered_map<u64,Fac> cache;cache.reserve(250000);
 #pragma omp for schedule(dynamic,64)
 for(u64 z=zlo;z<=zhi;z++){u64 w=z*z-1;auto f=factz(z);auto bs=ds(f,true);
  for(u64 b:bs){++n[0];u64 M=b+4;auto it=cache.find(M);if(it==cache.end())it=cache.emplace(M,factor64(M)).first;auto fm=it->second;auto cs=ds(fm);u64 r0=w/b;auto gs=ds(subfac(r0,f),true);
   for(u64 c:cs){++n[1];u64 K=M/c;for(u64 G:gs){++n[2];if(gcd(c,G)>1||G*K%8!=1)continue;u64 t=G*b,J=w/t;bool even=(z&1);if(even){if(J%8)continue;J/=4;}u64 N=c*J;auto ks=unitary(J,c,f,fm);++n[3];
    for(u64 k:ks){u64 other=N/k;if(k>=other)continue;++n[4];u64 D,delta;if(even){D=other-k;delta=2*k;}else{if((other-k)&1)continue;D=(other-k)/2;delta=k;}if(D<3||!(D&1)||gcd(D,delta)>1)continue;U v=(U)D*D*G*K;if(v<=400000000)continue;u64 F=D>=5?F15big:F15;
     if(15*(v-1)*delta>=(U)D*F){++n[5];continue;}if(D>=5&&M>=6*D-8){++n[5];continue;}
     if(delta%M!=2*(D-2)%M&&delta%M!=(M-4*(D-1)%M)%M){++n[6];continue;}if((U)(D-1)*(D-2)%c){++n[7];continue;}assert(v%8==1);U p=1+(U)M*((v-1)/4);assert(p>v+1&&(p&1));if(gcd((u64)(p%D),D)>1)continue;
     ++s[TUPLES];u64 before=s[LEFT];if(p<=UINT64_MAX)check((u64)p,D,c,t,v<=UINT64_MAX?(u64)v:0,M,4,false,s,r);else check(p,D,c,t,v<=UINT64_MAX?(u64)v:0,M,4,false,s,r);if(s[LEFT]>before&&v>UINT64_MAX){
      #pragma omp critical
      cerr<<"EXACT LARGE v="<<str(v)<<" p="<<str(p)<<"\n";}
    }
   }}
  }if(cache.size()>500000)cache.clear();
 }
 #pragma omp critical
 {for(int j=0;j<COUNT;j++)total[j]+=s[j];for(int j=0;j<8;j++)counts[j]+=n[j];}}
 cout<<"four-upper-large z="<<zlo<<".."<<zhi;const char* nm[]={"b","c","G","N","unitary","gap_reject","M_reject","F_reject"};for(int j=0;j<8;j++)cout<<" "<<nm[j]<<"="<<counts[j];for(int j=0;j<COUNT;j++)cout<<" "<<names[j]<<"="<<total[j];cout<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;return total[LEFT]?4:0;
}
