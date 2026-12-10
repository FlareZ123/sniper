// Exact quotient-19 exponent sieve. All input factorizations must first be
// certified by q19_core_cert111.py; see accompanying proof. No primality
// decision from a heuristic. GMP is used only for exact divisors/residues.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
using ll=long long; using Z=mpz_class;
ll pw(ll a,ll n,ll m){ll z=1;while(n){if(n&1)z=(__int128)z*a%m;a=(__int128)a*a%m;n>>=1;}return z;}
int mod(ll a,int p){a%=p;return a<0?a+p:a;}
int red(const Z&z,int p){return mpz_fdiv_ui(z.get_mpz_t(),p);}
using Factor=vector<pair<Z,int>>;
struct Div{Z v;uint64_t mask;};
vector<Div> divisors(const Factor&f,bool restricted){
 assert(f.size()<64);vector<Div> out={{Z(1),0}};
 for(int i=0;i<(int)f.size();i++){
  const auto &[p,e]=f[i];int n=out.size();Z z=1;
  for(int j=1;j<=e;j++){z*=p;if(restricted&&(p==2||p==19)&&j<e)continue;
   for(int l=0;l<n;l++)out.push_back({out[l].v*z,out[l].mask|(1ULL<<i)});
  }
 }return out;
}
struct Core{
 int m,sg;Z a;vector<Div> B,K;uint64_t two,nineteen;map<int,bool> cache;
 Core(int mm,int ss,const Factor&N,const Factor&M):m(mm),sg(ss){
  mpz_ui_pow_ui(a.get_mpz_t(),3,m);a*=sg;B=divisors(N,false);K=divisors(M,true);two=0;nineteen=0;
  for(int i=0;i<(int)M.size();i++){if(M[i].first==2)two=1ULL<<i;if(M[i].first==19)nineteen=1ULL<<i;}
  assert(two);
 }
 bool permitted(int eps,uint64_t k,uint64_t c)const{
  if(sg==-1&&eps!=1)return false;
  if(sg==1&&m%2&&eps!=-1)return false;
  if((k&c)||!((k|c)&two))return false;
  if(red(a,4)==3&&!(k&two))return false;
  int a19=red(a,19);
  if(a19==1)return eps==1;
  if(eps==1)return bool(k&nineteen)&&!(c&nineteen);
  return !(k&nineteen)&&bool(c&nineteen)==(a19==18);
 }
 bool feasible(int p){
  auto it=cache.find(p);if(it!=cache.end())return it->second;
  assert(p>=5&&p!=19);int aa=red(a,p),q=mod(aa-1,p),A=mod((ll)aa*q,p);
  int iv=A?pw(A,p-2,p):0;assert(!A||mod((ll)A*iv,p)==1);
  vector<int> head(p,-1),next(K.size());
  for(int i=0;i<(int)K.size();i++){int r=red(K[i].v,p);next[i]=head[r];head[r]=i;}
  for(auto &b:B)for(int eps:{-1,1}){
   if(sg==-1&&eps!=1)continue;if(sg==1&&m%2&&eps!=-1)continue;
   int rhs=mod(red(b.v,p)-eps,p);
   if(!A){
    if(rhs)continue;
    for(auto &k:K){int c=mod((ll)sg*(mod((ll)aa*red(k.v,p),p)-eps),p);
     for(int j=head[c];j!=-1;j=next[j])if(permitted(eps,k.mask,K[j].mask))return cache[p]=true;
    }
   }else{
    int k=mod((ll)rhs*iv,p),c=mod((ll)sg*(mod((ll)aa*k,p)-eps),p);
    for(int i=head[k];i!=-1;i=next[i])for(int j=head[c];j!=-1;j=next[j])if(permitted(eps,K[i].mask,K[j].mask))return cache[p]=true;
   }
  }
  return cache[p]=false;
 }
};
int main(int argc,char**argv){
 int S=argc>1?stoi(argv[1]):562518,P=argc>2?stoi(argv[2]):10000000;
 assert(S>=1&&S<=562518&&P>=73&&P<=100000000);int L=max(S,P);
 vector<int> spf(L+1);for(int i=2;i<=L;i++)if(!spf[i]){spf[i]=i;if((ll)i*i<=L)for(ll j=(ll)i*i;j<=L;j+=i)spf[j]=i;}
 vector<char> pos(S+1,1),neg(S+1,1);pos[0]=neg[0]=0;
 int primes=0,bad=0;
 for(int p=5;p<=P;p++)if(spf[p]==p&&p!=73&&pw(73,p/2,p)==p-1){++bad;int d=p-1,t=d;while(t>1){int q=spf[t];while(d%q==0&&pw(3,d/q,p)==1)d/=q;while(t%q==0)t/=q;}assert(pw(3,d,p)==1);if(d<=2*S){++primes;for(int s=d;s<=S;s+=d)pos[s]=0;if(d%2==0){assert(pw(3,d/2,p)==p-1);for(int s=d/2;s<=S;s+=d)neg[s]=0;}}}
 int x=1;for(int s=1;s<=S;s++){x=x*3%5329;if(x==1)pos[s]=0;if(x==5328)neg[s]=0;}
 auto report=[&](string l){int p=accumulate(pos.begin(),pos.end(),0),n=accumulate(neg.begin(),neg.end(),0);cout<<l<<" positive="<<p<<" negative="<<n<<" total="<<p+n<<"\n";};
 cout<<"bad primes "<<bad<<" with bounded order "<<primes<<"\n";report("prime order sieve");
 // Unit quadratic character of Phi_d(3), by multiplicative inversion.
 vector<int> chi(2*S+1,1);for(int d=1;d<=2*S;d++){ll M=73,r;while(!(r=(pw(3,d,M)+M-1)%M)){M*=73;assert(M<1000000000);}while(r%73==0)r/=73;ll z=pw(r%73,36,73);assert(z==1||z==72);chi[d]=(z==1?1:-1);}
 for(int d=1;d<=2*S;d++)if(chi[d]==-1){for(int j=2*d;j<=2*S;j+=d)chi[j]*=-1;if(d<=S)for(int j=d;j<=S;j+=d)pos[j]=0;if(d%2==0)for(int j=d/2;j<=S;j+=d)neg[j]=0;}
 report("cyclotomic character sieve");
 map<pair<int,int>,Core> cores;int num;cin>>num;assert(num>0);
 for(int i=0;i<num;i++){int m,sg,n,z;cin>>m>>sg>>n>>z;assert(m>=1&&(sg==1||sg==-1)&&n>0&&z>0);Factor N(n),M(z);for(auto &[p,e]:N)cin>>p>>e;for(auto &[p,e]:M)cin>>p>>e;assert(cores.emplace(make_pair(m,sg),Core(m,sg,N,M)).second);}
 map<pair<int,int>,int> counts,removed;int tried=0;
 for(int s=1;s<=S;s++){
  if(!pos[s]&&!neg[s])continue;int t=s;vector<pair<int,int>> reductions;
  while(t>1){int p=spf[t],m=s;while(t%p==0)t/=p;while(m%p==0)m/=p;if(p>=5&&p!=19)reductions.emplace_back(p,m);}
  for(int sg:{-1,1}){char &ok=sg==1?pos[s]:neg[s];if(!ok)continue;
   for(auto [p,m]:reductions){auto it=cores.find({m,sg});if(it==cores.end())continue;++tried;++counts[{m,sg}];if(!it->second.feasible(p)){ok=0;++removed[{m,sg}];break;}}
  }
 }
 report("descent sieve");cout<<"attempts "<<tried<<"\n";
 for(auto [key,n]:counts)cout<<"core "<<key.first<<" sign "<<key.second<<" attempts "<<n<<" eliminated "<<removed[key]<<"\n";
 if(argc>3){for(int s=1;s<=S;s++){if(pos[s])cout<<"RESIDUAL "<<s<<" 1\n";if(neg[s])cout<<"RESIDUAL "<<s<<" -1\n";}}
}
