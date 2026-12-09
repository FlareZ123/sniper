// Exact rank-zero mixed-class relaxation for (n,m,E)=(19,7,11).
// Reads the surviving canonical arrays from seven_low_mass106.cpp.
#include <bits/stdc++.h>
using namespace std; constexpr int m=7,a=12,N=19,R=9; using A=array<int,m>; using Mat=array<A,m>;
int ov(const A&x,const A&y){int s=0;for(int z=0;z<m;z++)s+=min(x[z],y[z]);return s;}
int mass(const A&x){return accumulate(x.begin(),x.end(),0);}
struct Part{A p;int k;}; vector<Part> parts[3];
void partgen(int z,int k,A&p){if(z==m){for(int s=0;s<=2;s++)if(m-k<=s)parts[s].push_back({p,k});return;}for(int c=0;c<=k;c++){p[z]=c;partgen(z+1,max(k,c+1),p);}}
struct Placement{A col;int charge;};
Mat g,G,L;A p,cap;int k,slack;vector<Placement> pl[m];
uint64_t profiles=0,passed=0,ptrials=0,placements=0; bool emit=false;
// Every possible assignment of the b-th mixed column to the rank-zero classes.
// Heavy b must occur in class p[b]. Other positions may be heavy or offheavy;
// offheavy occurrences outside these classes are unconstrained except by their count.
void genpl(int b,int z,int used,int cst,int outside,A &col){if(cst>slack||outside>a-k)return;if(z==m){pl[b].push_back({col,cst});return;}if(z==b||!g[b][z]){genpl(b,z+1,used,cst,outside,col);return;}
 int q=g[b][z];int available=((1<<k)-1)&~used;
 auto put=[&](int mask,int n){for(int j=0;j<k;j++)if(mask>>j&1)col[j]=z;genpl(b,z+1,used|mask,cst+((mask>>p[z]&1)?0:q),outside+q-n,col);for(int j=0;j<k;j++)if(mask>>j&1)col[j]=b;};
 put(0,0);for(int j=0;j<k;j++)if(available>>j&1){put(1<<j,1);if(q==2)for(int l=j+1;l<k;l++)if(available>>l&1)put((1<<j)|(1<<l),2);}
}
// Lower-bound remaining unit deletions from the strict rank-zero AA slots.
// Applies before all mixed columns are assigned: future cells only add mass.
bool canreduce(int rem){int total=0;for(int i=0;i<k;i++){A H=L[i];int own=0;for(int z=0;z<m;z++)if(p[z]==i){H[z]+=6;own++;}int need=max({0,own-1,mass(H)-N,H[0]-6});for(int z=0;z<m;z++)need=max(need,H[z]-cap[z]);for(int b=0;b<m;b++)need=max(need,ov(H,G[b])-R);total+=need;if(total>rem)return false;}return true;}
bool assigncols(int b,int rem){if(!canreduce(rem))return false;if(b==m){placements++;return true;}for(auto const&v:pl[b]){if(v.charge>rem)continue;for(int i=0;i<k;i++)L[i][v.col[i]]++;bool ok=true;for(int i=0;i<k&&ok;i++){if(L[i][0]>6)ok=false;for(int j=0;j<m&&ok;j++)if(ov(L[i],G[j])>R)ok=false;}
 if(ok&&assigncols(b+1,rem-v.charge)){for(int i=0;i<k;i++)L[i][v.col[i]]--;return true;}for(int i=0;i<k;i++)L[i][v.col[i]]--;}
 return false;
}
bool profile(){G=g;for(int b=0;b<m;b++)G[b][0]+=m;for(int z=0;z<m;z++){cap[z]=a;for(int b=0;b<m;b++)cap[z]+=g[b][z]>0;}cap[0]=6;
 for(int z=1;z<m;z++)if(g[z][z]>R)cap[z]=min(cap[z],R);
 for(auto const&P:parts[slack]){p=P.p;k=P.k;int need=m-k;for(int b=0;b<m;b++){int seen=1<<p[b];for(int z=0;z<m;z++)if(z!=b&&g[b][z]){if(seen>>p[z]&1)need++;seen|=1<<p[z];}}
 if(need>slack)continue;ptrials++;bool ok=true;for(int b=0;b<m;b++){pl[b].clear();A col;col.fill(b);genpl(b,0,1<<p[b],0,0,col);if(pl[b].empty())ok=false;}if(!ok)continue;L={};if(assigncols(0,slack))return true;
 }return false;
}
int main(int argc,char**){A q{};partgen(0,0,q);emit=argc>1;int E;while(cin>>E>>slack){assert(E==11&&slack>=0&&slack<=2);for(auto&r:g)for(int&v:r)if(!(cin>>v))return 2;int M=0,ee=0;for(int b=0;b<m;b++){assert(mass(g[b])==a&&g[b][b]>=9);for(int z=0;z<m;z++){assert(g[b][z]>=0);M+=g[b][z]*(g[b][z]-1)/2;if(z!=b){assert(g[b][z]<=2);ee+=g[b][z];}}for(int c=0;c<b;c++)assert(ov(g[b],g[c])<=2);}assert(ee==11&&M+slack==347);profiles++;if(profile()){passed++;if(emit){cout<<E<<' '<<slack;for(auto&r:g)for(int v:r)cout<<' '<<v;cout<<'\n';}}
 }cerr<<"DONE profiles="<<profiles<<" passed="<<passed<<" ptrials="<<ptrials<<" placements="<<placements<<'\n';return passed?1:0;}
