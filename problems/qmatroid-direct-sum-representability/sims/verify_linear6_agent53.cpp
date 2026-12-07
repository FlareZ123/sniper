// Literal independent verifier for odd-degree mixed-rank q-matroid witnesses.
#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using K=array<int,13>; using P=array<K,2>;
struct F {int q,p=2,e=0;vector<int> f;vector<vector<int>> a,b,m;vector<int> inv;
 F(int q_,vector<int> f_):q(q_),f(f_){while(q%p)p++;for(int x=q;x>1;x/=p){assert(x%p==0);e++;}assert((int)f.size()==e);a=b=m=vector<vector<int>>(q,vector<int>(q));inv.resize(q);for(int x=0;x<q;x++)for(int y=0;y<q;y++){vector<int>u(e),v(e),w(2*e-1);int i=x,j=y;for(int k=0;k<e;k++){u[k]=i%p;i/=p;v[k]=j%p;j/=p;}for(int k=e-1;k>=0;k--){a[x][y]=p*a[x][y]+(u[k]+v[k])%p;b[x][y]=p*b[x][y]+(u[k]+p-v[k])%p;}for(int k=0;k<e;k++)for(int l=0;l<e;l++)w[k+l]=(w[k+l]+u[k]*v[l])%p;for(int k=2*e-2;k>=e;k--)for(int l=0;l<e;l++)w[k-e+l]=(w[k-e+l]+(p-w[k])*f[l])%p;for(int k=e-1;k>=0;k--)m[x][y]=p*m[x][y]+w[k];if(m[x][y]==1)inv[x]=y;}for(int x=1;x<q;x++)assert(inv[x]);}
};
struct Field {F Fq;K f;int T,N;K one{1},X{0,1};
 Field(int q,vector<int>g,int t,int n,K f_):Fq(q,g),f(f_),T(t),N(n){auto &h=Fq;for(int x=0;x<q;x++)assert(h.a[h.b[h.m[x][x]][h.m[T][x]]][N]);K z=X;for(int k=0;k<13;k++)z=pow(z,q);assert(z==X);for(int x=0;x<q;x++){int y=1;for(int k=12;k>=0;k--)y=h.a[h.m[x][y]][f[k]];assert(y);}}
 K add(K a,const K&b){for(int i=0;i<13;i++)a[i]=Fq.a[a[i]][b[i]];return a;}
 K sub(K a,const K&b){for(int i=0;i<13;i++)a[i]=Fq.b[a[i]][b[i]];return a;}
 K sm(K a,int b){for(int&i:a)i=Fq.m[i][b];return a;}
 K shift(K a){int hi=a[12];for(int i=12;i>0;i--)a[i]=a[i-1];a[0]=0;return sub(a,sm(f,hi));}
 K mul(K a,const K&b){K s{};for(int i=12;i>=0;i--)s=add(shift(s),sm(a,b[i]));return s;}
 K pow(K a,int n){K s=one;while(n){if(n%2)s=mul(s,a);a=mul(a,a);n/=2;}return s;}
 P om(P z){return {sm(z[1],Fq.b[0][N]),add(z[0],sm(z[1],T))};}
 K det(P a,P b){return sub(mul(a[0],b[1]),mul(a[1],b[0]));}
 bool independent(vector<K> rows){int r=0;for(int j=0;j<13&&r<(int)rows.size();j++){int k=r;while(k<(int)rows.size()&&!rows[k][j])k++;if(k==(int)rows.size())continue;swap(rows[k],rows[r]);rows[r]=sm(rows[r],Fq.inv[rows[r][j]]);for(k=r+1;k<(int)rows.size();k++)if(rows[k][j])rows[k]=sub(rows[k],sm(rows[r],rows[k][j]));r++;}return r==(int)rows.size();}
 void check(P a,P b){int q=Fq.q;P g[6]={{one,K{}},om({one,K{}}),a,om(a),b,om(b)};K d[6][6];for(int i=0;i<6;i++)for(int j=0;j<6;j++)d[i][j]=det(g[i],g[j]);uint64_t count=0;for(int j=0;j<3;j++){uint64_t limit=1;for(int k=2*j+2;k<6;k++)limit*=q;for(uint64_t t=0;t<limit;t++){int c[6]={};c[2*j]=1;uint64_t z=t;for(int i=2*j+2;i<6;i++){c[i]=z%q;z/=q;}vector<K> rows;for(int i=0;i<6;i++)if(i!=2*j){K u{};for(int k=0;k<6;k++)u=add(u,sm(d[k][i],c[k]));rows.push_back(u);rows.push_back(shift(u));}assert(independent(rows));count++;}}assert(count==uint64_t(q)*q*q*q+q*q+1);cout<<"PASS q="<<q<<" directions="<<count<<endl;}
};
int main(){
 Field(9,{1,0},0,4,K{4,0,0,0,6,2,0,0,0,0,0,0,0}).check(P{K{8,4,4,5,2,1,1,5,0,5,8,2,4},K{7,0,4,5,3,6,6,1,2,1,1,8,7}},P{K{0,0,5,4,0,4,2,0,2,7,3,4,2},K{5,3,1,3,7,8,1,2,0,1,6,0,0}});
 Field(11,{0},0,1,K{10,0,10,0,0,1,0,0,0,8,0,2,0}).check(P{K{2,9,8,4,8,2,4,9,5,8,0,7,4},K{0,5,4,5,2,0,2,4,0,9,10,7,4}},P{K{3,1,9,7,0,6,6,1,6,10,9,10,8},K{1,2,7,9,5,5,4,3,3,7,9,3,10}});
 Field(13,{0},0,2,K{11,0,0,0,0,0,0,8,0,0,0,0,8}).check(P{K{6,7,11,8,7,0,5,1,6,0,4,0,7},K{6,7,6,10,5,5,3,4,1,4,2,11,10}},P{K{11,6,12,11,12,9,10,7,11,3,5,9,11},K{5,9,10,5,4,4,6,8,7,8,7,10,2}});
 Field(16,{1,1,0,0},1,8,K{9,0,0,0,0,0,0,15,0,8,0,9,0}).check(P{K{1,1,7,8,9,0,4,15,0,10,13,13,4},K{14,7,4,15,3,13,12,9,3,0,2,14,1}},P{K{3,10,3,13,0,15,1,1,2,15,9,3,0},K{1,13,3,3,5,1,11,15,7,12,13,15,7}});
 Field(17,{0},0,3,K{5,0,7,0,0,8,0,0,0,0,0,2,15}).check(P{K{4,9,9,9,15,14,13,1,8,2,6,15,13},K{14,15,0,1,2,9,6,15,14,16,5,12,12}},P{K{16,7,2,16,5,1,11,4,5,3,9,5,11},K{11,15,12,2,1,16,7,0,0,14,3,0,3}});
 Field(19,{0},0,1,K{5,0,0,0,0,0,0,5,0,0,0,0,16}).check(P{K{14,1,4,7,0,8,6,16,11,0,9,18,6},K{0,2,11,11,18,17,5,4,12,13,4,1,2}},P{K{9,9,15,9,1,12,10,13,6,12,7,6,6},K{15,15,10,15,7,8,15,11,1,18,16,15,8}});
 Field(23,{0},0,1,K{8,17,0,0,17,0,0,0,0,0,0,0,0}).check(P{K{8,4,14,11,3,3,3,2,16,16,0,14,19},K{0,12,1,14,17,2,20,0,17,16,6,5,16}},P{K{4,15,18,11,20,9,12,8,11,21,3,18,18},K{12,16,3,15,13,18,1,14,17,14,14,18,16}});
 Field(25,{2,0},0,5,K{20,0,0,0,10,0,0,0,0,1,0,0,11}).check(P{K{22,20,23,22,4,19,3,18,15,8,2,1,2},K{11,5,8,3,16,11,15,19,6,24,7,16,6}},P{K{24,11,6,19,10,13,23,17,0,6,11,3,5},K{15,4,24,4,4,21,10,12,24,4,10,17,7}});
}
