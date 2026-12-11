// Exact F17 five-point alignment certificate. Build g++ -O3 -std=c++17.
#include <array>
#include <cstdint>
#include <cstring>
#include <vector>
#include <algorithm>
#include <map>
#include <set>
#include <iostream>
#include <cassert>
using namespace std;
constexpr int p=17;
int m(int x){int a=x%p;return a<0?a+p:a;}
int invs[17],pw[17][10],bn[10][10];
using S5=array<int,5>;
using Mat=vector<array<int,20>>;
int matrank(Mat A){int r=0;for(int c=0;c<20;c++){int k=r;while(k<(int)A.size()&&!A[k][c])k++;if(k==(int)A.size())continue;swap(A[r],A[k]);int f=invs[A[r][c]];for(int j=c;j<20;j++)A[r][j]=m(A[r][j]*f);for(k=r+1;k<(int)A.size();k++){f=A[k][c];if(f)for(int j=c;j<20;j++)A[k][j]=m(A[k][j]-f*A[r][j]);}r++;}return r;}
int x(int i){return i/17;}int y(int i){return i%17;}
int det(int a,int b,int c,int d){return m(a*d-b*c);}
S5 canon(const S5 &S){S5 C={289,289,289,289,289};for(int i:S)for(int j:S)if(i!=j)for(int k:S)if(k!=i&&k!=j){int a=m(x(j)-x(i)),b=m(x(k)-x(i)),c=m(y(j)-y(i)),d=m(y(k)-y(i));int e=det(a,b,c,d);if(!e)continue;int f=invs[e];S5 R;for(int z=0;z<5;z++){int X=x(S[z])-x(i),Y=y(S[z])-y(i);R[z]=17*m(f*(d*X-b*Y))+m(f*(-c*X+a*Y));}sort(R.begin(),R.end());C=min(C,R);}return C;}
S5 canon1(const S5&S){S5 C={289,289,289,289,289};for(int i:S)for(int j:S)if(i!=j){S5 R;int f=invs[m(x(j)-x(i))];for(int z=0;z<5;z++)R[z]=17*m(f*(x(S[z])-x(i)));sort(R.begin(),R.end());C=min(C,R);}return C;}
struct Result{int rank,nDirs,three;Mat A;array<int,18>coll;};
Result test(const S5&S){
 int L[9][9]={};for(int a=0;a<=8;a++)for(int b=0;b<=8-a;b++)for(int u:S)L[a][b]=m(L[a][b]+pw[x(u)][a]*pw[y(u)][b]);
 int H[8][8]={};H[0][0]=1;for(int u:S){int G[8][8]={};int T[8][8]={};for(int e=0;e<=7;e++)for(int k=0;k<=e;k++)T[e][k]=m(bn[e][k]*pw[x(u)][e-k]*pw[y(u)][k]);for(int e=0;e<=7;e++)for(int k=0;k<=e;k++)if(H[e][k])for(int j=0;j<=7-e;j++)for(int l=0;l<=j;l++)G[e+j][k+l]=m(G[e+j][k+l]+H[e][k]*T[j][l]);memcpy(H,G,sizeof H);}
 int F[6][6][6]={};F[0][0][0]=1;int n=0;for(int u:S){int G[6][6][6]={};for(int k=0;k<=n;k++)for(int a=0;a<=n;a++)for(int b=0;b<=n-a;b++)if(F[k][a][b]){int c=F[k][a][b];G[k][a+1][b]=m(G[k][a+1][b]+c);G[k][a][b]=m(G[k][a][b]-c*x(u));G[k+1][a][b+1]=m(G[k+1][a][b+1]+c);G[k+1][a][b]=m(G[k+1][a][b]-c*y(u));}memcpy(F,G,sizeof F);n++;}
 int D[20][9][9]={};int z=0;for(int j=1;j<=5;j++)for(int h=0;h<=j;h++,z++)for(int a=0;a<=8;a++)for(int b=0;b<=8-a;b++)if(a+b>=j&&b>=h&&b-h<=a+b-j)D[z][a][b]=m(-(a+b)*H[a+b-j][b-h]*invs[bn[a+b][b]]);
 Mat A;for(int k=0;k<=5;k++)for(int r=0;r<=3;r++)for(int s=0;s<=3-r;s++){array<int,20> R={};z=0;for(int j=1;j<=5;j++)for(int h=0;h<=j;h++,z++){int a0=0;for(int a=0;a<=5;a++)for(int b=0;b<=5-a;b++)if(F[k][a][b])a0+=F[k][a][b]*D[z][a+r][b+s];int i=k-h;if(0<=i&&i<=5-j)a0+=bn[5-j][i]*L[5-j-i+r][i+s];R[z]=m(a0);}A.push_back(R);}
 array<int,18>C={};int three=0;for(int d=0;d<18;d++){int cnt[17]={};for(int u:S){int v=d==17?y(u):m(x(u)+d*y(u));cnt[v]++;}for(int v:cnt){if(v>=2)C[d]++;if(v>=3)three=1;}}
 return {matrank(A),int(count_if(C.begin(),C.end(),[](int c){return c>0;})),three,A,C};
}
using Vec=array<int,20>;
vector<Vec> nullspace(Mat A){int r=0;vector<int> piv;for(int c=0;c<20;c++){int k=r;while(k<(int)A.size()&&!A[k][c])k++;if(k==(int)A.size())continue;swap(A[r],A[k]);int f=invs[A[r][c]];for(int j=c;j<20;j++)A[r][j]=m(A[r][j]*f);for(k=0;k<(int)A.size();k++)if(k!=r){f=A[k][c];if(f)for(int j=c;j<20;j++)A[k][j]=m(A[k][j]-f*A[r][j]);}piv.push_back(c);r++;}vector<Vec>B;for(int c=0;c<20;c++)if(find(piv.begin(),piv.end(),c)==piv.end()){Vec v={};v[c]=1;for(int i=0;i<r;i++)v[piv[i]]=m(-A[i][c]);B.push_back(v);}return B;}
int eval(const Vec&v,int a,int b,int z0){int k=0,s=0;for(int j=1;j<=5;j++)for(int h=0;h<=j;h++,k++)s+=v[k]*pw[a][j-h]*pw[b][h]*pw[z0][5-j];return m(s);}
// Coefficients of tangent polynomial -ell(v_i)*prod_{j!=i}(z-ell(p_j)).
Mat tangents(const S5&S){Mat A;for(int i=0;i<5;i++){int C[5][5]={};C[0][0]=1;int n=0;for(int j=0;j<5;j++)if(j!=i){int G[5][5]={};for(int r=0;r<=n;r++)for(int s=0;s<=r;s++){G[r][s]=m(G[r][s]+C[r][s]);G[r+1][s]=m(G[r+1][s]-C[r][s]*x(S[j]));G[r+1][s+1]=m(G[r+1][s+1]-C[r][s]*y(S[j]));}memcpy(C,G,sizeof C);n++;}for(int vel=0;vel<2;vel++){Vec v={};int z=0;for(int j=1;j<=5;j++)for(int h=0;h<=j;h++,z++)if(h>=vel&&h-vel<=j-1)v[z]=m(-C[j-1][h-vel]);A.push_back(v);}}return A;}
vector<Vec> complement(const S5&S,const Mat&A){Mat T=tangents(S);assert(matrank(T)==10);for(auto v:T){for(auto r:A){int s=0;for(int j=0;j<20;j++)s+=v[j]*r[j];assert(m(s)==0);}}vector<Vec> R;for(auto v:nullspace(A)){Mat B=T;B.push_back(v);if(matrank(B)>(int)T.size()){T.push_back(v);R.push_back(v);}}return R;}
// Solve affine equations from t^2 directional power sums; exact row reduction.
using Row=vector<int>;
struct Sol{bool ok;int rank;vector<int>point;vector<Row>basis;};
Sol solve(vector<Row>A,int n){int r=0;vector<int>piv;for(int c=0;c<n;c++){int k=r;while(k<(int)A.size()&&!A[k][c])k++;if(k==(int)A.size())continue;swap(A[r],A[k]);int f=invs[A[r][c]];for(int j=c;j<=n;j++)A[r][j]=m(A[r][j]*f);for(k=0;k<(int)A.size();k++)if(k!=r){f=A[k][c];if(f)for(int j=c;j<=n;j++)A[k][j]=m(A[k][j]-f*A[r][j]);}piv.push_back(c);r++;}for(int k=r;k<(int)A.size();k++)if(A[k][n])return {false,r,{},{}};Row v(n);for(int i=0;i<r;i++)v[piv[i]]=A[i][n];vector<Row>B;for(int c=0;c<n;c++)if(find(piv.begin(),piv.end(),c)==piv.end()){Row u(n);u[c]=1;for(int i=0;i<r;i++)u[piv[i]]=m(-A[i][c]);B.push_back(u);}return {true,r,v,B};}
// Returns all row relations among the evaluations of homogeneous degree e at D.
vector<Row> relations(const vector<int>&D,int e){vector<Row>A(e+1,Row(D.size()+1));for(int j=0;j<=e;j++)for(int k=0;k<(int)D.size();k++){int d=D[k],a=d==17?0:1,b=d==17?1:d;A[j][k]=m(pw[a][e-j]*pw[b][j]);}auto S=solve(A,D.size());assert(S.ok&&S.rank==e+1);return S.basis;}
int evalDeriv(const Vec&v,int a,int b,int z0,int der){int k=0,s=0;for(int j=1;j<=5;j++)for(int h=0;h<=j;h++,k++){int e=5-j;if(e>=der){int f=1;for(int q=0;q<der;q++)f=m(f*(e-q));s+=v[k]*pw[a][j-h]*pw[b][h]*pw[z0][e-der]*f;}}return m(s);}
struct CG{int d,u;vector<int>idx;};
Sol quadMixed(const S5&S,const Vec&W,const vector<int>&D){int proj[18][5],r[18][5]={};vector<CG>groups;for(int d:D){int a=d==17?0:1,b=d==17?1:d;for(int i=0;i<5;i++)proj[d][i]=m(a*x(S[i])+b*y(S[i]));for(int u=0;u<17;u++){vector<int>idx;for(int i=0;i<5;i++)if(proj[d][i]==u)idx.push_back(i);if(idx.empty())continue;if(idx.size()>1){for(int der=0;der<(int)idx.size()-1;der++)if(evalDeriv(W,a,b,u,der))return {false,-1,{},{}};groups.push_back({d,u,idx});}else{int i=idx[0],v=1;for(int j=0;j<5;j++)if(j!=i)v=m(v*(u-proj[d][j]));assert(v);r[d][i]=m(-eval(W,a,b,u)*invs[v]);}}}int n=10+groups.size();vector<Row>A;for(int e=2;e<=7;e++){for(auto rel:relations(D,e)){Row row(n+1);for(int k=0;k<9;k++){int d=D[k],a=d==17?0:1,b=d==17?1:d;for(int i=0;i<5;i++){int r0=r[d][i],f=m(rel[k]*pw[proj[d][i]][e-2]);row[2*i]=m(row[2*i]+f*2*r0*a);row[2*i+1]=m(row[2*i+1]+f*2*r0*b);row[n]=m(row[n]-f*r0*r0);}for(int i=0;i<(int)groups.size();i++)if(groups[i].d==d)row[10+i]=m(rel[k]*pw[groups[i].u][e-2]);}A.push_back(row);}}return solve(A,n);}
// Compute exact affine orbit sizes by counting the stabilizer via ordered
// normalized triples (noncollinear) or ordered pairs (collinear).
uint64_t mass(const S5&S,bool col){uint64_t aut=0;for(int i:S)for(int j:S)if(i!=j){if(col){S5 R;int f=invs[m(x(j)-x(i))];for(int z=0;z<5;z++)R[z]=17*m(f*(x(S[z])-x(i)));sort(R.begin(),R.end());aut+=R==S;continue;}for(int k:S)if(k!=i&&k!=j){int a=m(x(j)-x(i)),b=m(x(k)-x(i)),c=m(y(j)-y(i)),d=m(y(k)-y(i));int e=det(a,b,c,d);if(!e)continue;int f=invs[e];S5 R;for(int z=0;z<5;z++){int X=x(S[z])-x(i),Y=y(S[z])-y(i);R[z]=17*m(f*(d*X-b*Y))+m(f*(-c*X+a*Y));}sort(R.begin(),R.end());aut+=R==S;}}uint64_t g=col?272ull:289ull*288*272;assert(aut&&g%aut==0);return g/aut;}
uint64_t choose5(uint64_t n){return n*(n-1)*(n-2)*(n-3)*(n-4)/120;}
int main(){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(m(i*j)==1)invs[i]=j;for(int i=0;i<17;i++){pw[i][0]=1;for(int j=1;j<10;j++)pw[i][j]=m(i*pw[i][j-1]);}for(int i=0;i<10;i++){bn[i][0]=bn[i][i]=1;for(int j=1;j<i;j++)bn[i][j]=m(bn[i-1][j-1]+bn[i-1][j]);}
 set<S5> ss;for(int a=0;a<289;a++)if(a!=0&&a!=1&&a!=17)for(int b=a+1;b<289;b++)if(b!=0&&b!=1&&b!=17){S5 S={0,1,17,a,b};ss.insert(canon(S));}for(int a=2;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++){S5 S={0,17,a*17,b*17,c*17};ss.insert(canon1(S));}
 int regular=0,collinear=0;uint64_t nonMass=0,colMass=0;vector<pair<S5,Result>> exc;
 for(auto S:ss){auto t=test(S);assert(t.rank<=10);if(t.nDirs==1){collinear++;colMass+=mass(S,true);continue;}nonMass+=mass(S,false);if(t.rank==10){regular++;continue;}assert(t.rank==8||t.rank==9);exc.push_back({S,t});}
 assert(regular==756&&collinear==25&&exc.size()==19);assert(colMass==choose5(17));assert(nonMass+306*colMass==choose5(289));
 cout<<"orbits "<<ss.size()<<" regular "<<regular<<" collinear "<<collinear<<" exceptional "<<exc.size()<<"; noncollinear orbit mass "<<nonMass<<"; line orbit mass "<<colMass<<"\n";
 uint64_t masks=0,quad=0,quadDisjoint=0,quadMixedCount=0;map<array<int,4>,int> counts;
 for(auto &e:exc){auto S=e.first;auto t=e.second;int dm=0;for(int d=0;d<18;d++)if(t.coll[d])dm|=1<<d;auto C=complement(S,t.A);int k=C.size();assert(k==10-t.rank);int pr[18][5],r[18][5][2]={};for(int d=0;d<18;d++){int a=d==17?0:1,b=d==17?1:d;for(int i=0;i<5;i++)pr[d][i]=m(a*x(S[i])+b*y(S[i]));for(int i=0;i<5;i++){int v=1;for(int j=0;j<5;j++)if(j!=i)v=m(v*(pr[d][i]-pr[d][j]));if(v)for(int c=0;c<k;c++)r[d][i][c]=m(-eval(C[c],a,b,pr[d][i])*invs[v]);else for(int c=0;c<k;c++)r[d][i][c]=-1;}}
 vector<Vec> W=C;if(k==2){W.clear();for(int j=0;j<17;j++){Vec v;for(int z=0;z<20;z++)v[z]=m(C[0][z]+j*C[1][z]);W.push_back(v);}W.push_back(C[1]);}
 vector<int> allowed;for(auto w:W){int good=(1<<18)-1;for(int d=0;d<18;d++){int a=d==17?0:1,b=d==17?1:d;int cnt[17]={};for(int i=0;i<5;i++)cnt[pr[d][i]]++;for(int q=0;q<17;q++)for(int der=0;der<cnt[q]-1;der++)if(evalDeriv(w,a,b,q,der))good&=~(1<<d);}allowed.push_back(good);}
 for(int mask=0;mask<(1<<18);mask++)if(__builtin_popcount((unsigned)mask)==9){masks++;vector<Row>A;for(int i=0;i<5;i++){int d0=-1,d1=-1;for(int d=0;d<18;d++)if((mask>>d&1)&&r[d][i][0]>=0){if(d0<0)d0=d;else if(d1<0)d1=d;else{int a=d==17?0:1,b=d==17?1:d,a0=d0==17?0:1,b0=d0==17?1:d0,a1=d1==17?0:1,b1=d1==17?1:d1;int det=m(a0*b1-a1*b0);assert(det);Row row(k+1);for(int c=0;c<k;c++){int v0=m((b1*r[d0][i][c]-b0*r[d1][i][c])*invs[det]);int v1=m((-a1*r[d0][i][c]+a0*r[d1][i][c])*invs[det]);row[c]=m(a*v0+b*v1-r[d][i][c]);}A.push_back(row);}}assert(d1>=0);}auto sol=solve(A,k);assert(sol.ok&&sol.rank==k);
 vector<int>D;for(int d=0;d<18;d++)if(mask>>d&1)D.push_back(d);for(int j=0;j<(int)W.size();j++)if((mask&allowed[j])==mask){auto Q=quadMixed(S,W[j],D);assert(Q.rank>=0&&!Q.ok);quad++;if(mask&dm)quadMixedCount++;else quadDisjoint++;counts[{t.rank,t.nDirs,__builtin_popcount((unsigned)(mask&dm)),Q.rank}]++;}
 }}
 assert(masks==923780&&quad==69361&&quadDisjoint==50914&&quadMixedCount==18447);cout<<"Simple evaluation rigidity: "<<masks<<" masks PASS\nQuadratic affine-root compatibility: "<<quad<<" cases ("<<quadDisjoint<<" simple, "<<quadMixedCount<<" mixed) all inconsistent\n";for(auto [k,v]:counts)cout<<"rank "<<k[0]<<" directions "<<k[1]<<" collisions "<<k[2]<<" quadratic rank "<<k[3]<<" cases "<<v<<"\n";
}