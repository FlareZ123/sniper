#include <bits/stdc++.h>
using namespace std; using LL=long long; using I=__int128_t;
constexpr int V=10,K=4,NB=1<<K;
using P=array<int,V>; using Sig=array<int,NB>;
struct Rec{LL count=0;int core=0,mask=0;};
int binom(int n,int k){int a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
vector<array<int,NB>> perms(){vector<array<int,NB>> q;array<int,K> a; iota(a.begin(),a.end(),0);do{array<int,NB>b{};for(int m=0;m<NB;m++)for(int j=0;j<K;j++)if(m>>j&1)b[m]|=1<<a[j];q.push_back(b);}while(next_permutation(a.begin(),a.end()));return q;}
int main(int argc,char**argv){assert(argc==3);int v=atoi(argv[1]);ifstream in(string("kernels-")+to_string(v)+".txt");int n,vv,p;in>>n>>vv>>p;assert(v==vv&&p==v+5);ofstream out(argv[2]);int N=1<<p;auto perm=perms();map<P,int> ids;vector<P> polys;map<Sig,Rec> sigs;LL total=0;vector<int> corecounts;
for(int id=0;id<n;id++){vector<pair<int,int>> E(p);for(auto&[u,w]:E)in>>u>>w;vector<P> H(N);for(int m=0;m<N;m++){int par[V];iota(par,par+v,0);auto root=[&](int u){while(par[u]!=u)u=par[u];return u;};int r=0;for(int s=m;s;s&=s-1){auto [u,w]=E[__builtin_ctz(unsigned(s))];u=root(u);w=root(w);if(u!=w)par[u]=w,++r;}int nullity=__builtin_popcount(unsigned(m))-r;int sign=nullity%2?-1:1;for(int j=0;j<v-r;j++)H[m][r+j]=sign*(j%2?-1:1)*binom(v-r-1,j);}
// Whitney expansion zeta transform: H[S] = normalized chromatic polynomial
// of the spanning subgraph with edge set S, including disconnected S.
for(int i=0;i<p;i++)for(int m=0;m<N;m++)if(m>>i&1)for(int j=0;j<v;j++)H[m][j]+=H[m^(1<<i)][j];
vector<int> hi(N,-1);auto getid=[&](int m){int &a=hi[m];if(a<0){auto [it,newp]=ids.emplace(H[m],int(polys.size()));if(newp)polys.push_back(H[m]);a=it->second;}return a;};
vector<int> bundle;map<pair<int,int>,int> mult;for(int i=0;i<p;i++)mult[E[i]]|=1<<i;for(auto [e,m]:mult)if(__builtin_popcount(unsigned(m))>=2)bundle.push_back(m);
int count=0;for(int B=0;B<N;B++)if(__builtin_popcount(unsigned(B))==K){bool ok=true;for(int b:bundle)if(__builtin_popcount(unsigned(b&~B))>1){ok=false;break;}if(!ok)continue;int U=(N-1)^B;array<int,K> mark{};int j=0;for(int s=B;s;s&=s-1)mark[j++]=__builtin_ctz(unsigned(s));Sig s{},best{};for(int m=0;m<NB;m++){int sel=0;for(int j=0;j<K;j++)if(m>>j&1)sel|=1<<mark[j];s[m]=getid(U|sel);}bool first=true;for(auto &a:perm){Sig x;for(int m=0;m<NB;m++)x[m]=s[a[m]];if(first||x<best){best=x;first=false;}}auto &rec=sigs[best];if(!rec.count){rec.core=id;rec.mask=B;}rec.count++;count++;total++;}corecounts.push_back(count);
}
out<<v<<' '<<p<<' '<<sigs.size()<<' '<<total<<'\n';int id=0;for(auto &[s,r]:sigs){int aut=0;for(auto &a:perm){bool ok=true;for(int m=0;m<NB;m++)if(s[m]!=s[a[m]]){ok=false;break;}aut+=ok;}out<<id++<<' '<<r.count<<' '<<aut<<' '<<r.core<<' '<<r.mask;for(int m=0;m<NB;m++)for(int j=0;j<v;j++)out<<' '<<polys[s[m]][j];out<<'\n';}
cout<<"v "<<v<<" kernels "<<n<<" marks "<<total<<" distinct H "<<polys.size()<<" signatures "<<sigs.size()<<"\n";cout<<"corecounts";for(int c:corecounts)cout<<' '<<c;cout<<'\n';}
