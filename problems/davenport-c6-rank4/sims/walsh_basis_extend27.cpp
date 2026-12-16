// Independent physical-coordinate replay of every surviving Walsh basis pair.
// Project T out of G1(A,B) and G4(A/B singleton) before enumerating contractions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using Vec=vector<int>;using Mat=vector<Vec>;using U=uint64_t;
int m(int x){x%=5;return x<0?x+5:x;}int iv(int x){static int a[]={0,1,3,2,4};assert(x);return a[x];}
struct Sys {int n,rank=0;bool ok=true;Mat p;Sys(int n):n(n),p(n){}void add(Vec a,int b){if(!ok)return;assert(a.size()==(size_t)n);for(int &x:a)x=m(x);a.push_back(m(b));for(int j=0;j<n;j++)if(a[j]){if(p[j].empty()){int c=iv(a[j]);for(int k=j;k<=n;k++)a[k]=m(a[k]*c);p[j]=move(a);rank++;return;}int c=a[j];for(int k=j;k<=n;k++)a[k]=m(a[k]-c*p[j][k]);}if(a[n])ok=false;}
 pair<Vec,Mat> solutions()const{assert(ok);Vec x(n);Mat U;for(int j=n-1;j>=0;j--)if(!p[j].empty()){int t=p[j][n];for(int k=j+1;k<n;k++)t-=p[j][k]*x[k];x[j]=m(t);}for(int j=n-1;j>=0;j--)if(p[j].empty()){Vec u(n);u[j]=1;for(int k=n-1;k>=0;k--)if(!p[k].empty()){int t=0;for(int l=k+1;l<n;l++)t-=p[k][l]*u[l];u[k]=m(t);}U.push_back(u);}return {x,U};}
};
void each(Vec x,const Mat&U,const function<void(const Vec&)>&f,int j=0){if(j==(int)U.size()){f(x);return;}for(int k=0;k<5;k++){each(x,U,f,j+1);for(int i=0;i<(int)x.size();i++)x[i]=m(x[i]+U[j][i]);}}
int ell(int d,int k){return k!=0&&k!=d;}int idx(int d,int s){if(!s)return 0;for(int i=1;i<4;i++)if(i!=d)return i;abort();}int chi(int i,int j){return __builtin_parity(i&j)?-1:1;}
int ti[4][4][4],pi[4][4];
Vec coeff(const Vec&a,const Vec&b,const Vec&c,int n=20){Vec z(n);for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)z[ti[i][j][k]]+=a[i]*b[j]*c[k];return z;}
Vec decode(int x){Vec a(4);for(int&i:a){i=x%5;x/=5;}return a;}
Mat phys(const Mat&P){Mat A(4,Vec(4));for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)A[i][j]=m(A[i][j]+chi(i,k)*P[k][j]);return A;}
Vec bil(const Vec&x,const Vec&y,int k){Vec z(40);for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int h=0;h<4;h++)z[10*h+pi[i][j]]+=chi(k,h)*x[i]*y[j];return z;}
void addto(Vec&a,const Vec&b){for(int i=0;i<(int)a.size();i++)a[i]+=b[i];}
Sys first(const Mat&A,const Mat&B){Sys s(40);for(int i=0;i<4;i++)for(int j=0;j<4;j++)s.add(bil(A[i],B[j],i^j),1);
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){Vec z(40);for(int h=0;h<4;h++)addto(z,bil(A[h],B[j^h],k^h));s.add(z,2);}
 for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){int i=idx(d,t),j=idx(d,1^t^ell(d,k));auto z=bil(A[i],A[i^d],k);addto(z,bil(B[j],B[j^d],k^d));s.add(z,1);}return s;}
// All T-only rows are in the same order as the C-pair bilinear terms.
struct Pair {int i=0,j=0;Vec y;};
struct Projection{Mat dep;vector<Pair> terms;};
Projection projectT(const Mat&A,const Mat&B){Mat R;vector<Pair> terms;
 for(auto*D:{&A,&B})for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)for(int c=b+1;c<4;c++){R.push_back(coeff((*D)[a],(*D)[b],(*D)[c]));terms.push_back({});}
 for(int side=0;side<2;side++){const Mat&Y=side?B:A,&Z=side?A:B;for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){int i=idx(d,t),j=idx(d,1^t^ell(d,k));R.push_back(coeff(Z[j],Z[j^d],Y[k^d]));terms.push_back({i,i^d,Y[k]});}}
 assert(R.size()==56); // Echelon on T coefficients, carrying exact row-combination vectors.
 Mat p(20);Mat D;for(int r=0;r<56;r++){Vec x=R[r];for(int&i:x)i=m(i);x.resize(76);x[20+r]=1;bool placed=false;for(int j=0;j<20;j++)if(x[j]){if(p[j].empty()){int c=iv(x[j]);for(int k=j;k<76;k++)x[k]=m(x[k]*c);p[j]=x;placed=true;break;}int c=x[j];for(int k=j;k<76;k++)x[k]=m(x[k]-c*p[j][k]);}if(!placed)D.emplace_back(x.begin()+20,x.end());}return {D,terms};}
using W=uint32_t;struct F{W a,b,c;};
F add5(F x,F y){W s=x.a^y.a,t=x.a&y.a,u=x.b^y.b,v=x.b&y.b,w=u^t,k=v|(u&t);W j=x.c^y.c,l=j^k,h=(x.c&y.c)|(j&k);W ge=h|(l&(w|s)),bor=ge&~s;return {s^ge,w^bor,l^ge^(bor&~w)};}
F times(F x,int n){F r{};for(int i=0;i<n;i++)r=add5(r,x);return r;}
int at(F x,int i){return ((x.a>>i)&1)+2*((x.b>>i)&1)+4*((x.c>>i)&1);}
F pack(const Vec&v){F x{};for(int i=0;i<(int)v.size();i++){int n=m(v[i]);x.a|=(W)(n&1)<<i;x.b|=(W)((n>>1)&1)<<i;x.c|=(W)((n>>2)&1)<<i;}return x;}
using Rows=vector<F>;
Rows rowsC(const Vec&z,const Projection&P,bool constant){Rows R;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int v=0;v<4;v++){Vec row(17);for(int w=0;w<4;w++){row[4*j+w]=z[10*i+pi[v][w]];row[4*i+w]=-z[10*j+pi[v][w]];}R.push_back(pack(row));}
 Mat X(56,Vec(16));for(int t=8;t<56;t++){auto&e=P.terms[t];Vec w(4);for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int h=0;h<4;h++)w[i]+=chi(e.i,h)*z[10*h+pi[i][j]]*e.y[j];for(int h=0;h<4;h++)for(int i=0;i<4;i++)X[t][4*h+i]=m(chi(e.j,h)*w[i]);}
 for(auto&d:P.dep){Vec row(17);for(int t=0;t<56;t++){if(constant)row[16]+=d[t];for(int i=0;i<16;i++)row[i]+=d[t]*X[t][i];}R.push_back(pack(row));}return R;}
struct Sys16{F p[16][5];W used=0;int rank=0;
 bool add(F r){for(;;){W z=(r.a|r.b|r.c)&65535U;if(!z)return at(r,16)==0;int j=__builtin_ctz(z),v=at(r,j);if(!(used>>j&1)){F f=times(r,iv(v));p[j][4]=f;p[j][3]=add5(f,f);p[j][2]=add5(p[j][3],f);p[j][1]=add5(p[j][2],f);used|=1U<<j;rank++;return true;}r=add5(r,p[j][v]);}}
 Sys unpack()const{Sys s(16);for(int j=0;j<16;j++)if(used>>j&1){Vec a(17);for(int i=0;i<17;i++)a[i]=at(p[j][4],i);s.p[j]=a;s.rank++;}return s;}
};
void enumrows(Rows r,const vector<Rows>&B,int j,int end,vector<Rows>&out){if(j==end){out.push_back(r);return;}for(int i=0;i<5;i++){enumrows(r,B,j+1,end,out);for(int k=0;k<(int)r.size();k++)r[k]=add5(r[k],B[j][k]);}}
struct Count{U systems=0,identical=0,assignments=0,syms=0,linear=0,allzero=0,C=0,nonzero=0,exact=0;map<int,U> dims;};
bool exact(const Mat&A,const Mat&B,const Mat&C){Sys s(20);const Mat*rows[]={&A,&B,&C};for(auto*X:rows)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)s.add(coeff((*X)[i],(*X)[j],(*X)[k]),1);
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)s.add(coeff(A[i],B[j],C[i^j]),1);
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){Vec z(20);for(int i=0;i<4;i++)addto(z,coeff(A[i],B[j^i],C[k^i]));s.add(z,2);}
 for(int y=0;y<3;y++)for(int d=1;d<4;d++)for(int t=0;t<2;t++)for(int k=0;k<4;k++){auto&Y=*rows[y];auto&X=*rows[(y+1)%3];auto&Z=*rows[(y+2)%3];int i=idx(d,t),j=idx(d,1^t^ell(d,k));auto z=coeff(X[i],X[i^d],Y[k]);addto(z,coeff(Z[j],Z[j^d],Y[k^d]));s.add(z,1);}return s.ok;}
void run(const Mat&A,const Mat&B,int expected,Count&ct){ct.systems++;Sys s=first(A,B);assert(s.ok&&s.rank==expected);if(A==B){ct.identical++;return;}auto [z,U]=s.solutions();int d=U.size();ct.dims[d]++;
 Projection P=projectT(A,B);Rows base=rowsC(z,P,true),zero(base.size());vector<Rows> R;for(auto&v:U)R.push_back(rowsC(v,P,false));vector<Rows>L,RR;enumrows(base,R,0,d/2,L);enumrows(zero,R,d/2,d,RR);for(auto&l:L)for(auto&r:RR){ct.assignments++;Sys16 q;for(int k=0;k<24&&q.rank<16;k++)assert(q.add(add5(l[k],r[k])));if(q.rank==16){ct.allzero++;continue;}ct.syms++;bool ok=true;for(int k=24;k<(int)l.size()&&ok;k++)ok=q.add(add5(l[k],r[k]));if(!ok)continue;ct.linear++;auto [x,W]=q.unpack().solutions();if(W.empty()&&none_of(x.begin(),x.end(),[](int a){return a!=0;})){ct.allzero++;continue;}
 each(x,W,[&](const Vec&v){ct.C++;Mat H(4,Vec(4));for(int i=0;i<4;i++)for(int j=0;j<4;j++)H[i][j]=v[4*i+j];Mat C=phys(H);for(auto&row:C)if(none_of(row.begin(),row.end(),[](int a){return a!=0;}))return;ct.nonzero++;if(exact(A,B,C)){ct.exact++;cerr<<"SURVIVOR\n";for(auto&row:B){for(int a:row)cerr<<a;cerr<<" ";}cerr<<"\n";for(auto&row:C){for(int a:row)cerr<<a;cerr<<" ";}cerr<<"\n";abort();}});}}
int main(int argc,char**argv){assert(argc==2);int p=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)pi[i][j]=pi[j][i]=p++;p=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++){array<int,3>a={i,j,k};do{ti[a[0]][a[1]][a[2]]=p;}while(next_permutation(a.begin(),a.end()));p++;}
 ifstream f(argv[1]);assert(f);int w,x,y,z,r;Count ct;Mat A=phys({decode(1),decode(5),decode(25),decode(125)});
 while(f>>w>>x>>y>>z>>r){Mat B=phys({decode(w),decode(x),decode(y),decode(z)});run(A,B,r,ct);}
 cout<<"systems "<<ct.systems<<" identical "<<ct.identical<<" assignments "<<ct.assignments<<" sym "<<ct.syms<<" linear "<<ct.linear<<" allzero "<<ct.allzero<<" C "<<ct.C<<" nonzero "<<ct.nonzero<<" exact "<<ct.exact<<"\n";for(auto[k,v]:ct.dims)cout<<"dim "<<k<<" "<<v<<"\n";
}
