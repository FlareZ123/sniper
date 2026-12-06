#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;
using Profile=array<int,11>;
const int r=39, p=11, m=78;
int mod(int x,int q){x%=q; return x<0?x+q:x;}
bool canonical(const Profile& b){for(int u=2;u<p;u++){Profile a{};for(int x=0;x<p;x++)a[x*u%p]=b[x];if(a<b)return false;}return true;}
bool exact(const Profile& b){array<array<I,p>,r+1> f{};f[0][0]=1;int n=0;for(int x=0;x<p;x++)for(int i=0;i<7+(x==0);i++){int s=i<b[x]?-1:1;n++;for(int k=min(r,n);k>0;k--)for(int y=0;y<p;y++)f[k][y]+=s*f[k-1][mod(y-x,p)];}return all_of(f[r].begin(),f[r].end(),[](I a){return a==0;});}
int v2(int a){assert(a>0);int v=0;while(!(a&1)){v++;a>>=1;}return v;}
// All input entries in 0..7, rhs last column; exact solvability over Z/8.
bool solve8(vector<vector<int>> A,int cols){int rows=A.size();int k=0;for(;k<rows&&k<cols;k++){
 int best=3, bi=-1,bj=-1;
 for(int i=k;i<rows;i++)for(int j=k;j<cols;j++)if(A[i][j]&&v2(A[i][j])<best){best=v2(A[i][j]);bi=i;bj=j;}
 if(bi<0)break;
 swap(A[k],A[bi]);for(auto& row:A)swap(row[k],row[bj]);
 int d=1<<best, unit=A[k][k]/d; // odd units square to 1 mod8
 for(int j=k;j<=cols;j++)A[k][j]=mod(unit*A[k][j],8);
 assert(A[k][k]==d);
 for(int i=k+1;i<rows;i++){
  assert(A[i][k]%d==0);int t=A[i][k]/d;
  for(int j=k;j<=cols;j++)A[i][j]=mod(A[i][j]-t*A[k][j],8);
 }
 // Clear pivot row by column operations; below pivot its column is zero.
 for(int j=k+1;j<cols;j++){assert(A[k][j]%d==0);A[k][j]=0;}
 if(A[k][cols]%d)return false;
 }
 for(int i=k;i<rows;i++)if(A[i][cols])return false;
 return true;
}
bool lift(const Profile& b){
 // C22 label is ordinary CRT: label z has C11 coordinate z mod11 and parity z mod2.
 array<int,22> n{};for(int z=0;z<22;z++){int x=z%11;n[z]=(z%2)?b[x]:7+(x==0)-b[x];}
 array<array<int,22>,r+1> f{};f[0][0]=1;int used=0;
 for(int z=0;z<22;z++)for(int a=0;a<n[z];a++){used++;for(int k=min(r,used);k>0;k--)for(int y=0;y<22;y++)f[k][y]=(f[k][y]+f[k-1][mod(y-z,22)])%16;}
 vector<int> occ;for(int z=0;z<22;z++)if(n[z])occ.push_back(z);
 int c=occ.size();vector<vector<int>> A(22,vector<int>(c+1));
 array<int,22> rhs{};for(int y=0;y<22;y++)rhs[y]=(y%2)?0:8;
 for(int j=0;j<c;j++){int z=occ[j];array<array<int,22>,r> e{};e[0][0]=1;
  for(int k=1;k<r;k++)for(int y=0;y<22;y++)e[k][y]=mod(f[k][y]-e[k-1][mod(y-z,22)],16);
  for(int y=0;y<22;y++){int d=e[r-1][mod(y-z,22)];A[y][j]=d%8;rhs[y]=mod(rhs[y]-d*(z%2)*n[z],16);}
 }
 for(int y=0;y<22;y++){if(rhs[y]&1)return false;A[y][c]=rhs[y]/2;}
 return solve8(A,c);
}
struct Stats{int raw=0,canonical=0,compatible=0;};
void rec(int x,int left,Profile& b,Stats& st){
 if(x==6){if(left)return;st.raw++;if(!canonical(b))return;st.canonical++;assert(exact(b));if(lift(b)){st.compatible++;for(int a:b)cout<<a<<' ';cout<<'\n';}return;}
 for(int a=0;a<8&&2*a<=left;a++){b[x]=b[p-x]=a;rec(x+1,left-2*a,b,st);}
}
int main(){for(int B:{15,31}){Stats st;Profile b{};for(int b0=1;b0<=7;b0+=2){b[0]=b0;rec(1,B-b0,b,st);}cerr<<B<<" raw "<<st.raw<<" canonical "<<st.canonical<<" compatible "<<st.compatible<<'\n';assert(st.raw==(B==15?736:7456));assert(st.canonical==(B==15?148:1492));assert(st.compatible==(B==15?92:750));}}
