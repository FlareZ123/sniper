#include <bits/stdc++.h>
using namespace std;using U=uint64_t;constexpr int q=17,INF=17,N=18;
int m(int x){int a=x%q;return a<0?a+q:a;}
int inv(int x){for(int y=1;y<q;y++)if(m(x*y)==1)return y;abort();}
vector<array<int,N>> pg;
U trcode(U code,const array<int,N>&p){U s=0;for(int a=0;a<N;a++)s|=((code>>(3*a))&7)<<(3*p[a]);return s;}
string code(U c){string s;for(int a=0;a<N;a++)s+=char('0'+((c>>(3*a))&7));return s;}
using V=array<int,3>;int dot(V a,V b){int s=0;for(int j=0;j<3;j++)s+=a[j]*b[j];return s%q;}
int main(int argc,char**argv){for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){array<int,N>P;for(int x=0;x<N;x++){int u=x==INF?a:m(a*x+b),v=x==INF?c:m(c*x+d);P[x]=v?m(u*inv(v)):INF;}pg.push_back(P);}assert(pg.size()==4896);vector<V>P;for(int a=0;a<q;a++)for(int b=0;b<q;b++)P.push_back({1,a,b});for(int a=0;a<q;a++)P.push_back({0,1,a});P.push_back({0,0,1});
int KM,i=0;map<U,U> cache;set<U> reps;ofstream mapping(argv[1]);while(cin>>KM){vector<V> Q;for(int j=0;j<8;j++){int p;cin>>p;Q.push_back({p/q,p%q,1});}for(int j=0;j<N;j++)if(KM>>j&1)Q.push_back(j==INF?V{0,1,0}:V{1,j,0});assert(Q.size()==13);map<V,int> mass;for(auto p:P){int s=0;for(auto r:Q)s+=dot(p,r)==0;mass[p]=s;}
mapping<<i++;for(auto r:Q){V v{},u{};for(auto p:P)if(dot(r,p)==0&&mass[p]>=2){v=p;break;}assert(v!=V{});for(auto p:P)if(dot(r,p)==0&&p!=v){u=p;break;}assert(u!=V{});U c=0;int sum=0;for(int t=0;t<N;t++){V w=t==INF?v:V{m(u[0]+t*v[0]),m(u[1]+t*v[1]),m(u[2]+t*v[2])};int e=-1;for(auto s:Q)e+=dot(w,s)==0;assert(0<=e&&e<=4);sum+=e;c|=U(e)<<(3*t);}assert(sum==12&&((c>>(3*INF))&7)>0);if(!cache.count(c)){U best=~0ull;for(auto&p:pg){U d=trcode(c,p);if(d>>(3*INF)&7)best=min(best,d);}cache[c]=best;}reps.insert(cache[c]);mapping<<' '<<code(cache[c]);}mapping<<'\n';}
map<int,int> count;for(U c:reps){int k=0;for(int a=0;a<N;a++)k+=(c>>(3*a)&7)!=0;count[k]++;cout<<k<<' '<<code(c)<<'\n';}for(auto [k,v]:count)cerr<<k<<" "<<v<<'\n';cerr<<"geometries "<<i<<'\n';}
