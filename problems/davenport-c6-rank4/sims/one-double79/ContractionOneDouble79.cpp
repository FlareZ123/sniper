// Independent exact finite-field census for one-double family B.
// Completeness and relation reduction in accompanying proof.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <functional>
#include <numeric>
#include <chrono>
using namespace std;
using Vec=array<int,4>; using Mat=array<Vec,4>; using Row=array<Vec,4>;
const int inv[5]={0,1,3,2,4};
int f(int x){x%=5;return x<0?x+5:x;}
Vec plusv(Vec a,Vec b,int k=1){for(int i=0;i<4;i++)a[i]=f(a[i]+k*b[i]);return a;}
Vec timesv(Vec a,int k){for(int &x:a)x=f(k*x);return a;}
Vec e(int i){Vec x{};x[i]=1;return x;}
Vec dec(int n){Vec x{};for(int &v:x){v=n%5;n/=5;}return x;}
int enc(Vec x){int n=0;for(int j=3;j>=0;j--)n=5*n+x[j];return n;}
int dot(Vec a,Vec b){int n=0;for(int i=0;i<4;i++)n+=a[i]*b[i];return n%5;}
Vec mv(const Mat&m,Vec a){Vec x{};for(int i=0;i<4;i++)x[i]=dot(m[i],a);return x;}
Mat plusm(Mat a,const Mat&b,int k=1){for(int i=0;i<4;i++)a[i]=plusv(a[i],b[i],k);return a;}
Mat timesm(Mat a,int k){for(auto &r:a)r=timesv(r,k);return a;}
bool prop(Vec a,Vec b){for(int k=1;k<5;k++)if(timesv(a,k)==b)return true;return false;}
int pidx[4][4],tidx[4][4][4];vector<array<int,2>> pairs;vector<array<int,3>> triples;
void init(){for(int i=0;i<4;i++)for(int j=i;j<4;j++){pidx[i][j]=pidx[j][i]=pairs.size();pairs.push_back({i,j});}for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++){array<int,3>t{i,j,k};int id=triples.size();triples.push_back(t);do{tidx[t[0]][t[1]][t[2]]=id;}while(next_permutation(t.begin(),t.end()));}}
// Echelon with exact affine-space enumeration by incremental nullspace basis.
template<int M> struct Lin{
 using R=array<uint8_t,M+1>;array<R,M> p{};int n,rank=0;bool ok=true;
 explicit Lin(int n_=M):n(n_){assert(n>=1&&n<=M);}
 bool add(R w){if(!ok)return false;for(int i=0;i<n;i++)if(w[i]){int k=w[i];if(p[i][i]){for(int j=i;j<=n;j++)w[j]=(w[j]+25-k*p[i][j])%5;}else{int m=inv[k];for(int j=i;j<=n;j++)w[j]=w[j]*m%5;p[i]=w;++rank;return true;}}if(w[n])ok=false;return ok;}
 R solve(const R&free,bool hom=false)const{assert(ok);R r=free;for(int i=n-1;i>=0;i--)if(p[i][i]){int s=hom?0:p[i][n];for(int j=i+1;j<n;j++)s-=p[i][j]*r[j];r[i]=f(s);}return r;}
 vector<R> kernel()const{vector<R>b;for(int i=0;i<n;i++)if(!p[i][i]){R x{};x[i]=1;b.push_back(solve(x,true));}return b;}
 template<class F> void enumerate(F&&fn)const{if(!ok)return;R x=solve({});auto b=kernel();vector<int>d(b.size());while(true){fn(x);size_t i=0;while(i<b.size()){for(int j=0;j<n;j++)x[j]=(x[j]+b[i][j])%5;if(++d[i]<5)break;d[i]=0;i++;}if(i==b.size())return;}}
};
int rankv(const vector<Vec>&v){Lin<4>L;for(auto a:v)L.add({(uint8_t)a[0],(uint8_t)a[1],(uint8_t)a[2],(uint8_t)a[3],0});return L.rank;}
int rankm(const Mat&m){return rankv(vector<Vec>(m.begin(),m.end()));}
int rankrow(const Row&r){return rankv(vector<Vec>(r.begin(),r.end()));}
Vec mean(const Row&r,int j){return timesv(plusv(r[2*j],r[2*j+1]),3);}
Vec diff(const Row&r,int j){return timesv(plusv(r[2*j],r[2*j+1],-1),3);}
bool validrow(const Row&r){for(auto a:r)if(!enc(a))return false;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(r[i]!=r[j]&&prop(r[i],r[j]))return false;return true;}
bool noopp(const Row&a,const Row&b){for(auto x:a)for(auto y:b)if(plusv(x,y)==Vec{})return false;return true;}
int bit(int d,int k){return k!=0&&k!=d;}
pair<int,int> pairidx(int d,int s){for(int i=0;i<4;i++)if(bit(d,i)==s)return {i,i^d};abort();}
template<class R> void bil(R&r,int off,Vec a,Vec b,int mul=1){for(int i=0;i<4;i++)for(int j=i;j<4;j++){int k=off+pidx[i][j];r[k]=f(r[k]+mul*(a[i]*b[j]+(i==j?0:a[j]*b[i])));}}
template<class R> void tri(R&r,Vec a,Vec b,Vec c,int mul=1){for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)if(c[k]){int t=tidx[i][j][k];r[t]=f(r[t]+mul*a[i]*b[j]*c[k]);}}
// map a C index to its independent label variable. rep=0,1 fixes its aligned repeated group;
// rep=-1 allows any C. Matrices and coordinates have the same variable indexing.
struct Pattern{int m;array<int,4> g;Pattern(int rep){if(rep==0){m=3;g={0,0,1,2};}else if(rep==1){m=3;g={0,1,2,2};}else{m=4;g={0,1,2,3};}}};
Lin<40> zlinear(const Row&A,const Row&B,Pattern P){Lin<40>L(10*P.m);using R=Lin<40>::R;
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){R r{};bil(r,10*P.g[i^j],A[i],B[j]);r[L.n]=1;L.add(r);}
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){R r{};for(int s=0;s<4;s++)bil(r,10*P.g[k^s],A[s],B[j^s]);r[L.n]=2;L.add(r);}
 for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[i,j]=pairidx(d,s);auto[ii,jj]=pairidx(d,1^s^bit(d,k));R r{};bil(r,10*P.g[k],A[i],A[j]);bil(r,10*P.g[k^d],B[ii],B[jj]);r[L.n]=1;L.add(r);}
 for(int i=0;i<P.m;i++){R r{};bil(r,10*i,diff(B,0),mean(B,1));L.add(r);r={};bil(r,10*i,mean(B,0),diff(B,1));L.add(r);}return L;}
// Left sides of all equations in the tensor on A,B are fixed. Symbolic
// elimination tracks each right-side term Z_i(C_j,X) without reconstructing T.
struct Term{int i,j;Vec x;};
struct Projection{
 using R=array<uint8_t,69>;array<R,20> piv{};vector<R> dep;vector<Term> term; // <=48 terms, constant at index 20
 void add(R w){for(int i=0;i<20;i++)if(w[i]){int k=w[i];if(piv[i][i]){for(int j=i;j<69;j++)w[j]=(w[j]+25-k*piv[i][j])%5;}else{int m=inv[k];for(int j=i;j<69;j++)w[j]=w[j]*m%5;piv[i]=w;return;}}dep.push_back(w);}
 Projection(const Row&A,const Row&B,Pattern P){for(const Row&X:{A,B})for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){R r{};tri(r,X[i],X[j],X[k]);r[20]=1;add(r);}
  for(int j=0;j<4;j++){R r{};tri(r,diff(B,0),mean(B,1),e(j));add(r);r={};tri(r,mean(B,0),diff(B,1),e(j));add(r);}
  for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[i,j]=pairidx(d,s);auto[ii,jj]=pairidx(d,1^s^bit(d,k));for(int sw=0;sw<2;sw++){const Row&X=sw?B:A;const Row&Y=sw?A:B;R r{};tri(r,Y[i],Y[j],X[k]);r[20]=1;r[21+term.size()]=4;term.push_back({P.g[ii],P.g[jj],X[k^d]});add(r);}}
  assert(term.size()==48);
 }
 // Precompute sparse RHS expressions. Each term is linear in C_j.
 struct D{int rhs;vector<pair<int,int>> coeff;};vector<D> compress()const{vector<D> out;for(const R&r:dep){D d{r[20],{}};for(int k=0;k<48;k++)if(r[21+k])d.coeff.push_back({k,r[21+k]});if(d.rhs||!d.coeff.empty())out.push_back(move(d));}return out;}
};
using Zs=array<Mat,4>;
Zs decodeZ(const Lin<40>::R&x,Pattern P){Zs z{};for(int j=0;j<P.m;j++)for(int k=0;k<10;k++){auto[a,b]=pairs[k];z[j][a][b]=z[j][b][a]=x[10*j+k];}return z;}
Lin<4> zrank(const Zs&z,Pattern P){Lin<4>L(P.m);for(auto[i,j]:pairs){Lin<4>::R r{};for(int k=0;k<P.m;k++)r[k]=z[k][i][j];L.add(r);}return L;}
int meval(const Mat&m,Vec a,Vec b){return dot(a,mv(m,b));}
// Construct C in ambient coordinates from symmetry and projected affine constraints.
Lin<16> clinear(const Zs&z,Pattern P,const Lin<4>&rk,const Projection&pr,const vector<Projection::D>&dp){Lin<16>L(4*P.m);using R=Lin<16>::R;
 for(auto rel:rk.kernel())for(int k=0;k<4;k++){R r{};for(int j=0;j<P.m;j++)r[4*j+k]=rel[j];L.add(r);}
 for(int i=0;i<P.m;i++)for(int j=i+1;j<P.m;j++)for(int k=0;k<4;k++){R r{};for(int q=0;q<4;q++){r[4*j+q]=z[i][k][q];r[4*i+q]=f(-z[j][k][q]);}L.add(r);}
 auto mixed=[&](int i,int j,int k,int l,int sign){Mat d=plusm(z[P.g[i]],z[P.g[j]],-1);for(int x=0;x<4;x++){R r{};for(int y=0;y<4;y++){int p=4*P.g[k]+y,q=4*P.g[l]+y;r[p]=f(r[p]+d[x][y]);r[q]=f(r[q]+sign*d[x][y]);}L.add(r);}};
 mixed(0,1,2,3,1);mixed(2,3,0,1,1);if(rk.rank==4)mixed(0,1,2,3,-1);
 if(!L.ok||L.rank==L.n)return L;
 array<Vec,48> t;for(int k=0;k<48;k++)t[k]=mv(z[pr.term[k].i],pr.term[k].x);
 for(auto&d:dp){R r{};r[L.n]=f(-d.rhs);for(auto[k,c]:d.coeff){int off=4*pr.term[k].j;for(int j=0;j<4;j++)r[off+j]=f(r[off+j]+c*t[k][j]);}if(!L.add(r))break;}
 return L;}
// C frame completion and coordinate inverse by four exact row reductions.
struct Frame{array<Vec,4>b;Mat inverse;array<int,4> src;int r=0;};
Frame frame(const Row&C){Frame F{};vector<Vec> b;for(int i=0;i<4;i++){auto v=b;v.push_back(C[i]);if(rankv(v)>(int)b.size()){F.src[b.size()]=i;b.push_back(C[i]);}}F.r=b.size();for(int i=0;i<4&&b.size()<4;i++){auto v=b;v.push_back(e(i));if(rankv(v)>(int)b.size())b.push_back(e(i));}assert(b.size()==4);copy(b.begin(),b.end(),F.b.begin());for(int j=0;j<4;j++){Lin<4>L;for(int k=0;k<4;k++)L.add({(uint8_t)b[k][0],(uint8_t)b[k][1],(uint8_t)b[k][2],(uint8_t)b[k][3],(uint8_t)(k==j)});assert(L.rank==4&&L.ok);auto r=L.solve({});for(int k=0;k<4;k++)F.inverse[j][k]=r[k];}return F;}
using Tensor=array<int,20>;
int ev(const Tensor&t,Vec a,Vec b,Vec c){int s=0;for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)s+=a[i]*b[j]*c[k]*t[tidx[i][j][k]];return s%5;}
int trank(const Tensor&t){Lin<4>L;for(auto[i,j]:pairs){Lin<4>::R r{};for(int k=0;k<4;k++)r[k]=t[tidx[i][j][k]];L.add(r);}return L.rank;}
bool literal(const array<Row,3>&R,const Tensor&t){
 for(auto&X:R)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(ev(t,X[i],X[j],X[k])!=1)return false;
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){if(ev(t,R[0][i],R[1][j],R[2][i^j])!=1)return false;for(int k=0;k<4;k++){int s=0;for(int h=0;h<4;h++)s+=ev(t,R[0][i^h],R[1][j^h],R[2][k^h]);if(s%5!=2)return false;}}
 for(int y=0;y<3;y++){int x=(y+1)%3,z=(y+2)%3;for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[i,j]=pairidx(d,s);auto[ii,jj]=pairidx(d,1^s^bit(d,k));if((ev(t,R[x][i],R[x][j],R[y][k])+ev(t,R[z][ii],R[z][jj],R[y][k^d]))%5!=1)return false;}}
 for(int x:{1,2})for(int k=0;k<4;k++)if(ev(t,diff(R[x],0),mean(R[x],1),e(k))||ev(t,mean(R[x],0),diff(R[x],1),e(k)))return false;
 return true;
}
vector<int> masks;void initm(){for(int m=0;m<4096;m++){int x=0;for(int i=0;i<12;i++)if((m>>i)&1)x^=i+4;if(!x)masks.push_back(m);}assert(masks.size()==256);}
Lin<4> centered(const array<Row,3>&R,const Tensor&t){Lin<4>L;Vec total{};for(auto&X:R)for(auto a:X)total=plusv(total,a);total=timesv(total,3);for(int m:masks){Vec v=total;for(int i=0;i<12;i++)if((m>>i)&1)v=plusv(v,R[i/4][i%4],-1);Lin<4>::R r{};for(int i=0;i<4;i++)r[i]=v[i];r[4]=f((m==0?1:m==4095?4:0)-ev(t,v,v,v));if(!L.add(r))break;}return L;}
struct Stats{uint64_t ab=0,zsys=0,z=0,zrank=0,ck=0,cs=0,cv=0,row=0,g1=0,top=0,center=0;set<array<int,12>> labels;
 void print()const{cerr<<"AB "<<ab<<" zsys "<<zsys<<" Z "<<z<<" Zrank "<<zrank<<" kernel "<<ck<<" Csystem "<<cs<<" Cvec "<<cv<<" row "<<row<<" G1 "<<g1<<" top "<<top<<" center "<<center<<" labels "<<labels.size()<<"\n";}};
void extend(const Row&A,const Row&B,Pattern P,const Projection&pr,const vector<Projection::D>&dp,const Lin<40>::R&x,Stats&st){++st.z;Zs z=decodeZ(x,P);auto rk=zrank(z,P);if(rk.rank<3)return;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(z[P.g[i]]!=z[P.g[j]])for(int c=1;c<5;c++)if(z[P.g[i]]==timesm(z[P.g[j]],c))return;
 ++st.zrank;
 Mat d0=plusm(z[P.g[0]],z[P.g[1]],-1),d1=plusm(z[P.g[2]],z[P.g[3]],-1);
 if(rk.rank==4){int r0=rankm(d0),r1=rankm(d1);if(r0>2||r1>2)return;vector<Vec>v(d0.begin(),d0.end());v.insert(v.end(),d1.begin(),d1.end());if(rankv(v)!=r0+r1)return;}
 // If C has an aligned repeat, the remaining nonzero difference and repeated
 // mean annihilate one another. Each contraction matrix must be singular.
 if(d0==Mat{}&&d1!=Mat{}&&(rankm(d1)==4||rankm(z[P.g[0]])==4))return;
 if(d1==Mat{}&&d0!=Mat{}&&(rankm(d0)==4||rankm(z[P.g[2]])==4))return;
 ++st.ck;auto L=clinear(z,P,rk,pr,dp);if(!L.ok)return;if(L.rank==L.n){auto q=L.solve({});if(all_of(q.begin(),q.begin()+L.n,[](int a){return a==0;}))return;}++st.cs;
 L.enumerate([&](const Lin<16>::R&v){++st.cv;Row C{};for(int i=0;i<4;i++)for(int k=0;k<4;k++)C[i][k]=v[4*P.g[i]+k];if(!validrow(C)||!noopp(A,C)||!noopp(B,C)||rankrow(C)!=rk.rank)return;++st.row;
  for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(meval(z[P.g[i]],C[j],C[k])!=1)return;++st.g1;
  Frame F=frame(C);assert(F.r==rk.rank);Tensor t{};for(int n=0;n<20;n++){auto[i,j,k]=triples[n];if(i<F.r)t[n]=meval(z[P.g[F.src[i]]],F.b[j],F.b[k]);}
  array<Row,3> R{A,B,C};for(auto&X:R)for(auto&a:X)a=mv(F.inverse,a);
  // Verify reconstructed tensor agrees with every actual contraction. This is
  // redundant by symmetry and the kernel equations, but guards the bridge.
  for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=j;k<4;k++)if(ev(t,R[2][i],e(j),e(k))!=meval(z[P.g[i]],F.b[j],F.b[k]))return;
  for(int val=0;val<(F.r==3?5:1);val++){if(F.r==3)t[tidx[3][3][3]]=val;if(trank(t)!=4||!literal(R,t))continue;++st.top;auto Q=centered(R,t);if(!Q.ok)continue;
   uint64_t count=1;for(int j=Q.rank;j<4;j++)count*=5;st.center+=count;array<int,12> lab{};for(int i=0;i<4;i++){lab[i]=enc(A[i]);lab[4+i]=enc(B[i]);lab[8+i]=enc(C[i]);}st.labels.insert(lab);
  }
 });
}
int main(int argc,char**argv){init();initm();array<array<int,3>,6> rel{{{0,0,0},{0,0,1},{0,0,2},{1,4,1},{1,4,2},{2,3,1}}};int ri=argc>1?stoi(argv[1]):0,rep=argc>2?stoi(argv[2]):1,lo=argc>3?stoi(argv[3]):1,hi=argc>4?stoi(argv[4]):625;assert(0<=ri&&ri<6&&1<=lo&&lo<=hi&&hi<=625);assert(ri==0?(rep==0||rep==1):rep==-1);Pattern P(rep);auto q=rel[ri];Vec v{q[0],q[1],q[2],0};Row B{plusv(e(0),e(2)),plusv(e(0),e(2),-1),plusv(e(1),v),plusv(e(1),v,-1)};assert(validrow(B));Stats st;
 for(int bi=lo;bi<hi;bi++){Vec a=e(3),b=dec(bi);Row A{a,a,b,b};if(prop(a,b)||!noopp(A,B))continue;++st.ab;auto Z=zlinear(A,B,P);if(!Z.ok)continue;++st.zsys;Projection pr(A,B,P);auto dp=pr.compress();Z.enumerate([&](const auto&x){extend(A,B,P,pr,dp,x,st);});}
 cerr<<"relation "<<ri<<" repeat "<<rep<<" range "<<lo<<":"<<hi<<" ";st.print();for(auto&lab:st.labels){for(int i=0;i<12;i++)cout<<(i?" ":"")<<lab[i];cout<<"\n";}
 return 0;
}
