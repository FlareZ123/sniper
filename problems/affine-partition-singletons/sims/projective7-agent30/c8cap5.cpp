#include <bits/stdc++.h>
using namespace std;
constexpr int q=17,INF=17,N=18;
int m(int x){int a=x%q;return a<0?a+q:a;}
int inv(int x){for(int y=1;y<q;y++)if(m(x*y)==1)return y;abort();}
vector<array<int,N>> pg;
int transform(int mask,const array<int,N>&p){int s=0;for(int a=0;a<N;a++)if(mask>>a&1)s|=1<<p[a];return s;}
int main(){for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++)if(m(a*d-b*c)&& (a?a:b?b:c?c:d)==1){array<int,N>P;for(int x=0;x<N;x++){int u=x==INF?a:m(a*x+b),v=x==INF?c:m(c*x+d);P[x]=v?m(u*inv(v)):INF;}pg.push_back(P);}cerr<<pg.size()<<" PGL\n";vector<int> reps;vector<char> seen(1<<N);for(int s=0;s<(1<<N);s++)if(__builtin_popcount((unsigned)s)==8&&(s>>INF&1)&&!seen[s]){reps.push_back(s);for(auto&p:pg)seen[transform(s,p)]=1;}cerr<<reps.size()<<" root orbits\n";
int sq[q];fill(sq,sq+q,-1);for(int x=0;x<q;x++)sq[m(x*x)]=x;
long long tested=0,passed=0;map<vector<int>,int> counts;for(int R:reps){vector<int>E,roots;for(int x=0;x<N;x++)((R>>x&1)?roots:E).push_back(x);assert(E.size()==10&&roots.size()==8);vector<array<int,10>> graphs;vector<int> kind;auto add=[&](array<int,10>g,int k){graphs.push_back(g);kind.push_back(k);};
// Split conic: intersection projective base is one of the roots; no E point on it.
for(int t:roots)for(int mask=0;mask<1024;mask++)if((mask&1)&&__builtin_popcount((unsigned)mask)==5){array<int,10>g;for(int i=0;i<10;i++){int v=t==INF?1:m(E[i]-t);g[i]=m(mask>>i&1?v:-v);}add(g,1);}
// Nonsquare leading split quadratic with all ten exclusive sites square or zero.
for(int a=0;a<q;a++)for(int b=a+1;b<q;b++){array<int,10>v;bool ok=1;for(int i=0;i<10;i++){v[i]=sq[m(3*(E[i]-a)*(E[i]-b))];if(v[i]<0)ok=0;}if(!ok)continue;int first=-1;for(int i=0;i<10;i++)if(v[i]&&first<0)first=i;for(int mask=0;mask<1024;mask++){if(!(mask>>first&1))continue;bool unique=1;array<int,10>g;for(int i=0;i<10;i++){if(!v[i]&&(mask>>i&1))unique=0;g[i]=m(mask>>i&1?v[i]:-v[i]);}if(unique)add(g,2);}}
vector<array<int,10>>G;vector<int>K;for(int i=0;i<(int)graphs.size();i++){bool ok=1;for(int a=0;a<q;a++){int cnt[q]={};for(int j=0;j<10;j++)if(++cnt[m(graphs[i][j]-a*E[j])]>5)ok=0;}if(ok){G.push_back(graphs[i]);K.push_back(kind[i]);}}
// enumerate extra multiplicities sum4 with per-root cap4; e=e'+1
array<int,8>e;int pc=0;function<void(int,int)> rec=[&](int i,int rem){if(i==8){if(rem)return;int W[10],A[4][10];for(int j=0;j<10;j++){W[j]=1;for(int k=0;k<8;k++)if(roots[k]!=INF)for(int l=0;l<e[k];l++)W[j]=m(W[j]*(E[j]-roots[k]));A[0][j]=W[j];for(int l=1;l<4;l++)A[l][j]=m(A[l-1][j]*E[j]);}for(int g=0;g<(int)G.size();g++){tested++;bool ok=1;for(int k=0;k<4;k++){int s=0;for(int j=0;j<10;j++)s+=A[k][j]*G[g][j];if(m(s)){ok=0;break;}}if(ok){passed++;vector<int>vv(e.begin(),e.end());sort(vv.begin(),vv.end());vv.push_back(K[g]);counts[vv]++;cout<<R<<' ';for(auto v:e)cout<<v;cout<<' '<<K[g]<<' ';for(auto x:G[g])cout<<x<<' ';cout<<'\n';pc++;}}return;}for(int k=0;k<=min(3,rem);k++){e[i]=1+k;rec(i+1,rem-k);}};rec(0,4);cerr<<"root "<<R<<" graphs "<<G.size()<<" accepted "<<pc<<'\n';}
cerr<<"tested "<<tested<<" passed "<<passed<<'\n';for(auto&[v,c]:counts){for(int x:v)cerr<<x;cerr<<" count "<<c<<'\n';}}
