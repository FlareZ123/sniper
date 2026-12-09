#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int m,G,k; vector<int>a,g,cnt;vector<bool> peak; long long checked=0; bool found=false;const int INF=1000000000;
int cc(const vector<int>&w,int j){int L=w.size(); if(j==L)return 0; if(j==0)return accumulate(w.begin(),w.end(),0)+L;int p=INF;for(int z=0;z<j-1;z++)p=min(p,w[z]);return min({w[j-1],w[j]+p,accumulate(w.begin()+j,w.end(),0)+L-j});}
bool rowok(vector<int>&r){sort(r.begin(),r.end());for(int j=0;j<m;j++)if(r[j]<j)return false;return true;}
bool ok(){for(int i=0;i<m;i++){
 vector<int>w;for(int j=1;j<m;j++)w.push_back(g[(i+j)%m]);vector<int>b(m),d(m),row(m);for(int j=0;j<m;j++)b[j]=cc(w,j);reverse(w.begin(),w.end());for(int j=0;j<m;j++)d[j]=cc(w,m-1-j);
 for(int r: {0,g[i]-1}){for(int j=0;j<m;j++)row[j]=min(r+b[j],g[i]-1-r+d[j]);if(!rowok(row))return false;}
 for(int r=1;r<g[i]-1;r++){for(int j=0;j<m;j++)row[j]=min(r+b[j],g[i]-1-r+d[j]);if(!rowok(row))return false;}
 }return true;}
bool adj(int x,int y){return (!peak[x]||x>y)&&(!peak[y]||y>x);}
void perm(){if(found)return;int n=g.size();if(n==m){if(g[1]>g.back()||!adj(g.front(),g.back()))return;++checked;if(ok()){found=true;cout<<"m="<<m<<" G="<<G<<" k="<<k<<" checked="<<checked<<" g=";for(int x:g)cout<<x<<",";cout<<endl;}return;}
 for(int x=a[0];x<=a.back();x++)if(cnt[x]&&adj(g.back(),x)){cnt[x]--;g.push_back(x);perm();g.pop_back();cnt[x]++;if(found)return;}}
void part(int left,int rem,int lo){if(found)return;if(!rem){if(left)return; if(a.back()>G-m*(m-1)/2-1)return; for(int j=0;j<m-1;j++)if(a[j]<j+1)return;cnt.assign(G+2,0);peak.assign(G+2,false);for(int x:a)cnt[x]++;int c=0;for(int h=0;h<=m-2;h++){c+=cnt[h];if(c==h&&cnt[h+1])peak[h+1]=true;}g={a[0]};cnt[a[0]]--;perm();return;}
 for(int x=max(lo,m-rem+1-(rem==1));x<=left/rem;x++){if(x>G-m*(m-1)/2-1)break;a.push_back(x);part(left-x,rem-1,x);a.pop_back();if(found)return;}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):lo;for(m=lo;m<=hi;m++){found=false;for(k=0;k<=2*m&&!found;k++){G=m*(m+1)/2+k;checked=0;part(G,m,2);if(!found)cerr<<"m="<<m<<" k="<<k<<" NO checked="<<checked<<endl;}}}
