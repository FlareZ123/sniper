#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
bool literal(const vector<int>& a, const vector<int>& r,int m) {
 unsigned occ=0;
 for(int i=0;i<(int)a.size();i++) {
  int x=a[i];
  while(x>=max(1,a[i]-r[i]) && (occ&(1u<<x))) --x;
  if(x<max(1,a[i]-r[i])) { x=a[i]+1; while(x<=m && (occ&(1u<<x))) ++x; }
  if(x>m) return false;
  occ|=1u<<x;
 }
 return true;
}
bool record(const vector<int>& a,const vector<int>& r,int m) {
 vector<int> counts(m+1,0);
 int n=a.size();
 for(int i=0;i<n;i++) {
  int b=a[i];
  if(r[i]) {
   int d=0, v=0, h=0;
   for(int t=1;t<=a[i];t++) { d+=counts[t]-1; if(d<v) {v=d;h=t;} }
   if(h>=max(1,a[i]-r[i])) b=h;
  }
  counts[b]++;
 }
 int d=0;
 for(int t=1;t<=m;t++) { d+=counts[t]-1; if(d<n-m) return false; }
 return true;
}
bool inc(vector<int>& a, int m) {
 for(int& x:a) { if(++x<=m)return true; x=1; }
 return false;
}
ll choose(int n,int k) {ll c=1;for(int i=1;i<=k;i++) c=c*(n-i+1)/i;return c;}
ll powi(int b,int e){assert(e>=0);ll p=1;for(int i=0;i<e;i++)p*=b;return p;}
ll rectPF(int m,int t){assert(t<=m); if(t==m)return 1;return (t+1)*powi(m+1,m-t-1);}
ll formula(int n,int j,int r){
 ll E=0;
 for(int l=1;l<j;l++){
  ll W=0;
  for(int t=0;t<=n-j;t++) W+=choose(n-j,t)*powi(l+1,t)*rectPF(n-l-1,t);
  E+=choose(j-1,l)*powi(l+1,l-1)*min(r,l)*W;
 }
 return powi(n+1,n-1)+E;
}
void allr(int n,int j,vector<int>& r,vector<vector<int>>& out){
 if(j==n){out.push_back(r);return;}
 for(int x=0;x<=j;x++){r[j]=x;allr(n,j+1,r,out);}
}
int main(){
 ll cases=0;
 for(int n=1;n<=6;n++){
  vector<vector<int>> rs;vector<int> r(n,0);allr(n,0,r,rs);
  if(n==6)rs.erase(remove_if(rs.begin(),rs.end(),[](auto& r){return count_if(r.begin(),r.end(),[](int b){return b>0;})>2;}),rs.end());
  vector<ll> count(rs.size(),0);
  vector<int> a(n,1);
  do{for(size_t i=0;i<rs.size();i++){
   bool x=literal(a,rs[i],n);bool y=record(a,rs[i],n);assert(x==y);count[i]+=x;cases++;
  }}while(inc(a,n));
  int singles=0;
  for(size_t i=0;i<rs.size();i++)if(count_if(rs[i].begin(),rs[i].end(),[](int b){return b>0;})==1){
   int j=0;while(!rs[i][j])j++;assert(count[i]==formula(n,j+1,rs[i][j]));singles++;
  }
  cout<<"square "<<n<<" strategies "<<rs.size()<<" singles "<<singles<<" cumulative checks "<<cases<<endl;
 }
 for(int m=1;m<=6;m++)for(int n=1;n<m;n++){
  vector<vector<int>> rs;vector<int> r(n,0);allr(n,0,r,rs);vector<int> a(n,1);
  do{for(auto& r:rs){assert(literal(a,r,m)==record(a,r,m));cases++;}}while(inc(a,m));
  cout<<"rect "<<n<<" "<<m<<" cumulative "<<cases<<endl;
 }
 // Verify every one-special strategy at n=7, independently of prior tests.
 int n=7;vector<int>a(n,1);vector<vector<ll>> cnt(n,vector<ll>(n));
 do{for(int j=1;j<n;j++)for(int r=1;r<=j;r++){
  vector<int> rho(n);rho[j]=r;cnt[j][r]+=literal(a,rho,n);
 }}while(inc(a,n));
 for(int j=1;j<n;j++)for(int r=1;r<=j;r++)assert(cnt[j][r]==formula(n,j+1,r));
 cout<<"single n=7 exact formula 21 cases, "<<powi(7,7)*21<<" literal checks"<<endl;
}
