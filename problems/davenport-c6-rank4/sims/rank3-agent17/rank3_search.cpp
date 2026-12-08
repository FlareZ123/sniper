// Exact finite search for the full top-character constraints over F_5.
// Input: ternary_orbits.cpp output. Each row vector is base-5 encoded.
#define main orbit_main
#include "ternary_orbits.cpp"
#undef main
#include <fstream>
#include <numeric>
#include <chrono>
#include <bit>
#include <tuple>
#include <limits>
using U64=uint64_t;
using Row=array<int,4>;
Vec vv[125]; int addv[125][125], mulv[5][125], dotv[125][125], normal[125], scale[125], inv5[5]={0,1,3,2,4};
vector<int> proj; int projIdx[125], cov[125][125];
int other(int d){return d==1?2:1;}
int par(int d,int k){return k==0||k==d?0:1;}
int ev(int a,int b,int c){return dotv[cov[a][b]][c];}
int encodev(Vec a){return mod(a[0])+5*mod(a[1])+25*mod(a[2]);}
void prep(){init();for(int i=0;i<125;i++){int q=i;for(auto& x:vv[i])x=q%5,q/=5;}
for(int i=0;i<125;i++){for(int k=0;k<5;k++)mulv[k][i]=encodev({k*vv[i][0],k*vv[i][1],k*vv[i][2]});for(int j=0;j<125;j++){addv[i][j]=encodev({vv[i][0]+vv[j][0],vv[i][1]+vv[j][1],vv[i][2]+vv[j][2]});dotv[i][j]=mod(vv[i][0]*vv[j][0]+vv[i][1]*vv[j][1]+vv[i][2]*vv[j][2]);}}
for(int i=1;i<125;i++){int s=0;for(int x:vv[i])if(x){s=inv5[x];break;}scale[i]=s;normal[i]=mulv[s][i];if(i==normal[i]){projIdx[i]=proj.size();proj.push_back(i);}}assert(proj.size()==31);}
void prepTensor(Tens t){for(int a=0;a<125;a++)for(int b=0;b<125;b++){Vec q{};for(int k=0;k<3;k++)for(int i=0;i<3;i++)for(int j=0;j<3;j++)q[k]+=vv[a][i]*vv[b][j]*t[idx[i][j][k]];cov[a][b]=encodev(q);}}
struct Relation{Row l{};int sum=0;};
struct Info{Row x;int rank;array<int,3>s{},d{};array<array<int,4>,3> pp{};vector<Relation> rel;};
Info info(Row x){Info I{};I.x=x;int M[3][4]{};for(int j=0;j<4;j++)for(int i=0;i<3;i++)M[i][j]=vv[x[j]][i];int r=0;array<int,4> piv{};piv.fill(-1);for(int j=0;j<4&&r<3;j++){int k=r;while(k<3&&!M[k][j])k++;if(k==3)continue;for(int i=0;i<4;i++)swap(M[k][i],M[r][i]);int s=inv5[M[r][j]];for(int i=0;i<4;i++)M[r][i]=mod(M[r][i]*s);for(int k2=0;k2<3;k2++)if(k2!=r){int d=M[k2][j];for(int i=0;i<4;i++)M[k2][i]=mod(M[k2][i]-d*M[r][i]);}piv[j]=r++;}I.rank=r;for(int j=0;j<4;j++)if(piv[j]<0){Relation L{};L.l[j]=1;for(int k=0;k<4;k++)if(piv[k]>=0)L.l[k]=mod(-M[piv[k]][j]);L.sum=mod(accumulate(L.l.begin(),L.l.end(),0));I.rel.push_back(L);}
for(int d=1;d<=3;d++){int o=other(d),a=cov[x[0]][x[d]],b=cov[x[o]][x[o^d]];I.s[d-1]=addv[a][b];I.d[d-1]=addv[a][mulv[4][b]];I.pp[d-1]={a,b,0,0};}return I;}
struct Cond{int d,U,c,V;};
vector<Cond> conditions(const Info& A){vector<Cond> out;for(auto& L:A.rel)for(int d=1;d<=3;d++){int U=0,V=0;for(int k=0;k<4;k++){int z=mulv[L.l[k]][A.x[k^d]];U=addv[U][z];V=addv[V][par(d,k)?mulv[4][z]:z];}out.push_back({d-1,U,mod(2*L.sum),V});}return out;}
bool condCheck(const Info&A,const Info&B){for(auto t:conditions(A))if(dotv[B.s[t.d]][t.U]!=t.c||dotv[B.d[t.d]][t.V]!=0)return false;return true;}
struct Lin{int a[12][13]{};bool used[12]{};int rank=0;bool add(array<int,13> w){for(int j=0;j<12;j++){if(!w[j])continue;if(used[j]){int z=w[j];for(int k=j;k<=12;k++)w[k]=mod(w[k]-z*a[j][k]);}else{int z=inv5[w[j]];for(int k=j;k<=12;k++)a[j][k]=mod(w[k]*z);used[j]=true;rank++;return true;}}return w[12]==0;}};
void put(array<int,13>&w,int k,int u){for(int j=0;j<3;j++)w[3*k+j]=mod(w[3*k+j]+vv[u][j]);}
bool checkPair(const Info& A,const Info&B,const Info&C){for(int d=1;d<=3;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int v=dotv[A.pp[d-1][s]][B.x[k]]+dotv[C.pp[d-1][1^s^par(d,k)]][B.x[k^d]];if(mod(v)!=1)return false;}return true;}
bool goodRow(const Row&C){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(ev(C[i],C[j],C[k])!=1)return false;return true;}
bool noOpp(const Row&A,const Row&B){for(int a:A)for(int b:B)if(a==mulv[4][b])return false;return true;}
long long testedLin=0,consistent=0,sols=0,surv=0;int maxNull=0;
bool literal(const Info&A,const Info&B,const Info&C){if(!goodRow(C.x)||C.rank>A.rank||!noOpp(A.x,C.x)||!noOpp(B.x,C.x))return false;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(ev(A.x[i],B.x[j],C.x[i^j])!=1)return false;for(int j=0;j<4;j++)for(int k=0;k<4;k++){int z=0;for(int i=0;i<4;i++)z+=ev(A.x[i],B.x[j^i],C.x[k^i]);if(mod(z)!=2)return false;}return checkPair(A,B,C)&&checkPair(A,C,B)&&checkPair(B,A,C);}
void enumerateSolutions(const Lin&L,const Info&A,const Info&B){array<int,12>x{};vector<int> free;for(int j=0;j<12;j++)if(!L.used[j])free.push_back(j);maxNull=max(maxNull,(int)free.size());int N=1;for(int j:free)N*=5;for(int code=0;code<N;code++){int n=code;for(int j:free)x[j]=n%5,n/=5;for(int j=11;j>=0;j--)if(L.used[j]){int z=L.a[j][12];for(int k=j+1;k<12;k++)z-=L.a[j][k]*x[k];x[j]=mod(z);}Row c{};for(int i=0;i<4;i++)c[i]=x[3*i]+5*x[3*i+1]+25*x[3*i+2];sols++;if(goodRow(c)){Info C=info(c);if(literal(A,B,C)){surv++;cout<<"SURV " ;for(auto R:{A.x,B.x,C.x}){for(int j:R)cout<<j<<',';cout<<' ';}cout<<endl;}}}}
void solve(const Info&A,const Info&B){testedLin++;Lin L{};
for(int i=0;i<4;i++)for(int j=0;j<4;j++){array<int,13>w{};put(w,i^j,cov[A.x[i]][B.x[j]]);w[12]=1;if(!L.add(w))return;}
for(int d=1;d<=3;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){array<int,13>w{};put(w,k,A.pp[d-1][s]);put(w,k^d,B.pp[d-1][1^s^par(d,k)]);w[12]=1;if(!L.add(w))return;}
for(int j=0;j<4;j++)for(int k=0;k<4;k++){array<int,13>w{};for(int i=0;i<4;i++)put(w,k^i,cov[A.x[i]][B.x[j^i]]);w[12]=2;if(!L.add(w))return;}
consistent++;enumerateSolutions(L,A,B);}
struct Masks{size_t nw;vector<U64> ss,dd,rr;vector<int> popS,popD;Masks(vector<Info>&B){nw=(B.size()+63)/64;ss.resize(3*31*5*nw);dd.resize(3*31*nw);rr.resize(4*nw);popS.resize(3*31*5);popD.resize(3*31);for(size_t i=0;i<B.size();i++){const auto&R=B[i];size_t w=i/64;U64 b=1ull<<(i%64);for(int d=0;d<3;d++)for(int k=0;k<31;k++){int v=proj[k],u=(d*31+k)*5+dotv[R.s[d]][v];ss[u*nw+w]|=b;popS[u]++;if(dotv[R.d[d]][v]==0){int j=d*31+k;dd[j*nw+w]|=b;popD[j]++;}}for(int r=R.rank;r<4;r++)rr[r*nw+w]|=b;}}};
int main(int argc,char**argv){prep();ifstream in("orbits.txt");int root,r,size;while(in>>root>>r>>size)if(r==3&&(argc==1||root==atoi(argv[1]))){auto start=chrono::steady_clock::now();prepTensor(decode(root));vector<Info>A,B;for(int a=1;a<125;a++)for(int b=a;b<125;b++){int ab=cov[a][b];for(int c=b;c<125;c++)if(dotv[ab][c]==1)for(int d=c;d<125;d++)if(dotv[ab][d]==1&&ev(a,c,d)==1&&ev(b,c,d)==1){if(a==c||b==d)continue;Row x={a,b,c,d};A.push_back(info(x));do{if(x[0]==a)B.push_back(info(x));}while(next_permutation(x.begin(),x.end()));}}
Masks M(B);long long candidates=0,afterRev=0;testedLin=consistent=sols=surv=0;maxNull=0;
for(auto&a:A){vector<pair<int,const U64*>> masks;bool ok=true;for(auto c:conditions(a)){if(!c.U){if(c.c){ok=false;break;}}else{int k=projIdx[normal[c.U]],u=(c.d*31+k)*5+mod(c.c*scale[c.U]);masks.emplace_back(M.popS[u],&M.ss[u*M.nw]);}if(c.V){int k=projIdx[normal[c.V]],u=c.d*31+k;masks.emplace_back(M.popD[u],&M.dd[u*M.nw]);}}if(!ok)continue;sort(masks.begin(),masks.end(),[](auto p,auto q){return p.first<q.first;});
for(size_t w=0;w<M.nw;w++){U64 z=M.rr[a.rank*M.nw+w];for(auto&p:masks){z &= p.second[w];if(!z)break;}while(z){int bit=__builtin_ctzll(z);z&=z-1;size_t i=w*64+bit;assert(i<B.size());auto&b=B[i];candidates++;if(!condCheck(b,a)||!noOpp(a.x,b.x))continue;afterRev++;solve(a,b);}}}
cout<<"DONE "<<root<<" rows "<<A.size()<<' '<<B.size()<<" masks "<<candidates<<" rev "<<afterRev<<" lin "<<testedLin<<" consistent "<<consistent<<" solutions "<<sols<<" null "<<maxNull<<" survivors "<<surv<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
