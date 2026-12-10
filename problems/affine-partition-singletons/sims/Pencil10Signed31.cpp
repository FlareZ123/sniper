// Exhaustive signed local moment test over F17, mass204 r=10.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int p=17,J=12;
int md(int x){x%=p;return x<0?x+p:x;}
int pw[p][J+20],inv[p];
using V=vector<int>;
struct MS{array<int,J+1> mom{};unsigned mask=0;};
vector<MS> multis[7]; vector<map<uint64_t,int>> lookup(7);
uint64_t key(const array<int,J+1>&m,int n){uint64_t k=0;for(int j=1;j<=n;j++)k=k*p+m[j];return k;}
void msgen(int n,int depth,int start,MS m){if(depth==n){int i=multis[n].size();multis[n].push_back(m);bool ok=lookup[n].emplace(key(m.mom,n),i).second;assert(ok);return;}for(int x=start;x<p;x++){MS u=m;u.mask|=1u<<x;for(int j=1;j<=J;j++)u.mom[j]=md(u.mom[j]+pw[x][j]);msgen(n,depth+1,x,u);}}
V mul(const V&a,const V&b){V c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]=md(c[i+j]+a[i]*b[j]);return c;}
int ev(const V&a,int s){int y=0;for(int i=(int)a.size()-1;i>=0;i--)y=md(y*s+a[i]);return y;}
struct Profile {int g,B,k,c,d,h,jlim,amin,plo,phi;V killed,exps,roots,Q,P,D,H,R;int ds[p],rs[p],hs[p];bool forbidden[40]{};int F[p];int W[J+1][p]{};int mat[3][3]{};uint64_t nodes=0,leaves=0,clean=0,extended=0,absent=0;bool verbose=false;
 void run(){B=6+g;k=killed.size();c=roots.size();d=0;D=H=R={1};for(int i=0;i<k;i++){d+=exps[i];for(int j=0;j<exps[i];j++)D=mul(D,{md(-killed[i]),1});for(int j=1;j<exps[i];j++)H=mul(H,{md(-killed[i]),1});}for(int x:roots)R=mul(R,{md(-x),1});h=d-k;jlim=B+1-c;assert(jlim<=J);V rad={1};for(int x:killed)rad=mul(rad,{md(-x),1});V num=mul(rad,R); // P=rad*R/H Laurent, repeat root 0
 if(h){for(int i=0;i<h;i++)assert(H[i]==0);}P=num;plo=-h;phi=(int)num.size()-1-h;amin=h? h:0;for(int a=amin;a<=B-c-2;a++)forbidden[16-a]=true;
 for(int s=0;s<p;s++){ds[s]=ev(D,s);rs[s]=ev(R,s);hs[s]=ev(H,s);for(int a=0;a<=B;a++)W[a][s]=md(ds[s]*rs[s]*pw[s][a]);}
 // Inverse Vandermonde on good roots, rows i cols a.
 int m[3][6]{};for(int a=0;a<c;a++){for(int i=0;i<c;i++)m[a][i]=pw[roots[i]][a];m[a][c+a]=1;}for(int i=0;i<c;i++){int j=i;while(j<c&&!m[j][i])j++;assert(j<c);for(int a=0;a<2*c;a++)swap(m[i][a],m[j][a]);int z=inv[m[i][i]];for(int a=0;a<2*c;a++)m[i][a]=md(m[i][a]*z);for(int b=0;b<c;b++)if(b!=i){z=m[b][i];for(int a=0;a<2*c;a++)m[b][a]=md(m[b][a]-z*m[i][a]);}}for(int i=0;i<c;i++)for(int a=0;a<c;a++)mat[i][a]=m[i][c+a];
 for(int L=0;L<=16-B-k;L++)if(L!=h&&L!=h+1){int top=phi+2*L;if(top>=0&&top<40&&forbidden[top])continue;Q.assign(L+1,0);Q[L]=1;dfs(L-1,L);}
 }
 void dfs(int i,int L){nodes++;if(i<0){test();return;}int e=phi+L+i;bool shear=i==h||i==h+1; if(e>=0&&e<40&&forbidden[e]){int z=0;for(int a=i+1;a<=L;a++)for(int b=i+1;b<=L;b++){int v=e-a-b-plo;if(v>=0&&v<(int)P.size())z+=Q[a]*Q[b]*P[v];}int need=md(-md(z)*inv[2]);if(shear&&need)return;Q[i]=need;dfs(i-1,L);}else if(shear){Q[i]=0;dfs(i-1,L);}else for(int v=0;v<p;v++){Q[i]=v;dfs(i-1,L);} }
 void test(){leaves++;for(int s=0;s<p;s++)if(ds[s])F[s]=md(ev(Q,s)*inv[hs[s]]);for(int j=1;j<=B-c;j++){for(int a=0;a<=B-c-j;a++){int z=0;for(int s=0;s<p;s++)if(W[a][s])z+=W[a][s]*pw[F[s]][j];if(md(z))return;}}clean++;
 array<array<int,J+1>,3>M{};for(int j=1;j<=jlim;j++){int z[J+1]{};for(int a=0;a<=B-j;a++){for(int s=0;s<p;s++)if(ds[s])z[a]+=ds[s]*pw[s][a]*pw[F[s]][j];z[a]=md(-z[a]);}int u[3]{};for(int i=0;i<c;i++){for(int a=0;a<c;a++)u[i]+=mat[i][a]*z[a];u[i]=md(u[i]);M[i][j]=md(pw[F[roots[i]]][j]+u[i]*inv[ds[roots[i]]]);}for(int a=c;a<=B-j;a++){int w=0;for(int i=0;i<c;i++)w+=u[i]*pw[roots[i]][a];if(md(w)!=z[a])return;}}
 int mn[3],ma[3];for(int i=0;i<c;i++){mn[i]=ma[i]=99;for(int m=1;m<=g-c+1;m++){for(const MS&neg:multis[m]){array<int,J+1> a{};for(int j=1;j<=m+1;j++)a[j]=md(M[i][j]+neg.mom[j]);auto it=lookup[m+1].find(key(a,m+1));if(it==lookup[m+1].end())continue;const MS&pos=multis[m+1][it->second];bool ok=true;for(int j=m+2;j<=jlim;j++)if(md(pos.mom[j]-neg.mom[j])!=M[i][j]){ok=false;break;}if(!ok)continue;mn[i]=min(mn[i],m);if(neg.mask&~pos.mask)ma[i]=min(ma[i],m);}if(ma[i]<99)break;}}
 int sum=0;for(int i=0;i<c;i++)sum+=mn[i];if(sum>g)return;extended++;for(int i=0;i<c;i++)if(sum-mn[i]+ma[i]<=g){absent++;if(verbose&&absent<=3){cerr<<"ABSENT g="<<g<<" killed=";for(int j=0;j<k;j++)cerr<<killed[j]<<":"<<exps[j]<<",";cerr<<" roots=";for(int x:roots)cerr<<x<<",";cerr<<" Q=";for(int x:Q)cerr<<x<<",";cerr<<"\n";}break;}
 }
};
int main(int argc,char**argv){for(int x=0;x<p;x++){pw[x][0]=1;for(int j=1;j<J+20;j++)pw[x][j]=md(pw[x][j-1]*x);for(int y=1;y<p;y++)if(md(x*y)==1)inv[x]=y;}for(int n=1;n<=6;n++)msgen(n,0,0,{});int minG=argc>1?atoi(argv[1]):1,maxG=argc>2?atoi(argv[2]):5;
 for(int g=minG;g<=maxG;g++){uint64_t profiles=0,nodes=0,leaves=0,clean=0,extended=0,absent=0;for(int n=1;n<=3;n++)for(int t=2;t<(n==3?p:3);t++){V all={0,1,t};all.resize(n);for(int mask=0;mask<(1<<n)-1;mask++){V killed,roots;for(int i=0;i<n;i++)((mask>>i)&1?killed:roots).push_back(all[i]);int k=killed.size(),c=roots.size();if(c>g||k>2)continue;for(int e1=1;e1<=(k?3:1);e1++)for(int e2=1;e2<=(k==2?2:1);e2++){V exps(k,1);if(k)exps[0]=e1;if(k==2)exps[1]=e2;int d=0,shift=0;for(int i=0;i<k;i++){d+=exps[i];if(exps[i]>1)shift=killed[i];}if(d>3)continue;Profile x;x.g=g;x.killed=killed;x.exps=exps;x.roots=roots;for(int&i:x.killed)i=md(i-shift);for(int&i:x.roots)i=md(i-shift);x.verbose=true;x.run();profiles++;nodes+=x.nodes;leaves+=x.leaves;clean+=x.clean;extended+=x.extended;absent+=x.absent;}}}cout<<"g="<<g<<" profiles="<<profiles<<" nodes="<<nodes<<" leaves="<<leaves<<" clean="<<clean<<" extended="<<extended<<" absent="<<absent<<endl;}
}
