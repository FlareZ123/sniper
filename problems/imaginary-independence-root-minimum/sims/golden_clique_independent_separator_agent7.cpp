// Mixed clique/independent adhesion and unrestricted treewidth obstructions.
// Reuse the complete library and integer arithmetic from the cap12 checker.
#define main previous_main
#include "golden_clique_sum_cap12_agent7.cpp"
#undef main
using U3=array<long long,3>;
struct Arc{long long w=LLONG_MAX;map<U3,int>cost;};
void nonedge2(){const R D={-580544,47261,234132,-39022},g={-5268,-6647,1734,-289},T=sub(R{},K[12]);const long long L=944767,B=2871928;const int M=944767;vector<long long>w(M,LLONG_MAX);auto put=[&](R z,int c){long long a=L*c-dot(D,z);assert(a>=0);int k=mod(dot(g,z),M);if(k&&a<=B)w[k]=min(w[k],a);};columns(12,12,[&](E e,int s,R z){put(z,e.n-s);});for(auto e:V)if(e.n>2&&e.k<e.n)put(sub(e.r,R{1,2,0,0}),e.n-2);vector<int>edges;for(int a=1;a<M;a++)if(w[a]!=LLONG_MAX)edges.push_back(a);assert(edges.size()==13312);vector<long long>d(M,LLONG_MAX);priority_queue<pair<long long,int>,vector<pair<long long,int>>,greater<pair<long long,int>>>pq;d[0]=0;pq.push({0,0});int nodes=0;while(!pq.empty()){auto [dist,x]=pq.top();pq.pop();if(dist!=d[x])continue;nodes++;for(int a:edges){if(w[a]>B-dist)continue;int y=x+a;if(y>=M)y-=M;long long nd=dist+w[a];if(nd<d[y]){d[y]=nd;pq.push({nd,y});}}}assert(nodes==67856&&d[mod(dot(g,T),M)]==LLONG_MAX);cout<<"independent adhesion<=2 cap12 omega12: excluded through 36, states "<<nodes<<'\n';}
void mixed12(){const int M=55407,L=5037,B=29926,N=26;const R D={108,0,0,-2027},g={-84,0,0,-289},T=sub(R{},K[12]);assert(L*(N-12-T[1])-dot(D,T)==B);vector<Arc>w(M);map<U3,int>tight;
 auto put=[&](R z,int c){long long a=L*(c-z[1])-dot(D,z);assert(a>=0);int k=mod(dot(g,z),M);U3 u={z[0],z[2],z[3]};if(!a){assert(!k);auto p=tight.emplace(u,c);if(!p.second)p.first->second=min(p.first->second,c);}if(k&&a<=B){if(a<w[k].w){w[k].w=a;w[k].cost.clear();}if(a==w[k].w){auto p=w[k].cost.emplace(u,c);if(!p.second)p.first->second=min(p.first->second,c);}}};
 columns(12,12,[&](E e,int s,R z){put(z,e.n-s);});
 // Independent separator has size <= n-omega+1. If omega<=2, its edges all touch
 // a new vertex, so at most 11 edges per new vertex. Use only a LOWER bound on actual cost.
 for(auto e:V)if(e.n>=3&&e.k<e.n){int c=max(1,e.k-1);if(e.k<=2){assert(e.r[0]==1&&e.r[1]==e.n&&e.r[3]==0&&e.r[2]>=0);c=max(c,int((e.r[2]+10)/11));}R z=sub(e.r,R{1,e.n-c,0,0});put(z,c);}
 vector<int>edges;for(int i=1;i<M;i++)if(w[i].w!=LLONG_MAX)edges.push_back(i);int tc=mod(dot(g,T),M);assert(tc==34096&&edges.size()==397&&tight.size()==39);vector<long long>d(M,LLONG_MAX);priority_queue<pair<long long,int>,vector<pair<long long,int>>,greater<pair<long long,int>>>pq;d[0]=0;pq.push({0,0});int nodes=0;while(!pq.empty()){auto [dist,x]=pq.top();pq.pop();if(dist!=d[x])continue;nodes++;if(x==tc)break;for(int a:edges){if(w[a].w>B-dist)continue;int y=x+a;if(y>=M)y-=M;long long nd=dist+w[a].w;if(nd<d[y]){d[y]=nd;pq.push({nd,y});}}}assert(nodes==1253&&d[tc]==B);
 vector<pair<U3,int>>dense;for(auto [u,c]:tight){if(u[0]||u[2])dense.push_back({u,c});else assert(u[1]>=0&&u[1]<=11LL*c);}assert((dense==vector<pair<U3,int>>{{{-319,-837,-99},1},{{289,726,-84},4}}));auto [a,ca]=dense[0];auto [b,cb]=dense[1];map<int,vector<int>>pred;long long calls=0,leaves=0;
 auto rec=[&](auto&&self,int x,U3 rem,int cost,int minArc)->void{calls++;if(x==0){leaves++;for(int i=0;i*ca<=N-12-cost;i++)for(int j=0;i*ca+j*cb<=N-12-cost;j++)if(i*a[0]+j*b[0]==rem[0]&&i*a[2]+j*b[2]==rem[2]){long long e=rem[1]-i*a[1]-j*b[1],left=N-12-cost-i*ca-j*cb;assert(e<0||e>11*left);}return;}if(!pred.count(x)){vector<int>p;for(int a:edges){int y=mod(x-a,M);if(d[y]!=LLONG_MAX&&d[y]+w[a].w==d[x])p.push_back(a);}pred[x]=move(p);}for(int a:pred[x])if(a>=minArc)for(auto [u,c]:w[a].cost)if(cost+c<=N-12){U3 nr=rem;for(int i=0;i<3;i++)nr[i]-=u[i];self(self,mod(x-a,M),nr,cost+c,a);}};rec(rec,tc,{T[0],T[2],T[3]},0,0);assert(calls==817775&&leaves==591635);cout<<"arbitrary independent adhesion cap12 omega12: excluded through 26, optimal path calls "<<calls<<" leaves "<<leaves<<'\n';
}
void elimination(){// An ordering ending in a maximum clique, at most b-1 later neighbors per exterior vertex.
 auto cols=[&](int b,int r,auto f){f(R{0,1,0,0});for(auto e:V)if(e.n<b&&e.k<r)f(xm(e.r));};
 auto sep=[&](int b,int r,R D){cols(b,r,[&](R z){assert(dot(D,z)>=0);});assert(dot(D,sub(R{},K[r]))<0);};
 auto dual1=[&](int b,int r,int L,R D,int bound){cols(b,r,[&](R z){assert(L-dot(D,z)>=0);});long long t=dot(D,sub(R{},K[r]));assert(r+(t+L-1)/L==bound);};
 auto q1=[&](int b,int r,int L,R D,int M,R g,int bound,long long distExpected){vector<long long>w(M,LLONG_MAX);cols(b,r,[&](R z){long long a=L-dot(D,z);assert(a>=0);int k=mod(dot(g,z),M);if(k)w[k]=min(w[k],a);});vector<int>edges;for(int a=1;a<M;a++)if(w[a]!=LLONG_MAX)edges.push_back(a);R T=sub(R{},K[r]);int tc=mod(dot(g,T),M);vector<long long>d(M,LLONG_MAX);priority_queue<pair<long long,int>,vector<pair<long long,int>>,greater<pair<long long,int>>>pq;d[0]=0;pq.push({0,0});while(!pq.empty()){auto [dist,x]=pq.top();pq.pop();if(dist!=d[x])continue;if(x==tc)break;for(int a:edges){int y=x+a;if(y>=M)y-=M;long long nd=dist+w[a];if(nd<d[y]){d[y]=nd;pq.push({nd,y});}}}assert(d[tc]==distExpected&&r+(dot(D,T)+d[tc]+L-1)/L==bound);};
 for(int b=8;b<=10;b++){sep(b,4,{1,(b==8?12:b==9?18:27),0,0});sep(b,5,{-1,0,0,0});sep(b,6,{-1,0,0,0});}
 sep(8,7,{-111,0,12,-7});sep(8,8,{-115,0,36,-21});
 sep(9,7,{-137,0,32,-16});dual1(9,8,195,{904,195,-288,144},67);q1(9,9,23,{-7,23,0,-6},368,{7,0,0,6},36,7);
 sep(10,7,{-341,0,100,-45});dual1(10,8,168,{187,168,-60,27},40);q1(10,9,43,{-12,43,0,-12},86,{1,0,0,1},35,51);q1(10,10,287,{-42,287,0,-120},574,{-14,0,0,1},34,670);
 sep(11,4,{1,36,0,0});sep(11,5,{-1,0,0,0});sep(11,6,{-265,0,40,-16});dual1(11,7,34,{973,34,-315,126},205);dual1(11,8,1690,{-33,1690,0,-36},32);dual1(11,9,42,{-11,42,0,-12},33);q1(11,10,821,{-95,821,0,-336},821,{-25,0,0,-2},30,1524);
 cout<<"elimination cap8 impossible, cap9 >=36, cap10 >=34, cap11 omega<=10 >=30\n";
}
int main(){E e;array<int,13>counts{};set<tuple<int,int,R>>unique;while(cin>>e.n>>e.k>>e.r[0]>>e.r[1]>>e.r[2]>>e.r[3]>>e.kind>>e.code>>e.extra){assert(e.n>=1&&e.n<=12&&e.k>=1&&e.k<=e.n);assert(unique.emplace(e.n,e.k,e.r).second);V.push_back(e);counts[e.n]++;}assert((counts==array<int,13>{0,1,2,4,9,21,54,152,471,1638,6380,28354,143406}));K[0]={1,0,0,0};for(int i=1;i<=12;i++)K[i]=add(K[i-1],xm(K[i-1]));
 // For cap9 with no clique separator of size 8, max clique must be 9 by the cap10 separator.
 R D={-1961,0,786,-221};columns(9,9,[&](E,int s,R z){if(s<=7)assert(dot(D,z)>=0);});assert(dot(D,sub(R{},K[9]))<0);
 nonedge2();mixed12();elimination();cout<<"PASS mixed separators and elimination\n";
}
