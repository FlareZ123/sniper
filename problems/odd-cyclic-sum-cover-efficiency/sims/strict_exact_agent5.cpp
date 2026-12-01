#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint64_t;using namespace std;
int N=55,K=12;U ALL;int A[64];U im[64][64][64],future[64];bool unit[64][64];U suffix[64];uint64_t nodes[64]={},tested=0,rejected=0;bool found=false;int third=-1,fourth=-1;
U bit(int x){return U(1)<<x;}
U rot(U s,int x){if(!x)return s;return ((s<<x)|(s>>(N-x)))&ALL;}
U neg(U s){U t=0;while(s){int i=countr_zero(s);s&=s-1;t|=bit(i?N-i:0);}return t;}
bool canonical(U s,int p){
 // A is sorted and contains 0,1. Any smaller affine image must contain 0,1.
 for(int i=0;i<p;i++)for(int j=0;j<p;j++)if(i!=j&&unit[A[i]][A[j]]){
  if(A[i]==0&&A[j]==1)continue;
  const U* b=im[A[i]][A[j]];
  for(int x=2;x<N;x++){bool a=bool(s&bit(x)),z=bool(s&b[x]);if(a!=z){if(z)return false;break;}}
 }
 return true;
}
void print(int p){found=true;cout<<"FOUND";for(int i=0;i<p;i++)cout<<" "<<A[i];cout<<"\n";}
void dfs(U s,U sums,int p,int last){
 if(found)return;nodes[p]++;
 int rem=K-p,miss=N-popcount(sums);
 if(miss>rem*p+rem*(rem-1)/2)return;
 if(rem==0){tested++;if(sums==ALL)print(p);return;}
 U R=suffix[last+1];if(popcount(R)<rem)return;
 // Check possibility from all still available elements.
 U poss=sums|future[last+1];for(int i=0;i<p;i++)poss|=rot(R,A[i]);if(poss!=ALL)return;
 if(rem==1){U T=R,missing=ALL^sums,ns=neg(s);while(missing&&T){int r=countr_zero(missing);missing&=missing-1;T&=rot(ns,r);}tested++;if(T){A[p]=countr_zero(T);print(p+1);}return;}
 if(rem==2){ // Test both remaining choices directly, no need to test their canonicality.
  for(int x=last+1;x<N-1;x++){U c=sums|rot(s,x);if(N-popcount(c)>p+1)continue;U missing=ALL^c,ns=neg(s|bit(x)),T=suffix[x+1];while(missing&&T){int r=countr_zero(missing);missing&=missing-1;T&=rot(ns,r);}tested++;if(T){A[p]=x;A[p+1]=countr_zero(T);print(p+2);return;}}
  return;
 }
 for(int x=last+1;x<=N-rem;x++){
  if(p==2&&third>=0&&x!=third)continue;if(p==3&&fourth>=0&&x!=fourth)continue;
  U ss=s|bit(x),cs=sums|rot(s,x);int np=p+1;
  if(N-popcount(cs)>(K-np)*np+(K-np)*(K-np-1)/2)continue;
  A[p]=x;if(!canonical(ss,np)){rejected++;continue;}
  dfs(ss,cs,np,x);if(found)return;
 }
}
int main(int argc,char**argv){if(argc>1)N=atoi(argv[1]);if(argc>2)K=atoi(argv[2]);if(argc>3)third=atoi(argv[3]);if(argc>4)fourth=atoi(argv[4]);if(N>=64||K<3)return 2;ALL=bit(N)-1;
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){int d=(j-i+N)%N;unit[i][j]=(gcd(d,N)==1);for(int t=0;t<N;t++)im[i][j][t]=bit((i+d*t)%N);}
 for(int a=N-1;a>=0;a--){suffix[a]=suffix[a+1]|bit(a);future[a]=future[a+1]|rot(suffix[a+1],a);}
 A[0]=0;A[1]=1;dfs(3,bit(1),2,1);cout<<"n="<<N<<" k="<<K<<" third="<<third<<" fourth="<<fourth<<" found="<<found<<" nodes:";for(int p=2;p<=K;p++)cout<<" "<<nodes[p];cout<<" rejected="<<rejected<<" tested="<<tested<<"\n";
 return 0;}
