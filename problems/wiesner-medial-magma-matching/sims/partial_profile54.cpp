#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using R=array<int,6>;using P=array<R,5>;using S=array<int,6>;
int ov(const R&a,const R&b){int s=0;for(int z=0;z<6;z++)s+=min(a[z],b[z]);return s;}
int cost(const R&a){int s=0;for(int x:a)s+=x*(x-1)/2;return s;}
void comps(int n,int i,R &x,vector<R>&out){if(i==5){x[i]=n;out.push_back(x);return;}for(x[i]=0;x[i]<=n;x[i]++)comps(n-x[i],i+1,x,out);}
R perm(const R&a,const S&p){R x;for(int z=0;z<6;z++)x[z]=a[p[z]];return x;}
struct Case{int st;S order;vector<S> g;uint64_t total=0;map<R,uint64_t> patterns;map<R,uint64_t> fullcounts;map<int,uint64_t> pure;};
vector<Case> cases; bool emit_profiles=false; string enc(const R&v);
R h;
vector<R> cand;vector<int> costs;vector<vector<unsigned char>> good;
uint64_t raw=0;P rows;
void leaf(){raw++;P v=rows;sort(v.begin(),v.end());R c{},f{};int np=0;for(auto&r:v){for(int z=0;z<6;z++){if(r[z]>=4){assert(f[z]==0);f[z]=r[z];c[z]=min(10,r[z]);}}np+=*max_element(r.begin(),r.end())==13;}
 for(Case &k:cases){bool ok=true;for(const S& p:k.g){P w;for(int i=0;i<5;i++)w[i]=perm(v[i],p);sort(w.begin(),w.end());if(w<v){ok=false;break;}}
 if(!ok)continue;if(emit_profiles){R H=perm(h,k.order);P w;for(int i=0;i<5;i++)w[i]=perm(v[i],k.order);sort(w.begin(),w.end());cout<<enc(H);for(auto&r:w)cout<<" "<<enc(r);cout<<"\n";}k.total++;k.patterns[perm(c,k.order)]++;k.fullcounts[perm(f,k.order)]++;k.pure[np]++;}
}
void rec(int depth,const vector<int>&opts,int c){int need=5-depth;if(need==0){leaf();return;}for(size_t i=0;i+need<=opts.size();i++){int v=opts[i];if(c+need*costs[v]>352)break;rows[depth]=cand[v];vector<int> next;for(size_t j=i+1;j<opts.size();j++)if(good[v][opts[j]])next.push_back(opts[j]);if(next.size()>=size_t(need-1))rec(depth+1,next,c+costs[v]);}}
string enc(const R&v){string s;for(int x:v)s+=x<10?char('0'+x):char('A'+x-10);return s;}
int main(int argc,char**argv){emit_profiles=argc>1&&string(argv[1])=="--profiles";for(R hh: {R{0,1,3,3,3,3},R{0,2,2,3,3,3}}){h=hh;cases.clear();cand.clear();costs.clear();raw=0;R x;vector<R> all;comps(13,0,x,all);for(auto &r:all)if(ov(h,r)<=3)cand.push_back(r);sort(cand.begin(),cand.end(),[](auto&a,auto&b){if(cost(a)!=cost(b))return cost(a)<cost(b);return a<b;});for(auto&r:cand)costs.push_back(cost(r));good.assign(cand.size(),vector<unsigned char>(cand.size()));for(size_t i=0;i<cand.size();i++)for(size_t j=i+1;j<cand.size();j++)good[i][j]=(ov(cand[i],cand[j])<=3);
 for(int st=0;st<6;st++)if(st==0||h[st]!=h[st-1]){Case k;k.st=st;k.order[0]=st;int j=1;for(int z=0;z<6;z++)if(z!=st)k.order[j++]=z;S p{0,1,2,3,4,5};do{if(p[st]==st&&perm(h,p)==h)k.g.push_back(p);}while(next_permutation(p.begin(),p.end()));cases.push_back(k);}
 vector<int> opts(cand.size());iota(opts.begin(),opts.end(),0);rec(0,opts,cost(h));cerr<<"RAW "<<enc(h)<<" candidates="<<cand.size()<<" raw="<<raw<<"\n";
 for(auto& k:cases){R H=perm(h,k.order);cerr<<"CASE "<<enc(H)<<" total="<<k.total<<" patterns="<<k.patterns.size()<<" full="<<k.fullcounts.size()<<" pure=";for(auto&[q,n]:k.pure)cerr<<q<<":"<<n<<",";cerr<<"\n";if(!emit_profiles)for(auto&[p,n]:k.fullcounts)cout<<enc(H)<<" "<<enc(p)<<" "<<n<<"\n";}
 }}
