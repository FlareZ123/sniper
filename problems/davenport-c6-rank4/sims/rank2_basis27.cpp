// Exact F5 exclusion of rank-(2,4,3)/(2,4,4) via inverse equations.
// Input from rank2_basis27.py. Every surviving affine system is contradicted
// by linearizing degree-two monomials of its free parameters.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using Vec=vector<int>;using Mat=vector<Vec>;using I=uint64_t;
int m(int x){x%=5;return x<0?x+5:x;} int inv(int x){static int a[]={0,1,3,2,4};assert(x);return a[x];}
int dot(const Vec&a,const Vec&b){assert(a.size()==b.size());int t=0;for(int i=0;i<(int)a.size();i++)t+=a[i]*b[i];return m(t);}
struct Sys{
 int n;Mat piv;bool ok=true;int rank=0;
 Sys(int n):n(n),piv(n){}
 void add(Vec a,int b){if(!ok)return;assert((int)a.size()==n);for(int&i:a)i=m(i);a.push_back(m(b));for(int j=0;j<n;j++)if(a[j]){if(piv[j].empty()){int c=inv(a[j]);for(int k=j;k<=n;k++)a[k]=m(a[k]*c);piv[j]=move(a);rank++;return;}int c=a[j];for(int k=j;k<=n;k++)a[k]=m(a[k]-c*piv[j][k]);}if(a[n])ok=false;}
 pair<Vec,Mat> solutions()const{assert(ok);Vec x(n);Mat U;for(int j=n-1;j>=0;j--)if(!piv[j].empty()){int t=piv[j][n];for(int k=j+1;k<n;k++)t-=piv[j][k]*x[k];x[j]=m(t);}for(int j=0;j<n;j++)if(piv[j].empty()){Vec u(n);u[j]=1;for(int k=n-1;k>=0;k--)if(!piv[k].empty()){int t=0;for(int l=k+1;l<n;l++)t-=piv[k][l]*u[l];u[k]=m(t);}U.push_back(u);}return {x,U};}
};
int ell(int d,int i){return i!=0&&i!=d;}
int idx(int d,int s){if(!s)return 0;for(int i=1;i<4;i++)if(i!=d)return i;abort();}
int pi[4][4];
struct Counts{I cross=0,lin=0;};Counts co[5];
// Lift degree <=2 monomials of affine parameters to independent unknowns.
// A contradiction here is a degree-two Nullstellensatz certificate.
map<pair<int,int>,I> quadcounts; map<int,I> residual;
struct Quad {
 int d,n; Sys q; vector<vector<int>> idx;
 Quad(int d):d(d),n(d+d*(d+1)/2),q(n),idx(d,vector<int>(d)){int k=d;for(int i=0;i<d;i++)for(int j=i;j<d;j++)idx[i][j]=idx[j][i]=k++;}
 void product(Vec &row,int &b,const Vec&x,const Mat&U,int i,int j,int c=1){b-=c*x[i]*x[j];for(int a=0;a<d;a++){row[a]+=c*(x[i]*U[a][j]+x[j]*U[a][i]);for(int h=0;h<d;h++)row[idx[a][h]]+=c*U[a][i]*U[h][j];}}
};
bool quadratic(int r,const Sys&s,const array<Mat,2>&K){auto [x,U]=s.solutions();int d=U.size();Quad a(d);
 if(r==4){for(int i=0;i<4;i++)for(int j=0;j<4;j++){Vec row(a.n);int b=(i==j);for(int k=0;k<4;k++)a.product(row,b,x,U,4*i+k,16+4*k+j);a.q.add(row,b);}}
 else {for(int h=0;h<2;h++)for(int i=0;i<4;i++)for(int j=0;j<3;j++){Vec row(a.n);int b=K[h][i][j];for(int k=0;k<4;k++)a.product(row,b,x,U,10*h+pi[i][k],20+3*k+j);a.q.add(row,b);}}
 quadcounts[{r,d}]++;if(a.q.ok)residual[r]++;return a.q.ok;
}
// Rank-three embedding P=RX into a hyperplane, with X invertible and Y=X^{-1}.
// This restores linear inverse constraints M R = K Y.
struct HCounts{I lines=0,lin=0,quad=0;map<int,I>d;}; HCounts hc;
void hyperplanes(const Sys&s,const array<Mat,2>&K){
 // Unique normal n, first nonzero 1. R basis with free coordinates; X=P[free,:].
 for(int code=1;code<625;code++) {Vec n(4);int v=code;for(int &x:n){x=v%5;v/=5;}int j=0;while(!n[j])j++;if(n[j]!=1)continue;hc.lines++;
  vector<int> free;Mat R(4,Vec(3));for(int i=0;i<4;i++)if(i!=j){int k=free.size();free.push_back(i);R[i][k]=1;R[j][k]=m(-n[i]);}
  // 20 symmetric M coefficients, 9 X, 9 Y, total 38. Substitute P=RX in s.
  Sys t(38);for(auto&row:s.piv)if(!row.empty()){Vec z(38);for(int i=0;i<20;i++)z[i]=row[i];for(int i=0;i<4;i++)for(int k=0;k<3;k++)for(int h=0;h<3;h++)z[20+3*h+k]+=row[20+3*i+k]*R[i][h];t.add(z,row[32]);}
  for(int a=0;a<2;a++)for(int i=0;i<4;i++)for(int k=0;k<3;k++){Vec z(38);for(int h=0;h<4;h++)z[10*a+pi[i][h]]+=R[h][k];for(int h=0;h<3;h++)z[29+3*h+k]-=K[a][i][h];t.add(z,0);}
  if(!t.ok)continue;hc.lin++;auto [x,U]=t.solutions();hc.d[U.size()]++;Quad a(U.size());for(int i=0;i<3;i++)for(int k=0;k<3;k++){Vec row(a.n);int b=(i==k);for(int h=0;h<3;h++)a.product(row,b,x,U,20+3*i+h,29+3*h+k);a.q.add(row,b);}
  if(!a.q.ok)continue;hc.quad++;
  cerr<<"unresolved hyperplane inverse equations\n";abort();
 }
}
void run(int r,const Mat&A,const Mat&C,const array<Mat,2>&K){auto &ct=co[r];ct.cross++;Sys s(32);
 // For r=4 unknown P(16),Q(16). For r=3 unknown symmetric M(20), P(12).
 auto Mcoeff=[&](int a,int i,int j){Vec z(32);if(r==4){for(int k=0;k<4;k++)z[16+4*k+j]=K[a][i][k];}else z[10*a+pi[i][j]]=1;return z;};
 auto Ncoeff=[&](int a,const Vec&u,const Vec&v){Vec z(32);Vec kv;for(auto&row:K[a])kv.push_back(dot(row,v));int off=r==4?0:20;for(int i=0;i<4;i++)for(int j=0;j<r;j++)z[off+r*i+j]=kv[i]*u[j];return z;};
 Mat E(r,Vec(r));for(int i=0;i<r;i++)E[i][i]=1;for(int a=0;a<2;a++){
  if(r==4)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){auto z=Mcoeff(a,i,j),w=Mcoeff(a,j,i);for(int k=0;k<32;k++)z[k]-=w[k];s.add(z,0);}
  for(int i=0;i<r;i++)for(int j=i+1;j<r;j++){auto z=Ncoeff(a,E[i],E[j]),w=Ncoeff(a,E[j],E[i]);for(int k=0;k<32;k++)z[k]-=w[k];s.add(z,0);}
 }
 for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){int i=idx(d,t),j=idx(d,1^t^ell(d,k));Vec z(32);for(int a=0;a<2;a++){auto u=Mcoeff(a,i,i^d),v=Ncoeff(a,C[j],C[j^d]);for(int l=0;l<32;l++)z[l]+=A[k][a]*u[l]+A[k^d][a]*v[l];}s.add(z,1);}
 if(!s.ok)return;ct.lin++;if(r==3){hyperplanes(s,K);return;}if(quadratic(r,s,K)){cerr<<"unresolved full inverse equations\n";abort();}
}
int main(int argc,char**argv){int k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)pi[i][j]=pi[j][i]=k++;
 assert(argc==2);ifstream in(argv[1]);assert(in);int r;while(in>>r){assert(r==3||r==4);Mat A(4,Vec(2)),C(4,Vec(r));array<Mat,2>K={Mat(4,Vec(r)),Mat(4,Vec(r))};for(auto*D:{&A,&C,&K[0],&K[1]})for(auto&v:*D)for(int&x:v){in>>x;assert(in&&0<=x&&x<5);}run(r,A,C,K);}
 for(int r:{3,4})cout<<"rank "<<r<<": cross="<<co[r].cross<<" linear="<<co[r].lin<<"\n";
 for(auto [k,v]:quadcounts)cout<<"quad "<<k.first<<" "<<k.second<<": "<<v<<"\n";
 for(auto [k,v]:residual)cout<<"quad residual "<<k<<": "<<v<<"\n";
 cout<<"hyperplanes "<<hc.lines<<" linear "<<hc.lin<<" quadratic residual "<<hc.quad<<"\n";for(auto[k,v]:hc.d)cout<<"hyper dim "<<k<<": "<<v<<"\n";
 assert(co[3].cross==820&&co[4].cross==18285&&co[3].lin==719&&co[4].lin==1282&&hc.lines==112164&&hc.lin==6022&&hc.quad==0&&residual.empty());
}
