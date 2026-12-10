// Second independent relation-plane screen: G1(A,C) and G4 with singleton A or C.
// Works even when the four-dimensional quotient maps noninjectively to the actual V.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using Vec=vector<int>;using Mat=vector<Vec>;using U=uint64_t;
int m(int x){x%=5;return x<0?x+5:x;}int iv(int x){static int a[]={0,1,3,2,4};assert(x);return a[x];}
struct Sys {int n,rank=0;bool ok=true;Mat p;Sys(int n):n(n),p(n){}void add(Vec a,int b){if(!ok)return;assert(a.size()==(size_t)n);for(int &x:a)x=m(x);a.push_back(m(b));for(int j=0;j<n;j++)if(a[j]){if(p[j].empty()){int c=iv(a[j]);for(int k=j;k<=n;k++)a[k]=m(a[k]*c);p[j]=move(a);rank++;return;}int c=a[j];for(int k=j;k<=n;k++)a[k]=m(a[k]-c*p[j][k]);}if(a[n])ok=false;}};
int ell(int d,int k){return k!=0&&k!=d;}int idx(int d,int s){if(!s)return 0;for(int i=1;i<4;i++)if(i!=d)return i;abort();}
int ti[4][4][4],pi[4][4];
Vec coeff(const Vec&a,const Vec&b,const Vec&c,int n){Vec z(n);for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)z[ti[i][j][k]]+=a[i]*b[j]*c[k];return z;}
Vec decode(int x){Vec a(4);for(int&i:a){i=x%5;x/=5;}return a;}
Mat embed(const Mat&X,const Mat&P){Mat A(4,Vec(4));for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<3;k++)A[i][j]=m(A[i][j]+X[i][k]*P[k][j]);return A;}
Sys second(const Mat&A,const Mat&C){Sys s(44);for(const auto*R:{&A,&C})for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)s.add(coeff((*R)[i],(*R)[j],(*R)[k],44),1);
 for(int side=0;side<2&&s.ok;side++){const Mat&X=side?C:A,&Y=side?A:C;for(int d=1;d<4&&s.ok;d++)for(int t=0;t<2&&s.ok;t++)for(int k=0;k<4&&s.ok;k++){int i=idx(d,t),j=idx(d,1^t^ell(d,k));Vec z=coeff(X[i],X[i^d],Y[k],44);int a=pi[j][j^d];for(int v=0;v<4;v++)z[20+4*a+v]=Y[k^d][v];s.add(z,1);}}
 return s;}
int main(int argc,char**argv){assert(argc==4);int p=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)pi[i][j]=pi[j][i]=p++;p=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)for(int k=j;k<4;k++){array<int,3>a={i,j,k};do{ti[a[0]][a[1]][a[2]]=p;}while(next_permutation(a.begin(),a.end()));p++;}
 ifstream in(argv[1]);assert(in);vector<array<Mat,2>>types;int a;while(in>>a){array<Mat,2>X={Mat(4,Vec(3)),Mat(4,Vec(3))};X[0][0][0]=a;for(int h=0;h<2;h++)for(int i=0;i<4;i++)for(int j=0;j<3;j++)if(h||i||j)in>>X[h][i][j];assert(in);types.push_back(X);}
 ifstream f(argv[2]);assert(f);ofstream out(argv[3]);assert(out);int id,x,y,z,r;U all=0,passed=0,asz=0,atz=0;map<pair<int,int>,U> dims;
 while(f>>id>>x>>y>>z>>r){all++;Mat A=types[id][0];for(auto&v:A)v.push_back(0);Mat C=embed(types[id][1],{decode(x),decode(y),decode(z)});Sys s=second(A,C);if(s.ok){passed++;dims[{40-r,44-s.rank}]++;out<<id<<" "<<x<<" "<<y<<" "<<z<<" "<<r<<" "<<s.rank<<"\n";U v=1;for(int i=0;i<40-r;i++)v*=5;asz+=v;v=1;for(int i=0;i<44-s.rank;i++)v*=5;atz+=v;}}
 cout<<"systems "<<all<<" passed "<<passed<<" Z assignments "<<asz<<" second assignments "<<atz<<"\n";for(auto[k,v]:dims)cout<<k.first<<","<<k.second<<": "<<v<<"\n";
}
