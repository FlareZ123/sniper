// Bag cap 12 with each separator a clique plus isolated vertices.
#define main previous_main
#include "golden_clique_sum_cap12_agent7.cpp"
#undef main
using U3=array<long long,3>;
struct Arc{long long w=LLONG_MAX;map<U3,int>cost;};
void cliqueIsolates12(){const int M=55407,L=5037,B=29926,N=26;const R D={108,0,0,-2027},g={-84,0,0,-289},T=sub(R{},K[12]);assert(L*(N-12-T[1])-dot(D,T)==B);vector<Arc>w(M);map<U3,int>tight;
 auto put=[&](R z,int c){long long a=L*(c-z[1])-dot(D,z);assert(a>=0);int k=mod(dot(g,z),M);U3 u={z[0],z[2],z[3]};if(!a){assert(!k);auto p=tight.emplace(u,c);if(!p.second)p.first->second=min(p.first->second,c);}if(k&&a<=B){if(a<w[k].w){w[k].w=a;w[k].cost.clear();}if(a==w[k].w){auto p=w[k].cost.emplace(u,c);if(!p.second)p.first->second=min(p.first->second,c);}}};
 columns(12,12,[&](E e,int s,R z){put(z,e.n-s);});
 // Lower-bound actual cost by 4, unless a private core of size <=3 realizes the increment.
 for(auto e:V)for(int q=0;q<=min(e.k,e.n-1);q++){int c=max(4,e.k-q);if(c>e.n-q)continue;R z=sub(e.r,K[q]);z[1]-=e.n-q-c;put(z,c);}
 // Enumerate all graphs on <=3 private vertices and neighbor-mask multisets
 // of the clique and independent portions of the separator.
 for(int a=1;a<=3;a++)for(int H=0;H<(1<<(a*(a-1)/2));H++){
   vector<int>cl;for(int S=1;S<(1<<a);S++){bool ok=true;int b=0;for(int j=0;j<a;j++)for(int i=0;i<j;i++,b++)if((S>>i&1)&&(S>>j&1)&&!(H>>b&1))ok=false;if(ok)cl.push_back(S);}
   int m=1<<a;vector<int>nc(m),ni(m);array<R,13>X{};X[0]={1,0,0,0};for(int i=1;i<=12;i++)X[i]=xm(X[i-1]);
   auto eval=[&](){R z{};for(int S:cl){int d=0,t=0;for(int i=0;i<m;i++)if((i&S)==S){d+=nc[i];t+=ni[i];}int k=__builtin_popcount((unsigned)S);R p=K[d];for(int j=0;j<k;j++)p=xm(p);z=add(z,p);for(int j=0;j<4;j++)z[j]+=t*X[k+1][j];}put(z,a);};
   auto rec=[&](auto&&self,int i,int left)->void{if(i==2*m){eval();return;}for(int k=0;k<=left;k++){(i<m?nc[i]:ni[i-m])=k;self(self,i+1,left-k);}};rec(rec,0,12-a);
 }
 vector<int>edges;for(int i=1;i<M;i++)if(w[i].w!=LLONG_MAX)edges.push_back(i);int tc=mod(dot(g,T),M);assert(tc==34096&&edges.size()==397&&tight.size()==39);vector<long long>d(M,LLONG_MAX);priority_queue<pair<long long,int>,vector<pair<long long,int>>,greater<pair<long long,int>>>pq;d[0]=0;pq.push({0,0});int nodes=0;while(!pq.empty()){auto [dist,x]=pq.top();pq.pop();if(dist!=d[x])continue;nodes++;if(x==tc)break;for(int a:edges){if(w[a].w>B-dist)continue;int y=x+a;if(y>=M)y-=M;long long nd=dist+w[a].w;if(nd<d[y]){d[y]=nd;pq.push({nd,y});}}}assert(nodes==1253&&d[tc]==B);
 vector<pair<U3,int>>dense;for(auto [u,c]:tight){if(u[0]||u[2])dense.push_back({u,c});else assert(u[1]>=0&&u[1]<=11LL*c);}assert((dense==vector<pair<U3,int>>{{{-319,-837,-99},1},{{289,726,-84},4}}));auto [a,ca]=dense[0];auto [b,cb]=dense[1];map<int,vector<int>>pred;long long calls=0,leaves=0;
 auto rec=[&](auto&&self,int x,U3 rem,int cost,int minArc)->void{calls++;if(x==0){leaves++;for(int i=0;i*ca<=N-12-cost;i++)for(int j=0;i*ca+j*cb<=N-12-cost;j++)if(i*a[0]+j*b[0]==rem[0]&&i*a[2]+j*b[2]==rem[2]){long long e=rem[1]-i*a[1]-j*b[1],left=N-12-cost-i*ca-j*cb;assert(e<0||e>11*left);}return;}if(!pred.count(x)){vector<int>p;for(int a:edges){int y=mod(x-a,M);if(d[y]!=LLONG_MAX&&d[y]+w[a].w==d[x])p.push_back(a);}pred[x]=move(p);}for(int a:pred[x])if(a>=minArc)for(auto [u,c]:w[a].cost)if(cost+c<=N-12){U3 nr=rem;for(int i=0;i<3;i++)nr[i]-=u[i];self(self,mod(x-a,M),nr,cost+c,a);}};rec(rec,tc,{T[0],T[2],T[3]},0,0);assert(calls==1127868&&leaves==892364);cout<<"clique plus isolates adhesion cap12 omega12: excluded through 26, optimal path calls "<<calls<<" leaves "<<leaves<<'\n';
}
int main(){E e;array<int,13>counts{};set<tuple<int,int,R>>unique;while(cin>>e.n>>e.k>>e.r[0]>>e.r[1]>>e.r[2]>>e.r[3]>>e.kind>>e.code>>e.extra){assert(e.n>=1&&e.n<=12&&e.k>=1&&e.k<=e.n);assert(unique.emplace(e.n,e.k,e.r).second);V.push_back(e);counts[e.n]++;}assert((counts==array<int,13>{0,1,2,4,9,21,54,152,471,1638,6380,28354,143406}));K[0]={1,0,0,0};for(int i=1;i<=12;i++)K[i]=add(K[i-1],xm(K[i-1]));
 R D={-1961,0,786,-221};columns(9,9,[&](E,int s,R z){if(s<=7)assert(dot(D,z)>=0);});assert(dot(D,sub(R{},K[9]))<0);
 cliqueIsolates12();cout<<"PASS clique-plus-isolates separators\n";
}
