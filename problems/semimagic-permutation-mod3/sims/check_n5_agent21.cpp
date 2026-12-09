// Exact n=5, zero-sum. Build: g++ -std=c++17 -O3 check_n5_agent21.cpp -o check_n5
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <unordered_set>
using namespace std;
constexpr int N=5,P=5,Q=2,R=243;
using Row=array<int,N>;using Mat=array<int,N>;using Counts=array<int,2*N>;
array<Row,R> digits;vector<int> valid;array<vector<Counts>,R> opts;
array<array<int,R>,120> permcode;array<int,R> negcode;
int code(Row a){int r=0;for(int x:a)r=r*3+x;return r;}
void prep(){
 for(int r=0;r<R;r++){
  int v=r,s=0;for(int j=N-1;j>=0;j--){digits[r][j]=v%3;v/=3;s+=digits[r][j];}
  if(s%3==0)valid.push_back(r);Row neg=digits[r];for(int&x:neg)x=(3-x)%3;negcode[r]=code(neg);
 }
 assert(valid.size()==81);Row p={0,1,2,3,4};int k=0;
 do{for(int r=0;r<R;r++){Row a;for(int j=0;j<N;j++)a[j]=digits[r][p[j]];permcode[k][r]=code(a);}k++;}while(next_permutation(p.begin(),p.end()));assert(k==120);
 for(int a=0;a<=P;a++)for(int b=0;b<=P-a;b++)for(int c=0;c<=P-a-b;c++)for(int d=0;d<=P-a-b-c;d++){
  Row x={a,b,c,d,P-a-b-c-d};
  for(int f=0;f<=Q;f++)for(int g=0;g<=Q-f;g++)for(int h=0;h<=Q-f-g;h++)for(int i=0;i<=Q-f-g-h;i++){
   Row y={f,g,h,i,Q-f-g-h-i};Row rr;Counts z;for(int j=0;j<N;j++){rr[j]=(x[j]-y[j]+3)%3;z[j]=x[j];z[N+j]=y[j];}opts[code(rr)].push_back(z);
  }
 }
}
Mat canonical(Mat a){Mat best=a;for(int neg=0;neg<2;neg++){Mat t=a;if(neg)for(int &x:t)x=negcode[x];for(int pi=0;pi<120;pi++){Mat z;for(int i=0;i<N;i++)z[i]=permcode[pi][t[i]];sort(z.begin(),z.end());if(z<best)best=z;}}return best;}
bool feasible(Mat a){
 sort(a.begin(),a.end(),[](int r,int s){return opts[r].size()<opts[s].size();});Counts cap;for(int j=0;j<N;j++){cap[j]=P;cap[N+j]=Q;}
 array<Counts,N+1> lo{},hi{};for(int i=N-1;i>=0;i--)for(int j=0;j<2*N;j++){int l=100,h=0;for(auto& x:opts[a[i]]){l=min(l,x[j]);h=max(h,x[j]);}lo[i][j]=lo[i+1][j]+l;hi[i][j]=hi[i+1][j]+h;}
 array<unordered_set<uint64_t>,N> fail;
 auto dfs=[&](auto&&self,int i)->bool{
  if(i==N)return all_of(cap.begin(),cap.end(),[](int x){return x==0;});
  for(int j=0;j<2*N;j++)if(cap[j]<lo[i][j]||cap[j]>hi[i][j])return false;
  uint64_t key=0;for(int j=0;j<2*N;j++)key=key*(j<N?P+1:Q+1)+cap[j];if(fail[i].count(key))return false;
  for(auto&x:opts[a[i]]){bool ok=true;for(int j=0;j<2*N;j++)if(x[j]>cap[j]||cap[j]-x[j]<lo[i+1][j]||cap[j]-x[j]>hi[i+1][j]){ok=false;break;}if(!ok)continue;
   for(int j=0;j<2*N;j++)cap[j]-=x[j];bool yes=self(self,i+1);for(int j=0;j<2*N;j++)cap[j]+=x[j];if(yes)return true;
  }
  fail[i].insert(key);return false;
 };return dfs(dfs,0);
}
int main(){prep();long long multisets=0,canonical_ct=0,plus=0,minus_only=0,fail=0;Mat a;
 for(int i=0;i<81;i++)for(int j=i;j<81;j++)for(int k=j;k<81;k++)for(int l=k;l<81;l++){
  a={valid[i],valid[j],valid[k],valid[l],0};Row last{};for(int x=0;x<N;x++){int s=0;for(int y=0;y<4;y++)s+=digits[a[y]][x];last[x]=(3-s%3)%3;}
  a[4]=code(last);if(a[4]<a[3])continue;multisets++;if(canonical(a)!=a)continue;canonical_ct++;
  if(feasible(a)){plus++;continue;}Mat b=a;for(int &x:b)x=negcode[x];if(feasible(b)){minus_only++;continue;}
  fail++;cerr<<"FAIL ";for(int x:a)cerr<<x<<" ";cerr<<endl;
 }
 cout<<"row_multisets="<<multisets<<" canonical="<<canonical_ct<<" plus="<<plus<<" minus_only="<<minus_only<<" fail="<<fail<<"\n";return fail!=0;
}
