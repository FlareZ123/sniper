// Exact signed projected-profile census, mass 17 or 34 over F17.
// Run: g++ -O3 -std=c++17 Mass10SignedProfile138.cpp -o /tmp/p
// /tmp/p 6 17; /tmp/p 6 17 nonneg; /tmp/p 3 34; /tmp/p 3 34 nonneg
// Optional degree-seven frontier: /tmp/p 7 17; /tmp/p 7 17 nonneg
#include <iostream>
#include <algorithm>
#include <cstdlib>
#include <map>
#include <vector>
#include <cassert>
using namespace std;
int deg,N,L[17][9],v[9],tail[17],mode=17;bool nonneg=false;
long long prefixes=0,polys=0,counts[6]={};
map<vector<int>,long long> hist;
int mod(int x){x%=17;return x<0?x+17:x;}
int inv(int x){x=mod(x);for(int y=1;y<17;y++)if(x*y%17==1)return y;abort();}
void lift(int j,int sum,int neg){
 if(neg>5)return;
 if(j==17){if(sum==mode&&(!nonneg||neg==0)){counts[neg]++;vector<int> h(tail,tail+17);sort(h.begin(),h.end());hist[h]++;}return;}
 int a=tail[j];
 if(j<N){lift(j+1,sum+a,neg+max(0,-a));return;}
 if(a<=14)lift(j+1,sum+a,neg);
 if(a>=12&&!nonneg){tail[j]=a-17;lift(j+1,sum+a-17,neg+17-a);tail[j]=a;}
}
void check(){
 ++prefixes;int pos=0,neg=0;
 for(int i=0;i<N;i++){tail[i]=v[i];pos+=max(0,v[i]);neg+=max(0,-v[i]);}
 for(int x=N;x<17;x++){int s=0;for(int i=0;i<N;i++)s+=L[x][i]*v[i];s=mod(s);tail[x]=s;if(s<=11)pos+=s;else if(s>=15)neg+=17-s;if(pos>mode+5||neg>5)return;}
 ++polys;lift(0,0,0);
}
void rec(int i,int pos,int neg){
 if(i==N){check();return;}
 for(int a=nonneg?0:-min(5-neg,5);a<=min(14,mode+(nonneg?0:5)-pos);a++){
  if(!nonneg&&i==0&&a>=0)break;
  v[i]=a;rec(i+1,pos+max(0,a),neg+max(0,-a));
 }
}
int main(int argc,char**argv){
 deg=argc>1?atoi(argv[1]):6;mode=argc>2?atoi(argv[2]):17;nonneg=argc>3;N=deg+1;assert(deg>=0&&deg<=8);
 for(int x=N;x<17;x++)for(int i=0;i<N;i++){int w=1;for(int j=0;j<N;j++)if(i!=j)w=mod(w*(x-j)*inv(i-j));L[x][i]=w;}
 rec(0,0,0);
 cout<<"degree="<<deg<<" mass="<<mode<<" nonneg="<<nonneg<<" prefixes="<<prefixes<<" polys="<<polys<<"\n";
 for(auto &[h,c]:hist){int sq=0;cout<<c<<" : ";for(int a:h){sq+=a*a;cout<<a<<",";}cout<<" squares="<<sq<<"\n";}
 if(deg==6&&mode==17&&!nonneg){assert(prefixes==8679980);vector<int> h={-3,-1,-1,0,0,0,0,1,1,1,1,1,1,3,3,5,5};assert(hist.size()==1&&hist[h]==24);}
 if(deg==6&&mode==17&&nonneg){assert(prefixes==345852);assert(hist.size()==1&&hist[vector<int>(17,1)]==1);}
 if(deg==3&&mode==34&&!nonneg){assert(prefixes==24030&&hist.empty());}
 if(deg==3&&mode==34&&nonneg){assert(prefixes==38815);assert(hist.size()==1&&hist[vector<int>(17,2)]==1);}
 if(deg==7&&mode==17&&!nonneg){assert(prefixes==51909710&&counts[4]==128&&counts[5]==152&&hist.size()==4);}
 if(deg==7&&mode==17&&nonneg){assert(prefixes==1081215&&hist.size()==1&&hist[vector<int>(17,1)]==1);}
}
