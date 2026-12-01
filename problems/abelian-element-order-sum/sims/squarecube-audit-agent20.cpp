#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using U=uint64_t; using W=__uint128_t;
using Part=std::vector<int>;
struct Local { W value; Part part; };
struct State { W value; U index; };
struct Counts { U single=0, multi=0, singleTypes=0, multiTypes=0, pairs=0; };
std::string str(W x) { if(!x)return "0"; std::string s; while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s; }
U root(U n,int k){ U lo=0,hi=1; auto fits=[&](U x){ W y=1; for(int j=0;j<k;j++){y*=x;if(y>n)return false;}return true;};while(fits(hi))hi*=2;while(hi-lo>1){U m=lo+(hi-lo)/2;if(fits(m))lo=m;else hi=m;}return lo; }
std::vector<std::vector<Part>> parts;
void makeparts(int r,int maxp,Part& v,std::vector<Part>& out){if(!r){out.push_back(v);return;}for(int p=std::min(r,maxp);p>=1;--p){v.push_back(p);makeparts(r-p,p,v,out);v.pop_back();}}
std::map<std::pair<int,int>,std::vector<Local>> cache;
const std::vector<Local>& local(int p,int e){auto key=std::make_pair(p,e);auto it=cache.find(key);if(it!=cache.end())return it->second;std::vector<W> pow(e+1,1);for(int i=1;i<=e;i++)pow[i]=pow[i-1]*p;std::vector<Local> l;for(auto& part:parts[e]){W v=1, prev=1;for(int j=1;j<=part[0];j++){int s=0;for(int z:part)s+=std::min(j,z);W cur=pow[s];v+=pow[j]*(cur-prev);prev=cur;}l.push_back({v,part});}return cache.emplace(key,std::move(l)).first->second;}
std::vector<std::pair<int,int>> factor(U a,const std::vector<int>& spf){std::vector<std::pair<int,int>> f;while(a>1){int p=spf[a],e=0;do {a/=p;e++;}while(a>1&&spf[a]==p);f.emplace_back(p,e);}return f;}
void decode(U idx,const std::vector<std::pair<int,int>>& f,const std::vector<const std::vector<Local>*>& ls){for(size_t i=0;i<f.size();i++){const auto& l=*ls[i];const auto& p=l[idx%l.size()].part;idx/=l.size();std::cout<<f[i].first<<"^(";for(size_t j=0;j<p.size();j++)std::cout<<(j?",":"")<<p[j];std::cout<<") ";}if(idx)throw std::runtime_error("decode overflow");}
int main(int argc,char**argv){U B=argc>1?std::stoull(argv[1]):1000000000000ULL;if(B<2||B>10000000000000ULL)throw std::runtime_error("bound must be in [2,10^13]");const U N=21069103104ULL;U sq=root(B,2), cb=root(B,3);int maxe=0;for(U x=B;x>=2;x/=2)maxe++;parts.resize(maxe+1);for(int e=1;e<=maxe;e++){Part v;makeparts(e,e,v,parts[e]);}
std::vector<int> spf(sq+1);for(U i=2;i<=sq;i++)if(!spf[i]){spf[i]=i;if(i<=sq/i)for(U j=i*i;j<=sq;j+=i)if(!spf[j])spf[j]=i;}
std::vector<State> states;std::vector<const std::vector<Local>*> ls;Counts cnt[4];U bcount=0;
for(U b=1;b<=cb;b++){auto fb=factor(b,spf);bool squarefree=true;for(auto [p,e]:fb)if(e!=1)squarefree=false;if(!squarefree)continue;++bcount;U b3=b*b*b,lim=root(B/b3,2);for(U a=1;a<=lim;a++){U n=a*a*b3;if(n==1)continue;auto fa=factor(a,spf);for(auto& pe:fa)pe.second*=2;for(auto [p,e]:fb){auto it=std::lower_bound(fa.begin(),fa.end(),std::make_pair(p,0));if(it!=fa.end()&&it->first==p)it->second+=3;else fa.insert(it,{p,3});}if(fa.empty())throw std::runtime_error("empty factor list");U rebuilt=1;for(auto [p,e]:fa){if(e<2)throw std::runtime_error("not powerful");for(int k=0;k<e;k++)rebuilt*=p;}if(rebuilt!=n)throw std::runtime_error("factor error");
int bin=n<=N?0:n<=5*N?1:n<=1000000000000ULL?2:3;auto& c=cnt[bin];if(fa.size()==1)c.single++;else c.multi++;ls.clear();U total=1;for(auto [p,e]:fa){auto& l=local(p,e);ls.push_back(&l);total*=l.size();}if(fa.size()==1)c.singleTypes+=total;else c.multiTypes+=total;
// Distinct local partitions are retained even when their values agree.
// Fill mixed-radix positions with the first component least significant.
states.resize(total);states[0]={1,0};U len=1;for(auto lp:ls){const auto& l=*lp;for(size_t j=1;j<l.size();j++)for(U k=0;k<len;k++)states[k+len*j]={states[k].value*l[j].value,k+len*j};for(U k=0;k<len;k++){states[k].value*=l[0].value;states[k].index=k;}len*=l.size();}if(len!=total)throw std::runtime_error("state size");
std::sort(states.begin(),states.end(),[](const State& x,const State& y){return x.value<y.value||(x.value==y.value&&x.index<y.index);});for(U i=0;i<total;){U j=i+1;while(j<total&&states[j].value==states[i].value)j++;if(j-i>1){c.pairs+=(j-i)*(j-i-1)/2;std::cout<<"COLLISION n="<<n<<" psi="<<str(states[i].value)<<" size="<<j-i<<"\n";for(U z=i;z<j;z++){decode(states[z].index,fa,ls);std::cout<<"\n";}}i=j;}
}}
std::cout<<"B="<<B<<" squarefree_b="<<bcount<<"\n";for(int i=0;i<4;i++){auto c=cnt[i];std::cout<<"bin="<<i<<" single="<<c.single<<" multi="<<c.multi<<" singleTypes="<<c.singleTypes<<" multiTypes="<<c.multiTypes<<" pairs="<<c.pairs<<"\n";} }
