#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std; using U=uint64_t; using W=__uint128_t;
string dec(W x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct Local { W psi; vector<int> part; };
struct Factor { U p; int e; U pe; const vector<Local>* vals; };
map<pair<U,int>,vector<Local>> cache;
const vector<Local>& vals(U p,int e){auto key=make_pair(p,e);auto it=cache.find(key);if(it!=cache.end())return it->second;vector<Local> out;vector<int> a;vector<W> pw(e+1,1);for(int i=1;i<=e;i++)pw[i]=pw[i-1]*p;
 auto rec=[&](auto&& self,int left,int cap)->void{if(!left){W z=1,prev=1;for(int j=1;j<=a[0];j++){int s=0;for(int k:a)s+=min(j,k);W curr=pw[s];z+=pw[j]*(curr-prev);prev=curr;}out.push_back({z,a});return;}for(int k=min(left,cap);k>=1;k--){a.push_back(k);self(self,left-k,k);a.pop_back();}};rec(rec,e,e);return cache.emplace(key,move(out)).first->second;}
struct Item{W psi; U idx;};
vector<U> primes;vector<Factor> fs;U limit,best,orders=0,types=0,lower=0,collisions=0,primitive=0;vector<U> counts(20),typecounts(20);vector<Item> items;
void report(U n,Item a,Item b){cout<<"collision N="<<n<<" psi="<<dec(a.psi)<<"\n";for(U index:{a.idx,b.idx}){for(auto f:fs){auto &v=*f.vals;auto &x=v[index%v.size()];index/=v.size();cout<<f.p<<"^"<<f.e<<": (";for(int k:x.part)cout<<k<<",";cout<<") psi="<<dec(x.psi)<<"; ";}cout<<"\n";}cout.flush();}
void check(U n){if(fs.size()<2 || n<=lower)return;orders++;counts[fs.size()]++;U num=1;for(auto &f:fs)num*=f.vals->size();types+=num;typecounts[fs.size()]+=num;items.clear();items.push_back({1,0});U stride=1;for(auto &f:fs){auto &v=*f.vals;size_t old=items.size();items.resize(old*v.size());for(size_t j=1;j<v.size();j++)for(size_t i=0;i<old;i++)items[j*old+i]={items[i].psi*v[j].psi,items[i].idx+stride*j};for(size_t i=0;i<old;i++)items[i].psi*=v[0].psi;stride*=v.size();}assert(items.size()==num);sort(items.begin(),items.end(),[](auto a,auto b){return a.psi<b.psi;});for(size_t i=0;i<items.size();){size_t j=i+1;while(j<items.size()&&items[j].psi==items[i].psi)j++;for(size_t u=i;u<j;u++)for(size_t v=u+1;v<j;v++){collisions++;U x=items[u].idx,y=items[v].idx,reduced=n;for(auto &f:fs){U m=f.vals->size();if(x%m==y%m)reduced/=f.pe;x/=m;y/=m;}if(reduced==n)primitive++;report(n,items[u],items[v]);cout<<"reduced="<<reduced<<"\n";best=min(best,n);}i=j;}}
void dfs(U n,size_t start){if(n>limit)return;check(n);for(size_t i=start;i<primes.size();i++){U p=primes[i];if(p>limit/n/p)break;U pe=p*p;for(int e=2;pe<=limit/n;e++){// avoid huge prime-only values that cannot be extended
if(!fs.empty() || (i+1<primes.size() && primes[i+1]<=limit/n/pe/primes[i+1])){fs.push_back({p,e,pe,&vals(p,e)});dfs(n*pe,i+1);fs.pop_back();}if(pe>limit/n/p)break;pe*=p;}}}
int main(int argc,char**argv){limit=argc>1?stoull(argv[1]):21069103104ULL;lower=argc>2?stoull(argv[2]):0;best=limit+1;U root=0;while((root+1)<=limit/(root+1))root++;vector<bool> sieve(root+1,true);for(U p=2;p<=root;p++)if(sieve[p]){primes.push_back(p);if(p<=root/p)for(U q=p*p;q<=root;q+=p)sieve[q]=false;}dfs(1,0);cout<<"limit="<<limit<<" orders="<<orders<<" types="<<types<<" lower="<<lower<<" collisions="<<collisions<<" primitive="<<primitive<<" best="<<(best<=limit?to_string(best):"none")<<"\n";for(size_t i=2;i<counts.size();i++)if(counts[i])cout<<"support="<<i<<" orders="<<counts[i]<<" types="<<typecounts[i]<<"\n";}
