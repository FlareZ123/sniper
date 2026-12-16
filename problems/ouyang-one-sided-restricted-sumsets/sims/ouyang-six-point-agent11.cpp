#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std; using I=long long;
int p,inv[500];vector<int>B;int cnt[250];int classes;I dfsnodes,shapes,acases,tcases;bool found=false;
int md(int x){x%=p;return x<0?x+p:x;}int ud(int x){x=md(x);return min(x,p-x);}bool prime(int x){if(x<2)return false;for(int i=2;i*i<=x;i++)if(x%i==0)return false;return true;}
bool canonical(){vector<int> v(6);for(int x:B)for(int y:B)if(x!=y){int k=inv[md(y-x)];for(int i=0;i<6;i++)v[i]=md((B[i]-x)*k);sort(v.begin(),v.end());if(v<B)return false;}return true;}
void printv(const vector<int>&v){cout<<"{";for(size_t i=0;i<v.size();i++)cout<<(i?",":"")<<v[i];cout<<"}";}
int maxpack(const vector<int>&masks){int dp[64];fill(dp,dp+64,-100);dp[0]=0;for(int v:masks){for(int s=63;s>=0;s--)if(!(s&v)&&dp[s]>=0)dp[s|v]=max(dp[s|v],dp[s]+1);}return *max_element(dp,dp+64);}
bool checkA(const vector<int>&A){++acases;int m=A.size();int mask[500]={};vector<int>S;for(int a:A)for(int j=0;j<6;j++){int t=md(a+B[j]);if(!mask[t])S.push_back(t);mask[t]|=1<<j;}if((int)S.size()>m+8)return false;vector<int>v;for(int t:S)v.push_back(mask[t]);if((int)S.size()-maxpack(v)<=m+2){cout<<"FOUND p="<<p<<" B=";printv(B);cout<<" A=";printv(A);cout<<"\n";return true;}return false;}
bool checkT(const vector<int>&T){++tcases;bool in[500]={};for(int t:T)in[t]=1;int zero=0;vector<int>masks;for(int a=0;a<p;a++){int mask=0;for(int j=0;j<6;j++)if(!in[md(a+B[j])])mask|=1<<j;if(!mask)++zero;else masks.push_back(mask);}if(zero+maxpack(masks)>=7){cout<<"FOUND p="<<p<<" B=";printv(B);cout<<" T=";printv(T);cout<<"\n";return true;}return false;}
void dfsA(vector<int>&A,const vector<int>&D,int pos,int m){if(found)return;if((int)A.size()==m){found=checkA(A);return;}for(int i=pos;i<=(int)D.size()-(m-(int)A.size());i++){A.push_back(D[i]);dfsA(A,D,i+1,m);A.pop_back();}}
void handle(){if(classes!=6 || !canonical())return;++shapes;vector<int>D;for(int v=1;v<p;v++)if(cnt[ud(v)])D.push_back(v);assert(D.size()==12);vector<int>A{0};if(p<=251)dfsA(A,D,0,6);if(p>=19&&p<=461){dfsA(A,D,0,7);for(int i=0;i<12&&!found;i++)for(int j=i+1;j<12&&!found;j++){bool in[500]={};vector<int>T;for(int a:{0,D[i],D[j]})for(int b:B){int t=md(a+b);if(!in[t]){in[t]=1;T.push_back(t);}}if(T.size()==9)found=checkT(T);}}}
void dfsB(int last){++dfsnodes;if(found)return;int k=B.size();if(k==6){handle();return;}vector<int>cand;if(k>2*(6-classes)){bool used[500]={};for(int x:B)for(int d=1;d<=p/2;d++)if(cnt[d]){int z=md(x+d);if(z>last&&!used[z]){used[z]=1;cand.push_back(z);}z=md(x-d);if(z>last&&!used[z]){used[z]=1;cand.push_back(z);}}sort(cand.begin(),cand.end());}else for(int z=last+1;z<p;z++)cand.push_back(z);
 for(int z:cand){if(p-z<6-k)continue;int ds[6],nc=0;for(int i=0;i<k;i++){ds[i]=ud(z-B[i]);if(cnt[ds[i]]++==0)++classes;++nc;}if(classes<=6){B.push_back(z);dfsB(z);B.pop_back();}for(int i=0;i<nc;i++)if(--cnt[ds[i]]==0)--classes;if(found)return;}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):19,hi=argc>2?atoi(argv[2]):461;assert(lo>=19&&hi<=461);I tot=0,ts=0,ta=0,tt=0;for(p=lo;p<=hi;p++){if(!prime(p))continue;for(int x=1;x<p;x++)for(int y=1;y<p;y++)if(x*y%p==1){inv[x]=y;break;}dfsnodes=shapes=acases=tcases=0;B={0,1};fill(cnt,cnt+250,0);cnt[1]=1;classes=1;dfsB(1);cerr<<p<<" nodes="<<dfsnodes<<" shapes="<<shapes<<" A="<<acases<<" T="<<tcases<<"\n";tot+=dfsnodes;ts+=shapes;ta+=acases;tt+=tcases;if(found)return 1;}cerr<<"TOTAL nodes="<<tot<<" shapes="<<ts<<" A="<<ta<<" T="<<tt<<"\n";}
