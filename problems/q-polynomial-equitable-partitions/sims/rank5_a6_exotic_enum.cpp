#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using A=array<int,6>;
int main(int argc,char**argv){
 ifstream f(argv[1]);int maxN=0;vector<int>D;array<int,8>a;while(f>>a[0]){for(int j=1;j<8;j++)f>>a[j];D.push_back(abs((a[3]-a[5])*(a[3]-a[6])*(a[3]-a[7])));maxN=max(maxN,6*D.back());}
 vector<vector<bool>>allowed(7,vector<bool>(maxN+1));for(int delta:{1,2,3,6})for(int d:D)for(int q=1;q*q<=delta*d;q++)if((delta*d)%q==0){allowed[delta][q]=true;allowed[delta][delta*d/q]=true;}
 uint64_t raw=0,prim=0,eligible=0;ofstream out(argv[2]);
 for(int h=1;10*h*h<=3*maxN;h++){
  unordered_map<int,vector<array<int,3>>> tab;
  for(int r=1;r<=2*h/3;r++)for(int s=r;s<=(2*h-r)/2;s++){int t=2*h-r-s;assert(t>=s);int norm=(r-h)*(r-h)+(s-h)*(s-h)+(t-h)*(t-h);if(3*h*h+norm>maxN)continue;tab[r*s*t].push_back({r,s,t});}
  for(int d=1;3*h*h+2*d*d<=maxN;d++)for(int e=d;;e++){
   int aa=d+e+h,b=e+h,c=d+h;int n=aa*aa+b*b+c*c;if(n>maxN)break;
   auto it=tab.find(d*e*(d+e+2*h));if(it==tab.end())continue;
   for(auto z:it->second){A y{-aa,b,c,z[0]-h,z[1]-h,z[2]-h};int m=inner_product(y.begin(),y.end(),y.begin(),0);if(m>maxN)continue;
    bool ok=true;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int s=y[i]+y[j];bool positive=(i==1&&j>=2)||(i==2&&j>=3);if(s==0||((s>0)!=positive))ok=false;}if(!ok)continue;raw++;
    int g=0,delta=0;for(int i=0;i<6;i++){g=gcd(g,abs(y[i]));delta=gcd(delta,abs(y[i]-y[0]));}if(g!=1)continue;prim++;assert(delta==1||delta==2||delta==3||delta==6);if(!allowed[delta][m])continue;eligible++;out<<m<<' '<<delta;for(int x:y)out<<' '<<x;out<<'\n';
   }
  }
 }
 cerr<<"bound "<<maxN<<" raw "<<raw<<" primitive "<<prim<<" eligible "<<eligible<<"\n";
}
