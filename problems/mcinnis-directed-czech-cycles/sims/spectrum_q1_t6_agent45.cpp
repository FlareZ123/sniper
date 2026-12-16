// Exhaustive sorted rational vertex spectrum, q=1 and p<=7, surplus six.
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
#include <numeric>
#include <set>
#include <utility>
using namespace std;
using V=array<int,7>;
int p,D; V w; long long visited,full,exceptional=0; set<pair<int,int>> ratios;
int rank101(vector<V> a){int r=0; for(int j=0;j<p && r<(int)a.size();j++){int i=r;while(i<(int)a.size()&&!a[i][j])i++;if(i==(int)a.size())continue;swap(a[i],a[r]);for(i=r+1;i<(int)a.size();i++)if(a[i][j]){int u=a[i][j],v=a[r][j];for(int c=j;c<p;c++)a[i][c]=(a[i][c]*v-a[r][c]*u+101*101)%101;}r++;}return r;}
void check(int total){visited++;int g=D;for(int j=0;j<p;j++)g=gcd(g,w[j]);if(g!=1)return;int n=1<<p;int s[128]={0};vector<int> masks;for(int m=1;m<n;m++){int j=__builtin_ctz(m);s[m]=s[m&(m-1)]+w[j];if(s[m]==D)masks.push_back(m);}if(masks.size()<(size_t)p)return;vector<V> rows;for(int m:masks){V v{};for(int c=0;c<p;c++)v[c]=(m>>c)&1;rows.push_back(v);}if(rank101(rows)!=p)return;full++;int a=total-D;int h=gcd(a,D);ratios.insert({a/h,D/h});if(a/h==17&&D/h==18){exceptional++;assert(p==7&&D==18&&(w==V{2,3,4,5,6,7,8}));}cout<<p<<' '<<D<<' '<<total;for(int i=0;i<p;i++)cout<<' '<<w[i];cout<<' '<<masks.size();for(int m:masks)cout<<' '<<m;cout<<'\n';}
void rec(int i,int lo,int sum){if(i==p){if(sum>D&&sum<2*D)check(sum);return;}for(int x=lo;x<=D&&sum+(p-i)*x<2*D;x++){if(sum+x+(p-i-1)*D<=D)continue;w[i]=x;rec(i+1,x,sum+x);}}
int main(){const int cap[]={0,1,1,2,3,6,14,32};const long long nv[]={0,0,0,1,2,42,4530,1464031},nf[]={0,0,0,1,2,8,44,546};for(p=3;p<=7;p++){long long v=0,f=0;for(D=2;D<=cap[p];D++){visited=full=0;rec(0,1,0);cerr<<p<<' '<<D<<' '<<visited<<' '<<full<<'\n';v+=visited;f+=full;}assert(v==nv[p]&&f==nf[p]);}const set<pair<int,int>> expected={{1,6},{1,5},{2,9},{1,4},{3,11},{2,7},{3,10},{4,13},{1,3},{5,14},{4,11},{3,8},{5,13},{2,5},{5,12},{3,7},{7,16},{4,9},{5,11},{6,13},{7,15},{8,17},{1,2},{9,17},{8,15},{7,13},{6,11},{5,9},{9,16},{4,7},{7,12},{10,17},{3,5},{11,18},{8,13},{5,8},{7,11},{9,14},{11,17},{2,3},{11,16},{9,13},{7,10},{12,17},{5,7},{13,18},{8,11},{11,15},{3,4},{13,17},{10,13},{7,9},{11,14},{4,5},{13,16},{9,11},{14,17},{5,6},{11,13},{6,7},{13,15},{7,8},{15,17},{8,9},{9,10},{10,11},{11,12},{12,13},{13,14},{14,15},{15,16},{16,17},{17,18}};assert(ratios==expected&&exceptional==1);cerr<<"PASS 73 ratios, unique 17/18\n";}
