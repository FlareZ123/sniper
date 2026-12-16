// Exhaustive integer-partition check for all radius-at-most-two trees through n=81.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
const int N=81;
U best[N+1]={};vector<vector<vector<int>>> tied(N+1);vector<int> parts;
U choose2(U n){return n*(n-1)/2;}
void visit(int sum,int minpart,U prod,U local,int zero,int one){
 int n=sum+1;U value=(zero<=1?prod:0)+local+choose2(zero+one);
 if(value>best[n]){best[n]=value;tied[n].clear();}
 if(value==best[n])tied[n].push_back(parts);
 for(int s=minpart;sum+s<N;s++){
  int m=s-1;parts.push_back(m);
  visit(sum+s,s,m?prod*m:prod,local+choose2(m),zero+(m==0),one+(m==1));parts.pop_back();
 }
}
int main(){visit(0,1,1,0,0,0);cout<<"n,M_radius_le_2,num_root_partitions,partitions\n";for(int n=1;n<=N;n++){cout<<n<<","<<best[n]<<","<<tied[n].size()<<",";for(auto&v:tied[n]){cout<<"[";for(int m:v)cout<<m<<" ";cout<<"]";}cout<<"\n";}}
