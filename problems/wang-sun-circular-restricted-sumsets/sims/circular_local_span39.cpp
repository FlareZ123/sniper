// Explore local exact-three-reduction span certificates in Mat_2(F_p).
// A GOOD block means every trace-annihilator matrix is singular, so
// any invertible complementary product supplies a nonzero trace.
#include <algorithm>
#include <array>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Row=array<int,4>;
int p;
int mod(long long x){x%=p;return x<0?x+p:x;}
int inv(int x){int a=1;for(int e=p-2;e;e>>=1,x=mod(1LL*x*x))if(e&1)a=mod(1LL*a*x);return a;}
Row mat(int d){return {d,p-1,mod(1LL*d*(d-1)),mod(-d)};}
Row mul(Row a,Row b){return {mod(1LL*a[0]*b[0]+1LL*a[1]*b[2]),mod(1LL*a[0]*b[1]+1LL*a[1]*b[3]),mod(1LL*a[2]*b[0]+1LL*a[3]*b[2]),mod(1LL*a[2]*b[1]+1LL*a[3]*b[3])};}
int det(Row a){return mod(1LL*a[0]*a[3]-1LL*a[1]*a[2]);}
void rows(const vector<int>&d,int i,int rem,Row a,vector<Row>&out){
 if(i==(int)d.size()){if(!rem)out.push_back(a);return;}
 for(int j=0;j<=min(d[i],rem);j++)rows(d,i+1,rem-j,mul(a,mat(d[i]-j)),out);
}
bool good(const vector<int>&d){
 vector<Row> a;rows(d,0,3,{1,0,0,1},a);
 int k=0;vector<int> piv;
 for(int i=0;i<4;i++){
  int j=k;while(j<(int)a.size()&&!a[j][i])j++;
  if(j==(int)a.size())continue;
  swap(a[k],a[j]);int z=inv(a[k][i]);
  for(int l=0;l<4;l++)a[k][l]=mod(1LL*a[k][l]*z);
  for(j=0;j<(int)a.size();j++)if(j!=k){z=a[j][i];for(int l=0;l<4;l++)a[j][l]=mod(a[j][l]-1LL*z*a[k][l]);}
  piv.push_back(i);k++;
 }
 vector<Row> ns;
 for(int i=0;i<4;i++)if(find(piv.begin(),piv.end(),i)==piv.end()){
  Row v{};v[i]=1;for(int j=0;j<k;j++)v[piv[j]]=mod(-a[j][i]);
  if(det(v))return false;
  for(Row w:ns){for(int l=0;l<4;l++)w[l]=mod(w[l]+v[l]);if(det(w))return false;}
  ns.push_back(v);
 }
 return true;
}
void dump(const set<vector<int>>&bad,int len){
 cout<<"p="<<p<<" len="<<len<<" bad="<<bad.size()<<"\n";
 if(bad.size()<=100){for(auto d:bad){cout<<" ";for(int x:d)cout<<x<<",";}cout<<"\n";}
}
int main(){
 for(int q:{3,5,7,11,13,17,19,23,29,31,37,41,43,47}){
  p=q;set<vector<int>> bad;
  for(int a=1;a<p;a++)for(int b=1;b<p;b++)for(int c=1;c<p;c++){
   if((a==1&&b==1)||(b==1&&c==1))continue;
   vector<int>d{a,b,c};if(!good(d))bad.insert(d);
  }
  dump(bad,3);
  for(int len=4;len<=8&&!bad.empty();len++){
   set<vector<int>> next;
   for(auto d:bad)for(int x=1;x<p;x++){
    if(x==1&&d.back()==1)continue;
    vector<int> tail(d.begin()+1,d.end());tail.push_back(x);
    if(!bad.count(tail))continue;
    d.push_back(x);if(!good(d))next.insert(d);d.pop_back();
   }
   bad=move(next);dump(bad,len);
  }
 }
}
