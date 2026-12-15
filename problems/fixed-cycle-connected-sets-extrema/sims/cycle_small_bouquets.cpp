#include <bits/stdc++.h>
using namespace std;using U=uint32_t;
const int NMAX=14,DMAX=6;
struct Sig{int h,s,univ;bool operator<(const Sig&o)const{return tie(univ,h,s)<tie(o.univ,o.h,o.s);}};
set<Sig> blocks[NMAX][DMAX+1];int single[NMAX+1][DMAX+1];uint64_t realizations=0,subsets=0;
int mu,c,b,e,m;vector<pair<int,int>> E;vector<int>L;
void inspect(vector<U> a,int d){int n=a.size();realizations++;vector<int> H(n);int total=0;bool univ=0;for(int u=0;u<n;u++)univ|=__builtin_popcount(a[u])==n-1;
 for(U S=1;S<(1u<<n);S++){subsets++;U reached=S&-S,Q=reached;while(Q){int u=__builtin_ctz(Q);Q&=Q-1;U add=a[u]&S&~reached;Q|=add;reached|=add;}if(reached!=S)continue;total++;for(U z=S;z;z&=z-1)H[__builtin_ctz(z)]++;}
 for(int u=0;u<n;u++)blocks[n-1][d].insert({H[u],total-H[u],__builtin_popcount(a[u])==n-1});if(!univ)single[n][d]=max(single[n][d],total);
}
void check(){vector<U>a(m);auto edge=[&](int u,int v){assert(!(a[u]>>v&1));a[u]|=1u<<v;a[v]|=1u<<u;};int z=b;for(int i=0;i<e;i++){auto[u,v]=E[i];for(int j=0;j<L[i];j++){edge(u,z);u=z++;}edge(u,v);}assert(z==m);inspect(a,c);}
void gen(int i,int rem){if(i==e){if(!rem)check();return;}int lo=0;if(i&&E[i]==E[i-1])lo=max(1,L[i-1]);for(int l=lo;l<=rem;l++){L[i]=l;gen(i+1,rem-l);}}
struct Pair{int h,s;bool operator<(const Pair&o)const{return h!=o.h?h>o.h:s>o.s;}};
vector<Pair> dp[NMAX][DMAX+1][2][3];
void prune(vector<Pair>&v){sort(v.begin(),v.end());int best=-1,j=0;for(auto p:v)if(p.s>best){best=p.s;v[j++]=p;}v.resize(j);}
int greedy(int d){int val=0;while(d){int s=1;while((s+1)*(s+2)/2<=d)s++;d-=s*(s+1)/2;val+=(1<<s)-1;}return val;}
int main(int argc,char**argv){assert(argc==2);blocks[1][0].insert({2,1,1});for(int n=3;n<=NMAX;n++){vector<U>a(n);for(int u=0;u<n;u++)a[u]=(1u<<((u+n-1)%n))|(1u<<((u+1)%n));inspect(a,1);}
 ifstream f(argv[1]);assert(f);while(f>>mu>>c>>b>>e){E.resize(e);for(auto &[u,v]:E)f>>u>>v;if(c>DMAX)continue;L.resize(e);for(m=b;m<=NMAX;m++)gen(0,m-b);}
 dp[0][0][1][0].push_back({1,0});
 for(int a=1;a<NMAX;a++)for(int d=0;d<=DMAX;d++){
  for(int x=1;x<=a;x++)for(int y=0;y<=d;y++)for(auto q:blocks[x][y])for(int u=0;u<2;u++)for(int k=0;k<3;k++)for(auto p:dp[a-x][d-y][u][k])dp[a][d][u&q.univ][min(2,k+1)].push_back({p.h*q.h,p.s+q.s});
  for(int u=0;u<2;u++)for(int k=0;k<3;k++)prune(dp[a][d][u][k]);
 }
 int tested=0;for(int d=1;d<=DMAX;d++)for(int n=2*d+1;n<=NMAX;n++){
  int bad=single[n][d];for(auto p:dp[n-1][d][0][2])bad=max(bad,p.h+p.s);int target=(1<<(n-1))+(n-1)+greedy(d);cout<<n<<" "<<d<<" nonuniversal="<<bad<<" target="<<target<<" gap="<<target-bad<<"\n";if(d>=2){if(n==7&&d==3)assert(bad==target);else assert(bad<target);}tested++;
 }
 cout<<"block realizations "<<realizations<<" literal subsets "<<subsets<<" pairs "<<tested<<"\n";assert(realizations==3211&&subsets==28611261&&tested==42);
}
