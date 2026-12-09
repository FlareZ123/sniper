// Exact enumeration of all simple graphs of clique-partition rank <=4.
// Build: g++ -O3 -std=c++17 -fopenmp exhaustive-rank-four.cpp -o rank4
// Run: OMP_NUM_THREADS=4 ./rank4 12
// Output nonreal quartic witness if found, otherwise exact host counts.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <string>
#include <omp.h>
#include <unordered_set>
using namespace std;using Mask=__uint128_t;using I=__int128_t;using U=uint64_t;using Adj=array<uint16_t,15>;using Poly=array<U,5>;
int bit(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
Adj adj(Mask m,int n){Adj a{};for(int j=1;j<n;++j)for(int i=0;i<j;++i)if((m>>bit(i,j))&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
Mask canonical(Mask m,int n){Adj a=adj(m,n);array<int,15> col{},p{};for(int i=0;i<n;++i){col[i]=__builtin_popcount(a[i]);p[i]=i;}for(int it=0;it<n;++it){array<uint64_t,15> sig{};for(int i=0;i<n;++i){uint64_t s=uint64_t(col[i])<<60;uint16_t w=a[i];while(w){int j=__builtin_ctz(w);w&=w-1;s+=uint64_t(1)<<(4*col[j]);}sig[i]=s;}sort(p.begin(),p.begin()+n,[&](int i,int j){return sig[i]<sig[j];});array<int,15> next{};int k=0;for(int j=0;j<n;++j){if(j&&sig[p[j]]!=sig[p[j-1]])++k;next[p[j]]=k;}if(next==col)break;col=next;}array<int,15> twin{};for(int i=0;i<n;++i){twin[i]=i;for(int j=0;j<i;++j)if((a[i]&~(1u<<j))==(a[j]&~(1u<<i))){twin[i]=twin[j];break;}}sort(p.begin(),p.begin()+n,[&](int i,int j){if(col[i]!=col[j])return col[i]<col[j];if(twin[i]!=twin[j])return twin[i]<twin[j];return i<j;});array<pair<int,int>,15> blocks{};int k=0;for(int i=0,j;i<n;i=j){for(j=i+1;j<n&&col[p[j]]==col[p[i]];++j);blocks[k++]={i,j};}Mask best=~Mask(0);auto rec=[&](auto&&self,int h)->void{if(h==k){Mask q=0;for(int j=1;j<n;++j)for(int i=0;i<j;++i)if(a[p[j]]&(1<<p[i]))q|=Mask(1)<<bit(i,j);best=min(best,q);return;}auto [i,j]=blocks[h];do{self(self,h+1);}while(next_permutation(p.begin()+i,p.begin()+j,[&](int u,int v){return twin[u]<twin[v];}));};rec(rec,0);return best;}
int prank(const Poly&p){for(int i=4;i>=0;--i)if(p[i])return i;return -1;}
struct SubsetDP{
 int n,N;Adj a;vector<uint8_t>clique,done;vector<Poly>dp;vector<vector<unsigned>>blocks;
 SubsetDP(Mask g,int n):n(n),N(1<<n),a(adj(g,n)),clique(N),done(N),dp(N),blocks(n){clique[0]=1;for(int S=1;S<N;++S){int v=__builtin_ctz(S),R=S&(S-1);clique[S]=clique[R]&&((R&a[v])==R);if(clique[S]&&__builtin_popcount(S)<=5)blocks[v].push_back(S);}dp[0][0]=1;done[0]=1;}
 const Poly& calc(unsigned S){if(done[S])return dp[S];done[S]=1;int v=__builtin_ctz(S);auto &p=dp[S];for(unsigned B:blocks[v])if((B&S)==B){int k=__builtin_popcount(B)-1;auto&q=calc(S^B);for(int j=0;j+k<=4;++j)p[j+k]+=q[j];}return p;}
};
I det(const array<I,7>&s,const vector<int>&r){int n=r.size();if(n==0)return 1;if(n==1)return s[2*r[0]];I ans=0;vector<int>perm(n);for(int i=0;i<n;++i)perm[i]=i;do{I x=1;int sign=1;for(int i=0;i<n;++i){x*=s[r[i]+r[perm[i]]];for(int j=0;j<i;++j)if(perm[j]>perm[i])sign=-sign;}ans+=sign*x;}while(next_permutation(perm.begin(),perm.end()));return ans;}
bool real(const Poly&p){if(!p[4])return true;array<I,7>s{};s[0]=4;for(int k=1;k<=6;++k){I x=0;for(int j=1;j<=min(k-1,4);++j)x+=(j%2?1:-1)*I(p[j])*s[k-j];if(k<=4)x+=(k%2?1:-1)*I(k)*p[k];s[k]=x;}
 bool pd=true;for(int k=2;k<=4;++k){vector<int>r(k);for(int i=0;i<k;++i)r[i]=i;I d=det(s,r);if(d<0)return false;if(!d)pd=false;}if(pd)return true;for(int mask=1;mask<16;++mask){vector<int>r;for(int i=0;i<4;++i)if(mask>>i&1)r.push_back(i);if(det(s,r)<0)return false;}return true;}
string str(Mask x){if(!x)return"0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct Hash{size_t operator()(Mask m)const{uint64_t x=uint64_t(m)^uint64_t(m>>64)*0x9e3779b97f4a7c15ULL;x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):12;assert(maxn<=15);vector<Mask>hosts={0};for(int n=1;n<maxn;++n){int N=1<<n;vector<unordered_set<Mask,Hash>>out(omp_get_max_threads());vector<array<U,5>>counts(omp_get_max_threads());bool found=false;Mask witness=0;Poly witnessp{};
 #pragma omp parallel for schedule(dynamic,64)
 for(size_t h=0;h<hosts.size();++h){int tid=omp_get_thread_num();SubsetDP d(hosts[h],n);Poly p=d.calc(N-1);int m=prank(p);assert(m>=0&&m<=4);unsigned E=N-1;if(m==4)for(int i=0;i<n;++i)if(prank(d.calc((N-1)^(1<<i)))==4)E^=1u<<i;for(unsigned T=E;;T=(T-1)&E){Poly q=p;bool ok=true;for(unsigned B=T;B;B=(B-1)&T)if(d.clique[B]){int k=__builtin_popcount(B);if(k>5){ok=false;break;}auto &r=d.calc((N-1)^B);if(prank(r)+k>4){ok=false;break;}for(int j=0;j+k<=4;++j)q[j+k]+=r[j];}if(ok){Mask g=hosts[h]|(Mask(T)<<bit(0,n));Mask label=canonical(g,n+1)|(Mask(prank(q))<<120);bool first=out[tid].insert(label).second;if(first&&!real(q)){
 #pragma omp critical
 {if(!found){found=true;witness=g;witnessp=q;cerr<<"BAD order "<<n+1<<" mask "<<str(g)<<" p ";for(auto x:q)cerr<<x<<' ';cerr<<endl;}}
 }++counts[tid][prank(q)];}if(!T)break;}}
 if(found){cout<<"BAD order "<<n+1<<" mask "<<str(witness)<<" p ";for(auto x:witnessp)cout<<x<<' ';cout<<endl;return 0;}
 size_t total=0;for(auto&v:out)total+=v.size();vector<Mask>next;next.reserve(total);for(auto&v:out)next.insert(next.end(),v.begin(),v.end());sort(next.begin(),next.end());next.erase(unique(next.begin(),next.end()),next.end());hosts.swap(next);array<U,5>ct{},ext{};for(auto&v:counts)for(int i=0;i<5;++i)ext[i]+=v[i];for(auto&g:hosts){++ct[unsigned(g>>120)];g&=(Mask(1)<<120)-1;}cerr<<"order "<<n+1<<" hosts "<<hosts.size()<<" extensions ";for(auto x:ext)cerr<<x<<' ';cerr<<" unique ranks ";for(auto x:ct)cerr<<x<<' ';cerr<<endl;
 }cerr<<"PASS through order "<<maxn<<endl;}