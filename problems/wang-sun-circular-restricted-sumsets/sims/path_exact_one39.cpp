// Exact-one saturation layer for the path coefficient in characteristic p.
// Compress M(1)^2=I pairs only in the matrix part, not the last column.
#include <array>
#include <vector>
#include <iostream>
using namespace std;
struct Search{
 int p,E; vector<int> d; long long profiles[2]{},bad[2]{};
 int mod(int x){x%=p;return x<0?x+p:x;}
 int coeff(){
   int u=1,v=0;
   for(int i=0;i+1<(int)d.size();i++){int x=d[i],a=mod(u*x+v*x*(x-1)),b=mod(-u-v*x);u=a;v=b;}
   return mod(u+v*d.back());
 }
 void check(){
   int n=d.size();if(n<2)return;
   profiles[n%2]++;
   for(int i=0;i<n;i++){d[i]--;bool ok=coeff()!=0;d[i]++;if(ok)return;}
   bad[n%2]++;
   if(bad[n%2]<=30){cout<<"BAD p="<<p<<" n="<<n<<" original="<<coeff()<<" d";for(int x:d)cout<<" "<<x;cout<<"\n";}
 }
 void dfs(int rem){
   // Last column can be any d in [1,p-1] consuming exactly remaining excess.
   if(rem<=p-2){d.push_back(rem+1);check();d.pop_back();}
   // Add a matrix factor; no adjacent 1s in the matrix portion.
   for(int k=0;k<=min(rem,p-2);k++){
     if(k==0&&!d.empty()&&d.back()==1)continue;
     d.push_back(k+1);dfs(rem-k);d.pop_back();
   }
 }
 void run(){dfs(E);cout<<"TOTAL p="<<p<<" E="<<E<<" even="<<profiles[0]<<" even_bad="<<bad[0]<<" odd="<<profiles[1]<<" odd_bad="<<bad[1]<<"\n";}
};
int main(){for(int p:{3,5,7,11,13,17})Search{p,p-1}.run();}
