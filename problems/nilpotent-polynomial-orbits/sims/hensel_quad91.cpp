// Exact finite census using rational root approximation + 3-adic permutation.
// g++ -O3 -std=c++17 -fopenmp hensel_quad91.cpp -lgmpxx -lgmp -o hensel_quad91
// Input: n D X L, then N_0,...,N_n for N=D*P_n. X is inclusive.
// Mode 'small' checks 2<=|a|<L. Mode 'large i J' checks the i-th of J
// disjoint residual-index shards (i=0,...,J-1). Mode 'all' does both.
#include <gmpxx.h>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
#include <cmath>
#include <climits>
#include <numeric>
#include <string>
#include <omp.h>
using namespace std;using ll=long long;using ull=unsigned long long;using I=__int128_t;using U=__uint128_t;
ull mod(I a,ull m){assert(m>0);I r=a%(I)m;return (ull)(r<0?r+m:r);}
ull mul(ull a,ull b,ull m){return (U)a*b%m;}
ull inv(ull a,ull m){if(m==1)return 0;I r=m,s=a%m,u=0,v=1;while(s){I q=r/s,z=r-q*s;r=s;s=z;z=u-q*v;u=v;v=z;}assert(r==1);return mod(u,m);}
ull eval(const vector<ull>&c,ull a,ull m){if(m==1)return 0;ull v=0;for(auto i=c.rbegin();i!=c.rend();i++)v=((U)v*a+*i)%m;return v;}
vector<ull> reduce(const vector<ull>&c,ull m){vector<ull> r;for(ull v:c)r.push_back(v%m);while(r.size()>1&&r.back()==0)r.pop_back();return r;}
vector<ull> derivative(const vector<ull>&c,ull m){vector<ull> r;for(size_t i=1;i<c.size();i++)r.push_back((U)i*c[i]%m);if(r.empty())r.push_back(0);while(r.size()>1&&r.back()==0)r.pop_back();return r;}
struct filter{int p; vector<int> allowed;vector<unsigned char> ok;};
vector<filter> filters(int t,int cap){vector<filter> out;vector<bool> prime(cap+1,true);prime[0]=prime[1]=false;
 for(int p=2;p<=cap;p++)if(prime[p]){for(int j=p+p;j<=cap;j+=p)prime[j]=false;filter f;f.p=p;f.ok.resize(p);
  for(ll a=0;a<p;a++){ll q=(a+p-1)%p,R=0;for(int j=0;j<t-1;j++)R=(R*a+1)%p;ll R1=(R*a+1)%p;
   for(ll k=0;k<p;k++){ll d=k*((a*k+p-1)%p)%p,L=(1+q*(k+p-1))%p;if(d*L%p!=R)continue;ll B=(1+a*q*k)%p;if(B==0&&R1!=0)continue;f.allowed.push_back(a);f.ok[a]=true;break;}
  }out.push_back(f);
 }
 return out;
}
mpz_class rep(ll a,int j){mpz_class r=0;for(int i=0;i<j;i++)r=r*(long)a+1;return r;}
mpz_class f(ll a,const mpz_class&k){return k*(mpz_class((long)a)*k-1)*(1+mpz_class((long)(a-1))*(k-1));}
vector<mpz_class> roots(ll a,int t){auto R=rep(a,t-1);int s=R>0?1:-1;vector<mpz_class> ans;
 for(int k:{-1,1})if(f(a,k)==R)ans.emplace_back(k);
 mpz_class lo=2,hi=2,target=s*R;while(s*f(a,s*hi)<target)hi*=2;
 while(lo<hi){mpz_class m=(lo+hi)/2;if(s*f(a,s*m)<target)lo=m+1;else hi=m;}
 if(s*f(a,s*lo)==target)ans.push_back(s*lo);return ans;
}
void small(int t,ll X){if(X<2){cout<<"SMALL EMPTY\n";return;}auto fs=filters(t,400);
 for(auto&f:fs)if(f.allowed.empty()){cout<<"SMALL empty filter "<<f.p<<" VERIFIED\n";return;}
 auto score=[](auto&f){return -log((double)f.allowed.size()/f.p)/log(f.p);};
 sort(fs.begin(),fs.end(),[&](auto&a,auto&b){return score(a)>score(b);});
 vector<ll> residues{0};ll M=1;vector<filter> remaining;
 for(auto&f:fs){if(residues.size()*f.allowed.size()>2000000||M>LLONG_MAX/2/f.p)continue;
  ll mi=inv(M%f.p,f.p);vector<ll> next;next.reserve(residues.size()*f.allowed.size());
  for(ll r:residues)for(ll a:f.allowed){ll u=r+M*mod((a-r%f.p)*mi,f.p);assert(u>=0&&u<M*f.p);next.push_back(u);}
  M*=f.p;residues.swap(next);if(M>2*X)break;
 }
 for(auto&f:fs)if(M%f.p)remaining.push_back(f);
 sort(remaining.begin(),remaining.end(),[](auto&a,auto&b){return a.allowed.size()*b.p<b.allowed.size()*a.p;});
 ull checked=0,survived=0,hits=0;assert(X<LLONG_MAX/4&&M<LLONG_MAX/2);
 #pragma omp parallel for reduction(+:checked,survived,hits) schedule(static)
 for(size_t j=0;j<residues.size();j++){
  ll r=residues[j];ll start=-X+(ll)mod((I)r+X,M);for(ll a=start;a<=X;){if(a<=-2||a>=2){++checked;bool good=true;for(auto&f:remaining){ll v=a%f.p;if(v<0)v+=f.p;if(!f.ok[v]){good=false;break;}}if(good){++survived;for(auto&k:roots(a,t)){++hits;
   #pragma omp critical
   cout<<"HIT "<<a<<" "<<k<<"\n";}}}if(a>X-M)break;a+=M;}
 }
 cout<<"SMALL t "<<t<<" bound "<<X<<" wheel "<<M<<" residues "<<residues.size()<<" candidates "<<checked<<" surviving "<<survived<<" hits "<<hits<<"\n";assert(hits==0);cout<<"SMALL VERIFIED\n"<<flush;
}
struct entry{ull a,v,id;};
struct Hensel{
 ull M,m1,m2,m3;vector<ull> Q,D3;vector<entry> table;
 Hensel(vector<ull> q,ull m):M(m){
  Q=reduce(q,M);m2=1;while((U)m2*m2<M)m2*=3;assert(M%m2==0);m3=M/m2;
  m1=1;while((U)m1*m1<m2)m1*=3;assert(m2%m1==0);ull m12=m2/m1;
  auto Q2=reduce(Q,m2),D12=derivative(Q,m12);D3=derivative(Q,m3);
  table.resize(m1,{ULLONG_MAX,0,0});
  for(ull a=0;a<m1;a++){ull v=eval(Q2,a,m2),t=v%m1;assert(table[t].a==ULLONG_MAX);ull d=eval(D12,a,m12);table[t]={a,v,inv(d,m12)};}
  for(auto&e:table)assert(e.a!=ULLONG_MAX);
 }
 ull solve(ull t)const{
  assert(t<M);const auto&e=table[t%m1];I diff=(I)(t%m2)-e.v;assert(diff%m1==0);
  ull a=e.a+m1*mul(mod(diff/m1,m2/m1),e.id,m2/m1);assert(a<m2);
  ull v=eval(Q,a,M);diff=(I)t-v;assert(diff%m2==0);ull d=eval(D3,a%m3,m3);ull j=mul(mod(diff/m2,m3),inv(d,m3),m3);
  ull b=a+m2*j;assert(b<M);return b;
 }
};
int main(int argc,char**argv){
 int n;ull D;ll X,L;assert(bool(cin>>n>>D>>X>>L));assert(n>=2&&X>=2&&L>=16&&L<=X+1&&D>0);int t=3*n+4;
 vector<ull>N(n+1);for(auto&c:N)assert(bool(cin>>c));assert(N[n]==D&&N[0]%3!=0);ull g=D;for(int j=1;j<=n;j++)g=gcd(g,N[j]);assert(g>1&&g<D);ull M=D/g;
 vector<ull>Q(n+1);for(int j=1;j<=n;j++){assert(N[j]%g==0);Q[j]=N[j]/g;}assert(Q[1]%3!=0);for(int j=2;j<=n;j++)assert(Q[j]%3==0);ull m=M;while(m%3==0)m/=3;assert(m==1);
 string mode=argc>1?argv[1]:"all";assert(mode=="small"||mode=="large"||mode=="all");
 cout<<"n "<<n<<" t "<<t<<" D "<<D<<" g "<<g<<" M "<<M<<" X "<<X<<" L "<<L<<"\n"<<flush;
 if(mode!="large")small(t,min(X,L-1));if(mode=="small"||L>X)return 0;
 Hensel h(Q,M);ull R=(D-1)/(ull)L;I first=-(I)R+mod((I)N[0]+R,g);ull count=first>(I)R?0:(ull)(((I)R-first)/g+1);
 int part=argc>2?atoi(argv[2]):0,parts=argc>3?atoi(argv[3]):1;assert(0<=part&&part<parts);
 ull start=(U)count*part/parts,end=(U)count*(part+1)/parts;
 cout<<"LARGE residuals "<<count<<" shard "<<part<<"/"<<parts<<" indices "<<start<<".."<<end<<" m1 "<<h.m1<<" m2 "<<h.m2<<"\n"<<flush;
 ull tested=0,hits=0;
 #pragma omp parallel for reduction(+:tested,hits) schedule(static)
 for(ull i=start;i<end;i++){
  I r=first+(I)i*g;assert(r&&r>=-(I)R&&r<=(I)R&&(r-(I)N[0])%g==0);
  ull target=mod((r-(I)N[0])/g,M),a0=h.solve(target);ull ar=(ull)(r<0?-r:r);ll Ux=(ll)min((ull)X,(D-1)/ar);if(Ux<L)continue;
  for(int s:{1,-1}){ll low=s>0?L:-Ux,high=s>0?Ux:-L;
   for(I a=(I)low+mod((I)a0-low,M);a<=high;a+=M){++tested;ll aa=(ll)a;
    assert((U)llabs(aa)*ar<D&&eval(h.Q,mod(a,M),M)==target);
    mpz_class num=0;for(auto j=N.rbegin();j!=N.rend();j++)num=num*(long)aa+(unsigned long)*j;
    assert(r>=LLONG_MIN&&r<=LLONG_MAX);num-=(long)r;assert(num%(unsigned long)D==0);mpz_class k=num/(unsigned long)D;
    if(k!=0&&f(aa,k)==rep(aa,t-1)){++hits;
     #pragma omp critical
     cout<<"HIT "<<aa<<" "<<k<<"\n";
    }
   }
  }
 }
 cout<<"LARGE t "<<t<<" shard "<<part<<"/"<<parts<<" indices "<<start<<".."<<end<<" tested "<<tested<<" hits "<<hits<<"\n";assert(hits==0);cout<<"LARGE VERIFIED\n"<<flush;
}
