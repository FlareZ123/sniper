// Exact layer-specific rank of occupied canonical ternary states.
// g++ -O3 -std=c++17 canonical_rank14.cpp -o canonical_rank14
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using U=uint64_t;
struct Index {
 static constexpr int N=24,R=48,C=48;
 U ways[N+1][C+1][R+1]={};
 U total[R+1]={},pw[N+1]={};
 int n;
 explicit Index(int n_):n(n_){
  assert(n>=1&&n<=N); pw[0]=1;for(int i=1;i<=n;++i)pw[i]=3*pw[i-1];
  // ways[m][c][r]: occupied m-digit continuation from carry c,
  // total r occurrences, and final digit nonzero if m>0.
  for(int c=0;c<=C;++c)ways[0][c][0]=1;
  for(int m=1;m<=n;++m)for(int c=0;c<=C;++c)for(int r=0;r<=2*m;++r)
   for(int a=0;a<=2;++a){int z=c+a-1;if(z<0||z>C||r<a||(m==1&&a==0))continue;
    ways[m][c][r]+=ways[m-1][z][r-a];}
  for(int r=0;r<=2*n;++r)for(int m=0;m<=n;++m)total[r]+=ways[m][0][r];
 }
 U rank(U x,int r)const {
  assert(x<pw[n]); int d[N],m=0;U y=x;int sum=0;while(y){d[m]=y%3;sum+=d[m++];y/=3;}assert(sum==r);
  U k=0;for(int j=0;j<m;++j)k+=ways[j][0][r];
  int c=0,left=r;for(int j=0;j<m;++j){int a=d[j];for(int b=0;b<a;++b){int z=c+b-1;if(z<0||left<b||(j==m-1&&b==0))continue;k+=ways[m-j-1][z][left-b];}
   assert(c+a>=1);c+=a-1;left-=a;}
  assert(left==0&&k<total[r]);return k;
 }
 U unrank(U k,int r)const {
  assert(r>=0&&r<=2*n&&k<total[r]);int m=0;while(k>=ways[m][0][r]){k-=ways[m][0][r];++m;assert(m<=n);}
  int c=0,left=r;U x=0;for(int j=0;j<m;++j){bool found=false;for(int a=0;a<=2;++a){int z=c+a-1;if(z<0||left<a||(j==m-1&&a==0))continue;
    U w=ways[m-j-1][z][left-a];if(k>=w){k-=w;continue;}x+=pw[j]*a;c=z;left-=a;found=true;break;}assert(found);}
  assert(left==0&&k==0);return x;
 }
 bool canonical(U x,int&r)const{r=0;int c=0;while(x){int a=x%3;x/=3;r+=a;c+=a-1;if(c<0)return false;}return true;}
};
int main(){Index small(10);U tested=0;std::vector<std::vector<bool>> seen(21);for(int r=0;r<=20;++r)seen[r].resize(small.total[r]);
 for(U x=0;x<small.pw[10];++x){int r;if(!small.canonical(x,r))continue;U i=small.rank(x,r);assert(!seen[r][i]);seen[r][i]=true;assert(small.unrank(i,r)==x);++tested;}
 for(int r=0;r<=20;++r)for(bool b:seen[r])assert(b);
 Index big(24);U peak=0;int at=0;std::mt19937_64 gen(141224);U random=0;
 for(int r=0;r<=48;++r){if(big.total[r]>peak){peak=big.total[r];at=r;}for(int i=0;i<4096;++i){U k=gen()%big.total[r],x=big.unrank(k,r);assert(big.rank(x,r)==k);++random;}}
 assert(peak==8234447672ULL&&peak<(1ULL<<33));assert(479001600ULL<(1ULL<<29));
 std::cout<<"canonical n<=10 exhaustive="<<tested<<" n24 randomized roundtrips="<<random<<" peak="<<peak<<" remaining="<<at<<" state_bits=33 count_bits=29 PASS\n";
}
