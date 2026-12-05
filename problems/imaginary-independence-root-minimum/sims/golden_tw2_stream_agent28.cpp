// Low-memory exact support oracle for partial 2-tree exteriors.
// Separator states are two degrees, their intersection, and actual edge status.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
#include <limits>
using namespace std;using L=int64_t;using R=array<L,4>;
const L INF=(1LL<<60);R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}R X(R a){return{-a[3],a[0],a[1]-3*a[3],a[2]};}L dot(R a,R b){__int128 s=0;for(int i=0;i<4;i++)s+=(__int128)a[i]*b[i];assert(-INF<s&&s<INF);return L(s);}R basis[4][64];
struct Choice{uint8_t v=0,p=0,q=0,t=0,mask=0;};struct Cell{L cost=INF;Choice c{};};
struct Solver{
 int r,q,m,d;R w;L B[4][64],tri[64][64];uint8_t trix[64][64];vector<Cell> f0,f1,f2;vector<L>forest;vector<int>fsize;
 Solver(int r_,int q_,int m_):r(r_),q(q_),m(m_),d(r_),f0(m+1),f1(size_t(m+1)*r),f2(q>=3?size_t(m+1)*2*r*r*r:0),forest(m+1),fsize(m+1){assert(r>=1&&r<=40&&q>=1&&q<=3&&m>=1&&m<=40);}
 Cell& F1(int k,int a){assert(k>=1&&k<=m&&a>=0&&a<r);return f1[size_t(k)*r+a];}
 Cell& F2(int k,int e,int a,int b,int t){assert(k>=1&&k<=m&&a>=0&&b>=0&&a<r&&b<r&&0<=t&&t<=min(a,b));if(a>b)swap(a,b);return f2[(((size_t(k)*2+e)*r+a)*r+b)*r+t];}
 L lc(Choice c,int b,int edge){L z=B[1][c.v];if(b>=1&&(c.mask&1))z+=B[2][c.p];if(b>=2&&(c.mask&2))z+=B[2][c.q];if(b==2&&edge&&c.mask==3)z+=B[3][c.t];return z;}
 R lr(Choice c,int b,int edge){R z=basis[1][c.v];if(b>=1&&(c.mask&1))z=add(z,basis[2][c.p]);if(b>=2&&(c.mask&2))z=add(z,basis[2][c.q]);if(b==2&&edge&&c.mask==3)z=add(z,basis[3][c.t]);return z;}
 L getH(int b,int a,int bdeg,Choice c,int l,int&typ){L h=INF;typ=-1;if(q>=2){h=F1(l,c.v).cost;typ=0;}if(q>=3&&b>=1){L z=F2(l,c.mask&1,a,c.v,c.p).cost;if(z<h){h=z;typ=1;}}if(q>=3&&b==2){L z=F2(l,(c.mask>>1)&1,bdeg,c.v,c.q).cost;if(z<h){h=z;typ=2;}}return h;}
 L children(int b,int a,int bdeg,Choice c,int k,int*split=nullptr,int*types=nullptr){if(!k)return 0;L H[41],G[41];G[0]=0;for(int l=1;l<=k;l++){int typ;H[l]=getH(b,a,bdeg,c,l,typ);if(types)types[l]=typ;L best=INF;int p=-1;for(int j=1;j<=l;j++){if(H[j]==INF||G[l-j]==INF)continue;L z=H[j]+G[l-j];if(z<best){best=z;p=j;}}G[l]=best;if(split)split[l]=p;}return G[k];}
 void consider(Cell&out,int b,int a,int bdeg,int e,Choice c,int k){L g=children(b,a,bdeg,c,k-1);if(g==INF)return;L z=lc(c,b,e)+g;if(z<out.cost){out.cost=z;out.c=c;}}
 R rec(int k,int b,int a=0,int bdeg=0,int t=0,int e=0){if(b==2&&a>bdeg)swap(a,bdeg);Cell&cell=b==0?f0[k]:b==1?F1(k,a):F2(k,e,a,bdeg,t);assert(cell.cost!=INF);Choice c=cell.c;R z=lr(c,b,e);int split[41],typ[41];L g=children(b,a,bdeg,c,k-1,split,typ);assert(lc(c,b,e)+g==cell.cost);for(int j=k-1;j;){int l=split[j];assert(l>=1&&l<=j);int h=typ[l];assert(h>=0);if(h==0)z=add(z,rec(l,1,c.v));else if(h==1)z=add(z,rec(l,2,a,c.v,c.p,c.mask&1));else z=add(z,rec(l,2,bdeg,c.v,c.q,(c.mask>>1)&1));j-=l;}assert(dot(z,w)==cell.cost);return z;}
 pair<L,R> solve(R w_){w=w_;fill(f0.begin(),f0.end(),Cell{});fill(f1.begin(),f1.end(),Cell{});fill(f2.begin(),f2.end(),Cell{});for(int s=0;s<=3;s++)for(int k=0;k<=r;k++)B[s][k]=dot(basis[s][k],w);for(int l=0;l<=r;l++){L z=INF;int j=-1;for(int h=l;h<=r;h++){if(B[3][h]<z){z=B[3][h];j=h;}tri[l][h]=z;trix[l][h]=j;}}
 for(int k=1;k<=m;k++){
  // root and one-vertex separators
  for(int v=0;v<r;v++)consider(f0[k],0,0,0,0,Choice{uint8_t(v),0,0,0,0},k);
  if(q>=2&&k+1<=m)for(int a=0;a<r;a++)for(int v=0;v<r;v++)for(int p=max(0,a+v-r);p<=min(a,v);p++)for(int e=0;e<=1;e++){if(e&&p>r-2)continue;consider(F1(k,a),1,a,0,0,Choice{uint8_t(v),uint8_t(p),0,0,uint8_t(e)},k);}
  // parent pair a,b with overlap t0; exact Venn extension via integer interval for triple intersection.
  if(q>=3&&k+2<=m)for(int a=0;a<r;a++)for(int b=a;b<r;b++)for(int t0=max(0,a+b-r);t0<=a;t0++)for(int e=0;e<=1;e++){
   if(e&&t0>r-2)continue;int c10=a-t0,c01=b-t0,c00=r-a-b+t0;Cell&out=F2(k,e,a,b,t0);
   for(int v=0;v<r;v++)for(int p=max(0,a+v-r);p<=min(a,v);p++)for(int q0=max(0,b+v-r);q0<=min(b,v);q0++){
    int lo=max({0,p-c10,q0-c01,p+q0-v});int hi=min({t0,p,q0,c00+p+q0-v});if(lo>hi)continue;
    for(int mask=0;mask<4;mask++){if((mask&1)&&p>r-2)continue;if((mask&2)&&q0>r-2)continue;int t=lo;if(e&&mask==3){int h=min(hi,r-3);if(lo>h)continue;t=trix[lo][h];}consider(out,2,a,b,e,Choice{uint8_t(v),uint8_t(p),uint8_t(q0),uint8_t(t),uint8_t(mask)},k);}
   }
  }
 }
 fill(forest.begin(),forest.end(),INF);forest[0]=0;for(int k=1;k<=m;k++)for(int l=1;l<=k;l++){if(f0[l].cost==INF||forest[k-l]==INF)continue;L z=f0[l].cost+forest[k-l];if(z<forest[k]){forest[k]=z;fsize[k]=l;}}
 assert(forest[m]!=INF);R z=basis[0][r];for(int k=m;k;){int l=fsize[k];assert(l>=1&&l<=k);z=add(z,rec(l,0));k-=l;}assert(dot(z,w)==B[0][r]+forest[m]);return {dot(z,w),z};
 }
};
int main(int argc,char**argv){for(int k=0;k<64;k++){basis[0][k]=k?add(basis[0][k-1],X(basis[0][k-1])):R{1,0,0,0};for(int d=1;d<=3;d++)basis[d][k]=X(basis[d-1][k]);}if(argc==1){int r,q,m;R w;L expected;while(cin>>r>>q>>m>>w[0]>>w[1]>>w[2]>>w[3]>>expected){Solver s(r,q,m);auto[val,z]=s.solve(w);if(expected!=INF)assert(val==expected);cout<<"CERT "<<r<<" "<<q<<" "<<m<<" min="<<val<<endl;}return 0;}int r=atoi(argv[1]),q=atoi(argv[2]),m=atoi(argv[3]);Solver s(r,q,m);R w;while(cin>>w[0]>>w[1]>>w[2]>>w[3]){auto[val,z]=s.solve(w);cout<<"MIN "<<val<<" RES "<<z[0]<<" "<<z[1]<<" "<<z[2]<<" "<<z[3]<<endl;}return 0;}
