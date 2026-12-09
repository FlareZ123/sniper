// Exhaustive modular certificate for a 48-column integer matrix of rank 5.
// g++ -O3 -std=c++17 matroid_rank5_agent37.cpp -o check && ./check
// Use --matrix to print the integer matrix (5 rows, 48 columns).
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
constexpr ll p=1000000007;
constexpr int ids[16]={0,1,2,3,4,5,6,8,9,10,12,16,17,18,20,24};
// Bases in the coordinates qX,qY,qZ,F,G, with t=0,...,4.
constexpr int base[16][2][5]={
 {{0,0,0,1,0},{0,0,0,0,1}},{{0,0,0,24,0},{1,0,0,-50,24}},
 {{-2,-2,-2,60,-60},{1,1,1,-33,27}},{{1,0,0,-26,24},{1,1,1,-27,33}},
 {{-4,-8,-16,180,-360},{1,2,4,-44,92}},{{4,0,0,-152,96},{4,8,16,-184,352}},
 {{1,1,1,-39,21},{1,2,4,-48,84}},{{-6,-18,-54,420,-1260},{1,3,9,-71,207}},
 {{9,0,0,-378,216},{9,27,81,-621,1917}},{{4,4,4,-144,96},{4,12,36,-272,864}},
 {{1,2,4,-40,100},{1,3,9,-65,225}},{{-8,-32,-128,840,-3360},{1,4,16,-102,432}},
 {{16,0,0,-704,384},{16,64,256,-1728,6528}},{{9,9,9,-315,225},{9,36,144,-990,3600}},
 {{4,8,16,-168,384},{4,16,64,-456,1536}},{{1,3,9,-77,189},{1,4,16,-126,336}}
};
ll M[48][5],A[48][5];
uint64_t state=42;
uint64_t rng(){ uint64_t z=(state+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
bool adj(int i,int j){int k=__builtin_popcount(unsigned(ids[i]^ids[j]));return k==1||k==4;}
vector<unsigned> squares;
int list[5]; unsigned long long tested[6]={},indep[6]={};
bool expect(int n){
 int c[16]={};unsigned s=0;
 for(int j=0;j<n;j++){int i=list[j]/3;if(++c[i]>2)return false;s|=1u<<i;}
 if(n>=4)for(int i=0;i<16;i++)if(c[i]==2)for(int j=i+1;j<16;j++)if(c[j]==2&&adj(i,j))return false;
 if(n==5)for(unsigned q:squares)if(!(s&~q))return false;
 return true;
}
ll mod(ll z){z%=p;return z<0?z+p:z;}
int matrix_rank(int n){ll R[5][5];for(int i=0;i<n;i++)for(int j=0;j<5;j++)R[i][j]=A[list[i]][j];int k=0;
 for(int j=0;j<5&&k<n;j++){int i=k;while(i<n&&!R[i][j])i++;if(i==n)continue;for(int z=j;z<5;z++)swap(R[i][z],R[k][z]);
 for(i=k+1;i<n;i++){ll b=R[i][j],a=R[k][j];if(!b)continue;for(int z=j+1;z<5;z++)R[i][z]=mod(a*R[i][z]-b*R[k][z]);R[i][j]=0;}k++;}return k;}
void go(int n,int start){if(n){bool e=expect(n),actual=matrix_rank(n)==n;tested[n]++;indep[n]+=actual;if(e!=actual){cerr<<"mismatch at";for(int i=0;i<n;i++)cerr<<' '<<list[i];cerr<<'\n';exit(1);}}
 if(n==5)return;for(int i=start;i<48;i++){list[n]=i;go(n+1,i+1);}}
int main(int argc,char** argv){for(int i=0;i<16;i++)for(int j=i+1;j<16;j++)if(!adj(i,j)){unsigned q=(1u<<i)|(1u<<j);for(int k=0;k<16;k++)if(adj(i,k)&&adj(j,k))q|=1u<<k;assert(__builtin_popcount(q)==4);squares.push_back(q);}sort(squares.begin(),squares.end());squares.erase(unique(squares.begin(),squares.end()),squares.end());assert(squares.size()==40);
 for(int i=0;i<48;i++){ll a=rng()%p,b=rng()%p;for(int j=0;j<5;j++){M[i][j]=a*base[i/3][0][j]+b*base[i/3][1][j];A[i][j]=mod(M[i][j]);}}
 if(argc==2&&string(argv[1])=="--matrix"){for(int j=0;j<5;j++){for(int i=0;i<48;i++)cout<<M[i][j]<<(i==47?'\n':' ');}return 0;}
 go(0,0);for(int k=1;k<=5;k++)cout<<k<<"-sets "<<tested[k]<<", independent "<<indep[k]<<'\n';cout<<"PASS all subsets of size at most 5\n";
}
