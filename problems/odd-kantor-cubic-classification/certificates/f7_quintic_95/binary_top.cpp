#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using T = array<int,12>;
int mod(int x){ x%=7;return x<0?x+7:x; }
int invs[7]={0,1,4,5,2,3,6};
int binom[6][6]={{1},{1,1},{1,2,1},{1,3,3,1},{1,4,6,4,1},{1,5,10,10,5,1}};
int pp[7][6];
bool sq(int x){return x==1||x==2||x==4;}
// all possible leading depressed (a,b) values from exact scalar templates.
bool topab(int a,int b){
 if(!b)return true;
 if(!a)return b==1||b==2||b==5||b==6;
 if(sq(a))return b==2||b==5;
 return b==1||b==6;
}
bool direction(int H,int B,int C,int D,int E){
 if(mod(H*E+B*D-3*C*C))return false;
 if(H){int I=invs[H],b=B*I%7,c=C*I%7;int a=mod(c+b*b),v=mod(D*I+5*b*c+b*b*b);return topab(a,v);}
 if(B){int l=C*invs[B]%7;return D==mod(3*B*l*l) && (mod(E-4*B*l*l*l)==mod(B*B*B*B)||mod(E-4*B*l*l*l)==mod(-B*B*B*B));}
 return C==0&&D==0;
}
array<int,5> evaldir(const T& t,int s){array<int,5> v={};if(s==7){for(int j=0;j<5;j++)v[j]=t[11-j];return v;}
 for(int j=0;j<5;j++){int a=0;for(int i=j;i<6;i++)a+=(t[i]+s*t[6+i])*binom[i][j]*pp[s][i-j];v[j]=a%7;}return v;}
bool check(const T& t,int s){auto a=evaldir(t,s);return direction(a[0],a[1],a[2],a[3],a[4]);}
int main(int argc,char**argv){for(int s=0;s<7;s++){pp[s][0]=1;for(int i=1;i<6;i++)pp[s][i]=pp[s][i-1]*s%7;}
 ofstream out(argc>1?argv[1]:"binary_top7.txt");long long tested=0,survived=0;map<int,int> zeroH;
 // A nonzero binary contraction can be normalized by a basis with H(e1)=1 and B_1(e1,e2)=0.
 for(int a=0;a<7;a++)for(int b=0;b<7;b++)if(topab(a,b))for(int e=0;e<7;e++){
  T t={1,0,a,b,3*a*a%7,e,0,0,0,0,0,0};
  for(int n=0;n<117649;n++){int z=n;for(int j=6;j<12;j++){t[j]=z%7;z/=7;}tested++;
   if(!check(t,7)||!check(t,1)||!check(t,2)||!check(t,3)||!check(t,4)||!check(t,5)||!check(t,6))continue;
   survived++;int zeros=0;for(int s=0;s<=7;s++)zeros+=evaldir(t,s)[0]==0;zeroH[zeros]++;
   for(int i=0;i<12;i++)out<<t[i]<<(i==11?'\n':' ');
  }
 }
 assert(tested==18941489&&survived==145);
 cerr<<"tested "<<tested<<" survived "<<survived<<"\n";for(auto [z,c]:zeroH)cerr<<"H zeros "<<z<<" : "<<c<<"\n";
}
