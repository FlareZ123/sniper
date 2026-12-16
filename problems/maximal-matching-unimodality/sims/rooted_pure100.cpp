#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdlib>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using I=unsigned long long;
struct T{int n,m,u,q;};
using P=vector<array<I,3>>;
P mul(const P& p,const T&t){
 P q(p.size()+1);
 for(int c=0;c<(int)p.size();c++)for(int j=0;j<3;j++){
  I v=p[c][j];q[c][j]+=t.m*v;q[c+1][j]+=t.q*v;
  if(j<2)q[c][j+1]+=t.u*v;
 }
 return q;
}
struct Census {
 vector<T> ts;int limit;long long profiles=0,comparisons=0,valleys=0;
 void check(P const&p,int cost){
  profiles++;int k=p.size()-1;
  for(int a=1;a<=min(k-2,limit-cost);a++){
   if(p[a][1]==0||p[a][2]<=p[a][1])continue;
   comparisons++;
   cpp_int top=0,f=1;
   for(int c=0;c<=a;c++){top+=f*p[c][0];f*=a-c;}
   cpp_int mid=1;for(int i=1;i<=a;i++)mid*=i;mid*=p[a][1];
   if(top>mid)valleys++;
  }
 }
 void rec(int i,int cost,P p){
  if(i==(int)ts.size()){check(p,cost);return;}
  for(;;){
   rec(i+1,cost,p);
   if(cost+ts[i].n+1>limit)break;
   cost+=ts[i].n;p=mul(p,ts[i]);
  }
 }
 void run(){rec(0,0,P{{1,0,0}});cout<<"limit "<<limit<<" profiles "<<profiles<<" comparisons "<<comparisons<<" valleys "<<valleys<<'\n';if(valleys)exit(1);}
};
int main(){
 Census all{{{2,1,0,1},{4,2,1,3},{4,1,1,2},{4,1,2,3},{6,4,1,5},{6,3,2,5},{6,2,3,5},{6,1,3,4},{6,1,4,5}},62};all.run();
 Census bip{{{2,1,0,1},{4,1,1,2},{6,2,1,3},{6,1,2,3}},64};bip.run();
}
