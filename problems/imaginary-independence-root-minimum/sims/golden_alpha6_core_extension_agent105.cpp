// Exact relaxation for extending K_(3,3,3,3,3,3) by up to three high-clique vertices.
// All profiles are sorted six-tuples of common-neighbor counts, each in [0,3].
// Containment of intersections implies coordinatewise domination after sorting.
// The minimum q per p and pair parents (and triple child) is a relaxation,
// never an asserted realization. Enumerate all graphs on the extra vertices.
// Usage: start-target end-target max-five-clique-budget.
#include<bits/stdc++.h>
using namespace std;struct P{array<int,6>a;int p,q;};vector<P>L[4];bool le(const P&a,const P&b){for(int i=0;i<6;i++)if(a.a[i]>b.a[i])return false;return true;}
void gen(int s,int i,int lo,array<int,6>&a){if(i==6){int k=count_if(a.begin(),a.end(),[](int x){return x>0;});if(k>6-s)return;int C[7]={1};for(int d:a)for(int j=6;j>=1;j--)C[j]+=d*C[j-1];L[s].push_back({a,C[6-s],C[5-s]});return;}for(int x=lo;x<=3;x++){a[i]=x;gen(s,i+1,x,a);}}
struct Q{int p,q;};vector<Q> table[85][85][86]; // lower q for each product p, given parent singles i,j and optional triple t
void init(){array<int,6>a{};for(int s=1;s<=3;s++)gen(s,0,0,a);for(int i=0;i<(int)L[1].size();i++)for(int j=0;j<(int)L[1].size();j++)for(int t=-1;t<(int)L[3].size();t++){int mn[82];fill(mn,mn+82,10000);for(auto&p:L[2])if(le(p,L[1][i])&&le(p,L[1][j])&&(t<0||le(L[3][t],p)))mn[p.p]=min(mn[p.p],p.q);for(int p=0;p<=81;p++)if(mn[p]<10000)table[i][j][t+1].push_back({p,mn[p]});}}
int check(int m,int target,int budget){int n=L[1].size();int best=10000;for(int i=0;i<n;i++)for(int j=(m>=2?i:0);j<(m>=2?n:1);j++)for(int k=(m>=3?j:0);k<(m>=3?n:1);k++){int p=L[1][i].p+(m>=2?L[1][j].p:0)+(m>=3?L[1][k].p:0);int q=L[1][i].q+(m>=2?L[1][j].q:0)+(m>=3?L[1][k].q:0);if(p>target||q>budget)continue;int vs[3]={i,j,k};int E[3][2]={{0,1},{0,2},{1,2}};int es=m*(m-1)/2;
for(int mask=0;mask<(1<<es);mask++){bool tri=m==3&&mask==7;for(int t=-1;t<(tri?(int)L[3].size():0);t++){if(tri&&t<0)continue;int pp=p+(t<0?0:L[3][t].p),qq=q+(t<0?0:L[3][t].q);if(pp>target||qq>budget)continue;
// Relax pair constraints by taking minimum q for each p; require all high support degrees positive only if cheap.
vector<Q> opts[3];bool ok=1;for(int e=0;e<es;e++){if(mask>>e&1){opts[e]=table[vs[E[e][0]]][vs[E[e][1]]][t+1];if(opts[e].empty()){ok=0;break;}}else opts[e]={{0,0}};}for(int e=es;e<3;e++)opts[e]={{0,0}};if(!ok)continue;
for(auto a:opts[0]){if(pp+a.p>target||qq+a.q>budget)continue;for(auto b:opts[1]){int rem=target-pp-a.p-b.p;if(rem<0||qq+a.q+b.q>budget)continue;for(auto c:opts[2])if(c.p==rem&&qq+a.q+b.q+c.q<=budget){int degree[3]={L[1][i].p,L[1][j].p,L[1][k].p};Q zz[3]={a,b,c};for(int e=0;e<es;e++)if(mask>>e&1){degree[E[e][0]]+=zz[e].p;degree[E[e][1]]+=zz[e].p;}if(t>=0)for(int v=0;v<m;v++)degree[v]+=L[3][t].p;if(*min_element(degree,degree+m)<=0)continue;best=min(best,qq+a.q+b.q+c.q);}}}
}}
}return best;}
int main(int argc,char**argv){init();cerr<<"sizes "<<L[1].size()<<","<<L[2].size()<<","<<L[3].size()<<"\n";int a=argc>1?atoi(argv[1]):140,b=argc>2?atoi(argv[2]):a,budget=argc>3?atoi(argv[3]):275;for(int t=a;t<=b;t++)for(int m=1;m<=3;m++){int k=check(m,t,budget);cout<<"target="<<t<<" m="<<m<<" min="<<k<<"\n";cout.flush();}}
