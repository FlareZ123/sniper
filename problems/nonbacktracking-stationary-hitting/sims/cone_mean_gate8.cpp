// Exact mean-denominator census for >=3-degree locally uniform cones.
// C++17; prime factorization by trial division with a sieve through max order.
// Default D=16 and full dense-rigidity cutoff; 3<=D<=20 to keep all prime keys in int.
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t;using Mask=uint32_t;using Fac=vector<pair<int,int>>;
vector<int> primes;unordered_map<I,Fac> cache;
int pc(Mask x){return __builtin_popcount(x);}int first(Mask x){return __builtin_ctz(x);}int last(Mask x){return 31-__builtin_clz(x);}
Fac factor(I n){auto it=cache.find(n);if(it!=cache.end())return it->second;I v=n;Fac f;for(int p:primes){if((I)p*p>v)break;if(v%p==0){int e=0;do{v/=p;e++;}while(v%p==0);f.push_back({p,e});}}if(v>1)f.push_back({(int)v,1});cache.emplace(n,f);return f;}
vector<int> divs(int n){vector<int>d{1};for(auto [p,e]:factor(n)){int z=1,k=d.size();for(int j=0;j<e;j++){z*=p;for(int i=0;i<k;i++)d.push_back(z*d[i]);}}sort(d.begin(),d.end());return d;}
struct Group{int p;vector<pair<I,Mask>> v;};
struct Gate{
 int s,k0,D;I maxd;vector<int> divisors;vector<Group> groups;long long nodes=0,means=0;
 Gate(int s0,int D0):s(s0),k0(max(2,s0-1-D0)),D(s0-1-k0),maxd((I)s*(s-1)),divisors(divs(s)){
 vector<map<int,int>> rows(D);for(int i=0;i<D;i++)for(int j=i;j<D;j++)for(auto [p,e]:factor((I)(k0+i)*(k0+j)-1)){rows[i][p]=max(rows[i][p],e);rows[j][p]=max(rows[j][p],e);}
 // The apparent factor k_i in the reciprocal equation cancels because the
 // neighbor counts sum to k_i. Further cancel gcd(k_i-1,L_i).
 for(int i=0;i<D;i++)for(auto [p,e]:factor(k0+i-1))if(rows[i].count(p))rows[i][p]=max(0,rows[i][p]-e);
 map<int,vector<Mask>> by;for(int i=0;i<D;i++)for(auto [p,e]:rows[i])if(e){auto &v=by[p];if((int)v.size()<e)v.resize(e);for(int j=0;j<e;j++)v[j]|=1u<<i;}
 for(auto &[p,v]:by){Group g{p,{}};I q=1;for(Mask m:v){if(pc(m)<3)break;q*=p;g.v.push_back({q,m});}if(!g.v.empty())groups.push_back(move(g));}
 sort(groups.begin(),groups.end(),[](auto&a,auto&b){return pc(a.v[0].second)!=pc(b.v[0].second)?pc(a.v[0].second)<pc(b.v[0].second):a.p>b.p;});
 }
 void go(int start,I d,Mask mask){nodes++;
   int lo=k0+first(mask)+1,hi=k0+last(mask)+1;
   auto it=upper_bound(divisors.begin(),divisors.end(),d/hi);
   for(;it!=divisors.end()&&d>(I)lo*(*it);++it){int c=*it;if(d>=(I)hi*c||gcd(d,(I)c)!=1)continue;I M=(I)(s/c)*d-s;if(M%2)continue;means++;cout<<s<<":"<<M<<":";for(Mask m=mask;m;m&=m-1)cout<<" "<<k0+first(m);cout<<"\n";}
   for(int i=start;i<(int)groups.size();i++)for(auto [q,ms]:groups[i].v){if(d>maxd/q)break;Mask nm=mask&ms;if(pc(nm)<3)break;go(i+1,d*q,nm);}
 }
 void run(){if(D>=3)go(0,1,(1u<<D)-1);}
};
int main(int argc,char**argv){int D=argc>1?atoi(argv[1]):16, start=argc>2?atoi(argv[2]):4,end=argc>3?atoi(argv[3]):100*(D+1)*(D+1)-2;if(D<3||D>20||start<4||end<start||end>100*(D+1)*(D+1)-2)return 2;vector<bool>is(end+1,true);for(int i=2;i<=end;i++)if(is[i]){primes.push_back(i);if((I)i*i<=end)for(int j=i*i;j<=end;j+=i)is[j]=false;}auto t=chrono::steady_clock::now();I nodes=0,means=0;for(int s=start;s<=end;s++){Gate g(s,D);g.run();nodes+=g.nodes;means+=g.means;if(s%1000==0)cerr<<"s="<<s<<" nodes="<<nodes<<" means="<<means<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";}cerr<<"FINAL "<<start<<" "<<end<<" nodes="<<nodes<<" means="<<means<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";}
