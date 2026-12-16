#include <bits/stdc++.h>
using namespace std; using ll=long long;
int C2(int x){return x*(x-1)/2;}
int bal(int x,int q){int a=x/q,b=x%q;return q*C2(a)+b*a;}
int rank2(vector<int> h,int m){int bas[16]{},r=0;for(int x:h)while(x){int j=31-__builtin_clz((unsigned)x);if(bas[j])x^=bas[j];else{bas[j]=x;++r;break;}}return r;}
int W[24][576];
void initW(){for(int a=1;a<24;++a){vector<int>v;for(int i=0;i<a;++i)for(int j=0;j<a;++j)v.push_back(i+j);sort(v.begin(),v.end());for(int i=0;i<a*a;++i)W[a][i+1]=W[a][i]+v[i];}}
int wbal(int a,int t,int p){if(!p)return t?1000000:0;return (p-t%p)*W[a][t/p]+(t%p)*W[a][t/p+1];}
// All bounds are integer. We do not assume rank<=3 or a flat-form classification.
struct Sig{
 int n,m,a,R,p0,ng,q[8]{},deg[8]{},g[8][8]{},G[8]{},N[8]{},classes[8]{},mask0,mask1,budget;
 // p0 counts labels with H(c,z)=0; class masks encode actual labels for representative.
 vector<int> h; int M;
};
ll census=0,hsort=0,mpass=0,sigpass=0,comps=0,pass=0,rej[8]{};
set<vector<int>> seen;ofstream out;
// Layer relaxation on a subset of B rows with each row mass N_j in class j.
int layer(const Sig&s,int b,int P){int best=0;for(int l=0;l<=32;l+=2){int total=-l*P;for(int j=0;j<s.ng;++j){int k=b*s.N[j],q=s.q[j];int hist[512]{};for(int i=0;i<s.N[j];++i)for(int z=0;z<b;++z)hist[4*i+l*z]+=q;for(int t=0;k;++t)if(hist[t]){int z=min(k,hist[t]);total+=t*z;k-=z;}}best=max(best,(total+3)/4);}return best;}
void test(Sig &s){++comps;int Ta=0;for(int j=0;j<s.ng;++j)for(int k=0;k<s.ng;++k)Ta+=s.N[j]*s.N[k]*s.g[j][k];s.budget=s.R*C2(s.a)-(wbal(s.a,s.a*s.a-Ta,s.p0)+wbal(s.a,Ta,s.m-s.p0)+1)/2;if(s.budget<0){++rej[0];return;}
 int C=0;for(int j=0;j<s.ng;++j)C+=bal(s.N[j],s.q[j]);if(s.m*C>s.budget){++rej[1];return;}
 int m=s.m,R=s.R;
 // all subset pair-overlap budgets, row-collision lower bounds, then additive disjoint partition
 int all=(1<<m)-1,P[256]{},b[256]{},lo[256]{},dp[256]{};
 for(int mask=1;mask<=all;++mask){int i=__builtin_ctz((unsigned)mask),t=mask&(mask-1);b[mask]=b[t]+1;P[mask]=P[t];for(int j=0;j<m;++j)if(t>>j&1)P[mask]+=R-m+abs(s.deg[i]-s.deg[j]);int Q=0;for(int j=0;j<s.ng;++j)Q+=s.N[j]*bal(b[mask],s.q[j]);if(Q>P[mask]){++rej[2];return;}}
 // strongest full-set layer bound first
 if(layer(s,m,P[all])>s.budget){++rej[3];return;}
 for(int mask=1;mask<=all;++mask){lo[mask]=max(b[mask]*C,layer(s,b[mask],P[mask]));dp[mask]=lo[mask];if(dp[mask]>s.budget-(m-b[mask])*C){++rej[4];return;}}
 for(int mask=1;mask<=all;++mask){int bit=mask&-mask;for(int t=(mask-1)&mask;t;t=(t-1)&mask)if(t&bit)dp[mask]=max(dp[mask],dp[t]+dp[mask^t]);if(dp[mask]>s.budget-(m-b[mask])*C){++rej[5];return;}}
 ++pass;out<<s.n<<' '<<s.m<<' '<<s.M<<' ';for(int x:s.h)out<<x<<' ';out<<s.ng<<' ';for(int j=0;j<s.ng;++j)out<<s.classes[j]<<' '<<s.N[j]<<' ';out<<s.budget<<' '<<dp[all]<<'\n';
}
void genN(Sig&s,int j,int rem){if(j==s.ng){if(!rem)test(s);return;}for(int x=1;x<=rem-(s.ng-j-1);++x){s.N[j]=x;genN(s,j+1,rem-x);}}
void process(Sig&s){int m=s.m;vector<int>&H=s.h;int R=s.R;vector<int> ds;for(int x:H)ds.push_back(__builtin_popcount((unsigned)x));if(!is_sorted(ds.begin()+2,ds.end()))return;++hsort;
 int P=0;for(int i=0;i<m;++i)for(int j=i+1;j<m;++j)P+=R-m+abs(ds[i]-ds[j]);sort(ds.begin(),ds.end());for(int i=0;i<m;++i)s.deg[i]=ds[i];s.p0=m-__builtin_popcount((unsigned)H[0]);
 for(int M=1;M<(1<<m);++M){map<int,int> gr;for(int i=0;i<m;++i)if(M>>i&1)gr[H[i]&M]|=1<<i;vector<int> cl;for(auto [k,v]:gr)cl.push_back(v);int qm=0;for(int v:cl)qm=max(qm,__builtin_popcount((unsigned)v));if(s.a*bal(m,qm)>P)continue;++mpass;
  // signature: sort classes by size, H(c,z) group, distinguished c,d membership. Adjacency retained.
  auto desc=[&](int v){return array<int,4>{__builtin_popcount((unsigned)v),__builtin_popcount((unsigned)(v&H[0])),!!(v&1),!!(v&2)};};
  sort(cl.begin(),cl.end(),[&](int a,int b){return desc(a)<desc(b);});int ng=cl.size();if(ng>s.a)continue;
  // canonical class ordering under equal descriptors, by adjacency lexicographic minimum.
  // avoid factorial explosion: classes>=5 with qm small are already rejected by collision bound.
  vector<int> perm(ng);iota(perm.begin(),perm.end(),0);vector<int> key,bestcl;
  do{bool valid=true;for(int j=0;j<ng;++j)if(desc(cl[perm[j]])!=desc(cl[j])){valid=false;break;}if(!valid)continue;vector<int> k={s.n,m,s.p0,ng};k.insert(k.end(),ds.begin(),ds.end());for(int j=0;j<ng;++j){auto a=desc(cl[perm[j]]);k.insert(k.end(),a.begin(),a.end());}for(int j=0;j<ng;++j)for(int l=0;l<ng;++l){int x=__builtin_ctz((unsigned)cl[perm[j]]),y=__builtin_ctz((unsigned)cl[perm[l]]);k.push_back((H[x]>>y)&1);}if(key.empty()||k<key){key=move(k);bestcl.clear();for(int j:perm)bestcl.push_back(cl[j]);}}while(next_permutation(perm.begin(),perm.end()));
  if(!seen.insert(key).second)continue;++sigpass;cl=move(bestcl);s.M=M;s.ng=ng;for(int j=0;j<ng;++j){s.classes[j]=cl[j];s.q[j]=__builtin_popcount((unsigned)cl[j]);for(int k=0;k<ng;++k)s.g[j][k]=(H[__builtin_ctz((unsigned)cl[j])]>>__builtin_ctz((unsigned)cl[k]))&1;}
  genN(s,0,s.a);
 }
}
int main(int argc,char**argv){int n=atoi(argv[1]);int mm=argc>2?atoi(argv[2]):0;initW();out.open("highrank-"+to_string(n)+"-"+to_string(mm)+".surv");for(int m=5;m<=(n-1)/2;++m)if(!mm||m==mm){if(m>7)break;Sig s;s.n=n;s.m=m;s.a=n-m;s.R=(n-1)/2;int k=m-1;vector<pair<int,int>> cells;for(int i=0;i<k;++i)for(int j=i;j<k;++j)if(i||j)cells.push_back({i,j});for(int bits=0;bits<(1<<(int)cells.size());++bits){vector<int>h(k);for(int p=0;p<(int)cells.size();++p)if(bits>>p&1){auto [i,j]=cells[p];h[i]|=1<<j;h[j]|=1<<i;}if(rank2(h,k)<4)continue;++census;s.h.clear();s.h.push_back((h[0]<<1)|(h[0]&1));for(int x:h)s.h.push_back((x<<1)|(x&1));process(s);}cerr<<"m="<<m<<" census "<<census<<" degree-sorted "<<hsort<<" M-pass "<<mpass<<" signatures "<<sigpass<<" populations "<<comps<<" survivors "<<pass<<" rejected ";for(ll x:rej)cerr<<x<<' ';cerr<<'\n';}
}
