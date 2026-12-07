#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
int a,b,da,db; // degree-3 counts each side
int dr[16],dc[16],remc[16],R[16];
vector<int> masks[16];
U nodes=0, leaves=0, twin_pass=0, link_pass=0, torsion=0;
int bit(int x,int j){return (x>>(b-1-j))&1;}
int pop(int x){return __builtin_popcount((unsigned)x);}
bool linkok(const vector<int>& nei, const vector<int>& other){
 int d=nei.size(); if(d<3||d>4)return false;
 int mat[4][4]={};
 for(int x=0;x<d;x++)for(int y=x+1;y<d;y++)mat[x][y]=mat[y][x]=pop(other[nei[x]]&other[nei[y]])>=2;
 if(d==3)return mat[0][1]&&mat[0][2]&&mat[1][2];
 for(int j=1;j<4;j++)for(int k=1;k<4;k++)if(j!=k){int l=6-j-k;if(mat[0][j]&&mat[j][k]&&mat[k][l]&&mat[l][0])return true;}
 return false;
}
int rank2(const vector<array<int,4>>& sq){U piv[64]={};int rank=0;for(auto q:sq){U x=0;for(int e:q)x^=1ull<<e;while(x){int i=63-__builtin_clzll(x);if(piv[i])x^=piv[i];else{piv[i]=x;rank++;break;}}}return rank;}
int rankQ(const vector<array<int,4>>& sq,int e){
 vector<vector<long long>> M(e,vector<long long>(sq.size()));
 for(size_t j=0;j<sq.size();j++)for(int k=0;k<4;k++)M[sq[j][k]][j]=k%2?-1:1;
 long long prev=1;int row=0;
 for(size_t col=0;col<sq.size()&&row<e;col++){
  int p=row;while(p<e&&M[p][col]==0)p++;if(p==e)continue;
  swap(M[p],M[row]);long long pivot=M[row][col];
  for(int i=row+1;i<e;i++){
   for(size_t j=col+1;j<sq.size();j++){
    __int128 num=(__int128)pivot*M[i][j]-(__int128)M[i][col]*M[row][j];
    assert(num%prev==0);__int128 value=num/prev;assert(value>=-((__int128)1<<62)&&value<((__int128)1<<62));M[i][j]=(long long)value;
   }M[i][col]=0;
  }prev=pivot;row++;
 }
 return row;
}
int rank3(const vector<array<int,4>>& sq,int e){
 array<array<unsigned char,64>,64> piv{};bool used[64]={};int rank=0;
 for(auto q:sq){array<unsigned char,64>x{};for(int j=0;j<4;j++)x[q[j]]=j%2?2:1;for(int i=0;i<e;i++)if(x[i]){if(!used[i]){if(x[i]==2)for(int j=i;j<e;j++)x[j]=x[j]?3-x[j]:0;piv[i]=x;used[i]=1;rank++;break;}int c=3-x[i];for(int j=i;j<e;j++)x[j]=(x[j]+c*piv[i][j])%3;}}
 return rank;
}
void check(){
 leaves++;
 // Minimal graph is connected and has no neighborhood containment.
 vector<int> C(b),rv(R,R+a);for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(bit(R[i],j))C[j]|=1<<i;
 for(int i=0;i<b;i++)for(int j=0;j<i;j++)if((C[i]&C[j])==C[i]||(C[i]&C[j])==C[j])return;
 twin_pass++;
 bool links=true;
 for(int i=0;i<a;i++){vector<int> n;for(int j=0;j<b;j++)if(bit(R[i],j))n.push_back(j);if(!linkok(n,C))links=false;}
 for(int j=0;j<b;j++){vector<int> n;for(int i=0;i<a;i++)if(C[j]>>i&1)n.push_back(i);if(!linkok(n,rv))links=false;}
 if(links)link_pass++;
 int ei[16][16],e=0;for(int i=0;i<a;i++)for(int j=0;j<b;j++)if(bit(R[i],j))ei[i][j]=e++;
 if(e>64){cerr<<"edge overflow\n";exit(2);}vector<array<int,4>> sq;
 for(int i=0;i<a;i++)for(int k=0;k<i;k++){int c=R[i]&R[k];if(pop(c)<2)continue;for(int j=0;j<b;j++)if(bit(c,j))for(int l=0;l<j;l++)if(bit(c,l))sq.push_back({ei[i][j],ei[k][j],ei[k][l],ei[i][l]});}
 int r2=rank2(sq),r3=rank3(sq,e),rq=rankQ(sq,e);assert(r3==rq);if(rq!=r2){torsion++;cout<<"WITNESS a="<<a<<" b="<<b<<" da="<<da<<" db="<<db<<" r2="<<r2<<" r3="<<r3<<" rows";for(int i=0;i<a;i++)cout<<" "<<R[i];cout<<endl;}
}
void rec(int i,int same){
 nodes++;
 if(i==a){check();return;}
 int cap=(i&&dr[i]==dr[i-1])?R[i-1]-1:((1<<b)-1); // strict by twins
 int force1=0,force0=0;for(int j=0;j<b;j++){if(remc[j]==a-i)force1|=1<<(b-1-j);if(remc[j]==0)force0|=1<<(b-1-j);}
 for(int m:masks[dr[i]]){
  if(m>cap || (m&force0) || (m&force1)!=force1)continue;
  // if adjacent columns have same target degree and equal prefix, their new bits are sorted.
  bool ok=true;for(int j=0;j<b-1;j++)if((same>>j&1)&&!bit(m,j)&&bit(m,j+1)){ok=false;break;}if(!ok)continue;
  for(int k=0;k<i;k++)if((m&R[k])==m||(m&R[k])==R[k]){ok=false;break;}if(!ok)continue;
  R[i]=m;int newsame=same;for(int j=0;j<b;j++)remc[j]-=bit(m,j);
  for(int j=0;j<b-1;j++)if(bit(m,j)!=bit(m,j+1))newsame&=~(1<<j);
  rec(i+1,newsame);
  for(int j=0;j<b;j++)remc[j]+=bit(m,j);
 }
}
int main(int argc,char**argv){if(argc!=5){cerr<<"a b da db\n";return 1;}a=atoi(argv[1]);b=atoi(argv[2]);da=atoi(argv[3]);db=atoi(argv[4]);assert(a<=16&&b<=16&&4*a-da==4*b-db);for(int i=0;i<a;i++)dr[i]=i<a-da?4:3;for(int j=0;j<b;j++)dc[j]=remc[j]=j<b-db?4:3;
 for(int m=0;m<(1<<b);m++)if(pop(m)==3||pop(m)==4)masks[pop(m)].push_back(m);
 int same=0;for(int j=0;j<b-1;j++)if(dc[j]==dc[j+1])same|=1<<j;
 auto t=chrono::steady_clock::now();rec(0,same);cerr<<"DONE "<<a<<" "<<b<<" "<<da<<" "<<db<<" nodes="<<nodes<<" leaves="<<leaves<<" no_col_containment="<<twin_pass<<" link_pass="<<link_pass<<" torsion="<<torsion<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;
}
