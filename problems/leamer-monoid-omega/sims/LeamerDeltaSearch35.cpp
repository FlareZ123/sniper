// Finite exact Delta search for the no-finite-nontrivial-atom subclass.
// g++ -O3 -std=c++17 LeamerDeltaSearch35.cpp -o search35
// ./search35 27001 3571; ./search35 22001 3508 dense
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <queue>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using Z=long long; using Mask=uint64_t; const Z INF=(1LL<<60);
vector<Z> apery(int a,const vector<Z>&g){vector<Z>w(a,INF);w[0]=0;priority_queue<pair<Z,int>,vector<pair<Z,int>>,greater<pair<Z,int>>>q;q.push({0,0});while(!q.empty()){auto[d,r]=q.top();q.pop();if(w[r]!=d)continue;for(Z z:g){int j=(r+z)%a;if(d+z<w[j]){w[j]=d+z;q.push({w[j],j});}}}return w;}
struct Result{int H,a,period; Mask D; vector<tuple<Z,int,int>> witness;vector<tuple<int,Z,int>> V;};
Result solve(int a,const vector<Z>&w,Z s){int L=a/gcd<Z>(a,s),H=0;vector<vector<Z>>T(L,vector<Z>(a));for(int r=0;r<a;r++){Z t=max<Z>(r?r:a,w[r]);for(int n=1;n<L;n++){t=max(t,w[(r+n*s)%a]-n*s);T[n][r]=t;}}auto P=T[1],J=T[L-1];for(int n=1;n<L-1;n++)for(int r=0;r<a;r++)if(T[n][r]<J[r])H=n;
for(int n=2;n<=H;n++)for(int r=0;r<a;r++)if(T[n][r]<J[r]){Z best=INF;for(int k=1;k<n;k++)for(int i=0;i<a;i++)best=min(best,T[k][i]+T[n-k][(r-i+a)%a]);if(T[n][r]<best)return{H,a,0,0,{},{}};}
Z m=*min_element(P.begin(),P.end());int per=a/gcd<Z>(a,m),D=max(1,2*H),K=a+D+per-1;if(D>=63)return{H,a,0,0,{},{}};vector<vector<Z>> F(K+1,vector<Z>(a,INF));F[0][0]=0;for(int k=1;k<=K;k++)for(int r=0;r<a;r++)for(int i=0;i<a;i++)F[k][r]=min(F[k][r],P[i]+F[k-1][(r-i+a)%a]);
vector<tuple<int,Z,int>>V;for(int r=0;r<a;r++){Z low=INF;for(int i=0;i<a;i++)low=min(low,J[i]+P[(r-i+a)%a]);if(J[r]>=low)continue;int b=1;while(b+1<=D+1&&F[b+1][r]<=J[r])b++;assert(b<=D);V.push_back({r,J[r],b});}assert(!V.empty());
Mask delta=2;vector<tuple<Z,int,int>>wit(D+1,{-1,-1,-1});for(int d=1;d<=D;d++)for(int n=d+2;n<=a+d+per-1&&get<0>(wit[d])<0;n++)for(int r=0;r<a;r++){Z lo=INF,hi=INF;for(auto[i,p,b]:V){if(b<=d)lo=min(lo,p+F[n-d-1][(r-i+a)%a]);if(b<=d-1)hi=min(hi,p+F[n-d][(r-i+a)%a]);}Z x=max(F[n][r],lo);if(x<hi&&x<INF){delta|=1ull<<d;wit[d]={x,n,r};break;}}
return{H,a,per,delta,wit,V};}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):2000,seed=argc>2?atoi(argv[2]):35;mt19937_64 rng(seed);bool dense=argc>3&&string(argv[3])=="dense";int count=0,large=0,hard=0,maxd=0,maxw=0,smallbeta=0;set<pair<vector<Z>,Z>> seen;for(int it=0;it<N;it++){int a=4+rng()%29;int k=dense?3+rng()%min(8,a-3):1+rng()%min(8,a-1);vector<Z>g{a};int scale=dense?((rng()%3==0)?1:2):((rng()%3==0)?100000:(rng()%2==0)?100:5);for(int i=0;i<k;i++){int r=1+rng()%(a-1);Z q=1+rng()%scale;g.push_back(q*a+r);}Z gcdg=0;for(Z x:g)gcdg=gcd(gcdg,x);if(gcdg!=1)continue;auto w=apery(a,g);for(int jj=0;jj<(dense?20:12);jj++){int v=1+rng()%(a-1);Z qmax=(w[v]-v)/a-1;Z q=jj%4==0?0:jj%4==1?qmax:jj%4==2?max<Z>(0,qmax-1):rng()%(qmax+1);Z s=q*a+v;if(!seen.insert({w,s}).second)continue;auto z=solve(a,w,s);if(!z.D||z.H<1)continue;count++;int d=63-__builtin_clzll(z.D);if(d>=3)large++;int beta=100;for(auto[r,p,b]:z.V)beta=min(beta,b);if(beta>1){smallbeta++;cout<<"NO HEIGHT TWO ATOM "<<a<<" s "<<s<<" gens ";for(Z x:g)cout<<x<<' ';cout<<" beta "<<beta<<endl;return 0;}Mask want=(1ull<<(d+1))-2;if(z.D!=want){cout<<"EXACT NONINTERVAL "<<a<<" s "<<s<<" gens ";for(Z x:g)cout<<x<<' ';cout<<" D "<<z.D<<" H "<<z.H<<" V ";for(auto[r,p,b]:z.V)cout<<r<<','<<p<<','<<b<<' ';cout<<endl;for(int i=1;i<=d;i++)if(get<0>(z.witness[i])>=0){auto[x,n,r]=z.witness[i];cout<<i<<':'<<x<<','<<n<<' ';}cout<<endl;return 0;}if(d>maxd){maxd=d;cout<<"max gap "<<d<<" count "<<count<<" a "<<a<<" s "<<s<<endl;}for(int i=2;i<=d;i++){auto[x,n,r]=z.witness[i];if(n>maxw){maxw=n;cout<<"max first witness height "<<n<<" gap "<<i<<" a "<<a<<" H "<<z.H<<" step "<<s<<endl;}if(n>i+2)hard++;}}
if(it%1000==0)cerr<<it<<" count "<<count<<" large "<<large<<" hard "<<hard<<" seen "<<seen.size()<<endl;}cout<<"COMPLETE "<<count<<" large "<<large<<" hard "<<hard<<" no counterexample"<<endl;}
