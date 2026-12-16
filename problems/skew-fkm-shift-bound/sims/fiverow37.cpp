// Exact finite budget checker for five-block ribbon certificates.
// g++ -O3 -std=c++17 fiverow37.cpp -lgmpxx -lgmp -o fiverow37
#include <gmpxx.h>
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using Z=mpz_class;
using A=std::array<int,5>;
const int NMAX=140;
Z fact[NMAX],choose[NMAX][NMAX];
int pop(int s){return __builtin_popcount((unsigned)s);}
Z B[16][16];
Z M[16],Pm[16],F[5][16];
std::vector<int> X,Y,T;
void init(){fact[0]=1;for(int n=0;n<NMAX;n++){if(n)fact[n]=fact[n-1]*n;choose[n][0]=choose[n][n]=1;for(int k=1;k<n;k++)choose[n][k]=choose[n-1][k-1]+choose[n-1][k];}for(int s=0;s<16;s++){if(pop(s)==1)X.push_back(s);if(pop(s)==2)Y.push_back(s);if(pop(s)==3)T.push_back(s);}}
struct CP{Z c[5];};
CP cost(Z m,int d,int p){CP a{};a.c[0]=m;assert(m>=0);if(!m)return a;if(!d){return a;}if(d==1){a.c[1]=(m+p-1)/p;return a;}if(d==2){Z q=m/(p*p);unsigned r=mpz_fdiv_ui(m.get_mpz_t(),p*p);a.c[1]=q*(2*p);a.c[2]=q;if(r){int x=1;while(x*x<(int)r)++x;int y=r/x,v=r%x;if(y){a.c[1]+=x+y;a.c[2]+=1;}if(v){a.c[1]+=v+1;a.c[2]+=1;}}return a;}
 assert(d==3);Z q=m/(p*p*p);unsigned r=mpz_fdiv_ui(m.get_mpz_t(),p*p*p);a.c[1]=q*(3*p*p);a.c[2]=q*(3*p);a.c[3]=q;if(r){int x=1;while(x*x*x<(int)r)++x;int z=r/(x*x),v=r%(x*x);if(z){a.c[1]+=x*x+2*x*z;a.c[2]+=2*x+z;a.c[3]+=1;}CP b=cost(Z(v),2,p);a.c[1]+=b.c[0]+b.c[1];a.c[2]+=b.c[1]+b.c[2];a.c[3]+=b.c[2];}return a;}
void lift(int r,int c,const CP& cp){for(int i=0;i<=4-r;i++)F[r+i][c]-=cp.c[i];}
void liftD(int r,int d,int c,const CP& cp){for(int i=0;i<=4-r;i++){F[r+i][d]-=cp.c[i]*B[d][c];F[r+i][c]+=cp.c[i];}}
void lift(int r,int c,const Z& m,int p){lift(r,c,cost(m,4-r,p));}
void liftD(int r,int d,int c,const Z& m,int p){liftD(r,d,c,cost(m,4-r,p));}
void prepare(const A& a,int p){
 for(int s=0;s<16;s++){
   for(int r=0;r<5;r++)F[r][s]=0;
   int m=0,k=0,rp=p,rn=p+5;M[s]=1;Pm[s]=1;int cf[5]={1,0,0,0,0};int l=0;
   for(int i=0;i<5;i++){m+=a[i];k++;if(i==4||(s&(1<<i))){
      M[s]*=choose[rn][m+k];Pm[s]*=choose[rp][m];rn-=m+k;rp-=m;
      for(int j=1;j<k;j++){for(int z=l+1;z>=1;z--)cf[z]=j*cf[z]-cf[z-1];cf[0]*=j;l++;}
      m=k=0;
   }}
   for(int j=0;j<=l;j++)F[pop(s)+j][s]=M[s]*cf[j];
 }
 for(int d=0;d<16;d++)for(int c=d;;c=(c-1)&d){if(c!=d)mpz_divexact(B[d][c].get_mpz_t(),Pm[d].get_mpz_t(),Pm[c].get_mpz_t());else B[d][c]=1;if(!c)break;}
}
Z minz(const Z&a,const Z&b){return a<b?a:b;}
int budget(const A&a,int p){
 if(p<5)return 99;prepare(a,p);
 CP base{};base.c[0]=24;base.c[1]=50;base.c[2]=35;base.c[3]=10;base.c[4]=1;lift(0,0,base);
 for(int i=0;i<4;i++){int c=X[i];bool out=i==0||i==3;CP d{};d.c[0]=out?30:20;d.c[1]=out?31:24;d.c[2]=out?10:9;d.c[3]=1;
   if(F[1][c]<d.c[0]*B[c][0])return 1;liftD(1,c,0,d);Z m=F[1][c];lift(1,c,m,p);}
 assert(F[1][0]==0);
 for(int c:X){Z m=-F[2][c];assert(m>=0);Z q=m/3;unsigned r=mpz_fdiv_ui(m.get_mpz_t(),3);for(int d:Y)if((c&d)==c){Z k=q+(r>0);if(r)--r;if(F[2][d]<k*B[d][c])return 2;liftD(2,d,c,k,p);}}
 for(int d:Y){if(F[2][d]<0)return 21;Z m=F[2][d];lift(2,d,m,p);} {Z m=F[2][0];if(m<0)return 21;lift(2,0,m,p);}
 for(int c:X)if(F[3][c]<0)return 31;
 if(F[3][0]<0){Z m=-F[3][0];int d=0;Z best=-1;for(int c:X){Z q=F[3][c]/B[c][0];if(q>best){best=q;d=c;}}if(best<m)return 32;liftD(3,d,0,m,p);}
 for(int c:Y){Z m=-F[3][c];assert(m>=0);Z q=m/2;unsigned r=mpz_fdiv_ui(m.get_mpz_t(),2);for(int d:T)if((c&d)==c){Z k=q+(r>0);if(r)--r;if(F[3][d]<k*B[d][c])return 3;liftD(3,d,c,k,p);}}
 for(int d:T){if(F[3][d]<0)return 33;Z m=F[3][d];lift(3,d,m,p);}for(int d:X){if(F[3][d]<0)return 33;Z m=F[3][d];lift(3,d,m,p);} {Z m=F[3][0];if(m<0)return 33;lift(3,0,m,p);}
 for(int c:Y){int miss=15^c;int i=__builtin_ctz((unsigned)miss);int j=31-__builtin_clz((unsigned)miss);if(j-i<2)continue;int zi=15^(1<<i),zj=15^(1<<j);Z bi=B[15][zi],bj=B[15][zj];
   Z m=minz(F[4][c],minz(-F[4][zi]/bj,-F[4][zj]/bi));if(m<0)return 41;
   F[4][15]-=m*bi*bj;F[4][zi]+=m*bj;F[4][zj]+=m*bi;F[4][c]-=m;
 }
 for(int c:T){if(F[4][c]>0)return 42;Z m=-F[4][c];if(F[4][15]<m*B[15][c])return 4;liftD(4,15,c,m,p);}
 // Fixed disjoint assignment for triple-merge supplies, then greedy backup.
 for(int c:X){if(F[4][c]>=0)continue;int d=(c&3)?3:12;Z m=minz(-F[4][c],F[4][d]/B[d][c]);if(m<0)return 43;liftD(4,d,c,m,p);
    if(F[4][c]<0){for(int z:Y)if((z&c)==c){int miss=15^z,i=__builtin_ctz((unsigned)miss),j=31-__builtin_clz((unsigned)miss);if(j-i!=1)continue;Z k=minz(-F[4][c],F[4][z]/B[z][c]);if(k<0)return 43;liftD(4,z,c,k,p);}if(F[4][c]<0)return 43;}}
 if(F[4][0]<0){for(int d=1;d<16;d++){Z m=minz(-F[4][0],F[4][d]/B[d][0]);if(m<0)return 44;liftD(4,d,0,m,p);if(!F[4][0])break;}if(F[4][0]<0)return 44;}
 for(int d=0;d<16;d++){if(F[4][d]<0)return 45;}
 return 0;
}
int main(int argc,char**argv){init();int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):63;assert(lo>=0&&hi+5<NMAX);bool positive=argc>3?atoi(argv[3]):1;std::ofstream fail(argc>4?argv[4]:"fivefail.txt");uint64_t total=0,bad=0;int x=positive?1:0;for(int p=lo;p<=hi;p++){uint64_t n=0,k=0;for(int a=x;a<=p-4*x;a++)for(int b=x;b<=p-a-3*x;b++)for(int c=x;c<=p-a-b-2*x;c++)for(int d=x;d<=p-a-b-c-x;d++){int e=p-a-b-c-d;if(!positive&&a&&b&&c&&d&&e)continue;A v{a,b,c,d,e};int z=budget(v,p);n++;if(z){k++;fail<<p<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<e<<" "<<z<<"\n";}}total+=n;bad+=k;std::cout<<p<<" cases="<<n<<" fallback="<<k<<" cumulative="<<total<<"\n"<<std::flush;}std::cout<<"TOTAL "<<total<<" fallback "<<bad<<"\n";}
