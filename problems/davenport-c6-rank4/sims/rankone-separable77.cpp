// A77: rank-one derivative, nonzero displacement projection, exact separable-cubic obstruction.
// Uses the orbit generator of A17.
#define main orbit_main
#include "rank3-agent17/ternary_orbits.cpp"
#undef main
#include <fstream>
#include <numeric>
#include <chrono>
#include <tuple>
#include <bitset>
using U64=uint64_t; using Row=array<int,4>;
Vec vv[125]; int addv[125][125],mulv[5][125],dotv[125][125],cov[125][125],cube[125],inv5[5]={0,1,3,2,4};
int other(int d){return d==1?2:1;}
int par(int d,int k){return k==0||k==d?0:1;}
int ev(int a,int b,int c){return dotv[cov[a][b]][c];}
int encodev(Vec a){return mod(a[0])+5*mod(a[1])+25*mod(a[2]);}
void prep(){init();for(int i=0;i<125;i++){int q=i;for(auto& x:vv[i])x=q%5,q/=5;}
 for(int i=0;i<125;i++){for(int k=0;k<5;k++)mulv[k][i]=encodev({k*vv[i][0],k*vv[i][1],k*vv[i][2]});for(int j=0;j<125;j++){addv[i][j]=encodev({vv[i][0]+vv[j][0],vv[i][1]+vv[j][1],vv[i][2]+vv[j][2]});dotv[i][j]=mod(vv[i][0]*vv[j][0]+vv[i][1]*vv[j][1]+vv[i][2]*vv[j][2]);}}}
void prepTensor(Tens t){for(int a=0;a<125;a++)for(int b=0;b<125;b++){Vec q{};for(int k=0;k<3;k++)for(int i=0;i<3;i++)for(int j=0;j<3;j++)q[k]+=vv[a][i]*vv[b][j]*t[idx[i][j][k]];cov[a][b]=encodev(q);}for(int a=0;a<125;a++)cube[a]=ev(a,a,a);}
struct Rel{array<uint8_t,4> l{}; uint8_t sum=0; array<uint8_t,3> U{},V{};};
struct Info{array<uint8_t,4>x{};uint8_t rank=0,nrel=0;array<uint8_t,3>S{},D{};array<array<uint8_t,2>,3> pp{};array<Rel,3> rel{};};
Info info(Row x){Info I{};for(int j=0;j<4;j++)I.x[j]=x[j];int M[3][4]{};for(int j=0;j<4;j++)for(int i=0;i<3;i++)M[i][j]=vv[x[j]][i];int r=0;array<int,4> piv{};piv.fill(-1);for(int j=0;j<4&&r<3;j++){int k=r;while(k<3&&!M[k][j])k++;if(k==3)continue;for(int i=0;i<4;i++)swap(M[k][i],M[r][i]);int s=inv5[M[r][j]];for(int i=0;i<4;i++)M[r][i]=mod(M[r][i]*s);for(int k2=0;k2<3;k2++)if(k2!=r){int d=M[k2][j];for(int i=0;i<4;i++)M[k2][i]=mod(M[k2][i]-d*M[r][i]);}piv[j]=r++;}I.rank=r;assert(r>=1);
 for(int j=0;j<4;j++)if(piv[j]<0){Rel L{};L.l[j]=1;for(int k=0;k<4;k++)if(piv[k]>=0)L.l[k]=mod(-M[piv[k]][j]);L.sum=mod(accumulate(L.l.begin(),L.l.end(),0));for(int d=1;d<=3;d++){int u=0,v=0;for(int k=0;k<4;k++){int z=mulv[L.l[k]][x[k^d]];u=addv[u][z];v=addv[v][par(d,k)?mulv[4][z]:z];}L.U[d-1]=u;L.V[d-1]=v;}I.rel[I.nrel++]=L;}
 for(int d=1;d<=3;d++){int o=other(d),a=cov[x[0]][x[d]],b=cov[x[o]][x[o^d]];I.S[d-1]=addv[a][b];I.D[d-1]=addv[a][mulv[4][b]];I.pp[d-1]={(uint8_t)a,(uint8_t)b};}return I;}
using HRow=array<int,4>;
const HRow signs[3]={{0,0,1,1},{0,0,4,4},{0,0,1,4}};
const int patterns[5][3]={{0,0,0},{1,0,0},{0,1,0},{2,2,0},{0,2,2}};
int ptn,coef; HRow h[3];
int hp(int r,int d,int s){int i=s?other(d):0;return mod(h[r][i]*h[r][i^d]);}
int rhs4(int a,int b,int c,int d,int s,int k){return mod(1-coef*(hp(a,d,s)*h[b][k]+hp(c,d,1^s^par(d,k))*h[b][k^d]));}
int rhs3(int j,int k){int z=0;for(int i=0;i<4;i++)z+=h[0][i]*h[1][j^i]*h[2][k^i];return mod(2-coef*z);}
struct Cond{uint8_t d,u,v,s,t;};
struct Conds{array<Cond,9> c{};int n=0;bool ok=true;};
Conds conditions(const Info& X,int x,int b,int c){Conds out;for(int j=0;j<X.nrel;j++){const auto&L=X.rel[j];for(int d=3;d>=1;d--){int s=0,t=0;for(int k=0;k<4;k++){int r0=rhs4(c,x,b,d,0,k),r1=rhs4(c,x,b,d,1,k);s+=L.l[k]*(r0+r1);t+=L.l[k]*(r1-r0);}s=mod(s);t=mod(t);int u=L.U[d-1],v=L.V[d-1];if((!u&&s)||(!v&&t)){out.ok=false;return out;}out.c[out.n++]={(uint8_t)(d-1),(uint8_t)u,(uint8_t)v,(uint8_t)s,(uint8_t)t};}}return out;}
bool condCheck(const Conds& Q,const Info&B){if(!Q.ok)return false;for(int i=0;i<Q.n;i++){auto t=Q.c[i];if(dotv[B.S[t.d]][t.u]!=t.s||dotv[B.D[t.d]][t.v]!=t.t)return false;}return true;}
struct Lin{int a[12][13]{};bool used[12]{};int rank=0;bool add(array<int,13> w){for(int j=0;j<12;j++){if(!w[j])continue;if(used[j]){int z=w[j];for(int k=j;k<=12;k++)w[k]=mod(w[k]-z*a[j][k]);}else{int z=inv5[w[j]];for(int k=j;k<=12;k++)a[j][k]=mod(w[k]*z);used[j]=true;rank++;return true;}}return w[12]==0;}};
void put(array<int,13>&w,int k,int u){for(int j=0;j<3;j++)w[3*k+j]=mod(w[3*k+j]+vv[u][j]);}
bool checkPair(const Info&A,const Info&B,const Info&C,int a,int b,int c){for(int d=1;d<=3;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int v=dotv[A.pp[d-1][s]][B.x[k]]+dotv[C.pp[d-1][1^s^par(d,k)]][B.x[k^d]];if(mod(v)!=rhs4(a,b,c,d,s,k))return false;}return true;}
bool goodRow(const Row&C){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(ev(C[i],C[j],C[k])!=1)return false;return true;}
long long testedLin=0,consistent=0,sols=0,surv=0,centered=0,rawPairs=0,fwdPass=0,reversePass=0;int maxNull=0;
bool literal(const Info&A,const Info&B,const Info&C){if(C.rank>A.rank)return false;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(ev(A.x[i],B.x[j],C.x[i^j])!=1)return false;for(int j=0;j<4;j++)for(int k=0;k<4;k++){int z=0;for(int i=0;i<4;i++)z+=ev(A.x[i],B.x[j^i],C.x[k^i]);if(mod(z)!=rhs3(j,k))return false;}return checkPair(A,B,C,0,1,2)&&checkPair(A,C,B,0,2,1)&&checkPair(B,A,C,1,0,2);}
bool checkCentered(const Info&A,const Info&B,const Info&C,int b){const Info* X[3]={&A,&B,&C};int sumCov=0;for(int r=0;r<3;r++)for(int i=0;i<4;i++){int v=X[r]->x[i];sumCov=addv[sumCov][cov[v][v]];}int L=mulv[2][addv[b][mulv[4][sumCov]]]; // b=sum T(x_j,x_j,-)+L/2
 for(int m=0;m<4096;m++){int xorv=0;for(int j=0;j<12;j++)if(m>>j&1)xorv^=j+4;if(xorv)continue;int u=0,t=0;for(int j=0;j<12;j++){int sign=m>>j&1?4:1;u=addv[u][mulv[sign][X[j/4]->x[j%4]]];t+=sign*h[j/4][j%4];}u=mulv[3][u];t=mod(3*t);int val=mod(cube[u]+dotv[L][u]+coef*(t*t*t-t));if(val!=(m==0?1:m==4095?4:0))return false;}return true;}
void enumerateSolutions(const Lin&L,const Info&A,const Info&B,int b){array<int,12>x{};vector<int> free;for(int j=0;j<12;j++)if(!L.used[j])free.push_back(j);maxNull=max(maxNull,(int)free.size());int N=1;for(int j:free)N*=5;for(int code=0;code<N;code++){int n=code;for(int j:free)x[j]=n%5,n/=5;for(int j=11;j>=0;j--)if(L.used[j]){int z=L.a[j][12];for(int k=j+1;k<12;k++)z-=L.a[j][k]*x[k];x[j]=mod(z);}Row c{};bool ok=true;for(int i=0;i<4;i++){c[i]=x[3*i]+5*x[3*i+1]+25*x[3*i+2];if(!c[i]||mod(cube[c[i]]+dotv[b][c[i]])!=mod(2+coef*h[2][i]))ok=false;}sols++;if(ok&&goodRow(c)){Info C=info(c);if(literal(A,B,C)){surv++;if(checkCentered(A,B,C,b)){centered++;cout<<"SURV "<<ptn<<' '<<coef<<' '<<b<<' ';for(auto R:{A.x,B.x,C.x}){for(int j:R)cout<<j<<',';cout<<' ';}cout<<endl;}}}}}
void solve(const Info&A,const Info&B,int b){testedLin++;Lin L{};for(int i=0;i<4;i++)for(int j=0;j<4;j++){array<int,13>w{};put(w,i^j,cov[A.x[i]][B.x[j]]);w[12]=1;if(!L.add(w))return;}
 for(int d=1;d<=3;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){array<int,13>w{};put(w,k,A.pp[d-1][s]);put(w,k^d,B.pp[d-1][1^s^par(d,k)]);w[12]=rhs4(0,2,1,d,s,k);if(!L.add(w))return;}
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){array<int,13>w{};for(int i=0;i<4;i++)put(w,k^i,cov[A.x[i]][B.x[j^i]]);w[12]=rhs3(j,k);if(!L.add(w))return;}consistent++;enumerateSolutions(L,A,B,b);}
struct Bits{U64 lo=0,hi=0;}; Bits bm[125][5];
using Buckets=array<vector<int>,125>;
Buckets buckets(const vector<Info>& rows,int role){Buckets out;int type=patterns[ptn][role];bool pure=ptn<=2;for(int j=0;j<(int)rows.size();j++){const auto&x=rows[j].x;if(role==0){if((pure||type==2)&&x[0]>x[1])continue;if(type!=2&&x[2]>x[3])continue;}else if(pure&&x[0]>x[1])continue;Bits z{~0ull,~0ull};for(int i=0;i<4;i++){int r=mod(2+coef*h[role][i]-cube[x[i]]);z.lo&=bm[x[i]][r].lo;z.hi&=bm[x[i]][r].hi;}while(z.lo){int b=__builtin_ctzll(z.lo);z.lo&=z.lo-1;out[b].push_back(j);}while(z.hi){int b=64+__builtin_ctzll(z.hi);z.hi&=z.hi-1;assert(b<125);out[b].push_back(j);}}return out;}
int main(int argc,char**argv){prep();for(int v=0;v<125;v++)for(int b=0;b<125;b++){int r=dotv[v][b];if(b<64)bm[v][r].lo|=1ull<<b;else bm[v][r].hi|=1ull<<(b-64);}ifstream in("orbits.txt");int root,r,size;while(in>>root>>r>>size)if(r==3&&(argc==1||root==atoi(argv[1]))){auto start=chrono::steady_clock::now();prepTensor(decode(root));vector<Info> rows;long long sortedRows=0;for(int a=1;a<125;a++)for(int b=a;b<125;b++){int ab=cov[a][b];for(int c=b;c<125;c++)if(dotv[ab][c]==1)for(int d=c;d<125;d++)if(dotv[ab][d]==1&&ev(a,c,d)==1&&ev(b,c,d)==1){Row x={a,b,c,d};sortedRows++;do{rows.push_back(info(x));}while(next_permutation(x.begin(),x.end()));}}
 cout<<"FORM "<<root<<" sorted "<<sortedRows<<" ordered "<<rows.size()<<endl;
 for(ptn=0;ptn<5;ptn++){for(int i=0;i<3;i++)h[i]=signs[patterns[ptn][i]];for(coef=1;coef<=4;coef++){if(argc>2&&ptn!=atoi(argv[2]))continue;if(argc>3&&coef!=atoi(argv[3]))continue;auto A=buckets(rows,0),B=buckets(rows,1);long long na=0,nb=0;testedLin=consistent=sols=surv=centered=rawPairs=fwdPass=reversePass=0;maxNull=0;for(int b=0;b<125;b++){na+=A[b].size();nb+=B[b].size();for(int ia:A[b]){auto&a=rows[ia];Conds ca=conditions(a,0,1,2);if(!ca.ok)continue;for(int ib:B[b]){auto&v=rows[ib];rawPairs++;if(v.rank>a.rank||!condCheck(ca,v))continue;fwdPass++;if(!condCheck(conditions(v,1,0,2),a))continue;reversePass++;solve(a,v,b);}}}cout<<"DONE "<<root<<' '<<ptn<<' '<<coef<<" buckets "<<na<<' '<<nb<<" pairs "<<rawPairs<<" fwdPass "<<fwdPass<<" reverse "<<reversePass<<" lin "<<testedLin<<" consistent "<<consistent<<" solutions "<<sols<<" null "<<maxNull<<" top "<<surv<<" centered "<<centered<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
 }}
