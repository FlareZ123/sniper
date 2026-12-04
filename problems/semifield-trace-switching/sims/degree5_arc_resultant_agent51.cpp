// Degree-five six-arc enumeration by base-field matrix scaling and resultants.
// Independent of extension-field plane census. Compile with g++ -O3 -std=c++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std; using u64=uint64_t;
int ipow(int a,int b){int x=1;while(b--)x*=a;return x;}
vector<int> digits(int a,int q,int n){vector<int> v(n);for(int&i:v){i=a%q;a/=q;}return v;}
int enc(const vector<int>&v,int q){int a=0;for(int i=(int)v.size()-1;i>=0;i--)a=a*q+v[i];return a;}
vector<int> rempoly(vector<int>a,const vector<int>&b,const vector<vector<int>>&add,const vector<vector<int>>&mul,const vector<int>&neg){while(!a.empty()&&!a.back())a.pop_back();while(a.size()>=b.size()){int k=(int)a.size()-(int)b.size(),c=a.back();for(int j=0;j<(int)b.size();j++)a[j+k]=add[a[j+k]][neg[mul[c][b[j]]]];while(!a.empty()&&!a.back())a.pop_back();}return a;}
struct Base {
 int q,p,r; vector<int> mod,inv,neg; vector<vector<int>> A,M;
 Base(int q):q(q){p=2;while(q%p)p++;r=0;int t=q;while(t%p==0)t/=p,r++;assert(t==1);for(int d=2;d*d<=p;d++)assert(p%d);
  vector<vector<int>> a(p,vector<int>(p)),m=a;vector<int> n(p);for(int i=0;i<p;i++){n[i]=(p-i)%p;for(int j=0;j<p;j++)a[i][j]=(i+j)%p,m[i][j]=i*j%p;}
  for(int k=1;k<q;k++){auto f=digits(k,p,r);f.push_back(1);if(!f[0])continue;bool ok=1;for(int d=1;d<=r/2&&ok;d++)for(int j=0;j<ipow(p,d);j++){auto g=digits(j,p,d);g.push_back(1);if(rempoly(f,g,a,m,n).empty()){ok=0;break;}}if(ok){mod=f;break;}}assert(!mod.empty());
  A.assign(q,vector<int>(q));M=A;neg.resize(q);inv.resize(q);
  for(int i=0;i<q;i++)for(int j=0;j<q;j++){auto u=digits(i,p,r),v=digits(j,p,r);vector<int>w(r);for(int k=0;k<r;k++)w[k]=(u[k]+v[k])%p;A[i][j]=enc(w,p);vector<int>x(2*r-1);for(int k=0;k<r;k++)for(int l=0;l<r;l++)x[k+l]=(x[k+l]+u[k]*v[l])%p;for(int k=2*r-2;k>=r;k--)for(int l=0;l<r;l++)x[k-r+l]=(x[k-r+l]+p-x[k]*mod[l]%p)%p;x.resize(r);M[i][j]=enc(x,p);if(!A[i][j])neg[i]=j;if(M[i][j]==1)inv[i]=j;}
 }
 int sub(int a,int b)const{return A[a][neg[b]];}
};
struct P{array<int,16>a{};int d=-1;P(){}P(int c){if(c)a[0]=c,d=0;}void trim(){while(d>=0&&!a[d])d--;}};
struct Algebra {
 const Base& B; explicit Algebra(const Base& b):B(b){}
 P add(P p,const P&q)const{p.d=max(p.d,q.d);for(int i=0;i<=q.d;i++)p.a[i]=B.A[p.a[i]][q.a[i]];p.trim();return p;}
 P sub(P p,const P&q)const{p.d=max(p.d,q.d);for(int i=0;i<=q.d;i++)p.a[i]=B.sub(p.a[i],q.a[i]);p.trim();return p;}
 P scale(P p,int c)const{if(!c)return P();for(int i=0;i<=p.d;i++)p.a[i]=B.M[p.a[i]][c];return p;}
 P mul(const P&p,const P&q)const{P t;if(p.d<0||q.d<0)return t;t.d=p.d+q.d;assert(t.d<16);for(int i=0;i<=p.d;i++)if(p.a[i])for(int j=0;j<=q.d;j++)if(q.a[j])t.a[i+j]=B.A[t.a[i+j]][B.M[p.a[i]][q.a[j]]];t.trim();return t;}
 P shift(const P&p)const{P t;if(p.d<0)return t;t.d=p.d+1;for(int i=0;i<=p.d;i++)t.a[i+1]=p.a[i];return t;}
 P rem(P p,const P&q)const{assert(q.d>=0);int inv=B.inv[q.a[q.d]];while(p.d>=q.d){int k=p.d-q.d,c=B.M[p.a[p.d]][inv];for(int j=0;j<=q.d;j++)p.a[j+k]=B.sub(p.a[j+k],B.M[c][q.a[j]]);p.trim();}return p;}
 P gcd(P p,P q)const{while(q.d>=0){P r=rem(p,q);p=q;q=r;}return p.d<0?p:scale(p,B.inv[p.a[p.d]]);}
 P powmod(P a,int n,const P&f)const{P b(1);while(n){if(n&1)b=rem(mul(b,a),f);n>>=1;if(n)a=rem(mul(a,a),f);}return b;}
 P divide_linear(const P&p,int root)const{assert(p.d>=1);P t;t.d=p.d-1;t.a[t.d]=p.a[p.d];for(int i=t.d-1;i>=0;i--)t.a[i]=B.A[p.a[i+1]][B.M[root][t.a[i+1]]];assert(B.A[p.a[0]][B.M[root][t.a[0]]]==0);return t;}
 bool irreducible5(P f)const{assert(f.d==5);f=scale(f,B.inv[f.a[5]]);P x;x.d=1;x.a[1]=1;P xq=powmod(x,B.q,f);if(gcd(sub(xq,x),f).d>0)return false;P xq2=powmod(xq,B.q,f);return gcd(sub(xq2,x),f).d==0;}
};
using Mat=array<array<int,3>,3>;
struct Count {
 Base B; Algebra A; int q; vector<array<int,3>> perms; u64 eligible=0,canonical=0,passed=0,success=0,orbit_sum=0;
 Count(int q):B(q),A(B),q(q){array<int,3>p{0,1,2};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));}
 int sum(array<int,3> a)const{return B.A[B.A[a[0]][a[1]]][a[2]];}
 int minor(int a,int b,int c,int d)const{return B.sub(B.M[a][d],B.M[b][c]);}
 bool rows_ok(const array<int,3>&a,const array<int,3>&b)const{for(int j=0;j<3;j++)for(int k=j+1;k<3;k++)if(!minor(a[j],a[k],b[j],b[k]))return false;return true;}
 int det(const Mat&m)const{int r=0;for(int i=0;i<3;i++){int j=(i+1)%3,k=(i+2)%3;r=B.A[r][B.M[m[0][i]][minor(m[1][j],m[1][k],m[2][j],m[2][k])]];}return r;}
 // Returns the exact projective row/column/transpose orbit size, or zero if not canonical.
 int orbit(const Mat&m)const{u64 key=0;for(auto&r:m)for(int x:r)key=key*q+x;array<u64,72> seen{};int n=0;for(int t=0;t<2;t++)for(auto p:perms)for(auto r:perms){int inv=B.inv[t?m[r[0]][p[0]]:m[p[0]][r[0]]];u64 k=0;for(int i:p)for(int j:r)k=k*q+B.M[inv][t?m[j][i]:m[i][j]];if(k<key)return 0;seen[n++]=k;}sort(seen.begin(),seen.end());return unique(seen.begin(),seen.end())-seen.begin();}
 P quintic(const Mat&m,array<int,3>r,array<int,3>c)const{
  // d_j=e_j+k_j*y; e_j=m0j+m1j*x. D=prod d_j, H_i=sum m_ij*c_j*D/d_j.
  array<P,3> e;array<int,3> k;for(int j=0;j<3;j++){e[j].a[0]=m[0][j];e[j].a[1]=m[1][j];e[j].d=1;k[j]=m[2][j];}
  array<array<P,3>,3> pair;array<P,4>D;array<array<P,3>,2>H;
  for(int j=0;j<3;j++){int l=(j+1)%3,h=(j+2)%3;pair[j][0]=A.mul(e[l],e[h]);pair[j][1]=A.add(A.scale(e[l],k[h]),A.scale(e[h],k[l]));pair[j][2]=P(B.M[k[l]][k[h]]);for(int i=0;i<2;i++)for(int s=0;s<3;s++)H[i][s]=A.add(H[i][s],A.scale(pair[j][s],B.M[m[i][j]][c[j]]));}
  for(int s=0;s<3;s++){D[s]=A.add(D[s],A.mul(pair[0][s],e[0]));D[s+1]=A.add(D[s+1],A.scale(pair[0][s],k[0]));}
  int lead=B.neg[B.M[r[0]][D[3].a[0]]];assert(lead&&D[3].d==0);int il=B.inv[lead];array<P,3> f,g;int ratio=B.M[r[1]][B.inv[r[0]]];
  for(int s=0;s<3;s++){f[s]=A.scale(A.sub(H[0][s],A.scale(D[s],r[0])),il);g[s]=A.sub(A.shift(H[1][s]),A.scale(H[0][s],ratio));}
  // f=y^3+a*y^2+b*y+c0; g=d*y^2+e0*y+f0. Compute norm determinant of g in F(x)[y]/f.
  P a=f[2],b=f[1],c0=f[0],d=g[2],e0=g[1],f0=g[0];P da_e=A.sub(A.mul(d,a),e0);
  array<array<P,3>,3>L;
  L[0][0]=f0;L[1][0]=e0;L[2][0]=d;
  L[0][1]=A.scale(A.mul(d,c0),B.neg[1]);L[1][1]=A.sub(f0,A.mul(d,b));L[2][1]=A.scale(da_e,B.neg[1]);
  L[0][2]=A.mul(c0,da_e);L[1][2]=A.sub(A.mul(b,da_e),A.mul(d,c0));L[2][2]=A.add(A.sub(f0,A.mul(e0,a)),A.mul(d,A.sub(A.mul(a,a),b)));
  P R;for(int i=0;i<3;i++){int j=(i+1)%3,h=(i+2)%3;R=A.add(R,A.mul(L[0][i],A.sub(A.mul(L[1][j],L[2][h]),A.mul(L[1][h],L[2][j]))));}
  assert(R.d==9);set<int> roots;for(int j=0;j<3;j++)for(int h=j+1;h<3;h++){int den=minor(m[1][j],m[1][h],m[2][j],m[2][h]);int num=minor(m[0][h],m[0][j],m[2][h],m[2][j]);int x=B.M[num][B.inv[den]];assert(x);roots.insert(x);R=A.divide_linear(R,x);}assert(roots.size()==3);R=A.divide_linear(R,1);assert(R.d==5);return R;
 }
 void run(){auto begin=chrono::steady_clock::now();vector<array<int,3>>rows;for(int a=1;a<q;a++)for(int b=1;b<q;b++)for(int c=1;c<q;c++){array<int,3>x{a,b,c};if(sum(x))rows.push_back(x);}
  for(auto a:rows)if(a[0]==1){for(auto b:rows)if(rows_ok(a,b))for(auto c:rows)if(rows_ok(a,c)&&rows_ok(b,c)){Mat m{a,b,c};if(!det(m))continue;array<int,3>rs{sum(a),sum(b),sum(c)},cs;for(int j=0;j<3;j++)cs[j]=B.A[B.A[a[j]][b[j]]][c[j]];if(!cs[0]||!cs[1]||!cs[2])continue;eligible++;int o=orbit(m);if(!o)continue;canonical++;orbit_sum+=o;P f=quintic(m,rs,cs);if(A.irreducible5(f)){passed++;success+=o;}}}
  assert(eligible==orbit_sum);assert((success*5)%720==0);cout<<"q="<<q<<" eligible="<<eligible<<" orbit_reps="<<canonical<<" successful_reps="<<passed<<" successful_matrices="<<success<<" normalized_arcs="<<success/144<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
};
int main(int argc,char**argv){for(int i=1;i<argc;i++)Count(stoi(argv[i])).run();}
