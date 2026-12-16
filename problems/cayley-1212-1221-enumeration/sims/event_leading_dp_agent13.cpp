#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
const int K=10;
int bitpos[K+1][K][K],tot[K+1];
struct Table { unordered_map<U,U> t; };
Table memo[K+1][K]; U calls=0;
int del(int x,int b){return (x&((1<<b)-1))|((x>>(b+1))<<b);}
U delmask(int n,U masks,int b){U out=0;for(int a=0;a<n;a++)if(a!=b)for(int c=a+1;c<n;c++)if(c!=b&&(masks&(U(1)<<bitpos[n][a][c])))out|=U(1)<<bitpos[n-1][a-(a>b)][c-(c>b)];return out;}
U solve(int n,int op,U masks,int hits,int r){
 if(n==1)return r==0;
 if(r==0&&(hits&((1<<(n-1))-1))!=(1<<(n-1))-1)return 0; // every remaining nonroot needs witness
 assert(op&(1<<(n-1)));assert(!(hits&(1<<(n-1))));
 U key=masks|(U(op^ (1<<(n-1)))<<tot[n])|(U(hits)<<(tot[n]+n-1));
 auto &t=memo[n][r].t;auto it=t.find(key);if(it!=t.end())return it->second;
 calls++;U ans=0;
 auto add=[&](U x){if(x>numeric_limits<U>::max()-ans){cerr<<"count overflow\n";exit(2);}ans+=x;};
 for(int b=0;b<n;b++){
  int bb=1<<b,smaller=op&((1<<b)-1);U mark=0;bool ok=true;
  for(int a=0;a<b;a++)if(smaller&(1<<a)){U bit=U(1)<<bitpos[n][a][b];if(masks&bit){ok=false;break;}mark|=bit;}
  if(!ok)continue;
  U mm=masks|mark;
  if(!(op&bb)){assert(b<n-1);add(solve(n,op|bb,mm,hits,r));}
  else{
    if(b<n-1&&(hits&bb))add(solve(n-1,del(op,b),delmask(n,mm,b),del(hits,b),r));
    if(r&&smaller)add(solve(n,op,mm,hits|smaller,r-1));
  }
 }
 t.emplace(key,ans);return ans;
}
int main(int argc,char**argv){int maxk=argc>1?atoi(argv[1]):8;assert(maxk<=K);for(int n=1;n<=K;n++){int t=0;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)bitpos[n][a][b]=t++;tot[n]=t;assert(t+2*(n-1)<=64);}cout<<"1 A=1\n";for(int k=2;k<=maxk;k++){calls=0;U A=solve(k,1<<(k-1),0,0,k-1);cout<<k<<" A="<<A<<" new states="<<calls<<endl;}cout<<"PASS"<<endl;std::_Exit(0);}
