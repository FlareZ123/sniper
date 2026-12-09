/* Exact rank-eleven polynomial-model experiment from trilinear normal forms.
   Odd prime fields. No extension arithmetic in the kernel test.
   Build: g++ -O3 -march=native -std=c++17 -fopenmp cubic_model_search.cpp -o cubic_model_search
   Usage: OMP_NUM_THREADS=4 ./cubic_model_search q seed models basis_trials p0_trials [kind] [ell]
   ell=0 fourth diagonal intersection infinity, ell=1 at zero, ell=2 both.
   kind=0 double diagonal, kind=1 reduced two-diagonal, kind=2 both.
   Random model generation, no claim of exhaustive coverage. Every test exact. */
#include <array>
#include <vector>
#include <iostream>
#include <random>
#include <algorithm>
#include <cassert>
#include <cstring>
#include <cstdint>
#include <omp.h>
using namespace std;
using Poly=array<int,13>; using V4=array<int,4>; using Mat=array<V4,4>; using V16=array<int,16>;
struct FF{
 int q;vector<int> inv,sq;vector<vector<int>> ad,su,mu;
 FF(int p):q(p),inv(q),sq(q),ad(q,vector<int>(q)),su(ad),mu(ad){
  for(int x=0;x<q;x++)for(int y=0;y<q;y++){ad[x][y]=(x+y)%q;su[x][y]=(x-y+q)%q;mu[x][y]=x*y%q; if(mu[x][y]==1)inv[x]=y;}
  for(int x=0;x<q;x++)sq[mu[x][x]]=1;for(int x=1;x<q;x++)assert(inv[x]);
 }
 int neg(int x)const{return su[0][x];}
 int det(int a,int b,int c,int d)const{return su[mu[a][d]][mu[b][c]];}
 int d2(const V4& a)const{return det(a[0],a[1],a[2],a[3]);}
};
struct E{
 const FF&F;int q;mt19937_64 rng;
 E(const FF& f,uint64_t seed):F(f),q(f.q),rng(seed){}
 int rnd(){return rng()%q;}int nonzero(){return 1+rng()%(q-1);}
 int deg(const Poly&a){for(int i=12;i>=0;i--)if(a[i])return i;return -1;}
 Poly mon(int k,int a=1){Poly z{};z[k]=a;return z;}
 Poly add(const Poly&a,const Poly&b){Poly z;for(int i=0;i<13;i++)z[i]=F.ad[a[i]][b[i]];return z;}
 Poly sub(const Poly&a,const Poly&b){Poly z;for(int i=0;i<13;i++)z[i]=F.su[a[i]][b[i]];return z;}
 Poly scale(const Poly&a,int s){Poly z;for(int i=0;i<13;i++)z[i]=F.mu[a[i]][s];return z;}
 Poly mul(const Poly&a,const Poly&b){Poly z{};int m=deg(a),n=deg(b);assert(m+n<=12);for(int i=0;i<=m;i++)if(a[i])for(int j=0;j<=n;j++)z[i+j]=F.ad[z[i+j]][F.mu[a[i]][b[j]]];return z;}
 Poly divrem(Poly a,const Poly&b,Poly* quotient=nullptr){int d=deg(b);assert(d>=0);Poly Q{};for(int i=deg(a);i>=d;i--)if(a[i]){int s=F.mu[a[i]][F.inv[b[d]]];Q[i-d]=s;for(int j=0;j<=d;j++)a[i-d+j]=F.su[a[i-d+j]][F.mu[s][b[j]]];}if(quotient)*quotient=Q;return a;}
 Poly gcd(Poly a,Poly b){while(deg(b)>=0){auto r=divrem(a,b);a=b;b=r;}return a;}
 int value(const Poly&a,int x){int s=0;for(int i=deg(a);i>=0;i--)s=F.ad[F.mu[s][x]][a[i]];return s;}
 Poly randpoly(int d){Poly a{};for(int i=0;i<=d;i++)a[i]=rnd();return a;}
 Poly cubic(){for(;;){auto h=randpoly(3);h[3]=1;bool ok=true;for(int x=0;x<q;x++)if(!value(h,x)){ok=false;break;}if(ok)return h;}}
 Poly mm(const Poly&a,const Poly&b,const Poly&mod){int d=deg(mod);assert(d<=11);array<int,23> z{};for(int i=0;i<d;i++)if(a[i])for(int j=0;j<d;j++)if(b[j])z[i+j]=F.ad[z[i+j]][F.mu[a[i]][b[j]]];for(int i=2*d-2;i>=d;i--)if(z[i]){int s=F.mu[z[i]][F.inv[mod[d]]];for(int j=0;j<d;j++)z[i-d+j]=F.su[z[i-d+j]][F.mu[s][mod[j]]];}Poly r{};for(int i=0;i<d;i++)r[i]=z[i];return r;}
 Poly pow(Poly a,int n,const Poly&mod){Poly z=mon(0);while(n){if(n&1)z=mm(z,a,mod);n>>=1;if(n)a=mm(a,a,mod);}return z;}
 bool irr11(const Poly&m){if(deg(m)!=11)return false;for(int x=0;x<q;x++)if(!value(m,x))return false;Poly x=mon(1),y=x;for(int j=0;j<11;j++)y=pow(y,q,m);return x==y;}
 int rank(Mat a){int r=0;for(int j=0;j<4;j++){int k=r;while(k<4&&!a[k][j])k++;if(k==4)continue;swap(a[r],a[k]);int d=F.inv[a[r][j]];for(int i=r+1;i<4;i++)if(a[i][j]){int s=F.mu[d][a[i][j]];for(int l=j;l<4;l++)a[i][l]=F.su[a[i][l]][F.mu[s][a[r][l]]];}r++;}return r;}
 Mat tr(const Mat&a){Mat b;for(int i=0;i<4;i++)for(int j=0;j<4;j++)b[i][j]=a[j][i];return b;}
 Mat polar(const Mat&t){Mat a{};for(int i=0;i<4;i++)for(int j=i;j<4;j++)a[i][j]=a[j][i]=F.ad[F.det(t[0][i],t[1][i],t[2][j],t[3][j])][F.det(t[0][j],t[1][j],t[2][i],t[3][i])];return a;}
 bool split(Mat a){ // symmetric polar matrix in odd characteristic
  int d[2]={},r=0;
  for(int k=0;k<4;k++){
   int i=k;while(i<4&&!a[i][i])i++;
   if(i==4){int j;for(i=k;i<4;i++){for(j=i+1;j<4;j++)if(a[i][j])break;if(j<4)break;}if(i==4)break;
    for(int l=k;l<4;l++)if(l!=i)a[i][l]=a[l][i]=F.ad[a[i][l]][a[j][l]]; // row+col, j diagonal zero
    a[i][i]=F.ad[a[i][j]][a[i][j]];
   }
   if(i!=k){swap(a[i],a[k]);for(int l=0;l<4;l++)swap(a[l][i],a[l][k]);}
   assert(a[k][k]);if(r==2)return false;d[r++]=a[k][k];int v=F.inv[a[k][k]];
   for(int i=k+1;i<4;i++)if(a[i][k]){int s=F.mu[a[i][k]][v];for(int j=i;j<4;j++)a[i][j]=a[j][i]=F.su[a[i][j]][F.mu[s][a[k][j]]];}
  }
  return r<2||F.sq[F.neg(F.mu[d[0]][d[1]])];
 }
 bool pencilSing(const Mat&a){V4 u{},v{};int i=0;while(i<4&&a[i]==u)i++;assert(i<4);u=a[i];int j=0;while(!u[j])j++;for(int k=i+1;k<4;k++){v=a[k];int c=F.mu[v[j]][F.inv[u[j]]];for(int l=0;l<4;l++)v[l]=F.su[v[l]][F.mu[c][u[l]]];if(v!=V4{})break;}assert(v!=V4{});if(!F.d2(u)||!F.d2(v))return true;for(int c=1;c<q;c++){V4 w;for(int j=0;j<4;j++)w[j]=F.ad[v[j]][F.mu[c][u[j]]];if(!F.d2(w))return true;}return false;}
 int real(const V16&v){ // return 0 if not realizable; otherwise rank of balanced flattening
  Mat t;for(int i=0;i<4;i++)for(int j=0;j<4;j++)t[i][j]=v[4*i+j];int r=rank(t);assert(r);
  if(r==1)return 1;if(r==2)return pencilSing(t)&&pencilSing(tr(t))?2:0;
  auto a=polar(t);if(r==3&&split(a)&&split(polar(tr(t))))return 3;
  // Nonzero lambda, using one principal 3x3 polar minor to prefilter.
  int i=0;while(i<4&&!a[i][i])i++;int j=0,k=3;
  if(i<4){j=(i==0||i==3)?1:0;k=3-j;}
  for(int l=1;l<q;l++){
   if(i<4){int u=F.su[a[j][k]][j==0?l:F.neg(l)];int aa=a[j][j],bb=a[k][k],cc=a[i][i],vv=a[j][i],ww=a[k][i];
    int d=F.su[F.mu[aa][F.mu[bb][cc]]][F.mu[cc][F.mu[u][u]]];d=F.su[d][F.mu[aa][F.mu[ww][ww]]];d=F.su[d][F.mu[bb][F.mu[vv][vv]]];int e=F.mu[u][F.mu[vv][ww]];d=F.ad[d][F.ad[e][e]];if(d)continue;
   }
   auto b=a;b[0][3]=b[3][0]=F.su[b[0][3]][l];b[1][2]=b[2][1]=F.ad[b[1][2]][l];if(split(b))return r;
  }
  return 0;
 }
 struct Basis{
  const FF&F;array<Poly,13> p{};array<V16,13> l{};int rank=0;
  Basis(const FF&f):F(f){}
  bool insert(Poly a,V16 v){for(int k=12;k>=0;k--)if(a[k]){int s=a[k];if(!p[k][k]){int t=F.inv[s];for(int j=0;j<13;j++)p[k][j]=F.mu[a[j]][t];for(int j=0;j<16;j++)l[k][j]=F.mu[v[j]][t];rank++;return true;}for(int j=0;j<=k;j++)a[j]=F.su[a[j]][F.mu[s][p[k][j]]];for(int j=0;j<16;j++)v[j]=F.su[v[j]][F.mu[s][l[k][j]]];}return false;}
  pair<Poly,V16> reduce(Poly a){V16 v{};for(int k=12;k>=0;k--)if(a[k]&&p[k][k]){int s=a[k];for(int j=0;j<=k;j++)a[j]=F.su[a[j]][F.mu[s][p[k][j]]];for(int j=0;j<16;j++)v[j]=F.ad[v[j]][F.mu[s][l[k][j]]];}return {a,v};}
 };
 V16 tensor(Basis&b,const Poly&g,const Poly&f,const Poly&H){auto [r,v]=b.reduce(mul(f,H));auto [s,w]=b.reduce(mul(g,H));assert(deg(r)<0&&deg(s)<0);V16 out{};for(int i=0;i<8;i++){out[i]=v[i];out[8+i]=F.neg(w[i]);}return out;}
 V16 lin(const vector<V16>&bs,const vector<int>&cs){V16 v{};for(int i=0;i<(int)bs.size();i++)if(cs[i])for(int j=0;j<16;j++)v[j]=F.ad[v[j]][F.mu[cs[i]][bs[i][j]]];return v;}
 int check(const vector<V16>&bs,uint64_t&count,bool randomize=true){ // every projective line exactly once if no early failure
  int n=bs.size();vector<int> cs(n);if(randomize){for(int it=0;it<2*n;it++){bool nz=false;for(int&c:cs){c=rnd();nz|=c!=0;}if(!nz)continue;count++;int r=real(lin(bs,cs));if(r)return r;}}
  uint64_t k=1;for(int i=n-1;i>=0;i--,k*=q){for(uint64_t j=0;j<k;j++){fill(cs.begin(),cs.end(),0);cs[i]=1;uint64_t w=j;for(int a=i+1;a<n;a++){cs[a]=w%q;w/=q;}count++;int r=real(lin(bs,cs));if(r)return r;}}return 0;
 }
 // S(x,y,u) coefficients indexed x+2*y+4*u. Its diagonal restriction is h.
 array<int,8> Sform(const Poly&h){array<int,8>s;for(int&v:s)v=rnd();for(int k=0;k<4;k++){int sum=0,i0=-1;for(int i=0;i<8;i++)if(__builtin_popcount((unsigned)i)==k){sum=F.ad[sum][s[i]];i0=i;}s[i0]=F.ad[s[i0]][F.su[h[k]][sum]];}return s;}
 Poly evalS(const array<int,8>&s,int u,const Poly&g,const Poly&f){return add(mul(add(mon(0,s[4*u]),mon(1,s[4*u+1])),g),mul(add(mon(0,s[4*u+2]),mon(1,s[4*u+3])),f));}
 struct Model{Poly g,f,h;array<Poly,3>w;array<int,8>s;int k;V4 M,N;};
 bool generate(Model&m,int kind,int ell){m.h=cubic();m.g=randpoly(2);if(ell)m.g[3]=F.neg(1);if(deg(m.g)<0)return false;Poly D=ell?mul(mon(1),m.h):m.h;m.f=add(D,mul(mon(1),m.g));if(max(deg(m.f),deg(m.g))!=3||deg(gcd(m.f,m.g))!=0)return false;m.s=Sform(m.h);auto s0=evalS(m.s,0,m.g,m.f),s1=evalS(m.s,1,m.g,m.f);auto &g=m.g,&f=m.f,&h=m.h;Poly a,b,c,d;
  if(kind==0){do{m.k=nonzero();}while(m.k==q-1);int k=m.k;a=sub(D,scale(mul(mon(1),g),k));b=scale(g,k);c=scale(mul(mon(1),f),F.neg(k));d=add(D,scale(f,k));}
  else { // distinct diagonal maps M,N in span(I,T), N M^{-1}
   V4 T;for(int&v:T)v=rnd();if(T[1]==0&&T[2]==0&&T[0]==T[3])return false;
   int aa=rnd(),bb=nonzero(),cc=rnd(),dd=nonzero();if(!F.det(aa,bb,cc,dd))return false;
   V4 M,N;for(int j=0;j<4;j++){M[j]=F.ad[F.mu[bb][T[j]]][j==0||j==3?aa:0];N[j]=F.ad[F.mu[dd][T[j]]][j==0||j==3?cc:0];}int dm=F.d2(M);if(!dm||!F.d2(N))return false;m.M=M;m.N=N;V4 U={M[3],F.neg(M[1]),F.neg(M[2]),M[0]},R{};
   for(int i=0;i<2;i++)for(int j=0;j<2;j++)R[2*i+j]=F.mu[F.inv[dm]][F.ad[F.mu[N[2*i]][U[j]]][F.mu[N[2*i+1]][U[2+j]]]];
   auto rg=add(scale(g,R[0]),scale(f,R[1])),rf=add(scale(g,R[2]),scale(f,R[3]));int k=F.mu[bb][F.inv[dd]];m.k=k;
   a=add(D,scale(mul(mon(1),rg),k));b=scale(rg,F.neg(k));c=scale(mul(mon(1),rf),k);d=sub(D,scale(rf,k));
   // Exact rootlessness of S restricted to second diagonal, not just first.
   for(int x=0;x<=q;x++){int x0=x==q?0:1,x1=x==q?1:x;int y[2]={F.ad[F.mu[M[0]][x0]][F.mu[M[1]][x1]],F.ad[F.mu[M[2]][x0]][F.mu[M[3]][x1]]},u[2]={F.ad[F.mu[N[0]][x0]][F.mu[N[1]][x1]],F.ad[F.mu[N[2]][x0]][F.mu[N[3]][x1]]},xx[2]={x0,x1},z=0;for(int i=0;i<8;i++)z=F.ad[z][F.mu[m.s[i]][F.mu[xx[i&1]][F.mu[y[(i>>1)&1]][u[i>>2]]]]];if(!z)return false;}
  }
  array<Poly,3> v={sub(mul(c,s1),mul(d,s0)),sub(mul(b,s0),mul(a,s1)),sub(mul(a,d),mul(b,c))};
  for(int i=0;i<3;i++){auto r=divrem(v[i],h,&m.w[i]);if(deg(r)>=0||deg(m.w[i])>5)return false;}
  Poly G=gcd(m.w[0],gcd(m.w[1],m.w[2]));if(deg(G)!=0)return false;bool atinf=false;for(auto&w:m.w)atinf|=w[5]!=0;if(!atinf)return false;
  Basis B(F);for(auto&w:m.w){B.insert(w,{});B.insert(mul(mon(1),w),{});}return B.rank==6;
 }
 array<Poly,3> randbasis(const array<Poly,3>&w){for(;;){array<Poly,3> v;Basis B(F);for(int i=0;i<3;i++){Poly x{};for(int j=0;j<3;j++)x=add(x,scale(w[j],rnd()));v[i]=x;B.insert(x,{});}if(B.rank==3&&v[2][5])return v;}}
 vector<Poly> jHs(Basis&b,const Model&m){ // kernel of P3 -> quotient(P6)/(W+XW) twice
  array<array<int,4>,2> rows{};int missing=-1;for(int i=0;i<7;i++)if(!b.p[i][i]){assert(missing<0);missing=i;}assert(missing>=0);
  for(int j=0;j<4;j++){rows[0][j]=b.reduce(mul(mon(j),m.f)).first[missing];rows[1][j]=b.reduce(mul(mon(j),m.g)).first[missing];}
  int r=0,piv[2]={-1,-1};for(int j=0;j<4&&r<2;j++){int k=r;while(k<2&&!rows[k][j])k++;if(k==2)continue;swap(rows[r],rows[k]);int t=F.inv[rows[r][j]];for(int l=0;l<4;l++)rows[r][l]=F.mu[t][rows[r][l]];for(int i=0;i<2;i++)if(i!=r){int s=rows[i][j];for(int l=0;l<4;l++)rows[i][l]=F.su[rows[i][l]][F.mu[s][rows[r][l]]];}piv[r++]=j;}vector<Poly> hs;for(int j=0;j<4;j++)if(j!=piv[0]&&j!=piv[1]){Poly H=mon(j);for(int i=0;i<r;i++)H[piv[i]]=F.neg(rows[i][j]);hs.push_back(H);}return hs;
 }
 void printpoly(const Poly&p){cout<<"[";for(int i=0;i<=deg(p);i++)cout<<(i?",":"")<<p[i];cout<<"]";}
 bool principal_table_test(){ // independent complete ternary zero-diagonal signatures
  if(q!=3)return true;
  int ix[11],nn=0;for(int b=0;b<16;b++)if(__builtin_popcount((unsigned)b)>=2)ix[nn++]=b;assert(nn==11);
  vector<bool> seen(177147,false);int off[12][2],no=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){off[no][0]=i;off[no++][1]=j;}
  for(int z=0;z<531441;z++){Mat a{};int k=z;for(int i=0;i<12;i++){a[off[i][0]][off[i][1]]=k%3;k/=3;}int code=0,p=1;
   for(int b:ix){int v[4],n=0;for(int i=0;i<4;i++)if(b>>i&1)v[n++]=i;Mat m{};for(int i=0;i<n;i++)for(int j=0;j<n;j++)m[i][j]=a[v[i]][v[j]];int d=1;
    for(int j=0;j<n;j++){int l=j;while(l<n&&!m[l][j])l++;if(l==n){d=0;break;}if(l!=j){swap(m[l],m[j]);d=F.neg(d);}d=F.mu[d][m[j][j]];int t=F.inv[m[j][j]];for(int i=j+1;i<n;i++){int c=F.mu[t][m[i][j]];for(int l=j;l<n;l++)m[i][l]=F.su[m[i][l]][F.mu[c][m[j][l]]];}}
    code+=p*d;p*=3;
   }seen[code]=true;
  }
  int nreal=0;for(int z=0;z<177147;z++){V16 v{};v[0]=1;int k=z;for(int b:ix){v[b]=k%3;k/=3;}bool yes=real(v)!=0;if(yes!=seen[z]){cerr<<"PRINCIPAL TABLE MISMATCH "<<z<<" "<<yes<<" "<<seen[z]<<"\n";return false;}nreal+=yes;}
  cerr<<"PRINCIPAL TABLE 177147 PASS real="<<nreal<<"\n";return true;
 }
 bool selftest(){ // compare split to explicit product-of-linears on small field, and rank recognition on random determinant tensors
  for(int it=0;it<5000;it++){V4 l{},r{};for(int&i:l)i=rnd();for(int&i:r)i=rnd();Mat a{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)a[i][j]=F.ad[F.mu[l[i]][r[j]]][F.mu[l[j]][r[i]]];if(!split(a))return false;}
  for(int it=0;it<5000;it++){array<V4,8> rows;for(auto&r:rows)for(int&i:r)i=rnd();V16 v{};for(int b=0;b<16;b++){Mat a;for(int j=0;j<4;j++)a[j]=rows[2*j+((b>>j)&1)];int d=1;for(int j=0;j<4;j++){int k=j;while(k<4&&!a[k][j])k++;if(k==4){d=0;break;}if(k!=j){swap(a[k],a[j]);d=F.neg(d);}d=F.mu[d][a[j][j]];int t=F.inv[a[j][j]];for(int i=j+1;i<4;i++){int s=F.mu[t][a[i][j]];for(int l=j;l<4;l++)a[i][l]=F.su[a[i][l]][F.mu[s][a[j][l]]];}}v[b]=d;}if(v!=V16{}&&!real(v))return false;}return true;
 }
};
struct Stats{uint64_t draws=0,models=0,bases=0,jpass=0,jbad[5]={},p0=0,det11=0,irreducible=0,fullpass=0,fullbad[5]={},jtests=0,ftests=0;void merge(const Stats&s){draws+=s.draws;models+=s.models;bases+=s.bases;jpass+=s.jpass;p0+=s.p0;det11+=s.det11;irreducible+=s.irreducible;fullpass+=s.fullpass;jtests+=s.jtests;ftests+=s.ftests;for(int j=0;j<5;j++){jbad[j]+=s.jbad[j];fullbad[j]+=s.fullbad[j];}}};
int main(int argc,char**argv){assert(argc>=6);int q=atoi(argv[1]);assert(q>=3&&q%2);FF F(q);uint64_t seed=stoull(argv[2]),models=stoull(argv[3]);int nb=atoi(argv[4]),np=atoi(argv[5]),kind=argc>6?atoi(argv[6]):2,ell=argc>7?atoi(argv[7]):2;E test(F,seed);assert(test.selftest()&&test.principal_table_test());cerr<<"SELFTEST PASS q="<<q<<"\n";Stats total;double start=omp_get_wtime();
#pragma omp parallel
 {int tid=omp_get_thread_num();E e(F,seed+0x9e3779b97f4a7c15ull*tid);Stats s;
#pragma omp for schedule(static)
 for(uint64_t i=0;i<models;i++){
  E::Model m;int k=kind==2?(i%2):kind;s.draws++;if(!e.generate(m,k,ell==2?(i/2)%2:ell))continue;s.models++;
  for(int ib=0;ib<nb;ib++){auto w=e.randbasis(m.w);E::Basis b(F);for(int j=0;j<3;j++){V16 z{};z[j+1]=1;b.insert(w[j],z);z={};z[j+5]=1;b.insert(e.mul(e.mon(1),w[j]),z);}assert(b.rank==6);auto hs=e.jHs(b,m);if(hs.size()!=2)continue;s.bases++;vector<V16> J;for(auto&H:hs)J.push_back(e.tensor(b,m.g,m.f,H));int r=e.check(J,s.jtests,false);if(r){s.jbad[r]++;continue;}s.jpass++;
   for(int ip=0;ip<np;ip++){auto p0=e.randpoly(6);p0[6]=1;s.p0++;E::Basis b2=b;V16 z{};z[0]=1;if(!b2.insert(p0,z))continue;z={};z[4]=1;assert(b2.insert(e.mul(e.mon(1),p0),z));assert(b2.rank==8);auto d=e.sub(e.mul(p0,w[2]),e.mul(w[0],w[1]));if(e.deg(d)!=11)continue;s.det11++;if(!e.irr11(d))continue;s.irreducible++;
    vector<V16>L;for(int j=0;j<5;j++)L.push_back(e.tensor(b2,m.g,m.f,e.mon(j)));r=e.check(L,s.ftests,true);if(r){s.fullbad[r]++;continue;}s.fullpass++;
#pragma omp critical
    {cout<<"PASS q="<<q<<" kind="<<k<<" thread="<<tid<<" model="<<i<<" basis="<<ib<<" p0="<<ip<<" g=";e.printpoly(m.g);cout<<" f=";e.printpoly(m.f);cout<<" p00=";e.printpoly(p0);for(int j=0;j<3;j++){cout<<" p"<<j+1<<"=";e.printpoly(w[j]);}cout<<" det=";e.printpoly(d);cout<<"\n";cout.flush();}
   }
  }
 }
#pragma omp critical
 {total.merge(s);}
 }
 cerr<<"DONE q="<<q<<" seed="<<seed<<" kind="<<kind<<" ell="<<ell<<" draws="<<total.draws<<" models="<<total.models<<" bases="<<total.bases<<" jpass="<<total.jpass<<" jbad=";for(int i=1;i<=4;i++)cerr<<total.jbad[i]<<",";cerr<<" p0="<<total.p0<<" det11="<<total.det11<<" irreducible="<<total.irreducible<<" fullpass="<<total.fullpass<<" fullbad=";for(int i=1;i<=4;i++)cerr<<total.fullbad[i]<<",";cerr<<" jtests="<<total.jtests<<" ftests="<<total.ftests<<" sec="<<omp_get_wtime()-start<<"\n";
}
