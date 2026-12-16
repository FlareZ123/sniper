// Singular-axis sextic census: every rank profile, exact weighted interpolation.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
using namespace std;
constexpr int r=6,Q=17,NMAX=9;
using E=array<array<int,7>,7>;
using Powers=array<array<int,10>,10>;
using Vec=array<int,3>;
using Root=array<int,r>;
using Coeff=array<int,r-1>;
int inv[17],fall[10][4],df[10][10][4],pw[17][10];
int mod(int x){ x%=17;return x<0?x+17:x; }
int code(const Coeff &a){int z=0;for(int x:a)z=17*z+x;return z;}
Coeff es(const Root&a){array<int,7> e={1,0,0,0,0,0,0};for(int u:a)for(int j=r;j>0;j--)e[j]=mod(e[j]+u*e[j-1]);assert(e[1]==0);return {e[2],e[3],e[4],e[5],e[6]};}
Powers powers(const E&e,int K,int N=9){Powers p={};for(int j=1;j<=N;j++){
 for(int k=0;k<=min(j,K);k++){
 int s=0;for(int i=2;i<=min(j-1,r);i++){
  int t=0;for(int u=max(0,k-(j-i));u<=min(i,k);u++)t+=e[i][u]*p[j-i][k-u];s+=(i&1?t:-t);
 }
 if(j<=r)s+=(j&1?j:-j)*e[j][k];p[j][k]=mod(s);
 }
 }return p;}
int recur(const E&e,const Powers&p,int a,int b,int t){int out=0;for(int i=0;i<=r;i++){
 int n=r-i+a+b;int v0=max(0,t-(n-b));int v1=min(i,t);
 for(int u=v0;u<=v1;u++){int v=t-u;out+=(i&1?-1:1)*e[i][u]*p[n][v+b]*df[n][v+b][b];}
 }return mod(out);}
int num(int stage){return stage==2?2:3;}
Vec constraints(const E&e,int stage){auto p=powers(e,stage);Vec out={recur(e,p,0,2,stage-2),recur(e,p,1,2,stage-2),0};if(stage>=3)out[2]=recur(e,p,0,3,stage-3);return out;}
struct Lin{
 int n,m,rank;array<array<int,5>,3> A;array<Vec,3>T;array<int,5> piv,freec;int nf;
 Lin(const E&e,int stage){n=7-stage;m=num(stage);rank=0;nf=0;A={};T={};auto base=constraints(e,stage);
 for(int j=0;j<n;j++){auto x=e;x[j+stage][stage]=1;auto c=constraints(x,stage);for(int i=0;i<m;i++)A[i][j]=mod(c[i]-base[i]);}
 for(int i=0;i<m;i++)T[i][i]=1;
 for(int j=0;j<n;j++){int k=rank;while(k<m&&!A[k][j])k++;if(k==m){freec[nf++]=j;continue;}
 swap(A[k],A[rank]);swap(T[k],T[rank]);int f=inv[A[rank][j]];for(int l=0;l<n;l++)A[rank][l]=mod(f*A[rank][l]);for(int l=0;l<m;l++)T[rank][l]=mod(f*T[rank][l]);
 for(int i=0;i<m;i++)if(i!=rank&&A[i][j]){int c=A[i][j];for(int l=0;l<n;l++)A[i][l]=mod(A[i][l]-c*A[rank][l]);for(int l=0;l<m;l++)T[i][l]=mod(T[i][l]-c*T[rank][l]);}
 piv[rank++]=j;
 }
 }
 vector<int> solve(E&e,int stage,const vector<int>&fr)const{auto rhs=constraints(e,stage);vector<int>bad;for(int j=0;j<nf;j++)e[stage+freec[j]][stage]=fr[j];for(int i=0;i<m;i++){int s=0;for(int j=0;j<m;j++)s+=T[i][j]*rhs[j];s=mod(-s);if(i<rank){for(int j=0;j<nf;j++)s-=A[i][freec[j]]*fr[j];e[stage+piv[i]][stage]=mod(s);}else bad.push_back(s);}return bad;}
};
vector<Root> roots;
vector<int> lookup(1419857,-1);
Coeff value(const E&e,int m){Coeff a={};for(int i=2;i<=r;i++)if(m==17)a[i-2]=e[i][i];else for(int j=i;j>=0;j--)a[i-2]=mod(a[i-2]*m+e[i][j]);return a;}
int distinct(Root a){return unique(a.begin(),a.end())-a.begin();}
bool allrec(const E&e){auto p=powers(e,9);for(int b=2;b<=3;b++)for(int a=0;a+b<=3;a++)for(int t=0;t<=r+a;t++)if(recur(e,p,a,b,t))return false;return true;}
struct Mono{array<int,5> a;int weight;};
vector<Mono> monomials(const vector<int>&weights){vector<Mono>out;array<int,5>a={};auto rec=[&](auto&&self,int i,int w)->void{if(i==(int)weights.size()){out.push_back({a,w});return;}for(int k=0;w+k*weights[i]<=6;k++){a[i]=k;self(self,i+1,w+k*weights[i]);}a[i]=0;};rec(rec,0,0);sort(out.begin(),out.end(),[](auto a,auto b){return a.weight<b.weight;});return out;}
int binom[17][5];
using V3=array<int,4>;
struct Interp{
 vector<Mono>ms;vector<vector<pair<int,int>>>lower;
 Interp(const vector<int>&w){ms=monomials(w);lower.resize(ms.size());for(int i=0;i<(int)ms.size();i++)for(int j=0;j<i;j++){int z=1;for(int k=0;k<5;k++){if(ms[j].a[k]>ms[i].a[k]){z=0;break;}z=mod(z*binom[ms[i].a[k]][ms[j].a[k]]);}if(z)lower[i].push_back({j,z});}}
};
vector<int> nsmn(1419857,10000),nsmx(1419857),fullsq(1419857);
uint64_t firstjets=0,xvis=0,zvis=0,consistent=0,recpass=0,profilepass=0,splitpass=0,pairpass=0,fullysplit=0,bad=0;
void check(E&e){consistent++;if(!allrec(e))return;recpass++;array<int,18> a;vector<int>ds;int nf=0;for(int m=0;m<18;m++){int c=code(value(e,m));a[m]=c;if(!fullsq[c]&&!nsmx[c])return;if(fullsq[c])ds.push_back(m);nf+=nsmx[c]!=0;}profilepass++;if(ds.size()<10||nf<5)return;splitpass++;
 Root u=roots[lookup[a[0]]],v=roots[lookup[a[ds[1]]]];int t=ds[1];do{Root sl;for(int i=0;i<6;i++)sl[i]=t==17?v[i]:mod((v[i]-u[i])*inv[t]);bool ok=true;for(int m=0;m<18&&ok;m++){Root x;for(int i=0;i<6;i++)x[i]=m==17?sl[i]:mod(u[i]+m*sl[i]);ok=code(es(x))==a[m];}if(ok){fullysplit++;return;}}while(next_permutation(v.begin(),v.end()));
 bool dp[19][921]={};dp[0][0]=true;int nd=0;for(int c:a){bool nx[19][921]={};for(int f=0;f<=nd;f++)for(int s=0;s<=920;s++)if(dp[f][s]){if(fullsq[c]&&s+fullsq[c]<=920)nx[f+1][s+fullsq[c]]=true;if(nsmx[c])for(int j=nsmn[c];j<=nsmx[c]&&s+j<=920;j+=2)nx[f][s+j]=true;}nd++;for(int f=0;f<=nd;f++)for(int s=0;s<=920;s++)dp[f][s]=nx[f][s];}
 bool ok=false;for(int f=10;f<=13;f++)ok|=dp[f][920];if(!ok)return;pairpass++;bad++;printf("NONSPLIT dirs %zu nf %d codes",ds.size(),nf);for(int c:a)printf(" %d",c);printf(" coeff");for(int i=2;i<=6;i++)for(int j=0;j<=i;j++)printf(" %d",e[i][j]);puts("");fflush(stdout);
}
// Standard ranks and the one-extra-stage4-free case.
V3 evaluate(E e,const vector<Lin>&L,const array<int,5>&x,bool emit=false){V3 ans={};for(int k=2,off=0;k<=6;k++){vector<int>fr;for(int j=0;j<L[k-2].nf;j++)fr.push_back(x[off++]);auto v=L[k-2].solve(e,k,fr);if(k==4){assert(v.size()<=1);if(v.size())ans[0]=v[0];}else if(k==5){assert(v.size()==1);ans[1]=v[0];}else if(k==6){assert(v.size()==2);ans[2]=v[0];ans[3]=v[1];}else assert(v.empty());}if(emit){assert(ans==V3{});check(e);}return ans;}
struct Node{int a,b,c,z,t;V3 v;};
void scan_first(const E&e,const vector<Lin>&L,const Interp&I,bool extra){firstjets++;
 vector<V3>C(I.ms.size());for(int i=0;i<(int)I.ms.size();i++){auto v=evaluate(e,L,I.ms[i].a);for(auto [j,k]:I.lower[i])for(int h=0;h<4;h++)v[h]=mod(v[h]-k*C[j][h]);C[i]=v;if(I.ms[i].weight>4)assert(v[0]==0);if(I.ms[i].weight>5)assert(v[1]==0);}
 vector<Node> nodes;for(int i=0;i<(int)I.ms.size();i++){auto a=I.ms[i].a;assert(a[3]<=2&&a[4]<=1&&!(a[3]&&a[4]));nodes.push_back({a[0],a[1],a[2],a[3],a[4],C[i]});}
 for(int x=0;x<17;x++)for(int y=0;y<17;y++){
  int cf[4][4][4]={};for(auto n:nodes){int k=binom[x][n.a]*binom[y][n.b];int j=n.t?3:n.z;for(int h=0;h<4;h++)cf[n.c][j][h]+=k*n.v[h];}
  for(int zz=0;zz<17;zz++){xvis++;int cc[4][4]={};for(int j=0;j<4;j++)for(int h=0;h<4;h++){int s=0;for(int k=0;k<4;k++)s+=binom[zz][k]*cf[k][j][h];cc[j][h]=mod(s);}assert(cc[2][0]==0&&cc[3][0]==0&&cc[2][1]==0);
   auto evalz=[&](int z,int t){V3 v;for(int h=0;h<4;h++)v[h]=mod(cc[0][h]+cc[1][h]*z+cc[2][h]*binom[z][2]+cc[3][h]*t);return v;};
   auto emit=[&](int z,int t){zvis++;if(evalz(z,t)==V3{})evaluate(e,L,{x,y,zz,z,t},true);};
   auto solve_t=[&](int z){auto v=evalz(z,0);if(!extra){if(v==V3{})emit(z,0);return;}int p=cc[3][1]?1:cc[3][2]?2:cc[3][3]?3:0;if(p)emit(z,mod(-v[p]*inv[cc[3][p]]));else if(v==V3{})for(int t=0;t<17;t++)emit(z,t);};
   if(cc[1][0])solve_t(mod(-cc[0][0]*inv[cc[1][0]]));else if(!cc[0][0]){
    if(!cc[3][1]&&cc[1][1])solve_t(mod(-cc[0][1]*inv[cc[1][1]]));else if(cc[3][1]||!cc[0][1])for(int z=0;z<17;z++)solve_t(z);
   }
  }
 }
}
// All four further exceptional rank profiles: interpolate the exact
// consistency equations, eliminate weight>=4 variables linearly.
using X8=array<int,8>;using Y8=array<int,8>;
struct M8{X8 a;int w;};
vector<M8> monos8(const vector<int>&weights){vector<M8>out;X8 a={};auto rec=[&](auto&&self,int i,int w)->void{if(i==(int)weights.size()){out.push_back({a,w});return;}for(int k=0;w+k*weights[i]<=6;k++){a[i]=k;self(self,i+1,w+k*weights[i]);}a[i]=0;};rec(rec,0,0);sort(out.begin(),out.end(),[](auto a,auto b){return a.w<b.w;});return out;}
struct Rare{
 vector<Lin>L;vector<int>w,stages;vector<M8>ms;vector<vector<pair<int,int>>>lower;int nx,nz,nt,nr,ng;
 Rare(vector<Lin>l):L(l){for(int k=2;k<=6;k++){for(int j=0;j<L[k-2].nf;j++)w.push_back(k);for(int j=L[k-2].rank;j<L[k-2].m;j++)stages.push_back(k);}nx=L[0].nf;nz=L[1].nf;nt=w.size()-nx-nz;nr=stages.size();assert(w.size()<=8&&nr<=8&&nx<=4&&nz<=2&&nt<=3);ng=1+nz+nz*(nz+1)/2+nt;assert(ng<=9);ms=monos8(w);lower.resize(ms.size());for(int i=0;i<(int)ms.size();i++)for(int j=0;j<i;j++){int z=1;for(int k=0;k<8;k++){if(ms[j].a[k]>ms[i].a[k]){z=0;break;}z=mod(z*binom[ms[i].a[k]][ms[j].a[k]]);}if(z)lower[i].push_back({j,z});}}
 Y8 ev(E e,const X8&x,bool emit=false)const{Y8 y={};int id=0;for(int k=2,off=0;k<=6;k++){vector<int>fr;for(int j=0;j<L[k-2].nf;j++)fr.push_back(x[off++]);auto v=L[k-2].solve(e,k,fr);for(int z:v)y[id++]=z;}assert(id==nr);if(emit){assert(y==Y8{});check(e);}return y;}
 int group(X8 a)const{int deg=0;for(int j=nx;j<nx+nz;j++)deg+=a[j];for(int j=0;j<nt;j++)if(a[nx+nz+j]){assert(a[nx+nz+j]==1&&deg==0);return ng-nt+j;}if(deg==0)return 0;if(deg==1){for(int j=0;j<nz;j++)if(a[nx+j])return 1+j;}int g=1+nz;for(int i=0;i<nz;i++)for(int j=i;j<nz;j++,g++){X8 b={};b[nx+i]++;b[nx+j]++;bool same=true;for(int k=nx;k<nx+nz;k++)same&=a[k]==b[k];if(same)return g;}assert(false);return -1;}
 void scan(const E&e)const{firstjets++;auto zero=ev(e,X8{});for(int i=0;i<nr;i++)if(stages[i]==2&&zero[i])return;
  vector<Y8>C(ms.size());for(int i=0;i<(int)ms.size();i++){auto v=ev(e,ms[i].a);for(auto [j,k]:lower[i])for(int h=0;h<nr;h++)v[h]=mod(v[h]-k*C[j][h]);C[i]=v;for(int h=0;h<nr;h++)if(ms[i].w>stages[h])assert(v[h]==0);}
  int xsolve=-1,xrow=-1,xc[5]={};for(int h=0;h<nr;h++)if(stages[h]==3){int a[5]={};for(int i=0;i<(int)ms.size();i++){int sum=0;for(int j=0;j<nx;j++)sum+=ms[i].a[j];if(ms[i].w==0)a[nx]=C[i][h];else if(ms[i].w==2&&sum==1)for(int j=0;j<nx;j++)if(ms[i].a[j])a[j]=C[i][h];}int j=0;while(j<nx&&!a[j])j++;if(j==nx){if(a[nx])return;}else if(xsolve<0){xsolve=j;xrow=h;copy(a,a+5,xc);}}
  struct Term{X8 a;int g;Y8 c;};vector<Term>terms;for(int i=0;i<(int)ms.size();i++){bool nonzero=false;for(int h=0;h<nr;h++)nonzero|=C[i][h]!=0;if(nonzero)terms.push_back({ms[i].a,group(ms[i].a),C[i]});}
  X8 xx={};auto scanx=[&](){if(xsolve>=0){int s=xc[nx];for(int i=0;i<nx;i++)if(i!=xsolve)s+=xc[i]*xx[i];xx[xsolve]=mod(-s*inv[xc[xsolve]]);}xvis++;
   int A[8][9]={};for(auto t:terms){int z=1;for(int j=0;j<nx;j++)z*=binom[xx[j]][t.a[j]];z%=17;for(int h=0;h<nr;h++)A[h][t.g]+=z*t.c[h];}for(int h=0;h<nr;h++)for(int g=0;g<ng;g++)A[h][g]=mod(A[h][g]);
   int rank=0,piv[3]={},freec[3]={},nf=0;
   for(int j=0;j<nt;j++){int g=ng-nt+j,k=rank;while(k<nr&&!A[k][g])k++;if(k==nr){freec[nf++]=j;continue;}for(int l=0;l<ng;l++)swap(A[k][l],A[rank][l]);int f=inv[A[rank][g]];for(int l=0;l<ng;l++)A[rank][l]=mod(f*A[rank][l]);for(int i=0;i<nr;i++)if(i!=rank&&A[i][g]){int f=A[i][g];for(int l=0;l<ng;l++)A[i][l]=mod(A[i][l]-f*A[rank][l]);}piv[rank++]=j;}
   int zg=ng-nt;int lin=-1,zsolve=-1;for(int h=rank;h<nr;h++){bool quadratic=false,linear=false;for(int j=1+nz;j<zg;j++)quadratic|=A[h][j]!=0;for(int j=1;j<=nz;j++)linear|=A[h][j]!=0;if(!quadratic&&!linear){if(A[h][0])return;}else if(!quadratic&&lin<0){lin=h;zsolve=A[h][1]?0:1;}}
   auto scanz=[&](){if(lin>=0){int s=A[lin][0];for(int j=0;j<nz;j++)if(j!=zsolve)s+=A[lin][1+j]*xx[nx+j];xx[nx+zsolve]=mod(-s*inv[A[lin][1+zsolve]]);}zvis++;
    int Z[6]={1};for(int j=0;j<nz;j++)Z[1+j]=xx[nx+j];int g=1+nz;for(int i=0;i<nz;i++)for(int j=i;j<nz;j++)Z[g++]=i==j?binom[xx[nx+i]][2]:mod(xx[nx+i]*xx[nx+j]);assert(g==zg);int rhs[8]={};for(int h=0;h<nr;h++){int s=0;for(int j=0;j<zg;j++)s+=A[h][j]*Z[j];rhs[h]=mod(-s);if(h>=rank&&rhs[h])return;}
    auto visit=[&](auto&&self,int i)->void{if(i<nf){for(int t=0;t<17;t++){xx[nx+nz+freec[i]]=t;self(self,i+1);}return;}for(int h=0;h<rank;h++){int s=rhs[h];for(int j=0;j<nf;j++)s-=A[h][ng-nt+freec[j]]*xx[nx+nz+freec[j]];xx[nx+nz+piv[h]]=mod(s);}ev(e,xx,true);};visit(visit,0);
   };
   auto rz=[&](auto&&self,int j)->void{if(j==nz){scanz();return;}if(j==zsolve){self(self,j+1);return;}for(int z=0;z<17;z++){xx[nx+j]=z;self(self,j+1);}};rz(rz,0);
  };
  auto rx=[&](auto&&self,int j)->void{if(j==nx){scanx();return;}if(j==xsolve){self(self,j+1);return;}for(int x=0;x<17;x++){xx[j]=x;self(self,j+1);}};rx(rx,0);
 }
};
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
 for(int n=0;n<=9;n++){fall[n][0]=1;for(int b=1;b<=3;b++)fall[n][b]=mod(fall[n][b-1]*(n-b+1));for(int v=0;v<=n;v++)for(int b=0;b<=min(3,n);b++)df[n][v][b]=mod(fall[v][b]*inv[fall[n][b]]);}
 for(int x=0;x<17;x++){pw[x][0]=1;for(int k=1;k<=9;k++)pw[x][k]=mod(pw[x][k-1]*x);binom[x][0]=1;for(int k=1;k<=4;k++)binom[x][k]=mod(binom[x][k-1]*(x-k+1)*inv[k]);}
 vector<pair<Root,int>> axes;
 for(int a=0;a<17;a++)for(int b=a;b<17;b++)for(int c=b;c<17;c++)for(int d=c;d<17;d++)for(int f=d;f<17;f++){int g=mod(-a-b-c-d-f);if(g<f)continue;Root u={a,b,c,d,f,g};lookup[code(es(u))]=roots.size();roots.push_back(u);for(int i=0;i<6;i++)if(count(u.begin(),u.end(),u[i])==2&&(i==0||u[i]!=u[i-1])){int rho=u[i];bool canon=true;for(int k=2;k<17;k++){auto v=u;for(int&i:v)i=mod(i*k);sort(v.begin(),v.end());if(make_pair(v,mod(rho*k))<make_pair(u,rho)){canon=false;break;}}if(canon)axes.push_back({u,rho});}}
 sort(axes.begin(),axes.end(),[](auto a,auto b){return distinct(a.first)!=distinct(b.first)?distinct(a.first)>distinct(b.first):a<b;});
 printf("centered sextic split multisets %zu singular marked axes %zu\n",roots.size(),axes.size());fflush(stdout);
 assert(roots.size()==4389&&axes.size()==245);
 for(auto u:roots){int c=code(es(u));int n[17];fill(n,n+17,1);for(int x:u)n[x]++;for(int x:n)fullsq[c]+=x*x;}
 FILE*f=fopen(argc>1?argv[1]:"k6.out","r");assert(f);int c,mn,mx,z0,z1;unsigned long long n;int rows=0;while(fscanf(f," P %d %d %d %d %d %llu",&c,&mn,&mx,&z0,&z1,&n)==6){rows++;Coeff e;int d=c;for(int i=4;i>=0;i--){e[i]=d%17;d/=17;}for(int a=1;a<17;a++){Coeff ep;for(int j=0;j<5;j++)ep[j]=mod(e[j]*pw[a][j+2]);int z=code(ep);nsmn[z]=min(nsmn[z],mn);nsmx[z]=max(nsmx[z],mx);}}fclose(f);assert(rows==20534);
 int st=argc>2?atoi(argv[2]):0,en=argc>3?atoi(argv[3]):axes.size();assert(st>=0&&en<=(int)axes.size());
 Interp I({2,2,2,3}),J({2,2,2,3,4});fprintf(stderr,"monomials %zu %zu\n",I.ms.size(),J.ms.size());
 for(int ai=st;ai<en;ai++){auto [u,rho]=axes[ai];auto e0=es(u);E e={};e[0][0]=1;for(int i=2;i<=r;i++)e[i][0]=e0[i-2];vector<Lin>L;for(int k=2;k<=6;k++)L.emplace_back(e,k);array<int,5>a;for(int j=0;j<5;j++)a[j]=L[j].rank;bool extra=a==array<int,5>{2,3,2,2,1};bool rare=!extra&&a!=array<int,5>{2,3,3,2,1};Rare R(L);if(rare)fprintf(stderr,"RARE %d nx %d nz %d nt %d nr %d monomials %zu\n",ai,R.nx,R.nz,R.nt,R.nr,R.ms.size());
 int pivot=2;while(!e[pivot][0])pivot++;assert(pivot<=5);vector<int>rest;for(int i=2;i<=5;i++)if(i!=pivot)rest.push_back(i);assert(rest.size()==3);
 for(int z=0;z<4913;z++){int a=z%17,b=z/17%17,c=z/289;int first=a?a:b?b:c;if(first>1)continue;E x=e;x[rest[0]][1]=a;x[rest[1]][1]=b;x[rest[2]][1]=c;int s=0;for(int i=2;i<=5;i++)s+=(i&1?-1:1)*x[i][1]*pw[rho][6-i];x[6][1]=mod(-s);if(rare)R.scan(x);else scan_first(x,L,extra?J:I,extra);}
 fprintf(stderr,"AXIS %d first %llu x %llu z %llu consistent %llu rec %llu profile %llu split %llu factors %llu pair %llu bad %llu\n",ai,(unsigned long long)firstjets,(unsigned long long)xvis,(unsigned long long)zvis,(unsigned long long)consistent,(unsigned long long)recpass,(unsigned long long)profilepass,(unsigned long long)splitpass,(unsigned long long)fullysplit,(unsigned long long)pairpass,(unsigned long long)bad);fflush(stderr);
 }
}
