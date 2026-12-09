// Exact certificates for bag caps eleven and twelve; input from golden_clique_library12_agent7.cpp.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using R=array<long long,4>;
struct E{int n,k,kind;R r;U code,extra;}; vector<E> V; array<R,13>K{};
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R sub(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R xm(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
long long dot(R a,R b){long long z=0;for(int i=0;i<4;i++)z+=a[i]*b[i];return z;}
int mod(long long x,int m){return (x%m+m)%m;}
long long base(int r,bool projected){return r-(projected?K[r][1]:0);}
int cost(E e,int s,R z,bool projected){return e.n-s-(projected?z[1]:0);}
template<class F> void columns(int cap,int r,F f){for(auto e:V)if(e.n<=cap&&e.k<=r)for(int s=0;s<=min(e.k,e.n-1);s++)f(e,s,sub(e.r,K[s]));}
void separate(int cap,int r,int low,R d){columns(cap,r,[&](E,int,R z){assert(dot(d,z)>=0);});for(int j=low;j<=r;j++)assert(dot(d,sub(R{},K[j]))<0);}
void dual(int cap,int r,long long L,R D,long long bound){columns(cap,r,[&](E e,int s,R z){assert(L*cost(e,s,z,true)-dot(D,z)>=0);});long long t=dot(D,sub(R{},K[r]));assert(base(r,true)+(t+L-1)/L==bound);}
void quotient(int cap,int r,long long L,R D,int M,R g,bool proj,int N,long long expected,int edgesExpected,int nodesExpected){
 R T=sub(R{},K[r]);long long target=dot(D,T),B=L*(N-base(r,proj))-target;assert(B>=0);vector<long long>w(M,LLONG_MAX);
 columns(cap,r,[&](E e,int s,R z){long long a=L*cost(e,s,z,proj)-dot(D,z);assert(a>=0);int c=mod(dot(g,z),M);if(!a)assert(!c);if(c&&a<=B)w[c]=min(w[c],a);});
 vector<int>edges;for(int a=1;a<M;a++)if(w[a]!=LLONG_MAX)edges.push_back(a);assert((int)edges.size()==edgesExpected);int tc=mod(dot(g,T),M);vector<long long>d(M,LLONG_MAX);priority_queue<pair<long long,int>,vector<pair<long long,int>>,greater<pair<long long,int>>>pq;d[0]=0;pq.push({0,0});int nodes=0;
 while(!pq.empty()){auto [dist,x]=pq.top();pq.pop();if(dist!=d[x])continue;nodes++;if(x==tc)break;for(int a:edges){if(w[a]>B-dist)continue;int y=x+a;if(y>=M)y-=M;long long nd=dist+w[a];if(nd<d[y]){d[y]=nd;pq.push({nd,y});}}}
 assert(nodes==nodesExpected);if(expected<0)assert(d[tc]==LLONG_MAX);else assert(d[tc]==expected);cout<<"cap "<<cap<<" omega "<<r<<" N "<<N<<" budget "<<B<<" target class "<<tc<<" edges "<<edges.size()<<" nodes "<<nodes<<" distance "<<(d[tc]==LLONG_MAX?-1:d[tc])<<'\n';
}
struct Piece{int n,s,kind;U code,extra;};
array<unsigned,12> decode(Piece p){array<unsigned,12>a{};for(int j=0;j<p.n;j++)for(int i=0;i<j;i++){bool edge=false;if(p.kind==1){if(j<9)edge=(p.code>>(j*(j-1)/2+i))&1;else if(i<9)edge=(p.code>>(36+9*(j-9)+i))&1;}else if(p.kind==0)edge=(p.code>>(j*(j-1)/2+i))&1;else{assert(p.kind==2&&p.n==12);edge=!(j<11?(p.code>>(j*(j-1)/2+i))&1:(p.extra>>i)&1);}if(edge){a[i]|=1u<<j;a[j]|=1u<<i;}}return a;}
void witness(int r,vector<Piece>P,int leaves,int isolates,array<long long,13>expected){array<long long,13>cv{};for(unsigned s=0;s<(1u<<r);s++)cv[__builtin_popcount(s)]++;cv[1]+=leaves+isolates;cv[2]+=leaves;for(auto p:P){auto a=decode(p);int k=0;for(unsigned s=0;s<(1u<<p.n);s++){bool ok=true;for(unsigned t=s;t;t&=t-1){int i=__builtin_ctz(t);if((s&~(1u<<i))&~a[i]){ok=false;break;}}if(ok){int j=__builtin_popcount(s);cv[j]++;k=max(k,j);}}assert(p.s<=k&&k<=r);for(unsigned s=0;s<(1u<<p.s);s++)cv[__builtin_popcount(s)]--;}
 assert(cv==expected);cout<<"witness coefficients";for(auto a:cv)cout<<' '<<a;cout<<'\n';for(int j=12;j>=4;j--){auto a=cv[j];cv[j]=0;cv[j-2]-=3*a;cv[j-4]-=a;}assert((cv==array<long long,13>{}));}
int main(){E e;array<int,13>counts{};set<tuple<int,int,R>>unique;while(cin>>e.n>>e.k>>e.r[0]>>e.r[1]>>e.r[2]>>e.r[3]>>e.kind>>e.code>>e.extra){assert(e.n>=1&&e.n<=12&&e.k>=1&&e.k<=e.n);assert(unique.emplace(e.n,e.k,e.r).second);V.push_back(e);counts[e.n]++;}assert((counts==array<int,13>{0,1,2,4,9,21,54,152,471,1638,6380,28354,143406}));K[0]={1,0,0,0};for(int i=1;i<=12;i++)K[i]=add(K[i-1],xm(K[i-1]));
 separate(11,8,4,{-589,0,221,-61});
 quotient(11,9,150174,{448898,0,-194969,1829},150174,{-24542,0,9842,-194},true,45,-1,0,1);
 quotient(11,10,5169,{-1316,0,0,-2173},10338,{-47,0,0,107},true,45,-1,269,505);
 quotient(11,11,12660,{-913,0,0,-5938},25320,{227,0,0,62},true,45,-1,645,1699);
 witness(10,{{7,3,0,2095006,0},{11,6,0,18014398237900283ull,0}},8,19,{1,46,101,228,337,326,225,120,45,10,1,0,0});
 separate(12,4,4,{-12,0,5,0});separate(12,5,5,{-1,0,0,0});separate(12,6,6,{-1,0,0,0});separate(12,7,7,{-4657,0,1162,-830});
 dual(12,8,7509,{151206,0,-58901,7572},105);dual(12,9,66883,{90842,0,-43092,-9676},39);dual(12,10,22179,{-4907,0,0,-9368},39);
 quotient(12,11,20677,{-694,0,0,-9141},41354,{-185,0,0,-83},true,36,-1,125,167);
 quotient(12,12,944767,{-580544,47261,234132,-39022},944767,{-5268,-6647,1734,-289},false,36,-1,13312,67856);
 witness(12,{{12,4,1,2290049572518466048ull,0},{12,11,2,0,63},{12,8,2,282583212490752ull,8},{12,9,2,1130332313092096ull,96},{12,3,1,1856575900702735360ull,0}},0,0,{1,37,194,453,900,1248,1232,909,516,221,66,12,1});cout<<"PASS cap11 and cap12\n";
}
