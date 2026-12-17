#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <numeric>
using namespace std;
using Z=__uint128_t;
Z pow5[50],pow4[50],Q,D;
const long long Mprice[4]={6710888,25365771,62708212,109645834};
const long long Dprice[7]={17315804,12649326,8754683,5501101,2785781,838862,1};
long long nProfiles=0,nPatterns=0;
Z minSlack;
string show(Z z) {
 if(!z) return "0";
 string s;while(z){s+=char('0'+z%10);z/=10;}reverse(s.begin(),s.end());return s;
}
Z cost(const vector<int> &deg,const vector<unsigned> &adj){
 int m=deg.size();
 unsigned full=(1<<m)-1;
 Z area=0;
 for(unsigned seed=1;seed<=full;seed++){
  int k=__builtin_popcount(seed),r=m-k;
  if(r==0) continue;
  Z sum=0,prodBad=1,prodGood=1;
  for(int i=0;i<m;i++) if(!(seed&(1u<<i))){
   int inside=__builtin_popcount(adj[i]&seed);
   int ext=deg[i]-2-__builtin_popcount(adj[i]);
   assert(ext>=1&&ext<=11);
   Z b=0;
   if(k==1){
    if(inside==0) b=pow4[ext]*pow5[11-ext];
   } else{
    if(inside==0) b=(pow4[ext]+ext*pow4[ext-1])*pow5[11-ext];
    else if(inside==1) b=pow4[ext]*pow5[11-ext];
   }
   assert(b<=Q);
   sum+=b;prodBad*=b;prodGood*=Q-b;
  }
  Z repair;
  if(k==1) repair=pow5[44]-prodGood*pow5[11*(4-r)];
  else{
   repair=sum*pow5[33];
   if(r>2) repair-=(r-2)*prodBad*pow5[11*(4-r)];
  }
  area+=repair*pow4[m-k]*pow5[5-m];
 }
 return area;
}
void check(const vector<int>& deg){
 int m=deg.size();
 ++nProfiles;
 vector<pair<int,int>> edges;
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)edges.emplace_back(i,j);
 Z dual=Mprice[m-2];
 for(int d:deg) dual+=Dprice[d-7];
 dual*=pow5[37];
 Z empty=cost(deg,vector<unsigned>(m,0));
 for(unsigned mask=0;mask<(1u<<edges.size());mask++){
  vector<unsigned> adj(m,0);
  for(unsigned e=0;e<edges.size();e++) if(mask&(1u<<e)){
   auto [i,j]=edges[e];adj[i]|=1u<<j;adj[j]|=1u<<i;
  }
  Z actual=cost(deg,adj);
  assert(actual<=empty); // stronger diagnostic, not used in bound
  assert(actual<dual);
  minSlack=min(minSlack,dual-actual);
  ++nPatterns;
 }
}
void recurse(int m,int d,vector<int>& current){
 if((int)current.size()==m){check(current);return;}
 for(int dd=d;dd<=13;dd++) {current.push_back(dd);recurse(m,dd,current);current.pop_back();}
}
int main(){
 pow5[0]=pow4[0]=1;
 for(int i=1;i<50;i++){pow5[i]=5*pow5[i-1];pow4[i]=4*pow4[i-1];}
 Q=pow5[11];D=pow5[49];
 minSlack=D;
 for(int m=2;m<=5;m++){vector<int> profile;recurse(m,7,profile);}
 // fixed baseline 24/5 plus half sum_m(2t^m + mp t^(m-1))
 // plus high tail sum_{d=14}^30 (t^(d+1)+dp t^d)
 // plus half sum M_price plus sum D_price, denominator 2*5^49.
 Z total=48*pow5[48];
 for(int m=2;m<=5;m++) total+=(2*pow4[m]+m*pow4[m-1])*pow5[49-m];
 for(int d=14;d<=30;d++) total+=2*(pow4[d+1]+d*pow4[d])*pow5[48-d];
 long long dual=accumulate(begin(Mprice),end(Mprice),0LL)+2*accumulate(begin(Dprice),end(Dprice),0LL);
 total+=(Z)dual*pow5[37];
 assert(total<18*D);
 cout<<"PASS profiles "<<nProfiles<<" induced graphs "<<nPatterns<<" min slack numerator "<<show(minSlack)<<"/"<<show(D)<<"\n";
 cout<<"Upper gamma_2/M "<<show(total)<<"/"<<show(2*D)<<" (margin "<<(double)(18*D-total)/(double)(2*D)<<")\n";
}
