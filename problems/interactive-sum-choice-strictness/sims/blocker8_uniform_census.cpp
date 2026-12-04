#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using namespace std;
int k,w[8];
vector<int> unpack(uint64_t a,int n){vector<int> r;for(int i=0;i<n;i++)r.push_back((a>>(8*i))&255);return r;}
uint64_t pack(vector<int>r){sort(r.begin(),r.end());uint64_t a=0;for(int i=(int)r.size()-1;i>=0;i--)a=(a<<8)|r[i];return a;}
struct Sig{int b;array<int,8> pair{};bool operator<(const Sig& s)const{return b<s.b||(b==s.b&&pair<s.pair);}bool operator==(const Sig&s)const{return b==s.b&&pair==s.pair;}};
uint64_t canon(const vector<int>&r){
 int n=r.size();unsigned cols[8]={};int base[8];for(int j=0;j<k;j++){for(int i=0;i<n;i++)if(r[i]>>j&1)cols[j]|=1<<i;base[j]=16*w[j]+__builtin_popcount(cols[j]);}
 array<Sig,8> sig;array<int,8> order;for(int i=0;i<k;i++){order[i]=i;sig[i].b=base[i];for(int j=0;j<k;j++)sig[i].pair[j]=16*base[j]+__builtin_popcount(cols[i]&cols[j]);sort(sig[i].pair.begin(),sig[i].pair.begin()+k);}
 sort(order.begin(),order.begin()+k,[&](int a,int b){return sig[a]<sig[b];});
 uint64_t best=~0ull;
 auto eval=[&](){int rr[8]={};for(int j=0;j<k;j++){unsigned c=cols[order[j]];while(c){int i=__builtin_ctz(c);c&=c-1;rr[i]|=1<<j;}}sort(rr,rr+n);uint64_t v=0;for(int i=n-1;i>=0;i--)v=(v<<8)|rr[i];best=min(best,v);};
 auto go=[&](auto&&self,int i)->void{if(i==k){eval();return;}int j=i+1;while(j<k&&sig[order[i]]==sig[order[j]])j++;
   // Identical incidence columns need not be permuted among themselves.
   sort(order.begin()+i,order.begin()+j,[&](int a,int b){return cols[a]<cols[b];});
   do{self(self,j);}while(next_permutation(order.begin()+i,order.begin()+j,[&](int a,int b){return cols[a]<cols[b];}));
 };go(go,0);return best;
}

using Counts=array<int,4>; // cumulative counts through size 5
bool dominates(const Counts&a,const Counts&b){for(int i=0;i<4;i++)if(a[i]>b[i])return false;return true;}
int main(int argc,char**argv){k=atoi(argv[1]);int r=atoi(argv[2]);assert(2<=r&&r<k&&k<=8);for(int i=0;i<k;i++)w[i]=1;vector<int> all;for(int x=1;x<(1<<k);x++)if(__builtin_popcount((unsigned)x)==r)all.push_back(x);if(all.size()<8)return 0;unordered_set<uint64_t> layer{0},next;vector<int>f;for(int m=0;m<8;m++){next.clear();for(auto a:layer){f=unpack(a,m);unsigned cols[8]={};for(int j=0;j<k;j++)for(int i=0;i<m;i++)if(f[i]>>j&1)cols[j]|=1<<i;for(int x:all){if(find(f.begin(),f.end(),x)!=f.end())continue;bool ok=true;for(int i=0;i<k&&ok;i++)if(!(x>>i&1))for(int j=i+1;j<k;j++)if(cols[i]==cols[j]&&(x>>j&1)){ok=false;break;}if(!ok)continue;f.push_back(x);next.insert(canon(f));f.pop_back();}}layer.swap(next);}
map<Counts,vector<uint64_t>> prof;int U=(1<<k)-1;for(auto a:layer){f=unpack(a,8);for(auto&x:f)x^=U;Counts c{};bool ok=true;for(int m=1;m<=U;m++){int privatebits=0;bool hit=true;for(int x:f){int v=m&x;if(!v){hit=false;break;}if(!(v&(v-1)))privatebits|=v;}if(hit&&privatebits==m){int t=__builtin_popcount((unsigned)m);if(t<2||t>5){ok=false;break;}for(int j=t-2;j<4;j++)c[j]++;}}if(!ok||c[3]>65)continue;auto&v=prof[c];if(v.size()<16)v.push_back(a);}
long long np=0;for(auto&[c,vs]:prof){bool ok=true;for(auto&[b,bs]:prof)if(b!=c&&dominates(b,c)){ok=false;break;}if(!ok)continue;++np;sort(vs.begin(),vs.end());for(auto a:vs){cout<<k<<' '<<r;for(int x:c)cout<<' '<<x;for(int x:unpack(a,8))cout<<' '<<(x^U);cout<<'\n';}}cerr<<"k="<<k<<" r="<<r<<" orbits="<<layer.size()<<" profiles="<<prof.size()<<" pareto="<<np<<endl;}
