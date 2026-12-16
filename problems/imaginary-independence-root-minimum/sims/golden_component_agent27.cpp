// GNU C++17, exact standalone replay. No graph atlas, LP, or external data.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using R=array<int64_t,4>; using G=array<unsigned,10>;
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R X(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
int64_t dot(R a,R b){int64_t s=0;for(int i=0;i<4;i++)s+=a[i]*b[i];return s;}
uint64_t pack(R a){uint64_t v=0;for(int i=0;i<4;i++){assert(a[i]>-32768&&a[i]<32768);v+=uint64_t(a[i])<<(16*i);}return v;}
R unpack(uint64_t u){R a;for(int i=0;i<4;i++){int64_t z=u&65535;a[i]=z>=32768?z-65536:z;u=(u-uint64_t(a[i]))>>16;}return a;}
uint64_t canon(const G&A,int n){
 array<int,10> c{},nc{},order{},p{};for(int i=0;i<n;i++)c[i]=__builtin_popcount(A[i]);
 for(;;){array<array<int,11>,10> sig{};for(int i=0;i<n;i++){sig[i][0]=c[i];for(int j=0;j<n;j++)if(A[i]>>j&1)sig[i][1+c[j]]++;order[i]=i;}
 sort(order.begin(),order.begin()+n,[&](int i,int j){return sig[i]<sig[j];});int k=0;for(int i=0;i<n;i++){if(i&&sig[order[i]]!=sig[order[i-1]])k++;nc[order[i]]=k;}bool same=true;for(int i=0;i<n;i++)if(nc[i]!=c[i])same=false;c=nc;if(same)break;
 }
 array<unsigned,10> masks{};for(int i=0;i<n;i++)masks[c[i]]|=1u<<i;sort(order.begin(),order.begin()+n,[&](int i,int j){return c[i]<c[j];});
 int total=n*(n-1)/2;uint64_t best=UINT64_MAX;unsigned twins[10]={};for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(((A[i]^A[j])&~((1u<<i)|(1u<<j)))==0)twins[i]|=1u<<j;
 auto rec=[&](auto&&self,int d,unsigned used,uint64_t key)->void{if(d==n){best=min(best,key);return;}unsigned a=masks[c[order[d]]]&~used,seen=0;while(a){int v=__builtin_ctz(a);a&=a-1;if(twins[v]&seen)continue;seen|=1u<<v;unsigned bits=0;for(int j=0;j<d;j++)bits=(bits<<1)|(A[v]>>p[j]&1);uint64_t k=(key<<d)|bits;int remain=total-d*(d+1)/2;if(best!=UINT64_MAX&&k>(best>>remain))continue;p[d]=v;self(self,d+1,used|(1u<<v),k);}};
 rec(rec,0,0,0);return best;
}
G decode(uint64_t key,int n){G A{};for(int i=n-1;i>=0;i--)for(int j=i-1;j>=0;j--){if(key&1){A[i]|=1u<<j;A[j]|=1u<<i;}key>>=1;}assert(key==0);return A;}
vector<G> extend(const vector<G>&graphs,int n){unordered_set<uint64_t> seen;for(auto A:graphs)for(int s=0;s<(1<<n);s++){G B=A;B[n]=s;for(int j=0;j<n;j++)if(s>>j&1)B[j]|=1u<<n;seen.insert(canon(B,n+1));}vector<G> out;for(auto k:seen)out.push_back(decode(k,n+1));return out;}
vector<R> subset(const G&A,int n){vector<R> F(1<<n);F[0]={1,0,0,0};for(int m=1;m<(1<<n);m++){int i=__builtin_ctz(m),u=m^(1<<i);F[m]=F[u]+X(F[u&A[i]]);}return F;}
int mod(int64_t x){x%=4912;return x<0?x+4912:x;}
int main(){const R one{1,0,0,0},target{-1,0,0,0},d9{-2251,852,864,-558},d10{-55720,-307,22384,-586},g{5018,0,-2040,103};
 vector<G> graphs(1);vector<unordered_set<uint64_t>> L(11);int counts[]={1,1,2,4,11,34,156,1044,12346};int expected[]={0,1,2,4,9,21,54,152,471,1638,6380};
 for(int n=0;n<=8;n++){assert(graphs.size()==size_t(counts[n]));if(n)for(auto A:graphs)L[n].insert(pack(subset(A,n).back()));if(n<8)graphs=extend(graphs,n);}
 uint64_t pairs=0;for(auto A:graphs){auto F=subset(A,8);uint64_t p[256],q[256],base=pack(F.back());for(int i=0;i<256;i++){p[i]=pack(X(F[i]));q[i]=pack(X(X(F[i])));}for(int i=0;i<256;i++){L[9].insert(base+p[i]);for(int j=i;j<256;j++){uint64_t r=base+p[i]+p[j];L[10].insert(r);L[10].insert(r+q[i&j]);pairs+=2;}}}assert(pairs==812268032);
 unordered_set<uint64_t> small;const int N=4912;const int64_t INF=INT64_C(1000000000000000);vector<int64_t>w(N,INF);int64_t min9=INF,minslack=INF;int zero=0;
 for(int n=1;n<=10;n++){assert(L[n].size()==size_t(expected[n]));cout<<n<<" "<<L[n].size()<<"\n";for(auto key:L[n]){R r=unpack(key)-one;assert(pack(r+one)==key);if(n<=9){min9=min(min9,dot(d9,r));small.insert(pack(r));}int64_t s=dot(d10,r)+307*n;assert(s>=0);int c=mod(dot(g,r));if(!s){zero++;assert(c==0);}else minslack=min(minslack,s);if(c)w[c]=min(w[c],s);}}
 assert(min9==852&&zero==13&&minslack==22384);assert(!small.count(pack(target)));for(auto k:small)assert(!small.count(pack(target-unpack(k))));cout<<"cap9 exclusion PASS\n";
 vector<int64_t>d(N,INF);vector<bool>done(N);d[0]=0;int t=mod(dot(g,target)),reached=0;assert(t==4806);for(int iter=0;iter<N;iter++){int u=-1;for(int i=0;i<N;i++)if(!done[i]&&(u<0||d[i]<d[u]))u=i;if(u<0||d[u]==INF)break;done[u]=true;reached++;if(u==t)break;for(int c=1;c<N;c++)if(w[c]!=INF){int v=(u+c)%N;d[v]=min(d[v],d[u]+w[c]);}}
 assert(d[t]==252814);assert((d[t]-55720)%307==0&&(d[t]-55720)/307==642);cout<<"minimum slack "<<d[t]<<"; minimum order >=642\n";
 vector<G> W={{0},{2,1},{1020,1020,1011,1011,975,975,831,831,767,511},{1020,1020,1011,1011,975,975,831,831,255,255},{1022,1021,1019,1015,1007,991,959,895,767,511},{1008,1016,1016,1014,975,719,959,895,735,511},{1016,1020,1018,999,999,927,927,895,767,511}};
 int size[]={1,2,10,10,10,10,10},mult[]={330,1,12,4,13,1,1};R sum{};int order=0;for(int k=0;k<7;k++){int n=size[k];auto A=W[k];for(int i=0;i<n;i++){assert(A[i]<(1u<<n)&&!(A[i]>>i&1));for(int j=0;j<n;j++)assert((A[i]>>j&1)==(A[j]>>i&1));}R r=subset(A,n).back()-one;for(int j=0;j<4;j++)sum[j]+=mult[k]*r[j];order+=mult[k]*n;}assert(order==642&&sum==target);cout<<"explicit witness PASS; cap 10 exact minimum 642\n";
}
